// =============================================================================
//  CTU slides — a Typst presentation template in the CTU FEE visual style.
//
//  Usage (see main.typ for a complete example):
//
//    #import "template/ctu-slides.typ": *
//    #show: ctu-slides.with(title: [...], author: "...", ...)
//
//    #slide(title: [First slide])[ ... ]
//    #final-slide(title: [Thank you])[ ... ]
//
//  Requires the Technika font from the `fonts/` directory, see README.md.
// =============================================================================

// ---- Colour palette ---------------------------------------------------------

#let ctu-blue = rgb("#0065BD")
#let ctu-light-blue = rgb("#6AADE4")
#let ctu-pale-blue = rgb("#80B3DE")
#let ctu-grey = rgb("#9B9B9B")
#let ctu-light-grey = rgb("#C0C1C4")
#let ctu-black = rgb("#000000")
#let ctu-red = rgb("#C81E28")

// ---- Layout constants -------------------------------------------------------

#let _margin-x = 2cm
#let _header-top = 0.85cm // distance of the header band from the top edge
#let _header-height = 1.5cm // height of the header band (title + logo)
#let _logo-width = 3.9cm

// Localised strings, selected by the `lang` argument of `ctu-slides`.
#let _strings = (
    en: (supervisor: "Supervisor", figure: "Fig.", table: "Tab."),
    cs: (supervisor: "Vedoucí práce", figure: "Obr.", table: "Tab."),
)

// Presentation-wide configuration, filled in by `ctu-slides`.
#let _config = state("ctu-slides-config", none)

// ---- Internal building blocks -----------------------------------------------

// Title band at the top of a content slide, drawn in the page background so
// that it can be positioned absolutely, independent of the page margins.
#let _header(title, fg: ctu-blue, logo: none, accent: true) = {
    place(top + left, dx: _margin-x, dy: _header-top, block(
        width: 100% - 2 * _margin-x,
        height: _header-height,
        {
            if accent {
                place(left + horizon, dx: -0.5cm, rect(width: 5pt, height: 100%, fill: fg))
            }
            grid(
                columns: (1fr, auto),
                column-gutter: 1em,
                align: horizon,
                text(fill: fg, weight: "bold", size: 26pt, title), if logo != none { box(width: _logo-width, logo) },
            )
        },
    ))
}

// Footer: author on the left, slide number on the right.
#let _footer(fg: ctu-grey) = context {
    set text(fill: fg, size: 12pt, weight: "bold")
    grid(
        columns: (1fr, auto),
        _config.get().short-author, [#counter(page).display() / #counter(page).final().first()],
    )
}

// Common page set-up for all content slides.
#let _slide-page(title, fg: ctu-blue, fill: auto, logo-key: "logo", accent: true, body) = page(
    margin: (top: 3.2cm, bottom: 1.5cm, x: _margin-x),
    fill: fill,
    header: none,
    background: context _header(title, fg: fg, logo: _config.get().at(logo-key), accent: accent),
    footer: _footer(fg: if fill == auto { ctu-grey } else { fg }),
    body,
)

// ---- Public API: slides -----------------------------------------------------

// Title slide, generated automatically by `ctu-slides` (see `title-slide` below).
#let _title-slide() = context {
    let c = _config.get()
    page(margin: (top: 3cm, bottom: 2cm, x: _margin-x), header: none, footer: none, {
        set block(spacing: 0pt)
        set par(spacing: 0pt)
        v(0.75cm)
        grid(
            columns: (1fr, auto),
            column-gutter: 1cm,
            {
                block(text(fill: ctu-blue, size: 30pt, weight: "bold", par(leading: 0.18em, c.title)))
                if c.subtitle != none {
                    v(0.85cm)
                    block(text(fill: ctu-grey, size: 22pt, par(leading: 0.3em, c.subtitle)))
                }
                v(1.35cm)
                block(text(size: 18pt, weight: "bold", c.author))
                if c.supervisor != none {
                    v(0.55cm)
                    block(text(size: 18pt)[#c.strings.supervisor: #c.supervisor])
                }
                if c.date != none {
                    v(0.55cm)
                    block(text(size: 18pt, fill: ctu-grey, c.date))
                }
                if c.institute != none {
                    v(1.95cm)
                    block(text(size: 14pt, par(leading: 0.6em, c.institute)))
                }
            },
            box(width: 4cm, c.title-logo),
        )
    })
}

/// Title slide. It is generated automatically by `ctu-slides`; call it manually
/// only together with `ctu-slides.with(title-slide: false, ...)`.
#let title-slide() = _title-slide()

/// Regular content slide.
#let slide(title: none, body) = _slide-page(title, body)

/// Inverted (blue) slide, e.g. for "Thank you" / "Questions" at the end.
#let final-slide(title: none, body) = _slide-page(
    title,
    fg: white,
    fill: ctu-blue,
    logo-key: "logo-negative",
    accent: false,
    {
        set text(fill: white)
        show link: set text(fill: white)
        body
    },
)

