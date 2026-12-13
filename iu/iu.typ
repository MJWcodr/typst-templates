// Alias the bibliography element: the `bibliography` parameter below shadows
// the global of the same name, so show/set rules must go through this alias.
#let bib-el = bibliography

#let iu-bibliography-style(lang: "de") = {
  // Typst 0.15 hard-codes CSL hanging indents to 1.5em. Apply IU's
  // 1.27cm indent to the generated entry paragraphs instead.
  let style = read("iu.csl").replace("hanging-indent=\"true\"", "hanging-indent=\"false\"")
  bytes(if lang == "en" {
    style.replace("delimiter-precedes-last=\"never\"", "delimiter-precedes-last=\"contextual\"")
  } else {
    style
  })
}

#let iu-source-cite(key, supplement: none) = {
  // The bundled style emits its outer parentheses as separate text elements.
  // Keep the original citation so it shares the bibliography's disambiguation.
  show text.where(text: "("): none
  show text.where(text: ")"): none
  cite(key, supplement: supplement)
}

// Wrap a figure or table with its source so both stay with the caption.
#let iu-figure(body, caption: none, source: none, kind: auto, ..options) = {
  let kind = if kind != auto { kind } else if body.func() == table { table } else { image }
  figure(
    if source == none { body } else {
      block({
        body
        v(4pt)
        align(left, text(10pt, context {
          let prefix = if text.lang == "en" { "Source" } else { "Quelle" }
          [#prefix: #source]
        }))
      })
    },
    kind: kind,
    caption: caption,
    ..options,
  )
}

