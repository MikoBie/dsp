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
  date: [23 November 2026],//datetime.today().display("[day] [month repr:long] [year]"),
  funding: [#link("mailto:mbiesaga@swps.edu.pl")[mbiesaga\@swps.edu.pl]],
)

#slide(title: [Fishing game])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(10%)
      + Everyone takes two skewer sticks (be careful with the sharp ends).

      + Use the scotch tape to create a net like in the picture.

      + Group in teams of four.

      + Every group should take one plate, four napkins, and a bag of M&Ms.
    ],
    [
      #image("png/real_fishing_net.jpg")
    ]
  )
]

#slide(title: [Fishing game])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(10%)
      1. Put the plate in front of you so everyone has access to it.

      2. Put exactly 16 M&Ms on the plate.

      Now, everyone is a fishing enthusiast. The plate in front of you is a pond, and the M&Ms represent the fish that you are trying to catch.
    ],
    [
      #image("png/popeye.jpeg")

    ]
  )
]

#slide(title: [Fishing game])[
  #v(10%)
  1. In the game, there will be several rounds where each one of you tries to catch fish from the pond using only your fishing net.

  2. You can claim your catch only if you manage to safely transport it to your boat (napkin).

  3. Every fish that is neither in your boat nor in the pond is lost.

  4. If your fishing net breaks, you need to repair it, but the game does not stop for you.
]

#focus-slide(background: mainColor)[
  #set align(center)
  #set text(size: 1.5em)

  The aim of the game is to catch as many fish as possible!
]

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

#slide(title: [Fishing game])[

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(5%)
      - Each round lasts #highlight[30 seconds.]

      - After each round, the pond will be replenished with new fish.
      
      - For every color pair of fish left in the pond, a new fish of the same color will be added.

      - You play until no more fish can be added to the pond.
    ],
    [
      #let green_mms = image("png/green_mms.png")
      #let red_mms = image("png/red_mms.png")
      #let brown_mms = image("png/brown_mms.png")
      #let orange_mms = image("png/orange_mms.png")
      #let blue_mms = image("png/blue_mms.png")
      #cetz.canvas({
        import cetz.draw: *

        content((0,0), [#box(width: 2cm)[#green_mms]])
        content((2,0), [+])
        content((4,0), [#box(width: 2cm)[#green_mms]])
        content((6,0), [=])
        content((8,0), [#box(width: 2cm)[#green_mms]])

        content((0,2.5), [#box(width: 2cm)[#red_mms]])
        content((2,2.5), [+])
        content((4,2.5), [#box(width: 2cm)[#red_mms]])
        content((6,2.5), [=])
        content((8,2.5), [#box(width: 2cm)[#red_mms]])

        content((0,5), [#box(width: 2cm)[#orange_mms]])
        content((2,5), [+])
        content((4,5), [#box(width: 2cm)[#orange_mms]])
        content((6,5), [=])
        content((8,5), [#box(width: 2cm)[#orange_mms]])

        content((0,7.5), [#box(width: 2cm)[#brown_mms]])
        content((2,7.5), [+])
        content((4,7.5), [#box(width: 2cm)[#brown_mms]])
        content((6,7.5), [=])
        content((8,7.5), [#box(width: 2cm)[#brown_mms]])

        content((0,10), [#box(width: 2cm)[#blue_mms]])
        content((2,10), [+])
        content((4,10), [#box(width: 2cm)[#blue_mms]])
        content((6,10), [=])
        content((8,10), [#box(width: 2cm)[#blue_mms]])

      })
    ]
  )
]

#focus-slide(background: mainColor)[
  #set align(center)
  You can now eat your M&Ms.
]

#slide(title: [Fishing game])[
  #v(15%)
  1. How many rounds did you play? Did you manage to empty the bag of M&Ms?

  2. What was your strategy during the game? Did it change between the games?

  3. Did you make any rules in the second game? What kind of rules did you make?

  4. Did everyone obey the rules?
]

#slide(title: [Tragedy of the Commons])[
  #figure(
    image("png/tragedy_of_commons.png", height: 80%),
    caption: [#link("https://youtu.be/CxC161GvMPc?si=iQ65EQ81DVErIXvC")[Tragedy of the Commons Video]]
  )
]