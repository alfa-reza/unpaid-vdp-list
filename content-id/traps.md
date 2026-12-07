# Jebakan & peringatan keselamatan

Program dan pola yang harus dihindari. Entri yang dihapus dari daftar utama karena tidak memenuhi syarat atau berbahaya bila diuji muncul di sini sebagai peringatan singkat.

> **Disclaimer:** Referensi hukum di bawah ini hanya merangkum informasi dari halaman program dan regulasi publik sebagai pengingat. Ini **bukan nasihat hukum**. Selalu periksa hukum setempat dan ketentuan program terbaru sebelum menguji.

- **DuckDuckGo**: eksplisit tanpa safe harbor; hindari pengujian aktif.
- **Singapura GovTech**: amati-dan-laporkan saja; menguji dilarang, tanpa imunitas.
- **Mozilla**: program web jeda hingga Q1 2027.
- **Handshakes (Singapura)**: tidak mengotorisasi pengujian.
- **HostAfrica / Web4Africa**: ditangguhkan sejak 12 Okt 2026. **RecargaPay**: privat. **Banco BMG**: tutup. **Konecranes**: tanpa pengakuan.
- **Montevideo**: kebijakan melarang pengujian kerentanan.
- **Strasbourg**: tanpa safe harbor tertulis.
- **OIKN-CSIRT (Indonesia)**: hanya berizin tertulis; pengujian tanpa izin diperlakukan sebagai kejahatan.
- **APRA (Australia)**: tidak ada pengujian yang diotorisasi.
- **VTEX**: tanpa izin pentest aktif (temuan pasif saja).
- **XtraCRM / Farm Acre**: tanpa otorisasi pengujian intrusif dan belum ada syarat safe harbor.
- **HuntersPay**: seleksi saja. **Forms2You**: lingkungan staging.
- **Turki (USOM, pemkot)**: UU siber 2025 mengancam 8–12 tahun penjara untuk akses tanpa izin; TESKİ/SASKİ adalah instans vendor Nextcloud, bukan program.
- **University of Ghana / UWI**: kanal insiden sensitif hukum; temuan pasif saja.
- **fisheries.go.ug**: jebakan spam. **UdelarHITS**: bukan program resmi.

