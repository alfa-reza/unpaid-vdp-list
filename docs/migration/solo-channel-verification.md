# Verifikasi Kanal Tunggal (9 Entri Solo) + 2 Kasus Khusus

**Tanggal verifikasi:** 2026-12-10
**Metode:** MCP Exa (`web_fetch_exa`) untuk membaca halaman resmi; `web_search_exa` untuk mencari kontak resmi Qantas. Sebagai pemeriksaan tambahan, HTML mentah diambil langsung di beberapa URL untuk memastikan email/tautan yang tidak tampil di teks hasil ekstraksi (bot-protection 403 pada beberapa domain, lihat tabel status).
**Batas tugas:** read-only. Tidak ada file `data/` atau kode yang diubah. File ini satu-satunya output.

## Ringkasan Rekomendasi

| # | id | channels saat ini | Rekomendasi channels | Email resmi ditemukan |
|---|---|---|---|---|
| 1 | `be-port-of-antwerp-bruges` | `intigriti` | `["portal"]` | tidak (hanya alamat no-reply) |
| 2 | `global-adobe` | `intigriti` | `["email", "portal"]` | `psirt@adobe.com` |
| 3 | `global-nvidia` | `intigriti` | `["email", "portal"]` | `psirt@nvidia.com` |
| 4 | `global-t-mobile-us-bug-bounty` | `bugcrowd` | `["portal"]` | bukan kanal laporan (`bug-bounty@t-mobile.com` hanya untuk pertanyaan) |
| 5 | `kw-alshaya-group` | `hackerone` | `["portal"]` | tidak |
| 6 | `ls-vodacom-lesotho-m-pesa-bug-bounty` | `hackerone` | `["email", "portal"]` | `bugbounty@m-pesa.africa` (domain M-PESA, bukan vodacom.co.ls) |
| 7 | `ng-moniepoint-vulnerability-disclosure-policy` | `hackerone` | `["portal"]` | tidak ada email keamanan (hanya `info@moniepoint.com` umum) |
| 8 | `om-vodafone-oman` | `hackerone` | `["email", "portal"]` | `security@vodafone.om` |
| 9 | `tz-vodacom-tanzania-bug-bounty` | `hackerone` | `["portal", "email"]` | `bugbounty@vodacom.co.tz` (untuk enrollment, program invite-only) |
| 10 | `ae-wio-bank-vdp` | `email`, `form` | `["email"]`; `contact_url` → `null` | `RVD@wio.io` (sudah terisi di data) |
| 11 | `global-qantas-group-vdp` | `bugcrowd`, `email`, `security_txt` | `["security_txt", "portal"]`; `contact_email` → `null` | tidak ada email VDP milik Qantas |

`portal` dipakai sebagai kanal generik untuk portal pihak ketiga/managed intake (Intigriti/HackerOne/Bugcrowd) sesuai enum yang diizinkan, tanpa menyebut nama platform di `channels`.

---

## Detail per Entri

### 1. `be-port-of-antwerp-bruges`
- **official_url terverifikasi:** `https://www.portofantwerpbruges.com/en/responsible-disclosure-cvd` (tidak ada redirect)
- **Bukti verbatim:**
  > "That is why we operate a ‘responsible disclosure’ policy, in collaboration with the Intigriti platform."
  > "- Please send your findings on to the Intigriti Port of Antwerp-Bruges programme."
- **Temuan lain:** satu-satunya alamat email di HTML adalah `no_reply@portofantwerpbruges.com` (bukan kanal laporan). Tautan program: `https://www.intigriti.com/programs/portofantwerp/portofantwerp/detail`.
- **Rekomendasi:** `["portal"]` — halaman hanya mengarahkan ke portal Intigriti; tidak ada email/form milik organisasi.
- **Status fetch:** berhasil (Exa); fetch langsung 200.

### 2. `global-adobe`
- **official_url terverifikasi:** `https://www.adobe.com/trust/security/bug-bounty.html` (tidak ada redirect)
- **Bukti verbatim:**
  > "Adobe encourages the responsible disclosure of security vulnerabilities through Intigriti."
  > "To submit a vulnerability report via email: Please send your report to psirt@adobe.com, using the PGP key to encrypt your message. This email should only be utilized to report security vulnerabilities in Adobe products."
- **Rekomendasi:** `["email", "portal"]` — laporan utama lewat Intigriti, tetapi Adobe secara eksplisit menerima laporan via email `psirt@adobe.com`.
- **Status fetch:** berhasil (Exa). Fetch langsung ditolak (403, bot protection).

### 3. `global-nvidia`
- **official_url terverifikasi:** `https://www.nvidia.com/en-us/product-security/report-vulnerability/` (tidak ada redirect)
- **Bukti verbatim:**
  > "Vulnerability Disclosure Program: Report a Security Vulnerability or NVIDIA Artificial Intelligence (AI) Concern, or"
  > "Send email to: NVIDIA PSIRT (psirt@nvidia.com)*"
  > "Yes, see link: Intigriti - Bug Bounty & Agile Pentesting Platform"
