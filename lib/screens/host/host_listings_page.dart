import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/host_repository.dart';
import '../../models/host_place.dart';
import '../../theme/app_colors.dart';
import '../../widgets/host/dash_widgets.dart';
import 'host_shell.dart';

/// All my listings (Figma "My List"), with status, edit and delete.
class HostListingsPage extends StatefulWidget {
  final void Function(HostPage page, {HostPlace? editing}) onGo;
  const HostListingsPage({super.key, required this.onGo});

  @override
  State<HostListingsPage> createState() => _HostListingsPageState();
}

class _HostListingsPageState extends State<HostListingsPage> {
  late Future<List<HostPlace>> _future;
  String _query = '';
  String? _status; // null = all

  @override
  void initState() {
    super.initState();
    _future = HostRepository.myPlaces();
  }

  void _reload() => setState(() {
    _future = HostRepository.myPlaces();
  });

  Future<void> _delete(HostPlace p) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete “${p.name}”?'),
        content: const Text(
          'This removes the listing, its photos, bookings and reviews. '
          'It cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Keep it'),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFC0392B),
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await HostRepository.deletePlace(p.id);
      if (!mounted) return;
      showDashMessage(context, 'Listing deleted.');
      _reload();
    } catch (e) {
      if (mounted) showDashMessage(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DashPageHeader(
          title: 'My listings',
          subtitle:
              'New and edited listings are checked by an admin before '
              'travelers can see them.',
          actions: [
            DashButton(
              label: 'New listing',
              icon: Icons.add,
              onPressed: () => widget.onGo(HostPage.newListing),
            ),
          ],
        ),
        FutureBuilder<List<HostPlace>>(
          future: _future,
          builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting) {
              return const Padding(
                padding: EdgeInsets.all(60),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (snap.hasError) {
              return DashCard(
                child: DashEmpty(
                  icon: Icons.cloud_off,
                  title: "Couldn't load your listings",
                  message: '${snap.error}',
                  action: DashButton(label: 'Try again', onPressed: _reload),
                ),
              );
            }
            final all = snap.data!;
            if (all.isEmpty) {
              return DashCard(
                child: DashEmpty(
                  icon: Icons.add_business_outlined,
                  title: 'No listings yet',
                  message:
                      'Add your first tour, restaurant or activity. '
                      'It goes live once an admin approves it.',
                  action: DashButton(
                    label: 'Create a listing',
                    icon: Icons.add,
                    onPressed: () => widget.onGo(HostPage.newListing),
                  ),
                ),
              );
            }
            final q = _query.toLowerCase();
            final list = all
                .where((p) => _status == null || p.status == _status)
                .where((p) => p.name.toLowerCase().contains(q))
                .toList();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _toolbar(all),
                const SizedBox(height: 16),
                if (list.isEmpty)
                  const DashCard(
                    child: DashEmpty(
                      icon: Icons.search_off,
                      title: 'No listings match',
                    ),
                  )
                else
                  LayoutBuilder(
                    builder: (context, c) {
                      const gap = 16.0;
                      final cols = (c.maxWidth / 300).floor().clamp(1, 4);
                      final w = (c.maxWidth - gap * (cols - 1)) / cols;
                      return Wrap(
                        spacing: gap,
                        runSpacing: gap,
                        children: [
                          for (final p in list)
                            SizedBox(
                              width: w,
                              child: _ListingCard(
                                place: p,
                                onEdit: () => widget.onGo(
                                  HostPage.newListing,
                                  editing: p,
                                ),
                                onDelete: () => _delete(p),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _toolbar(List<HostPlace> all) {
    int count(String s) => all.where((p) => p.status == s).length;
    final filters = <(String?, String)>[
      (null, 'All (${all.length})'),
      ('approved', 'Live (${count('approved')})'),
      ('pending', 'Pending (${count('pending')})'),
      ('rejected', 'Rejected (${count('rejected')})'),
      if (count('suspended') > 0)
        ('suspended', 'Suspended (${count('suspended')})'),
    ];
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        SizedBox(
          width: 280,
          child: TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'Search my listings',
              prefixIcon: const Icon(Icons.search),
              isDense: true,
              filled: true,
              fillColor: dashCard(context),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(22),
                borderSide: const BorderSide(color: AppColors.line),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(22),
                borderSide: const BorderSide(color: AppColors.line),
              ),
            ),
          ),
        ),
        for (final (value, label) in filters)
          ChoiceChip(
            label: Text(label),
            selected: _status == value,
            selectedColor: AppColors.saffron100,
            onSelected: (_) => setState(() => _status = value),
          ),
      ],
    );
  }
}

class _ListingCard extends StatelessWidget {
  final HostPlace place;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  const _ListingCard({
    required this.place,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final p = place;
    final ink = dashInk(context);
    final muted = ink.withValues(alpha: 0.65);
    const fallback = DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.saffron200, AppColors.saffron400],
        ),
      ),
      child: Center(
        child: Icon(Icons.image_outlined, color: Colors.white, size: 36),
      ),
    );
    final cat = p.category.isEmpty
        ? ''
        : p.category[0].toUpperCase() + p.category.substring(1);

    return Material(
      color: dashCard(context),
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onEdit,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 10,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  p.imageUrl == null
                      ? fallback
                      : Image.network(
                          p.imageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => fallback,
                        ),
                  Positioned(
                    left: 10,
                    top: 10,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: StatusChip(p.status),
                    ),
                  ),
                  if (p.photos.isNotEmpty)
                    Positioned(
                      right: 10,
                      bottom: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '${p.photos.length} photo${p.photos.length == 1 ? '' : 's'}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 6, 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    p.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.workSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: ink,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    [
                      if (cat.isNotEmpty) cat,
                      if (p.mood != null) p.mood!,
                      p.price == null
                          ? 'No price'
                          : '${dashMoney(p.price!)} / person',
                      p.bookable ? 'Bookable' : 'Not bookable',
                    ].join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.workSans(fontSize: 12, color: muted),
                  ),
                  if (p.status == 'rejected' && p.rejectReason != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        'Admin: ${p.rejectReason}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.workSans(
                          fontSize: 12,
                          color: const Color(0xFF9B2C20),
                        ),
                      ),
                    ),
                  Row(
                    children: [
                      TextButton.icon(
                        onPressed: onEdit,
                        icon: const Icon(Icons.edit_outlined, size: 18),
                        label: const Text('Edit'),
                      ),
                      const Spacer(),
                      IconButton(
                        tooltip: 'Delete',
                        onPressed: onDelete,
                        icon: Icon(Icons.delete_outline, color: muted),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
