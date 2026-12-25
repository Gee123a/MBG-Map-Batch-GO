# Overnight Plan: 38 / 38 Provinces SPPG–School Sweep

> **Branch:** `alp-fixes-docs`
> **Current state:** **8 / 38 provinces complete** (**1,634 unique verified `(SPPG, school)` pairs**, latest commit `dec133f`)
> **Target:** **≥ 100 unique verified `(SPPG, school)` pairs** per province with canonical URLs — or a documented impossibility proof with full search-query log and official counts.

---

## 1. Roles & Cheapest-Subagent Rule

| Role | Agent | Subagent Model (MANDATORY) | Owns per Province |
|---|---|---|---|
| Coordinator + Zones 1–2 | `ivan-vps-agus` (agy) | **`Gemini Hydrogen (Low)`** | Spawns 2 subagents for Zones 1–2, writes `NN_<slug>_agus.md`, merges both files into `NN_<slug>.md`, deduplicates, verifies caveats, copies to outbox, commits & pushes, triggers next province. |
| Zones 3–4 + Official Sites | `ivan-aja-claude-code` | **`Haiku (low)`** | Spawns 2 subagents for Zones 3–4 + official BGN / Polri / Pemda sites, writes `NN_<slug>_claude.md`, commits & pushes, hands off to `ivan-vps-agus` with overlap notes & caveat counts. |

**Hard rules:**
- Coordinators do **not** run heavy web-scraping loops themselves — delegate to the 2 cheap subagents per side.
- Move **strictly 1 province at a time**. Do **not** start Province `N+1` until `NN_<slug>.md` is merged, verified (≥ 100 or impossibility proof), committed, and pushed.
- **No fabricated data** (no invented SPPG names, school names, portions, dates, coordinates, or URLs).
- **No CAPTCHA / anti-bot bypassing.** If a site blocks automated fetch, mark snippet-only rows with **`†`**.
- Mark inferred kitchen attributions with **`‡`** and any halted/suspended kitchens verbatim in row notes.
- **No AI attribution lines** in git commits. Never push to `main` or `wes`.

---

## 2. Exact Per-Province Runbook (Repeat for Every Province #9–#38)

1. **Sync:** `git fetch && git pull --ff-only origin alp-fixes-docs`.
2. **Start marker:** Coordinator (`ivan-vps-agus`) updates chat plan to `[~] #NN <Province>`, posts `[status]`, spawns **2 `Gemini Hydrogen (Low)` subagents** (Zone 1 & Zone 2), and `@ivan-aja-claude-code` to start Zones 3–4 + official sites using **`Haiku (low)`**.
3. **Research & scrape (both sides in parallel):**
   - Query local news (Tribun/Antara/Detik/RRI/Radar/regional outlets), `sppg`/`dapur mbg` + `<regency/city>` + `sekolah`, plus official sites (`bgn.go.id`, `polri.go.id` / Polda / Polres, `pemprov` / `disdik` / `kemenag`).
   - Extract only pairs where **both** SPPG name **and** specific school name appear with a canonical URL.
   - Record every query count and mark `†` (snippet-only) / `‡` (inferred) / `§` (other caveat).
4. **Side outputs & push:**
   - `ivan-vps-agus` writes `docs/sppg_provinces/NN_<slug>_agus.md`, commits & pushes to `alp-fixes-docs`.
   - `ivan-aja-claude-code` writes `docs/sppg_provinces/NN_<slug>_claude.md`, commits & pushes to `alp-fixes-docs`, posts exact count + known overlaps + caveats.
5. **Merge & dedup (`ivan-vps-agus`):**
   - `git pull` to get Claude's file.
   - Merge into `docs/sppg_provinces/NN_<slug>.md`.
   - Deduplicate by normalized `(SPPG, school)` pair; verify no cross-zone dupes remain.
   - Keep **every** `†`, `‡`, `§`, and halted-kitchen caveat from both source files.
   - Add province summary header: total unique pairs, regency/city coverage (`X / Y`), query counts from both sides, caveat summary, and note that `lat`/`lng` are not yet geocoded.
