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
      - Models are conceptually precise; their assumptions are clear; they allow formal deduction and an easy way to verify their internal validity (Timpone & Taber, 1996);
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
  But why simulate?
]

#focus-slide(background: mainColor)[
  #set align(center)
  To develop mental models!
]

#slide(title: [Why simulate?])[
  #grid(
    columns: (1.5fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #quote(attribution: "Nowak, Rychwalska, & Borkwoski, 2015")[
        Mental models are the mind's replicas of phenomena, which humans manipulate to learn the mechanism and workings of the surrounding environment.
      ]
      #v(10%)

      Mental models develop most accurately through #highlight[interaction] with the target system (Norman, 1983).
    ],
    [
      #set text(size: 14pt)
      #cetz.canvas({
        import cetz.draw: *

        content((5, 3), [Mental Model])
        content((5,0), [#box(height: 4cm)[#image("png/stickman.png")]])
        content((0,0), [#smallcaps[First Date:]])
        content((5,-5), [#box(height: 4cm)[#image("png/pattinson.jpg")]])
        content((0,-5), [#smallcaps[Third Date:]])
      })
    ]
  )
]

#new-section-slide()[Cellular Automata]

#slide(title: [Cellular Automata])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      Cellular automata is a discrete model consisting of a grid of cells that evolve through a set of rules based on the states of neighboring cells.

      - Originally, it was conceived in the 1940s by Stanislaw Ulam and John von Neumann.
      
      - In the 1970s, John Horton Conway popularised a two-state, two-dimensional cellular automaton named Game of Life.
    ],
    [
      #v(10%)
      #figure(
        image("png/game_life-148.png"),
        caption: [#link("https://www.youtube.com/watch?v=CgOcEZinQ2I")[Game of life]]
      )
    ]
  )

]

#slide(title: [Game of life])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(15%)
      1. Go to the Game of Life website.

      2. Explore the Game of Life simulation.

      3. Try to create a pattern that changes the number of alive cells over time.
    ],
    [
      #v(10%)
      #figure(
        image("png/life.png"),
        caption: [#link("https://playgameoflife.com")[Play Game of Life]]
      )
    ]
  )
]

#focus-slide(background: mainColor)[
  #set align(center)
  Can you think about social phenomena that could be modeled using cellular automata?
]

#slide(title: [Dynamical Theory of Social Influence])[
  #figure(
    image("png/dsi.png", height: 80%),
    caption: [Nowak et al., 1990]
  )

]

#new-section-slide()[Agent-based Models]


#slide(title: [Agent-based Models])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(10%)
      An agent-based model is a model for simulating the
      #highlight[actions and interactions of an autonomous agent] (both
      individual or collective entities such as organizations or groups) to
      understand the behavior of a system and what governs its outcomes. Each
      agent follows simple rules and can adapt based on its environment.
    ],
    [
      #v(15%)
      #figure(
        [
          #image("png/schelling1.png")
          #image("png/schelling2.png")
        ],
        caption: [Schelling, 1971]
      )
    ]
  )
]
#slide(title: [Agent Based Modeling])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(10%)
      #quote(attribution: "Schelling, 1971", quotes: true)[If an individual is surrounded by more individuals of different types than by individuals of their own type, then the individual moves from the current location to a random empty location.]
    ],
    [ 
      #figure(
        image("png/polygons.png", height: 80%),
        caption: [#link("https://ncase.me/polygons/")[by Nicky Case]]
      )
    ]
  )
]

