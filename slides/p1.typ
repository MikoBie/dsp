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
  short-title: [DSP: Introduction],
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
  subtitle: [Introduction],
  date: [14 October 2026],//datetime.today().display("[day] [month repr:long] [year]"),
  funding: [#link("mailto:m.biesaga@swps.edu.pl")[mbiesaga\@swps.edu.pl]],
)

// Regular slide.
#slide(title: [Mikołaj Biesaga])[
  #set align(center)
  #grid(columns: (1fr, 1fr, 1fr),
  [
    #figure(image("png/gww.jpg", height: 85%),
    caption: [Best Book Ever])
  ],
  [
    #figure(image("png/john.jpg", height: 85%),
    caption: [Current Book])
  ],
  [
    #figure(image("png/larcenet.jpg", height: 85%),
    caption: [Current Comics])
  ],
  )
]

#new-section-slide([Rules of Engagement])

#slide(title: [Office Hours, Emails, Presentations, etc.])[
  #v(15%)
  #grid(
    columns: (.4fr, 1fr),
    row-gutter: (2em,1em),
    rows: (1em, 1em, 1em),
    column-gutter: 1em,
    align: (right, left),

    [#set text(fill: enumColor); Office Hours:],
    [Wednesdays before or after class (please email to schedule)],
    [#set text(fill: enumColor); Emails:],
    [the official info will go through emails],
    [#set text(fill: enumColor);Google Classroom:],
    [materials and presentations will be posted on Google Classroom]
  )
  #set text(fill: red)
  #v(10%)
  I will try to answer your inquiries as soon as possible, but do not count on an immediate response.
]

#slide(title: [Emails])[
  #set align(center)
  #image("png/emails.png")
]

#slide(title: [Workflow])[

  #v(15%)
  + Lectures (14 hours)
    - Readings at home

    - Discussion in the classroom

  + Workshops (31 hours)
    - Readings at home

    - Hands-on activities and exercises

]

#slide(title: [Assessment Criteria])[
  #set align(center)
  #grid(
    columns: (1fr, 1fr),
    align: (center, center),
    column-gutter: 2em,
    rows: (.2fr, .8fr),
    [Lectures],
    [Workshops],
    [
      #set align(left)
      Multiple-choice test:

      - 50 questions
      - questions based on the lectures and readings
      - knowledge-based rather than skills-based questions

      #highlight[26/50 points to pass]
    ],
    [
      #set align(left)
      Group project:

      - report and presentation

      #highlight[25/50 points to pass]
    ]
  )
]

#slide(title: [Grading Scale])[
  #set align(center)
  #v(15%)
  #grid(
    columns: (14em, 5em),
    align: (left, center),
    column-gutter: 2em,
    row-gutter: 1em,
    [Very good (5)],
    [91-100 pts],
    [Good plus (4,5)],
    [81-90 pts],
    [Good (4)],
    [71-80 pts],
    [Satisfactory plus (3,5)],
    [61-70 pts],
    [Satisfactory (3)],
    [51-60 pts],
    [#set text(red); Fail (2)],
    [#set text(red); 0-50 pts]
  )
]

#slide(title: [Attendance])[
  #v(25%)
  - Attendance is #highlight[obligatory.]

  - According to the Study Regulations (§ 22 Section 4), the permissible number of #highlight[absences] is #highlight[no more than 20%.]
]

#slide(title: [Attendance])[
  #set align(center)
  #image("png/pretty_please.jpg")
]

#new-section-slide([Objectives])

#slide(title: [Objectives])[
  - This course is designed to introduce students to concepts in dynamical social psychology.

  - Students will learn how concepts from this field of study can be applied to real-life situations.

  - Students will develop the knowledge and skills to identify different dynamic explanations for human behavior in social situations.

  - Students will develop a deep understanding of the connections between psychology and dynamical systems, and will be able to analyze how these connections contribute to the development of psychology, including the study of complex systems and new patterns of behavior.
]

#new-section-slide([Dynamical Social Psychology])

#focus-slide(background: mainColor,[
  #set align(center)
  What is Social Psychology?
])

