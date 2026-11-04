// Import theme from the file.
#import "themes/iss.typ": *
#import "@preview/showybox:2.0.4": showybox
#import "@preview/cetz:0.5.2"
#import "@preview/cetz-plot:0.1.4"
#import "@preview/itemize:0.2.0" as el

// Define main colors of the theme.
#let mainColor = rgb(10,20,86)
#let enumColor = rgb(124,36,43)
#let alertColor = rgb(124,36,43)
#let enumColor = rgb(230,135,67)
#let otherColor = rgb(194,213,238)
#let otherColor2 = rgb(253,242,212)

// Option of the theme.
#show: iss-theme.with(
  left-footer: [Mikołaj Biesaga],
  short-title: [DSP: Dynamical approach to self],
  color: mainColor,
)

// Global settings.
#set text(font: "New Computer Modern", weight: "semibold", size: 20pt, hyphenate: false, lang: "eng")
#set strong(delta: 100)
#set par(justify: true)
#set enum(numbering: n => block(fill: enumColor, radius: 2pt, inset: .1em)[#text(fill: white, [#n.])])
#show highlight: set highlight(fill: alertColor)
#show highlight: it => [
  #set text(fill: white)
  #it
]
#show figure: set figure.caption(separator: ". ")
#show figure.where(kind: image): it => {
    it.body
    it.caption.body
  }
#show figure.where(kind: table): set figure.caption(position: top)
#show figure.where(kind: image): set figure(supplement: "Figure")
#show smallcaps: it =>{
  set text(font: "New Computer Modern")
  set align(center)
  it
}
#show link: it => {
  set text(blue.darken(20%))
  underline(it)
}
#show footnote: it =>{}
#set footnote(numbering: it => {})
#show: el.default-enum-list.with(fill: (enumColor, alertColor))
#set quote(block: true, quotes: true)

// Graphics


// Title slide.
#title-slide(
  authors: [Mikołaj Biesaga],
  title: [Dynamical Social Psychology],
  subtitle: [A Dynamical Approach to Relationships],
  date: datetime.today().display("[day] [month repr:long] [year]"),
  funding: [#link("mailto:mbiesaga@swps.edu.pl")[mbiesaga\@swps.edu.pl]],
)

//#focus-slide(background: mainColor)[
//  #set align(center)
//  What does it mean to be in sync?
//]
//
//#slide(title: [Exercise])[
//
//
//]

#focus-slide(background: white)[
  #set align(center)
  #toolbox.big[
      #image("png/crowd.jpg", height: 100%)
  ]
  #set text(fill:black, size: 12pt)
  Glastonbury 2025 by The Guardian

]

#focus-slide(background: mainColor)[
  #set align(center)
  What is coordination?
]

#slide(title: [Coordination])[
  #grid(
    columns: (1fr, .6fr),
    column-gutter: 1em,
    [
      #v(25%)
      #showybox(
        frame: (
          border-color: blue.darken(50%),
          title-color: blue.lighten(60%),
          body-color: white,
        ),

        title-style: (
          color: black,
          weight: "bold",
          align: center,
        ),
        body-style: (
          color: black,
          align: left
        ),
        title: [Coordination],
        [
          It refers to the process of aligning actions, behaviors, or states between individuals over time, i.e., football players coordinating their movements on the field.
        ]
    )
    ],
    [
      #figure(
        image("png/gortat.png"),
        caption: [#link("https://youtu.be/7aOsMkmo6sM?si=pnEaN5hHq8H_3umE")[The "Gortat" screen]]
      )

    ]
  )

]

#slide(title: [Coordination])[
  #grid(
    columns: (1fr, .85fr),
    column-gutter: 1em,
    [
      #v(5%)
      - Social coordination is essential feature of social life, enabling individuals to work together effectively and achieve common goals.

      - Coordination helps distinguish between a social group and a collection of individuals.

      - Cultural rituals often involve coordinated actions among participants.
    ],
    [
      #grid(
        rows: (1fr, 1fr),
        [
          #grid(
            columns: (1fr, 1fr, 1fr),
            [
              #image("png/kujawiak.jpg", height: 90%)
            ],
            [
              #image("png/mazur.jpg", height: 90%)
            ],
            [
              #image("png/polka.jpg", height: 90%)
            ]
          )
        ],
        [
          #grid(
            columns: (1fr, 1fr, 1fr),
            [
              #image("png/kołomyjka.jpg", height: 90%)
            ],
            [
              #image("png/krakowiak.jpg", height: 90%)
            ],
            [
              #image("png/góralski.jpg", height: 90%)
            ]
          )
          #set align(center)
          By Zofia Stryjeńska
        ]
      
      )

    ]
  )
]

#slide(title: [Levels of Coordination])[
  #set align(center)
  #v(10%)
  #cetz.canvas({
    import cetz.draw: *

    content((0,0), [#smallcaps[Behavior]])
    arc-through((0,-1), (5, -4), (10,-1), mark: (end: ">"), stroke: (thickness: 2pt, dash: "dashed"))

    content((10,0), [#smallcaps[Internal\ states]])
    arc-through((10,1), (5, 4), (0,1), mark: (end: ">"), stroke: (thickness: 2pt, dash: "dashed"))

    content((15,0), [#box(width: 5cm)[
      - emotions
      - norms
      - values
      - goals
      - etc.
      ]])
  })
]

