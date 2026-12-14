-- =========================================================
-- v4: เพิ่มหมวด ประตูน้ำไฟฟ้า + มอเตอร์กวนน้ำ
-- รันครั้งเดียว (รันซ้ำได้ ไม่สร้างซ้ำ) — แก้ช่องภายหลังได้ที่หน้า "หมวดอุปกรณ์"
-- =========================================================

insert into public.categories (name, icon, sort, field_schema) values
('ประตูน้ำไฟฟ้า', '🎛️', 3, $json$[
  {"group":"หัวขับไฟฟ้า (Actuator)","fields":[
    {"key":"a_brand","label":"ยี่ห้อ","type":"text","list":true},
    {"key":"a_model","label":"รุ่น / Type","type":"text"},
    {"key":"a_serial","label":"Serial No.","type":"text"},
    {"key":"a_kw","label":"กำลังมอเตอร์","type":"number","unit":"kW","list":true},
    {"key":"a_voltage","label":"แรงดัน","type":"number","unit":"V"},
    {"key":"a_current","label":"กระแสพิกัด","type":"number","unit":"A"},
    {"key":"a_torque","label":"แรงบิด","type":"text","unit":"Nm"},
    {"key":"a_speed","label":"ความเร็วเอาต์พุต","type":"number","unit":"rpm"},
    {"key":"a_duty","label":"Duty","type":"select","options":["S2-15 min","S2-30 min","S4-25%","S4-50%","อื่นๆ"]},
    {"key":"a_ip","label":"IP","type":"text"},
    {"key":"a_year","label":"ปีที่ผลิต","type":"number"}
  ]},
  {"group":"ชุดควบคุม","fields":[
    {"key":"c_ctrl_model","label":"รุ่นชุดควบคุม","type":"text"},
    {"key":"c_ctrl_type","label":"การควบคุม","type":"select","options":["Open-Close","Modulating (4-20 mA)","Fieldbus (Modbus/Profibus)"],"list":true},
    {"key":"c_feedback","label":"Feedback ตำแหน่ง","type":"select","options":["Limit switch","4-20 mA","Fieldbus","ไม่มี"]},
    {"key":"c_scada","label":"ควบคุมจาก SCADA","type":"select","options":["ใช่","ไม่"]},
    {"key":"c_panel","label":"ตู้ / Feeder","type":"text"},
    {"key":"c_breaker","label":"Breaker","type":"text","unit":"A"}
  ]},
  {"group":"เกียร์ (Gearbox)","fields":[
    {"key":"g_model","label":"รุ่นเกียร์","type":"text"},
    {"key":"g_type","label":"ชนิด","type":"select","options":["Part-turn (1/4 รอบ)","Multi-turn","Bevel gear","ไม่มี"]},
    {"key":"g_ratio","label":"อัตราทด","type":"text"},
    {"key":"g_turns","label":"จำนวนรอบเปิด-ปิด","type":"number","unit":"รอบ"}
  ]},
  {"group":"ประตูน้ำ","fields":[
    {"key":"v_type","label":"ชนิดประตูน้ำ","type":"select","options":["Butterfly","Gate","Sluice gate","Knife gate","Ball","Plug","อื่นๆ"],"list":true},
    {"key":"v_size","label":"ขนาด","type":"number","unit":"มม. (DN)","list":true},
    {"key":"v_pn","label":"Pressure rating","type":"text","unit":"PN"},
    {"key":"v_brand","label":"ยี่ห้อประตูน้ำ","type":"text"},
    {"key":"v_function","label":"หน้าที่","type":"select","options":["น้ำดิบเข้า","น้ำเข้าถังกรอง","น้ำออกถังกรอง","ล้างย้อน (Backwash)","อากาศล้างกรอง","ระบายตะกอน / ทิ้งน้ำ","จ่ายน้ำ","Bypass","อื่นๆ"],"list":true},
    {"key":"v_stem","label":"ก้านต่อ / ขาตั้ง","type":"select","options":["ติดบนประตูน้ำ","ขาตั้ง + ก้านต่อ (Floor stand)","อื่นๆ"]}
  ]},
  {"group":"ติดตั้ง / บำรุงรักษา","fields":[
    {"key":"s_install_date","label":"วันที่ติดตั้ง","type":"date"},
    {"key":"s_supplier","label":"ผู้ติดตั้ง / ผู้ขาย","type":"text"},
    {"key":"s_contract","label":"เลขสัญญา / ครุภัณฑ์","type":"text"},
    {"key":"s_limit_set","label":"ตั้ง Limit / Torque ล่าสุด","type":"date"},
    {"key":"s_oil","label":"เปลี่ยนน้ำมันเกียร์ล่าสุด","type":"date"},
    {"key":"s_history","label":"ประวัติ / หมายเหตุ","type":"textarea"}
  ]}
]$json$::jsonb),