#slide(title: [What is Social Psychology?])[
  #set quote(block: true)
  #v(25%)

  #quote(attribution: "Allport, 1954", quotes: true)[Scientific investigation of how #highlight[thoughts, feelings and behavior] of individuals are #highlight[influenced] by the actual, imagined or implied #highlight[presence of others.]]
]

#focus-slide(background: mainColor,[
  #set align(center)
  What does dynamical mean?
])

#slide(title: [What does dynamical mean?])[
  #grid(
    columns: (1fr, 1fr),
    align: (center, center),
    column-gutter: 2em,
    [
      #v(15%)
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
        title: "Dynamical System",
        [
          In mathematics, a dynamical system is a system in which a function describes #highlight[the time dependence] of a point in an ambient space, such as in a parametric curve.
        ]
        )
    ],
    [
      #image("png/population_growth.png")
    ]
  )
]

#focus-slide(background: mainColor,[
  In simple terms, #highlight[dynamical] means that things change in time.
])

#slide(title: [Dynamical Social Psychology])[
  #grid(
    columns: (2.3fr, 1fr),

    align: (left, center),
    [
      - Social Psychology has always though about itself as dynamic.

      - We talk about of group dynamics, dynamics of attitude change, interpersonal dynamics, etc.

      - However, traditional #highlight[social psychology] often #highlight[treats these dynamics in a static or linear manner,] without fully capturing the complexity of change over time.

      - That is because traditional methods often rely on static snapshots or linear models, which fail to capture the nonlinear and time-dependent nature of social interactions.
    ],
    [
      #image("png/lalka.jpg")
    ]
  )
]

#slide(title: [Dynamical Social Psychology])[
  #show strike: set strike(stroke: red)
  #v(10%)
  Studying social psychological phenomena is #strike[a challenge] an opportunity for growth for at least two reasons:
    + Human thoughts, feelings, and behaviors are inherently dynamic and depend on numerous external as well as internal factors;

    + Social psychological phenomena are complex, and this applies to many levels of analysis:
      - Intra-individual

      - Inter-individual
]

#slide(title: [Exercise])[
  #grid(
    columns: (.5fr, 1fr),
    align: (left, center),
    column-gutter: 1em,
    [
      #v(20%)
      Draw how your emotions have changed over time, from when you received the acceptance letter to today.

    ],
    [
      #set align(center)
      #set par(leading: .2em)
      #set text(12pt)

      #v(15%)
      #cetz.canvas({
      import cetz.draw: *
      import cetz-plot: *
      import calc.pow
      import calc.cos
      import calc: *

      line((0,0), (16,0), mark: (end: ">"), stroke: 2pt, name: "time")
      line((0,-3), (0,3), mark: (end: ">", start: ">"), stroke: 2pt)
      content((-.5,0), angle:90deg, [#set align(center);Emotions\ (negative-positive)])
      content((2,-.5), [Accepted])
      content((10,-.5), [Arrival])
      content((14,-.5), [Today])
      line((2,-.1), (2,.1), stroke: 1pt)
      line((10,-.1), (10,.1), stroke: 1pt)
      line((14,-.1), (14,.1), stroke: 1pt)
      content("time.end", anchor: "north", padding: .2em, [#set align(center);t])

      })
    ])
]

#slide(title: [Exercise -- Mikołaj])[
      #set align(center)
      #set par(leading: .2em)
      #set text(12pt)

      #v(15%)
      #cetz.canvas({
      import cetz.draw: *
      import cetz-plot: *
      import calc.pow
      import calc.cos
      import calc: *

      line((0,0), (16,0), mark: (end: ">"), stroke: 2pt, name: "time")
      line((0,-3), (0,3), mark: (end: ">", start: ">"), stroke: 2pt)
      content((-.5,0), angle:90deg, [#set align(center);Emotions\ (negative-positive)])
      content((2,-.5), [Attending DSP])
      content((10,-.5), [PhD])
      content((14,-.5), [Teaching DSP])
      line((2,-.1), (2,.1), stroke: 1pt)
      line((10,-.1), (10,.1), stroke: 1pt)
      line((14,-.1), (14,.1), stroke: 1pt)
      content("time.end", anchor: "north", padding: .2em, [#set align(center);t])
      catmull((2,2), (5,.75), (8,.25), (9.75,-.2), (12,.75), (14,.5), tension: .5, stroke: blue)

      })

]

#slide(title: [Dynamical Social Psychology])[
  #set align(center)
  #image("png/complex.jpeg")
]

