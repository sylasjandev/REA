# REA

ชุดคู่มือสั้นๆ สำหรับให้ **OpenCode** และ **OpenClaw** เรียกใช้ **Craft Anything** เป็นเครื่องมือช่วยวิเคราะห์ซอฟต์แวร์

## ใช้ทำอะไร

เอเจนต์ส่งคำถามเกี่ยวกับโปรแกรม แอป หรือไฟล์ที่แจกจ่ายแล้ว (exe, APK, Electron ฯลฯ) ไปให้ Craft Anything วิเคราะห์
แล้วได้คำตอบพร้อมหลักฐานอ้างอิงกลับมา โดยเชื่อมผ่าน MCP (`craft-anything-cli mcp`)

## เริ่มใช้ใน 3 ขั้น

1. ติดตั้ง Craft Anything แล้วเช็ก: `craft-anything-cli doctor`
2. ลงทะเบียนกับเอเจนต์ (ดู [INSTALL.th.md](INSTALL.th.md))
   - OpenCode: `craft-anything-cli setup --client opencode --yes`
   - OpenClaw: `openclaw mcp set craft-anything '{"command":"craft-anything-cli","args":["mcp"]}'`
3. วาง [AGENTS.md](AGENTS.md) ไว้ในโปรเจกต์ แล้วสั่งงานเอเจนต์ได้เลย

## ไฟล์

| ไฟล์ | เนื้อหา |
|---|---|
| [INSTALL.th.md](INSTALL.th.md) | วิธีติดตั้งและแก้ปัญหา |
| [AGENTS.md](AGENTS.md) | คำสั่งให้เอเจนต์ใช้ Craft Anything อย่างถูกวิธี |

## เครดิต

เครื่องมือวิเคราะห์ทั้งหมดเป็นของ **[Craft Anything](https://github.com/storytold/craft-anything)**
โดย ArtCraft Team และผู้ร่วมพัฒนา (สัญญาอนุญาต MIT หรือ Apache-2.0)
repo นี้เป็นเพียงคู่มือการเชื่อมต่อ ไม่ได้รวมโค้ดของ Craft Anything

ใช้กับเป้าหมายที่คุณเป็นเจ้าของหรือได้รับอนุญาตเท่านั้น
