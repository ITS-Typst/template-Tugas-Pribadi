// Isi utama tugas, edit tiap minggu. Pola: nomor soal -> #jawab[...],
// TANPA baris kosong sebelum #jawab (lihat template/helpers.typ).

#import "../template/lib.typ": *

= Struktur Kontrol dan Perulangan

+ Jelaskan perbedaan antara variabel dan konstanta dalam pemrograman,
  serta berikan masing-masing satu contoh penggunaannya!
  #jawab[
    Variabel adalah lokasi penyimpanan data yang nilainya dapat diubah
    selama program berjalan, sedangkan konstanta adalah lokasi
    penyimpanan yang nilainya ditetapkan sekali di awal dan tidak
    boleh diubah lagi sepanjang eksekusi program. Sebagai contoh,
    variabel cocok dipakai untuk menyimpan nilai `umur` pengguna yang
    bisa bertambah setiap tahun, sedangkan konstanta cocok dipakai
    untuk menyimpan nilai `PHI = 3.14159` yang nilainya tetap di
    seluruh bagian program @contoh_buku_2024.
  ]

+ Sebutkan dan jelaskan secara singkat 3 jenis struktur kontrol
  percabangan (conditional) yang umum digunakan dalam bahasa
  pemrograman!
  #jawab[
    Tiga jenis percabangan yang umum dipakai adalah sebagai berikut.

    #set enum(numbering: "a.")
    + *if* mengeksekusi satu blok kode hanya jika kondisinya
      bernilai benar (true), dan dilewati jika salah.
    + *if-else* menyediakan dua jalur: satu blok dijalankan jika
      kondisi benar, dan blok lain dijalankan jika kondisi salah.
    + *switch-case* memeriksa satu variabel terhadap beberapa
      kemungkinan nilai sekaligus, cocok dipakai saat ada banyak
      pilihan kondisi agar kode lebih rapi dibanding if-else bertingkat.
  ]

+ Buatlah flowchart sederhana untuk program yang menentukan apakah
  sebuah bilangan bulat termasuk genap atau ganjil, lalu lampirkan
  gambar flowchart tersebut di bawah ini!
  #jawab[
    Berikut flowchart yang menggambarkan alur program untuk
    menentukan apakah suatu bilangan genap atau ganjil:

    // Ganti dengan flowchart/screenshot sendiri (taruh di assets/figures/).
    #figure(
      image("../assets/figures/contoh-flowchart.png", width: 6cm),
      caption: [Flowchart program penentu bilangan genap/ganjil],
    )
  ]

+ Tuliskan kode program sederhana (bahasa bebas) untuk menghitung
  faktorial dari sebuah bilangan menggunakan perulangan (loop),
  kemudian jelaskan secara singkat cara kerjanya!
  #jawab[
    #kode-sumber(caption: [Fungsi faktorial menggunakan perulangan])[
    ```python
    def faktorial(n):
        hasil = 1
        for i in range(1, n + 1):
            hasil *= i
        return hasil

    print(faktorial(5))  # keluaran: 120
    ```
    ]

    Program di atas menghitung faktorial dari bilangan `n`
    menggunakan perulangan `for` yang berjalan dari 1 sampai `n`.
    Pada setiap iterasi, nilai `hasil` dikalikan dengan nilai `i`
    saat itu, sehingga setelah perulangan selesai, `hasil` menyimpan
    hasil perkalian seluruh bilangan dari 1 hingga `n`
    @contoh_dokumentasi_2024.
  ]
