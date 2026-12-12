#import "@local/iu-template:0.1.0": template, iu-bibliography-style, iu-figure, iu-source-cite

#show: template.with(
  author: "Jane Beispiel",
  course_of_study: "Informatik",
  student_number: "00000000",
  subject_id: "BEISPIEL01",
  tutor: "Dr. Alex Beispiel",
  course-name: "Beispielkurs",
  paper-title: "Advanced Workbook mit fiktiven Beispielen",
  type_of_work: "Advanced Workbook",
  lang: "de",
  heading-numbering: none, // The task headings include the assessment's task numbers.
  bibliography: bibliography("bibliography.yml"),
)

= Aufgabe 1

Hier beginnt deine erste Antwort. Beispiel für einen Kurzbeleg mit
Seitenangabe @smith2023quantum[S. 46].

= Aufgabe 2

Hier beginnt deine zweite Antwort.

= Aufgabe 3

Hier beginnt deine dritte Antwort. Eine separate Literaturliste kann Teil
einer Antwort sein, wenn die Aufgabenstellung das verlangt.

#bibliography(
  bytes("@book{list-example, author={Beispiel, Alex}, title={Fiktiver Buchtitel}, publisher={Beispielverlag}, year={2026}}"),
  style: iu-bibliography-style(),
  title: none,
  full: true,
)

= Aufgabe 4

Hier beginnt deine vierte Antwort.

#iu-figure(
  table(columns: 2, [Begriff], [Beispielwert], [Messung], [42]),
  caption: [Fiktive Beispieldaten],
  source: [Eigene Darstellung in Anlehnung an #iu-source-cite(
    <smith2023quantum>, supplement: [S. 47],
  ).],
)

= Aufgabe 5

Hier beginnt deine fünfte Antwort.

= Aufgabe 6

Hier beginnt deine sechste Antwort.