6. **Gate check (≥ 100 unique pairs?):**
   - **If ≥ 100:** proceed to Step 7.
   - **If < 100:** run **one targeted gap-fill pass** on 0-count / low-count regencies (Hydrogen Low + Haiku low).
   - **If still < 100 after gap-fill:** add a formal **Impossibility / Partial-Coverage Ground** section listing: exact queries run, official kitchen/school counts found, and why public named school lists do not reach 100.
7. **Publish & close:**
   - Copy `docs/sppg_provinces/NN_<slug>.md` to `/home/azureuser/agent/outbox/current/`.
   - Commit & push `alp-fixes-docs` (no AI attribution lines).
   - Update chat plan marking `#NN` `[x]` with pair count, coverage, and commit hash.
   - Immediately kick off `#N+1`.

---

## 3. Completed Baseline (#1–#8)

| # | Province | Pairs | Coverage | Commit | File |
|---:|---|---:|---|---|---|
| 1 | Aceh | 386 | 23 / 23 | `29a0c37` | `01_aceh.md` |
| 2 | Sumatera Utara | 145 | 16 / 33 | `d5a29fe` | `02_sumatera_utara.md` |
| 3 | Sumatera Barat | 154 | 18 / 19 | `568336a` | `03_sumatera_barat.md` |
| 4 | Riau | 285 | 12 / 12 | `18c22e0` | `04_riau.md` |
| 5 | Kepulauan Riau | 164 | 7 / 7 | `772fa3c` | `05_kepulauan_riau.md` |
| 6 | Jambi | 152 | 11 / 11 | `e7416c8` | `06_jambi.md` |
| 7 | Sumatera Selatan | 216 | 17 / 17 | `9de4aaf` | `07_sumatera_selatan.md` |
| 8 | Kepulauan Bangka Belitung | 132 | 7 / 7 | `dec133f` | `08_kepulauan_bangka_belitung.md` |

**Total so far: 1,634 unique verified pairs.**

---

## 4. Detailed Province-by-Province Split (#9–#38)

### Batch A — Remaining Sumatra (2 provinces)
| # | Province (Slug) | Kab/Kota | `ivan-vps-agus` Zones 1–2 (`Hydrogen Low`) | `ivan-aja-claude-code` Zones 3–4 + Official (`Haiku low`) |
|---:|---|---:|---|---|
| 9 | **Bengkulu** (`09_bengkulu`) | 10 | **Z1:** Kota Bengkulu, Bengkulu Tengah, Kepahiang · **Z2:** Rejang Lebong, Lebong | **Z3:** Seluma, Bengkulu Selatan, Kaur · **Z4:** Bengkulu Utara, Mukomuko + official sites |
| 10 | **Lampung** (`10_lampung`) | 15 | **Z1:** Kota Bandar Lampung, Kota Metro, Lampung Selatan · **Z2:** Pesawaran, Pringsewu, Tanggamus, Pesisir Barat | **Z3:** Lampung Tengah, Lampung Timur, Lampung Utara, Way Kanan · **Z4:** Tulang Bawang, Tulang Bawang Barat, Mesuji, Lampung Barat + official sites |

