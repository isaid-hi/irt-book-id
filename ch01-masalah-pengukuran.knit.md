# Masalah yang Tak Dibicarakan {#sec-masalah-pengukuran}



Tahun 1917. Amerika Serikat baru saja memasuki Perang Dunia I, dan Angkatan Darat menghadapi masalah yang belum pernah dihadapi militer mana pun dalam skala sebesar ini: bagaimana menyortir 1,75 juta rekrutan ke dalam pekerjaan yang tepat? Siapa yang dikirim ke sekolah perwira? Siapa yang mengoperasikan artileri? Siapa yang menggali parit?

Robert Yerkes, saat itu presiden American Psychological Association, punya usulan. Psikologi telah mengembangkan tes kemampuan mental selama dua dekade, mengikuti karya antropometri awal Francis Galton dan skala kecerdasan praktis Alfred Binet untuk anak-anak sekolah Prancis. Yerkes percaya alat-alat ini bisa diadaptasi untuk mengklasifikasikan prajurit.

Selama delapan belas bulan, Army Alpha (untuk rekrutan yang melek huruf) dan Army Beta (untuk rekrutan yang buta huruf) dikembangkan, diadministrasikan kepada 1,75 juta pria, dan digunakan untuk membuat keputusan klasifikasi. Ini adalah program pengujian psikologis massal pertama dalam sejarah.

Secara operasional, program itu berhasil. Prajurit tersortir. Angkatan Darat berfungsi.

Tapi inilah pertanyaan yang tidak ada yang tanyakan saat itu: **apa sebenarnya arti skor 72?**

## Classical Test Theory: Kerangka Elegan dengan Retakan Tersembunyi {#sec-ctt}

Kerangka pengukuran dominan di awal abad ke-20 — dan masih kerangka yang paling banyak diajarkan hingga hari ini — adalah Classical Test Theory (CTT), yang diformalkan sebagian besar oleh Charles Spearman dan kemudian disistematisasi oleh Gulliksen (1950) dalam risalahnya *Theory of Mental Tests*.

Fondasinya adalah satu persamaan:

$$X = T + E$$

**Formal:** Skor teramati $X$ sama dengan skor sejati $T$ ditambah kesalahan pengukuran $E$.

**Biasa:** Skor yang didapat seseorang pada tes punya dua bagian: kemampuan sebenarnya yang mendasari (yang tidak pernah bisa kita amati langsung), dan kebisingan acak dari semua hal yang salah hari itu — soal yang membingungkan, sakit kepala, tebakan beruntung.

Dari dekomposisi sederhana ini, sebuah bangunan besar mengikuti. Reliabilitas: rasio varians skor sejati terhadap varians skor teramati. Validitas: korelasi antara skor dan beberapa kriteria. Analisis soal: persentase yang menjawab benar setiap soal, korelasi soal-total.

Ini kerangka yang produktif. Karya Spearman tentang reliabilitas, paper Cronbach tahun 1951 yang memperkenalkan koefisien alpha, dan pengembangan teori validitas berikutnya oleh Lee Cronbach dan Paul Meehl — semua ini adalah kontribusi nyata bagi ilmu pengukuran.

Tapi kerangka ini punya retakan di fondasinya yang semakin lebar semakin dekat kamu melihatnya.

## Masalah Ketergantungan Sampel {#sec-ketergantungan-sampel}

Bayangkan sebuah soal tes: "Apa ibu kota Prancis?"

Kamu mengadministrasikan soal ini ke sekelompok siswa geografi. 95% menjawab benar. Kamu mencatat tingkat kesulitan soal sebagai 0,95 — yaitu, *p-value* (proporsi benar) sebesar 0,95 dalam terminologi CTT.

Sekarang administrasikan soal yang sama kepada sampel acak anak-anak berusia lima tahun. Mungkin hanya 5% yang menjawab benar. P-value sekarang menjadi 0,05.

Soalnya tidak berubah. Paris tetap ibu kota Prancis. Tapi "kesulitannya" telah bergeser dari 0,95 ke 0,05 tergantung sepenuhnya pada siapa yang kebetulan mengikuti tes.

Inilah masalah ketergantungan sampel, dan ia meresap di setiap statistik CTT. Kesulitan soal (p-value) bergantung pada sampel. Diskriminasi soal (korelasi point-biserial) bergantung pada distribusi kemampuan sampel — ia mengembang ketika sampel heterogen dan menyusut ketika semua orang serupa. Bahkan koefisien alpha Cronbach, indeks reliabilitas yang paling banyak dilaporkan dalam psikologi, bukan merupakan properti tes semata. Alpha naik ketika sampel mencakup rentang kemampuan yang lebih luas dan turun ketika semua orang serupa.

