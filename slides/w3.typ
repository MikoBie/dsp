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

#new-section-slide()[VR]

#slide(title: [Climate as the common resource])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(15%)
      #highlight[None of us can be excluded from the consumption:] each country is free to use energy resources of its choice, international initiatives are falling short of their initial promises (e.g., Paris Agreement, New Green Deal, or Carbon Neutrality by 2030).
    ],
    [
      #v(5%)
      #image("png/temperature.png", height: 80%)
    ],
  )
]
#slide(title: [Climate as the common resource])[
  #grid(
    columns: (1fr, 1.5fr),
    column-gutter: 1em,
    align: (center, left),
    [
      #image("png/how_many_earths.jpg", height: 100%)
    ],
    [
      #v(25%)
      #highlight[My consuption limits your consumption:] reducing the usage of fossil fuels in energy production could lower the supply of energy and consequently increase the cost of living in the short term (Jackson et al., 2019).
    ],
  )

]

#focus-slide(background: mainColor)[
  However, climate emergency has delayed effects so first-hand experience required for shift in behavior might not be psychologically available (Myers et al., 2013).

]
#slide(title: [Climate emergency])[
  #grid(
    columns: (1fr, 1.1fr),
    column-gutter: 1em,
    align: (left, right),
    [
      #v(15%)
        - #highlight[Climate change is already visible:] rapid floods, prolonged droughts, or extreme weather conditions (Coumou and Rahmstorf, 2012).

        - #highlight[But not for everyone:] in the temperate climate zones climate change is psychologically distant (Wang et al., 2019).
    ],
    [
      #figure(
        image("png/Lee_2015.png", height: 80%),
        caption: [Lee et al., 2015]
      )
    ]
  )
]

#focus-slide(background: mainColor)[
  According to the Construal Level Theory of Psychological Distance,
  #highlight[events that are more distant in temporal, spatial, and social
  dimension] or hypothetical events with uncertain probability of occurrence are
  constructed on a more abstract level (Trope and Liberman, 2010); they are #highlight[perceived as less real.]
]

#focus-slide(background: mainColor)[
  So, we wanted to investigate whether immersive VR experiences can reduce the psychological distance to climate emergency effects and promote sustainable behavior.
]

#slide(title: [VR Climate Game])[

  #grid(
    columns: (1fr, .7fr),
    column-gutter: 1em,
    align: (left, left),
    [
      - In the VR environment the participants engage in tragedy of the commons-based decision-making game.

      - The game provides real-time audio-visual feedback on collective actions.

      - Two between subjects conditions:
        - Limited visible effects of the participants actions;
        - Extensive audio-visible effects of the participants actions;
    ],
    [
      #v(5%)
      #image("png/gameplay.png", height: 80%)
    ]
  )
]

#slide(title: [VR Climate Game])[

  #grid(
    columns: (1fr, .7fr),
    column-gutter: 1em,
    align: (left, left),
    [
      - Players are seated around a central table where a common energy resource is situated;
      - Participants must collect these energy to earn pointsa;
      - The game is structured into eight 30-second rounds of harvesting, each followed by a 15-second break;
      - During the breaks, players in the experimental condition receive auditory and visual feedback on the state of their environment and their collective strategy.
    ],
    [
      #v(5%)
      #image("png/gameplay.png", height: 80%)
    ]
  )
]

#slide(title: [Audio-Visual Feedback])[
#table(
  columns: (1fr, 4fr),
    align: (x,y) =>
      if y == 0 {center + horizon}
      else if x == 0 {center + horizon}
      else {left + horizon}, 
  table.header( [Intervention], [Description]),
  column-gutter: (.1em, 0em, 0em, 0em),
  row-gutter: (.1em, 0em, 0em, 0em),
  [Fog], [The red fog appears during the break after $E<0.3$],
  [Sound], [By default the background sound is a pleasant sound of nature. The industrial sound is played instead during the break after $E<0.3$.],
  [Tree], [The color of the tree changes to red during the break after $E < 0.5$],
  [Cubes], [By default the color of the energy block during the round is green. If $E < 0.5$ the color changes to orange; if $E < 0.3$ the color changes to red.],
  [Environment outside], [The color of the environment outside changes to red during the break after $E < 0.5$]
)
]

#slide(title: [Results -- Environment Condition])[
  #set align(center)
  #image("png/average_environment.png", height: 100%)
]

#slide(title: [Results -- Wealth Distribution])[
  #set align(center)
  #image("png/average_wealth.png", height: 100%)
]

#slide(title: [Results -- Qualitative])[
  #quote(attribution: "Interventions Player")[
    Later when I saw that it was uneven...  well, then I started to realize that
    (...) I should kind of pass with mining the resource and I waved at the
    other player – Calm down.
  ]
  #quote(attribution: "No Interventions Player")[
    I saw that other players started, like, already having their hands on the
    controllers during the break, so that when the round started, they could
    begin as quickly as possible.
  ]


]

#slide(title: [Ostrom's Principles Summary])[
  + Clearly Defined Boundaries

  + Congruence between appropriation and provision rules and local conditions

  + Collective-Choice Arrangements

  + Monitoring

  + Graduated Sanctions

  + Conflict-Resolution Mechanisms

  + Minimal Recognition of Rights

  + Nested Enterprises
]

#slide(title: [Clearly Defined Boundaries])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(10%)
      Individuals or households who have rights to withdraw resource units from the Common-Pool Resource must be clearly defined, as must the boundaries of the Common-Pool Resource itself.
        - User Boundaries;

        - Resource Boundaries.
    ],
    [
      #image("png/boundaries.jpg")
    ]
  )
] 

#slide(title: [Congruence between rules and local conditions])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      Appropriation rules restricting time, place, technology, and/or quantity of resource units are related to local conditions and to provision rules requiring labor, material, and/or money.
        - Appropriation Rules;.
        - Provision Rules.
    ],
    [
    ]
  )
]
#slide(title: [Collective-Choice Arrangements])[
  #v(15%)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(15%)
      Most individuals affected by a resource regime are authorized to participate in making and modifying its rules.
    ],
    [
      #figure(
        image("png/vote.webp"),
        caption: [from Pew Research Center]
      )
    ]
  )
]

#slide(title: [Monitoring])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(15%)
      Monitors, who actively audit Common-Pool Resource conditions and appropriator behavior, are accountable to the appropriators or are the appropriators.
        - Monitoring Users;

        - Monitoring the Resource.
    ],
    [
      #image("png/watchmen.png")
    ]
  )
]

#slide(title: [Graduated Sanctions])[
  #v(5%)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(20%)
      Sanctions for rule violations start very low but become stronger if a user repeatedly violates a rule.
    ],
    [
      #image("png/escaleted.jpg")
    ]
  )
]

#slide(title: [Conflict-Resolution Mechanisms])[
  Rapid, low-cost, local arenas exist for resolving conflicts among users or with officials.
]

#slide(title: [Minimal Recognition of Rights])[
  The rights of local users to make their own rules are recognized by the government.
]

#slide(title: [Nested Enterprises])[
  When a common-pool resource is closely connected to a larger social-ecological system, governance activities are organized in multiple nested layers.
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