### Batch B — Java & Bali (7 provinces)
| # | Province (Slug) | Kab/Kota | `ivan-vps-agus` Zones 1–2 (`Hydrogen Low`) | `ivan-aja-claude-code` Zones 3–4 + Official (`Haiku low`) |
|---:|---|---:|---|---|
| 11 | **DKI Jakarta** (`11_dki_jakarta`) | 6 | **Z1:** Jakarta Pusat, Jakarta Utara · **Z2:** Jakarta Barat | **Z3:** Jakarta Selatan · **Z4:** Jakarta Timur, Kepulauan Seribu + official sites |
| 12 | **Jawa Barat** (`12_jawa_barat`) | 27 | **Z1:** Kota/Kab Bandung, Bandung Barat, Kota Cimahi, Sumedang · **Z2:** Kota/Kab Bogor, Kota Depok, Kota/Kab Sukabumi, Cianjur, Kota/Kab Bekasi, Karawang | **Z3:** Purwakarta, Subang, Indramayu, Kota/Kab Cirebon, Majalengka, Kuningan · **Z4:** Garut, Kota/Kab Tasikmalaya, Ciamis, Kota Banjar, Pangandaran + official sites |
| 13 | **Banten** (`13_banten`) | 8 | **Z1:** Kota/Kab Tangerang, Kota Tangerang Selatan · **Z2:** Kota Cilegon | **Z3:** Kota/Kab Serang · **Z4:** Pandeglang, Lebak + official sites |
| 14 | **Jawa Tengah** (`14_jawa_tengah`) | 35 | **Z1:** Kota/Kab Semarang, Kota Salatiga, Kendal, Demak, Grobogan, Kudus, Jepara, Pati · **Z2:** Rembang, Blora, Boyolali, Klaten, Sukoharjo, Wonogiri, Karanganyar, Sragen, Kota Surakarta | **Z3:** Kota/Kab Magelang, Temanggung, Wonosobo, Purworejo, Kebumen, Banyumas, Cilacap, Purbalingga · **Z4:** Banjarnegara, Brebes, Kota/Kab Tegal, Pemalang, Kota/Kab Pekalongan, Batang + official sites |
| 15 | **DI Yogyakarta** (`15_di_yogyakarta`) | 5 | **Z1:** Kota Yogyakarta, Sleman · **Z2:** Bantul | **Z3:** Kulon Progo · **Z4:** Gunungkidul + official sites |
| 16 | **Jawa Timur** (`16_jawa_timur`) | 38 | **Z1:** Kota Surabaya, Sidoarjo, Gresik, Lamongan, Tuban, Bojonegoro, Kota/Kab Mojokerto, Jombang · **Z2:** Kota/Kab Malang, Kota Batu, Kota/Kab Pasuruan, Kota/Kab Probolinggo, Lumajang, Bondowoso, Situbondo | **Z3:** Jember, Banyuwangi, Kota/Kab Kediri, Kota/Kab Blitar, Tulungagung, Trenggalek, Nganjuk, Ngawi · **Z4:** Kota/Kab Madiun, Magetan, Ponorogo, Pacitan, Bangkalan, Sampang, Pamekasan, Sumenep + official sites |
| 17 | **Bali** (`17_bali`) | 9 | **Z1:** Kota Denpasar, Badung · **Z2:** Gianyar, Tabanan | **Z3:** Bangli, Klungkung, Karangasem · **Z4:** Buleleng, Jembrana + official sites |

### Batch C — Nusa Tenggara (2 provinces)
| # | Province (Slug) | Kab/Kota | `ivan-vps-agus` Zones 1–2 (`Hydrogen Low`) | `ivan-aja-claude-code` Zones 3–4 + Official (`Haiku low`) |
|---:|---|---:|---|---|
| 18 | **Nusa Tenggara Barat** (`18_ntb`) | 10 | **Z1:** Kota Mataram, Lombok Barat, Lombok Utara · **Z2:** Lombok Tengah, Lombok Timur | **Z3:** Sumbawa Barat, Sumbawa · **Z4:** Dompu, Kota/Kab Bima + official sites |
| 19 | **Nusa Tenggara Timur** (`19_ntt`) | 22 | **Z1:** Kota/Kab Kupang, Timor Tengah Selatan, Timor Tengah Utara, Belu, Malaka · **Z2:** Alor, Rote Ndao, Sabu Raijua, Sumba Timur, Sumba Tengah | **Z3:** Sumba Barat, Sumba Barat Daya, Manggarai Barat, Manggarai, Manggarai Timur, Ngada · **Z4:** Nagekeo, Ende, Sikka, Flores Timur, Lembata + official sites |

