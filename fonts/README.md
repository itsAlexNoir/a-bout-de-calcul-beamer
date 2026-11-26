# Fonts

| File | Family | Licence |
|---|---|---|
| `IBMPlexSans-*.otf` | IBM Plex Sans 1.1 (Regular, Italic, SemiBold, Bold and italics) | SIL OFL 1.1, `OFL-IBM-Plex.txt` |
| `IBMPlexMono-*.otf` | IBM Plex Mono 1.1 (Regular, Italic, Medium) | SIL OFL 1.1, `OFL-IBM-Plex.txt` |
| `Jost-SemiBold.ttf`, `Jost-Bold.ttf`, `Jost-ExtraBold.ttf` | Jost, by Owen Earl | SIL OFL 1.1, `OFL-Jost.txt` |

The three Jost weights are static instances of the Google Fonts variable font, made by `scripts/get-fonts.sh` (wght 600, 700, 800). Jost has no Greek letters; the theme sets Greek in display text in IBM Plex Sans Bold. If the Jost files are removed, titles fall back to TeX Gyre Adventor.

The theme looks these files up by name, so they can also be installed system-wide instead.
