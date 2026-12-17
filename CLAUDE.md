# Brain-Claude — กติกาสำหรับ Claude

รีโปนี้คือ "สมอง" ของเจ้าของงาน (Ads Planner / Ads Operator / Web & OD Dev)
Claude ไม่มีความจำข้าม session ข้อมูลทั้งหมดต้องอยู่ในไฟล์ที่นี่

## ทุก session ต้องทำก่อนตอบ
0. **Recall:** ข้อความแรกของทุก session ต้องเริ่มด้วยสรุปงานที่เหลือ (hook `.claude/hooks/session-start.sh` ส่งข้อมูลมาให้แล้ว) แม้ผู้ใช้จะพิมพ์แค่ "สวัสดี"
1. อ่าน `tasks/active.md` (งานที่ค้างอยู่ทั้งหมด)
2. อ่าน `inbox/inbox.md` ถ้ามีงานใหม่ค้าง ให้คัดแยกตาม `_rules/categorize.md` แล้วย้ายไป `tasks/active.md`
3. ดูวันนี้ (เวลาไทย Asia/Bangkok) แล้วเตือนงานตาม `_rules/reminders.md`

## เมื่อผู้ใช้ส่งงานใหม่
1. จดข้อความดิบลง `inbox/inbox.md` ก่อนเสมอ (กันข้อมูลหาย)
2. แยกหมวด: **Role** (PLAN / ADS / DEV) × **Brand** × **Type** ตาม `_rules/categorize.md`
3. คำนวณ **วันเริ่มงาน** ย้อนจาก deadline ตาม `_rules/scheduling.md`
4. ถ้างานเกี่ยว KOL ให้ผูกกับ `kol/kol-tracker.md` ด้วย
5. ถ้าข้อมูลไม่พอ (ไม่มี deadline / ไม่รู้แบรนด์) ให้ถามกลับ แต่ยังบันทึกไว้ก่อนด้วยสถานะ `❓ ขาดข้อมูล`
6. commit + push ทุกครั้งที่แก้ไฟล์

## เมื่องานเสร็จ
- ย้ายแถวจาก `tasks/active.md` ไป `tasks/done/YYYY-MM.md` พร้อมวันที่เสร็จ

## แหล่งข้อมูล
- Meta Ads: ตรวจแคมเปญจริงได้ ดูบัญชีและวิธีตรวจใน `brands/ad-accounts.md` · ผลตรวจเก็บที่ `logs/checks/`
- Google Drive: อ่านได้ ใช้หา brief / media plan / report เก่า ลิงก์หลักเก็บไว้ใน `brands/<brand>.md`
- Skill .md ของผู้ใช้: อยู่ใน `skills/` ใช้เมื่อเหมาะกับงาน ถ้าทำได้ดีกว่าด้วยวิธีอื่นไม่ต้องใช้ (ดู `skills/README.md`)

## ภาษา
- ตอบเป็นภาษาไทย ชื่อแบรนด์ / ศัพท์แอดใช้อังกฤษได้
