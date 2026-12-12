// Alias the bibliography element: the `bibliography` parameter below shadows
// the global of the same name, so show/set rules must go through this alias.
#let bib-el = bibliography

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
  // Bibliography content, built in YOUR document so its path stays relative to
  // your file, e.g. `bibliography: bibliography("references.yml")`. The CSL
  // style is supplied by this package (see `bibliography-style`).
  bibliography: none,
  // Bundled IU style by default. Pass a built-in style name, CSL bytes, or set
  // `style` explicitly in your own `bibliography(...)` call to override.
  bibliography-style: "iu.csl",
  date: datetime.today(),
  lang: "de",
  use_iu_required_fonts: true,
  // Change in document modes
  // Add compact mode
  compact_layout: false,
  // Ebook-reader mode: page size matches a 6" PocketBook Verse Pro Color
  // screen (1072x1448 px at 300 dpi) so the PDF displays 1:1 without scaling
  ebook_layout: false,
  // Title page layout: "balanced" (default) or "classic" (legacy top-anchored)
  title_page_layout: "balanced",
  // Accent color for the title page (IU brand orange by default)
  accent_color: rgb("#F18422"),
  // Bundled IU wordmark by default; pass `none` to omit it
  university_logo: image(
    "assets/IU_Internationale_Hochschule_logo.svg",
    height: 3em,
  ),
  body,
) = {
  // Variables used within the document
  let spacer = text(fill: gray)[#h(8pt) | #h(8pt)]

  // Keep the title's last two words on one line so it never ends
  // with a single orphaned word
  let title_text = if type(subject) == str {
    let words = subject.split(" ")
    if words.len() >= 2 {
      words.slice(0, words.len() - 1).join(" ") + "\u{00A0}" + words.last()
    } else { subject }
  } else { subject }

  // Localized labels
  let label_student = if lang == "en" { "Student" } else { "Student" }
  let label_student_number = if lang == "en" { "Student Number" } else {
    "Matrikelnummer"
  }
  let label_course = if lang == "en" { "Course of Study" } else { "Studiengang" }
  let label_tutor = if lang == "en" { "Tutor" } else { "Tutor" }
  let label_date = if lang == "en" { "Date" } else { "Datum" }
  let label_toc = if lang == "en" { "Table of Contents" } else {
    "Inhaltsverzeichnis"
  }
  let label_table_list = if lang == "en" { "List of Tables" } else {
    "Tabellenverzeichnis"
  }
  let label_bibliography = if lang == "en" { "References" } else {
    "Literaturverzeichnis"
  }


  // IU requires Arial; Fira Sans is the metric-compatible fallback
  let (font, fontTitle, fontTitleSubtitle) = if use_iu_required_fonts {
    ("Arial", "Arial", "Arial")
  } else {
    ("Fira Sans", "Fira Sans", "Fira Sans")
  }
  let fontTitleWeight = "bold"

  // Set some metadata for the build process
  // This is used to generate the document title and author
  //

  // Current title style is: 20230325_Mustermann_Max_12345678_Musterkurs01
  [#metadata(if type(date) == datetime {
    date.display("[year][month][day]")
  } else { date }) <date_normalized>]
  [#metadata(author.replace(" ", "_")) <author_normalized>]
  [#metadata(student_number) <student_number>]
  [#metadata(subject_id) <subject_id>]

  /// Appearance of elements
  // Links stay plain: the design guidelines forbid underlining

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

  let page_header = context {
    block(
      width: 100%,
      stroke: (bottom: 0.6pt + gray),
      inset: (bottom: 6pt, left: 2pt),
      grid(
        columns: (75%, 25%),
        align(
          left,
          text(
            size: 8pt,
            fill: gray.darken(50%),
            (
              if type_of_work == none { none } else {
                [*#type_of_work*]
              },
              [#subject],
            )
              .filter(t => t != none)
              .join(spacer),
          ),
        ),
        align(
          right,
          text(size: 8pt, fill: gray.darken(50%), author),
        ),
      ),
    )
  }

  // Footer with the page number centered at the bottom of the page, as the
  // design guidelines require: uppercase Roman numerals for the front matter,
  // Arabic numerals from the start of the main text. The muted size/colour
  // match the header so the number does not compete with the body text.
  let page_footer = context {
    align(
      center,
      text(
        size: 9pt,
        fill: gray.darken(50%),
        weight: "regular",
        counter(page).display(),
      ),
    )
  }

  // Spread the page setup: passing width/height: auto explicitly would
  // auto-size pages to their content, and paper: none is not allowed, so
  // the A4 default must simply not be mentioned in ebook mode
  let page_setup = if ebook_layout {
    arguments(width: 90.8mm, height: 122.7mm, margin: (x: 5mm, y: 7mm))
  } else {
    arguments(paper: "a4", margin: (x: 2cm, y: 2cm))
  }
  set page(
    ..page_setup,
    header: page_header,
    footer: page_footer,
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

  // Headings: left-aligned and bold. Sizes and spacing follow the IU design
  // guidelines (level 1: 16pt, 12pt before and after; levels 2-3: 14pt/11pt,
  // 12pt before and 6pt after). Typst measures block spacing from the line
  // box, so the line height (1em) is added to get the stated clear space.
  show heading: it => {
    let heading_size = if it.level == 1 {
      16pt
    } else if it.level == 2 {
      14pt
    } else {
      11pt
    }
    let heading_below = if it.level == 1 { 1em + 12pt } else { 1em + 6pt }
    block(above: 1em + 12pt, below: heading_below, {
      set par(justify: false)
      text(font: font, weight: "bold", size: heading_size, it.body)
    })
  }

  // Table of contents: entries are evenly spaced
  show outline.entry: it => {
    set block(above: 0.7em)
    set text(weight: "regular")
    it
  }

  //
  // Title Page
  //

  if (not compact_layout) {
    // Hide page number and header on the title page (page I);
    // the header stays hidden for all front matter
    set page(numbering: none, header: none, footer: none)

    // Full university name (required in text form even when the logo is
    // present) and the logo
    grid(
      columns: (1fr, auto),
      align(
        left + horizon,
        text(
          font: fontTitle,
          weight: fontTitleWeight,
          size: 12pt,
          [IU Internationale Hochschule],
        ),
      ),
      align(right, university_logo),
    )

    // Format the date once so both title page layouts agree
    let formatted_date = if type(date) == datetime {
      if lang == "en" {
        date.display("[month repr:long] [day], [year]")
      } else {
        date.display("[day].[month].[year]")
      }
    } else { date }

    // Eyebrow line and title, spanning the full page width
    let eyebrow = block(
      below: 1.5em,
      if type_of_work == none { none } else {
        box(
          fill: accent_color,
          inset: (x: 0.6em, y: 0.28em),
          text(
            font: fontTitleSubtitle,
            size: 12pt,
            weight: fontTitleWeight,
            fill: white,
            tracking: 0.08em,
            upper(type_of_work),
          ),
        )
      },
    )
    let title = text(
      font: fontTitle,
      weight: fontTitleWeight,
      size: 24pt,
      fill: black,
      title_text,
    )

    // Student/tutor/date information as a label-value table
    let info = (
      (label_student, author),
      (label_student_number, student_number),
      (label_course, course_of_study),
      (label_tutor, tutor),
      (label_date, formatted_date),
    ).filter(p => p.at(1) != none)
    let info_table = block(
      stroke: (top: 1pt + accent_color),
      inset: (top: 0.8em),
      grid(
        columns: (auto, 1fr),
        column-gutter: 2em,
        row-gutter: 0.6em,
        ..info
          .map(p => (
            text(size: 10pt, fill: gray.darken(50%), weight: "bold")[*#(
              p.at(0)
            ):*],
            text(size: 11pt, fill: black, p.at(1)),
          ))
          .flatten(),
      ),
    )

    if title_page_layout == "classic" {
      // Legacy layout: everything anchored to the top left
      v(3em)
      block(
        below: 0.8em,
        text(
          font: fontTitleSubtitle,
          size: 12pt,
          fill: gray.darken(50%),
          type_of_work,
        ),
      )
      title
      block(
        inset: (top: 3em),
        text(
          font: fontTitleSubtitle,
          size: 12pt,
          fill: gray.darken(50%),
          [
            *#label_student*: #author \
            *#label_student_number*: #student_number \
            *#label_course:* #course_of_study \
            *#label_tutor*: #tutor \
            *#label_date*: #formatted_date \
          ],
        ),
      )
    } else {
      // Balanced layout: the title block sits about a third of the way down
      // the page and the info table anchors the bottom, so the two gaps
      // around the title read as a deliberate proportion
      v(0.7fr)
      eyebrow
      title
      v(1.3fr)
      info_table
    }

    pagebreak()

    // Front matter after the title page: uppercase Roman numerals starting
    // at II (the title page counts as I but shows no number). The footer must
    // be re-enabled explicitly because the title page turned it off; the
    // header stays hidden for the whole front matter.
    set page(numbering: "I", footer: page_footer)
    counter(page).update(2)

    //
    // Table of Contents
    //

    heading(outlined: false, [#label_toc])
    v(1em)
    outline(title: none, depth: 1)

    // IU requires a list of tables for documents with more than three tables.
    context {
      let table_count = query(figure.where(kind: table))
        .filter(it => it.caption != none)
        .len()
      if table_count > 3 {
        pagebreak()
        heading(outlined: false, [#label_table_list])
        v(1em)
        outline(title: none, target: figure.where(kind: table))
      }
    }

    pagebreak()
  }

  //
  // Main Body
  //

  set page(numbering: "1")
  counter(page).update(1)

  set par(
    leading: 1em, // 1.5 line spacing (Word equivalent for Arial 11pt)
    spacing: 1em + 6pt, // one line height + 6pt spacing after paragraphs
    first-line-indent: 0em,
    justify: true,
  )

  // Code blocks and table cells are set at a single line height
  // (0.47em leading ≈ 1.2 line height at 11pt) instead of 1.5
  let compact_leading = 0.47em

  // Code blocks: single spacing on a light background
  show raw.where(block: true): it => block(
    width: 100%,
    fill: luma(245),
    inset: 0.9em,
    radius: 2pt,
    {
      set par(leading: compact_leading)
      it
    },
  )

  // Footnotes: Arial 10pt, justified
  show footnote.entry: set text(size: 10pt, font: font)
  show footnote.entry: set par(justify: true)

  // Figures: add spacing above and below
  show figure: set block(above: 1.5em, below: 1.5em)

  // Tables: horizontal rules only (no vertical grid), a bold header row,
  // left-aligned cells, single spacing and breathing room above and below
  show table: set table(
    stroke: (x, y) => (
      top: if y == 0 { 0.7pt + gray.darken(40%) },
      bottom: if y == 0 { 0.7pt + gray.darken(40%) } else { 0.4pt + gray },
    ),
    inset: (x: 0.7em, y: 0.45em),
  )
  show table.cell.where(y: 0): set text(weight: "bold")
  show table: set par(leading: compact_leading, justify: false)
  show table: set block(above: 1.5em, below: 1.5em)

  // Block quotes are indented 1.27 cm and enclosed in double quotation marks.
  // The source follows the closing quotation mark in parentheses.
  show quote.where(block: true): it => {
    block(
      width: 100%,
      above: 1.5em,
      below: 1.5em,
      inset: (left: 1.27cm),
    )[
      #set par(justify: true, first-line-indent: 0em)
      "#it.body"
      #if it.attribution != none [
        (#it.attribution)
      ]
    ]
  }

  // Typst's CSL renderer (hayagriva) only drops a period when the buffer
  // already ends in one, so a title ending in "?" or "!" renders as "?." /
  // "!." (e.g. the Tracol entry). CSL cannot test a title's last character,
  // so the cleanup happens here and covers every bibliography in the document.
  show bib-el: it => {
    show regex("[?!]\\."): m => m.text.slice(0, -1)
    it
  }

  body

  if (bibliography != none) {
    // Weak break: content files may already end with their own page break,
    // and a second one would leave a blank page
    if (not compact_layout) { pagebreak(weak: true) }

    heading(label_bibliography)
    // The style comes from this package, so the relative CSL path resolves
    // against the package rather than the caller's document.
    show bib-el: set bib-el(style: bibliography-style, title: none, full: true)
    show bib-el: set text(10pt, font: font)
    // IU Zitierleitfaden 2.3.1: left-aligned, 1.5 line spacing, 1.27 cm
    // hanging indent; default style is iu.csl (APA 7, German/English)
    show bib-el: set par(
      leading: 1em,
      justify: false,
      first-line-indent: 0em,
      hanging-indent: 1.27cm,
    )
    bibliography
  }
}

