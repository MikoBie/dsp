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
  short-title: [DSP: Dynamical approach to opinions and attitudes change],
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
  subtitle: [A dynamical approach to opinions and attitudes change],
  date: [16 November 2026],//datetime.today().display("[day] [month repr:long] [year]"),
  funding: [#link("mailto:mbiesaga@swps.edu.pl")[mbiesaga\@swps.edu.pl]],
)

#focus-slide(background: mainColor)[
  #set align(center)

  What is social influence?
]

#slide(title: [What is social influence?])[
  #v(10%)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
  [
    #v(25%)

    #quote(attribution: "Asch, 1955", quotes: true)[(...) any change in
    emotions, thoughts, and behavior resulting from the real or imagined presence
    of others.]
  ],
  [
    #figure(
      image("png/marathon.jpeg"),
      caption: [London Marathon by The Guardian]
    )
  ]

  )
]

#slide(title: [Dynamical perspective])[
      #context[
        From the dynamical perspective, influence can occur in one of two general ways:
      ]
      #v(10%)
      #grid(
        columns: (1fr, 1fr),
        column-gutter: 1em,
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
          title: [Alter behavior],
          [
            Strategies that focus on promoting desired behaviors and suppressing undesired behaviors using incentives, punishment, and social norms.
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
        body-style: (
          color: black,
          align: left
        ),
          title: [Alter attitudes],
          [
            Strategies that focus on resetting the target's control parameters and, in this way, changing the target's subsequent thoughts, feelings, and behavior.
          ]
        )
      ]
      )
]

#slide(title: [Alter mere behavior])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      This approach assumes that changing the external conditions or providing specific cues can directly influence the target's behavior without necessarily altering their underlying attitudes. For example:
      #set par(justify: false)
      - rewards/incentives that encourage desired behavior,

      - laws and regulations that discourage undesired behavior,

      - environmental cues.

    ],
    [
      #image("png/trump_dividend.png")

    ]
  )
]

#slide(title: [Alter mere behavior])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      This approach assumes that changing the external conditions or providing specific cues can directly influence the target's behavior without necessarily altering their underlying attitudes. For example:
      #set par(justify: false)
      - rewards/incentives that encourage desired behavior,

      - laws and regulations that discourage undesired behavior,

      - environmental cues.

    ],
    [
      #set align(center)
      #grid(
        rows: (1fr, 1fr),
        row-gutter: 1em,
      [
        #image("png/senate.png")
      ],
      [
        #image("png/house.png")
      ]
      )

    ]
  )
]


#focus-slide(background: mainColor)[
  Although a wide range of moderators have been identified, a consistent finding is that participants' motivation to perform the activity at a later time is undercut rather than enhanced by the prospect of a reward (Lepper & Greene, 1978).
]

#slide(title: [External Reinforcements])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      External reinforcements, such as rewards or punishments, can temporarily influence behavior. However, they are not effective in producing long-term change in people's behavior, such as:
      - compliance (Milgram, 1974);
      - modeling (Bandura & Walters, 1977);
      - empathy (Hoffman, 1981);
      - conformity\* to group standards (Asch, 1956).
    ],
    [
      #image("png/sports_ilustrated.jpg", height: 100%)
    ]
    
  )
]

#slide(title: [Asch non-conformity Experiments])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(25%)
      #quote(attribution: "Asch, 1956")[
        Despite the effect of the majority, the preponderance of estimates was,
        under the present conditions, independent of the majority.
      ]
    ],
    [
      #figure(
        image("png/asch.png", height: 80%),
        caption: [from Friend et al., 1990]
      )
    ]
  )
]

#slide(title: [Trump approval ratings])[
  #figure(
    image("png/trump_polling.png", width: 50%),
    caption: [Trump approval ratings by The Economist]
  )
]

#focus-slide(background: mainColor)[
  #set align(center)
  What are attitudes?
]