#slide(title: [Dynamical Social Psychology])[
  #v(10%)
  Dynamic social psychology focuses on:
  - _Intrinsic dynamics_: how attitudes, emotions, behaviour changes within a person (or more broadly, a system) over time than can be caused internally;

  - _Complexity_ of the causal mechanisms producing social psychological phenomena and that phenomena itself.

  In other words, #highlight[dynamical social psychology] allows to capture the #highlight[internal locus] and #highlight[complexity] of the cause of human experience in the precise language of science.
]

#focus-slide(background: mainColor, [
  The main focus of dynamical social psychology is to describe social psychological phenomena rather than merely explain them in simple causal terms.
])

#focus-slide(background: mainColor, [#set align(center); Is it new?])

#focus-slide(background: mainColor, [#set align(center); Not really!])

  
#slide(title: [Is it new?])[

  - William James (1890) – dynamic nature of thought and the "stream of consciousness";

  - Charles Cooley (1902) – people experience a constant need to act, even in the absence of external forces and stimuli;

  - Kurt Lewin (1936) – stability and variability in human behavior result from a constant struggle to resolve inner conflicts arising from different motivational forces;

  - Solomon Asch (1946) – social judgments reflect a dynamic interplay of thoughts and feelings, from which unique wholes (Gestalts) emerge that cannot be reduced to the sum of their constituent elements.

]

#focus-slide(background: mainColor, [#set align(center); So why now-ish?])

#slide(title: [So why now-ish?])[
  - A shift from motivational to cognitive explanations of behavior between the 1950s and 1990s;
  
  - Cognitive approaches are more aligned with comparing behavior to some standard of rationality (think of rational choice theory from political science and economics);

  - Dynamic processes are more aligned with motivational processes underlying behavior;

  - The development of technology (computers, LLMs, etc.) and of a scientific language for properly describing these dynamics.

]

#focus-slide(background: mainColor, [#set align(center); So how?])

#focus-slide(background: white)[
  #set align(center)
  #image("png/power_of_friendship.jpg")
]
#slide(title: [The Theory of Dynamical Systems])[

  Dynamical systems theory describes the connections among a system’s elements and the changes in the system’s behavior to which these connections give rise.

  #v(10%)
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
      title: "Non-linear effects",
      [
        A small change in the state of one element can have a big impact on the states of other elements.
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
      title: "Emergence",
      [
        Interactions among a few simple elements may produce extremely complex behavior.
      ]
      )
    ]
  )
]

#slide(title: [The Theory of Dynamical Systems])[

  Dynamical systems theory describes the connections among a system’s elements and the changes in the system’s behavior to which these connections give rise.


  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #figure(
        image("png/covid-19.png", height: 60%),
        caption: "Non-linear effects."
      )
    ],
    [
      #figure(
        image("png/flockofbirds.jpeg", width: 71%),
        caption: "Emergence (mbolina/Getty Images)."
      )
    ]
  )
]

#focus-slide(background: mainColor)[
  In dynamical social psychology, we will use dynamical systems theory to track the intrinsic dynamics and complexity of social systems.
]

#slide(title: [Intrinsic Dynamics])[
  #set align(center)
  #image("png/intrinsic_dynamics.png", width: 80%)
]

#focus-slide(background: mainColor)[
  Very often, people themselves are the sources of their own thoughts, feelings, and actions.
]

