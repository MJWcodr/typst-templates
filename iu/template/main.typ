#import "@local/iu-template:0.1.0": template

#show: template.with(
  author: "Jane Doe",
  course_of_study: "Informatik",
  student_number: "1234567",
  subject_id: "DLBWIRITT01",
  tutor: "Dr. Jane Doe",
  course-name: "Einführung in das wissenschaftliche Arbeiten",
  paper-title: "Beispiel für ein Advanced Workbook",
  type_of_work: "Advanced Workbook",
  lang: "de",
  // Build the bibliography in this file so its path stays relative to it.
  // The CSL style comes from the template package.
  bibliography: bibliography("bibliography.yml"),
)

= Einleitung

Beispiel für einen Kurzbeleg mit Seitenangabe @smith2023quantum[S. 46].

#lorem(80)

= Hauptteil

#lorem(120)