#slide(title: [What are attitudes?])[
  #quote(attribution: "Allport 1935")[
    A state of readiness that determines the dynamics and direction of behavioral response.
  ]
  #quote(attribution: "Krech et al., 1962")[
    A persistent system of positive or negative evaluations, feelings, and tendencies to act toward social objects. 
  ]
  #quote(attribution: "Fishbein & Ajzen, 1974")[
    A learned predisposition to respond positively or negatively toward an object.
  ]

]

#slide(title: [ABC Model of Attitudes])[
  #set par(justify: false)
  #v(15%)
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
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
        title: [Affective\ component],
        [
          It represents a person's emotional reaction or feelings toward an object, person, or issue.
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
        title: [Behavioral component],
        [
          It represents a person's actions or observable behavior toward an object, person, or issue. 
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
        title: [Cognitive component],
        [
          It represents a person's thoughts or knowledge about an object, person, or issue.
        ]
      )
    ]
  )
]

#slide(title: [Altering Attitudes])[
  #v(25%)
  #quote(attribution: "Lewin, 1947")[
    A successful change includes, therefore, three aspects: unfreezing (if necessary) the present level L1, moving to the new level L2, and freezing group life on the new level. Since any level is determined by a force field, permanency implies that the new force field is made relatively secure against change.
  ]

]

#slide(title: [Lewin's Change Model, 1947])[
  #set align(center)
  #grid(
    rows: (.2fr, 1fr),
    [
      #show box: set box(inset: .2cm, stroke: 1pt, height: 1cm, width: 5cm)
      #cetz.canvas({
        import cetz.draw: *

        content((0,0), [#box(fill: red.lighten(60%))[#smallcaps[Unfreeze]]])
        content((9,0), [#box(fill: green.lighten(60%))[#smallcaps[Change]]])
        content((19,0), [#box(fill: blue.lighten(60%))[#smallcaps[Refreeze]]])

        line((3,0), (6,0), stroke: (thickness: 2pt, dash: "dashed"), mark: (end: ">"))
        line((12,0), (16,0), stroke: (thickness: 2pt, dash: "dashed"), mark: (end: ">"))
      })
    ],
    [
      #set par(justify: false)
      #grid(
        columns: (1fr, 1fr, 1fr),
        column-gutter: 1em,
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
            [
               Challenge the status quo, creating awareness of why the current mindset no longer works, and reducing the fears that cause resistance.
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
            [
              It requires clear communication, support, and guidance to help individuals adopt new behaviors, attitudes, or processes.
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
            [
              This process ensures that the new behaviors and attitudes are maintained over time and prevents regression to old habits.
            ]
          )
        ]
      )
    ]
  )
]

#slide(title: [Example -- AI persuasion])[
  #let trump = image("png/trump.jpg")
  #let harris = image("png/harris.jpg")
  #let note = image("png/note.png")
  #let ai = image("png/artificial-intelligence.png")
  #show smallcaps: set text(size: 17pt)

  #v(15%)
  #cetz.canvas({
    import cetz.draw: *

    content((0,0), [#box(width: 2.5cm)[#trump]])
    content((3,0), [#box(width: 2.5cm)[#harris]])
    content((1.5, -3), [#smallcaps[Preferences\ before]])

    content((9,0), [#box(width: 3cm)[#note]])
    content((9,-3), [#smallcaps[Justification]])

    content((15,0), [#box(width: 3cm)[#ai]])
    content((15,-3), [#smallcaps[Chat with AI]])

    content((21,0), [#box(width: 2.5cm)[#harris]])
    content((24,0), [#box(width: 2.5cm)[#trump]])
    content((22.5,-3), [#smallcaps[Preferences\ after]])
  })
]

#slide(title: [Example -- AI persuasion])[
  #v(5%)
  #quote(attribution: "Lin et al. 2025")[
    (...) the model was instructed to be #highlight[positive, respectful and
    fact-based;] to use compelling arguments and analogies to illustrate its
    points and connect with its partner; to address concerns and counter
    arguments in a thoughtful manner and to begin the conversation by gently
    (re)acknowledging the partner’s views. To facilitate personalization,
    #highlight[the model was also provided with (pre-treatment) information
    about which candidate the participant intended to vote for and why,] their
    0–100 Harris versus Trump preference score and their voting likelihood.
  ]
]

#slide(title: [AI persuasion])[
  #figure(
    image("png/Lin_2025.png", height: 80%),
    caption: "from Lin et al. 2025"
  )
]

#slide(title: [Exercise])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(25%)
      + Take a piece of paper and write your name using your dominant hand.
      + Now, try writing your name with your non-dominant hand.
    ],
    [
    ]
  )
]

#slide(title: [Exercise])[

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(25%)
      + Was writing with both hands equally easy or difficult?
      + What did you focus on while writing with each hand?
    ],
    [
      #image("png/signature.jpg")
    ]
  )
]
#slide(title: [Action Identification Theory])[
  #v(25%)
  #quote(attribution: "Vallacher & Wegner, 1987")[
    Action identification theory holds that any action can be identified in many ways, ranging from low-level identities that specify how the action is performed to high-level identities that signify why or with what effect the action is performed.
  ]
]

#slide(title: [Action Identification Theory])[
  #grid(
    columns: (1fr, .8fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(15%)
      - Low-level action identifications focus on the mechanics and details of the action.

      - High-level action identifications emphasize the purpose, goals, and broader implications of the action.

      - People tend to identify actions at a level that is most appropriate for the context and their current goals.

    ],
    [
      #image("png/tea.jpeg")
    ]

  )
]

#focus-slide(background: mainColor)[
  According to Action Identification Theory, #highlight[the change in behaviour happens at the low-level action identifications,] as high-level identifications focus on the purpose rather than the mechanics of the action.
]

#focus-slide(background: mainColor)[
  #quote(attribution: "Nowak & Vallacher, 1998")[
    However, social influence represents more than an attempt to control one's thoughts and behavior. (...) social influence is what enables individuals to coordinate their opinions, moods, evaluations, and behaviors at all levels of social reality, from dyads to social forms.]

]

