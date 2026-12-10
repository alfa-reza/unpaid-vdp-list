# Analisis Migrasi Kategori — `passive_channel`

Dibuat: 10 Desember 2026  
Basis data: `data/programs/*.json` (dibaca, tidak diubah)  
Keluaran: `docs/migration/category-migration.csv` dan catatan ini

## Ruang lingkup

Pada snapshot awal analisis, entri ber-kategori `passive_channel` berjumlah **543**. Dua entri yang dijadwalkan dihapus dikeluarkan dari analisis:

- `global-standard-bank-group-multi-country`
- `iq-elite-pipe-iraq`

Hasilnya **541 entri** yang dianalisis, tanpa duplikat, dan seluruhnya ada di CSV. Proses purge selesai saat analisis berjalan; dataset saat ini berisi 541 entri `passive_channel`, dan CSV mencakup seluruh entri tersebut (tidak ada ID di luar snapshot).

## Ringkasan hasil

| Kategori usulan | Jumlah | Porsi |
|---|---:|---:|
| `national_government` | 192 | 35.5% |
| `subnational_government` | 161 | 29.8% |
| `university` | 105 | 19.4% |
| `company` | 82 | 15.2% |
| `open_source` | 1 | 0.2% |
| **Total** | **541** | **100%** |

| Keyakinan | Jumlah | Porsi |
|---|---:|---:|
| `high` | 388 | 71.7% |
| `medium` | 153 | 28.3% |
| `low` | 0 | 0.0% |

- **FALLBACK-COMPANY-REVIEW:** 0 entri
- **Keyakinan `low`:** 0 entri

### Kategori × keyakinan

| Kategori | high | medium | low |
|---|---:|---:|---:|
| `national_government` | 80 | 112 | 0 |
| `subnational_government` | 156 | 5 | 0 |
| `university` | 102 | 3 | 0 |
| `company` | 50 | 32 | 0 |
| `open_source` | 0 | 1 | 0 |

## Metode

Algoritma first-match berlapis, berhenti pada sinyal pertama yang cocok:

1. **Tier 0 — guard pihak ketiga / URL kosong.** Jika `official_url` kosong atau host domain adalah direktori pihak ketiga (`tf-csirt.org`, `first.org`, `apis.io`, `cert.br`, `form.jotform.com`, `bugbounty.fyi`, `hackerone.com`, `yeswehack.com`, `intigriti.com`, `github.io`), entri tidak dinilai dari host tersebut. Keyakinan dibatasi maksimum `medium` walaupun sinyal nama kuat.
2. **Tier 1 — TLD milik sendiri.**
   - TLD akademik (`.ac.xx`, `.edu`, `.edu.xx`) → `university`, kecuali operator NREN (lihat override NREN).
   - Pola pemerintah daerah (`.lg.jp`, `pref.*.jp`, `city.*.jp`, `.gv.at`, `*.prov/kab/kota.go.id`, `prefeitura.*`, `.kommune.no`, `*.metro.tokyo.jp`, `regione.*`, `gencat.cat`, `xunta.gal`, `gva.es`, dan sejenisnya) → `subnational_government`.
   - TLD pemerintah tanpa penanda tingkat (`.gov`, `.gov.xx`, `.gob.xx`, `.gouv.xx`, `.govt.xx`, `.go.xx`, `.gc.ca`, `.gub.uy`, `.mil*`, `.jus.br`, `.leg.br`, `.mp.br`) → default `national_government` (`medium`), lalu dikoreksi oleh override bila ada bukti daerah.
3. **Tier 2 — kata kunci nama**, dengan prioritas **subnational > university > national**. Kata kunci subnasional antara lain `city of`, `municipality`, `municipalidad`, `prefeitura`, `kommune`, `kanton`, `kabupaten/kota`, `province`, `county`, `council`, `waterschap`, `regione`, `consell`, dan nama daerah yang dikenal. Kata kunci universitas antara lain `university`, `universitas`, `universidade`, `université`, `polytechnic`, `college`, `institute of technology`. Kata kunci nasional antara lain `ministry`, `national`, `federal`, `government`, `authority`, `department`, `agency`, `central bank`, `president`, `parliament`, `supreme court`.
4. **Tier 3 — fallback.** `FALLBACK-COMPANY-REVIEW` (`company`, `low`) bila tidak ada sinyal yang dapat dipertanggungjawabkan.

