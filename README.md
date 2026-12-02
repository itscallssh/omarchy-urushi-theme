# Urushi

An Omarchy theme after Japanese lacquerware.

Urushi is the lacquer of old Japanese bowls and boxes: polished black,
vermilion *shu*, and gold dust (*kinpun*) scattered into the wet surface. This
theme brings those materials to the desktop: warm black lacquer for the
background, ivory text, vermilion and gold leaf for the highlights, and four
original 4K backgrounds. Each one has its own intro and a seamless loop.

![Urushi on the desktop](preview.png)

![Tsuki](backgrounds/1-tsuki.jpg)

| Nagashi | Yama | Nami |
| --- | --- | --- |
| ![Nagashi](backgrounds/2-nagashi.jpg) | ![Yama](backgrounds/3-yama.jpg) | ![Nami](backgrounds/4-nami.jpg) |

## What you get

- **Palette**: warm lacquer black (`#140e0d`), ivory text (`#eee4d3`), a
  vermilion accent (`#ec6a48`) and a soft, readable terminal palette: shu red,
  gold, persimmon, moss, celadon, indigo and plum. Every colour reads at 5:1 or
  better on the background.
- **Gold leaf border**: the focused window's border runs from gold leaf to
  vermilion lacquer and back, and turns slowly around the window, once every
  ten seconds. A warm halo of the same colours turns with it, and a thin sheen
  sits inside, like light on polished lacquer.
- **Brushstroke motion**: windows sweep up into place and slow down without
  overshooting, close with a short fade, and workspaces slide vertically with
  a soft fade.
- **Shell**: menus, the launcher and the lock screen are lacquer cards framed
  in gold leaf and vermilion.
- **Backgrounds**: four, all 3840x2160, each with a 4K intro and a seamless
  12-second loop:
  1. **Tsuki** (moon): an ivory moon over a lacquer sea, with vermilion haze
     drifting across it. The intro raises the moon out of the sea; the loop
     drifts the haze and breaks the moonlight on the water.
  2. **Nagashi**: *suminagashi*, gold and vermilion ink rings floated on black
     lacquer. The intro drops the ink and lets the rings spread and swirl; the
     loop keeps them breathing.
  3. **Yama** (mountains): ranges fading into vermilion mist at dusk, each
     ridge lit with a gold rim. The intro raises the ranges out of the mist,
     back to front; the loop moves the mist through the valleys.
  4. **Nami** (waves): maki-e waves outlined in gold under a vermilion sun.
     The intro rolls the waves in and lifts the sun; the loop keeps them
     rolling.

Gold dust drifts and twinkles in every loop.

## Install

Clone it straight into your themes, drop the `.git` folder, and apply it:

```bash
git clone --depth 1 https://github.com/itscallssh/omarchy-urushi-theme ~/.config/omarchy/themes/urushi
rm -rf ~/.config/omarchy/themes/urushi/.git
omarchy theme set urushi
```

The turning border, halo, sheen and window motion live in `hyprland.lua`.
Omarchy drops a theme's Lua when the theme is installed with
`omarchy theme install <git url>` (anything cloned with a `.git` folder), so
install it as above, without the `.git` folder. Installed from git, Urushi
still has its palette, its gold leaf borders and shell, and its backgrounds,
intros and loops, but the border stands still.

## Notes

- Intros play when you log in, switch to Urushi, or pick one of its
  backgrounds. `omarchy theme bg intro toggle` turns them off on their own.
- Appearance > Animations turns every animation here off, the turning border
  and the loops included.
- Omarchy pauses the background loops on battery by itself; the border keeps
  turning. If you want it still on a laptop, turn animations off.
- Needs Hyprland 0.57 or newer for the inner sheen (`decoration.glow`) and the
  turning halo.

## License

MIT. See [LICENSE](LICENSE).