#slide(title: [Intrinsic Dynamics])[

  The state of the system is determined by its state in the previous moment:
  #context[
    #set align(center)
    $x_{t+1} = f(x_t)$
  ]
  #v(10%)
  Bidirectional influences are common, meaning that cause and effect can influence each other reciprocally.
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
      title: "Positive feedback loops",
      [
        It amplifies change – the more it happens, the more it continues.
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
      title: "Negative feedback loops",
      [
        It reduces change – the more it happens, the more it stabilizes.
      ]
      )
    ]
  )


]

#slide(title: [Feedback loops])[
  #grid(
    columns: (1fr, .76fr),
    column-gutter: 1em,
    [
      #figure(
        image("png/barca_femini.png"),
        caption: [Positive feedback loop (FC Barcelona)]
      )
    ],
    [
      #figure(
        image("png/barca_men.jpeg", height: 80%),
        caption: [Negative feedback loop]
      )
    ]
  )
]

#focus-slide(background: mainColor)[
  External factors interact with internal dynamics and can change the behavior of the system, but their effect can only be described when considering the system’s internally generated sources of change.
]


#slide(title: [Intrinsic Dynamics -- Ruprechter et al. (2020)])[
  #set align(center)
  #image("png/wikipedia_chart.png", width: 80%)
]

#focus-slide(background: mainColor)[
  In social psychology, the interaction between intrinsic dynamics and external factors is traditionally known as the #highlight[person × situation] interaction.
]

#slide(title: [Intrinsic Dynamics -- patterns])[
  Focusing on intrinsic dynamics allows us to investigate patterns of change as a unit of analysis.
  #set align(center)
  #image("png/influenza.png", height: 80%)

]

#focus-slide(background: mainColor)[
  Instead of focusing on the static value of a given variable (emotions, attitudes, behavior), #highlight[we analyze the changes over some time frame.]
]

#slide(title: [Complex Systems])[
  #grid(
    columns: (1fr, .5fr),
    column-gutter: 1em,
    align: (left, right),
    [
      #v(15%)
      Complex systems are characterized by multiple interacting components (subsystems), such as atoms, molecules, cells, neurons, and even entire organisms (people).
      #v(10%)

      These interactions result in emergent behavior of the system that cannot be predicted solely from the properties of individual components.
    ],
    [
      #image("png/cities_science.jpg")
    ]
  )
]

#slide(title: [Complex Systems in Social Science])[
  #set text(14pt, hyphenate: true)
  #set par(justify: false)
  #grid(
    columns: (1fr, 1fr, 1fr),
    align: (center, center, center),
    column-gutter: 1em,
    [
      #figure(
        image("png/insideout.jpeg", height: 80%),
        caption: [emotions, thoughts, feelings, etc.]
      )
    ],
    [
      #figure(
        image("png/ladyandtramp.jpeg", height: 80%),
        caption: [romantic relationships, social interactions, etc.]
      )
    ],
    [
      #figure(
        image("png/spacejam.jpg", height: 80%),
        caption: [group interactions, social dynamics, etc.]
      )
    ]
    )
]

#slide(title: [Emergence of Segregation])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, right),
    [
      - A -- the best investments (green);
      - B -- desirable neighborhoods (blue);
      - C -- neighborhoods in decline (yellow);
      - D -- areas considered hazardous (red). 
      The ratings purported to use #highlight[objective criteria;] the HOLC and FHA #highlight[valued homogeneity over heterogeneity,] particularly with regard to ethnicity and race.

    ],
    [
      #v(5%)
      #figure(
        image("png/segregation.png"),
        caption: [from #link("https://www.pbssocal.org/shows/lost-la/segregation-in-the-city-of-angels-a-1939-map-of-housing-inequality-in-l-a")[PBSOCAL]]
      )
    ],
  )
]

#slide(title: [Emergence of Segregation])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, right),
    [
    #set quote(block: true)
    
    #v(10%)
    #quote(attribution: "Reft, 2017",quotes: true)[Neighborhoods fell into a vicious circle of decline: the inability to access capital lead to disrepair and the physical decline of a community’s housing stock, which in turn reinforced the redline designation.]

    ],
    [
      #v(5%)
      #figure(
        image("png/segregation.png"),
        caption: [from #link("https://www.pbssocal.org/shows/lost-la/segregation-in-the-city-of-angels-a-1939-map-of-housing-inequality-in-l-a")[PBSOCAL]]
      )
    ],
  )

]