#slide(title: [Dynamical Model of Social Influence])[
  #grid(
    columns: (1fr, .7fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(10%)
      - In a social group, each individual both influences and is influenced by the others.
      - According to Latanè (1981), the influence is a function of:
        - Strength: potential of an individual for influencing others;
        - Immediacy: the closeness in time and space of the influencing individual;
        - Number: the number of individuals exerting influence.
    ],
    [
      #set text(size: 16pt)
      #figure(
      image("png/luther_king.jpeg", height: 80%),
      caption: [Martin Luther King Jr.\ from Associated Press])
    ]
  )
]

#slide(title: [Dynamical Model of Social Influence])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      In the cellular automata model proposed by Nowak et al. (1990), each individual is characterized by:
        - their opinion on a topic;
        - their persuasive strength;
        - their position in a social space.
      
      The strength of influence of each opinion is expressed by the following formula:
      #context[
        #set align(center)
        $I_(i) = [sum^(N)_(1) (s_j / d_(i j))^2]^(1/2)$
      ]

    ],
    [
      #figure(
        image("png/dsi.png"),
        caption: [Nowak et al., 1990]
      )

    ]
  )
]

#focus-slide(background: mainColor)[
  If the influence of an opinion is greater than the strength of the opinion one holds, the individual is likely to change their opinion accordingly.
]

#slide(title: [Dynamical Model of Social Influence])[
  #v(5%)
  There are three basic configurations by which minority clusters containing leaders can survive (Nowak et al., 1993):
  #v(10%)
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
    [
      #figure(
        image("png/leader.png"),
        caption: [A single leader]
      )
    ],
    [
      #figure(
        image("png/stronghold.png"),
        caption: [A stronghold]
      )
    ],
    [
      #figure(
        image("png/wall.png"),
        caption: [A wall]
      )
    ]

  )
]

