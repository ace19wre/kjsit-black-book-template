// Shared helpers used by the template files.

#let gold-shine = gradient.linear(
  rgb("#AA771C"),
  rgb("#FFD700"),
  rgb("#FFF2A1"),
  rgb("#D4AF37"),
  angle: 45deg,
)

#let academic-year(start-month: 7) = {
  let today = datetime.today()
  let start-year = if today.month() >= start-month { today.year() } else { today.year() - 1 }
  let end-year-short = str(start-year + 1).slice(2)
  str(start-year) + "-" + end-year-short
}

// Helper function to format names with commas and an Oxford 'and'
#let format-student-names(students) = {
  let names = students.map(student => student.at(0))
  if names.len() == 0 { "" }
  else if names.len() == 1 { names.at(0) }
  else if names.len() == 2 { names.join(" and ") }
  else {
    names.slice(0, -1).join(", ") + ", and " + names.last()
  }
}

#let blank-page = align(center+horizon)[#text(fill: gray)[_This page is intentionally left blank_]]

// Attach pages of a similarity (plagiarism) or AI-detection report, one report page per book page.
// The pages get no heading and no running header, so they never appear in the Contents or the
// List of Figures; the book's page numbering simply continues.
//   what:  describes the report; shown only on the placeholder page while `file` is none
//   file:  a PDF ("/content/reports/x.pdf", pick pages with `pages`) or one image (.png/.jpg)
//   pages: page numbers of the PDF to attach, e.g. (1, 2, 3)
#let attach-report(what, file: none, pages: (1,)) = {
  let is-pdf = file != none and lower(file).ends-with(".pdf")
  for p in (if is-pdf { pages } else { (1,) }) {
    page(header: none, align(center + horizon, if file == none {
      rect(width: 100%, height: 100%, stroke: (paint: gray, dash: "dashed"), inset: 2em,
        align(center + horizon, par(justify: false, text(fill: gray)[
          #text(size: 14pt, weight: "bold")[#what] \
          Placeholder: give this report's `file:` (see "Similarity and AI reports" in README.md).
        ])))
    } else if is-pdf {
      image(file, page: p, width: 100%, height: 100%, fit: "contain")
    } else {
      image(file, width: 100%, height: 100%, fit: "contain")
    }))
  }
}
