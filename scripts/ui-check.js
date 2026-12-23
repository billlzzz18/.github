// ถ่ายภาพแอปที่ build แล้ว (มือถือ+คอม, สว่าง+มืด) ด้วยข้อมูลจำลอง และรายงานปุ่มเหลี่ยม กับ error บนหน้า
// ใช้: NODE_PATH=$(npm root -g) node ui-check.js config.json   (ต้องมี playwright)
// config: { "base": "http://localhost:4173", "out": "shots", "pages": ["/"], "api": { "/v1/items": {...} } }
// ignore = CSS selector ของปุ่มที่เป็นพื้นที่กดทั้งแถว ไม่ต้องกลม
// api = path ที่ต้องตอบแทนหลังบ้าน จับคู่จากท้าย path; path ที่ขึ้นต้นเหมือน mock ตัวใดจะไม่ถูกส่งไปของจริง
const fs = require('node:fs');
const path = require('node:path');
const { chromium, devices } = require('playwright');

const cfg = JSON.parse(fs.readFileSync(process.argv[2], 'utf8'));
const out = path.resolve(cfg.out ?? 'shots');
const origin = new URL(cfg.base).origin;
const api = Object.entries(cfg.api ?? {});

(async () => {
  fs.mkdirSync(out, { recursive: true });
  const browser = await chromium.launch();
  const shots = [];
  let problems = 0;
  for (const [screen, device] of [['phone', devices['Pixel 7']], ['desktop', { viewport: { width: 1280, height: 800 } }]]) {
    for (const scheme of ['light', 'dark']) {
      const context = await browser.newContext({ ...device, colorScheme: scheme });
      const page = await context.newPage();
      const errors = [];
      page.on('pageerror', (e) => errors.push(e.message));
      // ข้อมูลจำลองเท่านั้น: ห้ามให้หน้าทดสอบยิงออกไปของจริง
      await page.route('**/*', (route) => {
        const url = new URL(route.request().url());
        const mock = api.find(([suffix]) => url.pathname.endsWith(suffix));
        if (mock) return route.fulfill({ contentType: 'application/json', body: JSON.stringify(mock[1]) });
        return url.origin === origin ? route.continue() : route.abort();
      });
      for (const [i, p] of cfg.pages.entries()) {
        await page.goto(cfg.base + p);
        await page.waitForTimeout(1000);
        const square = await page.evaluate((skip) =>
          [...document.querySelectorAll('button')]
            .filter((el) => el.offsetParent && !(skip && el.matches(skip)))
            .filter((el) => {
              const box = el.getBoundingClientRect();
              const raw = getComputedStyle(el).borderTopLeftRadius;
              const radius = raw.endsWith('%') ? (parseFloat(raw) / 100) * box.height : parseFloat(raw);
              // ปุ่มที่กว้างเท่ากล่องแม่คือแถวรายการในการ์ด ไม่ใช่ปุ่ม
              const row = box.width > el.parentElement.getBoundingClientRect().width * 0.9;
              return !row && radius < Math.min(box.width, box.height) / 2 - 1;
            })
            .map((el) => (el.innerText || el.getAttribute('aria-label') || el.className).replace(/\s+/g, ' ').slice(0, 30)),
          cfg.ignore ?? '',
        );
        const file = path.join(out, `${screen}-${scheme}-${i}.png`);
        await page.screenshot({ path: file });
        shots.push(file);
        if (square.length) console.log(`${screen} ${scheme} ${p} ปุ่มเหลี่ยม: ${square.join(' | ')}`);
        problems += square.length;
      }
      if (errors.length) console.log(`${screen} ${scheme} error: ${errors.slice(0, 3).join(' | ')}`);
      problems += errors.length;
      await context.close();
    }
  }
  const sheet = await browser.newPage({ viewport: { width: cfg.pages.length * 420 + 12, height: 800 } });
  const rows = ['phone-light', 'phone-dark', 'desktop-light', 'desktop-dark'].map((key) =>
    shots.filter((f) => path.basename(f).startsWith(key)).map((f) => `<img width="408" src="data:image/png;base64,${fs.readFileSync(f).toString('base64')}">`).join(''),
  );
  await sheet.setContent(`<body style="margin:0;background:#777">${rows.map((r) => `<div style="display:flex;gap:12px;padding:6px;align-items:flex-start">${r}</div>`).join('')}</body>`);
  await sheet.screenshot({ path: path.join(out, 'all.png'), fullPage: true });
  await browser.close();
  console.log(`ภาพรวม: ${path.join(out, 'all.png')} | จุดที่ต้องดู: ${problems}`);
})();