#slide(title: [Dynamical Model of Social Influence])[
  Both computer simulations (Latanè and Nowak, 1994) and analytical approaches (Lewenstein et al., 1993) indicate three features important for the emergence of polarization and clustering:

  + The existence of individual differences in persuasive strength;
  + Nonlinearity in attitude change;
    - When individuals move incrementally toward the opinions of their interaction partners, the outcome of the simulation is invariably uniformity, with no minority clusters surviving (Abelson, 1979).
  + Local nature of the influence dictated by the geometry of the space.
    - People do not communicate equally with all members of a group, nor is their interaction often random.


]

#new-section-slide()[Networks]

#slide(title: [Networks])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (center, left),
    [
      #image("png/facebook_friends_network.png", height: 100%)
    ],
    [
      #highlight[Node:] An individual or entity within the network.
  
      #highlight[Edge:] A connection or relationship between two nodes.

      #highlight[Degree:] The number of edges connected to a node.

      #highlight[Path:] A sequence of edges connecting two nodes.

      #highlight[Clustering coefficient:] A measure of the degree to which nodes in a network tend to cluster together.
    ]
  )
]

#slide(title: [Networks])[
  #set par(justify: false)
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
    align: center,
    [
      #figure(
        image("png/facebook_friends_network.png", height: 70%),
        caption: [Colors represent clusters],
      )
    ],
    [
      #figure(
        image("png/facebook_friends_network_languages.png", height: 70%),
        caption: [Colors represent languages spoken],
      )
    ],
    [
      #figure(
        image("png/facebook_friends_networks_sex.png", height: 70%),
        caption: [Colors represent sex],
      )
    ]
  )
]

#slide(title: [The small world problem])[
  There are two general philosophical views of the small world problem:
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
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
          title: [View 1],
        [
          #highlight[Any two people in the world can be linked,] no matter how remote from
          each other, can be linked in terms of intermediate acquaintances, and
          that the number of such intermediate links is relatively small.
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
        body-style: (
          color: black,
          align: left
        ),
          title: [View 2],
        [
          There are unbridgeable gaps between various groups and that, therefore,
          #highlight[given any two people in the world, they will never link up]
          because people have circles of acquaintances which do not necessarily
          intersect.
        ]
      )
    ]
  )
]

#slide(title: [Milgram's 1967 Experiment])[
  #set align(center)
  #image("png/milgram.png")
]

#slide(title: [Milgram's 1967 Experiment])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #image("png/milgram_graph.png")
    ],
    [
      #v(10%)
      - The median of intermediate persons was 5.

      - Participants were three times more likely to send the package to a person of the same sex than to someone of a different sex.
      #set align(center)
      #image("png/milgram_table.png", width: 80%)
    ]
  )
]

#slide(title: [Could it be a small world after all?])[
  #v(10%)
  Kleinfeld (2002) rightly pointed out several limitations of Milgram's experiment:
  + Only a small percentage of packages reached the final destination (Kansas 5%; Nebraska -- 30%).

  + Not a representative sample -- the recruitment process favored sociable individuals.

  + Social class separation -- low-income senders were only able to reach low-income recipients.
]

#slide(title: [How small is the world, really?])[
  - Facebook degrees of separation -- 4.57 (Edunov et al., 2016).

  - Algorithmic vs. topological approach to the small world problem (Watts, 2016).

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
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
          title: [Topological approach],
        [
          The small-world problem is a property of the network. The degree of
          separation refers to the underlying structure of the network.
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
        body-style: (
          color: black,
          align: left
        ),
          title: [Algorithmic approach],
        [
          The small-world problem is a property of the algorithm. The degree of
          separation refers to the ability to find the shortest path between two
          nodes.
        ]
      )
    ]
  )
]

#slide(title: [Exercise])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(15%)
      1. Scan the code and explore the website.

      //2. What else can be represented as nodes and edges in a network?
    ],
    [
      #image("png/bacon.png")
    ]
  )
]

#slide(title: [Exercise])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(15%)
      1. Scan the code and explore the website.

      #v(10%)
      2. What else can be represented as nodes and edges in a network?
    ],
    [
      #image("png/bacon.png")
    ]
  )
]

