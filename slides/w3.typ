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
  short-title: [DSP: Workshops],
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
  subtitle: [Workshops],
  date: [25 November 2026],//datetime.today().display("[day] [month repr:long] [year]"),
  funding: [#link("mailto:mbiesaga@swps.edu.pl")[mbiesaga\@swps.edu.pl]],
)

#slide(title: [Fishing game])[

  #grid(
    columns: (1fr, .8fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(5%)
      - You are not allowed to talk to each other during the game.

      - Each round lasts #highlight[30 seconds.]

      - After each round, the pond will be replenished with new fish.
      
      - For every pair left in the pond, a new fish will be added.

      - You play until no more fish can be added to the pond.
    ],
    [
      #image("png/quiet.png")
    ]
  )
]

#focus-slide(background: mainColor)[
  #set align(center)
  Would you play the game differently now? How?
]

#slide(title: [Fishing game])[

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, left),
    [
      #set text(stroke: gray.lighten(50%))
      #v(5%)
      - You are not allowed to talk to each other during the game.

      - Each round lasts #highlight[30 seconds.]

      - After each round, the pond will be replenished with new fish.
      
      - For every pair left in the pond, a new fish will be added.

      - You play until no more fish can be added to the pond.
    ],
    [
      #v(5%)
      - Each round lasts #highlight[30 seconds.]

      - After each round, the pond will be replenished with new fish.
      
      - For every color pair of fish left in the pond, a new fish of the same color will be added.

      - You play until no more fish can be added to the pond.
    ]
  )
]

#focus-slide(background: mainColor)[
  #set align(center)

  Do you think the results of the game would be different with these rules?
]

#focus-slide(background: mainColor)[
  #set align(center)
  What would affect your strategy in the game?
]

#slide(title: [VR results])[

]

#slide(title: [Tragedy of the Commons])[
  
]

#slide(title: [Another VR results])[

]

#slide(title: [Regulatory Social Influence Study])[

]

#slide(title: [Exercise])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, left),
    [
      - Group in teams of 3 people.
      - Think about a study that investigates opinions on migration.
      - Your study needs to use either VR or eye-tracking technology.
      - What would be your research question?
      - What would you measure in your study?
      - How would you analyze the data collected?
    ],
    [
      // Right column content
    ]
  )
]