#!/usr/bin/env node
// Ogranicznik zapytań: uruchom TUŻ PRZED każdym zapytaniem do serwisu.
// Czeka, aż od poprzedniego zapytania do tego serwisu minie wymagana przerwa, i zapisuje nowy czas.
// Użycie: node badania/czekaj.mjs geneteka   (120 s, robots.txt Crawl-delay)
//         node badania/czekaj.mjs metryki    (60 s)
//         node badania/czekaj.mjs genbaza    (60 s; GenBazę przegląda tylko właściciel, zob. zasady.md)
//         node badania/czekaj.mjs represjonowani / polona / slownik   (60 s, tempo człowieka; zgoda właściciela 29.12.2026)

import { readFileSync, writeFileSync, existsSync } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";

const PRZERWA = { geneteka: 120, metryki: 60, genbaza: 60, nominatim: 2, represjonowani: 60, polona: 60, slownik: 60 };
const serwis = process.argv[2];
if (!PRZERWA[serwis]) {
  console.error(`Podaj serwis: ${Object.keys(PRZERWA).join(", ")}`);
  process.exit(1);
}

const plik = join(dirname(fileURLToPath(import.meta.url)), ".ostatnie-zapytania.json");
const stan = existsSync(plik) ? JSON.parse(readFileSync(plik, "utf8")) : {};
const ostatnie = stan[serwis] ?? 0;
const zostalo = ostatnie + PRZERWA[serwis] * 1000 - Date.now();
if (zostalo > 0) {
  console.log(`${serwis}: czekam ${Math.ceil(zostalo / 1000)} s`);
  await new Promise((r) => setTimeout(r, zostalo + 1000));
}
stan[serwis] = Date.now();
writeFileSync(plik, JSON.stringify(stan, null, 2));
console.log(`${serwis}: można pytać (${new Date().toLocaleTimeString("pl-PL")})`);