Sinyal yang **tidak** digunakan: field `channels`, `notes`, TLD `.org`/`.com`, serta field `safe_harbor`, `recognition`, `reward`, dan `source`.

## Hasil per aturan

| `rule_id` | Jumlah | Komposisi kategori |
|---|---:|---|
| `T1-GOV-TLD-DEFAULT` | 86 | `national_government` 86 |
| `T3-EXA-VERIFIED` | 86 | `national_government` 41, `subnational_government` 23, `company` 12, `university` 9, `open_source` 1 |
| `T2-SUBNAT-KW` | 65 | `subnational_government` 65 |
| `T1-UNIV-TLD` | 59 | `university` 59 |
| `T1-SUBNAT-TLD` | 51 | `subnational_government` 51 |
| `T2-NAT-KW` | 50 | `national_government` 50 |
| `T2-COMPANY-BRAND` | 48 | `company` 48 |
| `T2-UNIV-KW` | 36 | `university` 36 |
| `T2-SUBNAT-INST` | 19 | `subnational_government` 19 |
| `T2-NAT-INST` | 11 | `national_government` 11 |
| `T0-EXA-VERIFIED` | 10 | `national_government` 4, `subnational_government` 3, `company` 2, `university` 1 |
| `T1-EDU-OVERRIDE-NREN` | 9 | `company` 9 |
| `T2-COMPANY-KW` | 6 | `company` 6 |
| `T2-COMPANY-STATE-OWNED` | 4 | `company` 4 |
| `T1-EDU-OVERRIDE-EDUCOMPANY` | 1 | `company` 1 |

## Keputusan penting dan konflik antar-tier

### 1. Operator NREN → `company`

Preseden repositori: `SURF` dikategorikan `company`. Karena itu operator jaringan riset-pendidikan (NREN) diperlakukan sebagai organisasi nirlaba/perusahaan, bukan universitas, meskipun domainnya sering `*.ac.xx` atau `*.edu.xx`:

- `br-cais-rnp` → `company` (medium) — CAIS adalah area keamanan RNP, asosiasi sipil nirlaba (NREN), bukan universitas
- `cz-cesnet` → `company` (medium) — CESNET = asosiasi badan hukum pengelola jaringan akademik Ceko (NREN)
- `ec-cedia-csirt` → `company` (high) — CEDIA adalah NREN Ekuador, organisasi nirlaba swasta; CSIRT adalah layanannya
- `global-wacren-csirt-west-africa` → `company` (medium) — WACREN = organisasi jaringan riset-pendidikan Afrika Barat (nirlaba)
- `ke-kenet-cert-kenya` → `company` (medium) — KENET = jaringan pendidikan dan riset Kenya (nirlaba)
- `lu-restena-csirt` → `company` (medium) — RESTENA = yayasan jaringan riset-pendidikan nasional Luksemburg
- `ma-edu-cert-marwan` → `company` (high) — EDU-CERT adalah CSIRT MARWAN, jaringan riset-pendidikan Maroko (operator NREN), bukan universitas
- `ug-renu-cert-uganda` → `company` (medium) — RENU-CERT = fungsi respons insiden jaringan riset-pendidikan Uganda
- `za-sanren-csirt-tenet-south-africa` → `company` (medium) — TENET = perusahaan nirlaba jaringan riset-pendidikan Afrika Selatan

`au-education-services-australia` juga memakai domain pendidikan tetapi bukan universitas; diberi aturan `T1-EDU-OVERRIDE-EDUCOMPANY` → `company`.

### 2. TLD pemerintah tanpa tingkat → default nasional

