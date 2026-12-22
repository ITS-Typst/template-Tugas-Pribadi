// Bukan formalitas kosong — bersama Daftar Pustaka, ini nunjukkin
// tugas ini beneran dikerjakan sendiri, bukan salin keluaran AI.

#import "../template/lib.typ": tanggal-hari-ini, title-case

#let pernyataan-orisinalitas(data) = [
  = Pernyataan Orisinalitas

  Saya yang bertanda tangan di bawah ini menyatakan bahwa jawaban pada
  tugas ini saya kerjakan sendiri berdasarkan pemahaman pribadi, bukan
  hasil menyalin mentah-mentah dari sumber lain maupun keluaran AI
  generatif. Bantuan AI (jika ada) hanya saya gunakan untuk mencari
  referensi atau menjelaskan konsep sumber yang benar-benar dipakai
  dicantumkan pada Daftar Pustaka.

  #v(2em)

  #align(right)[
    #title-case(data.institusi.kota), #data.tanggal \
    #strong[#data.mahasiswa.nama] \
    NRP #data.mahasiswa.nrp
  ]

  // Commit jadi link cuma kalau `repo` diisi (asumsinya public).
  // Kalau kosong, tampil polos sebagai catatan pribadi, bukan bukti.
  #if "commit" in data and data.commit != "" [
    #v(1fr)
    #text(size: 8pt, fill: luma(120))[
      #if "repo" in data and data.repo != "" [
        Dibuat dari commit
        #link(data.repo + "/commit/" + data.commit)[#underline(raw(data.commit))],
        di-compile #tanggal-hari-ini().
      ] else [
        Dibuat dari commit #raw(data.commit) (repo privat/lokal,
        tidak dapat diverifikasi pihak lain), di-compile
        #tanggal-hari-ini().
      ]
    ]
  ]
]
