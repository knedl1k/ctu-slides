# CTU Slides — Typst Presentation Template

A clean 16:9 presentation template in the visual style of the Czech Technical
University in Prague, written in [Typst](https://typst.app).

## Quick Start

1. **Get Typst** (0.14+ recommended, tested with 0.15.1), or you can of course
   use the web version.

2. **Get *Technika* Font**:
   [OTF Technika](https://campuscvut.sharepoint.com/:u:/r/sites/inforek-ma/ma_GrafickyManual/Jednotny%20vizualni%20styl%20CVUT/Fonty/OTF%20Technika.zip?d=we8791298f93440498d6d76533a8e9bee&csf=1&web=1&e=8YEt34)
   available at Inforek. More info on
   <https://www.cvut.cz/logo-a-graficky-manual>. Export it to `fonts/` directory
   inside the repo's root.

3. **Build:**

   ```sh
   make            # -> main.pdf
   make watch      # recompile on every save
   ```

4. **Edit `main.typ`.** That's it.

> [!IMPORTANT]
> Typst only sees the bundled **Technika** font if it is told where to look.
> `make` does this for you (`--font-path fonts`). If you call Typst directly,
> use `typst compile --font-path fonts main.typ`. Without it you get the
> warning `unknown font family: technika` and a fallback font.

The first compilation downloads the [CeTZ](https://typst.app/universe/package/cetz)
package used by the example diagrams, so you need internet access once.

### Editor / Other Ways to Compile

| Tool | What to do |
| --- | --- |
| **VS Code / Cursor / VSCodium** | Install the recommended *Tinymist* extension; the font path is already set in `.vscode/settings.json`. PDF is exported on save. |
| **typst.app (web)** | Upload the whole folder; fonts in the project are picked up automatically. |
| **Plain CLI** | `typst compile --font-path fonts main.typ` / `typst watch --font-path fonts main.typ` |
| **Any shell** | `export TYPST_FONT_PATHS=$PWD/fonts`, then plain `typst compile main.typ` works (direnv users: `.envrc` does this). |
| **Install the font system-wide** | Copy `fonts/*.otf` to `~/.local/share/fonts` (Linux) |

Run `make fonts` to check that Typst sees Technika.

## Repository Layout

```text
main.typ               # your presentation (currently the example)
template/
  ctu-slides.typ       # the template itself
  logos/               # CTU and FEE logos used by the template
fonts/                 # Technika font family
example/               # images, figures and diagrams of the example talk
Makefile, .vscode/     # build & editor configuration
```

**Starting your own talk:** replace the slides in `main.typ`, remove the two
`example/…` imports at the top and delete the `example/` folder. Put your own
images wherever you like (e.g. `images/`) and reference them relative to
`main.typ`.

## Usage

```typ
#import "template/ctu-slides.typ": *

#show: ctu-slides.with(
  title: [Title of the Talk],
  subtitle: [Bachelor's Thesis Defence],   // optional
  author: "Jane Doe",
  supervisor: [Ing. John Smith, Ph.D.],    // optional
  date: "June 2026",                       // optional
  institute: [Czech Technical University in Prague \ Faculty of Electrical Engineering],
  lang: "en",                              // "cs" = Czech hyphenation & labels
)

#slide(title: [Motivation])[
  === Context
  - First point
  - Second point
]

#final-slide(title: [Thank you for your attention])[
  #align(center + horizon, text(40pt)[*Questions?*])
]
```

The title slide is generated automatically from the metadata.

### `ctu-slides` Options

| Option | Default | Meaning |
| --- | --- | --- |
| `title`, `author` | placeholders | Shown on the title slide and in PDF metadata. |
| `subtitle`, `supervisor`, `date`, `institute` | `none` | Optional title-slide lines; `none` hides them. |
| `short-author` | `author` | Name in the slide footer. |
| `lang` | `"en"` | `"en"` or `"cs"`: hyphenation, \"Supervisor\" / \"Vedoucí práce\", \"Fig.\" / \"Obr.\". |
| `title-logo`, `logo`, `logo-negative` | CTU / FEE logos | Override with e.g. `logo: image("my-logo.svg")`. |
| `title-slide` | `true` | Set `false` to place `#title-slide()` yourself. |

### Slides and Helpers

| Function | Purpose |
| --- | --- |
| `slide(title: [...])[body]` | Standard content slide. |
| `final-slide(title: [...])[body]` | Blue inverted slide (thank-you / questions). |
| `title-slide()` | Title slide (only with `title-slide: false`). |
| `progress-bar([Label], 87.5%, fill: ctu-pale-blue)` | Horizontal percentage bar. |
| `icon(image("logo.svg"))` | Image scaled to the text height, inline. |

Colours: `ctu-blue`, `ctu-light-blue`, `ctu-pale-blue`, `ctu-grey`,
`ctu-light-grey`, `ctu-black`, `ctu-red`.

Tips:

- `=`, `==`, `===` headings inside a slide render as bold subheadings.
- Footnotes (`#footnote[...]`) appear at the bottom of the slide; for a source
  used repeatedly, define it once: `#let src = footnote[...]` and write `#src`.
- Content that does not fit on a slide flows onto the next page; shrink images
  or split the slide.

## License Notes

The Technika font, the CTU and the FEE logos are part of the CTU visual identity
and are intended for use by CTU students and staff according to CTU rules.\
Example card images are © Wizards of the Coast, obtained via the Scryfall API.
