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
      #highlight[None of us can be excluded from the consumption:] each country is free to use energy resources of its choice; international initiatives are falling short of their initial promises (e.g., Paris Agreement, New Green Deal, or Carbon Neutrality by 2030).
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
  However, the climate emergency has delayed effects, so first-hand experience required for a shift in behavior might not be psychologically available (Myers et al., 2013).

]
#slide(title: [Climate emergency])[
  #grid(
    columns: (1fr, 1.1fr),
    column-gutter: 1em,
    align: (left, right),
    [
      #v(15%)
        - #highlight[Climate change is already visible:] rapid floods, prolonged droughts, or extreme weather conditions (Coumou and Rahmstorf, 2012).

        - #highlight[But not for everyone:] in the temperate climate zones, climate change is psychologically distant (Wang et al., 2019).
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
      - In the VR environment, the participants engage in a tragedy-of-the-commons-based decision-making game.

      - The game provides real-time audio-visual feedback on collective actions.

      - Two between-subjects conditions:
        - Limited visible effects of the participants' actions;
        - Extensive audio-visual effects of the participants' actions;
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
      - Participants must collect this energy to earn points;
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
  [Sound], [By default, the background sound is a pleasant sound of nature. The industrial sound is played instead during the break after $E<0.3$.],
  [Tree], [The color of the tree changes to red during the break after $E < 0.5$.],
  [Cubes], [By default, the color of the energy block during the round is green. If $E < 0.5$ the color changes to orange; if $E < 0.3$ the color changes to red.],
  [Environment outside], [The color of the environment outside changes to red during the break after $E < 0.5$.]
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
    (...) I should kind of pass on mining the resource and I waved at the
    other player – Calm down.
  ]

  #v(10%)
  #quote(attribution: "No Interventions Player")[
    I saw that other players started, like, already having their hands on the
    controllers during the break, so that when the round started, they could
    begin as quickly as possible.
  ]


]

#slide(title: [Ostrom's Principles])[
  + Clearly Defined Boundaries

  + Congruence Between Rules and Local Conditions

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
      #v(5%)
      Appropriation rules restricting time, place, technology, and/or quantity of resource units are related to local conditions and to provision rules requiring labor, material, and/or money.
        - Appropriation Rules;

        - Provision Rules.
    ],
    [
      #image("png/rules.png")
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
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(35%)
      Rapid, low-cost, local arenas exist for resolving conflicts among users or with officials.
    ],
    [
      #image("png/conflict_resolution.jpg", width: 60%)
    ]
  )
]

#slide(title: [Minimal Recognition of Rights])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(35%)
      The rights of local users to make their own rules are recognized by the government.
    ],
    [
      #figure(
        image("png/humna_rights.jpg"),
        caption: [from World Human Rights Protection Commission]
      )
    ]
  )
]

#slide(title: [Nested Enterprises])[
  #v(15%)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(10%)
      When a Common-Pool Resource is closely connected to a larger social-ecological system, governance activities are organized in multiple nested layers.
    ],
    [
      #image("png/layers.png")
    ]
  )
]

#slide(title: [Montreal Protocol])[
  #grid(
    columns: (1.5fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      - Universally ratified by the United Nations in 1987;
      - Aims to protect the ozone layer by phasing out ozone-depleting substances.
      #showybox(
        frame: (
          border-color: blue.darken(50%),
          title-color: blue.lighten(60%),
          body-color: blue.lighten(70%),
        ),
        [
          The terms of the Montreal Protocol establish control measures, timelines, assessment and review, data reporting, methods of dealing with non-compliance, and measures to assist developing countries with compliance.
        ]
      )
    ],
    [
      #v(10%)
      #image("png/montreal.jpg")
    ]
  )
]

#new-section-slide()[Motion Synchrony]

#slide(title: [Motion Synchrony])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      - Mimicking partners' behavior increases the chances of establishing rapport (Miles, Nind, & Macrae, 2009)
      - People tend to synchronize their body movements with their speech (McNeill & Duncan, 2000)
      - Change in head movement patterns
      - Two experimental conditions:
        - Cooperation condition 
        - Competition condition
      
    ],
    [
      #grid(
        rows: (1fr, 1fr),
        row-gutter: 1em,
        [
          #image("png/hats.png")
        ],
        [
          #image("png/hats_people.png")
        ]
      )
    ]
  )
]

#focus-slide(background: mainColor)[
  The experiment aimed to investigate motion synchrony within basic modes of social cognition: cooperation and competition. 
]

