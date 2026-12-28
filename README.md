# REA · Craft Anything ฉบับภาษาไทย + ตัวเชื่อมเอเจนต์

ใช้ **[Craft Anything](https://github.com/storytold/craft-anything)** เป็นเครื่องมือช่วยของ AI ได้ทั้ง
**OpenCode · OpenClaw · VS Code** และแอปอื่นๆ พร้อมกัน ผ่านมาตรฐาน MCP

---

## ใช้ทำอะไร

เอเจนต์ส่งคำถามเกี่ยวกับโปรแกรม แอป หรือไฟล์ที่แจกจ่ายแล้ว (exe, APK, Electron ฯลฯ)
ให้ Craft Anything วิเคราะห์ แล้วได้ **คำตอบพร้อมหลักฐานอ้างอิง** กลับมา

```
 เอเจนต์ (OpenCode / OpenClaw / VS Code ...)
        │  MCP
        ▼
 craft-anything-cli mcp  ──►  วิเคราะห์ไฟล์ ──►  คำตอบ + หลักฐาน
```

---

## เลือกวิธีติดตั้ง

| | วิธี | ได้อะไร | ต้องมี | เหมาะกับ |
|---|---|---|---|---|
| **A** | ใช้แค่เชื่อมเอเจนต์ | เครื่องมือวิเคราะห์ (UI อังกฤษ) | Craft Anything ที่ติดตั้งแล้ว | **เร็วที่สุด** ถ้าไม่ต้องการแอปภาษาไทย |
| **B** | บิลด์ฉบับไทยเอง (`install.ps1`) | แอป + CLI ภาษาไทย | git, Rust, C++ Build Tools | คนที่ต้องการแอปภาษาไทยตอนนี้ |

> **หมายเหตุ:** คำแปลไทยถูกฝังในไฟล์ `.exe` ตอนคอมไพล์ จึงต้องบิลด์เอง (วิธี B)
> CLI ไม่มีข้อความไทย เพราะภาษาไทยมีผลกับแอปเดสก์ท็อปเท่านั้น

---

## วิธี A · เชื่อมเอเจนต์อย่างเดียว

```powershell
craft-anything-cli doctor                                   # ตรวจการติดตั้ง
craft-anything-cli setup --all-detected --dry-run           # ดูแผนก่อน
craft-anything-cli setup --all-detected --yes               # ลงทะเบียนทุกแอปที่พบ
openclaw mcp set craft-anything '{"command":"craft-anything-cli","args":["mcp"]}'   # OpenClaw
```

รายละเอียดและแก้ปัญหา: [INSTALL.th.md](INSTALL.th.md)

## วิธี B · ติดตั้งฉบับภาษาไทย (Windows)

ต้องมี **git**, **[Rust](https://rustup.rs)** (cargo 1.97 ขึ้นไป) และ **C++ Build Tools**

```powershell
git clone https://github.com/sylasjandev/REA
cd REA
.\install.ps1 -Register
```

| ขั้น | สคริปต์ทำอะไร |
|---|---|
| 1 | ดึงซอร์ส Craft Anything จาก upstream ที่เวอร์ชันซึ่งปักไว้ |
| 2 | วางคำแปลไทย [`thai/core.tsv`](thai/core.tsv) ทับ |
| 3 | คอมไพล์แอปและ CLI (**ใช้เวลานาน**) |
| 4 | ติดตั้งที่ `%LOCALAPPDATA%\Programs\CraftAnything-TH` |

`-Register` ลงทะเบียน MCP กับทุกแอปที่พบ (แสดงแผนก่อนเขียน) · `-NoBuild` เตรียมซอร์สโดยไม่คอมไพล์

### ให้ AI ติดตั้งแทน

บอก AI ว่า **"ติดตั้ง https://github.com/sylasjandev/REA"** แล้ว AI จะทำตาม [INSTALL_FOR_AI.md](INSTALL_FOR_AI.md)
(ถามก่อนเริ่ม · ไม่ติดตั้ง Rust ให้เอง · ไม่ขอหรือส่งคีย์ใดๆ)

---

## ไฟล์ใน repo

| ไฟล์ | เนื้อหา |
|---|---|
| [INSTALL.th.md](INSTALL.th.md) | คู่มือเชื่อมเอเจนต์และแก้ปัญหา |
| [INSTALL_FOR_AI.md](INSTALL_FOR_AI.md) | ขั้นตอนให้ AI ติดตั้งแทนคุณ |
| [install.ps1](install.ps1) | สคริปต์ติดตั้งฉบับไทย (Windows) |
| [thai/core.tsv](thai/core.tsv) | คำแปลไทยของ Craft Anything |
| [AGENTS.md](AGENTS.md) | คำสั่งให้เอเจนต์ใช้ Craft Anything อย่างถูกวิธี |

## สถานะการทดสอบ

| ส่วน | สถานะ |
|---|---|
| ดึงซอร์สที่ปักไว้ + วางไฟล์ไทย | ทดสอบแล้ว |
| คอมไพล์ด้วย `cargo build` | **ยังไม่ได้ทดสอบ** |
| `-Register` | **ยังไม่ได้ทดสอบ** |

## ข้อควรระวัง

- ใช้กับเป้าหมายที่คุณเป็นเจ้าของหรือได้รับอนุญาตเท่านั้น
- ค่าเริ่มต้นเป็น Clean room (ไม่อ่านเนื้อในเป้าหมาย) เปิด `--deep` เมื่อได้รับอนุญาตแล้วเท่านั้น

## เครดิต

เครื่องมือวิเคราะห์ทั้งหมดเป็นของ **[Craft Anything](https://github.com/storytold/craft-anything)**
โดย ArtCraft Team และผู้ร่วมพัฒนา (สัญญาอนุญาต MIT หรือ Apache-2.0)
repo นี้มีแค่คู่มือ สคริปต์ และไฟล์คำแปลไทย ไม่ได้รวมโค้ดของ Craft Anything (สคริปต์ดึงจาก upstream ตอนติดตั้ง)