#slide(title: [Dynamics of Multicultural Integration and Conflict])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      According to Berry (1980, 1997), minority-group members who wish to be part of the "host" society need to answer two key questions:

      + To what extent maintain their heritage culture and identity?

      + To what extent to seek contact with and participate in their "host" society?

    ],
    [
      #set align(center)
      #set text(size: 14pt)
      #cetz.canvas({

        import cetz.draw: *
        import cetz-plot: *
        import calc.pow
        import calc.cos
        import calc: *

        line((-5,0), (5,0), mark: (end: ">"), stroke: 2pt, name: "own")
        line((0,-5), (0,5), mark: (end: ">"), stroke: 2pt, name: "other")

        content("other.end", anchor: "south", padding: .2em, [Other culture])
        content("own.end", anchor: "north", padding: .2em, [Own culture])
        content((3,3), [#smallcaps[Integration]])
        content((-3,-3), [#smallcaps[Marginalization]])
        content((3,-3), [#smallcaps[Segregation]])
        content((-3,3), [#smallcaps[Acculturation]])
        })

    ]
  )
]

#slide(title: [Dynamics of Multicultural Integration and Conflict])[
  #grid(
    columns: (1fr, 1fr),
    rows: (1fr, 1fr),
    column-gutter: 1em,
    row-gutter: 1em,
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
        title: [Acculturation],
        [
          Individuals do not wish to maintain their cultural identity, but prefer to maintain contact with another culture.
        ]
      )
    ],
    [
      #showybox(
        frame: (
          border-color: green.darken(50%),
          title-color: green.lighten(60%),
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
        title: [Integration],
        [
          Individuals are interested both in maintaining their original culture and in seeking interaction with the other culture.
        ]
      )
    ],
    [
      #showybox(
        frame: (
          border-color: red.darken(50%),
          title-color: red.lighten(60%),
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
        title: [Marginalization],
        [
          Individuals are neither interested in their own culture maintenance nor in cross-cultural interaction.
        ]
      )
    ],
    [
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
        title: [Segregation],
        [
          Individuals prefer to hold to their original culture and to avoid contact with the other group.
        ]
      )
    ],
  )


]
#slide(title: [Dynamics of Multicultural Integration and Conflict])[
  #grid(
    columns: (1fr, .7fr),
    column-gutter: 1em,
    [
      Assumptions of the de Raad, Nowak, and Borkowski (2013) model:

      - Individuals are assigned to a group and given an attitude towards their own and other groups ranging from -1 to 1.
      - A decision to move would be made if a spot would provide a higher level of happiness than the current location.

      Happiness function:
      $ H = A_("own") times root(2, N_("own")) + A_("other") times root(2, N_("other")) $
    ],
    [
      #let label_x = [$y = root(2,x)$]
      #cetz.canvas({
        import cetz.draw: *
        import cetz-plot: *
        import calc.pow
        import calc.cos
        import calc: *
        set-style(
          legend: (stroke: none, orientation:ttb, item: (spacing: .3), scale: 80%),
        )

        plot.plot(
          size: (9,6),
          x-tick-step: none,
          y-tick-step: none,
          y-min: 0,
          x-min: 0,
          y-max: 5,
          x-max: 9,
          y-label: [y],
          x-label: [x],
          stroke: 20pt,
          axis-style: "left",
          legend: "north",
          {
            plot.add(t => calc.pow(t, (1/2)), domain: (0,9), label: label_x)
          }
        )
      })
    ]
  )

]

#slide(title: [Dynamics of Multicultural Integration and Conflict])[
  #grid(
    columns: (1fr, 1fr),
    align: (left, center),
    [
      #v(15%)
      Initial state of a simulation in which agents of two groups -- depicted in
      two shades of gray are randomly distributed on a grid.  Black color
      indicates empty spaces to which agents can potentially move.
    ],
    [
      #figure(
        image("png/wouter1.png", height: 80%),
        caption: [de Raad, Nowak, & Borkowski (2013)]
      )
    ],
  )
]
#slide(title: [Dynamics of Multicultural Integration and Conflict])[
  #grid(
    columns: (1fr, 1fr),
    align: (left, left),
    [
      #v(25%)
      Pattern of intergroup contact between agents with
      mutual negative attitudes.
    ],
    [
      #figure(
        image("png/wouter2.png", height: 80%),
        caption: [de Raad, Nowak, & Borkowski (2013)]
      )
    ]
  )

]
#slide(title: [Dynamics of Multicultural Integration and Conflict])[
  #context[
    #set align(center)
    #image("png/wouter3.png", height: 70%)
  ]
  #set text(size: 18pt)
  Pattern of intergroup contact between agents with equal and mutually positive
  attitudes towards each other. In the picture on the left, mutual attitudes are
  1.00; in the right picture the mutual attitudes are 0.50.
]

