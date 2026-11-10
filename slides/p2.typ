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
  subtitle: [Dynamical approach to self],
  date: [21 October 2026],//datetime.today().display("[day] [month repr:long] [year]"),
  funding: [#link("mailto:mbiesaga@swps.edu.pl")[mbiesaga\@swps.edu.pl]],
)

// Regular slide.
//#slide(title: [Exercise])[
//  #grid(
//    columns: (1fr, 1fr),
//    column-gutter: 1em,
//    [
//      #v(25%)
//      + Take a piece of paper and write your name using your dominant hand.
//      + Now, try writing your name with your non-dominant hand.
//    ],
//    [
//    ]
//  )
//]
//
//#slide(title: [Exercise])[
//
//  #grid(
//    columns: (1fr, 1fr),
//    column-gutter: 1em,
//    [
//      #v(25%)
//      + Was writing with both hands equally easy or difficult?
//      + What did you focus on while writing with each hand?
//    ],
//    [
//      #image("png/signature.jpg")
//    ]
//  )
//]
//
//#slide(title: [Action Identification Theory])[
//  
//  
//]




#focus-slide(background: mainColor)[
  #set align(center)
  What is self?
]

#slide(title: [What is Self?])[
  #grid(
    columns: (1fr, .8fr),
    column-gutter: 1em,
    [
      The Self holds an enormous amount of information about us, including everything that has happened in our lives and that we consider personally relevant, even in the slightest way. This includes:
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
        align: (left, left),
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
        align: (left, left),
        [
          + I am smart.
          + I am funny.
          + I am handsome.
          + I am smart.
          + I am funny.
        ],
        [
          5. I am handsome.
          + I am smart.
          + I am intelligent.
          + I am funny.
          + I am modest.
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

#slide(title: [Self])[
  #v(5%)
  #grid(
    columns: (1fr, .8fr),
    column-gutter: 2em,
    [
       Traditionally, the concept of self has been understood as a #highlight[stable, generalized, average view of oneself:]
    - Material vs social vs spiritual (James, 1890);
    - Individual vs collective (Mead, 1934);
    - Personal vs public vs cultural (Baumaister, 1986; Triandis, 1989);
    - Independent vs interdependent (Markus & Kitayama, 1991).
    ],
    [
      #set align(center)
      #image("png/stone.jpg", width: 80%)
    ]
  )
]

#slide(title: [Complexity of Self])[
  Newer approaches to understanding the self emphasize its multifaceted and multidimensional aspects (e.g., Epstein, 1980; Carver & Scheier, 1981).

  #showybox(
    frame: (
      border-color: yellow.darken(50%),
      title-color: yellow.lighten(60%),
      body-color: white//otherColor.lighten(80%)
    ),
    title-style: (
      color: black,
      weight: "bold",
      align: center
    ),
    shadow: (
      offset: 3pt,
    ),
    title: "Self",
    [
      A #highlight[set or collection of self-relevant information:] images, schemas, conceptions, prototypes, theories, goals, or tasks which, together, form a coherent structure of self-view.
    ],
    [
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 1em,
      [
        #showybox(
          frame: (
            border-color: yellow.darken(50%),
            title-color: yellow.lighten(60%),
            body-color: white//otherColor.lighten(80%)
          ),
          [
          Valence of the information (positive vs negative)
        ])
      ],
      [
        #showybox(
          frame: (
            border-color: yellow.darken(50%),
            title-color: yellow.lighten(60%),
            body-color: white//otherColor.lighten(80%)
          ),
          [
          Centrality of the information to our self-concept (strength)
        ])
      ]
    )
  ]
  )
]