// ---- Public API: components -------------------------------------------------

/// Horizontal bar showing a percentage, e.g. `#progress-bar([Top-1], 97.8%)`.
#let progress-bar(label, value, fill: ctu-blue, label-width: 150pt) = grid(
    columns: (label-width, 1fr),
    gutter: 12pt,
    align: (right + horizon, left + horizon),
    text(weight: "bold", size: 16pt, label),
    box(width: 90%, height: 22pt, fill: ctu-light-grey, place(left, rect(
        width: value,
        height: 100%,
        fill: fill,
        align(right + horizon, pad(right: 10pt, text(
            fill: white,
            weight: "bold",
            size: 16pt,
            str(calc.round(value / 1%, digits: 1)) + "%",
        ))),
    ))),
)

/// Image scaled to the current text height and placed inline,
/// e.g. `#icon(image("github.svg")) GitHub`.
#let icon(img, size: 1em) = box(height: size, baseline: 15%, {
    set image(height: size)
    img
})

// ---- Public API: document set-up --------------------------------------------

/// Main template function, apply it with `#show: ctu-slides.with(...)`.
///
/// - title, subtitle, author, supervisor, date, institute: shown on the title
///   slide. Everything except `title` and `author` is optional (`none` hides it).
/// - short-author: shown in the footer; defaults to `author`.
/// - lang: "en" or "cs"; controls hyphenation and localised labels.
/// - title-logo, logo, logo-negative: override the bundled logos, e.g.
///   `logo: image("my-logo.svg")`.
/// - title-slide: set to `false` to suppress the automatic title slide.
#let ctu-slides(
    title: [Presentation Title],
    subtitle: none,
    author: "Author Name",
    short-author: auto,
    supervisor: none,
    date: none,
    institute: none,
    lang: "en",
    title-logo: auto,
    logo: auto,
    logo-negative: auto,
    title-slide: true,
    body,
) = {
    let strings = _strings.at(lang, default: _strings.en)
    let plain(it) = if type(it) == str { it } else if it == none { "" } else {
        // Best-effort plain text for PDF metadata.
        if it.has("text") { it.text } else if it.has("children") {
            it.children.map(c => if c.has("text") { c.text } else { " " }).join()
        } else { "" }
    }

    _config.update((
        title: title,
        subtitle: subtitle,
        author: author,
        short-author: if short-author == auto { author } else { short-author },
        supervisor: supervisor,
        date: date,
        institute: institute,
        strings: strings,
        title-logo: if title-logo == auto { image("logos/ctu-vertical.pdf") } else { title-logo },
        logo: if logo == auto { image("logos/fee.svg") } else { logo },
        logo-negative: if logo-negative == auto { image("logos/fee-negative.svg") } else { logo-negative },
    ))

    set document(title: plain(title), author: plain(author))
    set page(paper: "presentation-16-9")
    set text(font: "Technika", size: 18pt, fill: ctu-black, lang: lang)
    set par(leading: 0.65em)

    set list(marker: text(fill: ctu-blue, size: 0.9em)[■], indent: 0.5em)
    set enum(indent: 0.5em)
    show heading: set text(size: 1em, weight: "bold")
    show heading: set block(above: 1.2em, below: 0.6em)
    show link: set text(fill: ctu-blue)

    set figure(supplement: strings.figure)
    show figure.where(kind: table): set figure(supplement: strings.table)
    show figure.caption: set text(size: 14pt)
    set footnote.entry(clearance: 0.6em, gap: 0.3em)
    show footnote.entry: set text(size: 10pt)

    if title-slide { _title-slide() }
    body
}