#slide(title: [Dynamics of Multicultural Integration and Conflict])[
  #context[
    #set align(center)
    #image("png/wouter4.png", height: 70%)
  ]
  #set text(size: 18pt)
  #highlight[Left panel:] A pattern of intergroup contact between mutually
  tolerant agents; attitude towards the other group is 0.00. #highlight[Right
  panel:] the lighter shaded group has a moderately positive attitude of 0.50,
  the dark shaded group has a neutral attitude of 0.00.
]

#slide(title: [Trust Game])[
  #grid(
    columns: (1fr, 1fr),
    align: (left, center),
    [
      #v(20%)
      + Go to the Evolution of Trust website.

      + Explore the game (please either switch off the music or use headphones).

    ],
    [
      #figure(
        image("png/trust_game.png", height: 10cm),
        caption: [from #link("https://ncase.me/trust/")[Evolution of Trust] by Nicky Case]
      )
    ]
  )
]

#focus-slide(background: mainColor)[
  #set align(center)
  What does the strategy in the Trust Game depend on?
]

#focus-slide(background: mainColor)[
  #set align(center)
  Is the model in the Trust Game realistic?
]

#focus-slide(background: mainColor)[
  #set align(center)
  Do you think it would be possible to address the same kind of questions using a different methods? If yes, how?
]

#new-section-slide()[
  Practice!
]

#slide(title: [Google Colab])[
  #grid(
    columns: (1fr, 1fr),
    align: (left, center),
    [
      #set par(justify: false)
      #v(20%)
      + Go to #link("https://colab.research.google.com")[https://colab.research.google.com]

      + Press Upload Notebook.

    ],
    [
      #image("png/colab_upload.png")
    ]
  )
]

#slide(title: [Google Colab])[
  #grid(
    columns: (1fr, 1fr),
    align: (left, center),
    [
      #set par(justify: false)
      #v(20%)
      + Choose GitHub as the source for your notebook.

      + Type: `MikoBie` in the search box.

    ],
    [
      #image("png/colab_github.png")
    ]
  )
]


#slide(title: [Google Colab])[
  #grid(
    columns: (1fr, 1fr),
    align: (left, center),
    [
      #set par(justify: false)
      #v(20%)
      + Select: `dsp` from the list.

      + Open: `N1`.

    ],
    [
      #image("png/colab_dsp.png")
    ]
  )
]

#slide(title: [Bibliography])[
  #set text(14pt)
  - De Raad, W. E., Nowak, A., & Borkowski, W. (2013). Modeling Dynamics of Multicultural Integration and Conflict. W K. Sycara, M. Gelfand, & A. Abbe (Red.), Models for Intercultural Collaboration and Negotiation (T. 6, s. 183–197). Springer Netherlands.
  - Epstein, J. M. (2008) "Why Model?" Journal of Artificial Societies and Social Simulation, 11(4), 12.
  - Goldstone, R. L., & Janssen, M. A. (2005). Computational models of collective behavior. Trends in Cognitive Sciences, 9(9), 424-430.
  - Timpone, R. J., \& Taber, C. S. (1996). Computational Modeling. London: SAGE.
  - Norman, D. A. (1983). Some observations on mental models. In D. Gentner & A. L. Stevens (Eds), Mental models, pp . 7-14. Hillsdale, NJ: Erlbaum.
  - Nowak, A., Szamrej, J., & Latané, B. (1990). From private attitude to public opinion: A dynamic theory of social impact. Psychological review, 97(3), 362.
  - Nowak, A., Rychwalska, A., & Borkowski, W. (2013). Why Simulate? To Develop a Mental Model. Journal of Artificial Societies and Social Simulation, 16(3), 12.
  - Schelling, T. C. (1971). DYNAMIC MODELS OF SEGREGATION. Journal of Mathematical Psychology, 1, 143–186.
]