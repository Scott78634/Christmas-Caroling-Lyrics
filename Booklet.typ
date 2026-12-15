// Booklet imposition: puts the half-Letter lyric pages two-up on landscape
// Letter in saddle-stitch order. Needs Typst 0.14 or newer (it places PDF
// pages as images). Compile "Christmas Caroling Lyrics.typ" first.
//
//   typst compile "Christmas Caroling Lyrics.typ"
//   typst compile Booklet.typ "Christmas Caroling Lyrics.booklet.pdf"
//
// Print double-sided, flip on SHORT edge, black and white.
// With an older Typst, bookletimposer does the same job (use -f Letter).

#let src = "Christmas Caroling Lyrics.pdf"
#let pages = 16 // page count of the lyrics PDF; update if it changes
#let n = calc.ceil(pages / 4) * 4 // padded with blanks to fill whole sheets
#let pg(k) = if k <= pages { image(src, page: k, width: 5.5in) }

#set page(paper: "us-letter", flipped: true, margin: 0pt)

#for i in range(calc.div-euclid(n, 2)) {
  if i > 0 { pagebreak() }
  // Front sides put the higher page on the left; back sides the lower.
  let (l, r) = if calc.even(i) { (n - i, i + 1) } else { (i + 1, n - i) }
  grid(columns: (5.5in, 5.5in), rows: 8.5in,
    pg(l), pg(r))
}
