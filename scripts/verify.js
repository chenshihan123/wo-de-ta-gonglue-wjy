const fs = require('fs');
const parts = [...Array(18)].map((_, i) => 'parts/game.part' + String(i + 1).padStart(2, '0') + '.txt');
let html = '';
let missing = [];
for (const p of parts) {
  try { html += fs.readFileSync(p, 'utf8'); }
  catch (e) { missing.push(p); }
}
if (missing.length) {
  fs.writeFileSync('verify-result.txt', 'FAIL missing=' + missing.join(',') + '\n');
  console.log('缺少分块:', missing.join(','));
  process.exit(0);
}
fs.writeFileSync('index.html', html);
const m = [...html.matchAll(/<script>([\s\S]*?)<\/script>/g)];
let ok = true, errs = [];
m.forEach((x, i) => {
  try { new Function(x[1]); }
  catch (e) { ok = false; errs.push('script#' + (i + 1) + ': ' + e.message); }
});
const res = (ok ? 'PASS' : 'FAIL') + ' scripts=' + m.length + ' bytes=' + Buffer.byteLength(html) + (errs.length ? ' errs=' + errs.join(' | ') : '');
fs.writeFileSync('verify-result.txt', res + '\n');
console.log(res);
