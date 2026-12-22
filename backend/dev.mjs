#!/usr/bin/env node
// The whole site on your own machine, straight from the repository: node dev.mjs → http://localhost:8080
// The API runs in the same process, on Solana devnet unless RPC_URL says otherwise. Everything is read from ../site and
// ../catalog/list; what the API stores goes to a temporary folder. For development only: no TLS, no rate limits worth the name.
import fs from "node:fs";
import http from "node:http";
import os from "node:os";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { createServer } from "./server.mjs";

const HERE = path.dirname(fileURLToPath(import.meta.url)), SITE = path.join(HERE, "../site"), LIST = path.join(HERE, "../catalog/list");
const PORT = Number(process.env.PORT ?? 8080), URL_ = `http://localhost:${PORT}`;
const PROGRAM_ID = process.env.PROGRAM_ID ?? "11111111111111111111111111111111"; // none is published yet: the site then shows "not set up on chain"
const VIEWS = ["/", "/home", "/launch", "/problems", "/steps", "/example", "/prove", "/objections", "/verify", "/how", "/fees"];

// the page as the server serves it: clean addresses on, the API is this same address
const page = (name) => fs.readFileSync(path.join(SITE, name), "utf8").replace('<meta charset="utf-8">', '<meta charset="utf-8"><base href="/">')
  .replace('<meta name="eureka-api" content="">', `<meta name="eureka-api" content="${URL_}">`).replace('<meta name="eureka-program" content="">', `<meta name="eureka-program" content="${PROGRAM_ID}">`);
const tmp = fs.mkdtempSync(path.join(os.tmpdir(), "eureka-dev-"));
fs.writeFileSync(path.join(tmp, "index.html"), page("index.html"));
const api = createServer({ rpcUrl: process.env.RPC_URL ?? "https://api.devnet.solana.com", programId: PROGRAM_ID, dataDir: path.join(tmp, "data"), siteDir: tmp, publicUrl: URL_ });

const TYPES = { html: "text/html; charset=utf-8", css: "text/css", js: "text/javascript", png: "image/png", json: "application/json" };
http.createServer((req, res) => {
  let p; try { p = new URL(req.url, URL_).pathname; } catch { res.writeHead(400); return res.end(); }
  if (/^\/(api|meta|og|problems)\//.test(p)) return api.emit("request", req, res);
  const send = (type, body) => { res.writeHead(200, { "content-type": TYPES[type], "cache-control": "no-store" }); res.end(body); };
  if (VIEWS.includes(p)) return send("html", page("index.html"));
  if (p === "/docs" || p.startsWith("/docs/")) return send("html", page("docs.html"));
  if (p === "/list.json") return send("json", fs.readFileSync(path.join(LIST, "index.json"))); // the site's own copy of the list
  // the starter project is packed on the Lean machine (deploy/make-kit.py), so here the published one is used
  if (p === "/eureka-lean.zip") { res.writeHead(302, { location: "https://eurekadotfun.xyz/eureka-lean.zip" }); return res.end(); }
  if (p === "/eureka.mjs") return send("js", fs.readFileSync(path.join(HERE, "../agent/eureka.mjs"))); // the tool for agents
  if (p === "/checker.sh") return send("sh", fs.readFileSync(path.join(HERE, "../checker/install.sh"))); // sets up a checker
  const file = path.join(SITE, path.normalize(p)), type = path.extname(file).slice(1);
  if (file.startsWith(SITE + path.sep) && TYPES[type] && fs.existsSync(file)) return send(type, fs.readFileSync(file));
  res.writeHead(404); res.end("not found");
}).listen(PORT, "127.0.0.1", () => console.log(`Eureka: ${URL_}  (Ctrl+C stops it)`));