- **Temuan lain:** formulir VDP bertaut ke `https://app.intigriti.com/company/programs/nvidia/nvidiavdp/detail`; PGP key tersedia di halaman NVIDIA.
- **Rekomendasi:** `["email", "portal"]` — email resmi PSIRT diterima untuk laporan, di samping formulir VDP di Intigriti.
- **Status fetch:** berhasil (Exa); fetch langsung 200.

### 4. `global-t-mobile-us-bug-bounty`
- **official_url terverifikasi:** `https://www.t-mobile.com/privacy-center/education/bug-bounty` (tidak ada redirect)
- **Bukti verbatim:**
  > "T-Mobile, partnering with BugCrowd, launched a revamped public Bug Bounty program on August 30, 2023, to help make our products and services more secure."
  > "For questions, please contact the Bug Bounty program at bug-bounty@ t-mobile.com."
- **Rekomendasi:** `["portal"]` — laporan hanya lewat Bugcrowd. Email `bug-bounty@t-mobile.com` (spasi pada kutipan adalah artefak render) eksplisit untuk *pertanyaan*, bukan pengiriman laporan; bila tim ingin menyimpannya sebagai kontak program, tambahkan `email` dengan catatan tersebut.
- **Status fetch:** berhasil (Exa). Fetch langsung ditolak (403, bot protection).

### 5. `kw-alshaya-group`
- **official_url terverifikasi:** `https://www.alshaya.com/kw/en/vdp/` (tidak ada redirect)
- **Bukti verbatim:**
  > "You also acknowledge that, to the extent they are not inconsistent with this Policy; you are subject to: - HackerOne’s Disclosure Guidelines - Finder Terms and Conditions - General Terms and Conditions"
  > "All submissions must also abide by HackerOne Code of Conduct"
- **Rekomendasi:** `["portal"]` — halaman VDP resmi hanya merujuk pengiriman melalui HackerOne; tidak ada email atau form milik Alshaya yang dicantumkan.
- **Status fetch:** berhasil (Exa). Fetch langsung ditolak (403, bot protection).

### 6. `ls-vodacom-lesotho-m-pesa-bug-bounty`
- **official_url terverifikasi:** `https://www.vodacom.co.ls/terms-conditions/mpesa-bug-bounty-policy/` (tidak ada redirect)
- **Bukti verbatim:**
  > "You must email findings to (bugbounty@m-pesa.africa) bugbounty@m-pesa.africa."
  > "Should your submission be valid and impactful, you may be invited to join our private Bug Bounty Program on HackerOne."
- **Catatan:** alamat email resmi berdomain `m-pesa.africa` (ekosistem M-PESA Africa), bukan `vodacom.co.ls`. HackerOne bersifat privat/undangan setelah laporan dinilai valid.
- **Rekomendasi:** `["email", "portal"]` dengan `contact_email` = `bugbounty@m-pesa.africa` (bila field diisi, jelaskan domainnya di notes).
- **Status fetch:** berhasil (Exa); fetch langsung 200.

### 7. `ng-moniepoint-vulnerability-disclosure-policy`
- **official_url terverifikasi:** `https://moniepoint.com/report-a-vulnerability` (tidak ada redirect)
- **Bukti verbatim:**
  > "Please use the form below to submit your vulnerability report directly through our HackerOne program."
- **Temuan lain:** formulir tertanam adalah intake HackerOne; `info@moniepoint.com` hanya kontak umum di footer, bukan kanal keamanan.
- **Rekomendasi:** `["portal"]` — form tertanam di halaman org tetapi pengirimannya langsung ke program HackerOne, sehingga bukan `form` milik organisasi.
- **Status fetch:** berhasil (Exa). Fetch langsung ditolak (403, bot protection).

### 8. `om-vodafone-oman`
- **official_url terverifikasi:** `https://www.vodafone.om/report-a-vulnerability` (tidak ada redirect)
- **Bukti verbatim:**
  > "Discovered vulnerabilities can be reported through our bug bounty program at hackerone.com, or send us an email at security@vodafone.om"
- **Temuan lain:** tautan HackerOne: `https://hackerone.com/vodafone_oman?type=team`; email di HTML ter-obfuscate (`security&commat;vodafone&period;om`).
- **Rekomendasi:** `["email", "portal"]` dengan `contact_email` = `security@vodafone.om`.
- **Status fetch:** berhasil (Exa); fetch langsung 200.

### 9. `tz-vodacom-tanzania-bug-bounty`
- **official_url terverifikasi:** `https://www.vodacom.co.tz/bug-bounty` (tidak ada redirect)
- **Bukti verbatim:**
  > "Program is for invitees, if you would like to be invited for enrollment, please send us your hackerone user ID through bugbounty@vodacom.co.tz to be enrolled"
- **Rekomendasi:** `["portal", "email"]` — pengiriman laporan lewat HackerOne (invite-only), sedangkan email `bugbounty@vodacom.co.tz` adalah pintu masuk enrollment, bukan kanal laporan langsung. Cantumkan peran email ini di notes.
- **Status fetch:** berhasil (Exa); fetch langsung 200.