Sebanyak 86 entri tetap pada aturan default ini: hanya ada sinyal `.gov`/`.gob`/`.gouv` tanpa pola daerah, sehingga diusulkan `national_government` dengan keyakinan `medium`. Entri yang dapat dinaikkan atau dikoreksi lewat Exa memperoleh `rule_id` lain. Dua koreksi penting:

- `id-indonesia-pn-banyuwangi` — PN = Pengadilan Negeri (pengadilan distrik) → `subnational_government` (override `T2-SUBNAT-INST`).
- `tr-yerebatan-sarn-c-basilica-cistern` — dikelola Kementerian Kebudayaan dan Pariwisata → tetap `national_government`, dinaikkan ke `high` lewat Exa.

Kata `land` pada `bd-land-gov-bd` **tidak** diperlakukan sebagai kata Jerman *Land*; entri ini adalah Kementerian Pertanahan Bangladesh → `national_government`.

### 3. Perusahaan milik negara, bank, dan utilitas

Mengikuti preseden (bank komersial → `company`; bank sentral/otoritas moneter → `national_government`; `Stadtwerke Bielefeld` → `company`):

- Bank komersial milik negara: `id-bri`, `iq-industrial-bank-of-iraq` → `company`.
- Bank sentral: `ma-cert-bam-bank-al-maghrib`, `eg-eg-fincirt`, `my-bank-negara-malaysia-security-txt-cluster` → `national_government`.
- Perusahaan TI milik negara bagian/kota: `br-csirt-prodesp`, `br-prodam-am`, `br-procempa-tri-porto-alegre` → `company` (`T2-COMPANY-STATE-OWNED`).
- Badan hukum publik penyedia TI: `de-akdb`, `de-dataport-cert-nord` → `company` (bukan pemerintah daerah itu sendiri).

### 4. Pengadilan: federal vs negara bagian

- Pengadilan federal (`br-trf1`, `br-trf3-clri`, `br-trt16`, `br-tst`, `br-cnj-etir-cnj`) → `national_government`.
- Pengadilan negara bagian/distrik (`br-tjgo`, `br-tjrj-deseg`, `br-tjdft-etir`) → `subnational_government`.

### 5. Asosiasi dan lembaga regional Prancis

Status hukum menentukan kategori, bukan kata `région`/`cyber` pada nama:

- Layanan/entitas publik regional: `fr-breizh-cyber`, `fr-csirt-bourgogne-franche-comt`, `fr-csirt-cybercorsica`, `fr-csirt-la-r-union-cyber-r-union`, `fr-urgence-cyber-le-de-france`, `fr-urgence-cyber-r-gion-sud`, `fr-cyber-ponse-centre-val-de-loire`, `fr-sipf-dsi-polyn-sie-fran-aise` → `subnational_government`.
- Asosiasi/nirlaba: `fr-csirt-hauts-de-france`, `fr-grand-est-cybers-curit`, `fr-cyber-occ`, `fr-centre-cyber-du-pacifique`, `fr-csirt-atlantic-accyb` → `company`.

### 6. Entri Tier-0 (URL kosong / host listing)

Sebanyak 14 entri memiliki `official_url` kosong atau host listing pihak ketiga. Semuanya dibatasi ke `medium`:

- `ad-csirt-ad-anc-ad` → `national_government` (medium, `T0-EXA-VERIFIED`)
- `br-csirt-prodesp` → `company` (medium, `T2-COMPANY-STATE-OWNED`)
- `br-itanha-m` → `subnational_government` (medium, `T0-EXA-VERIFIED`)
- `br-trf1` → `national_government` (medium, `T0-EXA-VERIFIED`)
- `br-tst` → `national_government` (medium, `T0-EXA-VERIFIED`)
- `br-usp-csirt` → `university` (medium, `T0-EXA-VERIFIED`)
- `cy-university-of-cyprus-ucy` → `university` (medium, `T2-UNIV-KW`)
- `dz-algeria-certify-tkawen` → `company` (medium, `T0-EXA-VERIFIED`)
- `fi-helsinki` → `subnational_government` (medium, `T3-EXA-VERIFIED`)
- `id-bukalapak` → `company` (medium, `T2-COMPANY-BRAND`)
- `kg-cert-kg` → `national_government` (medium, `T0-EXA-VERIFIED`)
- `lt-vilnius-cyber-grid` → `subnational_government` (medium, `T0-EXA-VERIFIED`)
- `pt-munic-pio-de-braga-cisic` → `subnational_government` (medium, `T0-EXA-VERIFIED`)
- `th-dot-knowledge` → `company` (medium, `T0-EXA-VERIFIED`)

