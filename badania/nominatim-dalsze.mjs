#!/usr/bin/env node
// Położenie miejsc dodanych po porcji 90 (Nominatim / OpenStreetMap) → db/135_polozenie_dalsze.sql.
// Lista miejsc: badania/nominatim/dalsze.tsv (id<TAB>zapytanie<TAB>kod_kraju<TAB>[lat<TAB>lon<TAB>uwaga] – gdy lat/lon
// podane ręcznie, nie pytamy Nominatim). Surowe odpowiedzi zostają w badania/nominatim/<id>.json i nie są pobierane drugi raz.
// Zasady Nominatim: najwyżej 1 zapytanie na sekundę, własny User-Agent, atrybucja © OpenStreetMap (ODbL).
// Użycie: node badania/nominatim-dalsze.mjs

import { existsSync, readFileSync, writeFileSync } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";

const root = join(dirname(fileURLToPath(import.meta.url)), "..");
const cache = join(root, "badania", "nominatim");
const UA = "drzewo-genealogia/1.0 (projekt prywatny, pojedyncze zapytania)";
const czekaj = (ms) => new Promise((r) => setTimeout(r, ms));
const sql = (s) => `'${String(s).replace(/'/g, "''")}'`;

const lista = readFileSync(join(cache, "dalsze.tsv"), "utf8").split("\n").map((l) => l.replace(/\r$/, ""))
  .filter((l) => l && !l.startsWith("#") && !l.startsWith("id\t")).map((l) => l.split("\t"));

const wiersze = [];
for (const [id, q, cc, lat, lon, uwaga] of lista) {
  if (lat && lon) {
    wiersze.push(`  (${sql(id)}, ${(+lat).toFixed(5)}, ${(+lon).toFixed(5)}, ${sql(uwaga || "położenie przybliżone")})`);
    console.log(`${id.padEnd(14)} ręcznie ${lat}, ${lon}`);
    continue;
  }
  const plik = join(cache, `${id}.json`);
  let dane;
  if (existsSync(plik)) dane = JSON.parse(readFileSync(plik, "utf8"));
  else {
    const url = new URL("https://nominatim.openstreetmap.org/search");
    url.search = new URLSearchParams({ q, countrycodes: cc || "pl", format: "jsonv2", addressdetails: "1", limit: "3" });
    const odp = await fetch(url, { headers: { "User-Agent": UA, "Accept-Language": "pl" } });
    if (odp.status === 403 || odp.status === 429) { console.error(`Nominatim odmówił (${odp.status}) — zatrzymuję się.`); process.exit(1); }
    if (!odp.ok) throw new Error(`${id}: HTTP ${odp.status}`);
    dane = { zapytanie: q, url: url.toString(), pobrano: new Date().toISOString(), wyniki: await odp.json() };
    writeFileSync(plik, JSON.stringify(dane, null, 2));
    await czekaj(1500);
  }
  const w = dane.wyniki[0];
  if (!w) { console.warn(`${id}: BRAK wyniku dla „${q}”`); continue; }
  console.log(`${id.padEnd(14)} ${(+w.lat).toFixed(5)}, ${(+w.lon).toFixed(5)}  ${w.display_name}`);
  wiersze.push(`  (${sql(id)}, ${(+w.lat).toFixed(5)}, ${(+w.lon).toFixed(5)}, ${sql(`Nominatim (© OpenStreetMap, ODbL), ${dane.pobrano.slice(0, 10)}: ${w.osm_type}/${w.osm_id} (${q})`)})`);
}

writeFileSync(join(root, "db", "135_polozenie_dalsze.sql"),
`-- Porcja 135: położenie miejsc dodanych po porcji 90 (Nominatim). WYGENEROWANE przez badania/nominatim-dalsze.mjs – nie edytuj ręcznie.

update miejsce m set lat = v.lat, lon = v.lon, polozenie_zrodlo = v.zrodlo
from (values
${wiersze.join(",\n")}
) v(id, lat, lon, zrodlo)
where m.id = v.id and m.lat is null;
`);
console.log(`Zapisano db/135_polozenie_dalsze.sql (${wiersze.length} miejsc)`);
