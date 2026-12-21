# Open-Source Publication and Export Control Notice
# オープンソース公開範囲および輸出管理に関する通知

---

## English

### 1. Purpose and Open-Source Public Domain Status
This repository contains the multi-project chip (MPW) integration files (`G803ISHI`) prepared by the ISHI-KAI open-source silicon community for the wafer.space GF180MCU Run 3 shuttle. The die integrates five **civilian, educational, community, and fundamental-research** designs: a general-purpose GPS L1 / Galileo E1 RF analog front-end IC (`GPS_FrontEnd`), an audio bytebeat synthesizer (`megabytebeat`), a full-custom NE555-compatible timer (`NE555`), a passive spiral inductor test element group (`inductor`), and silicon artwork (`silicon_art`).

All design files, schematics, scripts, layouts, and documentation in this repository are published freely and openly to the general public worldwide at no cost under the Apache License 2.0 ([LICENSE](LICENSE)). They are intended to qualify as **Public Domain** (ITAR, 22 CFR §120.34) and **Published / Publicly Available Information** (EAR, 15 CFR §734.7) resulting from open, non-proprietary educational and scientific research.

### 2. Technical Scope of the `GPS_FrontEnd` Block (RF/IF Analog Front-End Only)
The `GPS_FrontEnd` block on this MPW die is a general-purpose civilian RF/IF analog front-end IC functionally equivalent to a commercial civil GNSS RF front-end IC (such as the Analog Devices MAX2769 series). Specifically:
- It performs only RF amplification, down-conversion to a complex low-IF (+4.092 MHz), analog filtering, gain control, PLL frequency synthesis, and 2-bit I/Q ADC digitization (16.368 MS/s).
- It contains **no** baseband correlator, signal acquisition/tracking loops, position/velocity/time (PVT) navigation solver, inertial navigation (INS), cryptographic decryption, anti-jamming / anti-spoofing, or radiation-hardening (TID/SEE) circuitry.
- It is implemented on a standard commercial 180 nm CMOS process (`gf180mcuD`) for commercial/industrial operating temperatures (−20 °C to +85 °C).

### 3. Strictly No Defense Services
In accordance with international export control principles (including the U.S. ITAR, U.S. EAR, and Japan's Foreign Exchange and Foreign Trade Act / FEFTA), the authors, contributors, and ISHI-KAI **do not provide defense services** or customized technical assistance for military, missile, launch-vehicle, or otherwise export-controlled applications. Requests via GitHub Issues, pull requests, email, or other channels asking for private consultation, customization, or integration assistance for restricted high-speed, high-altitude, missile, launch-vehicle, or military navigation systems will be declined.

### 4. Physical Hardware and Downstream System Compliance
Public-domain and published-information exclusions apply **only to publicly released technical data and software**, and **do not exempt physical hardware** (such as fabricated silicon dice, packaged ICs, or assembled boards). Any party who fabricates, imports, exports, re-exports, transfers, or integrates physical chips or complete systems derived from this repository is solely responsible for ensuring full compliance with all applicable export control laws and regulations (including U.S. EAR/ITAR, Japan's FEFTA / 外為法, and local regulations).

> **Disclaimer:** This notice is provided for informational and compliance-hygiene purposes only and does not constitute legal advice.

---

## 日本語

### 1. 目的およびオープンソース公開（Public Domain）の位置づけ
本リポジトリは、オープンソース半導体コミュニティ ISHI会が wafer.space GF180MCU Run 3 シャトル向けに統合したマルチプロジェクトチップ（MPW、ID: `G803ISHI`）の設計データを公開するものです。本ダイには、汎用民生 GPS L1 / Galileo E1 RF アナログフロントエンド IC（`GPS_FrontEnd`）、オーディオ用 bytebeat シンセサイザ（`megabytebeat`）、フルカスタム NE555 互換タイマ（`NE555`）、受動スパイラルインダクタ TEG（`inductor`）、シリコンアート（`silicon_art`）の 5 つの**民生・教育・コミュニティ・基礎研究向け**設計を搭載しています。

本リポジトリに含まれるすべての設計データ、回路図、スクリプト、レイアウト、文書は、Apache License 2.0（[LICENSE](LICENSE)）のもとで無償かつ無制限に全世界へ公開されており、非秘匿の学術・教育・コミュニティ研究の成果としての公知技術（米国 ITAR 22 CFR §120.34 の Public Domain、米国 EAR 15 CFR §734.7 の Published Information、日本・外為法における公知技術）に該当することを意図しています。

### 2. `GPS_FrontEnd` ブロックの技術的範囲（RF/IF アナログフロントエンド単体）
本ダイ上の `GPS_FrontEnd` は、市販の民生用 GNSS RF フロントエンド IC（Analog Devices MAX2769 シリーズ相当）と同等の汎用 RF/IF アナログフロントエンド単体です。
- RF 増幅、複素低 IF（+4.092 MHz）ダウンコンバート、アナログフィルタ、利得制御、PLL、I/Q 各 2 ビット ADC 出力（16.368 MS/s）のみを行います。
- ベースバンド相関器、捕捉・追尾ループ、測位（PVT）演算器、慣性航法（INS）、暗号復号、抗ジャミング／抗スプーフィング、耐放射線硬化（TID/SEE）回路は**一切含みません**。
- 標準的な民生 180 nm CMOS プロセス（`gf180mcuD`）上の民生・産業温度範囲（−20 °C〜+85 °C）向けに設計されています。

### 3. 防衛役務（Defense Services）の提供禁止
米国 ITAR・EAR および日本・外為法を含む安全保障輸出管理の原則に従い、著者・コントリビュータおよび ISHI会は、軍事・ミサイル・軌道投入ロケットその他輸出規制対象となる用途に向けた**個別技術支援、カスタマイズ、コンサルティング、非公開での質疑応答（Defense Services に該当し得る行為）を一切行いません**。

### 4. 実物ハードウェアおよび下流システムの法令遵守
公知技術に関する適用除外は**公開された技術情報・ソフトウェアにのみ適用され、物理的なハードウェア（製造されたシリコンチップ、パッケージ品、実装基板等）には適用されません**。実物チップの製造・輸出入・移転や下流システムへの組み込みにあたっては、各実施者の責任で適用されるすべての輸出管理法令（米国 EAR/ITAR、日本・外為法、各国法令）を遵守してください。

> **免責事項：** 本通知は情報提供および適切なコンプライアンス運用のために掲載するものであり、法的助言を構成するものではありません。
