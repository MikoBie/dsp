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
  date: [18 November 2026],//datetime.today().display("[day] [month repr:long] [year]"),
  funding: [#link("mailto:mbiesaga@swps.edu.pl")[mbiesaga\@swps.edu.pl]],
)

#slide(title: [Group project])[

  #v(20%)
  - To #highlight[pass] the workshops, you need to score at #highlight[least 25 points.]

  - The group project will consist of two parts:
    - written report;

    - 15-20 minutes presentation and 10 minutes Q&A session.

  - The presentations will be held on 16th of December.

]

#focus-slide(background: mainColor)[
  You should prepare a research proposal that investigates a specific social phenomenon and uses the principles of dynamical systems to analyze it.
]


#slide(title: [The Structure of the Written Report])[
  #v(15%)
  1. Lay person explanation.
  2. Put the phenomenon into scientific context.
  3. Establish your niche.
  4. Formulate your research question.
  5. Describe your methodology.
  6. How you will analyze your data.
  7. Discuss potential implications and limitations.
]

#slide(title: [Lay Person Explanation])[
  #grid(
    columns: (1fr, 1.25fr),
    column-gutter: 1em,
    [
      #v(30%)
      Provide the description of the main idea behind your research that wuold be understandable for your grandparents.
    ],
    [
      #image("png/lay-person.png")
    ]
  )
]

#slide(title: [Put the phenomenon into scientific context])[
  #grid(
    columns: (1fr, 1.25fr),
    column-gutter: 1em,
    [
      #v(30%)
      Explain how your research relates to existing theories and findings.
    ],
    [
      #image("png/lay-person.png")
    ]
  )
]

#slide(title: [The Structure of the Written Report])[
  1. Lay person explanation -- Provide the description of the main idea behind your research that wuold be understandable for your grandparents.
  2. Put the phenomenon into scientific context -- Explain how your research relates to existing theories and findings.
  3. Establish your niche -- Define why your research is important and how it fills a gap in the existing literature.
  4. Formulate your research question -- State what specific question your research aims to answer (may be in the form of a hypothesis).
  5. Describe your methodology -- Explain how you plan to conduct your research, including the design, participants, materials, and procedures.
  6. How you will analyze your data -- Describe how you plan to analyze the data you collect.
  7. Discuss potential implications and limitations -- What your findings might mean for the field, society, or future research, and what limitations of your approach are.

]

#slide(title: [Non-linearity])[

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(20%)
      1. Think of an example of two psychological variables that have a non-linear relationship.
      
      2. Think of an example of two psychological variables that have a linear relationship.
    ],
    [
      #v(10%)
      #image("png/age-height.png")
    ]
  )
]