#slide(title: [Erdős Number])[
  #show table.cell.where(y: 0): it => {
    set text(white, weight: "black")
    it
  }
  #grid(
    columns: (3fr, 1fr),
    column-gutter: 1em,
    [
      The Erdős number describes the "collaborative distance" between a person and mathematician Paul Erdős, based on co-authorship of academic papers.
    ],
    [
      #image("png/erdos.jpeg")
    ]
  )
  #table(
    columns: (2fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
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
    table.header([Prize],[Total],[%],[Min],[Max],[Average],[Median]),
    [Fields Medal], [56], [100.0%], [2], [6], [3.36], [3],
    [Nobel Economics], [76], [61.84%], [2], [8], [4.11], [4],
    [Nobel Chemistry], [172], [24.42%], [3], [10], [5.48], [5],
    [Nobel Medicine], [210], [27.62%], [3], [12], [5.50], [5],
    [Nobel Physics], [200], [79.50%], [2], [12], [5.63], [5],
  )
]

#focus-slide(background: mainColor)[
  Homophily is a concept in sociology describing the tendency of individuals to associate and bond with similar others, as in the proverb "birds of a feather flock together."
]

#slide(title: [The small world network])[
  #v(5%)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #figure(
        image("png/homophily.png"),
        caption: [from Lee et al., 2019]
      )
    ],
    [
      - When homophily is #highlight[high,] both minority and majority groups tend to #highlight[overestimate] their own size, whereas when homophily is #highlight[low,] both groups tend to #highlight[underestimate] their own size.  

      - The #highlight[smaller the size of the minority group,] the more its size is #highlight[overestimated] by both minority and majority groups.
    ]
  )
]
#focus-slide(background: mainColor)[
    Granovetter (1973) identified weak ties as a key source of “diffusion of
    influence and information, mobility opportunity, and community
    organization.”
]

#slide(title: [The power of weak ties])[
  #grid(
    columns: (1fr, 1.3fr),
    column-gutter: 1em,
    [
      #v(5%)
      A five-year experiment involving LinkedIn’s “People You May Know” (PYMK) algorithm, which suggests new connections to site users.
      #v(5%)
      A weak tie was defined twofold:
        - message intensity;
        - number of mutual friends.
    ],
    [
      #figure(
      image("png/weak_ties.png"),
      caption: [from Rajkumar et al., 2022]
      )
    ]
  )
]

#focus-slide(background: mainColor)[
  The experiment involved around #highlight[20 million] LinkedIn users, who over the five years ended up creating about #highlight[2 billion new connections] on the site, recorded over #highlight[70 million job applications,] and wound up accepting #highlight[600,000 new jobs] identified through the site.
]

#slide(title: [The power of weak ties])[
  #figure(
    grid(
      columns: (1fr, 1fr),
      column-gutter: 1em,
      [
        #image("png/interaction_intensity.png", height: 80%)
      ],
      [
        #image("png/number_friends.png", height: 80%)
      ]
    ),
    caption: [from Rajkumar et al., 2022]
  )
]

#slide(title: [The strength of long-rage ties])[
  #grid(
    rows: (1fr, .49fr),
    row-gutter: 1em,
    [
      - Information from a small circle of friends is more likely to be redundant than information acquired from an acquaintance in a distant region of a social network (Granovetter, 1973).
      - There is a trade-off between the diversity of information acquired through weak bridging ties and the volume of information, or bandwidth, acquired through strong, structurally embedded ties (Park et al., 2018).
      - Tie strength decreases as social ties become less embedded, i.e., as they connect individuals with fewer network "neighbors" in common (Onnela et al., 2007).
    ],
    [
      #figure(
        image("png/park_f1.jpeg"),
        caption: [from Park et al., 2018]
      )
    ]
  )
]

#focus-slide(background: mainColor)[
  However, the tendency for social networks to be highly clustered means that long-range ties are rarely observed in networks with no more than a few thousand nodes, such as villages, schools, and workplaces.
]

