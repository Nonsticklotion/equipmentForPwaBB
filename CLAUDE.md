# ทะเบียนอุปกรณ์สถานี (equipment-web) — บริบทสำหรับ Claude

เว็บเก็บ/ค้นหาข้อมูลอุปกรณ์ในสถานีผลิตน้ำ กปภ.สาขาบ้านบึง
ลำดับข้อมูล: **สถานี → อาคาร → หมวดอุปกรณ์ → อุปกรณ์**
ตอบผู้ใช้เป็นภาษาไทย กระชับ ตรงประเด็น

## Stack
- React 18 + Vite 5 (JavaScript/JSX ไม่ใช่ TS), React Router v6 แบบ **HashRouter**
- Supabase: PostgreSQL + Auth + Storage, เรียกจาก client ตรง (`@supabase/supabase-js`) สิทธิ์คุมด้วย **RLS**
- Deploy: **Cloudflare Workers** (static assets จาก `dist/` + `worker/index.js`) เชื่อม GitHub → push `main` แล้ว build อัตโนมัติ
- PWA: `vite-plugin-pwa` (registerType autoUpdate) ไอคอนใน `public/icons/`
- ไลบรารีอื่น: `xlsx` (export Excel, lazy import), `qrcode`
- CSS เขียนเองไฟล์เดียว `src/styles.css` ฟอนต์ IBM Plex Sans Thai

## โครงสร้างโค้ดหลัก
```
src/
  auth.jsx            # AuthProvider: user, profile, role, isAdmin, canEdit(stationId), displayName
  supabase.js         # client (PKCE), STATUSES
  lib/fields.js       # helper field_schema (allFields, listFields, fmt, label)
  lib/photos.js       # อัป/ลบรูป, ย่อรูปฝั่ง client (1600px JPEG)
  lib/exporter.js     # fetchForExport + exportExcel (ชีตแรก = รายการอุปกรณ์)
  lib/qr.js           # equipmentUrl (ใช้ VITE_PUBLIC_URL ถ้ามี), qrDataUrl
  components/         # Layout (เมนู ☰ มือถือ, ปุ่มติดตั้งแอป), Dashboard, PhotoManager,
                      # PendingPhotos, PhotoGallery, MaintenanceLog (+กราฟแนวโน้ม),
                      # AuditList, QrCard, ExportButtons, Crumbs, StatusBadge
  pages/              # Home(+Dashboard), Station, Building, Equipment, Search, Report(PDF),
                      # Labels(สติกเกอร์ QR), Login, ForgotPassword, ResetPassword, Account
  pages/admin/        # AdminHome, AdminStations, AdminCategories, EquipmentForm,
                      # Users, Audit, Backup
worker/index.js       # fetch -> ASSETS, /__ping ทดสอบ, scheduled -> ปลุก Supabase
wrangler.jsonc        # main worker, assets dist (SPA), cron "0 20 * * *" (=03:00 ไทย), keep_vars
supabase/*.sql        # migration เรียงลำดับ (ดูด้านล่าง)
```

## ฐานข้อมูล (Supabase)
| ตาราง | หน้าที่ |
|---|---|
| `stations` / `buildings` | สถานี / อาคาร |
| `categories` | หมวด + `field_schema` (jsonb: กลุ่ม → ช่อง {key,label,type,unit,options,list}) |
| `equipment` | อุปกรณ์ ค่าเฉพาะหมวดเก็บใน `specs` (jsonb), `search_text` = generated column |
| `equipment_photos` | รูป (kind: nameplate/tag/equipment/other) ไฟล์อยู่ bucket `equipment-photos` path `<equipment_id>/...` |
| `maintenance_logs` | ประวัติซ่อม (PM/ตรวจวัด/ซ่อม/...), IR, กระแส, vibration, อุณหภูมิ |
| `profiles` | role: `viewer` / `editor` / `admin`, `display_name` |
| `station_members` | ผู้ดูแลสถานี (user ↔ station) |
| `audit_log` | ประวัติการแก้ไข เขียนจาก trigger เท่านั้น แก้/ลบผ่านเว็บไม่ได้ |

ฟังก์ชันสำคัญ: `is_admin()`, `can_edit_station(sid)`, `station_of_building()`, `station_of_equipment()`,
`can_edit_photo_path()`, `set_my_name()`, `reset_sequences()` (ใช้หลังกู้ Backup), `audit_trigger()`