#focus-slide(background: white)[
  #set align(center)
  #image("png/charliebrown.jpeg")
]

#slide(title: [Reasons to be optimistic])[
  + Simplification -- very often complex behavior is produced by simple underlying rules.
    - Key challenge: finding the right level of simplification!

  + A limited number of equilibria -- despite their complexity, systems often settle into a few stable states.
    - Identifying those stable states should be one of the first tasks when describing a complex system.

  + Complex Systems can usually be visualized as networks.
    - Nodes represent entities and edges represent relationships between them.
]

#slide(title: [Attractors in Complex Systems])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, right),
    [
      #set quote(block: true)
      #v(10%)
      #quote(quotes: false)[Attractor is a #highlight[state] or a reliable #highlight[pattern of changes] (e.g. oscillations between two states), #highlight[toward which a dynamical system evolves over time,] and to which the system returns after it has been perturbed.]
    ],
    [
      #set par(justify: false)
      #v(5%)
      #figure(
        image("png/attractor.jpg"),
        caption: [from Vallacher, Van Geert, & Nowak (2015)]
      )
    ],
  )
]

#slide(title: [Types of attractors in Complex Systems])[
  #v(15%)
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
    align: (center, center, center),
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
        title: "Fixed-point",
        [
          A single stable state into which the system settles.
        ],
        [
          #set par(justify: false)
          attitudes, beliefs, preferences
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
        title: "Periodic",
        [
          The system oscillates between multiple states.
        ],
        [
          #set par(justify: false)
          bipolar disorder, turn-taking
        ]
        )

    ],
    [
      #showybox(
        frame: (
          border-color: red.darken(50%),
          title-color: red.lighten(60%),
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
        title: "Chaotic (strange)",
        [
          The system never visits the same state twice.
        ],
        [
          Conflict between two people
        ]
        )
    ]
  )
]

#focus-slide(background: mainColor)[
  The opposite of an attractor in dynamical systems theory is a #highlight[repeller,] a state or pattern of changes that the system moves away from over time.
]

#slide(title: [Methods])[
  
  - As mentioned, key characteristics of dynamical systems include #highlight[intrinsic dynamics] and #highlight[nonlinearity.]

  - For that reason, the methods used in dynamical social psychology need to be able to:
    - Capture the evolution of the system over time;
    - Capture the system's nonlinear complexity.

  - We will focus on three main methods:
    - Differential/difference equations
    - Cellular automata and agent-based modeling
    - Network analysis
]

#slide(title: [Differential equations])[
  #v(10%)
  Dynamical systems may be described by a system of equations that accounts for change over time. These equations include two types of parameters:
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
        title: "Order parameter",
        [
          Tells you what the system is doing over time (its dynamics).
        ],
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
        title: "Control parameter",
        [
          Tells you under what conditions the system does so (its structure).
        ],
        )
    ]
  )
]

#slide(title: [When is it worth going to a bar?])[
  #set align(center)

  #image("png/barstudio.jpeg")
]

#slide(title: [When is it worth going to a bar?])[
  #grid(
    columns: (1fr, .5fr),
    column-gutter: 1em,
    align: (left, right),
    [
    #v(10%)
    A simple model for bar attendance:
      - The bar has a fixed capacity of people;

      - If the bar is full, nobody likes it;

      - The decision to go to the bar depends on how crowded it was the previous day.
    ],
    [
      #figure(
        image("png/barstudio.jpeg", height: 80%),
        caption: [Bar Studio]
      )
    ]
  )
]

