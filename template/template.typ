// Page setup & tipografi dasar untuk halaman jawaban.

#let template(data, body) = {
  set page(
    paper: "a4",
    margin: 2.5cm,
    numbering: "1",
    footer: context {
      let fmt = here().page-numbering()
      if fmt != none {
        grid(
          columns: (1fr, auto),
          text(size: 9pt)[#data.mahasiswa.nrp - #data.mahasiswa.nama],
          align(right, counter(page).display(fmt)),
        )
      }
    },
  )

  set text(
    font: "Times New Roman",
    size: 12pt,
    lang: "id",
    hyphenate: false,
  )

  set par(
    justify: true,
    leading: 1.1em, // ≈ spasi 1.5 ala Word di 12pt
    spacing: 1.2em,
    first-line-indent: 0pt,
  )

  set enum(indent: 0.8cm, body-indent: 0.5em)
  set list(indent: 0.8cm, body-indent: 0.5em)

  set heading(numbering: none)

  // Judul tugas, mis. "Tugas Minggu 1" — rata tengah, tebal.
  show heading.where(level: 1): it => {
    align(center,
      block(above: 0pt, below: 1em, text(size: 13pt, weight: "bold")[#it.body]),
    )
  }

  // Sub-judul opsional di dalam halaman jawaban.
  show heading.where(level: 2): it => {
    block(above: 1em, below: 0.6em, text(size: 12pt, weight: "bold")[#it.body])
  }

  body
}