#slide(title: [Dynamism of Self])[
  #v(10%)
  No matter the theoretical approach, psychologists generally agree that the self is a dynamic (active) interpretive structure that mediates:
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #showybox(
        frame: (
          border-color: yellow.darken(50%),
          title-color: yellow.lighten(60%),
          body-color: white//otherColor.lighten(80%)
        ),
        title-style: (
          color: black,
          weight: "bold",
          align: center
        ),
        shadow: (
          offset: 3pt,
        ),
        title: "Intrapersonal processes",
        [
          - information processing,
          - affect,
          - motivation,
          - etc.

        ]
      )
    ],
    [
      #showybox(
        frame: (
          border-color: blue.darken(50%),
          title-color: blue.lighten(60%),
          body-color: white//otherColor.lighten(80%)
        ),
        title-style: (
          color: black,
          weight: "bold",
          align: center
        ),
        shadow: (
          offset: 3pt,
        ),
        title: "Interpersonal processes",
        [
          - social perception,
          - choice of interaction strategy,
          - reaction to feedback,
          - etc.
        ]
      )
    ]
  )



  //Self concept appears in the stream of our consciousness often, and is subject to constant auto-evaluation.

  //How we evaluate the self is the basis of our self-esteem.

  //Our drive for a coherent (not necessarily positive!) self-concept leads to a variety of processes that are supposed to “protect” the self from incoherent feedback
  //Presumably because it makes the world more predictable

]


#focus-slide(background: mainColor)[
  #set quote(block: true)

  #quote(attribution: "Nowak et al., 2002", quotes: true)[
    [Self] is a #highlight[relatively coherent] structure within which the multitude of self-relevant thoughts and feelings achieve #highlight[organization.]]

]

#slide(title: [Society of Self])[
  #grid(
    columns: (1fr, .9fr),
    column-gutter: 1em,
    [
      The self is viewed as a complex dynamical system in which:
      - Elements of the self-view interact with one another, creating a coherent macrostructure that cannot be reduced to the sum of its parts.
      - multiple feedback loops:
        - Congruent elements provide cross-validation,
        - Incongruent elements set in motion the processes that aim to eliminate the incoherence.
    ],
    [
      #image("png/dougneil.jpg")
    ]
  )
]

#slide(title: [Society of Self])[
  #v(10%)
  #grid(
    columns: (1fr, .9fr),
    column-gutter: 1em,
    [
      Each tile represents an individual piece of self-knowledge with two properties:
      - valence (either -1 or 1);
      - relevance (a value between 0 and 1).
      
      Elements tend to adapt the valence most characteristic of their neighbors:
        #context[
          #set align(center)
          $V_i = sum V_j times W_j$
        ]
    ],
    [
      #figure(
        image("png/grid_society_of_self.png"),
        caption: [from Nowak et al., 2002]
      )
    ]
  )
]


#focus-slide(background: mainColor)[
  According to the Society of Self model, effective integration is signaled by evaluative consistency.
]

#slide(title: [Society of Self])[
  #context[
      #set text(14pt)
      #set align(center)
      #figure(
        image("png/society_of_self.png", height: 30%),
        caption: [Computer simulation of the self-organization process (Nowak et al., 2002)]
      )
  ]
  - As long as the local areas of self-system are internally coherent with respect to evaluation, a person has a coherent self-concept;
  - Incoherent self-aspects are open to redefinition;
  - People may turn to others to facilitate the internal process of achieving coherence in their self-concept;
  - Any information (even absurd) can be incorporated into the system when a person lacks the cognitive resources to check for inconsistencies.
]

#slide(title: [Society of Self])[
  #v(10%)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #figure(
        image("png/basketball.jpg"),
        caption: [Great basketball player]
      )
    ],
    [
      #figure(
        image("png/baseball.jpeg"),
        caption: [Average baseball player]
      )
    ]
  )
]

#slide(title: [Society of Self])[
  #grid(
    columns: (1fr, .9fr),
    column-gutter: 1em,
    [
      #v(15%)
      Self-esteem:
      #context[
        #set align(center)
        $"SE" = (sum_(i)^(n) V_i times W_i)/(sum_(i)^(n)W_i)$
      ]
      #v(10%) 
      People with high global self-esteem tend to have a more evaluatively differentiated self-concept.
    ],
    [
      #v(10%)
      #image("png/jordan_smile.jpg")
    ]
  )

]

