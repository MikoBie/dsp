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

// Graphics


// Title slide.
#title-slide(
  authors: [Mikołaj Biesaga],
  title: [Dynamical Social Psychology],
  subtitle: [Dynamical approach to self],
  date: datetime.today().display("[day] [month repr:long] [year]"),
  funding: [#link("mailto:m.biesaga@swps.edu.pl")[m.biesaga\@swps.edu.pl]],
)

// Regular slide.
#slide(title: [Exercise])[
  #grid(
    rows: (.2fr, 1fr),
    row-gutter: 3em,
    align: (center, center),
    [
      Take a piece of paper and write down 10 sentences about yourself.
    ],
    [
      #grid(
        columns: (1fr, 1fr),
        column-gutter: 1em,
        [
          + I am...
          + I am...
          + I am...
          + I am...
          + I am...
        ],
        [
          5. I am...
          + I am...
          + I am...
          + I am...
          + I am...
        ]
        
      )

    ]
    
  )
]

#slide(title: [Questions])[
  #v(5%)
  + How do you know the things you wrote are true?
  + Which of those statements is the most important to you?
  + Are some of the statements related more to how other people see you?
  + Are any of the statements in direct conflict with one another? Or do they form a coherent structure?
  + Are these statements positive or negative?
  + In your everyday life, do you act in accordance with all 10 statements?
  + Would you have said the same thing about yourself 10 years ago? Do you think all of those statements will be true in 10 years?
]

#focus-slide(background: mainColor)[
  #set align(center)
  What is self?
]

#slide(title: [What is Self?])[
  #grid(
    columns: (1fr, .8fr),
    column-gutter: 1em,
    [
      Self holds enormous amount of information about ourselves and about all that has happened in our lives and that we consider in any way, even ever so slightly, to be personally pertinent. Such as:
      - Feelings
      - Values
      - Goals and Fears
      - Preferences and antipathies
      - Memories
      - etc.

    ],
    [
      #set text(13pt)
      #figure(
        image("png/esher.jpg"),
        caption: [Self-Portrait in Spherical Mirror\ by M.C. Escher]
      )
    ] 
  )
]