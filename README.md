# REA

ชุดคู่มือสั้นๆ สำหรับให้ **OpenCode** และ **OpenClaw** เรียกใช้ **Craft Anything** เป็นเครื่องมือช่วยวิเคราะห์ซอฟต์แวร์

## ใช้ทำอะไร

เอเจนต์ส่งคำถามเกี่ยวกับโปรแกรม แอป หรือไฟล์ที่แจกจ่ายแล้ว (exe, APK, Electron ฯลฯ) ไปให้ Craft Anything วิเคราะห์
แล้วได้คำตอบพร้อมหลักฐานอ้างอิงกลับมา โดยเชื่อมผ่าน MCP (`craft-anything-cli mcp`)

## ติดตั้งแบบเร็ว

บอก AI ว่า **"ติดตั้ง https://github.com/sylasjandev/REA"** แล้ว AI จะทำตาม [INSTALL_FOR_AI.md](INSTALL_FOR_AI.md)
หรือรันเองบน Windows (ต้องมี git และ Rust):

```powershell
git clone https://github.com/sylasjandev/REA
cd REA
.\install.ps1 -Register
```

สคริปต์ดึงซอร์ส Craft Anything เวอร์ชันที่ปักไว้ ใส่คำแปลไทยของเรา แล้วคอมไพล์แอปกับ CLI
(`-Register` ลงทะเบียนกับทุกแอปที่พบ เช่น OpenCode, VS Code, OpenClaw ให้ด้วย) คอมไพล์ใช้เวลานาน

ถ้ามี Craft Anything อยู่แล้วและอยากแค่เชื่อมกับเอเจนต์ ดู [INSTALL.th.md](INSTALL.th.md)

## ไฟล์

| ไฟล์ | เนื้อหา |
|---|---|
| [INSTALL.th.md](INSTALL.th.md) | วิธีติดตั้งและแก้ปัญหา |
| [INSTALL_FOR_AI.md](INSTALL_FOR_AI.md) | ขั้นตอนให้ AI ติดตั้งแทนคุณ |
| [install.ps1](install.ps1) | สคริปต์ติดตั้งฉบับภาษาไทย (Windows) |
| [thai/core.tsv](thai/core.tsv) | คำแปลไทยของ Craft Anything |
| [AGENTS.md](AGENTS.md) | คำสั่งให้เอเจนต์ใช้ Craft Anything อย่างถูกวิธี |

## เครดิต

เครื่องมือวิเคราะห์ทั้งหมดเป็นของ **[Craft Anything](https://github.com/storytold/craft-anything)**
โดย ArtCraft Team และผู้ร่วมพัฒนา (สัญญาอนุญาต MIT หรือ Apache-2.0)
repo นี้มีแค่คู่มือ สคริปต์ และไฟล์คำแปลไทย ไม่ได้รวมโค้ดของ Craft Anything (สคริปต์ดึงจาก upstream ตอนติดตั้ง)

ใช้กับเป้าหมายที่คุณเป็นเจ้าของหรือได้รับอนุญาตเท่านั้น
