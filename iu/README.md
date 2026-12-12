# IU Typst template

Requires Typst 0.15.1 or later.

For a submission, use the default A4 layout. The compact and ebook layouts are for reading. Use Arial or install Liberation Sans if Arial is unavailable. The bundled Typst font DejaVu Sans Mono is the last fallback.

Set `paper-title` and `course-name` independently. Existing documents can still supply `subject` as the title. The balanced cover uses IU orange by default. Override it with `accent_color`. Supply `front-matter` for sections such as an abstract and `abbreviations` for the abbreviation list. Pass `appendices` as content with unnumbered headings such as `= Anhang A`. For multiple appendices, include an appendix list before the first appendix.

Use the exported `iu-figure` for captioned figures or tables with a source line. Pass the title through `caption` and the source through `source`, for example `source: [Eigene Darstellung.]`. The template adds the localized prefix. Figure and table lists appear from three captioned items of each kind.

Chapter headings are unnumbered by default. Set `heading-numbering: "1.1"` to show chapter numbers in both the main text and the table of contents.

## Citation review

Use `@smith2023quantum[S. 46]` for a German citation to a specific page. Use the corresponding locator for other source types, such as a paragraph number or timestamp. The bibliography defaults to cited works. For a standalone bibliography exercise, pass `full: true` explicitly when constructing the bibliography.

Run this command from the document directory to review citations without a locator:

```sh
typst eval --input iu-citation-review=true 'query(<iu-citation-warning>).map(it => it.value)' --in main.typ
```

The report lists each flagged citation key and its printed page number. A citation to a work as a whole can omit a locator. The check looks for an absent supplement and leaves review of the supplement's contents to the author.

The bundled CSL style is derived from APA and distributed under CC BY-SA 3.0 as indicated in `iu.csl`.