#slide(title: [Motion Synchrony])[
  #v(20%)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (center, center),
    [
      #showybox(
        frame: (
          border-color: blue.darken(50%),
          title-color: blue.lighten(60%),
          body-color: blue.lighten(70%),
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
        title: [Cooperation Condition],
        [
          Participants are asked to discuss the items from their lists and pick collectively the ones on which they both agree as useful.

        ]
      )
    ],
    [
      #showybox(
        frame: (
          border-color: red.darken(50%),
          title-color: red.lighten(60%),
          body-color: red.lighten(70%),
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
        title: [Competition Condition],
        [
          Participants are asked to discuss the items from their list and persuade the partner to only take items from their own list.
        ]
      )
    ]
  )
]

#slide(title: [Results])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: -20em,
    [
      #figure(
        image("png/head_cooperation.png", height: 85%),
        caption: [Cooperation]
      )
    ],
    [
      #figure(
        image("png/head_competition.png", height: 85%),
        caption: [Competition]
      )
    ]
  )
]

#slide(title: [VR replication])[
  #v(10%)
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
    align: (center, center, center),
    [
      #image("png/tropical_woman.png")
    ],
    [
      #image("png/tropical_island.png")
    ],
    [
      #image("png/tropical_man.png")
    ]
  )
]

#new-section-slide()[Eye-tracking]

#slide(title: [Regulatory Theory of Social Influence])[
  #grid(
  columns: (1fr, .5fr),
  align: (left, right),
  column-gutter: 1em,
  [
    - The majority of the studies on social influence focus on the source of the influence (e.g., Cialdini, 1995);

    - RTSI focuses on the target of the influence (Nowak, et al., 2020; Nowak, et al., 2023):
      - cognitive resource limits lead to delegation of information processing;
      - interaction between (1) trust towards the source, (2) importance of the issue, (3) coherence of the source, and (4) expertise decides whether to delegate processing of the information.
  ],
  [
    #v(5%)
    #image("png/foot-in-the-door.jpeg")
  ]

  )
]

#slide(title: [Hypotheses])[
  + The importance of the issue regulates the level of information.
    - when the issue is not important (e.g., buying a box of matches), the target is likely to seek processed information (opinions), while when the issue is important, the target is more likely to process the information themselves.
  + Trust towards the source affects whether the target delegates processing of the information.
    - when the target trusts the source (e.g., friends), they are more likely to delegate processing of the information (seek opinions), whereas lack of trust leads to independent processing (facts).
]

