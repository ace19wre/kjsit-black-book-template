#import "/template/utils.typ": attach-report

// --- Black book: similarity and AI reports (required by AI&DS) ---------------------------
// These come last, after Publications and Certificates, because they check the whole book.
// Put the report PDFs in content/reports/ and give each one's path as `file:`. List the
// important pages in `pages:` (the ones your coordinator asked for, e.g. the summary page with
// the percentage). Each page is printed on its own page, without a heading, so the reports do
// not appear in the Contents. A screenshot (.png/.jpg) also works: one attach-report per image.
//
//   #attach-report([Similarity report of the black book],
//     file: "/content/reports/black-book-similarity.pdf", pages: (1, 2))

#attach-report([Similarity report of the black book (first few important pages)])
#attach-report([AI report of the black book (first few important pages)])
