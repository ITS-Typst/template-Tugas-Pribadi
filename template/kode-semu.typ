// Figure wrapper untuk kode semu (pseudocode/algoritma). Beda dari
// kode-sumber: tanpa syntax highlight, kotak putih polos, dan nomor
// urut terpisah ("Kode Semu 1", dst).
//
// Penggunaan — raw block TANPA tag bahasa, supaya newline terjaga
// apa adanya:
//   #kode-semu(caption: "Algoritma Pembersihan Teks")[
//     ```
//     1. INPUT: teks mentah
//     2. OUTPUT: teks bersih
//     3. JIKA teks bukan string: UBAH jadi string
//     4. RETURN teks_bersih
//     ```
//   ]

#let kode-semu(caption: "", body) = figure(
  kind: "kode-semu",
  supplement: [Kode Semu],
  caption: caption,
  block(
    fill: white,
    stroke: 0.5pt + luma(160),
    radius: 3pt,
    inset: (x: 12pt, y: 10pt),
    width: 100%,
    align(left, text(font: "Courier New", size: 10pt, body)),
  ),
)