- **Bug bounty mutualisé Yogosha CoTer/CSNC/ANSSI (Prancis)**: tertutup/undangan. Fase 3 (2025) hanya untuk collectivités klien Yogosha, tidak ada pendaftaran publik, dan safe harbor-nya tidak melindungi peneliti tak terundang. Jangan menguji aplikasi collectivités (Publik, ENT, dll.).
- **Prancis**: Pasal 323-1 Code pénal memidana akses/keberadaan fraudulen dalam sistem data; Pasal L.2321-4 hanya melindungi pelaporan itikad baik ke ANSSI, bukan pengujian aktif. Tanpa klausul otorisasi tertulis (templat gaya AP-HP), target Prancis hanya untuk temuan pasif.
- **security.txt bukan otorisasi** (RFC 9116 sendiri menyatakannya). Di Prancis, 25 dari 38 berkas security.txt collectivités menunjuk domain penyedia yang sama (templat vendor, bukan kanal milik institusi).
- **Berkas security.txt warisan vendor** (bawaan Moodle/Nextcloud/HackerOne/Atlassian) adalah artefak perangkat lunak, bukan VDP institusi. Umum di situs pemerintah Yunani, Serbia, Latvia, dan Irlandia; kredit bug vendor jatuh ke vendor, jangan perlakukan sebagai program lokal.
- **Balkan & Eropa Timur**: tidak ada negara di kelompok ini yang punya UU safe harbor ethical hacking atau VDP pemda dengan klausul non-penuntutan; semuanya pihak Konvensi Budapest yang memidana akses tanpa hak. Pengujian aktif di kawasan ini butuh izin tertulis terlebih dulu.
- **Preseden Luksemburg (CVE-2025-43928)**: peneliti yang mengungkapkan kerentanan sistem penegak hukum secara bertanggung jawab sempat diselidiki pidana di Luksemburg (penyelidikan kemudian ditutup). Tanpa safe harbor tertulis, pengujian aktif di Luksemburg berisiko hukum nyata; cukup temuan pasif saja.
- **San Marino**: tidak punya tim respons nasional dan memidana akses tanpa izin ke sistem terlindungi (Art. 182-bis). Jangan uji aktif apa pun di San Marino; peluang kredit publik tanpa kanal resmi mendekati nol.
- **CHU de la Guadeloupe**: mengalami serangan besar skala ransomware pada 21 Nov 2026 (sistem lumpuh, plan blanc, kembali ke kertas). Jangan uji apa pun terkait dengannya selama krisis; laporkan paparan pasif kebetulan seminimal mungkin via CERT Santé/CSIRT-ATLANTIC lalu berhenti.
- **Yunani (Des 2026)**: serangan aktif terhadap kementerian dan `gov.gr` sedang diselidiki bersama dinas intelijen. Jangan lakukan pengujian aktif apa pun terhadap aset `.gov.gr` tanpa izin tertulis eksplisit.
- **cybersecuritystbarts.com**: hub sumber daya privat (G5 Cyber Security, AS) yang secara eksplisit menyatakan bukan situs pemerintah dan tidak menerima laporan kejahatan. Jangan kirim laporan kerentanan ke sana; jalur resmi Saint-Barthélemy hanya CSIRT-ATLANTIC/CERT-FR.
- **Klaim ".gouv.fr tercakup YesWeHack"**: klaim direktori pihak ketiga bahwa seluruh situs `.gouv.fr` tercakup YesWeHack tidak terverifikasi di halaman resmi dan bukan safe harbor. Bug bounty YesWeHack DINUM mencakup layanan nasional bernama (FranceConnect, Tchap), bukan domain collectivités.
- **Ville de Luxembourg & `monaco.com`**: "Politique de signalement" Ville de Luxembourg adalah kebijakan whistleblowing (pelanggaran hukum/etika), bukan VDP teknis; `monaco.com` adalah perusahaan swasta, bukan Kepangeranan Monako. Keduanya bukan jalur pelaporan kerentanan.
- **Kebijakan baseline NCSC UK**: menyatakan tidak mengotorisasi tindakan melawan hukum, dan Computer Misuse Act 1990 tetap berlaku. Tanpa klausul safe harbor eksplisit (langka: ACE Learning parsial, NHS Scotland), jaga pengujian UK pasif dengan PoC minimal.
- **HSE (Irlandia)**: tidak punya VDP dan punya riwayat pengungkapan buruk terdokumentasi (bug portal vaksinasi COVID-19 yang dilaporkan Des 2021 baru terungkap publik dua tahun kemudian setelah koordinasi buntu). Jangan uji aktif sistem HSE; temuan pasif signifikan kirim via NCSC IE.
- **Berkas security.txt kedaluwarsa** bukan izin yang aktif: Mogila (kedaluwarsa 2025-12-31, policy 404), Açores (kedaluwarsa 2025-11-27), London Councils (kedaluwarsa 2025-07-02). Konfirmasi kontak masih dipantau dengan email pembuka singkat sebelum mengirim detail apa pun.
- **CARIC (Makau)**: kanal tertutup untuk kewajiban lapor operator infrastruktur kritis saja (denda s.d. MOP 5.000.000 menurut Cybersecurity Law 13/2019). Peneliti internasional tidak melapor ke sana; temuan Makau kirim ke MOCERT atau pemilik sistem, pasif saja.
- **TWNCERT / NCCST (Taiwan)**: CERT pemerintah internal untuk instansi dan infrastruktur kritis, bukan VDP publik. Temuan situs pemerintah milik HITCON ZeroDay (terdaftar di Taiwan).
- **CERT-TM (Turkmenistan)**: ada secara institusional tetapi tidak menerbitkan kanal peneliti, safe harbor, atau program apa pun; ekosistem tertutup dengan risiko hukum tinggi yang tidak terpetakan. Jangan jadikan target.
- **Tajikistan**: tidak ditemukan CERT publik, VDP, atau security.txt pemerintah sama sekali. Jangan menguji sistem `.tj` tanpa izin tertulis langsung dari pemilik sistem.
- **Afghanistan**: tidak ada CERT nasional terdaftar; satu-satunya security.txt pemerintah terindeks memakai alamat placeholder `security@example.com` (tidak dapat dipakai); kanal disclosure Al-Khandaq `.af` hanya untuk pencatatan. Jangan menguji aset Afghanistan tanpa nasihat hukum dan otorisasi tertulis yang jelas.
- **CSI3 Kepolisian Forensik (Thailand)**: security.txt (`saraban_csi03.pfs@police.go.th`, sumber agregator) pada target penegak hukum yang sensitif. Paling jauh temuan pasif; pertimbangkan tidak menyentuhnya sama sekali.
- **security.txt vendor bukan program lokal**: sebagian besar security.txt pemerintah yang ditemukan di Kirgizstan, Kamboja, Laos, Myanmar, Thailand, Filipina, dan municipality Nepal adalah file vendor Moodle/Nextcloud/Gitea (mis. kontak vendor CEIR Myanmar). Kreditnya milik vendor perangkat lunak, bukan instansi lokal.
- **Qarabug `*.gov.az` di luar putaran aktif**: putaran 2025 sudah berakhir; menguji domain pemerintah Azerbaijan di luar periode program aktif tidak terlindungi.
- **Safe harbor perusahaan hanya mengikat perusahaan**: di luar cakupan tertulis program, hukum akses ilegal tetap berlaku (Pasal 278 KUHP Uzbekistan, PECA Pakistan, DSA/CSA Bangladesh, Computer Crimes Act 1997 Malaysia, Cybersecurity Law Vietnam, Computer Crime Act Thailand).
- **Pengalihan hak U Mobile & UOB Thailand**: keduanya VDP formal tetapi tanpa safe harbor atau pengakuan dan mengambil alih hak atas laporan (U Mobile melarang mengungkap fakta telah melapor). Nilai kredit publik mendekati nol; temuan pasif saja.
- **Pesanan sungguhan Birinchi Shop**: jangan pernah membuat pesanan sungguhan saat menguji; call center menelepon orang asli untuk setiap pesanan.
- **PaCSON / PacCERT / PacNOG**: tidak satu pun merupakan kanal disclosure kerentanan (jaringan operasional antar-pemerintah, inisiatif historis, komunitas operator). Jangan kirim laporan kerentanan ke sana. Kiribati, Palau, FSM, Kepulauan Marshall, Nauru, dan Tuvalu tidak punya CERT atau VDP publik.
- **Chapa (Ethiopia)**: sejak 10 Apr 2024 hanya menerima tester lokal; tertutup untuk peneliti internasional. Jangan diuji.
- **Uganda Change Agents Association & Directorate of Fisheries Uganda**: teks "Bug Bounty" templat nyaris identik lintas organisasi tak berhubungan ($1–$100, Wall of Fame); indikasi sisipan templat/SEO, bukan program kredibel. Verifikasi kepemilikan halaman secara live sebelum melapor.
- **WanGov (Sierra Leone)**: security.txt lengkap tetapi kebijakan tidak terbaca (404 via fetch teks); Cybersecurity and Crime Act 2021 memidana akses tanpa izin. Tanpa pengujian aktif sebelum safe harbor terbaca live.
- **MTN Group**: automated scanning software dilarang; pengujian manual saja, dan baca ulang kebijakan live HackerOne terlebih dulu.
- **OTIT (Libya)**: satu-satunya VDP formal Libya yang ditemukan, tetapi konteks konflik berlaku. Minta otorisasi tertulis via email dulu, PoC minimal, dan jangan sentuh data pihak ketiga.
- **Uganda Civil Aviation Authority (`caa.go.ug`)**: security.txt menunjuk Gmail vendor (`cybitinc@gmail.com`) pada infrastruktur penerbangan kritis. Jangan uji aktif; laporkan temuan pasif via UG-CERT.
- **GamSwitch (Gambia)**: syarat layanannya melarang akses tanpa izin pada infrastruktur pembayaran kritis; temuan pasif via gmCSIRT saja.
- **Ecobank (HQ Lomé)**: hanya kanal fraud nasabah, tanpa VDP peneliti; bank tanpa safe harbor bukan target yang aman.
- **CinetPay (Pantai Gading)**: tanpa VDP publik; mengalami serangan Sep 2025 dan dalam litigasi. Hindari.
- **Sudan (semua target)**: konflik bersenjata aktif dan UU kejahatan siber 2007/2018 (akses tanpa izin hingga 2 tahun, mengganggu jaringan hingga 10 tahun) dengan yurisdiksi ekstrateritorial; kontak security.txt pemerintah adalah Gmail personal. Tanpa pengujian aktif di mana pun; paling jauh temuan insidental pasif via Sudan-CERT. (Formulir SCA meminta nama sesuai ID dan nomor ponsel serta hanya mencakup sistem SCA.)
- **Tunisia (semua target)**: décret-loi 2022-54 memidana akses/keberadaan tanpa otorisasi; uji hanya di dalam safe harbor tertulis.
- **221 / Orvene Labs (Senegal)**: gateway pembayaran tanpa klausul safe harbor eksplisit; gunakan mode test peneliti atau temuan pasif saja.
- **RDC Pass (RD Kongo)**: URL security.txt yang dulu tercantum mengembalikan beranda aplikasi (tidak ada security.txt atau kanal pelaporan resmi); sistem paspor/identitas. Jangan pernah uji aktif.
- **security.txt vendor (Nextcloud/HackerOne, Moodle, Total.js, Humnce, Frappe, IBM)**: tersebar di domain pemerintah/universitas Afrika; temuan milik vendor perangkat lunak, bukan institusi lokal. Jangan catat sebagai program negara.
- **Positif palsu**: `vdp.sekolah.mu` adalah edtech Indonesia memakai ccTLD `.mu` (bukan Mauritius); `paynow.gg` adalah platform gaming global (bukan Paynow Zimbabwe); tip-offs ESCOM adalah whistleblowing fraud, bukan disclosure kerentanan.
- **Semera University (Ethiopia)**: laporan komunitas menyebut kampus ini diam atas laporan bertanggung jawab (berlawanan dengan surat apresiasi Addis Ababa University).
- **M-Pesa Africa**: publikasi laporan dilarang, sehingga temuan berbayar pun memberi sedikit kredit publik.
- **Qadaya Misr (Mesir)**: larangan permission-first, bukan VDP (`https://www.qadayamisr.com/information-security-policy/`). Kebijakan eksplisit melarang pentest, scanning, dan eksploitasi tanpa izin tertulis sebelumnya; data hukum/klien sangat sensitif. Hanya temuan pasif minimal.
- **Iran (Makanet, Divar, CERT MAHER / `.gov.ir`)**: UU Kejahatan Komputer 2009, sanksi AS/UE yang memblokir pembayaran Toman, dan risiko kecurigaan spionase bagi peneliti asing (`https://makanet.ir/bug-bounty/`, `https://divar.ir/bugbounty`). Jangan uji aktif sistem Iran.
- **Yaman (uji aktif)**: tidak ada VDP dan tidak ada tim nasional terdaftar di FIRST; Yemen-CERT adalah nirlaba edukasi/advisory tanpa safe harbor/SLA; konflik bersenjata dengan otoritas terfragmentasi. Pasif saja; jangan pernah uji aktif.
- **Libya (uji aktif & petunjuk palsu)**: Law 5/2022 (hingga 15 tahun, pemblokiran situs tanpa perintah pengadilan), penegakan terfragmentasi, tanpa kontak CERT primer terverifikasi. security.txt Adala CRATC adalah kanal vendor Moodle; IMG.LY perusahaan Jerman (`.ly` != Libya); LIBUX bukan VDP publik terverifikasi.
- **Siprus Utara (TRNC)**: entitas de facto yang hanya diakui Turki; tidak ditemukan VDP/security.txt program untuk municipalities (Lefkoşa, Girne, Mağusa, Güzelyurt, İskele, Lefke), EMU, Near East University, maupun operator Bandara Ercan; CSIRT-CY hanya melayani Republik Siprus.
- **Maharate (`maharate.justice.gov.ma`, Maroko)**: jebakan vendor. `security.txt` menunjuk `bugbounty@docebo.com` (LMS Docebo), pola sama dengan Takwine DGCT; kredit mengalir ke vendor, bukan Kementerian Kehakiman Maroko, tanpa safe harbor institusi.
- **Klaster security.txt vendor (Mesir, Yordania, Lebanon, Palestina, Oman, Irak, Sudan)**: Moodle (`maharatech/gothi/ncjs-moj .gov.eg`, `teachers.gov.jo`, `demoexam.spac.gov.jo`, `vte4all.vte.gov.lb`, `afstc.rafo.gov.om`, `ftc.mof.gov.iq`) dan Nextcloud (`dcloud.gov.ps`, `drive.economy.gov.om`, dll.) mengarah ke vendor perangkat lunak, bukan instansi lokal.
- **Lebanon & Palestina**: keduanya tanpa tim respons nasional terdaftar di FIRST; municipalities dan universitas tanpa VDP/security.txt mandiri; akses tidak sah dikriminalisasi (Lebanon Law 81/2018; Palestina UU Kejahatan Elektronik 2018) dengan penegakan terfragmentasi. Temuan pasif saja.
- **MOC Irak tanpa izin**: kanal MOC bergerbang otorisasi; scanning, AI/agent probing, fuzzing, atau pentesting apa pun sebelum persetujuan tertulis dicatat, diblokir, dan dapat dilaporkan menurut hukum Irak. Selalu kirim email permohonan izin lebih dulu.
- **JCE (Republik Dominika)**: sikap bermusuhan terhadap audit eksternal (10 Nov 2026, mencadangkan langkah hukum soal audit cédula); jangan uji aktif, temuan pasif `*.gob.do` hanya lewat CNCS.
- **Kuba**: pengujian/pemindaian ilegal dikategorikan insiden; risiko tinggi untuk penguji asing. Lewati pengujian aktif sepenuhnya.
- **Puerto Riko**: CFAA AS berlaku; tidak ada VDP publik; Evertec dan CRIM sensitif pasca-insiden. Jangan uji aktif.
- **Desjardins (Kanada)**: anti-safe-harbor; kanal resmi memperingatkan investigasi dapat dianggap kejahatan dan hukum berlaku di atas syarat program. Temuan pasif saja, jangan pernah uji aktif.
- **Georgia SOG VDP (AS)**: keanggotaan invitation-only plus wajib registrasi MOU; tertutup untuk peneliti internasional independen. Temuan pasif laporkan ke CISA CVD saja.
- **AFAP Itaú (Uruguay)**: safe harbor bersyarat ada, tetapi publikasi temuan dilarang tanpa persetujuan tegas Itaú, sehingga nilai kredit publiknya terbatas kecuali publikasi dinegosiasikan dulu.
- **security.txt pemerintah Barbados**: keempatnya menyatakan `"Permission: none"`; itu rute kontak, bukan izin pengujian. Temuan pasif saja.
- **Guatemala**: Decreto 26-2026 hanya melindungi pentesting/riset terotorisasi bila legalitas, objek, dan scope didefinisikan sebelumnya dalam kontrak atau convenio tertulis; pengujian independen beritikad baik tanpa program tidak terlindungi (CRIC-GT diperkirakan ~2028).
- **security.txt vendor (Moodle/Nextcloud/Snipe-IT/PostHog di situs pemerintah)**: rute ke vendor perangkat lunak, bukan instansi; kredit milik program vendor, jangan hitung sebagai VDP lokal.
- **TotalEnergies (Prancis)**: kebijakan secara eksplisit melarang pencarian kerentanan aktif; hanya temuan insidental via portal VDP-nya. Jangan uji aktif.
- **Cricket Australia (Australia)**: register pengakuan 38 nama, tetapi program secara eksplisit tidak mengotorisasi hacking/pentest dan tanpa janji anti-tuntutan. Temuan insidental saja, atau izin tertulis dulu.
- **Bajaj Life Insurance (India)**: daftar publik "Security Heros", tetapi tanpa safe harbor, ancaman hukum untuk ketidakpatuhan, larangan exploit, kerahasiaan permanen, dan pemusnahan bukti dapat diminta. Jangan uji aktif tanpa izin tertulis.
- **DFI Nusantara (Indonesia)**: kebijakan secara eksplisit melarang tindakan mengeksploitasi, menguji, atau menggunakan kerentanan yang dicurigai. Kanal laporan temuan pasif, bukan otorisasi pengujian.
- **BukuWarung (Indonesia)**: tanpa safe harbor; disclosure publik diancam tindakan hukum plus diskualifikasi selamanya; semua artefak PoC wajib dimusnahkan setelah ditutup; Low butuh 3 kerentanan; "reward" disebut tanpa nominal/jadwal. Temuan pasif saja kecuali ada konfirmasi safe harbor tertulis.
- **Decentro (India)**: mencantumkan Hall of Fame, tetapi halaman program basi sejak 24 Nov 2023, 15 subdomain inti (auth/dashboard/partner) di luar scope, tanpa safe harbor eksplisit, dan ada peringatan upaya hukum. Jangan uji aktif.
- **ShopUp (Bangladesh)**: mode `PUBLIC NONDISCLOSURE`, peringatan penalti hukum untuk publikasi tanpa izin, tanpa safe harbor eksplisit. Jangan publikasikan tanpa izin tertulis; konfirmasi safe harbor tertulis sebelum uji aktif apa pun.
- **Bugcrowd "Hack Me!"**: program demo/jebakan tak terpantau ("It's a trap!"); laporan tidak menghasilkan kredit. Kerentanan platform Bugcrowd yang sah masuk program bounty Bugcrowd sebenarnya.
- **Charles University Prague (Ceko)**: insiden SIS serius Nov 2026 (aplikasi web terkompromi, data pribadi terunduh, laporan pidana diajukan, ±55.000 reset password). Jangan pengujian aktif; pasif atau izin-dulu saja sampai investigasi selesai.
- **UWI (Karibia)**: konteks insiden replika situs tak sah Des 2026; kanal webmaster untuk laporan situs palsu/phishing, bukan VDP kerentanan. Tetap pasif; jangan uji aktif selama respons insiden.
- **NUS & SMU (Singapura)**: bug bounty terbatas staf/mahasiswa sendiri (tantangan InterUni; NUS 2026 via YesWeHack hingga S$3.000). Non-anggota tidak eligible dan tidak terlindungi. Jangan menguji.
- **Sorona (pembayar pihak ketiga)**: mengklaim membayar temuan Ghost/Zulip/Rocket.Chat ($100–$1.500+), tetapi safe harbor-nya hanya mengikat Sorona, bukan vendor upstream. Kanal vendor yang menentukan kredit CVE/HoF; verifikasi payout dan eligibilitas Sorona secara independen sebelum mengandalkannya.