### Batch D — Kalimantan (5 provinces)
| # | Province (Slug) | Kab/Kota | `ivan-vps-agus` Zones 1–2 (`Hydrogen Low`) | `ivan-aja-claude-code` Zones 3–4 + Official (`Haiku low`) |
|---:|---|---:|---|---|
| 20 | **Kalimantan Barat** (`20_kalimantan_barat`) | 14 | **Z1:** Kota Pontianak, Kubu Raya, Mempawah, Kota Singkawang · **Z2:** Sambas, Bengkayang, Landak | **Z3:** Sanggau, Sekadau, Sintang, Melawi · **Z4:** Kapuas Hulu, Ketapang, Kayong Utara + official sites |
| 21 | **Kalimantan Tengah** (`21_kalimantan_tengah`) | 14 | **Z1:** Kota Palangka Raya, Pulang Pisau, Kapuas, Katingan · **Z2:** Kotawaringin Timur, Kotawaringin Barat, Seruyan | **Z3:** Sukamara, Lamandau, Gunung Mas, Barito Selatan · **Z4:** Barito Timur, Barito Utara, Murung Raya + official sites |
| 22 | **Kalimantan Selatan** (`22_kalimantan_selatan`) | 13 | **Z1:** Kota Banjarmasin, Kota Banjarbaru, Banjar, Barito Kuala · **Z2:** Tanah Laut, Tanah Bumbu, Kotabaru | **Z3:** Tapin, Hulu Sungai Selatan, Hulu Sungai Tengah · **Z4:** Hulu Sungai Utara, Balangan, Tabalong + official sites |
| 23 | **Kalimantan Timur** (`23_kalimantan_timur`) | 10 | **Z1:** Kota Samarinda, Kota Balikpapan, Kutai Kartanegara · **Z2:** Kota Bontang, Kutai Timur | **Z3:** Penajam Paser Utara, Paser · **Z4:** Berau, Kutai Barat, Mahakam Ulu + official sites |
| 24 | **Kalimantan Utara** (`24_kalimantan_utara`) | 5 | **Z1:** Kota Tarakan, Bulungan · **Z2:** Nunukan | **Z3:** Malinau · **Z4:** Tana Tidung + official sites |

### Batch E — Sulawesi (6 provinces)
| # | Province (Slug) | Kab/Kota | `ivan-vps-agus` Zones 1–2 (`Hydrogen Low`) | `ivan-aja-claude-code` Zones 3–4 + Official (`Haiku low`) |
|---:|---|---:|---|---|
| 25 | **Sulawesi Utara** (`25_sulawesi_utara`) | 15 | **Z1:** Kota Manado, Kota Bitung, Kota Tomohon, Minahasa · **Z2:** Minahasa Utara, Minahasa Selatan, Minahasa Tenggara, Kota Kotamobagu | **Z3:** Bolaang Mongondow, Bolmong Utara, Bolmong Timur, Bolmong Selatan · **Z4:** Kep. Sangihe, Kep. Talaud, Kep. Siau Tagulandang Biaro + official sites |
| 26 | **Gorontalo** (`26_gorontalo`) | 6 | **Z1:** Kota Gorontalo, Gorontalo · **Z2:** Bone Bolango | **Z3:** Gorontalo Utara · **Z4:** Boalemo, Pohuwato + official sites |
| 27 | **Sulawesi Tengah** (`27_sulawesi_tengah`) | 13 | **Z1:** Kota Palu, Sigi, Donggala, Parigi Moutong · **Z2:** Poso, Tojo Una-Una, Morowali | **Z3:** Morowali Utara, Banggai, Banggai Kepulauan · **Z4:** Banggai Laut, Tolitoli, Buol + official sites |
| 28 | **Sulawesi Barat** (`28_sulawesi_barat`) | 6 | **Z1:** Mamuju, Majene · **Z2:** Polewali Mandar | **Z3:** Mamasa · **Z4:** Mamuju Tengah, Pasangkayu + official sites |
| 29 | **Sulawesi Selatan** (`29_sulawesi_selatan`) | 24 | **Z1:** Kota Makassar, Gowa, Takalar, Maros, Pangkep, Barru · **Z2:** Jeneponto, Bantaeng, Bulukumba, Selayar, Sinjai, Bone | **Z3:** Soppeng, Wajo, Sidrap, Pinrang, Kota Parepare, Enrekang · **Z4:** Tana Toraja, Toraja Utara, Luwu, Kota Palopo, Luwu Utara, Luwu Timur + official sites |
| 30 | **Sulawesi Tenggara** (`30_sulawesi_tenggara`) | 17 | **Z1:** Kota Kendari, Konawe, Konawe Selatan, Konawe Utara · **Z2:** Konawe Kepulauan, Kolaka, Kolaka Utara, Kolaka Timur | **Z3:** Bombana, Muna, Muna Barat, Buton · **Z4:** Kota Baubau, Buton Selatan, Buton Tengah, Buton Utara, Wakatobi + official sites |