#focus-slide(background: mainColor)[
  However, when the self-reflection activates positive thoughts, other positive self-aspects are more likely to appear in the stream of consciousness, and vice-versa.
]

#slide(title: [Positive Attractor])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(20%)
      The system tends to stabilize around the positive self-aspects. When perturbed by negative information, it quickly returns to the positive state.
    ],
    [
      #figure(
        image("png/positive_self.png"),
        caption: [The self-concept with a positive bias]
      )
    ]
  )
]

#slide(title: [Negative Attractor])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #figure(
        image("png/negative_self.png"),
        caption: [The self-concept with a negative bias]
      )
    ],
    [
      #v(20%)
      The system tends to stabilize around the negative self-aspects. When perturbed by positive information, it quickly returns to the negative state.
    ],
  )
]

#focus-slide(background: mainColor)[

  #quote(attribution: "Johnson and Nowak, 2002", quotes: false)[
    However, #highlight[negative self-evaluation] linked to depressive states is related, not so much to the existence of a strong attractor in negative areas of self-evaluation, but to a #highlight[lack of any attractors that would stabilize self-evaluation.]
  ]

]

#slide(title: [Depression])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(25%)
      Depression might be manifested as a lack of stable self-evaluation attractors, leading to vulnerability to negative self-perceptions.
    ],
    [
      #figure(
        image("png/lack_attractors.png", width: 100%),
        caption: [#set text(fill:black, size: 18pt); from Johnson and Nowak, 2002]
      )
    ]
  )
]


#focus-slide(background: mainColor)[
  The self provides the means by which human experience is structured and interpreted, shaping how individuals perceive and respond to the world around them. However, the self is itself subject to control and organization. In other words...
]


 
#focus-slide(background: mainColor)[

  #quote(attribution: "Jean-Paul Sartre, 1938", quotes: true)[
    (...) #highlight[a man is always a teller of tales,] he sees everything that happens to him through them; and he #highlight[tries to live his own life] as if he were telling a story. But you have to choose: live or tell.
  ]
]

#slide(title: [Exercise])[
  #v(5%)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(25%)
      Please pair up and tell each other about a funny experience with your best friend.
    ],
    [
      #image("png/barstudio.jpeg")
    ]
  )
]

#slide(title: [Exercise])[
  #v(5%)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(20%)
      + How many psychological constructs did you use?
      + Did you mention any personality traits?
    
    ],
    [
      #image("png/barstudio.jpeg")
    ]
  )
]

#focus-slide(background: mainColor)[
  #quote(attribution: "McAdams, 2001")[
    As personality psychologists began to turn their attention to people's lives, they found notions such as #highlight["story" and "narrative"] to be especially useful in conveying the coherence and the meaning of lives.
  ]
]

#slide(title: [Life is a play])[
  #v(10%)
  #grid(
    columns: (1fr, .9fr),
    column-gutter: 1em,
    [
      #v(5%)
      - In the 1980s, the concept of single-trait personality research was challenged by the idea that individuals' behavior should be understood as part of a broader life narrative.
      - Tomkins (1979) introduced the script theory, highlighting the central role of emotional scripts in shaping personality and behavior.
    ],
    [
      #v(5%)
      #figure(
        image("png/theathre.jpg", width: 100%),
        caption: [#set text(fill:black, size: 18pt); Teatr Wielki -- Polish National Opera]
      )
    ]
  )
]

#slide(title: [Psychology of Life Stories (McAdams, 2001)])[
  #grid(
    rows: (1fr, 3fr),
    row-gutter: 1em,
    [
      People construct their identities and make sense of their experiences through the stories they tell about their lives. These life stories provide coherence, meaning, and a framework for understanding personal and social experiences.
    ],
    [
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      - Narrator (I) vs Actor (Me)
      - Me is constructed through selfing -- the ongoing process of interpreting and narrating one's own experiences.
      - The personality is described on three levels: dispositional traits, goals and motives, and integrated life narratives.
    ],
    [
      #figure(
        image("png/truman_show.jpg"),
        caption: []
      )
    ]
  )

    ]
  )
]

