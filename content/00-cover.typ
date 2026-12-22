// Data dari data.yaml; edit di sini cuma kalau ubah tata letak.
//
// Sampul harus selalu muat 1 halaman. Spasinya pakai v(1fr), yang
// cuma bisa mengecil sampai 0 — kalau konten atas (judul/logo/dosen)
// kepanjangan dan mepet ke halaman 2, kecilkan logo/font judul di
// atas, jangan sentuh blok institusi+tahun di bawah.
#let halaman-cover(data) = {
  set page(paper: "a4", numbering: none)
  set align(center)
  set par(justify: false, first-line-indent: 0pt)
  set text(size: 12pt)

  text(size: 14pt, weight: "bold")[#upper(data.mata-kuliah)]
  linebreak()
  text(size: 14pt, weight: "bold")[#upper(data.tugas)]

  v(1fr)

  image("../assets/brand/Lambang-ITS-1.png", width: 8.5cm)

  v(1fr)

  text(weight: "bold")[Dosen Pengampu:]
  linebreak()
  for (i, d) in data.dosen-pengampu.enumerate() {
    if i > 0 { linebreak() }
    [#d]
  }

  v(1fr)

  text(weight: "bold")[Disusun oleh:]
  linebreak()
  [#data.mahasiswa.nama (#data.mahasiswa.nrp)]

  v(1fr)

  text(weight: "bold")[#data.institusi.departemen]
  linebreak()
  text(weight: "bold")[#data.institusi.fakultas]
  linebreak()
  text(weight: "bold")[#data.institusi.nama]
  linebreak()
  text(weight: "bold")[#data.institusi.kota]
  linebreak()
  text(weight: "bold")[#data.institusi.tahun-ajaran]

  v(1fr)
}