### 7. Kasus ambigu yang diputuskan lewat Exa

| `id` | Keputusan | Dasar |
|---|---|---|
| `ad-csirt-ad-anc-ad` | `national_government` | ANC-AD adalah agensi keamanan siber nasional Andorra. |
| `kg-cert-kg` | `national_government` | CERT-KG adalah badan keamanan siber negara Kyrgyzstan; URL resmi kosong. |
| `br-usp-csirt` | `university` | USP adalah universitas; host awal `cert.br` hanya direktori. |
| `lt-vilnius-cyber-grid` | `subnational_government` | Berada di bawah administrasi Kotamadya Vilnius; host awal `first.org` hanya direktori. |
| `pt-munic-pio-de-braga-cisic` | `subnational_government` | Município de Braga; host awal `form.jotform.com`. |
| `br-itanha-m` | `subnational_government` | Kota Itanhaém, São Paulo; URL/domain kosong. |
| `th-dot-knowledge` | `company` | Dot-Knowledge adalah lembaga bimbingan belajar swasta; URL kosong. |
| `gb-jamieweb` | `open_source` | JamieWeb adalah proyek/blog keamanan pribadi; satu-satunya entri `open_source` di batch ini. |
| `ma-edu-cert-marwan` | `company` | EDU-CERT adalah CSIRT MARWAN, NREN Maroko — mengikuti konvensi NREN. |
| `ec-cedia-csirt` | `company` | CEDIA adalah NREN Ekuador (nirlaba swasta); domain entri mengarah ke situs INSPI, tetapi nama entri dan RFC2350 merujuk CSIRT CEDIA. |
| `de-dataport-cert-nord` | `company` | Dataport adalah *Anstalt des öffentlichen Rechts*; CERT Nord adalah layanan di dalamnya, bukan badan pemerintah terpisah. |
| `de-akdb` | `company` | Badan hukum publik penyedia TI untuk pemerintah kota, bukan pemerintah daerah itu sendiri. |
| `tw-tanet-cert` | `national_government` | TANet diawasi Kementerian Pendidikan Taiwan; jaringan akademik yang dijalankan negara. |
| `ba-csec-csirt` | `company` | CSEC berakar akademik/masyarakat sipil, bukan agensi pemerintah. |
| `lb-lebanon-cert` | `company` | Organisasi nirlaba relawan, bukan national CERT Lebanon. |
| `mo-mocert` | `company` | Dikelola Macau New Technologies Incubator Centre, bukan badan pemerintah. |
| `jp-tokyo-kyosai` | `company` | Asosiasi mutual-aid statuter (nirlaba), bukan departemen pemerintah Tokyo. |
| `ph-pcssd` | `national_government` | Philippine Commission on Sports Scuba Diving adalah komisi nasional. |
| `za-cshub-csirt-report-an-incident` | `national_government` | CSHUB-CSIRT adalah CSIRT nasional Afrika Selatan. |
| `tr-yerebatan-sarn-c-basilica-cistern` | `national_government` | Dikelola Kementerian Kebudayaan dan Pariwisata Republik Türkiye. |

### 8. Perusahaan/swasta yang diverifikasi

`ci-jelogo`, `ma-datasouv-ma`, `ma-sahha-ma`, `om-mithaq`, `lk-invorg`, `py-infodoc`, `tn-go2-tn`, `tn-jortia`, `id-ksig-csirt`, `kz-kazakhstan-invest-gov-kz-cluster`, `dz-algeria-certify-tkawen` → `company`, dengan bukti URL pada kolom `evidence`.

## Entri `low` / fallback