#slide(title: [Narratives])[
  - People are "storytelling animals" (Gottshall, 2012). People are not computers and they think with stories not with data (Robinson & Hawpe, 1986).

  - People create subjectively consistent story in which they are the main hero (McAdams, 1986).

  - Whenever they find themselves in a new situation or face a decision, people use narratives to understand the circumstances and compare potential scenarios (Beach, 2021).

  - #highlight[Thus, stories are the primary tool by which people experience the world. They provide meaning to reality (Popova, 2015).]

]

#slide(title: [What are narratives?])[
  #show: text.with(size: 19pt)
  #v(20%)
  #grid(columns: (1fr, 1fr,),
  column-gutter: 40pt,
  align: (center, center),
  [
    #showybox(
      frame: (
        border-color: blue.darken(50%),
        title-color: blue.lighten(60%),
        body-color: blue.lighten(80%)
      ),
      title-style: (
        color: black,
        weight: "extrabold",
        align: center
      ),
      title: [Narratives tell us:],
      [
        - What is this?
        - How is the situation changing?
        - Who are the actors?
      ]
    )
  ],
  [
    #showybox(
      frame: (
        border-color: yellow.darken(50%),
        title-color: yellow.lighten(60%),
        body-color: yellow.lighten(80%)
      ),
      title-style: (
        color: black,
        weight: "extrabold",
        align: center
      ),
      title: [Narratvies perform 3 functions:],
      [
        - Organize our perception;
        - Guide our actions;
        - Synchronize collective actions.
      ]
    )
  ])

]

