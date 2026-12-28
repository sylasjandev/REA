# คำสั่งสำหรับ AI: ติดตั้ง repo นี้

เมื่อผู้ใช้บอกให้ "ติดตั้ง https://github.com/sylasjandev/REA" ให้ทำตามนี้ ทีละขั้น

1. **บอกผู้ใช้ก่อน** ว่าจะดึงซอร์ส Craft Anything จาก upstream แล้วคอมไพล์บนเครื่อง ใช้เวลานาน และถามว่าให้ทำต่อไหม
2. ตรวจ `git` และ `cargo --version` (ต้อง 1.97 ขึ้นไป) ถ้าไม่มี Rust ให้บอกผู้ใช้ติดตั้งจาก https://rustup.rs เอง อย่าติดตั้งให้เอง
3. โคลน repo นี้ แล้วรันในโฟลเดอร์ที่โคลน:
   ```powershell
   .\install.ps1 -Register
   ```
   - `-NoBuild` ถ้าแค่ต้องการเตรียมซอร์ส
   - `-Register` ลงทะเบียน MCP กับทุกแอปที่พบ (OpenCode, VS Code, OpenClaw ฯลฯ) แสดงแผนก่อนเขียน
4. ตรวจผล: `craft-anything-cli doctor` แล้วบอกผู้ใช้ให้รีสตาร์ต OpenCode หรือ Gateway ของ OpenClaw
5. นำ [AGENTS.md](AGENTS.md) ไปวางในโปรเจกต์ที่ผู้ใช้ต้องการ ถ้าผู้ใช้ขอ

## ห้าม

- ห้ามขอ แสดง หรือส่งคีย์ API โทเค็น หรือไฟล์ config ของผู้ใช้
- ห้ามรันกับเป้าหมายที่ผู้ใช้ไม่ได้เป็นเจ้าของหรือไม่ได้รับอนุญาต
- ถ้าคอมไพล์ล้มเหลว ให้รายงานข้อความ error ตามจริง อย่าบอกว่าติดตั้งสำเร็จ

เครดิต: [Craft Anything](https://github.com/storytold/craft-anything) (MIT หรือ Apache-2.0)
