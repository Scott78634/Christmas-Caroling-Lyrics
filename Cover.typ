// Cover for the caroling booklet.
// Landscape Letter: the RIGHT half is the front cover, the LEFT half is the back
// cover (blank). Fold in half and wrap it around the lyric pages.
// Print single-sided, in color.

#set page(paper: "us-letter", flipped: true, margin: 0pt)

#let night = rgb("#0f2147")
#let dusk  = rgb("#27407a")
#let gold  = rgb("#f2c14e")
#let snow  = rgb("#f7f4ea")
#let hill1 = rgb("#0a1630")
#let hill2 = rgb("#16284f")

// Panel geometry: half of the sheet, inset so home printers do not clip it.
#let inset = 0.35in
#let pw = 5.5in - 2 * inset
#let ph = 8.5in - 2 * inset

// A four-point star with long rays.
#let star(r) = polygon(
  fill: gold,
  (0pt, -r), (r * 0.09, -r * 0.09), (r * 0.6, 0pt), (r * 0.09, r * 0.09),
  (0pt, r * 1.5), (-r * 0.09, r * 0.09), (-r * 0.6, 0pt), (-r * 0.09, -r * 0.09),
)

#let dot(x, y, d) = place(top + left, dx: x, dy: y, circle(radius: d * 1.6, fill: snow))

#let front = box(width: pw, height: ph, clip: true, radius: 10pt,
  fill: gradient.linear(night, dusk, angle: 90deg))[
  // small stars
  #dot(0.5in, 0.6in, 1.2pt) #dot(1.3in, 1.5in, 0.9pt) #dot(0.9in, 2.6in, 1pt)
  #dot(3.9in, 0.7in, 1pt)   #dot(4.3in, 1.9in, 1.3pt) #dot(3.5in, 2.9in, 0.9pt)
  #dot(0.4in, 3.6in, 0.9pt) #dot(4.4in, 3.5in, 1pt)   #dot(1.9in, 0.45in, 0.9pt)
  #dot(3.1in, 1.5in, 0.8pt) #dot(1.6in, 3.3in, 0.8pt) #dot(4.0in, 4.6in, 0.8pt)
  #dot(0.7in, 4.7in, 1.1pt)

  // the star
  #place(top + center, dy: 1.45in, star(0.9in))

  // hills
  #place(bottom + left, dx: -0.6in, dy: 0.9in, ellipse(width: 4.2in, height: 2.6in, fill: hill2))
  #place(bottom + right, dx: 0.8in, dy: 1.0in, ellipse(width: 4.6in, height: 3.0in, fill: hill2))
  #place(bottom + center, dy: 1.25in, ellipse(width: 6.4in, height: 3.0in, fill: hill1))

  // the little town
  #let house(x, w, h, lit: true) = {
    place(bottom + left, dx: x, dy: -1.62in, rect(width: w, height: h, fill: hill1))
    if lit {
      place(bottom + left, dx: x + w / 2 - 2pt, dy: -1.62in - h * 0.45,
        rect(width: 4pt, height: 5pt, fill: gold))
    }
  }
  #house(1.55in, 0.28in, 0.22in)
  #house(1.85in, 0.22in, 0.34in, lit: false)
  #house(2.09in, 0.34in, 0.26in)
  #house(2.45in, 0.24in, 0.40in)
  #house(2.71in, 0.30in, 0.24in, lit: false)
  #house(3.03in, 0.26in, 0.30in)
  #place(bottom + left, dx: 2.45in, dy: -1.62in - 0.40in,
    polygon(fill: hill1, (0pt, 0pt), (0.12in, -0.2in), (0.24in, 0pt)))

  // title
  #place(top + center, dy: 3.35in)[
    #set align(center)
    #set par(leading: 0.45em)
    #text(font: "Libertinus Serif", size: 44pt, weight: "bold", fill: snow)[Christmas \ Carols]
    #v(0.1em)
    #line(length: 1.6in, stroke: 1pt + gold)
    #v(0.1em)
    #text(font: "Libertinus Serif", size: 15pt, style: "italic", fill: gold)[O come, let us adore Him]
  ]
]

#place(top + left, dx: 5.5in + inset, dy: inset, front)
