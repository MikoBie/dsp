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
  date: [18 November 2026],//datetime.today().display("[day] [month repr:long] [year]"),
  funding: [#link("mailto:mbiesaga@swps.edu.pl")[mbiesaga\@swps.edu.pl]],
)

#slide(title: [Group project])[

  #v(20%)
  - To #highlight[pass] the workshops, you need to score at #highlight[least 25 points.]

  - The group project will consist of two parts:
    - written report;

    - 15- 20-minute presentation and 10-minute Q&A session.

  - #highlight[The presentations will be held on 16th of December.]

]

#focus-slide(background: mainColor)[
  You should prepare a research proposal that investigates a specific social phenomenon and uses the principles of dynamical systems to analyze it.
]


#slide(title: [The Structure of the Written Report])[
  #v(15%)
  1. Layperson explanation.
  2. Put the phenomenon into scientific context.
  3. Establish your niche.
  4. Formulate your research question.
  5. Describe your methodology.
  6. Analytical strategy.
  7. Discuss potential implications and limitations.
]

#slide(title: [Lay Person Explanation])[
  #grid(
    columns: (1fr, 1.25fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(30%)
      Provide the description of the main idea behind your research that would be understandable for your grandparents.
    ],
    [
      #v(30%)
      #figure(
        image("png/lay-person.png"),
        caption: [from Nowak et al., 2023]
      )
    ]
  )
]

#slide(title: [Put the phenomenon into scientific context])[
  #grid(
    columns: (1fr, 1.25fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(30%)
      Explain how your research relates to existing theories and findings.
    ],
    [
      #v(15%)
      #figure(
        image("png/literature.png"),
        caption: [from Biesaga and Nowak, 2024]
      )
    ]
  )
]

#slide(title: [Establish Your Niche])[
  #grid(
    columns: (1fr, 1.25fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(30%)
      Define why your research is important and how it fills a gap in the existing literature.
    ],
    [
      #v(20%)
      #figure(
        image("png/niche.png"),
        caption: [from Biesaga et al., 2021]
      )
    ]
  )
]

#slide(title: [Formulate Your Research Question])[
  #grid(
    columns: (1fr, 1.25fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(30%)
      State what specific question your research aims to answer (may be in the form of a hypothesis).
    ],
    [
      #figure(
        image("png/research-questions.png", height: 80%),
        caption: [from Biesaga et al., 2023]
      )
    ]
  )
]

#slide(title: [Describe Your Methodology])[
  #grid(
    columns: (1fr, 1.25fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(30%)
      Explain how you plan to conduct your research, including the design, participants, materials, and procedures.
    ],
    [ 
      #v(10%)
      #figure(
        image("png/methodology.png"),
        caption: [from Boros et al., 2025]
      )
    ]
  )
]

#slide(title: [Analytical Strategy])[
  #grid(
    columns: (1fr, 1.25fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(30%)
      Describe how you plan to analyze the data you collect.
    ],
    [
      #v(20%)
      #figure(
        image("png/analytical-strategy.png"),
        caption: [from Nowak et al., 2023]
      )
    ]
  )
]

#slide(title: [Discuss Potential Implications and Limitations])[
  #grid(
    columns: (1fr, 1.25fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(30%)
      Discuss what your findings might mean for the field, society, or future research, and what limitations of your approach are.
    ],
    [
      #v(25%)
      #figure(
        image("png/implications.png"),
        caption: [from Przyłuska & Biesaga, 2026]
      )
    ]
  )
]

#slide(title: [Formal requirements])[
  #v(10%)
  - The deadline for the submission of the written report in Google Classroom is on #highlight[13.01.2027 at 11.59.59.]

  - The report should not be shorter than 3 pages and not longer than 5 (single-line spacing, font size: 12).

  - Specify who was responsible for each part of the report.

  - If you use Artificial Intelligence-derived content, specify which parts of the report were generated with its assistance.

  - The report must include at least one scientific reference.

]

#focus-slide(background: mainColor)[
  Last but not least, the report must look aesthetically pleasing. Please, spend some
  time on formatting and checking spelling and grammar.
]

#slide(title: [Additional Resources])[
  #figure(
    image("png/cars.png", height: 85%),
    caption: [#link("https://libguides.usc.edu/writingguide/purpose")[Organizing Your Social Sciences Research Paper]]
  )
]

#slide(title: [Presentations])[
  #v(10%)
  - #highlight[20 minutes is less than you think,] make up-to-20 slides at most.

  - Begin explaining the structure of the presentation.

  - Use as many picture/schemes as possible.

  - Don't use fancy transitions unless there is a good reason for that.

  - Use colors wisely.

  - Don't put too much bibliography on the slides; keep it concise.

  - Rehearse your presentation before you give it.
]

#slide(title: [Workflow])[

  #v(25%)
  1. Introduction

  2. Virtual Reality Experiments

  3. Computer simulations

  #v(15%)
  #context[
    #set align(center)
    #set text(red)
    On 9th of December group work on the project during our class.
  ]
]

#new-section-slide()[Workshops]

#slide(title: [Non-linearity])[

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(20%)
      1. Look for an example of two psychological variables that have a non-linear relationship.
      
      //2. Think of an example of two psychological variables that have a linear relationship.
    ],
    [
      #v(10%)
      #image("png/age-height.png")
    ]
  )
]

#slide(title: [Non-linearity])[

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(20%)
      1. Look for an example of two psychological variables that have a non-linear relationship.
      
      2. Look for an example of two psychological variables that have a linear relationship.
    ],
    [
      #v(10%)
      #image("png/age-height.png")
    ]
  )
]

