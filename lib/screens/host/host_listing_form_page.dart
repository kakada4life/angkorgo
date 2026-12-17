import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/host_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../models/host_place.dart';
import '../../theme/app_colors.dart';
import '../../widgets/host/dash_widgets.dart';

/// Create or edit a listing (Figma "new list").
/// New listings and edits to name/description/photo/mood/category/price go
/// back to "pending" until an admin approves them (database rule).
class HostListingFormPage extends StatefulWidget {
  final HostPlace? place; // null = new listing
  final VoidCallback onDone;
  const HostListingFormPage({super.key, this.place, required this.onDone});

  @override
  State<HostListingFormPage> createState() => _HostListingFormPageState();
}

class _NewPhoto {
  final String name;
  final Uint8List bytes;
  const _NewPhoto(this.name, this.bytes);
}

class _HostListingFormPageState extends State<HostListingFormPage> {
  static const _maxPhotoBytes = 5 * 1024 * 1024; // bucket limit: 5 MB

  late final _name = TextEditingController(text: widget.place?.name);
  late final _desc = TextEditingController(text: widget.place?.description);
  late final _price = TextEditingController(
    text: widget.place?.price?.toString(),
  );
  late final _hours = TextEditingController(text: widget.place?.openingHours);
  late final _phone = TextEditingController(text: widget.place?.contactPhone);
  late final _email = TextEditingController(text: widget.place?.contactEmail);
  late final _maxPeople = TextEditingController(
    text: '${widget.place?.maxPeople ?? 10}',
  );
  late final _lat = TextEditingController(
    text: widget.place?.latitude?.toString(),
  );
  late final _lng = TextEditingController(
    text: widget.place?.longitude?.toString(),
  );
  late String _category = widget.place?.category.isNotEmpty == true
      ? widget.place!.category
      : 'see';
  late String? _mood = widget.place?.mood;
  late bool _bookable = widget.place?.bookable ?? true;

  late final List<PlacePhoto> _photos = [...?widget.place?.photos];
  final List<_NewPhoto> _newPhotos = [];
  bool _saving = false;

  bool get _isEdit => widget.place != null;

  AppLocalizations get _l => AppLocalizations.of(context);

