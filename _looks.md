# Site looks: notes for later

Files starting with `_` aren't published, so this note stays private to the repo.

**Current look (live since Dec. 20, 2026):** "Merged": Lux theme + trestles layout.
Trey's note: *the dark color is elegant but kind of grim. Might want to swap it back.*

A look is three settings:

1. **Theme**: `_quarto.yml`, under `format: html: theme:` (the line above `- custom.scss`)
2. **Home page layout**: `index.qmd`, the `template:` line under `about:`
3. **Colors and fonts**: `custom.scss`

The research cards (`styles.css`) and the fade-in (`reveal.html`) work with every look.
They take their color from the theme's main color.

## The looks we tried

| # | Name | Theme | Layout | custom.scss |
|---|---|---|---|---|
| 1 | Original template | `cosmo` | `jolla` (centered round photo, `image-shape: round`) | template default (nothing turned on) |
| 2 | UM green | `cosmo` | `jolla` (centered round photo) | UM colors and fonts, see below |
| 3 | Classic academic | `litera` | `trestles` (photo beside bio) | template default |
| 4 | Elegant | `lux` | `solana` (photo on the right) | template default |
| 5 | Clean and modern | `flatly`, with a dark-mode switch (see below) | `trestles` | template default |
| 6 | Warm | `sandstone` | `solana` | UM green menu bar, see below |
| 7 | **Merged (current)** | `lux` | `trestles` | template default + heavier bold |

Trey's shortlist was #3, #4 and the merge. The merge won, but it may be too dark.

### Easy ways to make it less grim

- **Keep the merged layout, change the theme:** change `lux` to `litera` (look #3), or to `flatly` or `zephyr`.
- **Keep Lux, lighten the menu bar.** In `custom.scss`, under STEP 2:
  ```scss
  $navbar-bg: #ffffff;
  $navbar-fg: #1a1a1a;
  ```
- **Keep Lux, add one accent color**, for example UM green. In `custom.scss`:
  ```scss
  $primary: #005030;
  $navbar-bg: #005030;
  ```

### UM green settings (look #2)

In `custom.scss`, below `/*-- scss:defaults --*/`:
```scss
$primary: #005030;   // UM green
$navbar-bg: #005030;
$navbar-fg: #ffffff;
$navbar-hl: #F47321; // UM orange
@import url('https://fonts.googleapis.com/css2?family=Source+Sans+3:ital,wght@0,400;0,600;1,400&family=Source+Serif+4:wght@600&display=swap');
$font-family-sans-serif: 'Source Sans 3', sans-serif;
$headings-font-family: 'Source Serif 4', Georgia, serif;
```
and below `/*-- scss:rules --*/`:
```scss
h2 { color: #005030; }
```
That whole file is saved in git: `git show eb17194:custom.scss`.
Look #2 also used a green favicon: change `fill="#1a1a1a"` to `fill="#005030"` in `images/favicon.svg`.

### Dark-mode switch (look #5)

In `_quarto.yml`, replace the two `theme:` lines with:
```yaml
    theme:
      light: [flatly, custom.scss]
      dark: [darkly, custom.scss]
```

### Layout settings

In `index.qmd`, under `about:`:
- `trestles` and `solana` look best with `image-shape: rounded` and `image-width: 16em`
- `jolla` looks best with `image-shape: round` (remove the `image-width` line)

To preview before pushing: run `quarto preview` in this folder (or click Render in RStudio).