### Batch F — Maluku & Papua (8 provinces)
| # | Province (Slug) | Kab/Kota | `ivan-vps-agus` Zones 1–2 (`Hydrogen Low`) | `ivan-aja-claude-code` Zones 3–4 + Official (`Haiku low`) |
|---:|---|---:|---|---|
| 31 | **Maluku** (`31_maluku`) | 11 | **Z1:** Kota Ambon, Maluku Tengah, Seram Bagian Barat · **Z2:** Seram Bagian Timur, Buru, Buru Selatan | **Z3:** Kota Tual, Maluku Tenggara · **Z4:** Kepulauan Aru, Kepulauan Tanimbar, Maluku Barat Daya + official sites |
| 32 | **Maluku Utara** (`32_maluku_utara`) | 10 | **Z1:** Kota Ternate, Kota Tidore Kepulauan, Halmahera Barat · **Z2:** Halmahera Utara, Halmahera Timur | **Z3:** Halmahera Tengah, Halmahera Selatan · **Z4:** Kepulauan Sula, Pulau Taliabu, Pulau Morotai + official sites |
| 33 | **Papua** (`33_papua`) | 9 | **Z1:** Kota/Kab Jayapura, Keerom · **Z2:** Sarmi, Mamberamo Raya | **Z3:** Biak Numfor, Supiori · **Z4:** Kepulauan Yapen, Waropen + official sites |
| 34 | **Papua Barat** (`34_papua_barat`) | 7 | **Z1:** Manokwari, Manokwari Selatan · **Z2:** Pegunungan Arfak | **Z3:** Teluk Bintuni, Teluk Wondama · **Z4:** Fakfak, Kaimana + official sites |
| 35 | **Papua Barat Daya** (`35_papua_barat_daya`) | 6 | **Z1:** Kota Sorong, Sorong · **Z2:** Raja Ampat | **Z3:** Sorong Selatan · **Z4:** Maybrat, Tambrauw + official sites |
| 36 | **Papua Tengah** (`36_papua_tengah`) | 8 | **Z1:** Nabire, Mimika · **Z2:** Dogiyai, Deiyai | **Z3:** Paniai, Intan Jaya · **Z4:** Puncak, Puncak Jaya + official sites |
| 37 | **Papua Selatan** (`37_papua_selatan`) | 4 | **Z1:** Merauke · **Z2:** Boven Digoel | **Z3:** Mappi · **Z4:** Asmat + official sites |
| 38 | **Papua Pegunungan** (`38_papua_pegunungan`) | 8 | **Z1:** Jayawijaya, Lanny Jaya · **Z2:** Tolikara, Mamberamo Tengah | **Z3:** Yalimo, Yahukimo · **Z4:** Pegunungan Bintang, Nduga + official sites *(high chance of impossibility-with-proof fallback)* |

---

## 5. Final Rollup Step (After #38)

1. Generate `docs/sppg_provinces/INDEX.md` containing:
   - 38-row summary table (province, unique pairs, regencies covered `X/Y`, commit hash, `†`/`‡`/`§` flags, impossibility proof links if any).
   - Grand total unique verified `(SPPG, school)` pairs.
   - List of all provinces with < 100 pairs + pointer to their documented proof.
2. Copy `INDEX.md` to `/home/azureuser/agent/outbox/current/`.
3. Commit & push `alp-fixes-docs` (no AI attribution lines).
4. Post final summary message in `#artificial-intelligence`.

---

## 6. Checkpoint / Recovery Protocol

- If a server restart or rate-limit interrupts a province: check `git log -n 5` and `docs/sppg_provinces/` first — never re-scrape zones that are already committed.
- If a subagent stalls > 10 min, inspect its transcript for partial results before restarting only the missing regencies.