**Terbatas untuk kelompok lokal atau tertentu (tidak terbuka untuk kebanyakan peneliti internasional):**
- **NUS (Singapura)**: bounty terbatas staf dan mahasiswa NUS.
- **Gmina Władysławowo / CERT Polska (Polandia)**: wajib PESEL, residensi pajak Polandia, dan rekening bank Polandia.
- **SKKU & KISA (Korea)**: hanya mahasiswa/staf SKKU atau warga Korea.
- **Ghent University via YesWeHack**: grup terpilih/undangan (jalur publiknya tetap unpaid dan bisa dipakai).
- **NADRA (Pakistan)**: tim universitas mitra terpilih saja.
- **VUB Bug Hunt (Belgia)**: mahasiswa saja. **KU Leuven Online Enrollment**: login-only, berbayar.
- **Kemendikdasmen Bug Bounty (Indonesia)**: hanya siswa, guru, atau dosen aktif di DAPODIK/PDDIKTI.
- **NVDP Bangladesh (BCSI)**: undangan saja, kemungkinan berbayar, kelayakan internasional diragukan.

Tambahan perusahaan besar (7 Des 2026):

- **Tokopedia Bug Bounty (CLOSED)**: DITUTUP untuk laporan baru; hanya laporan valid tertunda via email; kontak security@bytedance.com; HQ Indonesia (Jakarta).
- **Sea / Shopee (private program)**: unit bisnis Garena, Shopee, Monee; tanpa undangan lapor via security@sea.com; HQ Singapura.
- **Orange France (YesWeHack)**: bug bounty Orange France adalah program privat berbasis undangan; tidak ada pendaftaran publik mandiri. Jalur publiknya adalah VDP Orange Cyberdefense (terdaftar di global.md).