#slide(title: [The strength of long-range ties])[
  #v(10%)
  Data collected from 11 population-scale communication networks from culturally and economically diverse populations spanning four continents:
  - three independent nationwide #highlight[phone networks] (in Afghanistan, Rwanda, and a large European country;)

  - #highlight[6 million Twitter users] in eight countries with relatively high Twitter penetration (United States, United Kingdom, France, Netherlands, Japan, South Korea, Singapore, and Turkey).
]

#slide(title: [The strength of long-range ties])[
  #v(5%)
  #grid(
    columns: (1fr, .8fr),
    column-gutter: 1em,
    [
      #figure(
        image("png/park_f2.jpeg", width: 100%),
        caption: [from Park et al., 2018]
      )
    ],
    [
      #v(10%)
      Results are shown for eight Twitter networks (A) and three phone networks (B). Tie strength is measured as the log of the frequency of bidirected \@mentions (A) and the log of total bidirected call volume in seconds (B).
    ]
  )
]

#slide(title: [The strength of long-range ties])[
  #grid(
    columns: (1fr, .9fr),
    column-gutter: 1em,
    [
      #figure(
        image("png/park_f3.jpeg", width: 90%),
        caption: [from Park et al., 2018]
      )
    ],
    [
      Singapore’s Twitter network, in which a tie is composed of one or more reciprocated \@mentions. The wormholes, defined here as ties above range six and above median tie strength, make up 0.46% of all ties.

      #showybox(
        frame: (
          border-color: yellow.darken(50%),
          title-color: yellow.lighten(60%),
          body-color: white,
          inset: .5em,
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
        [
          #set par(justify: true)
          #set text(size: 18pt)
          These high-bandwidth long-range ties, as network #highlight[wormholes,] though relatively rare, can provide high-bandwidth shortcuts across vast reaches of network space.
        ]
      )
    ]
  )
]
#slide(title: [The strength of long-range ties])[
  #grid(
    columns: (1fr, .7fr),
    column-gutter: 1em,
    [
      #figure(
        image("png/conversation_length.png", height: 80%),
        caption: [from Park et al., 2018]
      )
    ],
    [
      #v(30%)
      In all instances, they observed that #highlight[tie strength eventually increased with range.]
    ]
  )
]

#slide(title: [The strength of long-range ties])[
  #grid(
    columns: (1fr, .7fr),
    column-gutter: 1em,
    [
      #figure(
        image("png/affect.png", height: 80%),
        caption: [from Park et al., 2018]
      )
    ],
    [
      #v(10%)
      The content of the messages exchanged over strong, long-range Twitter ties displayed no single characteristic pattern. However, temporal analysis suggested that #highlight[network wormholes] were more likely to be #highlight[interpersonal social relationships] rather than instrumental or work-related.
    ]
  )
]

#slide(title: [The strength of long-range ties])[
  #grid(
    columns: (1fr, .7fr),
    column-gutter: 1em,
    [
      #figure(
        image("png/job.png", height: 80%),
        caption: [from Park et al., 2018]
      )
    ],
    [
      #v(10%)
      Physical and network distances were conceptually and empirically distinct dimensions. However, results were consistent with previous findings that tie #highlight[strength generally decreases with spatial distance, but the pattern was the opposite for network distance.]
    ]
  )
]

