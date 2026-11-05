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
  short-title: [DSP: Dynamical approach to relationships],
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
  subtitle: [A dynamical approach to relationships],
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

#slide(title: [Human-to-human Synchronization])[
  - People tend to spontaneously often unconsciously synchronize in simple actions, for example, when walking together (van Ulzen, Lamoth, Daffertshofer, Semin, & Beek, 2008) or clapping (Neda et al., 2000).
  - Movement synchrony increases perceptual sensitivity and facilitates success in joint actions by fostering social cohesion (Valdesolo, Ouyang, & DeSteno, 2010).
  - Being synchronized leads to more positive evaluations of the interaction partner (Kulesza & Nowak, 2007; Miles, Nind, & Macrae, 2009).
  - Furthermore, it increases the chances of establishing a rapport -- defined as an affective state of mutual attention and positivity -- in daily life situations (Bernieri, 1988; Isabella & Belsky, 1991; Tickle-Degnen & Rosenthal, 1990).
]

#slide(title: [Human-to-human Synchronization])[
  #set align(center)
  #image("png/sopranos.jpeg")

]

#slide(title: [Human-to-machine Synchronization])[
  #grid(
    rows: (1fr, 1fr),
    row-gutter: 1em,
    [
      #grid(
        columns: (1fr, 1fr),
        column-gutter: 1em,
        [
          #v(10%)
          Bartkowski et al. (2023) investigated whether synchronized movements between humans and non-humanoid machines also affected perception of the robotic partner.
        ],
        [
          #set align(center)
          #image("png/bartkowski.jpg")
        ]
      )
    ],
    [
      #set align(center)
      #cetz.canvas({
        import cetz.draw: *

        content((0,0), [#box(width: 3cm)[#image("png/robot-human.png")]])
        content((0, -3), [#smallcaps[Interaction with\ the Robot]])

        content((10, 0), [#box(width: 3cm)[#image("png/questionnaire.png")]])
        content((10, -3), [#smallcaps[Trust\ Questionnaire]])

        content((20, 0), [#box(width: 8cm)[#image("png/trust_game_small.png")]])
        content((20, -3), [#smallcaps[Trust\ Game]])

        line((2,0), (8,0), mark: (end: ">"), stroke: (dash: "dashed"))
        line((12,0), (16,0), mark: (end: ">"), stroke: (dash: "dashed"))

      })
    ]
  )
]

#slide(title: [Trust Game])[
  #figure(
    image("png/trust_game.png", height: 10cm),
    caption: [from #link("https://ncase.me/trust/")[Evolution of Trust] by Nicky Case]
  )
]

#slide(title: [Bartkowski et al. (2023)])[
  #context[
    #set align(center)
    #image("png/bartkowski_results.jpg")
  ]
  #v(10%)

  Synchronization with non-humanoid machines affects declarative trust but not behavioral trust.
]

#focus-slide(background: mainColor)[
  While most of the studies in this field focus on the effects occurring within the synchronizing partners, behavioral synchronization can also be observed by third parties and used to infer judgments about the people interacting.
]

#slide(title: [Perception of Synchronization])[
  -  Movement synchrony serves as a cue for observers to infer social relations between individuals.
    - Movement synchrony suggests the unity and rapport of non-human objects (Lakens, 2010; Miles et al., 2009).
    - Lakens and Stel (2011) showed that attributed rapport and perceived unity of the group were rated higher in the synchrony condition.

  - Kavanagh et al. (2011) argued that third-party observers make judgments about individuals’ competence on the basis of their decisions concerning whether and whom to mimic. Contrary to the notion that mimicry is uniformly beneficial to the mimicker, people who mimicked an unfriendly model were rated as less competent than nonmimics. 
]

#focus-slide(background: mainColor)[
  A positive reputation depends not only on the ability to mimic, but also on the ability to discriminate when not to mimic.
]

#slide(title: [Emotions and Synchronization])[
  #grid(
    rows: (.3fr, 1fr),
    row-gutter: 1em,
    [
      Biesaga et al. (2018) investigated whether observed synchronization biases the perception of emotions expressed by a neutral person and an observer’s attitude towards this person.
    ],
    [
      #grid(
        columns: (1fr, 1fr),
        column-gutter: 1em,
        [
          #figure(
            image("png/biesaga_1.png"),
            caption:[]
          )
        ],
        [
          #figure(
            image("png/biesaga_2.png"),
            caption:[]
          )

        ]
      )
    ]
  )
]

