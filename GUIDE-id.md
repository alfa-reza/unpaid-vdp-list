# Panduan, legenda kolom & aturan keselamatan

> **Disclaimer hukum:** Ringkasan hukum, safe harbor, dan peringatan negara dalam repositori ini disusun dari halaman program publik dan regulasi yang tersedia untuk tujuan informasi. Ini **bukan nasihat hukum** dan bukan izin untuk menguji sistem apa pun. Selalu baca halaman resmi program dan hukum setempat terbaru sebelum melakukan pengujian.

## Cara membaca daftar ini

Program dikelompokkan per negara di [content-id/countries/](content-id/countries/), sedangkan platform lintas negara dan proyek open-source ada di [content-id/global.md](content-id/global.md).

Di dalam setiap berkas negara, entri dibagi menjadi: **Pemerintah nasional**, **Pemerintah daerah**, **Perusahaan & platform**, **Universitas & institusi**, serta **Kanal pelaporan pasif** (kontak resmi tanpa izin pengujian).

### Kolom entri

- **Resmi**: tautan langsung ke halaman kebijakan program atau `security.txt` resmi.
- **Kanal**: jalur pengiriman laporan (`portal`, `email`, `HackerOne`, `Bugcrowd`, `Intigriti`, `YesWeHack`, `security.txt`, dll.).
- **Safe harbor**: janji tertulis bahwa riset beritikad baik sesuai cakupan tidak akan dituntut (`eksplisit`, `parsial`, atau `tidak ada`). Jika `tidak ada`, konfirmasikan izin tertulis sebelum menguji aktif.
- **Pengakuan**: kredit publik yang ditawarkan (`Hall of Fame`, `sertifikat`, `surat apresiasi`, `CVE`, atau `tidak ada`).
- **Reward**: `tidak ada`, `token` (gift card, swag, atau poin), `diskresioner`, atau `berbayar` (dengan nominal).
- **Bahasa**: **bahasa laporan yang diterima** (misalnya `EN` berarti laporan dalam bahasa Inggris diterima). Kolom ini menjelaskan bahasa pelaporan, bukan pembatasan kewarganegaraan peneliti.
- **Batasan** *(opsional)*: hanya muncul jika sumber resmi menyatakan pembatasan peserta (misalnya `wajib NIK`, `khusus mahasiswa & staf`, `undangan saja`). Tidak adanya baris `Batasan` berarti tidak ditemukan pembatasan peserta di sumber resmi; ketentuan program tetap berlaku.
- **Terakhir dicek**: tanggal pengecekan terakhir (`YYYY-MM-DD`) dan status verifikasi:
  - `Status: verified`: halaman resmi sudah dibaca langsung.
  - `Status: verify-live`: buka ulang halaman resmi dan pastikan teks safe harbor serta cakupan masih berlaku sebelum menguji aktif.
- **Catatan**: batas cakupan penting, SLA, aturan AI, atau keterangan apakah program secara eksplisit terbuka bagi peneliti internasional.

## Kanal pelaporan pasif

Kanal pelaporan pasif (`security.txt` atau kontak CSIRT/CERT tanpa VDP) **bukan** izin pengujian. Laporkan hanya temuan yang terlihat secara pasif tanpa pemindaian atau eksploitasi aktif, dan minta konfirmasi penerimaan tertulis.

## Aturan keselamatan

