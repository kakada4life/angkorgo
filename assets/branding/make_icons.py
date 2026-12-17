"""Draws the AngkorGo app icon (the temple logo from the login screen) and
writes every size Android, iPhone and the website need.

Run from the project folder:  python3 assets/branding/make_icons.py
Needs Python with Pillow (pip install pillow) and Flutter installed.
"""
import os, shutil, subprocess
from PIL import Image, ImageDraw, ImageFont

FLUTTER = os.path.dirname(os.path.dirname(os.path.realpath(shutil.which('flutter'))))
FONT = os.path.join(FLUTTER, 'bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf')
TEMPLE = chr(0xf0588)  # Icons.temple_hindu, same as the login screen
TOP, BOTTOM = (0xE4, 0xA0, 0x2E), (0xB3, 0x6A, 0x06)  # saffron300 -> saffron500
HERE = 'assets/branding'


def draw(size, glyph_frac, background=True, circle=False):
    s = size * 4  # draw big, then shrink for smooth edges
    img = Image.new('RGBA', (s, s), (0, 0, 0, 0))
    if background:
        grad = Image.new('RGBA', (1, s))
        for y in range(s):
            t = y / (s - 1)
            grad.putpixel((0, y), tuple(int(a + (b - a) * t) for a, b in zip(TOP, BOTTOM)) + (255,))
        grad = grad.resize((s, s))
        if circle:
            mask = Image.new('L', (s, s), 0)
            ImageDraw.Draw(mask).ellipse((0, 0, s - 1, s - 1), fill=255)
            img.paste(grad, (0, 0), mask)
        else:
            img = grad
    font = ImageFont.truetype(FONT, int(s * glyph_frac))
    d = ImageDraw.Draw(img)
    l, t, r, b = d.textbbox((0, 0), TEMPLE, font=font)
    d.text(((s - (r - l)) / 2 - l, (s - (b - t)) / 2 - t - s * 0.01), TEMPLE, font=font, fill='white')
    return img.resize((size, size), Image.LANCZOS)


def save(img, path, size, rgb=False):
    out = img.resize((size, size), Image.LANCZOS)
    if rgb:  # iPhone icons must not have transparency
        out = out.convert('RGB')
    out.save(path)


square = draw(1024, 0.60)                       # iPhone, Play Store, maskable web icon
round_ = draw(1024, 0.60, circle=True)          # old Android launchers, website
fore = draw(1024, 0.40, background=False)       # Android 8+ adaptive icon (safe zone)
square.save(f'{HERE}/icon.png'); round_.save(f'{HERE}/logo_round.png'); fore.save(f'{HERE}/icon_foreground.png')

# Android
res = 'android/app/src/main/res'
for folder, px in {'mdpi': 48, 'hdpi': 72, 'xhdpi': 96, 'xxhdpi': 144, 'xxxhdpi': 192}.items():
    save(round_, f'{res}/mipmap-{folder}/ic_launcher.png', px)
    save(fore, f'{res}/mipmap-{folder}/ic_launcher_foreground.png', px * 108 // 48)
os.makedirs(f'{res}/mipmap-anydpi-v26', exist_ok=True)
with open(f'{res}/mipmap-anydpi-v26/ic_launcher.xml', 'w') as f:
    f.write('<?xml version="1.0" encoding="utf-8"?>\n'
            '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
            '    <background android:drawable="@color/ic_launcher_background"/>\n'
            '    <foreground android:drawable="@mipmap/ic_launcher_foreground"/>\n'
            '</adaptive-icon>\n')
with open(f'{res}/values/ic_launcher_background.xml', 'w') as f:
    f.write('<?xml version="1.0" encoding="utf-8"?>\n<resources>\n'
            '    <color name="ic_launcher_background">#D9840A</color>\n</resources>\n')

# iPhone: sizes come from the file names, e.g. Icon-App-60x60@3x.png = 180 px
ios = 'ios/Runner/Assets.xcassets/AppIcon.appiconset'
for name in os.listdir(ios):
    if name.endswith('.png'):
        base, scale = name[len('Icon-App-'):-len('x.png')].split('@')
        save(square, f'{ios}/{name}', round(float(base.split('x')[0]) * int(scale)), rgb=True)

# Website
save(round_, 'web/favicon.png', 64)
save(round_, 'web/icons/Icon-192.png', 192)
save(round_, 'web/icons/Icon-512.png', 512)
save(draw(1024, 0.48), 'web/icons/Icon-maskable-192.png', 192)
save(draw(1024, 0.48), 'web/icons/Icon-maskable-512.png', 512)
print('Icons updated.')
