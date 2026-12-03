const { chromium } = require('playwright');
(async () => {
  const [,, html, outdir, prefix] = process.argv;
  const b = await chromium.launch();
  const p = await b.newPage({ viewport: { width: 1080, height: 1350 }, deviceScaleFactor: 1 });
  await p.goto('file://' + html, { waitUntil: 'networkidle' }).catch(()=>{});
  await p.evaluate(() => document.fonts.ready);
  const fam = await p.evaluate(() => document.fonts.check('900 40px "Noto Sans KR"'));
  console.log('noto loaded:', fam);
  const cards = await p.$$('.card');
  for (let i = 0; i < cards.length; i++) {
    await cards[i].screenshot({ path: `${outdir}/${prefix}-${i+1}.jpg`, type: 'jpeg', quality: 90 });
  }
  console.log('rendered', cards.length);
  await b.close();
})();
