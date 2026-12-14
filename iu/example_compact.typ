#import "iu.typ": template

#show: template.with(
  author: "John Doe",
  course_of_study: "Computer Science",
  lang: "de",
  student_number: "1234567",
  subject_id: "CS101",
  tutor: "Dr. Jane Doe",
  course-name: "Introduction to Computer Science",
  type_of_work: "Advanced Workbook",
  bibliography: bibliography("example.bib"),
  use_iu_required_fonts: false,
  compact_layout: true,
)

= Introduction

#lorem(200)