#slide(title: [Biesaga et al. (2018)])[
  #grid(
    rows: (1fr, .5fr),
    row-gutter: 1em,
    [
      #grid(
        columns: (1fr, 1fr),
        row-gutter: 1em,
        [
          #figure(
            image("png/biesaga_results1.png"),
            caption:[]
          )
        ],
        [
          #v(9%)
          #figure(
            image("png/biesaga_results2.png", height: 90%),
            caption:[]
          )
        ]
      )
    ],
    [
      The results showed a divergent pattern of effects for different forms of synchronization. In Study 1, synchronous flashing biased only the perceived emotions. In Study 2, synchrony of movement affected participants’ attitudes towards the observed person.
    ]
  )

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

#focus-slide(background: mainColor)[
  #set align(center)
  Thank You!
]

#focus-slide(background: mainColor)[
  When the tempo of behavior is increased, it may prove to impossible for people to coordinate their respective behaviors in any other than in phase manner.
]

#slide(title: [The tempo of movement])[
  #grid(
    columns: (1.12fr, 1fr),
    column-gutter: 1em,
    [
      #figure(
        image("png/outboarding.jpg"),
        caption:[Outboarding a plane]
      )
    ],
    [
      #figure(
        image("png/arguing.png"),
        caption:[Arguing]
      )
    ]
  )
]

#new-section-slide()[
  Conflict
]

#slide(title: [Exercise])[
  #v(15%)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      + Think of a recent disagreement you have experienced.

      + What were your goals and the goals of the other party?

      + What kind of actions you took to resolve the disagreement?
    ],
    [
      #image("png/mayo.jpg")
    ]
  )

]

#slide(title: [Conflict])[
  #quote(attribution: "Morten Deutsch")[
    [Conflict is] a perceived divergence of interests or a belief that current aspirations cannot be achieved simultaneously.]
  
  - Interdependence of goals:
    - Positive interdependence: we sink or swim together;
    - Negative interdependence: if I swim, you sink.

  - Type of action taken by the people involved:
    - Effective actions: improve the probability of obtaining the goal;
    - Bungling actions: worsen the actor’s chances of obtaining the goal.
  
]

#focus-slide(background: mainColor)[
  Whether the process of conflict resolution will be cooperative or competitive depends highly on goal interdependence and actions taken.
]

#slide(title: [Cooperation])[

 Cooperation primarily depends on individual factors and situational factors. 

 #set par(justify: false)

 #grid(
   columns: (1fr, 1fr),
   column-gutter: 1em,
   align: left,
   [
    #smallcaps[Individual factors]
    - Social value orientations;

    - Personality traits (e.g., agreeableness, empathy);

    - Past experiences and learning;

    - etc.

   ],
   [
    #smallcaps[Situational factors]

    - Social norms;

    - Group membership;

    - Communication;

    - Emotions;

    - etc.
   ]
 )
]

#slide(title: [Exercise])[
  #grid(
    columns: (1fr, 1.1fr),
    column-gutter: 1em,
    [
      #v(15%)
      + Think, what would be your strategy in single round trust game.

      + What would be your strategy in repeated trust game?
    ],
    [
      #figure(
        image("png/trust_game.png", height: 10cm),
        caption: [from #link("https://ncase.me/trust/")[Evolution of Trust] by Nicky Case]
      )
    ],
  )
]

#focus-slide(background: mainColor)[

  The most succesive strategy in iterated prisoner's dillema is tit-for-tat (equivalent retaliation strategy): #highlight[start with cooperation, then replicate the opponent's previous move in subsequent rounds.]


]

