# À bout de calcul — a Beamer theme for scientific talks

Clean, paper-white slides for the science, with Godard-style black intertitles and numbered chapter cards for the structure of the talk — and a matching A0 poster template. Built on [moloch](https://ctan.org/pkg/moloch), the maintained successor of metropolis, and on the current LaTeX stack: LuaLaTeX, `fontspec`, `unicode-math`, `pgfplots`, `tcolorbox`, `booktabs`, `siunitx`.

It is the LaTeX version of the *À bout de calcul* design system (Jost, IBM Plex, red / blue / yellow on paper and black).

![Template pages](docs/preview.png)

<img src="docs/poster-preview.png" alt="A0 poster template" width="360">

## What is in the repository

```
theme/                       the theme: copy this folder (or point TEXINPUTS at it)
  beamerthemeabdc.sty          slide theme, on top of moloch
  beamerthemeabdcposter.sty    poster theme, on top of beamerposter (A0/A1/A2)
  abdc-components.sty          accents, boxes, metrics, tables shared by both
  beamercolorthemeabdc.sty     colour tokens, Papier and Noir registers
  beamerfontthemeabdc.sty      Jost / IBM Plex Sans / IBM Plex Mono, with fallbacks
  abdc-plots.sty               pgfplots and TikZ styles (also usable in standalone figures)
  abdc.mplstyle                matplotlib style, so Python figures match the slides
fonts/                       IBM Plex Sans, IBM Plex Mono and Jost (all OFL)
template/                    starter deck showing every slide type — copy it for a new talk
talks/2026-11-aim1-rewire/   "Aim 1 Rewire — Preliminary results", 32 slides with speaker notes
posters/template/            A0 portrait poster: Noir title band, numbered sections, take-home band
posters/template-landscape/  the same poster in A0 landscape, four columns
docs/usage.md                every command and environment, with examples
docs/design-rules.md         how to write and lay out slides in this system
scripts/                     get-fonts.sh / get-fonts.ps1: re-download Jost if it is missing
.github/workflows/build.yml  builds every deck on push and attaches the PDFs
```

## Requirements

- A recent TeX distribution: **TeX Live 2024 or newer** (or MiKTeX, up to date). `moloch` must be installed (it is in TeX Live since 2024; on MiKTeX it installs on first use).
- **LuaLaTeX** (recommended) or XeLaTeX. pdfLaTeX does not work: the theme uses OpenType fonts.
- `latexmk` (ships with TeX Live and MiKTeX; MiKTeX needs Perl).

### Fonts

| Role | Font | Where it comes from |
|---|---|---|
| Titles, intertitles, kickers | **Jost** (SemiBold, Bold, ExtraBold) | included in `fonts/` |
| Text | **IBM Plex Sans** | included in `fonts/` |
| Code, numbers | **IBM Plex Mono** | included in `fonts/` |
| Equations | Latin Modern Math | in every TeX distribution |

The theme finds fonts by file name in `fonts/`, next to your `.tex` file, or installed on the system. **If Jost is missing, titles fall back to TeX Gyre Adventor** (a free Futura-like face that comes with TeX Live), so the decks always compile. The build log says which fonts were used: look for the line starting with `[abdc]`.

Jost has no Greek letters, so Greek in titles (the κ of NF-κB) is set in bold IBM Plex Sans automatically.

If the Jost files are missing (e.g. a copy of `theme/` without `fonts/`), get them again with:

```bash
# macOS / Linux (needs Python 3)
pip install fonttools
bash scripts/get-fonts.sh
```

```powershell
# Windows PowerShell (needs Python 3, e.g. miniforge)
pip install fonttools
powershell -ExecutionPolicy Bypass -File scripts\get-fonts.ps1
```

The script downloads Jost from the Google Fonts repository and writes `fonts/Jost-SemiBold.ttf`, `Jost-Bold.ttf` and `Jost-ExtraBold.ttf`. If it cannot download, get the Jost family from [fonts.google.com/specimen/Jost](https://fonts.google.com/specimen/Jost), unzip it, and copy those three files from its `static/` folder into `fonts/`. You can commit them: Jost is under the SIL Open Font License.

## Build

From the repository root:

```bash
make                       # build every deck (template + talks/*)
make talk T=talks/2026-11-aim1-rewire
make notes T=talks/2026-11-aim1-rewire   # main-notes.pdf: slides + speaker notes side by side
make new NAME=2027-01-lab-meeting        # copy the template to talks/2027-01-lab-meeting
make new-poster NAME=2027-iccsb          # copy the poster template to posters/2027-iccsb
make new-poster NAME=2027-iccsb LANDSCAPE=1   # ... the landscape one instead
make talk T=posters/template             # build one poster
make fonts                 # fetch Jost
make clean
```

Without `make` (e.g. on Windows), run `latexmk` inside the deck's folder:

```bash
cd talks/2026-11-aim1-rewire
latexmk                                    # main.pdf
latexmk -usepretex="\def\abdcnotes{}" -jobname=main-notes main.tex   # with notes
```

Each deck folder has a `.latexmkrc` that selects LuaLaTeX and finds `../theme` and `../fonts` by walking up the tree. To use XeLaTeX instead, set `ABDC_ENGINE=xelatex` in the environment.

**VS Code (LaTeX Workshop):** open the repository and build with the *latexmk (latexmkrc)* recipe; it picks up the `.latexmkrc` of the open file's folder.

**Overleaf:** upload the contents of `theme/` and `fonts/` (including the Jost files) into the project root, next to `main.tex`, and set the compiler to LuaLaTeX (Menu → Compiler).

## Start a new talk

```bash
make new NAME=2027-01-lab-meeting
```

or copy `template/` to `talks/<name>/` by hand. Then edit `main.tex`:

```latex
\documentclass[10pt, aspectratio=169]{beamer}   % 9pt for dense data talks
\usetheme{abdc}

\titlekicker{Aim 1 · Rewire · Lab meeting}
\title{A claim in sentence case, with one \rouge{red} word}
\subtitle{One line on what the talk shows}
\author{Alex de la Calle}
\institute{IBFG}
\date{\today}

\begin{document}
\maketitle

\chapitre{Problem}{The network changes with the environment.}   % Noir chapter card

\begin{frame}{Genetic interactions \rouge{change} with the environment}
  \source{Costanzo et al., Science 2021}                         % footer, left
  \begin{itemize}
    \item ...
  \end{itemize}
  \note{Speaker notes.}
\end{frame}

\intertitle[Optional notes]{Does it\\ \rouge{transfer?}}          % full Noir title card
\finframe
\end{document}
```

See [`docs/usage.md`](docs/usage.md) for every command (`\metric`, `\highlight`, `codepanel`, `panel`, `takehome`, network and heatmap styles, …) and [`docs/design-rules.md`](docs/design-rules.md) for how to write the slides.

## Posters

```bash
make new-poster NAME=2027-iccsb
```

```latex
\documentclass{beamer}
\usetheme[size=a0, orientation=portrait, columns=3]{abdcposter}   % a1 / a2 scale everything

\title{A claim in three lines,\\ with one \rouge{red} and one \bleu{blue} word}
\author{Alex de la Calle · Co-author · Senior author}
\institute{IBFG · Salamanca · email@usal.es}
\takehomemessage{The one or two sentences people should leave with.}
\posterfooter{References …}{github.com/your-lab/project}
\posterqr{https://github.com/your-lab/project}

\begin{document}
\begin{frame}[t]
\begin{postercolumns}
  \begin{column}{\postercol{1}}
    \postersection{Question}                       % numbered automatically: 1, 2, 3 …
    Text, \begin{codepanel}…\end{codepanel}
    \begin{posterfigure}{Fig.~1 — Caption.} … \end{posterfigure}
  \end{column}
  \begin{column}{\postercol{1}} … \end{column}
  \begin{column}{\postercol{1}} … \end{column}
\end{postercolumns}
\end{frame}
\end{document}
```

The title band, take-home band and footer are drawn by the theme. `\postercol{2}` spans two columns. Give figure heights as a fraction of `\textheight` (e.g. `height=0.25\textheight`), not of `\linewidth`, so they keep fitting when the column width changes. For landscape, start from `posters/template-landscape` (`orientation=landscape` defaults to four columns). Everything from the slides works on posters too (`\metric`, `\highlight`, tables, `[abdc]` plots, network styles), scaled for A0. See [`docs/usage.md`](docs/usage.md#posters).

## Figures

- **In LaTeX:** `\begin{axis}[abdc] … \end{axis}` gives the house axis style, colour cycle and legend; `abdc heatmap=div` / `abdc heatmap=seq` give heatmaps with the right colour maps; `gene`, `hub`, `act`, `inh` are TikZ styles for regulatory networks. Standalone figures can load `\usepackage{abdc-plots}` directly.
- **In Python:** `plt.style.use("theme/abdc.mplstyle")`, then save as PDF with a transparent background and include with `\includegraphics`.

## Licence

Theme, templates and scripts: MIT (see `LICENSE`). IBM Plex and Jost: SIL Open Font License 1.1 (see `fonts/`). moloch is LPPL / CC BY-SA and is not redistributed here.
