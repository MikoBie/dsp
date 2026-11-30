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
#let observation = image("png/observation.png", width: 100%)
#let theory = image("png/theory_formulation.png", width: 100%)
#let model_creation = image("png/modeling.png", width: 100%)
#let simulation = image("png/simulation.png", width: 100%)
#let questionnaire = image("png/questionnaire.png", width: 100%)

#let research = cetz.canvas({
  import cetz.draw: *
  content((0,0), box(observation, width: 4cm), anchor: "center", name: "observation")
  content((6.5,0), box(theory, width: 4cm), anchor: "center", name: "theory")
  content((13,0), box(model_creation, width: 4cm), anchor: "center", name: "model")
  content((19.5,0), box(questionnaire, width: 4cm), anchor: "center", name: "questionnaire")
  content((0,-5), [#smallcaps[Observation]], anchor: "center")
  content((6.5,-5), [#smallcaps[Theory Formulation]], anchor: "center")
  content((13,-5), [#smallcaps[Model Creation]], anchor: "center")
  content((19.5,-5), [#smallcaps[Resaerch]], anchor: "center")
})
// Title slide.
#title-slide(
  authors: [Mikołaj Biesaga],
  title: [Dynamical Social Psychology],
  subtitle: [Workshops],
  date: [2 December 2026],//datetime.today().display("[day] [month repr:long] [year]"),
  funding: [#link("mailto:mbiesaga@swps.edu.pl")[mbiesaga\@swps.edu.pl]],
)

#focus-slide(background: mainColor)[
  #set align(center)

  What is a model?
]

#slide(title: [What is a model?])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (center, center),
    [
      #image("png/vogue.jpg")
    ],
    [
      #figure(
        image("png/pkin.jpg"),
        caption: [by Łukasz Libuszewski]
      )
    ]
  )
]

#focus-slide(background: mainColor)[

  In simple terms, a model is a #highlight[simplified representation of
  a system (reality)] that helps to understand how the system
  works/worked in the past/will work in the future.
]

#slide(title: [What is a model?])[
  #grid(
    columns: (1.5fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      - Formalizing a theory into a model allows the researcher to describe their ideas in a precise and testable manner (Goldstone & Janssen, 2005; Epstein, 2008);
      - Models are conceptually precise, their assumptions are clear; they allow formal deduction and an easy way to verify their internal validity (Timpone & Taber, 1996);
      - They provide an unambiguous way to communicate within the scientific community (Nowak, Rychwalska, & Borkowski, 2015).
    ],
    [
      #figure(
        image("png/earth.jpg", height: 80%),
        caption: [#link("https://www.youtube.com/watch?v=RK9m4OmFAbY")[Tools of Science: Modelling]]
      )
    ]
  )
]

#slide(title: [What are computer simulations?])[
  #set align(center+horizon)
  #show smallcaps: it => {
    set align(center)
    box(it,width: 6cm)
  }
  #v(15%)
  #cetz.canvas({
    import cetz.draw: *
    set-style(stroke: (dash: "dashed", paint: enumColor, thickness : 0pt))
    content((0, 0), research, name: "research", anchor: "center")
    on-layer(1, {
      circle((9.75,1.5), radius: 3)
    })
  })
]

#slide(title: [What are computer simulations?])[
  #set align(center+horizon)
  #show smallcaps: it => {
    set align(center)
    box(it,width: 6cm)
  }
  #v(15%)
  #cetz.canvas({
    import cetz.draw: *
    set-style(stroke: (dash: "dashed", paint: enumColor, thickness : 2pt))
    content((0, 0), research, name: "research", anchor: "center")
    on-layer(1, {
      circle((9.75,1.5), radius: 3)
    })
  })
]

#focus-slide(background: mainColor)[
  Computer simulation is #highlight[running of a model on a computer,] the model
  being designed to represent the behaviour of, or the outcome of, a real-world
  or physical system. The reliability of some models can be determined by
  comparing their results to the real-world outcomes they aim to
  predict/explain.
]

#slide(title: [What are computer simulations?])[
  #set align(center+horizon)
  #show smallcaps: it => {
    set align(center)
    box(it,width: 6cm)
  }
  #v(15%)
  #cetz.canvas({
    import cetz.draw: *
    content((0,0), box(observation, width: 4cm), anchor: "center", name: "observation")
    content((6.5,0), box(theory, width: 4cm), anchor: "center", name: "theory")
    content((13,0), box(model_creation, width: 4cm), anchor: "center", name: "model")
    content((19.5,0), box(simulation, width: 4cm), anchor: "center", name: "questionnaire")
    content((0,-5), [#smallcaps[Observation]], anchor: "center")
    content((6.5,-5), [#smallcaps[Theory Formulation]], anchor: "center")
    content((13,-5), [#smallcaps[Model Creation]], anchor: "center")
    content((19.5,-5), [#smallcaps[Resaerch]], anchor: "center")
    on-layer(1, {
      set-style(stroke: (dash: "dashed", paint: enumColor, thickness : 2pt))
      circle((19.75,0), radius: 3)
    })
  })
]

#focus-slide(background: mainColor)[
  #set align(center)

  What is a mental model?
]

#slide(title: [What is a mental model?])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #quote(attribution: "Nowak, Rychwalska, & Borkwoski, 2015")[
        Mental models are the mind's replicas of phenomena, upon which humans manipulate tolear the mechanism and workins of the surrounding enviroment
      ]

      - Mental models develop most accurately through itneraction with the target system (Norman, 1983).
    ],
    [
    ]
  )
]


#focus-slide(background: mainColor)[
  #set align(center)
  Why simulate?
]

#slide(title: [Game of life])[

]

#slide(title: [What is agent-based model and cellular automata?])[

]

#slide(title: [Schelling])[

]

#slide(title: [Life of a polygon])[

]

#slide(title: [Trust Game])[

]

#slide(title: [Trust Game simulation])[

]

#slide(title: [Colab])[

]


