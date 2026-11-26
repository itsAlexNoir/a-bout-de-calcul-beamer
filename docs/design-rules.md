# Design rules

How to write and lay out slides with *À bout de calcul*. The same rules as the design system, translated to Beamer.

## Principles

1. **Two registers, never mixed.** Papier (light) for every frame that carries data, equations or argument. Noir only for intertitles, chapter cards and the closing card. A Noir frame has no figure; a Papier frame has no intertitle.
2. **One claim per frame.** The frame title is a full claim in sentence case (“Feedback delays create oscillations”), not a topic (“Results”).
3. **Colour is punctuation.** `\rouge{}` marks one thing per frame: a word in the title, a number, the series you argue for. `\bleu{}` is the model or prediction. `\highlight{}` (jaune) is a highlighter. Everything else is ink.
4. **Square cuts.** No rounded boxes. Circles belong to data: points, nodes, legend dots.

## Writing

- **Intertitles:** uppercase (automatic), at most four words. Split a sentence across consecutive cards: `THE CELL` → `DOES NOT` → `AVERAGE.` At most about six per 20-minute talk.
- **Chapter cards:** `\chapitre{Inference}{We do not observe the network.}` — number chapters 1, 2, 3; 3–5 chapters for a 20–30 minute talk.
- **French as seasoning:** *Chapitre*, *Fin*, the occasional title. All scientific content in the talk's language.
- **Titles:** sentence case, a verb, no full stop, one `\rouge{}` word.
- **Bullets:** at most four, at most two lines each, no nesting.
- **Numbers:** always with units (`\SI{48}{\hour}`), thousands separators (1,204 cells), uncertainty (0.93 ± 0.02, 95 % CI).
- **Voice:** first person plural (“we fit”). No exclamation marks, no emoji.
- **Citations:** in `\source{Author et al., Journal Year}` — the footer.

## Colour

| Name | Use |
|---|---|
| `ink` on `ground` | all text |
| `muted` | captions, footers, tick labels |
| `rulecolor` | hairlines, axes, table rules |
| `raised` | code panels, cards |
| `rouge` | one accent per frame; activation edges |
| `bleu` | model, prediction, parameters; inhibition edges |
| `jaune` | fill only — highlighter, one take-home box. Never text, never a thin line |

## Data

- Categorical series: `abdc-data1` (bleu: model), `abdc-data2` (rouge: observed), `abdc-data3` (ochre), `abdc-data4` (gray: control). Four per panel at most; facet beyond that. Each colour comes with its own marker or dash so plots survive grayscale.
- Sequential (expression, density, attention): `abdc-seq`. Diverging (log2FC, correlation, Δε): `abdc-div`, centred on zero.
- Networks: nodes are circles (`gene`), the node the claim is about is `hub` (jaune). Activation `act` (rouge, arrowhead), inhibition `inh` (bleu, bar). Never rely on red vs blue alone. At most 12 nodes on a frame; place nodes by hand, inputs left, outputs right.
- Axes in the rule colour, no gridlines unless values must be read, no chart borders, no 3D, no shadows.
- Export Python figures as PDF with a transparent background (`theme/abdc.mplstyle`).

## Typography

| Role | Face | Size at 10pt class |
|---|---|---|
| Intertitle | Jost ExtraBold, uppercase | 40 pt |
| Chapter numeral | Jost ExtraBold, rouge | 72 pt |
| Frame title | Jost Bold | 17 pt |
| Kicker | Jost SemiBold, uppercase, spaced | 6.5 pt |
| Body | IBM Plex Sans | 10 pt (9 pt for dense talks) |
| Headline number | IBM Plex Mono Medium | 22 pt |
| Code | IBM Plex Mono | 7.8 pt |
| Footer, captions | IBM Plex Sans, muted | 6–7.5 pt |
| Equations | Latin Modern Math | body size |

## Layout

- 16:9, 8 mm side margins. Content starts under the title; whitespace below is fine.
- Common splits: `columns` 0.56 / 0.40 (text / code or figure) or 0.62 / 0.33 (figure / takeaway).
- If a frame overflows, split it. Shrink type only as far as `\small`.
- Hard cuts only: no transitions, no builds beyond revealing a figure panel (`\pause`, `\only<2>`).

## Posters

- A0 portrait, Papier. Three columns, 24 mm gutters, 48 mm outer margins.
- Title band in Noir: the title is a claim, readable from 3 m, three lines at most; one rouge and one bleu word. No logos in the band; if an institution requires them, put them small in the footer, right.
- Sections are numbered (rouge numerals) and read top to bottom, left to right. 4–6 sections, one figure each.
- One jaune take-home band, above the footer. Nowhere else is jaune used behind text, except one `\highlight{}` on the key number.
- Nothing below 20 pt, including axis labels inside figures.
- Leave the same empty space at the bottom of each column rather than stretching figures to fill.