#focus-slide(background: mainColor)[
  #show quote: it => [
    #it.body

    #set text(size: 22pt)
    #set align(right)
    -- #it.attribution
  ]
  #quote(attribution: "Dutsch's Crude Law of Social Relations")[
    The characteristic processes and effects elicited by a given type of social relationship also tend to elicit that type of social relationship.
  ]
]

#slide(title: [Feedback Loop of Conflict])[
  #set par(justify: false)
  #grid(
    columns: (1fr, .5fr),
    column-gutter: 1em,
    [
      #cetz.canvas({
        import cetz.draw: *

        content((0,0), [#smallcaps[A's desires\ for vengeance]])
        content((0, -4), [#smallcaps[A's feeling\ of loss]])
        arc-through((10,1), (5, 4), (0,1), mark: (start: ">"), stroke: (thickness: 2pt, dash: "dashed"), name: "a-attacks-b")
        content("a-attacks-b.mid", [#box(fill: white, height: 1cm, width: 5cm)[#smallcaps[A attacks B]]])

        content((10,0), [#smallcaps[B's feeling\ of loss]])
        line((10,-1), (10,-3), mark: (end: ">"), stroke: (thickness: 2pt, dash: "dashed"))
        line((0,-1), (0,-3), mark: (start: ">"), stroke: (thickness: 2pt, dash: "dashed"))
        content((10,-4), [#smallcaps[B's desires\ for vengeance]])

        content((5, -1.5), [#box(width: 4cm)[#image("png/wojak.jpg")]])

        arc-through((0,-5), (5, -8), (10,-5), mark: (start: ">"), stroke: (thickness: 2pt, dash: "dashed"), name: "b-attacks-a")
        content("b-attacks-a.mid", [#box(fill: white, height: 1cm, width: 5cm)[#smallcaps[B attacks A]]])
      })
    ],
    [
      #figure(
        image("png/vendetta.jpg", height: 80%),
        caption: [Remember, remember the 5th of November!]
      )
    ]
  )

]

#slide(title: [Conflict escalation])[
  #grid(
    columns: (1fr, .5fr),
    column-gutter: 1em,
    [
      Conflict escalation refers to the process by which conflicts intensify over time, often leading to more severe disputes and potentially destructive outcomes. It is characterized by:
      - rigid aspirations;
      - alternatives provide little benefit;
      - tendency to overreact;
      - reduced inhibitions against aggresive actions;
      - escalation of retaliatory behavior;
      - reduced capacity for conflict management.

      At some point, the #highlight[goal shifts from self-advancement to harming the other party.]
    ],
    [
      #image("png/strangelove.jpg", height: 100%)
    ]
    
  )
]

#slide(title: [Dynamical Systems Approach to Conflict])[

  #grid(
    columns: (.8fr, 1fr),
    column-gutter: 1em,
    [
      The dynamical systems approach to conflict views conflicts as evolving processes influenced by the interactions between parties over time. It emphasizes:
      - feedback loops;

      - non-linear dynamics;

      - dependence on past states;

      - phase transitions in conflict intensity.
    ],
    [
      #image("png/coyote.jpg")
    ]
  )

]

#slide(title: [Conflict as an Attractor])[

  #grid(
    columns: (.8fr, 1fr),
    column-gutter: 1em,
    [
      In the context of dynamical systems, a conflict can be seen as an attractor, a state towards which the system tends to evolve. This perspective highlights:
      - conflict might be a stable state;

      - conflicts can exhibit attractor-like behavior, drawing the system back even after perturbations.
    ],
    [
      #grid(
      columns: (1fr, 1fr),
      [
        #image("png/tom_and_jerry1.png")
      ],
      [
        #image("png/tom_and_jerry2.png")
      ]

      )

    ]
  )

]

#slide(title: [Conflict as an Attractor])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(05%)
      #cetz.canvas({
      import cetz.draw: *
      import cetz-plot: *
      import calc.pow
      import calc.cos
      import calc: *

      set-style(axes: (stroke: 1.5pt, tick: (stroke: 0pt), label: (offset:10pt)))

      plot.plot(
      size: (12, 8),
      axis-style: none,
      x-tick-step: none,
      y-tick-step: none,
      y-label: none,
      x-label: [Czas],
      stroke: 10pt,
      name: "plot",
      legend: none,
      {
        plot.add(t => cos(t * calc.pi), domain: (0, 2),  style: (fill: white, stroke: red))
        plot.add(t => cos(t * calc.pi), domain: (2, 4),  style: (fill: white, stroke: green))
      })
        on-layer(1, {
          circle((3,.28), radius: .2, fill: blue)
          content((3, -.5), [Conflict])
          content((9, -.5), [Peace])
        })
      })
    ],
    [
      Each state of the system (attractor) is characterized by:

      - depth of the attractor basin, indicating stability against perturbations.
      - width of the attractor basin, reflecting the range of initial conditions leading to the attractor.
      - shape of the attractor basin, which can influence the system's response to different types of perturbations.
    ]
  )
]

