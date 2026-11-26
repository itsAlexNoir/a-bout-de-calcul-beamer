# Usage — every command

Load the theme with `\usetheme{abdc}` after `\documentclass[10pt, aspectratio=169]{beamer}`. Use `9pt` for dense, data-heavy talks (the Aim 1 deck does).

## Theme options

```latex
\usetheme[chapterword=Chapter, chaptercards=true, footer=true]{abdc}
\abdcset{chapterword=Capítulo}     % change later in the preamble
```

| Option | Default | Effect |
|---|---|---|
| `chapterword` | `Chapitre` | word on chapter cards and kickers |
| `chaptercards` | `true` | a Noir chapter card at each `\section` / `\chapitre` |
| `footer` | `true` | hairline footer with `\source{}` left and the frame number right |

## Structure

| Command | What it makes |
|---|---|
| `\titlekicker{…}` | small uppercase line above the title on the cover |
| `\maketitle` | the cover: title block bottom-left, colour blocks right |
| `\chapitre{Name}{Line}` | `\section{Name}` plus a Noir chapter card: red numeral, `CHAPITRE n — NAME`, the line in uppercase. Frames after it get the kicker `CHAPITRE n — NAME` automatically |
| `\section{Name}` | the same card without the line |
| `\intertitle[notes]{TEXT}` | a full Noir title card, uppercase, bottom-left. Split a sentence over 2–3 cards. `\\` breaks lines |
| `\finframe[notes]` | closing card, “FIN.” |
| `\begin{frame}[noir]{…}` | any frame in the Noir register |

## Inside a frame

| Command | What it does |
|---|---|
| `\kicker{…}` | override the small line above this frame's title (`\kicker{}` removes it) |
| `\source{…}` | footer text for this frame: citation, data note |
| `\rouge{…}` | the accent. One word per title, one number per frame |
| `\bleu{…}` | second accent: model, prediction, parameters |
| `\muted{…}` | secondary text colour |
| `\highlight{…}` | jaune highlighter behind a phrase or number |
| `\labeltext{…}` | small uppercase label (legends, panel labels) |
| `\metric[colour]{value}{label}` | headline number in Plex Mono with a caption |
| `\databar[h]{length}{colour}` | an inline horizontal bar (quick bar charts) |
| `\swatch{colour}` | a legend key square |
| `\thead{…}` | bold table header cell |
| `\codecomment{…}` | a `# comment` line in a code panel |

Colours you can name anywhere: `ink`, `muted`, `ground`, `raised`, `rulecolor`, `rouge`, `bleu`, `jaune` (these switch automatically on Noir frames), and the fixed tokens `abdc-data1…4`, `abdc-seq1…5`.

## Environments

```latex
\begin{codepanel}            % raised panel, Plex Mono
  \codecomment{interaction score}\\
  \(\varepsilon\)(a,b) = f(ab) − f(a)·f(b)
\end{codepanel}

\begin{panel}                % raised card for a block of text
  {\color{rouge}\labeltext{Stage 1}}\par
  {\abdcdisplay\large Learn f(ab)}\par
  A graph model trained on …
\end{panel}

\begin{takehome}             % jaune box, once per talk
  Stage 1 predicts DMF well, but …
\end{takehome}
```

All three take tcolorbox options in `[…]`, e.g. `\begin{codepanel}[fontupper=\ttfamily\small]`.

Plex Mono has no Greek letters: write Greek in code panels as math, `\(\alpha\)`.

## Tables

Use `booktabs` (`\toprule`, `\midrule`, `\bottomrule`) and `tabularx`; X columns are ragged-right. Numbers: `siunitx` (`\SI{2.1 \pm 0.2}{\hour}`, `S` columns). End a table with `\par` before any text that follows it.

## Plots (pgfplots)

```latex
\begin{axis}[abdc, width=\linewidth, height=46mm, xlabel={Time (h)}, ylabel={Hes1}]
  \addplot table {data.dat};          % colour 1: bleu, circles
  \addplot table {other.dat};         % colour 2: rouge, squares
\end{axis}
```

- `abdc` — axis style: left axes in the rule colour, Plex tick labels, house cycle list (bleu, rouge, ochre, gray; each with its own marker or dash).
- `abdc heatmap=div` — diverging map bleu → paper → rouge for signed values (centre the limits on zero: `point meta min=-3, point meta max=3`).
- `abdc heatmap=seq` — sequential blue map for unsigned values.
- Colour maps alone: `colormap name=abdc-div` or `abdc-seq`.

Inside a frame, read inline data from a file (`table {figures/x.dat}`): beamer removes newlines from frame bodies.

## Networks (TikZ)

```latex
\begin{tikzpicture}[x=11mm, y=11mm]
  \node[gene] (a) at (0,0) {TNF};
  \node[hub]  (b) at (2,0) {NFKB1};    % the node the slide is about
  \draw[act] (a) -- (b);               % activation: rouge, arrowhead
  \draw[inh] (b) to[bend left] (a);    % inhibition: bleu, flat bar
\end{tikzpicture}
```

Also `flow` (a black process arrow) and `abdc box` (a raised text box for pipelines).

## Speaker notes

Write `\note{…}` inside a frame (or pass notes to `\intertitle[…]` / `\finframe[…]`). The normal build hides them. Build `main-notes.pdf` with slides and notes side by side:

```bash
make notes T=talks/<name>
# or, in the deck folder:
latexmk -usepretex="\def\abdcnotes{}" -jobname=main-notes main.tex
```

Present `main-notes.pdf` with a dual-screen PDF presenter, e.g. [pympress](https://github.com/Cimbali/pympress) or [dspdfviewer](https://dspdfviewer.danny-edel.de/).

## Fonts in your own commands

`\abdcdisplay` (Jost Bold), `\abdcdisplaysemi` (SemiBold), `\abdcdisplayheavy` (ExtraBold), `\abdcmonomedium` (Plex Mono Medium), `\ttfamily` (Plex Mono), `\sffamily` (Plex Sans, the default).
