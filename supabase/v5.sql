-- =========================================================
-- v5: เพิ่มหมวด มอเตอร์ขับโซ่ (โซ่กวาดตะกอน / ตะแกรงดักขยะ)
-- รันครั้งเดียว (รันซ้ำได้ ไม่สร้างซ้ำ) — แก้ช่องภายหลังได้ที่หน้า "หมวดอุปกรณ์"
-- =========================================================

insert into public.categories (name, icon, sort, field_schema) values
('มอเตอร์ขับโซ่', '⛓️', 5, $json$[
  {"group":"การใช้งาน","fields":[
    {"key":"u_type","label":"ประเภท","type":"select","options":["โซ่กวาดตะกอน (Chain & Flight)","ตะแกรงดักขยะ (Bar screen)","สายพานลำเลียง","อื่นๆ"],"list":true},
    {"key":"u_tank","label":"ถัง / ตำแหน่ง","type":"text"},
    {"key":"u_tank_size","label":"ขนาดถัง (กว้าง×ยาว)","type":"text","unit":"ม."},
    {"key":"u_schedule","label":"รอบการเดิน","type":"select","options":["เดินตลอด","ตั้งเวลา (Timer)","สั่งเดินด้วยมือ"]},
    {"key":"u_timer","label":"ตั้งเวลา (เดิน/หยุด)","type":"text"}
  ]},
  {"group":"มอเตอร์ (Nameplate)","fields":[
    {"key":"m_brand","label":"ยี่ห้อ","type":"text","list":true},
    {"key":"m_model","label":"รุ่น / Type","type":"text"},
    {"key":"m_serial","label":"Serial No.","type":"text"},
    {"key":"m_kw","label":"กำลัง","type":"number","unit":"kW","list":true},
    {"key":"m_hp","label":"กำลัง","type":"number","unit":"HP"},
    {"key":"m_voltage","label":"แรงดัน","type":"number","unit":"V"},
    {"key":"m_current","label":"กระแสพิกัด (FLA)","type":"number","unit":"A"},
    {"key":"m_rpm","label":"ความเร็วรอบมอเตอร์","type":"number","unit":"rpm"},
    {"key":"m_poles","label":"จำนวนขั้ว","type":"select","options":["2","4","6","8"]},
    {"key":"m_ins_class","label":"Insulation Class","type":"select","options":["B","F","H"]},
    {"key":"m_ip","label":"IP","type":"text"},
    {"key":"m_frame","label":"Frame Size","type":"text"},
    {"key":"m_year","label":"ปีที่ผลิต","type":"number"}
  ]},
  {"group":"เกียร์ทด (Reducer)","fields":[
    {"key":"g_brand","label":"ยี่ห้อเกียร์","type":"text"},
    {"key":"g_model","label":"รุ่นเกียร์","type":"text"},
    {"key":"g_type","label":"ชนิด","type":"select","options":["Helical","Bevel-helical","Worm","Cycloidal","Planetary"]},
    {"key":"g_ratio","label":"อัตราทด","type":"text"},
    {"key":"g_out_rpm","label":"ความเร็วเพลาออก","type":"number","unit":"rpm"},
    {"key":"g_oil","label":"น้ำมันเกียร์","type":"text"},
    {"key":"g_oil_qty","label":"ปริมาณน้ำมัน","type":"number","unit":"ลิตร"}
  ]},
  {"group":"ชุดโซ่ / เฟือง","fields":[
    {"key":"c_drive_chain","label":"โซ่ขับ (มอเตอร์→เพลา)","type":"text","unit":"เบอร์ เช่น RS80"},
    {"key":"c_main_chain","label":"โซ่หลัก (กวาด/ลำเลียง)","type":"text"},
    {"key":"c_material","label":"วัสดุโซ่","type":"select","options":["เหล็ก","สแตนเลส","พลาสติก / Nylon","อื่นๆ"]},
    {"key":"c_pitch","label":"ระยะพิทช์","type":"number","unit":"มม."},
    {"key":"c_length","label":"ความยาวโซ่หลัก","type":"number","unit":"ม."},
    {"key":"c_sprocket_drive","label":"เฟืองขับ (จำนวนฟัน)","type":"number","unit":"ฟัน"},
    {"key":"c_sprocket_driven","label":"เฟืองตาม (จำนวนฟัน)","type":"number","unit":"ฟัน"},
    {"key":"c_flights","label":"จำนวนใบกวาด (Flight)","type":"number"},
    {"key":"c_flight_mat","label":"วัสดุใบกวาด","type":"select","options":["ไม้","FRP / พลาสติก","เหล็ก","อื่นๆ"]},
    {"key":"c_speed","label":"ความเร็วโซ่","type":"number","unit":"ม./นาที","list":true}
  ]},
  {"group":"ป้องกัน / ควบคุม","fields":[
    {"key":"p_protect","label":"อุปกรณ์ป้องกันโซ่ติด","type":"select","options":["Shear pin","Torque limiter","Slip clutch","Overload relay อย่างเดียว","ไม่มี"]},
    {"key":"p_shear_pin","label":"ขนาด Shear pin","type":"text"},
    {"key":"p_panel","label":"ตู้ / Feeder","type":"text"},
    {"key":"p_start","label":"วิธีสตาร์ท","type":"select","options":["DOL","Star-Delta","Soft Starter","VFD"]},
    {"key":"p_breaker","label":"Breaker","type":"text","unit":"A"},
    {"key":"p_overload","label":"ตั้งค่า Overload","type":"number","unit":"A"}
  ]},
  {"group":"ติดตั้ง / บำรุงรักษา","fields":[
    {"key":"s_install_date","label":"วันที่ติดตั้ง","type":"date"},
    {"key":"s_supplier","label":"ผู้ติดตั้ง / ผู้ขาย","type":"text"},
    {"key":"s_contract","label":"เลขสัญญา / ครุภัณฑ์","type":"text"},
    {"key":"s_tension","label":"ปรับตั้งความตึงโซ่ล่าสุด","type":"date"},
    {"key":"s_lube","label":"หล่อลื่นโซ่ล่าสุด","type":"date"},
    {"key":"s_chain_replace","label":"เปลี่ยนโซ่ล่าสุด","type":"date"},
    {"key":"s_sprocket_replace","label":"เปลี่ยนเฟืองล่าสุด","type":"date"},
    {"key":"s_oil","label":"เปลี่ยนน้ำมันเกียร์ล่าสุด","type":"date"},
    {"key":"s_history","label":"ประวัติ / หมายเหตุ","type":"textarea"}
  ]}
]$json$::jsonb)
on conflict (name) do nothing;
