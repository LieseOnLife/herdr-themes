# Herdr themes

Color themes for the [Herdr](https://herdr.dev) app.

## herdr-pink

A light pink theme. Sidebars and bars are a darker pink than the terminals, and bright pink marks what should catch your eye: project headers, the active tab, the cursor, and agents waiting on you.

![herdr-pink: an illustration drawn from the theme's colors](preview/herdr-pink.svg)

The preview is drawn from the theme's colors, not a screenshot.

## Install

```sh
git clone https://github.com/LieseOnLife/herdr-themes.git
cd herdr-themes
./install.sh
```

The installer copies `themes/*.json` into `${HERDR_APP_HOME:-$HOME/.config/herdr-app}/themes/`. It replaces only themes it installed itself, so rerun it to update them. Without cloning, download the one file instead:

```sh
mkdir -p ~/.config/herdr-app/themes
curl -fsSL https://raw.githubusercontent.com/LieseOnLife/herdr-themes/main/themes/herdr-pink.json \
  -o ~/.config/herdr-app/themes/herdr-pink.json
```

Then pick **herdr-pink** in Herdr's theme menu, or set it in `~/.config/herdr-app/settings.json`:

```json
{ "theme": "herdr-pink" }
```

A plain name applies in both light and dark mode; `{ "light": "herdr-pink", "dark": "graphite" }` uses it only in light mode. Herdr reloads both files live. `settings.json`'s theme shows only in layouts that don't set their own; the theme menu sets the shown layout's theme, which wins over `settings.json`.

Terminal programs that assume a dark background may pick colors that are hard to read on pink. Herdr's `minimum_contrast` setting raises text contrast when that happens.

## License

MIT
