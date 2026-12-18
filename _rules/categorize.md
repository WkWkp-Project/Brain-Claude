# การจัดหมวดงาน

ทุกงานต้องมี 3 แกน: **Role × Brand × Type** แล้วสร้างรหัสงาน `<ROLE>-<BRAND>-<YYMMDD>-<n>` เช่น `ADS-DGF-261217-1`

## 1) Role
| รหัส | หน้าที่ | ตัวอย่างงาน |
|---|---|---|
| PLAN | Planner Advertise Online | media plan, AWO plan, budget split, brief, proposal, billing attachment |
| ADS | ยิงแอดเองทุกช่องทาง | ตั้งแคมเปญ, ปรับ budget, เปลี่ยน creative, เช็ค pacing, KOL boost / Gen Code |
| DEV | ทำเว็บ / โปรแกรม / พัฒนาองค์กร | เว็บไซต์, dashboard, automation, tool ภายใน, training |

งานคร่อม 2 Role ให้ใส่ Role หลักก่อน แล้วระบุ Role รองในช่อง tag

## 2) Brand
| รหัส | แบรนด์ |
|---|---|
| TPC | Tipco (รวม Just Squeezed) |
| THC | Thychef |
| DGF | Dingfong |
| MOL | Molle |
| CHS | ฉั่วฮะเส็ง (CHS) |
| QDR | Queen Durian |
| FAL | Falcon (นกเหยี่ยว) — งานเว็บ/DEV |
| INT | งานภายในบริษัท / ไม่ผูกแบรนด์ |

แบรนด์ใหม่: เพิ่มแถวที่นี่ + สร้าง `brands/<brand>.md` จาก `brands/_template.md`

## 3) Type
| Type | ความหมาย |
|---|---|
| plan | วางแผนสื่อ / media plan / budget |
| setup | ตั้งแคมเปญใหม่ |
| optimize | ปรับแคมเปญที่รันอยู่ |
| creative | เตรียม/ขอ/เช็คชิ้นงาน |
| kol | งานที่เกี่ยว KOL / Gen Code |
| report | รีพอร์ต (รายเดือน / จบแคมเปญ) |
| billing | วางบิล / แนบหลักฐาน |
| meeting | ประชุม / issue call |
| build | พัฒนาเว็บหรือโปรแกรม |
| od | พัฒนาองค์กร / process / training |

## 4) Priority
- 🔴 P1: ลูกค้ารอ / กระทบเงิน / แอดหยุดวิ่ง
- 🟠 P2: มี deadline ภายใน 7 วัน
- 🟢 P3: อื่น ๆ

## สัญลักษณ์ในชีตของผู้ใช้
- **มาร์กเขียว = ยิงแล้ว · ไม่มาร์ก = ยังไม่ยิง** (เชื่อสีมากกว่าข้อความในช่องสถานะ ถึงจะเขียน "กำลังยิง" ก็ตาม)
- ผู้ใช้มาร์ก (ผู้ใช้ระบายพื้นเขียวเองที่ช่องสถานะ หรือช่องงบรายเดือนของเดือนที่ยิง)
- สีเขียวในคอลัมน์ "ระดับ" (Aware) เป็นสีของชีต ไม่ใช่การมาร์ก
- เวลาตรวจ: อ่านสีพื้นของช่องสถานะ (S) และช่องงบรายเดือน (M–P) ด้วย Sheets API (effectiveFormat.backgroundColor) เทียบกับข้อความ "รอยิง/กำลังยิง"