('มอเตอร์กวนน้ำ', '🌀', 4, $json$[
  {"group":"การใช้งาน","fields":[
    {"key":"u_type","label":"ประเภท","type":"select","options":["กวนเร็ว (Rapid mix)","กวนช้า (Flocculator)","ถังผสมสารเคมี","ถังตะกอน / Sludge","อื่นๆ"],"list":true},
    {"key":"u_tank","label":"ถัง / ตำแหน่ง","type":"text"},
    {"key":"u_mount","label":"การติดตั้ง","type":"select","options":["แนวตั้ง (Vertical)","แนวนอน (Horizontal)"]}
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
    {"key":"g_type","label":"ชนิด","type":"select","options":["Helical","Bevel-helical","Worm","Cycloidal","Planetary","ไม่มี (ขับตรง)"]},
    {"key":"g_ratio","label":"อัตราทด","type":"text"},
    {"key":"g_out_rpm","label":"ความเร็วเพลาใบกวน","type":"number","unit":"rpm","list":true},
    {"key":"g_oil","label":"น้ำมันเกียร์","type":"text"},
    {"key":"g_oil_qty","label":"ปริมาณน้ำมัน","type":"number","unit":"ลิตร"}
  ]},
  {"group":"ใบกวน / เพลา","fields":[
    {"key":"i_type","label":"ชนิดใบกวน","type":"select","options":["Paddle","Turbine (Flat blade)","Pitched blade","Propeller","Hydrofoil","อื่นๆ"]},
    {"key":"i_dia","label":"เส้นผ่านศูนย์กลางใบกวน","type":"number","unit":"มม."},
    {"key":"i_blades","label":"จำนวนใบ","type":"number"},
    {"key":"i_shaft_len","label":"ความยาวเพลา","type":"number","unit":"มม."},
    {"key":"i_material","label":"วัสดุ","type":"select","options":["SUS304","SUS316","เหล็กเคลือบ","อื่นๆ"]}
  ]},
  {"group":"การควบคุม / ไฟฟ้า","fields":[
    {"key":"c_panel","label":"ตู้ / Feeder","type":"text"},
    {"key":"c_start","label":"วิธีสตาร์ท","type":"select","options":["DOL","Star-Delta","Soft Starter","VFD"]},
    {"key":"c_vfd","label":"ยี่ห้อ/รุ่น VFD","type":"text"},
    {"key":"c_breaker","label":"Breaker","type":"text","unit":"A"},
    {"key":"c_overload","label":"ตั้งค่า Overload","type":"number","unit":"A"}
  ]},
  {"group":"ติดตั้ง / บำรุงรักษา","fields":[
    {"key":"s_install_date","label":"วันที่ติดตั้ง","type":"date"},
    {"key":"s_supplier","label":"ผู้ติดตั้ง / ผู้ขาย","type":"text"},
    {"key":"s_contract","label":"เลขสัญญา / ครุภัณฑ์","type":"text"},
    {"key":"s_oil","label":"เปลี่ยนน้ำมันเกียร์ล่าสุด","type":"date"},
    {"key":"s_bearing","label":"เปลี่ยน Bearing ล่าสุด","type":"date"},
    {"key":"s_history","label":"ประวัติ / หมายเหตุ","type":"textarea"}
  ]}
]$json$::jsonb)
on conflict (name) do nothing;
