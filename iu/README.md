# IU Typst template

Requires Typst 0.15.1 or later.

For a submission, use the default A4 layout. The compact A4 layout is for reading. The default font is Liberation Sans. Set `font-family: "Arial"` to use Arial when its regular, bold, italic, and bold italic faces are installed.

Set `course-name` to the course name. If you omit `title`, the template uses `course-name` as the title. Set `subtitle` to add a line below the title on the cover and include it in the PDF title metadata.

Documents pin the template version in their imports, for example `@local/iu-template:0.2.0`. When upgrading to 0.2.0, use `title` in place of `paper-title`. Move `subject` to `course-name` if it names the course, or to `title` if it names the paper.

The balanced cover uses IU orange by default. Override it with `accent_color`. Supply `front-matter` for sections such as an abstract and `abbreviations` for the abbreviation list. Pass `appendices` as content with unnumbered headings such as `= Anhang A`. For multiple appendices, include an appendix list before the first appendix.

Use the exported `iu-figure` for captioned figures or tables with a source line. Pass the title through `caption` and the source through `source`, for example `source: [Eigene Darstellung.]`. The template adds the localized prefix. With the bundled citation style, use `source: [Eigene Darstellung in Anlehnung an #iu-source-cite(<smith2023quantum>, supplement: [S. 46]).]` for an adapted figure. Figure and table lists appear from three captioned items of each kind.

Body chapters are numbered by default (`1`, `1.1`, `1.1.1`), including in the workbook starter. The table of contents uses dotted leaders and indented subsections. Only first-level entries are bold. Set `heading-numbering: none` for documents that use unnumbered headings, for example when a course requires the task numbers as part of the heading text.

Set `hanging-heading-numbers: true` to place numbers 1.27 cm left of the heading text, which stays aligned with the body text. This reproduces the hanging-number layout used in some IU task sheets. It is opt-in because the general design guide requires exactly 2 cm page margins but does not explicitly define outdented heading numbers; follow course-specific instructions or confirm this variation with your tutor before submission. Unnumbered headings and table-of-contents entries are unchanged.

Set `block-quote-marks: true` if your instructor requires visible quotation marks around block quotes. For one block, use `quote(block: true, quotes: true)`. The source stays outside the quotation marks.

## Advanced Workbook

[The workbook starter](template/main.typ) has six task sections with fictional prompts and sources. The IU workbook guide allows one A4 page of answer text per task, with a tolerance of ±10%. Use the course task sheet and myCampus instructions for your submission, including the electronic affidavit. Name the PDF `YYYYMMDD_LastName_FirstName_MatriculationNumber_CourseCode.pdf`.

If a task calls for its own bibliography, use a separate reference file or inline references with distinct keys. Pass `style: iu-bibliography-style(lang: "de"), title: none, full: true` to that bibliography, and use `lang: "en"` for English.

## Thesis

Import `thesis` in place of `template` and use `#show: thesis.with(...)`. [The thesis example](example_thesis.typ) uses fictional content and can be compiled with `typst compile iu/example_thesis.typ` from the repository root.

- Use the exact registered title in `title`, your degree programme in `course_of_study`, and the supervisor’s name and academic title in `tutor`. Set `type_of_work` for the degree and `university-name` if your programme uses a different university designation. The default cover follows the layout of Annex A and omits the course name.
- Set `abstract-de`, `abstract-en`, `keywords-de`, and `keywords-en`. The two summaries and their keyword lists share one section. Aim for about 200 words per language, three to seven keywords, and one page total as specified in §5.1. Use `front-matter` for optional pages such as acknowledgements. These follow the contents, as illustrated in Annex B. If needed, `confidentiality` inserts an optional notice immediately after the cover.
- Thesis body headings are numbered by default and first-level entries in the contents are bold. The cover counts as page I without showing its number. The front matter uses Roman numerals and Arabic numbering starts at the main text and continues through the end.
- Put the signed usage-rights form in `appendices` and add the signed IU confidentiality agreement there if writing with a company. Pass the already-signed Annex C declaration as `declaration: image("eidesstattliche-erklaerung.png", height: 24cm)`. It appears on a separate final page after the appendices. These forms come from the Thesis-Handbuch or myCampus.
- Check the body page count for your degree against §5.1 of the Thesis-Handbuch dated 1 October 2026. Name the submission file using `YYYYMMDD_LastName_FirstName_MatriculationNumber_ThesisType`, for example `20270511_Beispiel_Jane_00000000_Bachelorarbeit.pdf`.