#slide(title:[Narrative types])[
  #show: align.with(center)
  #show: text.with(size:18pt)
  #set par(justify: false)
  #grid(columns: 5,
  column-gutter: 30pt,
  [
    #cetz.canvas({
      import cetz.draw: *
      import cetz-plot: *
      set-style(axes: (stroke: 2pt),
       stroke: (thickness: 3pt),
       )
      plot.plot(size: (4,4),
      y-label: "",
      name: "plot",
      x-label: "",
      x-tick-step: none,
      y-tick-step: none,
      axis-style: "left",
      {
        plot.add(((.1,.1),(1,1)), style: (stroke: none))
        plot.add-anchor("start", (0.2, 0.2))
        plot.add-anchor("stop", (0.9, 0.9))
      }
      )
      line("plot.start","plot.stop", name: "line", stroke: (paint:red), mark: (end: ">", fill: red))
      content("plot.south", [#smallcaps[Progress]], padding: (bottom: -1cm))
      content(("plot.south", 50%, (2.5,-3.5)), box(width: 5cm)[#show: text.with(size:15pt);Historically, the world has been getting better with each decade.], anchor: "north")
    })
  ],
  [
    #cetz.canvas({
      import cetz.draw: *
      import cetz-plot: *
      set-style(axes: (stroke: 2pt),
       stroke: (thickness: 3pt),
       )
      plot.plot(size: (4,4),
      y-label: "",
      name: "plot",
      x-label: "",
      x-tick-step: none,
      y-tick-step: none,
      axis-style: "left",
      {
        plot.add(((.1,.1),(1,1)), style: (stroke: none))
        plot.add-anchor("start", (0.2, 0.9))
        plot.add-anchor("stop", (0.9, 0.2))
      }
      )
      line("plot.start","plot.stop", name: "line", stroke: (paint:red), mark: (end: ">", fill: red))
      content("plot.south", [#smallcaps[Degradation]], padding: (bottom:-1cm))
      content(("plot.south", 50%,(2.5,-3.5)), box(width: 5cm)[#show: text.with(size:15pt);Our world is generally worse than the one of our parents and grandparents.], anchor: "north")
    })
  ],
  [
    #cetz.canvas({
      import cetz.draw: *
      import cetz-plot: *
      set-style(axes: (stroke: 2pt),
       stroke: (thickness: 3pt),
       )
      plot.plot(size: (4,4),
      y-label: "",
      name: "plot",
      x-label: "",
      x-tick-step: none,
      y-tick-step: none,
      axis-style: "left",
      {
        plot.add(((.1,.1),(1,1)), style: (stroke: none))
        plot.add-anchor("start", (0.2, 0.55))
        plot.add-anchor("stop", (0.9, 0.55))
      }
      )
      line("plot.start","plot.stop", name: "line", stroke: (paint:red), mark: (end: ">", fill: red))
      content("plot.south", [#smallcaps[Balance]], padding: (bottom:-1cm))
      content(("plot.south", 50%, (2.5,-3.5)), box(width: 5cm)[#show: text.with(size:15pt);The world does not change fundamentally. The cost of progress cancels out most benefits.], anchor: "north")
    })
  ],
  [
    #cetz.canvas({
      import cetz.draw: *
      import cetz-plot: *
      set-style(axes: (stroke: 2pt),
       stroke: (thickness: 3pt),
       )
      plot.plot(size: (4,4),
      y-label: "",
      name: "plot",
      x-label: "",
      x-tick-step: none,
      y-tick-step: none,
      axis-style: "left",
      {
        plot.add(((.1,.1),(1,1)), style: (stroke: none))
        plot.add-anchor("start", (0.2, 0.2))
        plot.add-anchor("middle", (0.55, 0.55))
        plot.add-anchor("stop", (0.9, 0.2))
      }
      )
      line("plot.start", "plot.middle","plot.stop", name: "line", stroke: (paint:red), mark: (end: ">", fill: red))
      content("plot.south", [#smallcaps[Rise and fall]], padding: (bottom:-1cm))
      content(("plot.south",50%,(2.5,-3.5)), box(width: 5cm)[#show: text.with(size:15pt);The world used to get better, but now it is getting worse.], anchor: "north")
    })
  ],
  [
    #cetz.canvas({
      import cetz.draw: *
      import cetz-plot: *
      set-style(axes: (stroke: 2pt),
       stroke: (thickness: 3pt),
       )
      plot.plot(size: (4,4),
      y-label: "",
      name: "plot",
      x-label: "",
      x-tick-step: none,
      y-tick-step: none,
      axis-style: "left",
      {
        plot.add(((.1,.1),(1,1)), style: (stroke: none))
        plot.add-anchor("start", (0.2, 0.9))
        plot.add-anchor("middle", (0.55, 0.55))
        plot.add-anchor("stop", (0.9, 0.9))
      }
      )
      line("plot.start", "plot.middle","plot.stop", name: "line", stroke: (paint:red), mark: (end: ">", fill: red))
      content("plot.south", [#smallcaps[Crisis]], padding: (bottom:-1cm))
      content(("plot.south", 50%, (2.5,-3.5)), box(width: 5cm)[#show: text.with(size:15pt);We are facing a~major global crisis but things will get better again.], anchor: "north")
    })
  ]
  )
]

//#slide(title: [Life Stories Model of Identity])[
//  #set text(size: 16pt)
//  - #highlight[Narrative tone] -- overall tone or attitude, ranging from hopeless pessimism to boundless optimism.
//
//  - #highlight[Imagery] -- the use of vivid and descriptive language to create mental images and evoke sensory experiences.
//
//  - #highlight[Theme] -- the central topics or underlying messages that recur throughout the life story.
//
//  - #highlight[Ideological setting] -- the cultural, social, and moral context within which the life story unfolds.
//
//  - #highlight[Nuclear episodes] -- key events or turning points that significantly shape the individual's life narrative.
//
//  - #highlight[Imagoes] -- significant figures or archetypal characters that influence the individual's life story.
//
//  - #highlight[Endings] -- the conclusions or resolutions of the life story, reflecting how the individual makes sense of their experiences.
//]
//
//#focus-slide(background: white)[
//  #set align(center)
//  #image("png/lifepaths.png")
//]
//
//#focus-slide(background: mainColor)[
//  The main idea of the life stories model is that individuals #highlight[integrate their experiences] and #highlight[construct subjectively meaningful life narratives] that help them understand themselves and their place in the world.
//]
//
//#slide(title: [Dynamics of Life Stories])[
//  Life stories are dynamic and evolve over time as individuals encounter new experiences, reinterpret past events, and revise their narratives to maintain coherence and meaning. McAdams (2001) distinguishes three phases:
//  - #highlight[Pre-narrative phase] -- the period before individuals begin to construct coherent life stories, often characterized by fragmented memories and experiences.
//  - #highlight[Narrative phase] -- the period during which individuals actively construct and revise their life stories, integrating experiences into a coherent narrative.
//  - #highlight[Post-narrative phase] -- the period after the life story has been largely constructed, during which individuals reflect on and reinterpret their narratives in light of new experiences.
//]
//
//#focus-slide(background: mainColor)[
//  #set align(center)
//  What makes a good life story?
//]
//
//#focus-slide(background: mainColor)[
//  #set align(center)
//  Plot...
//]
//
//#slide(title: [Elements of a Good Life Story])[
//  #set text(size: 18pt)
//  - #highlight[Coherence] -- the life story should have a logical and consistent structure, with events and experiences connected in a meaningful way.
//  - #highlight[Openness] -- the life story should be open to new experiences and interpretations, allowing for growth and adaptation over time.
//  - #highlight[Credibility] -- the life story should be believable and authentic, reflecting the individual's genuine experiences and perspectives.
//  - #highlight[Diversity] -- the life story should reflect a range of experiences, perspectives, and influences, capturing the complexity of the individual's life.
//  - #highlight[Conflict Resolution] -- the life story should address and resolve conflicts, demonstrating how the individual navigates challenges and reconciles opposing forces in their life.
//  - #highlight[Generosity] -- the life story should reflect the individual's capacity for giving, sharing, and contributing to the well-being of others.
//
//]

#focus-slide(background: white)[
  #set align(center)
  #image("png/zuck.jpg")
]

#slide(title: [Bibliography])[
  #set text(size: 15pt)
  - Baumeister, R. F. (Ed.). (1986). Public self and private self. Springer-Verlag.
  - Beach, L. R. (2021). Scenarios as narratives. Futures & Foresight Science, 3(1).
  - Gottschall, J. (2012). The storytelling animal: How stories make us human. Houghton Mifflin Harcourt.
  - James, W. (1890). The principles of psychology (Vol. 1). Henry Holt and Company.
  - Johnson, S. L., & Nowak, A. (2002). Dynamical Patterns in Bipolar Depression. Personality and Social Psychology Review, 6(4), 380–387. 
  - Markus, H. R., & Kitayama, S. (1991). Culture and the self: Implications for cognition, emotion, and motivation. Psychological Review, 98(2), 224–253.
  - McAdams, D. P. (2001). The Psychology of Life Stories. Review of General Psychology, 5(2), 100-122.
  - Mead, G. H. (1934). Mind, self, and society: From the standpoint of a social behaviorist (C. W. Morris, Ed.). University of Chicago Press.
  - Nowak, A., Vallacher, R. R., Tesser, A., & Borkowski, W. (2000). Society of self: The emergence of collective properties in self-structure. Psychological Review, 107(1), 39–61.
  - Popova, Y. B. (2015). Stories, meaning, and experience: Narrativity and enaction. Routledge.
  - Robinson, J. A., & Hawpe, L. (1986). Narrative thinking as a heuristic process (pp. 111-125). TR Sarbin (Ed.), Narrative psychology: The storied nature of human conduct.
  - Sartre, J.-P. (2000). Nausea (R. Baldick, Trans.). Penguin Classics.
  - Tomkins S. S. (1979). Script theory. In Howe H. E. Jr. & Dienstbier R. A., Nebraska Symposium on Motivation (Vol. 26, pp. 201–236). Lincoln: University of Nebraska Press.
  - Triandis, H. C. (1989). The self and social behavior in differing cultural contexts. Psychological Review, 96(3), 506–520.

]