#slide(title: [Exercise])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(15%)
      1. Take a piece of paper and write down as many uses of a brick as possible.

      //2. Compare your lists with your partner.

      //3. Discuss any new ideas that emerged from the comparison.
    ],
    [
      #image("png/brick.jpg")
    ]
  )
]

#slide(title: [Exercise])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left, center),
    [
      #v(15%)
      1. Take a piece of paper and write down as many uses of a brick as possible.

      2. Pair up and compare your lists with your partner.

      3. Discuss any new ideas that emerged from the comparison.
    ],
    [
      #image("png/brick.jpg")
    ]
  )
]

#focus-slide(background: mainColor)[

  + Is your final list a simple sum of the individual lists?
  
  + How did the pairing influence the outcome?
]

#slide(title: [Exercise])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #v(25%)
      1. Split into two groups.
      2. Imagine you are stranded on a desert island.
      3. Without discussing with others, write down up to 3 items you would take to the desert island.
    ],
    [
      #set text(16pt)
      #set par(justify: false)
      #grid(
        rows: (1fr, 1fr, 1fr),
        [
          #grid(
            columns: (1fr, 1fr, 1fr),
            [
              #figure(
                image("png/bucket.png", height: 2.5cm),
                caption: "Bucket"
              )
            ],
            [
              #figure(
                image("png/flashlight.png", height: 2.5cm),
                caption: "Flashlight"
              )
            ],
            [
              #figure(
                image("png/camping-tent.png", height: 2.5cm),
                caption: "Tent"
              )
            ]
          )
        ],
        [
          #grid(
            columns: (1fr, 1fr, 1fr),
            [
              #figure(
                image("png/hammer.png", height: 2.5cm),
                caption: "Hammer"
              )
            ],
            [
              #figure(
                image("png/matches.png", height: 2.5cm),
                caption: "Matches"
              )
            ],
            [
              #figure(
                image("png/rope.png", height: 2.5cm),
                caption: "Rope"
              )
            ]
          )
        ],
        [
          #grid(
            columns: (1fr, 1fr, 1fr),
            [
              #figure(
                image("png/sesame.png", height: 2.5cm),
                caption: "Seeds"
              )
            ],
            [
              #figure(
                image("png/swiss-army-knife.png", height: 2.5cm),
                caption: "Swiss army knife"
              )
            ],
            [
              #figure(
                image("png/fishing-net.png", height: 2.5cm),
                caption: "Fishing net"
              )
            ]
          )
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
      #v(10%)
      1. Discuss with your group the items you chose.
      2. Decide how you would use the items for survival.
      3. Prepare a short presentation for the other group:
        - the items you have;
        - how you would use them;
        - who would do what.
    ],
    [
      #figure(
        image("png/desert_island.png", height: 100%),
        caption: []
      )

    ]
  )
]

#focus-slide(background: mainColor)[
  #set align(center)

  How did you split tasks between one another?

]
#focus-slide(background: mainColor)[
  #set align(center)

  What were all the initial factors that you thought of once you were put in this new situation?

]

#focus-slide(background: mainColor)[
  #set align(center)

  How did the roles in your group emerge?

]

#focus-slide(background: mainColor)[
  #set align(center)

  How did the group come to its final decision? 

]

#focus-slide(background: mainColor)[
  #set align(center)

  Was there a natural leader, or did norms emerge without explicit negotiation?

]

#slide(title: [What types of attractors can you find in those
scenarios?])[
  #v(25%)
  #showybox(
    [
    A team of co-workers is tasked with deciding which new project to pursue.
    Initially, there are several conflicting opinions, but after several rounds
    of discussion, the team converges on a single decision that satisfies
    everyone. From then on, every time a new project is suggested, the team
    quickly agrees on the same approach without much debate.
    ]
  )
]

#slide(title: [What types of attractors can you find in those
scenarios?])[
  #v(25%)
  #showybox(
    [
      Imagine a person who experiences regular mood swings throughout the week.
      Their emotional state fluctuates between feeling very positive (happy) and
      feeling low (sad), but this cycle is predictable and repeats every few
      days. Despite external events, the person’s emotions always return to this
      cyclical pattern.
    ]
  )
]

#slide(title: [What types of attractors can you find in those
scenarios?])[
  #v(25%)
  #showybox(
    [
      In a small community, rumors tend to spread in a chaotic and unpredictable
      way. When a new rumor starts, it can either gain a lot of attention
      quickly or fizzle out.  Sometimes, the rumor spreads to a small group and
      stops, while other times it unexpectedly goes viral. The path of rumor
      spreading is highly sensitive to who hears it first and how they react,
      making it impossible to predict exactly how the rumor will evolve.
    ]
  )
]

#slide(title: [What types of attractors can you find in those
scenarios?])[
  #v(25%)
  #showybox(
    [
      A group of individuals frequently discusses political issues. When a new
      issue arises, their opinions fluctuate wildly based on recent news and
      discussions. Eventually, the group settles into one of two stable
      viewpoints. This shift happens consistently—whenever a new issue is
      introduced, the group members polarize into one of the two viewpoints.
    ]
  )
]

#slide(title: [What types of attractors can you find in those
scenarios?])[
  #v(25%)
  #showybox(
    [
      Social trends often experience cycles of popularity and decline. A fashion
      trend, for example, becomes popular, loses its appeal, and eventually
      comes back in style after a few years. This cycle repeats itself over
      time, with external factors (e.g., media influence) occasionally
      disrupting the cycle but not eliminating it.
    ]
  )
]

#focus-slide(background: mainColor)[
  #set quote(block: true)

  #quote(attribution: "Nowak & Lewenstein, 1994", quotes: true)[We may, however, make use of the theory of dynamical systems in a #highlight[qualitative way without evoking any specific dynamical equations.] We can just look for similarities between different properties of dynamical systems and the behavior of people in social contexts.]
  
]