## Citation review

When moving a document from an older local copy that uses `bibliography-file: "bibliography.yml"`, pass `bibliography: bibliography("bibliography.yml")` from the document instead. This resolves the file relative to the document.

Use `@smith2023quantum[S. 46]` for a German citation to a specific page. Use the corresponding locator for other source types, such as a paragraph number or timestamp. The bibliography defaults to cited works. For a standalone bibliography exercise, pass `full: true` explicitly when constructing the bibliography.

Use `#cite(<smith2023quantum>, form: "prose", supplement: [S. 46])` to put the authors in the sentence. When citing same-author, same-year works, check the year suffixes. Typst 0.15.1 can omit these if narrative and parenthetical forms are mixed. Use the parenthetical form throughout for those works.

Run this command from the document directory to review citations without a locator:

```sh
typst eval --input iu-citation-review=true 'query(<iu-citation-warning>).map(it => it.value)' --in main.typ
```

The report lists each flagged citation key and its printed page number. A citation to a work as a whole can omit a locator. The check looks for an absent supplement and leaves review of the supplement's contents to the author.

The bundled CSL style is derived from APA and distributed under CC BY-SA 3.0 as indicated in `iu.csl`.

## Legal citations

Import `iu-law` and `iu-case-cite` alongside `template` from `@local/iu-template:0.2.0`, or from `iu.typ` when working directly with the template source. Both functions produce in-text citations without bibliography entries. Include official abbreviations such as `BGB` and `BAG` in the template's `abbreviations` list. [IU Allgemeiner Zitierleitfaden § 2.4.2 (1 October 2025)](https://res.cloudinary.com/iugroup/image/upload/v1764593394/Zitierleitfaden-IU_yl1quy.pdf#page=40)

```typst
#import "@local/iu-template:0.2.0": iu-law, iu-case-cite

#iu-law("BGB", 433, abs: 1, satz: 1)                   // § 433 Abs. 1 S. 1 BGB
#iu-law("BGB", "312g", abs: 2, satz: 1, nr: 1)         // § 312g Abs. 2 S. 1 Nr. 1 BGB
#iu-law("GG", 5, article: true, abs: 1, satz: 1)       // Art. 5 Abs. 1 S. 1 GG
#iu-law("HGB", (48, 50))                              // §§ 48, 50 HGB
#iu-law("BGB", 433, through: 435)                      // §§ 433–435 BGB
#iu-law("AktG", 127, version: 1937)                    // § 127 AktG idF v. 1937
```

Pass provision numbers as integers or strings. Use `uabs`, `hs`, `buchst`, `lit`, `alt` and `fall` for more specific locators. Omit `version` when citing the current text. On first mention, you can pass the full name and abbreviation, such as `"Handelsgesetzbuch (HGB)"`.

For a court decision, pass the decision date as a Typst `datetime`. Supply `year` and `page` for a journal or `rn` for a database. Use `record` for a database reference number such as `"2018, 33732"` in BeckRS. Choose one source for each citation.

```typst
#let decision-date = datetime(year: 2022, month: 9, day: 13)
#iu-case-cite("BAG", decision-date, "1 ABR 22/21", "NZA", year: 2022, page: 1616)
#iu-case-cite("BAG", decision-date, "1 ABR 22/21", "Open Legal Data", rn: 43)
```

## Check before submission

Run `typst compile --input iu-submission-check=true main.typ` to check the cover fields and submission layout. For a thesis, this also checks for both abstracts, three to seven keywords per language, and a declaration. Typst lists the fields to fix and stops the check build if any are missing. Ordinary draft builds can still compile. The check verifies the inputs and keyword counts. Review the abstract length and the declaration signature yourself.
