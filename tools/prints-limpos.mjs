// Print limpo de cada matéria: tira banners de cookie, pop-ups e elementos fixos, e recorta o topo da matéria.
// Uso: NODE_PATH=~/projetos/inemaccbot/node_modules node tools/prints-limpos.mjs fontes/urls.tsv fontes/prints
import { createRequire } from 'module';
import fs from 'fs';
const require = createRequire(process.env.HOME + '/projetos/inemaccbot/');
const { chromium } = require('playwright');
const [lista, saida] = process.argv.slice(2);
fs.mkdirSync(saida, { recursive: true });
const linhas = fs.readFileSync(lista, 'utf8').split('\n').filter(l => l && !l.startsWith('#'));
const browser = await chromium.launch({ headless: true });
const ctx = await browser.newContext({ viewport: { width: 1366, height: 1000 }, locale: 'pt-BR',
  userAgent: 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0 Safari/537.36' });
for (const l of linhas) {
  const [nome, url] = l.split('\t');
  const page = await ctx.newPage();
  try {
    await page.goto(url, { waitUntil: 'domcontentloaded', timeout: 45000 });
    await page.waitForTimeout(6000);
    await page.evaluate(() => {
      const ruim = /cookie|consent|gdpr|popup|modal|newsletter|subscribe|paywall|onesignal|banner-ad|lgpd/i;
      for (const el of document.querySelectorAll('body *')) {
        const cs = getComputedStyle(el);
        const id = (el.id || '') + ' ' + (el.className && el.className.baseVal === undefined ? el.className : '');
        if ((cs.position === 'fixed' || cs.position === 'sticky') && el.tagName !== 'HTML') el.remove();
        else if (ruim.test(id) && el.getBoundingClientRect().height < 900) el.remove();
      }
      document.documentElement.style.overflow = 'auto'; document.body.style.overflow = 'auto';
      const h = document.querySelector('h1');
      if (h) window.scrollTo(0, Math.max(0, h.getBoundingClientRect().top + window.scrollY - 140));
    });
    await page.waitForTimeout(800);
    await page.screenshot({ path: `${saida}/${nome}.png` });
    const titulo = await page.evaluate(() => (document.querySelector('h1')?.innerText || document.title).trim());
    console.log(`${nome}\tok\t${titulo.slice(0, 110)}`);
  } catch (e) { console.log(`${nome}\tfalhou\t${String(e).slice(0, 100)}`); }
  await page.close();
}
await browser.close();