#slide(title: [Study material])[
  #grid(columns: (1fr,1fr),
        column-gutter: 1em,
        [
          #v(10%)
          #set align(center)
          #cetz.canvas({
            import cetz.draw: *
            rect((0,0),(12,9), name: "monitor", fill: gray.lighten(40%))
            rect((.25,.25),(5.5,3.75), name: "opinia", fill: white)
            rect((6.5,.25),(11.75,3.75), name: "fakty", fill: white)
            rect((3,5.25),(9,8.75), name: "produkt", fill: white)
            rect((3,4),(9,5), name: "cena", fill: white)
            content("opinia", [#smallcaps[opinions]])
            content("fakty", [#smallcaps[facts]])
            content("cena", [#smallcaps[price]])
            content("produkt", [#smallcaps[product]])

          })
        ],
        [
          #v(20%)
          - #highlight[Importance] was operationalized as a #highlight[price] of the product;
          - 4 products in two price categories;
          - Rotating the side displaying facts and opinions;
          - Built-in #highlight[eyetracker] tracked fixation duration.
        ]
  )
]

#slide(title: [Schemat badawczy])[
  #v(25%)
  #set align(center)
  #cetz.canvas({
    import cetz.draw: *
    rect((0,0), (5,2), name: "trust", fill: green.lighten(40%))
    content("trust", [#smallcaps[Trusted]])
    rect((0,-4), (5,-2), name: "untrust", fill: red.lighten(40%))
    content("untrust", [#smallcaps[Unstrusted]])
    for x in (8,13,18,23) {
      if x in (8,18) {
        rect((x,-2),(x+2,0), name: "price", fill: gray.lighten(40%))
        content("price", box([#set align(center); #text(size: 12pt)[#smallcaps[High \ price]]]))
      } else {
        rect((x,-2),(x+2,0), name: "price", fill: yellow.lighten(60%))
        content("price", box([#set align(center); #text(size: 12pt)[#smallcaps[Low \ price]]]))
      }
      content("price.north", [#text(size: 14pt, weight: "black")[15s]], anchor: "south", padding: .2)

    }
    for x in (10.5, 15.5, 20.5, 25.5){
      rect((x,-2), (x+2,0), name: "rating")
      content("rating", [#box(image("png/rating.png"), width: 1.5cm)])
    }
    line((5.25,1),(7,1), stroke: (dash: "dashed"))
    line((5.25,-3),(7,-3), stroke: (dash: "dashed"))
    line((7,1),(7,-3), stroke: (dash: "dashed"))
    line((7,-1), (7.75,-1), mark: (end: ">"), stroke: (dash:"dashed"))
  })
]

#slide(title: [Results])[
  #v(5%)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(15%)
      - High-price products were observed longer for facts than for opinions.

      - Facts were observed longer for high-price products than for low-price products.
    ],
    [
      #image("png/figure_3.png")
    ]
  )
]

#slide(title: [Results])[
  #v(5%)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #image("png/figure_2.png")
    ],
    [
      #v(15%)
      - In the untrusted condition, facts were observed longer than opinions.
      - Opinions were observed longer in the trusted condition than in the untrusted condition.
    ]
  )
]

#slide(title: [Exercise])[
  #v(10%)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      - Group in teams of 3 people.
      - Think about a study that uses either VR or eye-tracking technology.
      - What would be your research question?
      - What would you measure in your study?
      - How would you analyze the data collected?
    ],
    [
      #image("png/vr_headset.jpg")
    ]
  )
]

#slide(title: [Bibliography])[
  #set text(14pt)
  - Boros, A., Talaga, S., Nowak, A., Biesaga, M., Spanlang, B., Bartkowski, W., Ziembowicz, K., Zurera, M. J. P., Lewandowska, W., & Ganza, R. P. (2026). Gamifying Climate Change: How Climate-Oriented Boosts Influence Strategy in a Virtual Reality Common Pool Resource Game. Proceedings of the 59th Hawaii International Conference on System Sciences, 1527–1536.

  - Cialdini, R. B. (1995). Principles and techniques of social influence. Advanced social psychology, 256, 281.
  

  - Coumou, D., & Rahmstorf, S. (2012). A decade of weather extremes. Nature climate change, 2(7), 491–496.
  
  - Jackson, R. B., Friedlingstein, P., Andrew, R. M., Canadell, J. G., Le Quéré, C., & Peters, G. P. (2019). Persistent fossil fuel growth threatens the Paris Agreement and planetary health. Environmental Research Letters, 14(12), 121001.

  - Miles, L. K., Nind, L. K., & Macrae, C. N. (2009). The rhythm of rapport: Interpersonal synchrony and social perception. Journal of experimental social psychology, 45(3), 585-589.

  - McNeill, D., & Duncan, S. D. (2000). Growth points in thinking-for-speaking. Language and gesture, 1987, 141-161.

  - Myers, T. A., Maibach, E. W., Roser-Renouf, C., Akerlof, K., & Leiserowitz, A. A. (2013). The relationship between personal experience and belief in the reality of global warming. Nature Climate Change, 3(4), 343–347.

  - Nowak, A., Biesaga, M., Ziembowicz, K., Baran, T., & Winkielman, P. (2023). Subjective consistency increases trust. Scientific Reports, 13(1), 5657. 

  - Nowak, A. K., Vallacher, R. R., Rychwalska, A., Roszczyńska-Kurasińska, M., Ziembowicz, K., Biesaga, M., & Kacprzyk-Murawska, M. (2019). Target in Control: Social Influence as Distributed Information Processing. Springer International Publishing.

  - Trope, Y., & Liberman, N. (2010). Construal-level theory of psychological distance. Psychological review, 117(2), 440.

  - Lee, T. M., Markowitz, E. M., Howe, P. D., Ko, C.-Y., & Leiserowitz, A. A. (2015). Predictors of public climate change awareness and risk perception around the world. Nature Climate Change, 5(11), 1014–1020.

  - Lewandowska, W. M., Spanlang, B., Nowak, A., Talaga, S., Zurera, M. J. P., Ganza, R. P., Boros, A., Bartkowski, W., Ziembowicz, K., & Biesaga, M. (2025). Cooperation for environmental sustainability – a common pool resource virtual experience. 2025 IEEE Conference on Virtual Reality and 3D User Interfaces Abstracts and Workshops (VRW), 1542–1543.

  - Wang, S., Hurlstone, M. J., Leviston, Z., Walker, I., & Lawrence, C. (2019). Climate change from a distance: An analysis of construal level and psychological distance from climate change. Frontiers in psychology, 10, 230.



]