Tidak ada entri yang tersisa pada `low` atau `FALLBACK-COMPANY-REVIEW`. Seluruh entri memperoleh minimal `medium` setelah TLD, kata kunci, override terdokumentasi, atau verifikasi Exa. Aturan `FALLBACK-COMPANY-REVIEW` tetap didefinisikan pada algoritma dan akan terpakai bila ada entri baru tanpa sinyal apa pun.

## Konsistensi dan keterbatasan

- Tidak ada perubahan pada `data/programs/*.json`; analisis bersifat read-only.
- Dua ID yang dikecualikan tidak muncul di CSV.
- Seluruh 541 baris memiliki `proposed_category` yang valid, `confidence` valid, `reason` tidak kosong, dan `evidence` tidak kosong.
- Beberapa domain sumber mengandung typo (mis. `olverhampton.gov.uk`, `hitehorsedc.gov.uk`); klasifikasi mengandalkan nama entri dan pola `*.gov.uk`.
- `ec-cedia-csirt` memiliki ketidaksesuaian domain/nama di data sumber; keputusan mengikuti nama entri dan RFC2350 CEDIA, bukan domain INSPI.
- Kategori `open_source` hanya berisi satu entri pada batch ini karena sebagian besar entri pasif adalah organisasi/government/CERT, bukan proyek perangkat lunak.

## Lampiran — entri yang diverifikasi dengan Exa

Total 96 entri: 10 Tier-0 dan 86 Tier-3. Kolom bukti berisi URL sumber atau deskripsi bukti; nilai lengkap juga ada pada kolom `evidence` CSV.

