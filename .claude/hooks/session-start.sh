#!/bin/bash
# SessionStart hook: ส่งงานที่ค้างอยู่เข้า context ของ Claude ทุกครั้งที่เปิด session
# ไม่ติดตั้งอะไร อ่านไฟล์อย่างเดียว ไม่แก้ไฟล์ใด ๆ
set -uo pipefail
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0

# ดึงงานล่าสุดจาก GitHub (ถ้าดึงไม่ได้ ใช้ของที่มีอยู่ในเครื่อง)
branch="$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo)"
if [ -n "$branch" ] && [ -z "$(git status --porcelain 2>/dev/null)" ]; then
  timeout 20 git pull --ff-only --quiet origin "$branch" >/dev/null 2>&1 || true
fi

echo "=== BRAIN-CLAUDE RECALL ==="
echo "วันนี้ (เวลาไทย): $(TZ=Asia/Bangkok date '+%a %Y-%m-%d %H:%M')"
echo "คำสั่ง: ในข้อความแรกของ session ให้สรุปงานที่ค้างให้ผู้ใช้ก่อนตอบเรื่องอื่น ตามรูปแบบใน _rules/reminders.md"
echo "(เลยกำหนด → ต้องเริ่มวันนี้ → ครบกำหนดใน 3 วันทำงาน → รอคนอื่น → ขาดข้อมูล) คำนวณจากวันที่ด้านบน"
echo
for f in tasks/active.md inbox/inbox.md kol/kol-tracker.md reports/monthly-schedule.md; do
  [ -f "$f" ] || continue
  echo "----- $f -----"
  cat "$f"
  echo
done
echo "=== END RECALL ==="