Masalah sebaliknya sama seriusnya. Dalam CTT, skor seseorang bergantung sepenuhnya pada soal-soal tertentu yang mereka hadapi. Beri dua kandidat dengan kemampuan yang sama tapi satu tes sulit dan satu tes mudah, dan skor mereka tidak sebanding. Tidak ada cara yang beralasan untuk menyetarakannya.


::: {.cell}

```{.r .cell-code}
set.seed(1234)

b_item <- 0

simulate_p <- function(mean_theta, n = 500, b = 0) {
  theta <- rnorm(n, mean_theta, 1)
  p_correct <- exp(theta - b) / (1 + exp(theta - b))
  responses <- rbinom(n, 1, p_correct)
  mean(responses)
}

samples <- tibble(
  sample_type = c("Kelompok kemampuan rendah\n(rata-rata θ = -2)",
                  "Kelompok campuran\n(rata-rata θ = 0)",
                  "Kelompok kemampuan tinggi\n(rata-rata θ = +2)"),
  mean_theta = c(-2, 0, 2),
  p_value = map_dbl(mean_theta, ~simulate_p(.x))
)

ggplot(samples, aes(x = sample_type, y = p_value)) +
  geom_col(fill = "#4472C4", width = 0.5) +
  geom_text(aes(label = round(p_value, 2)), vjust = -0.5, size = 4) +
  scale_y_continuous(limits = c(0, 1.1), labels = scales::percent) +
  labs(
    title = "Soal yang sama, tiga 'kesulitan' yang berbeda",
    subtitle = "Kesulitan sejati soal: b = 0 (sedang). Hanya sampel yang berubah.",
    x = NULL,
    y = "Proporsi benar (p-value CTT)"
  ) +
  theme_irt()
```

