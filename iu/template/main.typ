#import "@local/iu-template:0.2.0": template, iu-bibliography-style, iu-figure, iu-source-cite

#show: template.with(
  author: "Jane Beispiel",
  course_of_study: "Informatik",
  student_number: "00000000",
  subject_id: "BEISPIEL01",
  tutor: "Dr. Alex Beispiel",
  course-name: "Beispielkurs",
  title: "Advanced Workbook mit fiktiven Beispielen",
  type_of_work: "Advanced Workbook",
  lang: "de",
  bibliography: bibliography("bibliography.yml"),
)

= Kurzbelege

Hier beginnt deine erste Antwort. Beispiel für einen Kurzbeleg mit
Seitenangabe @smith2023quantum[S. 46].

= Zweites Thema

Hier beginnt deine zweite Antwort.

= Literaturliste

Hier beginnt deine dritte Antwort. Eine separate Literaturliste kann Teil
einer Antwort sein, wenn die Aufgabenstellung das verlangt.

#bibliography(
  bytes("@book{list-example, author={Beispiel, Alex}, title={Fiktiver Buchtitel}, publisher={Beispielverlag}, year={2026}}"),
  style: iu-bibliography-style(),
  title: none,
  full: true,
)

= Beschriftete Tabellen

Hier beginnt deine vierte Antwort.

#iu-figure(
  table(columns: 2, [Begriff], [Beispielwert], [Messung], [42]),
  caption: [Fiktive Beispieldaten],
  source: [Eigene Darstellung in Anlehnung an #iu-source-cite(
    <smith2023quantum>, supplement: [S. 47],
  ).],
)

= Fünftes Thema

Hier beginnt deine fünfte Antwort.

= Sechstes Thema

Hier beginnt deine sechste Antwort.