| `id` | Kategori | Bukti |
|---|---|---|
| `ad-csirt-ad-anc-ad` | `national_government` | https://www.govern.ad/ca/w/l-agencia-nacional-de-ciberseguretat-d-andorra-inicia-el-seus-serveis-amb-l-objectiu-de-vetllar-per-les-administracions-empreses-i-ciutadania-a-l-entorn-digital-1 |
| `br-itanha-m` | `subnational_government` | https://www.itanhaem.sp.gov.br/ |
| `br-trf1` | `national_government` | https://trf1.jus.br/trf1/memoria-institucional/apresentacao |
| `br-tst` | `national_government` | https://www.tst.jus.br/ |
| `br-usp-csirt` | `university` | https://www.security.usp.br/ |
| `dz-algeria-certify-tkawen` | `company` | https://tkawen.com/en |
| `kg-cert-kg` | `national_government` | https://cert.gov.kg/en/ |
| `lt-vilnius-cyber-grid` | `subnational_government` | https://vilnius.lt/struktura-ir-kontaktai/vilnius-cyber-grid-kibernetinio-saugumo-virtuali-darbo-grupe |
| `pt-munic-pio-de-braga-cisic` | `subnational_government` | https://www.cm-braga.pt/ |
| `th-dot-knowledge` | `company` | https://www.dotknowledgeth.com/about |
| `am-am-cert` | `national_government` | https://am-cert.am/files/AM-CERT_RFC2350_EN.pdf |
| `ar-csirt-c-rdoba` | `company` | https://csirtcordoba.ar/index.html |
| `at-cert-at` | `national_government` | https://www.cert.at/en/about-us/ |
| `ba-csec-csirt` | `company` | https://www.csec.ba/about |
| `bd-land-gov-bd` | `national_government` | https://land.gov.bd/ |
| `bj-bjcsirt-asin` | `national_government` | https://csirt.bj/bjcsirt-rfc2350-en/ |
| `br-ati-pe` | `subnational_government` | https://www.ati.pe.gov.br/transparencia-url/informacoes-institucionais |
| `br-cefet-rj` | `university` | https://www.cefet-rj.br/index.php/apresentacao |
| `br-tjdft-etir` | `subnational_government` | https://www.tjdft.jus.br/ |
| `br-tjgo` | `subnational_government` | https://www.tjgo.jus.br/ |
| `br-tjrj-deseg` | `subnational_government` | https://www.tjrj.jus.br/ |
| `br-ufg` | `university` | https://ufg.br/p/26910-apresentacao-ufg |
| `br-ufrgs-tri` | `university` | https://www.ufrgs.br/site/a-ufrgs/apresentacao/ |
| `br-unifor` | `university` | https://unifor.br/sobre-a-unifor |
| `bw-botswana-csirt` | `national_government` | https://www.cirt.org.bw/about |
| `cg-pssn-congo-vulnerability-reporting` | `national_government` | https://pssn.cg/pssn-lab/pssn/ |
| `cl-anci` | `national_government` | https://anci.gob.cl/quienes-somos/mision-y-objetivos/ |
| `cm-cirt-cm-antic` | `national_government` | https://cirt.cm/notre-mission/ |
| `cv-csirt-rtpe-nosi` | `national_government` | https://csirt.gov.cv/ |
| `de-akdb` | `company` | https://www.akdb.de/unternehmen/ |
| `de-dataport-cert-nord` | `company` | https://www.dataport.de/impressum/ |
| `dz-dz-cert-cerist` | `national_government` | https://www.cerist.dz/index.php/en/rechercheetdevelop-en/147-projets-de-recherche-innovants/537-dz-cert-algerian-computer-emergency-response-team.html |
| `eg-eg-cert` | `national_government` | https://egcert.eg/about-us/ |
| `es-ccn-cert` | `national_government` | https://www.ccn-cert.cni.es/es/sobre-nosotros.html |
| `fi-helsinki` | `subnational_government` | https://www.hel.fi/en/decision-making/city-organisation |
| `fr-breizh-cyber` | `subnational_government` | https://breizhcyber.bzh/mentions-legales/ |
| `fr-centre-cyber-du-pacifique` | `company` | https://centrecyberpacifique.nc/qui-sommes-nous/ |
| `fr-csirt-atlantic-accyb` | `company` | https://www.accyb.org/fr |
| `fr-csirt-bourgogne-franche-comt` | `subnational_government` | https://www.csirt-bfc.fr/mentions-legales/ |
| `fr-csirt-cybercorsica` | `subnational_government` | https://cyber.corsica/ |
| `fr-csirt-hauts-de-france` | `company` | https://csirt-hdf.fr/politique-de-confidentialite/ |
| `fr-csirt-la-r-union-cyber-r-union` | `subnational_government` | https://www.cyber-reunion.fr/mentions-legales/ |
| `fr-cyber-occ` | `company` | https://cyberocc.com/mentions-legales/ |
| `fr-cyber-ponse-centre-val-de-loire` | `subnational_government` | https://cybereponse.fr/mentions-legales.html |
| `fr-grand-est-cybers-curit` | `company` | https://www.cybersecurite.grandest.fr/mentions-legales/ |
| `fr-mus-e-du-louvre` | `national_government` | https://www.louvre.fr/l-etablissement-public |
| `fr-sipf-dsi-polyn-sie-fran-aise` | `subnational_government` | https://www.service-public.pf/dsi/mentions-legales-du-site-sipf/ |
| `fr-urgence-cyber-le-de-france` | `subnational_government` | https://www.iledefrance.fr/urgence-cyber-ile-de-france |
| `fr-urgence-cyber-r-gion-sud` | `subnational_government` | https://www.maregionsud.fr/actualites/detail/a-la-pointe-de-la-cybersecurite |
| `gb-national-records-of-scotland` | `subnational_government` | https://www.nrscotland.gov.uk/about-us |
| `gb-jamieweb` | `open_source` | https://www.jamieweb.net/contact/ |
| `gm-gmcsirt` | `national_government` | https://gmcsirt.gm/about/ |
| `hk-hkcert` | `national_government` | https://www.hkcert.org/about-us/mission |
| `hk-hku-its` | `university` | https://its.hku.hk/kb/information-technology-services-guide/ |
| `id-padang-jdih` | `subnational_government` | https://jdih.padang.go.id/ |
| `ie-irish-centre-for-high-end-computing-ichec` | `university` | https://www.ichec.ie/about |
| `is-cert-is` | `national_government` | https://cert.is/um-okkur/rfc-2350/ |
| `jo-jordan` | `national_government` | https://ncsc.jo/ |
| `jp-hiroshima-kouiki-rengo` | `subnational_government` | https://www.kouiki-hiroshima.jp/rengou/index.html |
| `jp-tokyo-kyosai` | `company` | https://www.kyosai.metro.tokyo.jp/outline/tihoukoumuin/tihoukoumuinn.php |
| `lb-lebanon-cert` | `company` | https://lebanoncert.org/en/blog/story_mission |
| `lk-pdasl` | `national_government` | https://pdasl.gov.lk/about-us/ |
| `ls-ls-comcsirt` | `national_government` | https://comcsirt.ls/about/ |
| `ma-carcs` | `subnational_government` | https://carcs.gov.ma/ |
| `ml-ml-cert` | `national_government` | https://www.mlcert.ml |
| `mm-mmcert` | `national_government` | https://www.mmcert.org.mm/en/about-us |
| `mn-mncert-cc-mongolia` | `national_government` | https://mncert.org/ |
| `mo-mocert` | `company` | https://mocert.org/index.php?lang=tw |
| `mx-unam-cert` | `university` | https://www.unam.mx/acerca-de-la-unam |
| `mz-ncsirt-mz-intic` | `national_government` | https://ncsirt.mz/sobre/ |
| `np-nagarik-app-helpdesk` | `national_government` | https://doit.gov.np/ |
| `pa-csirt-panam` | `national_government` | https://cert.pa/?page_id=33 |
| `pg-pngcert` | `national_government` | https://www.pngcert.org.pg/about/ |
| `ph-pcssd` | `national_government` | https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/11/53242 |
| `pt-ipv-viseu` | `university` | https://ipv.pt/portal-integradoipv-apresentacao/ |
| `rs-srb-cert-govcert-rs` | `national_government` | https://www.cert.rs/en/stranica/57-O+Nacionalnom+CERT-u.html |
| `sc-cert-sc` | `national_government` | https://cert-sc.sc/rfc-2350/ |
| `sd-nile-health-sudan` | `subnational_government` | https://nilehealth.gov.sd/ |
| `sd-nile-planning-sudan` | `subnational_government` | https://presidency.gov.sd/states-of-Sudan/River-Nile |
| `sd-sudan-cert` | `national_government` | https://tpra.gov.sd/en/projects/sudan-cert/ |
| `sn-csirt-universitaire-du-s-n-gal` | `university` | https://www.csirt-universitaire.sn/ |
| `sn-sncsirt` | `national_government` | https://stcc-ssi.sn/les-directions/ |
| `sr-sur-csirt` | `national_government` | https://csirt.sr/cyber-security-october-month/ |
| `sz-szcirt` | `national_government` | https://ncsirt.org.sz/who-we-are/ |
| `td-ansice` | `national_government` | https://ansice.td/ |
| `th-thaicert-ncert-incident-coordination` | `national_government` | https://www.thaicert.or.th/en/about-thaicert/ |
| `tn-tuncert-ancs` | `national_government` | https://ancs.tn/fr/tuncert |
| `tr-yerebatan-sarn-c-basilica-cistern` | `national_government` | https://yerebatansarnici.gov.tr/en/ |
| `tw-tanet-cert` | `national_government` | http://cert.tanet.edu.tw/prog/aboutus-eng.php |
| `ug-cert-ug-cc-nita-u` | `national_government` | https://cert.ug/about-us |
| `ug-ucc-cert` | `national_government` | https://www.ug-cert.ug/ |
| `us-ironwood` | `subnational_government` | https://ironwoodmi.gov/ |
| `us-pierce` | `subnational_government` | https://piercecolo.gov/ |
| `us-txdmv` | `subnational_government` | https://www.txdmv.gov/about-us |
| `us-zero-waste-sonoma` | `subnational_government` | https://zerowastesonoma.gov/about |
| `uz-uzcert` | `national_government` | https://uzcert.uz/en/about/ |