::: {.cell-output-display}
![Soal yang sama menghasilkan p-value berbeda tergantung distribusi kemampuan sampel. Soalnya tidak berubah — hanya siapa yang mengikutinya.](ch01-masalah-pengukuran_files/figure-html/fig-ketergantungan-sampel-1.png){#fig-ketergantungan-sampel width=672}
:::
:::


Gambar di atas mengilustrasikan ini secara konkret. Kita punya satu soal dengan kesulitan sejati yang tetap. Diadministrasikan kepada tiga kelompok berbeda — kemampuan rendah, campuran, dan tinggi — ia menghasilkan tiga nilai "kesulitan" berbeda menurut definisi CTT. Pengembang tes yang hanya bekerja dengan p-value akan menarik kesimpulan yang sama sekali berbeda tentang soal ini tergantung kelompok mana yang digunakan untuk kalibrasi.

## Seperti Apa Standar Pengukuran yang Sesungguhnya {#sec-pengukuran-fisika}

Untuk melihat mengapa ini penting, perhatikan bagaimana pengukuran bekerja dalam fisika.

Titik didih air adalah 100°C pada permukaan laut. Ini bukan properti termometer yang kamu gunakan. Bukan properti laboratorium mana yang pertama kali mengukurnya. Ini adalah properti air. Termometer berbeda, laboratorium berbeda, pengamat berbeda — semuanya harus memberikan jawaban yang sama (dalam batas presisi pengukuran).

Inilah yang dimaksud fisikawan dengan *pengukuran objektif*: kuantitas yang diukur ada secara independen dari instrumen, dan karakteristik instrumen dapat dipisahkan dari karakteristik kuantitas tersebut.

Hermann von Helmholtz memformalkan kondisi untuk jenis pengukuran ini pada 1887. Norman Robert Campbell memperluas teorinya di awal abad ke-20. Karya mereka mendasari setiap standar pengukuran fisik yang digunakan hari ini.

Ketika psikolog seperti Spearman membangun CTT, mereka sadar akan standar ini. Mereka hanya tidak punya cara untuk memenuhinya. Kerangka mereka mengasumsikan bahwa soal dan orang dikombinasikan secara aditif sederhana (skor sejati = jumlah skor soal), yang membuat masalah ketergantungan sampel tidak dapat dihindari secara struktural.

Pertanyaan yang tidak bisa dijawab siapapun adalah: adakah model probabilistik untuk respons tes yang mencapai semacam objektivitas pengukuran fisika? Satu di mana karakteristik soal dan karakteristik orang benar-benar terpisahkan?

## Batasan Menjadi Masalah Praktis {#sec-batasan-praktis}

Pada pertengahan abad, keterbatasan CTT telah bergerak dari kekhawatiran teoritis ke hambatan praktis.

Armed Services Vocational Aptitude Battery (ASVAB), SAT dari College Board, GRE — semua program pengujian besar menghadapi tantangan operasional yang sama: mereka perlu menghasilkan skor yang sebanding di berbagai bentuk tes yang diadministrasikan pada waktu berbeda kepada populasi berbeda. Seorang siswa yang mengikuti SAT di bulan Oktober harus bisa membandingkan skornya dengan siswa yang mengambil bentuk berbeda di bulan Maret.

Metode penyetaraan CTT — penyetaraan linier, penyetaraan ekuipersentil — secara teknis bisa diterapkan tapi memerlukan soal jangkar dan desain orang-bersama, dan menghasilkan konversi spesifik-bentuk daripada skala tunggal yang stabil. Setiap bentuk baru memerlukan studi penyetaraan baru.

Masalah yang lebih dalam: jika statistik soal bergantung pada sampel, kamu tidak bisa mempertahankan bank soal. Kamu tidak bisa menguji soal baru dengan kelompok kecil dan kemudian menggunakan estimasi parameter tersebut dengan percaya diri ketika soal muncul dalam tes operasional. Statistiknya akan bergeser.

Program pengujian skala besar perlu menambah soal baru, mengganti soal yang sudah tidak layak, dan mempertahankan makna skor yang konsisten selama bertahun-tahun atau bahkan berdekade. CTT tidak dirancang untuk ini.

Sesuatu yang lain diperlukan. Dan di Kopenhagen, seorang matematikawan Denmark bernama Georg Rasch sedang duduk bersama dataset yang mengganggunya.

## Ringkasan {#sec-ringkasan-bab1}

Keterbatasan inti CTT adalah ketergantungan sampel: statistik soal bergantung pada sampel, dan skor person bergantung pada soal. Ini membuat tidak mungkin untuk membandingkan skor di berbagai bentuk tes atau mempertahankan estimasi parameter soal yang stabil di berbagai populasi.

Kerangka ini juga tidak memberikan penjelasan yang beralasan tentang apa arti sebuah "skor" sebagai pengukuran — ia melaporkan angka tanpa membahas apakah angka tersebut memiliki sifat-sifat pengukuran yang sesungguhnya.

Ini bukan keluhan teknis kecil. Ini adalah masalah struktural yang menjadi hambatan serius bagi program asesmen skala besar manapun. Di bab berikutnya, kita bertemu orang yang menemukan jalan keluarnya.

## Latihan {.unnumbered}

1. Sebuah skala kepribadian dikalibrasi pada sampel 500 mahasiswa (rata-rata usia 21 tahun, mayoritas perempuan). Skala kemudian digunakan dalam konteks seleksi karyawan dengan kandidat berusia 25–45 tahun. Sebutkan tiga statistik CTT yang diharapkan berubah, dan jelaskan mengapa.

2. Dua kandidat mengikuti bentuk berbeda dari asesmen kognitif yang sama. Kandidat A mendapat skor 68/100 pada bentuk mudah. Kandidat B mendapat skor 55/100 pada bentuk sulit. Menggunakan CTT, bagaimana kamu memutuskan siapa yang berkinerja lebih baik? Informasi tambahan apa yang kamu butuhkan?

3. Jalankan simulasi dalam bab ini tapi ubah kesulitan soal `b_item`. Setel ke -2 (sangat mudah), 0 (sedang), dan +2 (sangat sulit). Bagaimana rentang p-value di berbagai sampel berubah seiring soal menjadi lebih sulit? Apa yang ini katakan tentang kapan ketergantungan sampel paling bermasalah?


::: {.cell}

```{.r .cell-code}
simulate_p <- function(mean_theta, n = 500, b = 0) {
  theta <- rnorm(n, mean_theta, 1)
  p_correct <- exp(theta - b) / (1 + exp(theta - b))
  responses <- rbinom(n, 1, p_correct)
  mean(responses)
}

# Coba b = -2, 0, dan +2
# Untuk setiap b, simulasikan dengan mean_theta = c(-2, 0, 2)
# Bandingkan rentang p-value
```
:::


