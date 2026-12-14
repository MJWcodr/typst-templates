#import "iu.typ": template

#show: template.with(
  author: "John Doe",
  course_of_study: "Computer Science",
  lang: "en",
  student_number: "1234567",
  subject_id: "CS101",
  tutor: "Dr. Jane Doe",
  course-name: "Introduction to Computer Science",
  subtitle: "An introduction to sorting algorithms",
  type_of_work: "Academic Paper",
  bibliography: bibliography("example.bib"),
  hanging-heading-numbers: true,
  compact_layout: false,
)

= Introduction
#lorem(100)

= Basics
#lorem(20)


== Fundamentals
#cite(<smith2023quantum>, form: "prose", supplement: [p. 114]) introduce the topic.
The works of @brown2022ml, @zhang2024neural, @tech2023report and @garcia2023analysis are also discussed.

#lorem(30)

#parbreak()

#lorem(30)

#parbreak()

#lorem(100)

== Applications

#lorem(30)


= Further Discussion

#lorem(30)

== Methods

#lorem(30)

=== Implementation

#lorem(30)

*Some Code:*

```python

def hello_world():
  print("Hello World")

hello_world()


```

= Example Tables

#lorem(10)

#table(
  columns: (auto, auto, auto),
  align: (left, center, right),
  table.header([Label], [Description], [Note]),
  lorem(3), lorem(50), lorem(30) 
)

#lorem(10)

#table(
  columns: (auto, auto, auto),
  align: (left, center, right),
  table.header([Label], [Description], [Note]),
  lorem(3), lorem(5), lorem(10),
  lorem(3), lorem(5), lorem(10),
  lorem(3), lorem(5), lorem(10),
  lorem(3), lorem(5), lorem(10),
  lorem(3), lorem(5), lorem(10),
  lorem(3), lorem(5), lorem(10)
)

= Conclusion

#lorem(100)

