---
version: "1.0"
name: "bl1nk"
description: "เครื่องมือเก็บของที่สงบ อ่านง่าย สีเขียวน้ำทะเลสีเดียว มีทั้งสว่างและมืด (มืดเป็นดำสนิท)"
source: "bl1nk-locker: packages/utils/tokens.css, apps/web/src/index.css (commit a43cb8d)"
colors:
  brand: { 50: "#f0fcfa", 100: "#d7f6f1", 200: "#b5efe6", 300: "#88e1d4", 400: "#4bc8b9", 500: "#1ea597", 600: "#139084", 700: "#0c766c", 800: "#0b6057", 900: "#0e4e47", 950: "#042f2a" }
  accent: { light: "#1ea597", dark: "#1ea597" }
  on-accent: { light: "#042f2a", dark: "#042f2a" }
  accent-ink: { light: "#0c766c", dark: "#4bc8b9" }
  accent-soft: { light: "#d7f6f1", dark: "#0e4e47" }
  bg: { light: "#f2f2f7", dark: "#000000" }
  surface: { light: "#ffffff", dark: "#1c1c1e" }
  raised: { light: "#e9e9ee", dark: "#262628" }
  border: { light: "#d9d9de", dark: "#333336" }
  text: { light: "#0b1224", dark: "#eef3fb" }
  muted: { light: "#47536b", dark: "#97a5be" }
  info: { light: "#075985", dark: "#6ea8ff" }
  ok: { light: "#047857", dark: "#34d399" }
  danger: { light: "#b91c1c", dark: "#f87171" }
typography:
  font-ui: "Geist Variable, Noto Sans Thai Variable"
  font-mono: "Geist Mono Variable, Noto Sans Thai Variable"
  font-code: "Ubuntu Sans Mono Variable, Noto Sans Thai Variable"
  title: { size: "24px" }
  body: { size: "14px", weight: 400 }
  small: { size: "12px-13px" }
  strong: { weight: 600 }
spacing: { space-1: "4px", space-2: "8px", space-3: "12px", space-4: "16px", space-5: "24px", space-6: "32px" }
rounded: { radius-badge: "6px", radius-control: "8px", radius-card: "12px", radius-group: "24px", radius-button: "999px" }
components:
  button-primary: { background: "accent", text: "on-accent", radius: "radius-button", hover: "brand-600" }
  button-secondary: { background: "surface", text: "text", border: "border-control", radius: "radius-button" }
  button-size: { sm: "30px", lg: "40px" }
  icon-button: { size: "32px", background: "transparent", hover: "raised", text: "muted" }
  fab: { size: "40px desktop, 60px mobile", background: "accent", position: "มุมขวาล่างบนมือถือ" }
  group-card: { background: "surface", radius: "radius-group", row-min-height: "56px", row-padding: "0 16px" }
  secret-field: { min-height: "72px", divider: "border", icon: "accent-ink" }
  list-card: { background: "surface", border: "border", radius: "radius-card" }
---

# bl1nk Design

## Overview

เครื่องมือส่วนตัวสำหรับเก็บและหยิบใช้ ของในการ์ดคือพระเอก ตัวแอปต้องเงียบ
ใช้เป็น**แนวทาง** กับเว็บ แอป อีเมล เอกสาร ไม่ใช่ให้ลอกหน้าจอของ Locker

## Colors

| Token | ใช้ทำอะไร |
|---|---|
| `accent` (`brand-500`) | พื้นปุ่มหลัก สวิตช์ ตัวที่เลือก เหมือนกันทั้งสองโหมด |
| `on-accent` (`brand-950`) | ตัวหนังสือและไอคอนบน `accent` ไม่ใช้สีขาว |
| `accent-ink` | ตัวหนังสือและไอคอนสีแบรนด์บนพื้นทั่วไป เพราะ `brand-500` อ่านไม่ออกบนพื้นสว่าง |
| `accent-soft` | พื้นของตัวที่เลือกแบบแถบ |
| `bg` `surface` `raised` | สามชั้น: พื้นหลัง การ์ด สิ่งที่ลอยบนการ์ด |
| `danger` `ok` `info` | บอกสถานะเท่านั้น ไม่ใช้ตกแต่ง |

สีแบรนด์มีสีเดียว ไม่จำเป็นต้องตรงกับสีโลโก้ ตัวหนังสือเล็กต้องมีความต่างอย่างน้อย 4.5

## Typography

`font-ui` ทั่วไป, `font-mono` ค่าทางเทคนิค, `font-code` บล็อกโค้ด ทุกชุดมีไทยรองรับ
แยกลำดับด้วยน้ำหนัก 600 กับสี `muted` มากกว่าเพิ่มขนาด

## Layout

มือถือมาก่อน หน้าแรกเป็นรายการ หน้ารองมีปุ่มย้อนกลับ ปุ่มเพิ่มลอยมุมขวาล่าง
จุดเปลี่ยนหลักคือ `880px` จอกว้างมีเมนูซ้าย

## Components

- ปุ่มไอคอนเป็นวงกลม ปุ่มมีคำเป็นเม็ดยา ทุกปุ่มใช้ `radius-button`
- หน้ารายละเอียดเป็นการ์ดกลุ่ม แถวสูงเท่ากัน ไอคอนนำหน้า
- ความลับ: ซ่อนค่าก่อนเสมอ กดเปิดแล้วจึงคัดลอกได้
- งานที่ยังไม่ต่อหลังบ้าน: ปุ่มปิด และเขียนว่า `ยังไม่ต่อหลังบ้าน`

## Iconography

Fluent System Icons แบบเส้น ขนาด 24 เส้น 1.5 ห้ามใช้อีโมจิใน UI ห้ามวาดไอคอนเอง

## Motion

เปลี่ยนสีและขอบใน `140ms`-`150ms` ไม่มีการเด้ง

## Guardrails

- ห้ามเพิ่มสีแบรนด์ที่สอง
- ห้ามตัดโหมดสว่างหรือมืดเพื่อแก้ปัญหาอื่น
- ห้ามใช้ตัวหนังสือ `brand-500` บนพื้นสว่าง
- ห้ามใช้ปุ่มเหลี่ยม

## Known Gaps

ยังไม่ครบในโค้ด ห้ามแต่งค่าเอง ให้ถามเจ้าของ

- TODO: สไตล์ช่องกรอกข้อความยังไม่ได้กำหนดเป็น token
- TODO: เว็บแอปยังไม่รองรับ `prefers-reduced-motion` (หน้าแนะนำรองรับแล้ว)
- TODO: จอคอมยังไม่ได้ออกแบบ เนื้อหาเป็นแถวแคบกลางจอ
- TODO: โลโก้และไอคอนแอปยังไม่ได้เทียบกับสีแบรนด์