#let template(
  // Assignment Metadata
  author: none,
  course_of_study: none,
  student_number: none,
  type_of_work: none,
  subject: none, // Legacy title when paper-title is omitted
  paper-title: none,
  course-name: none,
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
  front-matter: none, // Optional unnumbered sections before the contents
  abbreviations: none, // Optional list after the figure and table lists
  appendices: none, // Optional unnumbered sections after the references
  date: datetime.today(),
  lang: "de",
  heading-numbering: "1.1",
  block-quote-marks: false,
  use_iu_required_fonts: true,
  font-family: auto,
  // Change in document modes
  // Add compact mode
  compact_layout: false,
  // Title page layout: "balanced" (default) or "classic" (legacy top-anchored)
  title_page_layout: "balanced",
  // Accent for the badge and metadata rule on the balanced title page
  accent_color: rgb("#F18422"),
  // Bundled IU wordmark by default; pass `none` to omit it
  university_logo: image(
    "assets/IU_Internationale_Hochschule_logo.svg",
    height: 3em,
  ),
  thesis-options: none, // Supplied by the thesis show rule
  body,
) = {
  let is-thesis = thesis-options != none
  let iu-style = iu-bibliography-style(lang: lang)
  let title = if paper-title == none { subject } else { paper-title }
  let course = if course-name == none and paper-title != none { subject } else { course-name }

  if sys.inputs.at("iu-submission-check", default: "false") == "true" {
    let fields = (
      ("paper-title", title),
      ("author", author),
      ("course_of_study", course_of_study),
      ("student_number", student_number),
      ("type_of_work", type_of_work),
      ("tutor", tutor),
      ("date", date),
    )
    if not is-thesis { fields.push(("course-name", course)) }
    let hints = fields.filter(((_, value)) => value in (none, "", [])).map(
      ((field, _)) => "Set `" + field + "` for the cover.",
    )
    if compact_layout {
      hints.push("Set `compact_layout: false` for the submission layout.")
    }
    if is-thesis {
      hints += thesis-options.hints
    } else if title_page_layout not in ("balanced", "classic") {
      hints.push("Use `title_page_layout: \"balanced\"` or `title_page_layout: \"classic\"`.")
    }
    assert(hints.len() == 0, message: "IU submission check:\n- " + hints.join("\n- "))
  }
  let title-text = title
  if type(title) == str {
    let words = title.split(" ")
    if words.len() >= 2 {
      title-text = words.slice(0, -1).join(" ") + "\u{00a0}" + words.last()
    }
  }

  // Localized labels
  let label_student = "Student"
  let label_student_number = if lang == "en" { "Student Number" } else {
    "Matrikelnummer"
  }
  let label_course = if lang == "en" { "Course of Study" } else { "Studiengang" }
  let label_tutor = "Tutor"
  let label_date = if lang == "en" { "Submission Date" } else { "Abgabedatum" }
  let label_toc = if lang == "en" { "Table of Contents" } else {
    "Inhaltsverzeichnis"
  }
  let label_table_list = if lang == "en" { "List of Tables" } else {
    "Tabellenverzeichnis"
  }
  let label_bibliography = if lang == "en" { "References" } else {
    "Literaturverzeichnis"
  }


  let font = if font-family != auto {
    font-family
  } else if use_iu_required_fonts {
    ("Liberation Sans", "Arial", "DejaVu Sans Mono")
  } else {
    ("Fira Sans", "Liberation Sans", "DejaVu Sans Mono")
  }

  // Set some metadata for the build process
  // This is used to generate the document title and author
  //

  // Current title style is: 20230325_Mustermann_Max_12345678_Musterkurs01
  [#metadata(if type(date) == datetime {
    date.display("[year][month][day]")
  } else { date }) <date_normalized>]
  [#metadata(if author != none { author.replace(" ", "_") }) <author_normalized>]
  [#metadata(student_number) <student_number>]
  [#metadata(subject_id) <subject_id>]

  /// Appearance of elements
  // Links stay plain: the design guidelines forbid underlining

  //
  // Document Metadata
  //
  set document(
    title: (title, type_of_work).filter(value => value != none).join(" - "),
    author: if author == none { () } else { author },
    date: if type(date) == datetime { date } else { auto },
  )

  //
  // Document Settings
  //

  let page_header = block(
    width: 100%,
    stroke: (bottom: 0.6pt + gray),
    inset: (bottom: 6pt, left: 2pt),
    grid(
      columns: (75%, 25%),
      text(8pt, (if type_of_work != none { strong(type_of_work) }, title)
        .filter(value => value != none)
        .join([#h(8pt)|#h(8pt)])),
      align(right, text(8pt, author)),
    ),
  )
  let page_footer = context align(center, text(9pt, counter(page).display()))

  set page(
    paper: "a4",
    margin: (x: 2cm, y: 2cm),
    header: if not is-thesis { page_header },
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

  show heading: set align(left)
  show heading: set par(justify: false)
  show heading: set text(weight: "bold", size: 11pt, bottom-edge: "descender")
  show heading: set block(above: 12pt, below: 6pt)
  // Match the visible gaps from the IU formatting PDF and the LibreOffice
  // DOCX reference. Typst measures block spacing from the text box.
  // TODO: Verify both gaps with the same DOCX exported from Microsoft Word.
  show heading.where(level: 1): set text(size: 16pt)
  show heading.where(level: 1): set block(below: 22pt)
  show heading.where(level: 2): set text(size: 14pt)
  show heading.where(level: 2): set block(below: 15pt)

  show outline: set par(justify: false)
  show outline.entry: set text(weight: "regular")

  let bibliography-uses-iu = (
    bibliography != none
    and bibliography.fields().at("style", default: bibliography-style) in ("iu.csl", iu-style)
  )
  show cite.where(form: "prose", style: auto): it => {
    if bibliography-uses-iu {
      // Match the name separator as a whole text element. An ampersand in a
      // corporate author's name is part of that name's text element.
      show text.where(text: " & "): if lang == "en" { " and " } else { " und " }
      it
    } else {
      it
    }
  }

  // Opt-in diagnostics for typst query. Whole-work citations can omit a locator.
  show cite: it => {
    it
    if (sys.inputs.at("iu-citation-review", default: "false") == "true"
      and it.supplement == none and it.form in ("normal", "prose")) {
      context [
        #metadata((
          citation: str(it.key),
          page: counter(page).display(),
          message: "No locator supplied. Check whether this cites a specific passage.",
        )) <iu-citation-warning>
      ]
    }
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
    if not is-thesis {
      grid(
        columns: (1fr, auto),
        align(
          left + horizon,
          text(
            weight: "bold",
            size: 12pt,
            [IU Internationale Hochschule],
          ),
        ),
        align(right, university_logo),
      )
    }

    // Format the date once so both title page layouts agree
    let formatted_date = if type(date) == datetime {
      if lang == "en" {
        date.display("[month repr:long] [day], [year]")
      } else {
        date.display("[day].[month].[year]")
      }
    } else { date }

    let cover-title = text(24pt, weight: "bold", hyphenate: false, title-text)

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
            text(10pt, weight: "bold")[#(p.at(0)):],
            text(11pt, p.at(1)),
          ))
          .flatten(),
      ),
    )

    if is-thesis {
      set align(center)
      set text(hyphenate: false)
      let label_supervisor = if lang == "en" { "Supervisor" } else { "Betreuende Person" }
      text(16pt, weight: "bold", type_of_work)
      v(1fr)
      thesis-options.university
      linebreak()
      [#label_course: #course_of_study]
      v(1fr)
      text(20pt, weight: "bold", title)
      v(1fr)
      author
      linebreak()
      [#label_student_number: #student_number]
      v(1fr)
      [#label_supervisor: #tutor]
      linebreak()
      [#label_date: #formatted_date]
    } else if title_page_layout == "classic" {
      v(3em)
      if type_of_work != none { block(below: 0.8em, text(12pt, type_of_work)) }
      if course != none { block(text(12pt, course)) }
      cover-title
      block(inset: (top: 3em), text(12pt, info.map(p => [
        *#(p.at(0)):* #(p.at(1))
      ]).join(linebreak())))
    } else {
      v(0.7fr)
      if type_of_work != none {
        block(below: 1.5em, box(
          fill: accent_color,
          inset: (x: 0.6em, y: 0.28em),
          text(12pt, weight: "bold", tracking: 0.08em, upper(type_of_work)),
        ))
      }
      if course != none { block(text(12pt, course)) }
      cover-title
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

    if is-thesis and thesis-options.confidentiality != none {
      let title = if lang == "en" { "Confidentiality Notice" } else { "Sperrvermerk" }
      heading(outlined: false, title)
      thesis-options.confidentiality
      pagebreak(weak: true)
    }

    if not is-thesis and front-matter != none {
      front-matter
      pagebreak(weak: true)
    }

    heading(outlined: false, [#label_toc])
    v(12pt)
    {
      show outline.entry: set text(hyphenate: false)
      show outline.entry.where(level: 1): set text(weight: "bold")
      show outline.entry: it => {
        let prefix = it.prefix()
        let entry = it.body() + h(0.3em) + box(width: 1fr, it.fill) + h(0.3em) + it.page()
        let row = if it.element.numbering == none {
          pad(left: (it.level - 1) * 1.2em, par(hanging-indent: 1em, entry))
        } else {
          it.indented(prefix, entry)
        }
        link(it.element.location(), row)
        v(3pt)
      }
      outline(title: none, depth: 3)
    }

    if is-thesis {
      if front-matter != none {
        pagebreak(weak: true)
        front-matter
      }
      if thesis-options.abstract != none {
        pagebreak(weak: true)
        heading[Abstract]
        set par(leading: 1em, spacing: 1em + 6pt, justify: true)
        thesis-options.abstract
      }
    }

    context {
      for (kind, title) in (
        (image, if lang == "en" { "List of Figures" } else { "Abbildungsverzeichnis" }),
        (table, label_table_list),
      ) {
        let target = figure.where(kind: kind, outlined: true)
        if query(target).filter(it => it.caption != none).len() >= 3 {
          pagebreak(weak: true)
          heading(numbering: none, title)
          outline(title: none, target: target)
        }
      }
    }

    if abbreviations != none {
      pagebreak(weak: true)
      heading(if lang == "en" { "List of Abbreviations" } else { "Abkürzungsverzeichnis" })
      abbreviations
    }

    pagebreak()
  }

  //
  // Main Body
  //

  set page(numbering: "1")
  counter(page).update(1)

  set par(
    leading: 1em, // About 19pt between baselines in Arial 11pt
    spacing: 1em + 6pt,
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

  show figure: set block(above: 1.5em, below: 1.5em)
  show figure: set align(left)
  show figure.caption: set par(justify: false)
  set figure.caption(position: top, separator: [ ])
  show figure.where(kind: table): set figure(supplement: "Tab.")
  show figure.where(kind: image): set figure(supplement: if lang == "en" { "Fig." } else { "Abb." })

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

  show quote.where(block: true): it => block(
    width: 100%,
    inset: (left: 1.27cm),
    {
      set par(justify: true, first-line-indent: 0pt)
      if it.quotes == true or (it.quotes == auto and block-quote-marks) {
        let body = it.body
        if body == [ ] {
          body = []
        } else if body.has("children") {
          let children = body.children
          let first = children.position(child => child != [ ])
          let last = children.rev().position(child => child != [ ])
          body = if first == none { [] } else {
            children.slice(first, children.len() - last).join()
          }
        }
        if lang == "de" { [„#body“] } else { [“#body”] }
      } else {
        it.body
      }
      if it.attribution != none {
        if type(it.attribution) == content and it.attribution.func() == cite {
          [ #it.attribution]
        } else {
          [ (#it.attribution)]
        }
      }
    },
  )

  // Typst's CSL renderer (hayagriva) only drops a period when the buffer
  // already ends in one, so a title ending in "?" or "!" renders as "?." /
  // "!." (e.g. the Tracol entry). CSL cannot test a title's last character,
  // so the cleanup happens here and covers every bibliography in the document.
  show bib-el: it => {
    show regex("[?!]\\."): m => m.text.slice(0, -1)
    if it.style == iu-style {
      show block: entry => par(hanging-indent: 1.27cm, entry.body)
      it
    } else {
      it
    }
  }

  {
    set heading(numbering: heading-numbering)
    body
  }

  if bibliography != none {
    // Weak break: content files may already end with their own page break,
    // and a second one would leave a blank page
    context {
      if bibliography.fields().at("full", default: false) or query(cite).len() > 0 {
        if not compact_layout { pagebreak(weak: true) }
        heading(label_bibliography)
      }
    }
    // The style comes from this package, so the relative CSL path resolves
    // against the package rather than the caller's document.
    let style = if bibliography-style == "iu.csl" { iu-style } else { bibliography-style }
    show bib-el: set bib-el(style: style, title: none, full: false)
    // IU Zitierleitfaden 2.3.1: left-aligned, 1.5 line spacing, 1.27 cm
    // hanging indent; default style is iu.csl (APA 7, German/English)
    show bib-el: set par(
      leading: 1em,
      justify: false,
      first-line-indent: 0em,
    )
    bibliography
  }

  if appendices != none {
    if not compact_layout { pagebreak(weak: true) }
    appendices
  }

  if is-thesis and thesis-options.declaration != none {
    pagebreak(weak: true)
    thesis-options.declaration
  }
}

#let thesis(
  abstract-de: none,
  abstract-en: none,
  keywords-de: (),
  keywords-en: (),
  confidentiality: none,
  declaration: none,
  university-name: none,
  type_of_work: none,
  lang: "de",
  ..options,
  body,
) = {
  let university = if university-name != none { university-name } else if lang == "en" {
    "IU International University of Applied Sciences"
  } else {
    "IU Internationale Hochschule"
  }
  let work = if type_of_work != none { type_of_work } else if lang == "en" {
    "Bachelor’s Thesis"
  } else {
    "Bachelorarbeit"
  }
  let abstracts = (
    ("de", abstract-de, "Schlüsselwörter", keywords-de),
    ("en", abstract-en, "Keywords", keywords-en),
  )
  let hints = ()
  for (language, summary, _, keywords) in abstracts {
    if summary in (none, "", []) {
      hints.push("Provide the thesis abstract in `abstract-" + language + "`.")
    }
    if keywords.len() not in range(3, 8) {
      hints.push("Give three to seven thesis keywords in `keywords-" + language + "`.")
    }
  }
  if declaration in (none, []) {
    hints.push("Add the already-signed IU declaration as an image in `declaration`.")
  }
  let abstract = abstracts.filter(entry => entry.at(1) != none).map(
    ((language, summary, label, keywords)) => {
      set text(lang: language)
      summary
      if keywords.len() > 0 {
        linebreak()
        [*#label:* #keywords.join(", ")]
      }
    },
  ).join(parbreak())
  template(
    lang: lang,
    type_of_work: work,
    ..options,
    thesis-options: (
      university: university,
      abstract: if abstract != [] { abstract },
      confidentiality: confidentiality,
      declaration: declaration,
      hints: hints,
    ),
    body,
  )
}
