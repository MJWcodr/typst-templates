#import "@local/iu-template:0.1.0": template

#show: template.with(
  author: "Jane Doe",
  course_of_study: "Computer Science",
  student_number: "1234567",
  subject_id: "DLBWIRITT01",
  tutor: "Dr. Jane Doe",
  subject: "Introduction to Academic Work",
  type_of_work: "Advanced Workbook",
  lang: "de",
  // Build the bibliography in this file so its path stays relative to it.
  // The CSL style comes from the template package.
  bibliography: bibliography("bibliography.yml"),
)

= Introduction

Start writing here. This cites a sample source: @smith2023quantum.

#lorem(80)

= Chapter 1

#lorem(120)
