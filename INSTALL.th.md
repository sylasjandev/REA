# ติดตั้ง Craft Anything กับ OpenCode / OpenClaw

Craft Anything เปิดเครื่องมือเป็น MCP server ด้วยคำสั่ง `craft-anything-cli mcp` ฝั่งเอเจนต์แค่ลงทะเบียนคำสั่งนี้

## 1. เช็กว่ามี CLI

```powershell
craft-anything-cli --version
craft-anything-cli doctor
```

ไม่พบคำสั่ง: เพิ่มโฟลเดอร์ที่มี `craft-anything-cli` เข้า PATH

## 2. OpenCode

```powershell
craft-anything-cli setup --client opencode --dry-run   # ดูแผนก่อน
craft-anything-cli setup --client opencode --yes       # ทำจริง (สำรองไฟล์เดิมให้)
opencode mcp list                                      # ควรเห็น craft-anything
```

## 3. OpenClaw

```powershell
openclaw mcp set craft-anything '{"command":"craft-anything-cli","args":["mcp"]}'
openclaw mcp list
```

แล้วรีสตาร์ต Gateway

## 4. ตัวเลือกเสริม (ใส่ต่อจาก `"mcp"` ใน args)

| ตัวเลือก | ความหมาย |
|---|---|
| `--project <โฟลเดอร์>.cany` | เก็บหลักฐานและความจำข้ามเซสชัน |
| `--deep` | อนุญาตอ่านเนื้อในเป้าหมาย (ค่าเริ่มต้นคือไม่อ่าน) |
| `--restricted` | โหมดเครื่องที่แชร์ ปิดเครื่องมือที่สั่งงานเครื่อง |
| `--all-tools` | แสดงเครื่องมือทั้งหมดทันที |

## 5. วาง AGENTS.md

คัดลอก [AGENTS.md](AGENTS.md) ไปไว้รากโปรเจกต์ที่ให้เอเจนต์ทำงาน

## แก้ปัญหา

| อาการ | วิธีแก้ |
|---|---|
| เอเจนต์ไม่เห็นเครื่องมือ | รัน `craft-anything-cli doctor` แล้วรีสตาร์ตเอเจนต์ |
| `command not found` | ใส่ path เต็มของ `craft-anything-cli` แทนชื่อสั้น |
| ถูกปฏิเสธด้วย `clean_room` | งานนี้ต้องใช้ `--deep` (ทำเมื่อได้รับอนุญาตเท่านั้น) |

## ถอนการติดตั้ง

```powershell
openclaw mcp unset craft-anything
```

OpenCode: ลบ key `mcp.craft-anything` ใน `opencode.json` หรือกู้จากไฟล์ `.craft-anything.backup`

---
เครดิต: [Craft Anything](https://github.com/storytold/craft-anything) (MIT หรือ Apache-2.0)
