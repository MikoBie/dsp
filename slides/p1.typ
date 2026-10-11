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
#show figure.caption: set text(size: 12pt)
#show figure: set figure.caption(separator: ". ")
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
  date: datetime.today().display("[day] [month repr:long] [year]"),
  funding: [#link("mailto:m.biesaga@swps.edu.pl")[m.biesaga\@swps.edu.pl]],
)

// Regular slide.
#slide(title: [Mikołaj Biesaga])[
  #set align(center)
  #show figure: it => {
    it.body
    it.caption.body
  }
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
    [the official info will go througs emails],
    [#set text(fill: enumColor);Google Classroom:],
    [materials and presentations will be posted on Google Classroom]
  )
  #set text(fill: red)
  #v(10%)
  I will try to answer your inquiries as soon as possible but do not count on an immediate response.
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
      Multiple-choice tests:

      - 50 questions
      - questions from the lectures and literature
      - knowledge rather than skill questions

      #highlight[26/50 points to pass]
    ],
    [
      #set align(left)
      Group projects:

      - report and presentation

      #highlight[25/50 points to pass]
    ]
  )
]

#slide(title: [Grading Scale])[
  #set align(center)
  #v(15%)
  #grid(
    columns: (14em, 1em),
    align: (left, center),
    column-gutter: 2em,
    row-gutter: 1em,
    [Very good (5)],
    [91-100],
    [Good plus (4,5)],
    [81-90],
    [Good (4)],
    [71-80],
    [Satisfactory plus (3,5)],
    [61-70],
    [Satisfactory (3)],
    [51-60],
    [Fail (2)],
    [0-50]
  )
]

#slide(title: [Attendance])[
  #v(25%)
  - You are allowed to miss up to #highlight[2 classes without a formal excuse.]

  - Additionally, you are allowed to miss up to #highlight[2 classes in the case of a formal excuse.]

]

#slide(title: [Attendance])[
  #set align(center)
  #image("png/pretty_please.jpg")
]

#new-section-slide([Objectives])

#slide(title: [Objectives])[
  - This course is designed to introduce students to dynamic social psychology concepts.

  - Students will learn how the concepts from this field of study can be applied to real life situations.

  - Students will develop knowledge and skills to find different dynamic explanations for human behavior in social situations.

  - Students will aquire deep understanding and knowledge of connections between psychology and dynamical psychology, and will be able to analyze the impact of these connections on the development of psychology including complex systems and new patterns of behavior.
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
      #image("png/population_grwoth.png")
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

      - However, traditional social psychology often treats these dynamics in a static or linear manner, without fully capturing the complexity of change over time.

      - That is because traditional methods often rely on static snapshots or linear models, which fail to capture the nonlinear and time-dependent nature of social interactions.
    ],
    [
      #image("png/lalka.jpg")
    ]
  )
]

#slide(title: [Dynamical Social Psychology])[
]