---

## Kasus Khusus

### 10. `ae-wio-bank-vdp`
- **official_url terverifikasi:** `https://wio.io/vulnerability-disclosure-program` (tidak ada redirect)
- **Bukti verbatim (teks halaman; alamat email disamarkan di render, dikonfirmasi dari HTML):**
  > "You may submit your reports to RVD@wio.io or through the below form."
- **Bukti form:** iframe `https://hackerone.com/839ff2f1-efe0-42b7-860a-d2305510cab1/embedded_submissions/new?locale=en` berjudul "Submit Vulnerability Report".
- **contact_email di data saat ini:** `RVD@wio.io` (terverifikasi ada di halaman; tidak perlu diubah).
- **Rekomendasi contact_url:** `null` — form saat ini adalah iframe HackerOne (platform), bukan form milik Wio. Bila tim tetap ingin menyediakan tautan form, gunakan URL embedded yang ada, tetapi itu bertentangan dengan kebijakan menolak VDP hosted di platform.
- **Rekomendasi channels:** `["email"]` (email resmi Wio sendiri tersedia dan disebut halaman).
- **Status fetch:** berhasil (Exa); fetch langsung 200.

### 11. `global-qantas-group-vdp`
- **official_url terverifikasi:** `https://www.qantas.com/.well-known/security.txt` (tidak ada redirect)
- **Bukti verbatim:**
  > "Contact: mailto:qantas-vdp-ess@submit.bugcrowd.com"
  > "please submit your findings via our Bugcrowd Vulnerability Disclosure Program using the contact address above."
  > "Researchers are encouraged to create a Bugcrowd account to ensure ongoing communication regarding their submission."
- **Pencarian email Qantas pengganti:** tidak ditemukan email VDP milik domain Qantas. `security.txt` hanya mencantumkan alamat Bugcrowd. Satu-satunya alamat keamanan Qantas yang muncul di dokumen resmi Qantas adalah `security@qantas.com.au` (Qantas Business Practices Document, untuk Duty Security Controller / keamanan fisik-korporat), bukan kanal pelaporan kerentanan.
- **Rekomendasi `contact_email`:** `null` (jangan pertahankan `qantas-vdp-ess@submit.bugcrowd.com` sebagai email "milik program").
- **Rekomendasi channels:** `["security_txt", "portal"]` — `security.txt` resmi ada dan mengarahkan ke portal Bugcrowd. Bila `contact_email` wajib diisi, gunakan `null` dan biarkan `securitytxt_url` menunjuk halaman resmi.
- **Status fetch:** berhasil (Exa; `security.txt` juga 200 saat fetch langsung).

---

## Status Fetch per URL

| URL | Via Exa | Fetch langsung | Catatan |
|---|---|---|---|
| portofantwerpbruges.com/en/responsible-disclosure-cvd | berhasil | 200 | HTML dicek untuk email/tautan |
| adobe.com/trust/security/bug-bounty.html | berhasil | 403 | 403 bot protection; konten dari Exa |
| nvidia.com/en-us/product-security/report-vulnerability/ | berhasil | 200 | HTML dicek untuk email/tautan |
| t-mobile.com/privacy-center/education/bug-bounty | berhasil | 403 | 403 bot protection; konten dari Exa |
| alshaya.com/kw/en/vdp/ | berhasil | 403 | 403 bot protection; konten dari Exa |
| vodacom.co.ls/terms-conditions/mpesa-bug-bounty-policy/ | berhasil | 200 | HTML dicek untuk email |
| moniepoint.com/report-a-vulnerability | berhasil | 403 | 403 bot protection; konten dari Exa |
| vodafone.om/report-a-vulnerability | berhasil | 200 | HTML dicek untuk email/tautan |
| vodacom.co.tz/bug-bounty | berhasil | 200 | konten dirender JS; bukti dari Exa |
| wio.io/vulnerability-disclosure-program | berhasil | 200 | HTML dicek untuk email/iframe |
| qantas.com/.well-known/security.txt | berhasil | 200 | teks mentah dicek |

**Alasan kegagalan fetch langsung:** 403 dari proteksi bot Cloudflare/Akamai pada Adobe, T-Mobile, Alshaya, dan Moniepoint. Tidak ada fallback webfetch/websearch bawaan yang diperlukan karena Exa berhasil membaca semua halaman; pencarian Qantas memakai Exa.

## Catatan/Keterbatasan
- Kutipan diambil dari teks hasil ekstraksi Exa; pada beberapa halaman (Vodacom TZ, Moniepoint, Wio) konten dirender JavaScript sehingga HTML mentah tidak memuat seluruh teks.
- Halaman Wio dan Moniepoint menyamarkan alamat email di teks render; alamat asli dikonfirmasi dari HTML (`RVD@wio.io`).
- Rekomendasi `portal` berarti kanal intake pihak ketiga yang dikelola platform; ini pilihan yang tersedia di enum tanpa memakai token platform eksplisit.
