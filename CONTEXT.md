# CONTEXT.md — template-Tugas-Pribadi

> Baseline context untuk AI/agent yang bekerja di folder ini. README.md untuk manusia (cara pakai); file ini untuk AI — peta struktur dan aturan edit, supaya tidak perlu menebak ulang tiap sesi.

## 1. Apa ini

Template [Typst](https://typst.app) ringan untuk tugas kuliah mingguan/pribadi — **bukan** template Tugas Akhir/skripsi. Satu orang, satu bahasa (Indonesia), tanpa kata pengantar/abstrak/daftar isi (sengaja dihilangkan, lihat README). Bukan template resmi institusi; independen, dikelola penulis/kontributor repo.

## 2. Aturan paling penting

1. **`data.yaml` satu-satunya sumber data identitas** — mata kuliah, dosen, mahasiswa, institusi, tanggal, commit, repo. Jangan hardcode di `content/*.typ`.
2. **Isi jawaban cuma di `content/02-jawaban.typ`.** File lain (`00-cover.typ`, `01-pernyataan-orisinalitas.typ`, `03-daftar-pustaka.typ`, seluruh `template/`) adalah mesin — jangan diubah kecuali diminta eksplisit.
3. Pola soal: `+ teks soal` LANGSUNG diikuti `#jawab[...]` **tanpa baris kosong** di antaranya. Baris kosong di situ akan merusak spacing (lihat komentar di `template/helpers.typ`).
4. Sampul (`content/00-cover.typ`) harus selalu muat 1 halaman. Spasinya pakai `v(1fr)` — kalau konten atas (judul/logo/dosen) bertambah panjang dan mulai mepet ke halaman 2, kecilkan logo/font judul, **jangan** sentuh blok institusi+tahun di bawah.
5. Field `repo` di `data.yaml` **hanya diisi kalau repo-nya public** — kalau private/lokal, kosongkan. Lihat §5.
6. `pakai-pernyataan-orisinalitas` dan `pakai-daftar-pustaka` di `main.typ` default `true`; `pakai-daftar-pustaka` boleh `false` kalau tugasnya murni opini tanpa rujukan.

## 3. Struktur direktori beranotasi

```
main.typ                              orchestrator — atur toggle & urutan include
data.yaml                             satu-satunya sumber metadata
daftar-pustaka.bib                    sumber sitasi BibTeX, dikutip via @key

content/
  00-cover.typ                        mesin — sampul, dari data.yaml
  01-pernyataan-orisinalitas.typ      mesin — deklarasi + tanda tangan + jejak commit opsional
  02-jawaban.typ                      EDIT INI TIAP MINGGU — soal & jawaban
  03-daftar-pustaka.typ               mesin — wrapper bibliography()

template/                             mesin — jangan diubah tanpa diminta
  template.typ                        page setup, tipografi, heading style, footer NRP—Nama
  helpers.typ                         jawab(), title-case(), tanggal-hari-ini()
  kode-sumber.typ, kode-semu.typ      figure wrapper kode asli vs pseudocode
  lib.typ                             barrel import

assets/brand/                         logo ITS, hero README
assets/figures/                       gambar/screenshot buat jawaban (student-supplied)
```

## 4. Hal yang sering diminta

- **Tambah soal baru**: ikuti pola persis di §2.3, taruh di `content/02-jawaban.typ`.
- **Ganti gambar jawaban**: taruh file di `assets/figures/`, pakai `figure(image(...), caption: [...])`.
- **Kode sumber vs pseudocode**: `#kode-sumber(...)` untuk kode asli (syntax highlight), `#kode-semu(...)` untuk algoritma/pseudocode (plain, nomor terpisah).
- **Margin/spasi/font**: semua di `template/template.typ`, satu tempat.

## 5. Jejak commit git (fitur provenance, bukan keamanan)

`commit` + `repo` di `data.yaml` menampilkan baris kecil di halaman Pernyataan Orisinalitas. Ini **bukan** tanda tangan digital/TTE — cuma jejak progres bertahap, dan hanya benar-benar bisa diverifikasi pihak lain kalau `repo` public (jadi link yang bisa diklik). Repo private/lokal → tetap tampil tapi dibingkai sebagai catatan pribadi, bukan bukti. Jangan isi `repo` dengan URL private.