#slide(title: [Bibliography])[
  #set text(14pt)
  - Abelson, R.P. (1979), Differences Between Belief and Knowledge Systems. Cognitive Science, 3: 355-366.
  - Allport, G. W. (1935). Attitudes. In C. Murchison (Ed.), A handbook of social psychology (pp. 798–844). Worcester, MA: Clark University Press.
  - Asch, S. E. (1955). Opinions and Social Pressure. Scientific American, 193(5), 31–35.
  - Asch, S. E. (1956). Studies of independence and conformity: I. A minority of one against a unanimous majority. Psychological monographs: General and applied, 70(9), 1.
  - Bandura, A., & Walters, R. H. (1977). Social learning theory (Vol. 1, pp. 141-154). Englewood Cliffs, NJ: Prentice-hall.
  - Edunov, S., Bhagat, S., Burke, M., Diuk, C., & Filiz, I. O. (2016). #link("https://research.facebook.com/blog/2016/2/three-and-a-half-degrees-of-separation/")[Three and a half degrees of separation]
  - Fishbein, M., & Ajzen, I. (1974). Attitudes towards objects as predictors of single and multiple behavioral criteria. Psychological review, 81(1), 59.
  - Friend, R., Rafferty, Y., & Bramel, D. (1990). A puzzling misinterpretation of the Asch "conformity" study. European Journal of Social Psychology, 20(1), 29–44.
  - Granovetter, M. S. (1973). The Strength of Weak Ties. American Journal of Sociology, 78(6), 1360–1380.
  - Hoffman, M. L. (1981). The development of empathy. Altruism and helping behavior: Social, personality, and developmental perspectives, 41-63.
  - Kleinfeld, J. S. (2002). The small world problem. 39, 61–66.
  - Krech, D., Crutchfield, R.S., & Ballachey, E. L. (1962). Individual in society. New York: McGraw-Hill.
  - Latané, B. (1981). The psychology of social impact. American psychologist, 36(4), 343.
  - Latané, B., & Nowak, A. (1994). Attitudes as catastrophes: From dimensions to categories with increasing involvement. In R. R. Vallacher & A. Nowak (Eds.), Dynamical systems in social psychology (pp. 219–249). Academic Press.
  - Lee, E., Karimi, F., Wagner, C., Jo, H.-H., Strohmaier, M., & Galesic, M. (2019). Homophily and minority-group size explain perception biases in social networks. Nature Human Behaviour, 3(10), 1078–1087.
  - Lin, H., Czarnek, G., Lewis, B. et al. Persuading voters using human–artificial intelligence dialogues. Nature 648, 394–401 (2025).
  - Lepper, M. R., & Greene, D. (Eds.). (1978). The hidden costs of reward: New perspectives on the psychology of human motivation. Psychology Press.
  - Lewin, K. (1947a). Frontiers in group dynamics: Concept, method and reality in social science; social equilibria and social change. Human Relations, 1, 5-41.
  - Lewenstein, M., Nowak, A., & Latané, B. (1992). Statistical mechanics of social impact. Physical Review A, 45(2), 763.
  - Milgram, S. (1967). The small-world problem. Psychology Today, 1(1), 61–67.
  - Milgram, S. (1974). The dilemma of obedience. The Phi Delta Kappan, 55(9), 603-606.
  - Nowak, A., Szamrej, J., & Latané, B. (1990). From private attitude to public opinion: A dynamic theory of social impact. Psychological review, 97(3), 362.
  - Nowak, A., Lewenstein, M., & Tarkowski, W. (1993). Repeller neural network. Physical Review E, 48(5), 4091-4094.
  - Nowak, A., & Vallacher, R. R. (1998). Dynamical social psychology (Vol. 647). Guilford Press.
  - Onnela, J. P., Saramäki, J., Hyvönen, J., Szabó, G., Lazer, D., Kaski, K., ... & Barabási, A. L. (2007). Structure and tie strengths in mobile communication networks. Proceedings of the national academy of sciences, 104(18), 7332-7336.
  - Park, P. S., Blumenstock, J. E., & Macy, M. W. (2018). The strength of long-range ties in population-scale social networks. Science, 362, 1410-1413.
  - Rajkumar, K., Saint-Jacques, G., Bojinov, I., Brynjolfsson, E., & Aral, S. (2022). A causal test of the strength of weak ties. Science, 377(6612), 1304–1310.
  - Vallacher, R. R., & Wegner, D. M. (1987). What do people think they're doing? Action identification and human behavior. Psychological Review, 94(1), 3–15.
  - Watts, D. (2016). #link("https://medium.com/@duncanjwatts/how-small-is-the-world-really-736fa21808ba")[How small is the world, really?]

]