#slide(title: [When is it worth going to a bar?])[
  #grid(
    columns: (1fr, .5fr),
    column-gutter: 1em,
    align: (left, right),
    [
    Initial occupancy:
    #context[
      #set align(center)
      $"ba"_0 = 0.2$
    ]
    Word of mouth growth (order parameter):
    #context[
      #set align(center)
      $"ba"_{t+1} = r times("ba"_t)$
    ]
    Constraint for overcrowding (control parameter):
    #context[
      #set align(center)
      $"ba"_{t+1} = (1 - "ba"_t)$
    ]
    Bar Dynamics:
    #context[
      #set align(center)
      $"ba"_{t+1} = r times("ba"_t) times (1 - "ba"_t)$
    ]

    ],
    [
      #figure(
        image("png/barstudio.jpeg", height: 80%),
        caption: [Bar Studio]
      )
    ]
  )
]

#slide(title: [When is it worth going to a bar?])[
  #set align(center)
  #grid(
    rows: (1fr, 1fr),
    row-gutter: 1em,
    [
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 0em,
      [
        #image("png/bar_dynamics_stable.png", height: 100%)
      ],
      [
        #image("png/bar_dynamics_cyclic.png", height: 100%)
      ],
    )
    ],
    [
      #image("png/bar_dynamics_chaotic.png", height: 100%)
    ]
  )

]

#focus-slide(background: mainColor)[
  Identifying the order and control parameters is a theoretical task.
]

#slide(title: [Bifurcation])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(15%)
      Imagine that a parameter has changed. Summer has arrived, and the bar's capacity has increased because space has been added outside.
      #context[
        #set align(center)
        $"ba"_{t+1} = 2.5 times("ba"_t) times (1.5 - "ba"_t)$
      ]
    ],
    [
      #table(
        columns: (.4fr, 1fr, 1fr),
        align: (x,y) =>
          if y == 0 {center + horizon}
          else {center + horizon}, 
        fill: (x, y) => if x == 2 and y > 1 {black} else {white},
        table.header([Days],[Stable], [New]),
        [10],[0.6],[0.6],
        [11],[0.6],[1.35],
        [12],[0.6],[0.51],
        [13],[0.6],[1.26],
        [14],[0.6],[0.76],
        [15],[0.6],[1.41],
        [16],[0.6],[0.33],
        [17],[0.6],[0.97],
        [18],[0.6],[1.29],
        [19],[0.6],[0.68],
      )
      
    ]
  )

]

#slide(title: [Bifurcation])[
  #grid(
    columns: (.8fr, 1fr),
    column-gutter: 1em,
    [
      #table(
        columns: (.4fr, 1fr, 1fr),
        align: (x,y) =>
          if y == 0 {center + horizon}
          else {center + horizon}, 
        fill: (x, y) => if x == 2 and y != 0 {white} else {white},
        table.header([Days],[Stable], [New]),
        [10],[0.6],[0.6],
        [11],[0.6],[1.35],
        [12],[0.6],[0.51],
        [13],[0.6],[1.26],
        [14],[0.6],[0.76],
        [15],[0.6],[1.41],
        [16],[0.6],[0.33],
        [17],[0.6],[0.97],
        [18],[0.6],[1.29],
        [19],[0.6],[0.68],
      )
      
    ],
    [
      #v(5%)
      #image("png/bar_dynamics_bifurcation.png", width: 100%)
    ]
  )
]

#slide(title: [Bifurcation])[
  #set quote(block: true)
  #v(15%)

  #quote(attribution: "Nowak & Lewenstein, 1994", quotes: true)[In nonlinear dynamics, smooth and #highlight[small changes in control parameters may lead to dramatic qualitative changes in behavior.] (...) Radical change in the pattern usually follows from a change in control parameters and thus is an indicator of #highlight[external influences] [i.e., nice weather affecting bar occupancy].]
]

#focus-slide(background: mainColor)[
  Bifurcation is a change in the #highlight[pattern of behavior] of a system.
]

#focus-slide(background: mainColor)[
  #set align(center)
  When is it hot enough to wear summer clothes?
] 