สิทธิ์: อ่าน = ทุกคน (รวม guest) · แก้อาคาร/อุปกรณ์/รูป/ประวัติซ่อม = admin หรือ editor ของสถานีนั้น ·
แก้สถานี/หมวด/ผู้ใช้ = admin เท่านั้น · เพิ่มผู้ใช้ใหม่ทำใน Supabase Dashboard (Authentication → Add user)

## Migration — รันใน Supabase SQL Editor ตามลำดับ
| ไฟล์ | เนื้อหา | สถานะ (14 ธ.ค. 2569) |
|---|---|---|
| `schema.sql` | ตารางหลัก, RLS, หมวดมอเตอร์/ชุดสูบน้ำ + หม้อแปลง | ✅ รันแล้ว |
| `photos.sql` | ตารางรูป + storage bucket | ✅ รันแล้ว |
| `v2.sql` | maintenance_logs, identity by default, reset_sequences | ✅ รันแล้ว |
| `v3.sql` | editor รายสถานี, station_members, display_name, audit_log | ✅ รันแล้ว |
| `v4.sql` | หมวด ประตูน้ำไฟฟ้า + มอเตอร์กวนน้ำ | ⏳ ยังไม่ได้รัน |
| `v5.sql` | หมวด มอเตอร์ขับโซ่ (โซ่กวาดตะกอน/ตะแกรง) | ⏳ ยังไม่ได้รัน |

กติกา: เปลี่ยนฐานข้อมูลทุกครั้ง = ไฟล์ `vN.sql` ใหม่ ห้ามแก้ไฟล์ที่รันไปแล้ว เขียนให้รันซ้ำได้ (`if not exists`, `on conflict do nothing`, `drop policy if exists`)
เช็กสถานะได้ด้วย `to_regclass('public.<table>')` หรือ select จาก `categories`

## Cloudflare (Worker: equipmentforpwabb)
- URL: https://equipmentforpwabb.banbueng.workers.dev
- Build command `npm run build`, deploy `npx wrangler deploy`
- ตัวแปร `VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY` ต้องตั้ง **2 ที่**:
  Settings → Build → Variables (ให้ Vite ใช้ตอน build) และ Runtime variables (ให้ worker/cron ใช้)
- ทดสอบ keep-alive: เปิด `/__ping` → ต้องได้ `OK: Supabase ตอบกลับ 200`

## ข้อควรระวัง
- ใช้แค่ publishable/anon key ฝั่งเว็บ ห้ามใส่ `service_role` / secret key ในโค้ดหรือไฟล์ที่ commit
- `.env` ไม่ commit (อยู่ใน .gitignore) เครื่องใหม่ต้องสร้างเอง 2 บรรทัด
- เพิ่ม dependency แล้วต้อง `npm install` ให้ `package-lock.json` ตรง ก่อน push ไม่งั้น build บน Cloudflare พัง
- เคยเกิดไฟล์ถูกบันทึกทับด้วยเวอร์ชันเก่าจากแท็บ VS Code ที่เปิดค้าง → ปิดแท็บ (Don't Save) ก่อนให้ Claude อีกตัวแก้ไฟล์ และอย่าให้ Claude 2 ที่แก้ไฟล์พร้อมกัน
- ห้ามใช้ `echo ... >> file` ใน PowerShell กับไฟล์ข้อความ (เขียนเป็น UTF-16 ทำไฟล์เพี้ยน)
- พิมพ์สติกเกอร์ QR จากเว็บจริง ไม่ใช่ localhost
- Supabase แผนฟรี: ไม่มี backup อัตโนมัติ → ใช้หน้า Backup (JSON) เป็นระยะ; ฐานข้อมูล 500 MB, ไฟล์ 1 GB

## ไอเดียที่ยังไม่ได้ทำ
- นำเข้าข้อมูลจาก Excel
- แจ้งเตือน PM ตามรอบ
- แนบเอกสาร (PDF คู่มือ, pump curve, SLD)
- ปุ่ม "ติดตั้งแอป" ให้ตรวจจับ iPad ได้ (Safari iPad รายงานตัวเป็น Mac)
