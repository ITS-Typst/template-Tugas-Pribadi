// Edit daftar-pustaka.bib untuk menambah referensi, lalu kutip di
// jawaban pakai @key (contoh di content/02-jawaban.typ). Isi beneran,
// bukan formalitas kosong — ini poin pembeda paham materi vs salin AI.

#let daftar-pustaka() = bibliography(
  "../daftar-pustaka.bib",
  title: [Daftar Pustaka],
  style: "ieee",
)
