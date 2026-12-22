// Entry point. Edit konten lewat data.yaml dan file-file di content/.

#import "template/lib.typ": *
#import "content/00-cover.typ": halaman-cover
#import "content/01-pernyataan-orisinalitas.typ": pernyataan-orisinalitas
#import "content/03-daftar-pustaka.typ": daftar-pustaka

#let data = yaml("data.yaml")

#set document(title: data.tugas, author: data.mahasiswa.nama)

// Lihat content/01-pernyataan-orisinalitas.typ untuk alasannya.
#let pakai-pernyataan-orisinalitas = true

// Matikan kalau tugasnya murni opini/analisis tanpa rujukan —
// supaya tidak muncul judul "Daftar Pustaka" kosong.
#let pakai-daftar-pustaka = true

#show: template.with(data)

#halaman-cover(data)

// Nomor halaman mulai dari 1 di sini, bukan dari sampul.
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#if pakai-pernyataan-orisinalitas {
  pernyataan-orisinalitas(data)
  pagebreak()
}

#include "content/02-jawaban.typ"

#if pakai-daftar-pustaka {
  pagebreak()
  daftar-pustaka()
}