1. **Utamakan program dengan safe harbor eksplisit.** Baca daftar cakupan (in-scope) dan pengecualian (out-of-scope) di halaman resmi sebelum menyentuh target.
2. **Uji hanya dengan akun milik sendiri.** Jangan pernah mengakses, mengubah, atau mengunduh data pengguna lain. Berhenti pada bukti dampak minimal.
3. **Berhati-hati pada target sensitif:** data anak (Kief Skole, Tasmania DoE, EducaMadrid), data pasien (UMMC, NHS, AP-HP, CHU Lyon, Bupa), sistem pemilu (SC, Ohio, Iowa), dan layanan fintech.
4. **Tanpa safe harbor tertulis bukan berarti izin menguji.** Untuk target berizin-dulu (sebagian besar entri subnasional Asia/Afrika, UTPL, CSIRT Jepang, ITB, CERT nasional Timur Tengah, kanal berizin-dulu Amerika Latin, UK Group C/D, AKDB), kirim email perkenalan dan permohonan izin terlebih dulu.
5. **Patuhi aturan pengungkapan (disclosure).** Jaga kerahasiaan temuan sampai program mengizinkan publikasi. Beberapa program (DoD, Plausible, Los Angeles, Ohio SOS, Trustly, Aegean, Hotmart, XP, Cengage, Bupa, ANZ, LATAM, Aeroméxico, SAS) membatasi atau melarang write-up publik.
6. **Minta pengakuan secara eksplisit** dalam laporan Anda untuk program diskresioner (IISc, UPG, Maryland, Madrid HoF, nominasi IBD untuk pemda Belanda).
7. **Batas teknis khusus target:**
   - **Sheffield (universitas)**: melarang pemindai/fuzzer otomatis dan mewajibkan berhenti setelah temuan pertama.
   - **Twente**: membuang lampiran PDF/DOC.
   - **THWS**: menolak nama samaran/pseudonim.
   - **New York State ITS**: melarang pemindai otomatis.
   - **EducaMadrid**: mewajibkan header `X-007-HACKER` dan maksimal 7 req/s.
   - **MAGDOX**: hanya mengizinkan pengujian di lingkungan lokal/terisolasi.
   - **Duke**: mewajibkan izin tertulis untuk pemindaian.

## Catatan hukum per negara

- **Wilayah konflik & berisiko tinggi (Iran, Yaman, Sudan, Libya):** Jangan melakukan pengujian aktif terhadap sistem Iran maupun Yaman. Untuk Sudan dan Libya, situasi konflik dan UU siber yang keras membuat pengujian aktif tidak aman; cukup lakukan pelaporan pasif atau dapatkan otorisasi tertulis terlebih dulu (lihat [content-id/traps.md](content-id/traps.md)).
- **Singapura GovTech:** hanya amati-dan-laporkan.
- **Inggris (NHS England):** tidak mengotorisasi pengujian di bawah Computer Misuse Act 1990.
- **Turki:** UU siber 2025 (ancaman 8–12 tahun penjara untuk akses tanpa izin) membuat pengujian USOM dan pemda Turki tidak aman; temuan pasif saja.
- **Ekuador:** UU 2026 mewajibkan persetujuan eksplisit (UTA).
- **Pakistan:** eligibilitas internasional PKCERT terkonfirmasi, tetapi redaksi safe harbor-nya belum terverifikasi; batasi pada pengujian non-destruktif dengan bukti minimal.
- **India:** IT Act §§43/66 tetap berlaku tanpa izin tertulis.
- **Tunisia & Mesir:** Decree-Law 2022-54 (Tunisia) dan Law 175/2018 (Mesir) sangat luas; patuhi kebijakan tertulis program secara ketat.
- **Prancis:** Tidak ada safe harbor umum bagi peneliti (Code pénal Pasal 323-1); gunakan jalur ANSSI/CERT-FR atau izin tertulis saja.
- **Mozambik:** Lei 13/2026 memberikan perlindungan hukum melalui nCSIRT.Mz / CSIRT.GOV.

## Aturan penggunaan AI

Aturan AI berbeda di tiap program. Selalu periksa halaman resmi terlebih dulu:

- **Dilarang / dibatasi ketat:** Kukar "VDP Etam" melarang pengujian berbantuan AI dan laporan buatan AI (hanya boleh untuk tata bahasa/terjemahan laporan yang ditulis sendiri). Dokan, Jellyfin, dan VDP.DO menolak laporan otomatis atau buatan AI. Land Niederösterreich mengabaikan laporan AI tanpa verifikasi manual dan PoC visual.
- **Diizinkan dengan verifikasi manual:** Canada GC CVD, Zulip, Kredivo, GADSC Santa Cruz, Canton of Aargau, LLV, VTEX, dan Immich mengizinkan alat bantu AI hanya jika disertai analisis manusia yang bermakna, verifikasi manual langsung, dan tanpa pengiriman massal. Program di Indonesia umumnya menolak output scanner mentah tanpa validasi manual.
