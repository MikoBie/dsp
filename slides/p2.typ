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
  date: datetime.today().display("[day] [month repr:long] [year]"),
  funding: [#link("mailto:m.biesaga@swps.edu.pl")[m.biesaga\@swps.edu.pl]],
)

// Regular slide.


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
       Traditionally, the concept of self has been understood as a #highlight[stable, generalized, average view of one-self:]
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
  Newer approaches to understanding the self emphasize multifaced and multi-dimensional aspects of self (e.g. Epstein 1980, Carver & Scheier 1981).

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
          Centrality of the information to our self-concept (stength)
        ])
      ]
    )
  ]
  )
]

#slide(title: [Dynamism of Self])[
  #v(10%)
  No matter the theoretical approach, psychologists generally agree that self is a dynamic (active) interpretive structure that mediates:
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
    [Self] is a #highlight[relatively coherent] structure within which the multitude of self-relevant thoughts and feelings acheive #highlight[organization.]]

]

#slide(title: [Society of Self])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      The self is viewed as a complex dynamical system in which:
      - elements of self-view interact with one another, creating a coherent macro-structure that can not be reduced to the sum of its parts.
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
      Each tile represents individual piece of self-knowledge that has two properties:
      - valence (either -1 or 1);
      - relevance (a value between 0 and 1).
      
      Elements tend to adapt the valence most characteristic of their neighbours:
        #context[
          #set align(center)
          $V_i = sum V_j times W_j$
        ]
    ],
    [
      #figure(
        image("png/grid_society_of_self.png"),
        caption: [Nowak et al., 2002]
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
        caption: [Computer simultaion of self-organization process (Nowak et al., 2002)]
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
      The self-esteem:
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
    columns: (1fr, .9fr),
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
    columns: (.9fr, 1fr),
    column-gutter: 1em,
    [
      #figure(
        image("png/negative_self.png"),
        caption: [The self-concept with a nagative bias]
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

#focus-slide(background: white)[
  #figure(
    image("png/lack_attractors.png"),
    caption: [#set text(fill:black, size: 18pt); Lack of attractors stabilizing self-evaluation]
  ) 
]


#focus-slide(background: mainColor)[
  The Society of Self model proposes that self-organization is the mechanism underlying the organization of self-relevant information in the self-concept.
]

 
#focus-slide(background: mainColor)[

  #quote(attribution: "Jean-Paul Sartre, 1938", quotes: true)[
    (...) a man is always a teller of tales, he sees everything that happens to him through them; and he tries to live his own life as if he were telling a story. But you have to choose: live or tell.
  ]
]

#slide(title: [Psychology of Life Stories])[
  
]