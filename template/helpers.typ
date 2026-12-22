// Helper kecil yang dipakai berulang di halaman jawaban.

// Label "Jawab:" tebal + isi jawaban. Panggil langsung setelah teks
// soal TANPA baris kosong, supaya soal->Jawab->jawaban nempel satu
// alur; jarak ke soal berikutnya dikasih lewat v(1.2em) di akhir.
#let jawab(body) = {
  linebreak()
  strong[Jawab:]
  linebreak()
  body
  v(1.2em)
}

// Ubah teks full-caps jadi Title Case, mis. "SURABAYA" -> "Surabaya".
// Dipakai di tempat yang butuh nama kota/institusi di tengah kalimat
// biasa (bukan di blok institusi cover yang memang sengaja full-caps).
#let title-case(s) = {
  s.split(" ").map(w => upper(w.at(0)) + lower(w.slice(1))).join(" ")
}

// Tanggal hari ini dalam Bahasa Indonesia, mis. "22 Desember 2026".
// Typst tidak otomatis melokalkan nama bulan, jadi dipetakan manual.
#let bulan-id = (
  "Januari", "Februari", "Maret", "April", "Mei", "Juni",
  "Juli", "Agustus", "September", "Oktober", "November", "Desember",
)
#let tanggal-hari-ini() = {
  let d = datetime.today()
  [#d.day() #bulan-id.at(d.month() - 1) #d.year()]
}