#slide(title: [Dynamics of marital conflict])[
  #grid(
    columns: (2.5fr, 1fr),
    column-gutter: 1em,
    [
      Gottman and Levenson (2002) explored the strength of couple's conflict attractor by assessing their ability to recover from conflicts and return to a stable state.
      - Couples which were able to stabilize on the positive conversation shortly after a conflict discussion proved to have a strong attractor for positive interactions.
      - Couples showing disgust, anger, or runaway responses during the imposed positive conversation, demonstrated the effect of a continous pulling force toward the conflict attractor and a weak attractor for positive interaction.
    ],
    [
      #image("png/mariege_story.png")
    ]
  )
]

#focus-slide(background: mainColor)[
  #set align(center)

  What does shape the mood of the partner in the relationship?
]

#slide(title: [Dynamics of a marriage model])[
  #grid(
    columns: (1.5fr, 1fr),
    column-gutter: 1em,
    [
      #v(15%)
      The mood of the partner depends on:
      - their own previous mood,
      - the influence of their partner's mood,
      - and some external influences.
      #context[
        #set align(center)
        $W_(t+1) = r_(1) times W_(t) + I_(H W)(H_(t)) + a$

        $H_(t+1) = r_(1) times H_(t) + I_(W H)(W_(t)) + b$
      ]
      
    ],
    [
      #image("png/krammer.jpg")
    ]
  )
]

#slide(title: [Influence function])[
  #v(15%)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      The influence function is typically represented as a piecewise function:
      - Negative influence when the partner's mood is below the negative threshold.
      - Positive influence when the partner's mood is above the positive threshold.
      - Zero influence otherwise.
    ],
    [
      #figure(
        image("png/gottman_function.png"),
        caption: [Gottman et al., 1999]
      )
    ]
  )
]

#slide(title: [Gottman et al., 1999])[
  #set text(14pt)

  #show table.cell.where(y: 0): it => {
    set text(white, weight: "black")
    it
  }
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
  #table(
    columns: (1fr, 1fr, 1fr,),
    align: (x,y) =>
      if y == 0 {center + horizon}
      else if x == 0 {left + horizon}
      else {center + horizon}, 
    inset: (x: .4em, y: .5em),
    fill: (x, y) => 
      if y > 0 and calc.rem-euclid(y, 2) == 0 {blue.lighten(50%)}
      else if y == 0 {mainColor}
      else {white},
    column-gutter: (.1em, 0em, 0em, 0em),
    row-gutter: (.1em, 0em, 0em, 0em),
    table.header([Parameter],[Stable Marriage], [Divorcing Marriage]),
    [a],[0.3],[-1.3],
    [b],[0.4],[-1.3],
    [r1],[0.4],[0.4],
    [r2],[0.4],[0.3],
    [thresh_neg_w],[-5.3],[-4],
    [thresh_pos_w],[8.2],[1.5],
    [thresh_neg_h],[-5.3],[-4],
    [thresh_pos_h],[8.4],[1.5],
    [val_neg_w],[-2],[-2],
    [val_pos_w],[2],[-2],
    [val_neg_h],[-2],[2],
    [val_pos_h],[2],[-2],
  )
    ],
    [
      #grid(
        rows: (1fr, 1fr),
        row-gutter: 0em,
        [
          #figure(
            image("png/gottman_simulation.png"),
            caption: []
          )
        ],
        [
          #figure(
            image("png/gottman_simulation2.png"),
            caption: [Simulation results]
          )

        ]
      )
    ]
  )

]