  @override
  void initState() {
    super.initState();
    // Rebuild the preview while typing.
    for (final c in [_name, _desc, _price]) {
      c.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    for (final c in [
      _name,
      _desc,
      _price,
      _hours,
      _phone,
      _email,
      _maxPeople,
      _lat,
      _lng,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  // ---------------------------------------------------------------- photos

  Future<void> _pickPhotos() async {
    final files = await FilePicker.pickFiles(type: FileType.image);
    for (final f in files) {
      final ext = (f.extension ?? '').toLowerCase();
      if (!['jpg', 'jpeg', 'png', 'webp'].contains(ext)) {
        if (mounted) {
          showDashMessage(context, _l.hostBadFileType(f.name));
        }
        continue;
      }
      final bytes = await f.readAsBytes();
      if (bytes.length > _maxPhotoBytes) {
        if (mounted) showDashMessage(context, _l.hostFileTooBig(f.name));
        continue;
      }
      setState(() => _newPhotos.add(_NewPhoto(f.name, bytes)));
    }
  }

  Future<void> _deleteSavedPhoto(PlacePhoto photo) async {
    try {
      await HostRepository.deletePhoto(photo.id);
      setState(() => _photos.remove(photo));
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    }
  }

  // ---------------------------------------------------------------- save

  /// Friendly checks before sending — the database checks again.
  String? _check() {
    if (_name.text.trim().isEmpty) return _l.hostNeedName;
    if (_price.text.trim().isNotEmpty &&
        (num.tryParse(_price.text.trim()) ?? -1) < 0) {
      return _l.hostPriceNumber;
    }
    if (_bookable && _price.text.trim().isEmpty) {
      return _l.hostPriceRequired;
    }
    final max = int.tryParse(_maxPeople.text.trim());
    if (max == null || max < 1 || max > 100) {
      return _l.hostMaxPeopleRange;
    }
    final hasLat = _lat.text.trim().isNotEmpty;
    final hasLng = _lng.text.trim().isNotEmpty;
    if (hasLat != hasLng ||
        (hasLat && double.tryParse(_lat.text.trim()) == null) ||
        (hasLng && double.tryParse(_lng.text.trim()) == null)) {
      return _l.hostLatLngError;
    }
    return null;
  }

  Map<String, dynamic> _fields() {
    String? text(TextEditingController c) =>
        c.text.trim().isEmpty ? null : c.text.trim();
    return {
      'place_name': _name.text.trim(),
      'place_desc': text(_desc),
      'place_cats': _category,
      'place_mood': _mood,
      'price': num.tryParse(_price.text.trim()),
      'opening_hours': text(_hours),
      'contact_phone': text(_phone),
      'contact_email': text(_email),
      'bookable': _bookable,
      'max_people': int.parse(_maxPeople.text.trim()),
      'latitude': double.tryParse(_lat.text.trim()),
      'longitude': double.tryParse(_lng.text.trim()),
    };
  }

  Future<void> _save() async {
    final problem = _check();
    if (problem != null) {
      showDashMessage(context, problem);
      return;
    }
    setState(() => _saving = true);
    try {
      final int placeId;
      if (_isEdit) {
        placeId = widget.place!.id;
        await HostRepository.updatePlace(placeId, _fields());
      } else {
        placeId = (await HostRepository.addPlace(_fields())).id;
      }

      // Upload new photos; the first photo becomes the cover if none yet.
      String? firstUrl;
      for (final p in _newPhotos) {
        final url = await HostRepository.uploadPhoto(placeId, p.bytes, p.name);
        firstUrl ??= url;
      }
      final hasCover =
          (widget.place?.coverUrl?.isNotEmpty ?? false) || _photos.isNotEmpty;
      if (firstUrl != null && !hasCover) {
        await HostRepository.updatePlace(placeId, {
          'place_photo_url': firstUrl,
        });
      }

      if (!mounted) return;
      showDashMessage(
        context,
        _isEdit ? _l.hostSavedNeedsReview : _l.hostSentForApproval,
      );
      widget.onDone();
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  // ---------------------------------------------------------------- UI

  @override
  Widget build(BuildContext context) {
    final l = _l;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DashPageHeader(
          title: _isEdit ? l.hostEditListing : l.hostNewListing,
          subtitle: _isEdit
              ? l.hostStatusLine(statusLabel(l, widget.place!.status))
              : l.hostNewListingSubtitle,
          actions: [
            DashButton(
              label: l.cancel,
              outlined: true,
              onPressed: widget.onDone,
            ),
            DashButton(
              label: _isEdit ? l.hostSaveChanges : l.hostSendForApproval,
              icon: Icons.check,
              busy: _saving,
              onPressed: _save,
            ),
          ],
        ),
        if (_isEdit && widget.place!.isLive)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _Note(icon: Icons.info_outline, text: l.hostLiveEditNote),
          ),
        LayoutBuilder(
          builder: (context, c) {
            final form = _form();
            final side = _side();
            if (c.maxWidth < 900) {
              return Column(children: [form, const SizedBox(height: 16), side]);
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: form),
                const SizedBox(width: 20),
                Expanded(flex: 2, child: side),
              ],
            );
          },
        ),
      ],
    );
  }

  /// Two fields side by side when there is room.
  Widget _pair(Widget a, Widget b) => LayoutBuilder(
    builder: (context, c) => c.maxWidth < 480
        ? Column(children: [a, const SizedBox(height: 14), b])
        : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: a),
              const SizedBox(width: 14),
              Expanded(child: b),
            ],
          ),
  );

  Widget _dropdown<T>({
    required String label,
    required T value,
    required Map<T, String> options,
    required ValueChanged<T> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.workSans(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        DropdownButtonFormField<T>(
          initialValue: value,
          isExpanded: true,
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: Theme.of(context).scaffoldBackgroundColor,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.line),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.line),
            ),
          ),
          items: [
            for (final e in options.entries)
              DropdownMenuItem(value: e.key, child: Text(e.value)),
          ],
          onChanged: (v) => onChanged(v as T),
        ),
      ],
    );
  }

  Widget _form() {
    final l = _l;
    const gap = SizedBox(height: 14);
    return Column(
      children: [
        DashCard(
          title: l.hostBasics,
          child: Column(
            children: [
              DashField(
                controller: _name,
                label: l.hostListingName,
                hint: l.hostListingNameHint,
              ),
              gap,
              _pair(
                _dropdown<String>(
                  label: l.hostCategory,
                  value: _category,
                  options: {
                    'see': l.hostCatSee,
                    'eat': l.hostCatEat,
                    'do': l.hostCatDo,
                  },
                  onChanged: (v) => setState(() => _category = v),
                ),
                _dropdown<String?>(
                  label: l.hostMood,
                  value: _mood,
                  options: {
                    null: l.hostNoMood,
                    for (final m in ['city', 'mountain', 'sea', 'countryside'])
                      m: moodLabel(l, m),
                  },
                  onChanged: (v) => setState(() => _mood = v),
                ),
              ),
              gap,
              DashField(
                controller: _desc,
                label: l.hostDescription,
                hint: l.hostDescriptionHint,
                maxLines: 6,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        DashCard(
          title: l.hostPriceAndBooking,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _pair(
                DashField(
                  controller: _price,
                  label: l.hostPriceLabel,
                  hint: '18',
                  keyboard: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  helper: _bookable
                      ? l.hostPriceRequiredHelper
                      : l.hostLeaveEmptyIfFree,
                ),
                DashField(
                  controller: _hours,
                  label: l.hostOpeningHours,
                  hint: l.hostOpeningHoursHint,
                ),
              ),
              gap,
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                activeThumbColor: AppColors.saffron400,
                value: _bookable,
                onChanged: (v) => setState(() => _bookable = v),
                title: Text(l.hostCanBook),
                subtitle: Text(l.hostCanBookSubtitle),
              ),
              if (_bookable)
                SizedBox(
                  width: 220,
                  child: DashField(
                    controller: _maxPeople,
                    label: l.hostMaxPeople,
                    keyboard: TextInputType.number,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        DashCard(
          title: l.hostContactLocation,
          child: Column(
            children: [
              _pair(
                DashField(
                  controller: _phone,
                  label: l.hostContactPhone,
                  hint: '+855 12 000 000',
                  keyboard: TextInputType.phone,
                ),
                DashField(
                  controller: _email,
                  label: l.contactEmail,
                  keyboard: TextInputType.emailAddress,
                ),
              ),
              gap,
              _pair(
                DashField(
                  controller: _lat,
                  label: l.hostLatitude,
                  hint: '13.4125',
                  keyboard: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                ),
                DashField(
                  controller: _lng,
                  label: l.hostLongitude,
                  hint: '103.8670',
                  keyboard: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  l.hostMapsTip,
                  style: GoogleFonts.workSans(
                    fontSize: 12,
                    color: dashInk(context).withValues(alpha: 0.6),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _side() {
    final l = _l;
    return Column(
      children: [
        DashCard(
          title: l.hostPhotos,
          trailing: TextButton.icon(
            onPressed: _pickPhotos,
            icon: const Icon(Icons.add_photo_alternate_outlined),
            label: Text(l.hostAdd),
          ),
          child: _photos.isEmpty && _newPhotos.isEmpty
              ? InkWell(
                  onTap: _pickPhotos,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    height: 140,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.saffron300),
                      color: AppColors.saffron50,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.cloud_upload_outlined,
                          color: AppColors.saffron500,
                          size: 32,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          l.hostClickToAddPhotos,
                          style: GoogleFonts.workSans(
                            fontWeight: FontWeight.w600,
                            color: AppColors.saffron600,
                          ),
                        ),
                        Text(
                          l.hostPhotoRules,
                          style: GoogleFonts.workSans(
                            fontSize: 12,
                            color: AppColors.inkSoft,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    for (final p in _photos)
                      _Thumb(
                        image: Image.network(p.url, fit: BoxFit.cover),
                        onRemove: () => _deleteSavedPhoto(p),
                      ),
                    for (final p in _newPhotos)
                      _Thumb(
                        image: Image.memory(p.bytes, fit: BoxFit.cover),
                        label: l.hostNewPhoto,
                        onRemove: () => setState(() => _newPhotos.remove(p)),
                      ),
                  ],
                ),
        ),
        const SizedBox(height: 16),
        DashCard(title: l.hostPreview, child: _preview()),
        const SizedBox(height: 16),
        _Note(icon: Icons.verified_user_outlined, text: l.hostWhatNext),
      ],
    );
  }

  /// Rough look of the card travelers will see in the app.
  Widget _preview() {
    final ink = dashInk(context);
    final Widget image;
    if (_newPhotos.isNotEmpty && _photos.isEmpty) {
      image = Image.memory(_newPhotos.first.bytes, fit: BoxFit.cover);
    } else if (widget.place?.imageUrl != null) {
      image = Image.network(widget.place!.imageUrl!, fit: BoxFit.cover);
    } else {
      image = const ColoredBox(color: AppColors.saffron100);
    }
    final price = num.tryParse(_price.text.trim());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: AspectRatio(aspectRatio: 16 / 10, child: image),
        ),
        const SizedBox(height: 10),
        Text(
          _name.text.trim().isEmpty ? _l.hostPreviewName : _name.text.trim(),
          style: GoogleFonts.fraunces(fontSize: 20, color: ink),
        ),
        const SizedBox(height: 4),
        Text(
          _desc.text.trim().isEmpty ? _l.hostPreviewDesc : _desc.text.trim(),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.workSans(
            fontSize: 13,
            color: ink.withValues(alpha: 0.7),
          ),
        ),
        if (price != null) ...[
          const SizedBox(height: 8),
          Text(
            _l.hostFromPrice(dashMoney(price)),
            style: GoogleFonts.workSans(
              fontWeight: FontWeight.w600,
              color: AppColors.saffron500,
            ),
          ),
        ],
      ],
    );
  }
}

class _Thumb extends StatelessWidget {
  final Widget image;
  final String? label;
  final VoidCallback onRemove;
  const _Thumb({required this.image, required this.onRemove, this.label});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 96,
      height: 96,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(10), child: image),
          if (label != null)
            Positioned(
              left: 6,
              bottom: 6,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: AppColors.saffron400,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  label!,
                  style: const TextStyle(color: Colors.white, fontSize: 11),
                ),
              ),
            ),
          Positioned(
            right: 4,
            top: 4,
            child: Material(
              color: Colors.black54,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onRemove,
                child: const Padding(
                  padding: EdgeInsets.all(4),
                  child: Icon(Icons.close, size: 16, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Note extends StatelessWidget {
  final IconData icon;
  final String text;
  const _Note({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.saffron50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.saffron200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppColors.saffron600),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.workSans(fontSize: 13, color: AppColors.ink),
            ),
          ),
        ],
      ),
    );
  }
}
