// =============================================================================
//  Example presentation built with the CTU slides template.
//
//  Compile:  make            (or: typst compile --font-path fonts main.typ)
//  Live:     make watch      (or open the folder in VS Code with Tinymist)
//
//  Everything under `example/` is demo content only. Replace the slides below
//  with your own and delete the `example/` folder once you no longer need it.
// =============================================================================

#import "template/ctu-slides.typ": *

// Example-only imports: diagrams drawn with CeTZ (delete together with `example/`).
#import "example/diagrams/softmax-vs-arcface.typ": diagram-arcface, diagram-softmax
#import "example/diagrams/pipeline.typ": diagram-pipeline

#show: ctu-slides.with(
    title: [Automated Recognition and Classification of Trading Cards],
    subtitle: [Bachelor's Thesis Defence],
    author: "Jakub Adamec",
    supervisor: [Ing. Jakub Paplhám],
    // date: [June 2026],
    institute: [
        Czech Technical University in Prague \
        Faculty of Electrical Engineering \
        Department of Cybernetics \
        Visual Recognition Group
    ],
    lang: "en", // "cs" for Czech hyphenation and labels
)

// A source used on several slides; define it once and reuse it.
#let scryfall = footnote[Scryfall, LLC. "Scryfall API: Bulk data interface," Accessed: Jun. 11, 2026. [Online]. Available: https://scryfall.com/docs/api]

#slide(title: [Motivation and Objectives])[
    #grid(
        columns: (68%, 1fr),
        column-gutter: 1em,
        [
            === Context
            - Visually complex _Magic: The Gathering_ (MTG) cards.
            - Slow & unreliable manual indexing.
            - No public open source solution.
            - Cost-prohibitive market solutions.

            === Objectives
            - Robotic manipulator (target $approx 700 space euro$).
            - Dataset generation.
            - Recognize & classify MTG cards.
            - Free, open source, simple.
        ],
        figure(
            image("example/images/shivan-dragon.webp", width: 80%),
            caption: [Example of a standard MTG card. \ Source: Scryfall API#scryfall.],
        ),
    )
]

#slide(title: [Hardware])[
    #grid(
        columns: (1fr, 1fr),
        column-gutter: 1em,
        [#figure(
            image("example/figures/architecture.pdf"),
            caption: [Top-down system architecture diagram.],
        ) <architecture>],
        [#figure(
            image("example/images/assembly.jpg", width: 90%),
            caption: [Assembled prototype.],
        ) <assembly>],
    )
]

#slide(title: [Training Data])[
    #grid(
        columns: 4,
        column-gutter: 0.3em,
        row-gutter: 0.8em,
        align: center,
        ..range(1, 9).map(i => image("example/images/training/sample-" + str(i) + ".jpg", width: 91%)),
    )
]

#slide(title: [Classification])[
    #grid(
        columns: (58%, 1fr),
        column-gutter: 2%,
        [
            === OCR is not suitable
            - Artistic typography.
            - Pixel noise and compression artifacts.
            #v(0.5em)
            === Softmax is insufficient
            - Open-set problem.
            - Computationally expensive.
            - Visual similarity of reprints.
            #v(0.5em)
            === ArcFace
            - Designed for large-scale facial recognition.
            - Intra-class _compactness_ & _separability_.
            - Inference via _Cosine Similarity_.
        ],
        [
            #par(leading: 0.2em)[
                #text(size: 55pt, fill: ctu-blue)[*110k+*] \
                #h(0.7em) unique classes
            ]
            #figure(
                grid(
                    columns: (1fr, 1fr),
                    column-gutter: 3%,
                    image("example/images/mh2-267-counterspell.jpg"), image("example/images/mp2-10-counterspell.jpg"),
                ),
                caption: [Typeface comparison (edited). Source: Scryfall API#scryfall.],
            ) <ocr-fail>
        ],
    )
]

#slide(title: [Geometric Interpretation])[
    #grid(
        columns: (1fr, 1fr),
        align: center + bottom,
        [#diagram-softmax() \ (a) Softmax classification with Cross-Entropy loss.],
        [#diagram-arcface() \ (b) ArcFace Loss.],
    )
]

#slide(title: [Recognition Pipeline])[
    #set text(size: 10pt)
    #align(center, scale(110%, diagram-pipeline()))
]

#slide(title: [Experiments & Results])[
    #align(center, text(size: 16pt, style: "italic", fill: luma(85))[
        Top-k retrieval accuracy on unconstrained physical photographs.
    ])
    #stack(
        spacing: 12pt,
        progress-bar([Top-1 Name], 97.8%),
        progress-bar([Top-1 Exact], 88.9%, fill: ctu-pale-blue),
        progress-bar([Top-3 Name], 97.8%),
        progress-bar([Top-3 Exact], 97%, fill: ctu-pale-blue),
        progress-bar([Top-5 Name], 97.8%),
        progress-bar([Top-5 Exact], 97%, fill: ctu-pale-blue),
    )
    - Measured on 135 unconstrained physical photographs.
]

#slide(title: [Experiments & Results])[
    #align(center, image("example/figures/cos-sim-name.pdf", width: 75%))
]

#slide(title: [Experiments & Results])[
    #align(center, image("example/figures/cos-sim-exact.pdf", width: 75%))
]

#slide(title: [Conclusion and Future Work])[
    #icon(image("example/icons/github.svg")) #link("https://github.com/knedl1k/decaf")[*github.com/knedl1k/decaf*]
    #v(0.5em)
    === Conclusion
    - Functional prototype of the robotic platform.
    - Valid classifier trained on synthetic data.
    - Reliable base card identification (Name Match).
    #v(0.5em)
    === Future Work
    - Two-stage pipeline for set symbol detection to resolve reprint collisions.
    - Card localization with a standard object detector. // YOLO
    - Closed-loop motor control to improve handling reliability. // PID
]
