# Mengukur yang Tak Kasat Mata: Pengantar Praktis IRT dan Model Rasch

Proyek Quarto Book versi Bahasa Indonesia.

## Prasyarat

Install paket R yang dibutuhkan sebelum render:

```r
install.packages(c(
  "mirt", "eRm", "tidyverse",
  "psych", "gridExtra", "knitr"
))
```

## Render Buku

```bash
# Preview di browser (live reload)
quarto preview

# Render ke HTML
quarto render --to html

# Render ke PDF
quarto render --to pdf
```

## Struktur File

| File | Isi |
|------|-----|
| `index.qmd` | Kata Pengantar |
| `ch01-masalah-pengukuran.qmd` | CTT dan keterbatasannya |
| `ch02-rasch.qmd` | Georg Rasch dan objektivitas spesifik |
| `ch03-model-irt.qmd` | Frederic Lord dan keluarga 2PL / 3PL |
| `ch04-parameter.qmd` | Membaca parameter (a, b, c) |
| `ch05-estimasi.qmd` | JML, CML, dan estimasi MML |
| `ch06-politomus.qmd` | GRM, PCM, RSM, GPCM |
| `ch07-praktik-r.qmd` | Alur analisis lengkap di R |
| `references.bib` | Bibliografi |
| `_common.R` | Setup bersama (tema, paket, seed) |

## Paket Utama

- `{mirt}` — Phil Chalmers — Estimasi MML, 2PL, GRM, GPCM, MIRT
- `{eRm}` — Patrick Mair dkk. — Estimasi CML, Rasch, PCM, RSM
- `{TAM}` — Alexander Robitzsch & Margaret Wu — Konteks asesmen skala besar
