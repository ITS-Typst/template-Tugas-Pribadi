![Hero](assets/brand/readme-hero.webp)

<div align="center">
  <h1>Template Tugas Pribadi</h1>

  <p>
    <img src="https://img.shields.io/badge/license-MIT-blue" alt="License MIT">
    <img src="https://img.shields.io/badge/built%20with-Typst-239dad" alt="Built with Typst">
    <img src="https://img.shields.io/badge/typst-%E2%89%A50.13-blueviolet" alt="Typst ≥ 0.13">
    <img src="https://img.shields.io/badge/institusi-ITS-0067AB" alt="ITS">
  </p>

  <p>Template <a href="https://typst.app">Typst</a> ringan untuk tugas mingguan/pribadi — cover, pernyataan orisinalitas, jawaban, daftar pustaka.</p>
</div>

> Ini bukan template resmi dari institusi manapun. Dibuat dan dikelola independen oleh penulis/developer — dan siapa pun yang ikut contribute di repo ini — sebagaimana template-template tidak resmi lain yang umum dipakai mahasiswa.

## Prasyarat

- **Typst** ≥ 0.13 — [typst.app/docs](https://typst.app/docs), atau instal via:
  ```bash
  # Windows
  winget install --id Typst.Typst

  # macOS / Linux
  brew install typst
  ```
- **VSCode** (opsional) — instal ekstensi [Tinymist Typst](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) untuk preview real-time (sudah direkomendasikan otomatis lewat `.vscode/extensions.json`).

## Struktur Proyek

```
.
├── main.typ                           # Entry point, atur bagian mana yang disertakan
├── data.yaml                          # Isi data kamu di sini
├── daftar-pustaka.bib                 # Sumber referensi (BibTeX)
├── template/
│   ├── template.typ                   # Page setup & tipografi
│   ├── helpers.typ                    # jawab(), title-case(), tanggal-hari-ini()
│   ├── kode-sumber.typ                # Figure kode dengan syntax highlight
│   ├── kode-semu.typ                  # Figure pseudocode
│   └── lib.typ                        # Barrel import
├── content/
│   ├── 00-cover.typ
│   ├── 01-pernyataan-orisinalitas.typ
│   ├── 02-jawaban.typ                 # Edit ini tiap minggu
│   └── 03-daftar-pustaka.typ
└── assets/
    ├── brand/                         # Logo ITS
    └── figures/                       # Gambar/screenshot jawaban
```

## Cara Pakai

### 1. Isi Metadata (`data.yaml`)

```yaml
mata-kuliah: "NAMA MATA KULIAH"
tugas: "JUDUL/TOPIK TUGAS"

dosen-pengampu:
  - "Nama Dosen Pengampu, Gelar"

mahasiswa:
  nama: "Nama Lengkap"
  nrp: "5025XXXXXX"

institusi:
  departemen: "DEPARTEMEN TEKNIK INFORMATIKA"
  fakultas: "FAKULTAS TEKNOLOGI ELEKTRO DAN INFORMATIKA CERDAS"
  nama: "INSTITUT TEKNOLOGI SEPULUH NOPEMBER"
  kota: "SURABAYA"
  tahun-ajaran: "2025/2026"

tanggal: "22 Desember 2026"   # isi manual pas tugas benar-benar selesai
commit: ""                    # opsional, lihat bagian Pernyataan Orisinalitas
repo: ""                      # opsional, isi HANYA kalau repo-nya public
```

### 2. Tulis Jawaban

Edit `content/02-jawaban.typ`. Pola tiap soal:

```typst
+ Tulis ulang soal di sini.
  #jawab[
    Isi jawaban di sini.
  ]
```

Baris kosong sebelum `#jawab[` **sengaja dihindari** — supaya soal, label "Jawab:", dan isi jawaban nempel jadi satu alur baris biasa, bukan berjarak seperti antar-paragraf.

Gambar (flowchart, screenshot, dsb) ditaruh di `assets/figures/`, lalu disisipkan pakai `figure(image(...), caption: [...])` — lihat contoh soal 3 di `content/02-jawaban.typ`.

### 3. Compile

```bash
# Compile sekali -> main.pdf
typst compile main.typ

# Watch mode — auto-compile tiap file disimpan (kalau tidak pakai VSCode+Tinymist)
typst watch main.typ
```

## Helper Functions

| Fungsi | Kegunaan |
|---|---|
| `#jawab[...]` | Label "Jawab:" + isi jawaban, dengan jarak yang benar ke soal berikutnya |
| `#kode-sumber(caption: [...])[...]` | Blok kode sumber dengan syntax highlight, bernomor otomatis |
| `#kode-semu(caption: [...])[...]` | Blok pseudocode/algoritma, bernomor terpisah dari kode sumber |
| `#title-case(s)` | Ubah teks full-caps jadi Title Case (dipakai untuk nama kota di tengah kalimat) |
| `#tanggal-hari-ini()` | Tanggal hari ini dalam Bahasa Indonesia, mis. "22 Desember 2026" |

Semua sudah di-import otomatis lewat `#import "../template/lib.typ": *` di `content/02-jawaban.typ`.

## Bagian Opsional

Diatur lewat dua variabel di `main.typ`:

| Variabel | Default | Kapan diubah |
|---|---|---|
| `pakai-pernyataan-orisinalitas` | `true` | Matikan kalau dosen tidak memintanya |
| `pakai-daftar-pustaka` | `true` | Matikan kalau tugasnya murni opini/analisis tanpa rujukan |

Daftar Isi, Kata Pengantar, dan Abstrak sengaja tidak disertakan karena umumnya tidak dipakai untuk tugas mingguan biasa.

### Jejak commit git (opsional)

Field `commit` dan `repo` di `data.yaml` menampilkan baris kecil di halaman Pernyataan Orisinalitas sebagai jejak progres:

- `repo` diisi (dan **public**) → commit jadi link yang bisa diklik dan diverifikasi.
- `repo` kosong → commit tetap tampil, tapi sebagai catatan pribadi saja (repo private/lokal tidak bisa diverifikasi orang lain).
- Keduanya kosong → baris ini tidak muncul sama sekali.

## Cara Tambah Soal Baru

```typst
+ Soal berikutnya di sini.
  #jawab[
    Jawabannya di sini.
  ]
```

Tambahkan langsung di `content/02-jawaban.typ`, mengikuti pola yang sama persis seperti soal-soal sebelumnya.

## Sistematika Dokumen

| Bagian | Penomoran |
|---|---|
| Cover | — (tanpa nomor) |
| Pernyataan Orisinalitas, Jawaban, Daftar Pustaka | Arab (1, 2, 3…) |

Footer tiap halaman menampilkan `NRP — Nama` di kiri dan nomor halaman di kanan.

## Lisensi

Dirilis di bawah lisensi **MIT** — lihat [LICENSE](LICENSE). Bebas dipakai, diubah, dan disesuaikan.