#slide(title: [Hysteresis])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #cetz.canvas({
      import cetz.draw: *
      import cetz-plot: *
      import calc.pow
      import calc.cos
      import calc: *

      line((4,-.1), (4,.1), name: "18", stroke: 1pt)
      line((6,-.1), (6,.1), name: "20", stroke: 1pt)
      line((8,-.1), (8,.1), name: "22", stroke: 1pt)
      line((-.1, 9.5), (.1, 9.5), name: "9", stroke: 1pt)
      content("18", anchor: "north", padding: .3em, [#set align(center);$18 degree$])
      content("20", anchor: "north", padding: .3em, [#set align(center);$20 degree$])
      content("22", anchor: "north", padding: .3em, [#set align(center);$22 degree$])
      content("9", anchor: "east", padding: .3em, [#set align(center);$1$])
      content((2,2), [Spring])
      content((9,8), [Fall])

      plot.plot(
        size: (10,10),
        x-tick-step: none,
        y-tick-step: none,
        y-min: 0,
        x-min: 0,
        y-max: 10,
        x-max: 10,
        y-label: [p(b)],
        x-label: [T],
        stroke: 20pt,
        axis-style: "left",
        {
          plot.add(((.5,.5), (7,3), (4,7), (9,9)), line: "spline")
        }
      )

      })
    ],
    [
      #v(20%)
      Hysteresis refers to the dependence of a system's state on its history (memory). The gradual #highlight[change in control parameter] can lead to #highlight[different system responses depending on the direction of change.] It occurs in bistable or multistable systems.
    ],
  )
]

#slide(title: [Agent Based Modeling])[
  #grid(
    columns: (.7fr, 1fr),
    column-gutter: 1em,
    [
      #v(10%)
      + Draw a row of the following symbols.

      + Mark the unhappy symbols in red -- those surrounded by more individuals of different types than of their own type.
      
      + An unhappy symbol moves to a random empty location.
    ],
    [ 
      #v(25%)
      #set align(center)
      #cetz.canvas({
        import cetz.draw: *
        import calc: *

        for x in range(-1,16){
          if x in (0, 2, 3, 4, 7, 9, 10) {
            rect((x - .2,- .2), (x + .2, .2))
          } else if x not in (-1, 15) {
            circle((x, 0), radius: .2)
          }
        }
      })
      #v(15%)

      #cetz.canvas({
        import cetz.draw: *
        import calc: *

        for x in range(-1,16){
          if x in (0, 2, 3, 4, 7, 9, 10) {
            rect((x - .2,- .2), (x + .2, .2))
          } else if x not in (-1, 15) {
            circle((x, 0), radius: .2)
          }
          if x in (1, 5, 7, 8, 10) {
            circle((x, .4), radius: .05, fill: red, stroke: none)
          } else if x in (0, 2, 3, 4, 6, 9, 11, 12, 13, 14 ) {
            circle((x, .4), radius: .05, fill: green, stroke: none)
          }
        }
      })

      #v(15%)
    ]
  )


]

#focus-slide(background: white)[
  #set align(center)
  #image("png/few_moments.jpg")
]

#slide(title: [Agent Based Modeling])[
  #set align(center)
  #v(35%)
      #cetz.canvas({
        import cetz.draw: *
        import calc: *

        for x in range(-1,16){
          if x in (2, 3, 4, 5, 6, 7, 8) {
            rect((x - .2,- .2), (x + .2, .2))
          } 
          if x in (-1, 0, 10, 11, 12, 13, 14 ,15) {
            circle((x, 0), radius: .2)
          }
          if x in (-1,0, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15) {
            circle((x, .4), radius: .05, fill: green, stroke: none)
          }
        }
      })
]

#slide(title: [Agent Based Modeling])[
  #grid(
    columns: (.7fr, 1fr),
    column-gutter: 1em,
    [
      #v(10%)
      #set quote(block: true)
      #quote(attribution: "Schelling, 1971", quotes: true)[If an individual is surrounded by more individuals of different types than the number of individuals of their own type, then the individual moves from the current location to a random empty location.]
    ],
    [ 
      #v(15%)
      #image("png/schelling1.png")
      #image("png/schelling2.png")
    ]
  )


]


