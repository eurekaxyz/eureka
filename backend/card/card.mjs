// The picture people see when a problem's link is posted: 1200×630, the problem's title over the coin.
// Text widths come from fonts/widths.json, so lines are wrapped before drawing.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const DIR = path.dirname(fileURLToPath(import.meta.url)), F = path.join(DIR, "fonts");
const W = JSON.parse(fs.readFileSync(path.join(F, "widths.json"), "utf8"));
const BG = "data:image/png;base64," + fs.readFileSync(path.join(DIR, "bg.png")).toString("base64");
const esc = (s) => s.replace(/[&<>"]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" })[c]).replace(/[\u0000-\u001f]/g, " ");
const width = (s) => [...s].reduce((n, c) => n + (W[c] ?? 0.8), 0);

// lines that fit; a word longer than a line is cut into pieces
function wrap(text, max) {
  const out = []; let line = "";
  for (let word of text.split(/\s+/).filter(Boolean)) {
    if (width(line ? line + " " + word : word) <= max) { line = line ? line + " " + word : word; continue; }
    if (line) out.push(line);
    while (width(word) > max) { let n = 1; while (width(word.slice(0, n + 1) + "-") <= max) n++; out.push(word.slice(0, n) + "-"); word = word.slice(n); }
    line = word;
  }
  if (line) out.push(line);
  return out;
}

export function cardSvg({ title }) {
  // "Erdős Problem 5 · dense": the part after the last dot names the variant
  const at = title.lastIndexOf(" · "), open = (s) => s.split("(").length - s.split(")").length;
  const cut = at > 0 && open(title.slice(0, at)) === 0 ? at : -1; // a dot inside a formula is not a separator
  const main = cut > 0 ? title.slice(0, cut) : title, part = cut > 0 ? title.slice(cut + 3) : "";
  const BOX = 600, ROOM = part ? 292 : 340;
  let size = 68, lines;
  for (; ; size -= 4) {
    lines = wrap(main, BOX / size);
    const cutWord = lines.some((l) => l.endsWith("-") && !main.includes(l));
    if ((lines.length * size * 1.16 <= ROOM && !cutWord) || size <= 28) break;
  }
  const most = Math.floor(ROOM / (size * 1.16));
  if (lines.length > most) { lines = lines.slice(0, most); lines[most - 1] = lines[most - 1].replace(/.{2}$/, "") + "…"; }
  const small = part ? wrapMono(part, 38, 2) : [];
  const block = lines.length * size * 1.16 + (small.length ? 18 + small.length * 34 : 0);
  let y = 112 + (400 - block) / 2 + size * 0.86;
  const t = lines.map((l) => { const s = `<text x="60" y="${y.toFixed(1)}" font-family="Eureka Display" font-size="${size}" fill="#fff">${esc(l)}</text>`; y += size * 1.16; return s; });
  y += 18 - size * 0.86 + 24;
  const s = small.map((l) => { const x = `<text x="60" y="${y.toFixed(1)}" font-family="Eureka Mono" font-size="24" fill="#8ec5ff">${esc(l)}</text>`; y += 34; return x; });
  return `<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="1200" height="630" viewBox="0 0 1200 630">
<image width="1200" height="630" xlink:href="${BG}" href="${BG}"/>
<text x="60" y="82" font-family="Eureka Display" font-size="30" fill="#fff">Eureka</text>
<text x="222" y="80" font-family="Eureka Mono" font-size="22" fill="#8ec5ff">open problem</text>
${t.join("\n")}
${s.join("\n")}
<text x="60" y="566" font-family="Eureka Mono" font-size="22" fill="#dbeafe">Prove it in Lean. Launch its coin.</text>
</svg>`;
}
function wrapMono(text, max, most) {
  const out = []; let line = "";
  for (const w of text.split(/\s+/)) { if ((line + " " + w).trim().length <= max) line = (line + " " + w).trim(); else { if (line) out.push(line); line = w.length > max ? w.slice(0, max - 1) + "…" : w; } }
  if (line) out.push(line);
  if (out.length > most) { out.length = most; out[most - 1] = out[most - 1].slice(0, max - 1) + "…"; }
  return out;
}

let engine;
// → PNG bytes. Drawing runs on a worker thread, so the API keeps answering.
export async function cardPng(problem) {
  engine ??= await import("@resvg/resvg-js");
  const img = await engine.renderAsync(cardSvg(problem), { font: { loadSystemFonts: false, defaultFontFamily: "DejaVu Sans",
    fontFiles: ["Unbounded-Card.ttf", "MartianMono-Card.ttf", "DejaVuSans-Bold-Card.ttf"].map((f) => path.join(F, f)) } });
  return Buffer.from(img.asPng());
}
