#let template(
  // Assignment Metadata
  author: none,
  course_of_study: none,
  student_number: none,
  type_of_work: none,
  subject: none,
  subject_id: none,
  tutor: none,
  //
  bibliography-file: none,
  bibliography-style: "apa",
  date: datetime.today(),
  lang: "de",
  venue: "IU Internationale Hochschule",
  use_iu_required_fonts: true,
  // Change in document modes
  // Add compact mode
  compact_layout: false,
  university_logo: "",
  body,
) = {
  // Variables used within the document
  let spacer = text(fill: gray)[#h(8pt) | #h(8pt)]
  let fontHeadingWeight = "bold"
  let fontTitleWeight = "bold"
  let font = "Arial"
  let fontTitle = "Arial"
  let fontTitleSubtitle = "Arial"
  let fontTitleWeight = "bold"

  // Localized labels
  let label_student = if lang == "en" { "Student" } else { "Student" }
  let label_student_number = if lang == "en" { "Student Number" } else {
    "Matrikelnummer"
  }
  let label_course = if lang == "en" { "Course of Study" } else { "Kurs" }
  let label_course_id = if lang == "en" { "Course ID" } else { "Kurs ID" }
  let label_tutor = if lang == "en" { "Tutor" } else { "Tutor" }
  let label_date = if lang == "en" { "Date" } else { "Datum" }
  let label_toc = if lang == "en" { "Table of Contents" } else {
    "Inhaltsverzeichnis"
  }
  let label_bibliography = if lang == "en" { "References" } else {
    "Literaturverzeichnis"
  }

  // if use_iu_required_fonts is true, use the IU required fonts
  if (use_iu_required_fonts) {
    font = "Arial"
    fontTitle = "Arial"
    fontTitleSubtitle = "Arial"
    fontTitleWeight = "bold"
  } else {
    font = "Fira Sans"
    fontTitle = "Fira Sans"
    fontTitleSubtitle = "Fira Sans"
    fontTitleWeight = "bold"
  }

  // Set some metadata for the build process
  // This is used to generate the document title and author
  //

  // Current title style is: 20230325_Mustermann_Max_12345678_Musterkurs01
  [#metadata(if type(date) == datetime { date.display("[year][month][day]") } else { date }) <date_normalized>]
  [#metadata(author.replace(" ", "_")) <author_normalized>]
  [#metadata(student_number) <student_number>]
  [#metadata(subject_id) <subject_id>]

  /// Appearance of elements
  show link: underline


  //
  // Document Metadata
  //
  set document(
    title: subject + " - " + type_of_work,
    author: author,
    date: if type(date) == datetime { date } else { auto },
  )

  //
  // Document Settings
  //
  set page(
    paper: "a4",
    margin: (x: 2cm, y: 2cm),
    header: context {
      return block(
        width: 100%,
        stroke: (bottom: 1pt + gray),
        inset: (bottom: 8pt, left: 2pt),
        [
          #grid(
            columns: (75%, 25%),
            align(
              left,
              text(
                size: 8pt,
                fill: gray.darken(50%),
                (
                  [*#type_of_work*],
                  [#subject],
                )
                  .filter(t => t != none)
                  .join(spacer),
              ),
            ),
            align(
              right,
            )[
              #text(
                size: 9pt,
                fill: gray.darken(50%),
              )[
                #author
              ]
            ],
          )
        ],
      )
    },
    // footer contains the page number centered
    footer: context {
      block(
        width: 100%,
        stroke: (top: 1pt + gray),
        inset: (top: 8pt),
        align(center, text(
          size: 9pt,
          fill: gray.darken(50%),
          counter(page).display(),
        )),
      )
    },
  )

  //
  // Main Body
  //

  set text(
    font: font,
    lang: lang,
    size: 11pt,
    hyphenate: true,
  )

  //
  // Title Page
  //

  if (not compact_layout) {
    // Hide page number and header on title page (page I)
    set page(numbering: none, header: none, footer: none)

    // Title with Logo
    block(
      width: 100%,
      grid(
        columns: (1fr, auto),
        align: (left + horizon, right + horizon),
        [
          #text(
            font: fontTitleSubtitle,
            size: 12pt,
            fill: gray.darken(50%),
            type_of_work,
          )
          #linebreak()
          #text(
            font: fontTitle,
            weight: fontTitleWeight,
            size: 24pt,
            fill: black,
            subject,
          )
        ],
        university_logo,
      ),
    )
    // Subtitle
    block(
      inset: (top: 5em, left: 2em),
      text(
        font: fontTitleSubtitle,
        size: 12pt,
        fill: gray.darken(50%),
        [
          *#label_student*: #author \
          *#label_student_number*: #student_number \
          *#label_course:* #course_of_study \
          *#label_course_id*: #subject_id \
          *#label_tutor*: #tutor \
          *#label_date*: #if type(date) == datetime { date.display("[day].[month].[year]") } else { date } \
        ],
      ),
    )

    pagebreak()

    // Re-enable page numbering for ToC (Roman numerals, starting at II)
    set page(
      numbering: "I",
      footer: context {
        block(
          width: 100%,
          stroke: (top: 1pt + gray),
          inset: (top: 8pt),
          align(center, text(
            size: 9pt,
            fill: gray.darken(50%),
            counter(page).display(),
          )),
        )
      },
    )
    counter(page).update(2)

    //
    // Table of Contents
    //

    heading(outlined: false, [#label_toc])
    v(1em)
    outline(title: none, indent: 3em)

    pagebreak()
  }

  //
  // Main Body
  //

  set page(numbering: "1")
  counter(page).update(1)

  set par(
    leading: 0.75em, // 1.5 line spacing (Word equivalent)
    spacing: 1.5em + 6pt, // line height + 6pt spacing after paragraphs
    first-line-indent: 0em,
    justify: true,
  )

  //TODO: set line height in code blocks to 1.2em

  //TODO: set line height in tables to 1.2em

  show heading: it => {
    block(above: 2em, below: 1em, text(
      font: font,
      weight: "bold",
      size: 12pt,
      it.body,
    ))
  }

  // show heading.where(level: 1): set block(spacing: 2em) // both above and below


  // Footnotes: Arial 10pt, justified
  show footnote.entry: set text(size: 10pt, font: font)
  show footnote.entry: set par(justify: true)

  // Figures: add spacing above and below
  show figure: set block(above: 1.5em, below: 1.5em)

  // Tables: add spacing above and below
  show table: set block(above: 1.5em, below: 1.5em)

  body

  if (bibliography-file != none) {
    if (not compact_layout) { pagebreak() }

    heading(label_bibliography)
    show bibliography: set text(10pt, font: font)
    bibliography(
      bibliography-file,
      title: none,
      style: bibliography-style,
    )
  }
}