#slide(title: [Agent Based Modeling])[
  #grid(
    columns: (1fr, .6fr),
    column-gutter: 1em,
    align: (left, right),
    [
      - Instead of modeling the behavior of the whole system, we model behavior at the level of individual components (cells).

      - An agent-based model consists of a grid of cells, each of which can be in a finite number of states.

      - The state of each cell at the next time step is determined by a set of rules that depend on the states of neighboring cells.

      - We can observe complex global behavior emerging from simple local rules.

    ],
    [
      #figure(
        image("png/polygons.png", height: 80%),
        caption: [#link("https://ncase.me/polygons/")[by Nicky Case]]
      )

    ]
  )
]

#slide(title: [Network Analysis])[
  #grid(
    columns: (1fr, .7fr),
    align: (left, right),
    column-gutter: 1em,
    [
      - Networks are composed of #highlight[nodes] (vertices) and #highlight[edges] (links) connecting them.

      - They can represent various real-world systems, such as social networks, transportation networks, and biological networks.

      - Analyzing network structure helps us understand the behavior and properties of complex systems.
    ],
    [
      #figure(
        image("png/baconoracle.png", height: 80%),
        caption: [from #link("https://baconoracle.com/")[The Oracle of Bacon]]
      )
    ]
  )
]

#slide(title: [Network Analysis])[
  #grid(
    columns: (1fr, .7fr),
    align: (left, right),
    column-gutter: 1em,
    [
      1. Think about the people you would turn to for emotional support.
        - Who are the central figures in your support network?

      2. Now think about the people you would turn to for legal advice.
        - Who are the central figures in your legal support network?

      3. Do the central figures in your emotional support network overlap with those in your legal support network?
    ],
    [
      #figure(
        image("png/baconoracle.png", height: 80%),
        caption: [from #link("https://baconoracle.com/")[The Oracle of Bacon]]
      )
    ]
  )

]

#focus-slide(background: mainColor)[
  #set quote(block: true)

  #quote(attribution: "Nowak & Lewenstein, 1994", quotes: true)[We may, however, make use of the theory of dynamical systems in a #highlight[qualitative way without evoking any specific dynamical equations.] We can just look for similarities between different properties of dynamical systems and the behavior of people in social contexts.]
  
]

#slide(title: [General Plan])[

  #v(20%)
  - Topic 1: Dynamical Social Psychology

  - Topics 2 and 3: A dynamic approach to the self and relationships with others

  - Topic 4: Social influence, attitudes, and judgments

  - Topics 5 and 6: A complex systems approach to (intergroup) conflict

  - Topic 7: Network analysis and the strength of weak ties
]


#focus-slide(background: white)[
  #set align(center)
  #image("png/captain.jpg")
]

#slide(title: [Bibliography])[
  #set text(14pt)
  - Allport, G. W. (1954). The historical background of modern social psychology. In G. Lindzey (Ed.), Handbook of Social Psychology (Vol. 1, pp. 3–56). Addison-Wesley.

  - Asch, S. E. (1946). Forming impressions of personality. The Journal of Abnormal and Social Psychology, 41(3), 258–290.

  - Cooley, C. H. (1902). Human nature and the social order. Charles Scribner's Sons.

  - James, W. (1890). The principles of psychology (Vol. 1). Henry Holt and Company.


  - Lewin, K. (1936). Principles of topological psychology. McGraw-Hill.

  - Nowak, A., & Lewenstein, M. (1994). Dynamical systems: A tool for social psychology? In R. R. Vallacher & A. Nowak (Eds.), Dynamical systems in social psychology (pp. 17–53). Academic Press.

  - Ruprechter, T., Horta Ribeiro, M., Santos, T. et al. Volunteer contributions to Wikipedia increased during COVID-19 mobility restrictions. Sci Rep 11, 21505 (2021).

  - Schelling, T. C. (1971). Dynamic models of segregation† . The Journal of Mathematical Sociology, 1(2), 143–186.

  - Vallacher, R. R., Van Geert, P., & Nowak, A. (2015). The intrinsic dynamics of psychological process. Current Directions in Psychological Science, 24(1), 58–64.
]