#slide(title: [Gottman et al., 1999])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #figure(
        image("png/gottman_attractors.png"),
        caption: []
      )
    ],
    [
      In real data, there are two classes of steady states:
      - one corresponding to a positive attractor
      - one corresponding to a negative attractor

      Both types of attractors are observed in the experimental data. In healthy couples, the positive attractor is more prevalent, while in distressed couples, the negative attractor is more common.
    ]
  )
]

#slide(title: [Bibliography])[
  #set text(14pt)
  - Bartkowski, W., Nowak, A., Czajkowski, F. I., Schmidt, A., & Müller, F. (2023, April). In sync: Exploring synchronization to increase trust between humans and non-humanoid robots. In Proceedings of the 2023 CHI Conference on Human Factors in Computing Systems (pp. 1-14).
  - Bernieri, F. J. (1988). Coordinated movement and rapport in teacher-student interactions. Journal of Nonverbal Behavior, 12(2), 120–138.
  - Biesaga, M., Motyka, P., & Nowak, Andrzej. (2018). The Effects of Synchronization With Either Joyful or Angry People on Perception of an Emotionally Neutral Person. Social Psychology Bulletin, 13(4), 1–19.
  - Gottman, J. M., & Levenson, R. W. (2002). A two‐factor model for predicting when a couple will divorce: Exploratory analyses using 14‐year longitudinal data. Family process, 41(1), 83-96.
  - Gottman, J., Swanson, C., & Murray, J. (1999). The mathematics of marital conflict: Dynamic mathematical nonlinear modeling of newlywed marital interaction. Journal of Family Psychology, 13(1), 3.
  - Kulesza, W., & Nowak, A. (2007). Dlaczego Ciebie lubię? Bo się koordynujemy. In K. Winkowska-Nowak, A. Nowak, & A. Rychwalska (Eds.), Modelowanie matematyczne i symulacje komputerowe w naukach społecznych. Warszawa, Poland: Wydawnictwo SWPS Academica.
  - Néda, Z., Ravasz, E., Brechet, Y., Vicsek, T., & Barabási, A. L. (2000). The sound of many hands clapping. Nature, 403(6772), 849-850.
  - Kelley, H. H., Berscheid, E., Christensen, A., Harvey, J. H., Huston, T. L., Levinger, G., & Peterson, D. R. (1983). Analyzing close relationships. In H. H. Kelley, E. Berscheid, A. Christensen, J. H. Harvey, T. L. Huston, G. Levinger & D. R. Peterson (Eds.), Close relationships (pp. 20-67). New York, NY: Freeman.
  - Miles, L. K., Nind, L. K., & Macrae, N. C. (2009). The rhythm of rapport: Interpersonal synchrony and social perception. Journal of Experimental Social Psychology, 45(3), 585–589.
  - Schmidt, R. C., Carello, C., & Turvey, M. T. (1990). Phase transitions and critical fluctuations in the visual coordination of rhythmic movements between people. Journal of Experimental Psychology: Human Perception and Performance, 16(2), 227–247.
  - Tickle-Degnen, L., & Rosenthal, R. (1990). The nature of rapport and its nonverbal correlates. Psychological Inquiry, 1(4), 285–293.
  - Valdesolo, P., Ouyang, J., & DeSteno, D. (2010). The rhythm of joint action: Synchrony promotes cooperative ability. Journal of Experimental Social Psychology, 46(4), 693–695.
  - van Ulzen, N. R., Lamoth, C. J., Daffertshofer, A., Semin, G. R., & Beek, P. J. (2008). Characteristics of instructed and uninstructed interpersonal coordination while walking side-by-side. Neuroscience Letters, 432(2), 88–93.
  - Zivotofsky, A. Z., & Hausdorff, J. M. (2007). The sensory feedback mechanisms enabling couples to walk synchronously: An initial investigation. Journal of Neuroengineering and Rehabilitation, 4(1).


]