#slide(title: [Levels of Coordination])[
  #v(10%)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #figure(
        image("png/drill.jpeg"),
        caption: [Military Drill]
      )
    ],
    [
      #figure(
        image("png/lesbians_ang_gays_support_miners.jpg", height: 64%),
        caption: [Protests]
      )
    ]
  )
]

#focus-slide(background: mainColor)[
  #set align(center)
  How do we coordinate?
]



#slide(title: [Synchronization])[
  #grid(
    columns: (1fr, .8fr),
    column-gutter: 1em,
    [
      #showybox(
        frame: (
          border-color: yellow.darken(50%),
          title-color: yellow.lighten(60%),
          body-color: white,
        ),

        title-style: (
          color: black,
          weight: "bold",
          align: center,
        ),
        body-style: (
          color: black,
          align: left
        ),

        title: [Synchronization],
        [
          It refers to the temporal alignment of the same actions or behaviors between individuals over time, i.e., synchronized swimming.
        ]
      )
        #grid(
          columns: (1fr, 1fr),
          column-gutter: 1em,
          [
            #showybox(
            frame: (
              border-color: yellow.darken(50%),
              title-color: yellow.lighten(60%),
              body-color: white,
            ),
            title-style: (
              color: black,
              weight: "bold",
              align: center,
            ),

            title: [
              #set text(size: 16pt)
              In-Phase
              ],
            [
              #set text(size: 14pt, spacing: 75%)
              #set par(justify: false)
              The same action or behavior is performed simultaneously by individuals.
            ]
            )
          ],

          [
            #showybox(
            frame: (
              border-color: yellow.darken(50%),
              title-color: yellow.lighten(60%),
              body-color: white,
            ),
            title-style: (
              color: black,
              weight: "bold",
              align: center,
            ),
            title: [
              #set text(size: 16pt)
              Antiphase
            ],
            [
              #set text(size: 14pt, spacing: 75%)
              #set par(justify: false)
              Individuals perform the same action or behavior with a temporal delay.
            ]
            )

          ]
        )
    ],
    [
      #figure(
        image("png/swimming_spain.jpg"),
        caption: [#link("https://youtube.com/shorts/wukcHDWUYQo?si=SmFYYvj2ZT4SNZeZ")[Synchornized Swimming]]
      )

    ]
  )
]

#focus-slide(background: mainColor)[
  #set align(center)
  Thank You!
]

#slide(title: [Synchronization])[
  - People tend to spontaneously often unconsciously synchronize in simple actions, for example, when walking together (van Ulzen, Lamoth, Daffertshofer, Semin, & Beek, 2008) or clapping (Neda et al., 2000).
  - Movement synchrony increases perceptual sensitivity and facilitates success in joint actions by fostering social cohesion (Valdesolo, Ouyang, & DeSteno, 2010).
  - Being synchronized leads to more positive evaluations of the interaction partner (Kulesza & Nowak, 2007; Miles, Nind, & Macrae, 2009).
  - Furthermore, it increases the chances of establishing a rapport – defined as an affective state of mutual attention and positivity – in daily life situations (Bernieri, 1988; Isabella & Belsky, 1991; Tickle-Degnen & Rosenthal, 1990).

]

#slide(title: [Exercise])[
  #grid(
    columns: (1.4fr, 1fr),
    column-gutter: 1em,
    [
      + Try to move your index finger and middle finger alternately.

      + Try to move your index finger and middle finger alternately as fast as you can.

      + Now, clap your hands.

      + Try to clap your hands in synchrony with a partner.

      + Increase your clapping speed while maintaining synchrony with your partner.
    ],
    [
      #set align(right)
      #image("png/leo_clapping.jpg")
    ]
  )
]

#slide(title: [Bibliography])[
  - Néda, Z., Ravasz, E., Brechet, Y., Vicsek, T., & Barabási, A. L. (2000). The sound of many hands clapping. Nature, 403(6772), 849-850.
  - Kelley, H. H., Berscheid, E., Christensen, A., Harvey, J. H., Huston, T. L., Levinger, G., & Peterson, D. R. (1983). Analyzing close relationships. In H. H. Kelley, E. Berscheid, A. Christensen, J. H. Harvey, T. L. Huston, G. Levinger & D. R. Peterson (Eds.), Close relationships (pp. 20-67). New York, NY: Freeman.
  - van Ulzen, N. R., Lamoth, C. J., Daffertshofer, A., Semin, G. R., & Beek, P. J. (2008). Characteristics of instructed and uninstructed interpersonal coordination while walking side-by-side. Neuroscience Letters, 432(2), 88–93.
  - Zivotofsky, A. Z., & Hausdorff, J. M. (2007). The sensory feedback mechanisms enabling couples to walk synchronously: An initial investigation. Journal of Neuroengineering and Rehabilitation, 4(1).
  - Schmidt, R. C., Carello, C., & Turvey, M. T. (1990). Phase transitions and critical fluctuations in the visual coordination of rhythmic movements between people. Journal of Experimental Psychology: Human Perception and Performance, 16(2), 227–247.
]

