#import "/template/utils.typ": attach-report

= Publications and Certificates

// List your papers, then insert each scanned certificate as a full-width image,
// one per page, for example:
//
//   #pagebreak()
//   #image("/content/images/paper-certificate.jpg", width: 100%)

List any papers you published or presented from this project. Then insert scans of the certificates (paper presentation, competitions and so on) as full-width images, one per page. The comment at the top of `content/publications.typ` shows how.

// --- Conference paper: similarity and AI reports (required by AI&DS) ---------------------
// Put the report PDFs in content/reports/ and give each one's path as `file:`. List the
// important pages in `pages:` (the ones your coordinator asked for, e.g. the summary page with
// the percentage). Each page is printed on its own page, without a heading, so the reports do
// not appear in the Contents. A screenshot (.png/.jpg) also works: one attach-report per image.
//
//   #attach-report([Similarity report of the conference paper],
//     file: "/content/reports/paper-similarity.pdf", pages: (1, 2))

#attach-report([Similarity report of the conference paper (first few important pages)])
#attach-report([AI report of the conference paper (first few important pages)])
