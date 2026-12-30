#!/usr/bin/env node
// Pobiera położenie miejsc z Nominatim (OpenStreetMap) i zapisuje db/90_polozenie.sql.
// Zasady Nominatim: najwyżej 1 zapytanie na sekundę, własny User-Agent, atrybucja © OpenStreetMap (ODbL).
// Surowe odpowiedzi zostają w badania/nominatim/<id>.json — drugi raz już ich nie pobieramy.
// Użycie: node badania/nominatim.mjs

import { mkdirSync, existsSync, readFileSync, writeFileSync } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";

const root = join(dirname(fileURLToPath(import.meta.url)), "..");
const cache = join(root, "badania", "nominatim");
mkdirSync(cache, { recursive: true });

// id miejsca w bazie -> zapytanie. Gdy nazwa jest niejednoznaczna, podajemy powiat.
const MIEJSCA = {
  radom: "Radom, województwo mazowieckie",
  kozienice: "Kozienice, powiat kozienicki",
  wierzbica: "Wierzbica, powiat radomski",
  garbatka: "Garbatka-Letnisko, powiat kozienicki",
  wroclaw: "Wrocław",
  koszalin: "Koszalin",
  szczepanowka: "Szczepanówka, gmina Wierzbica",
  polany: "Polany, gmina Wierzbica",
  regimin: "Regimin, powiat ciechanowski",
  rytwiany: "Rytwiany, powiat staszowski",
  "tursko-wielkie": "Tursko Wielkie, gmina Osiek",
  boruty: "Boruty, powiat grójecki",
  lewiczyn: "Lewiczyn, powiat grójecki",
  kociszew: "Kociszew, powiat grójecki",
  bierwce: "Bierwce, powiat radomski",
  kowalkow: "Kowalków, mazowieckie",
  mlodynie: "Młodynie",
  bukowno: "Bukówno, gmina Radzanów",
  tymienica: "Tymienica, mazowieckie",
  wierzchowiny: "Wierzchowiny, gmina Jedlińsk",
};

const UA = "drzewo-genealogiczne-prywatne/0.1 (projekt lokalny, pojedyncze zapytania)";
const czekaj = (ms) => new Promise((r) => setTimeout(r, ms));

const wiersze = [];
for (const [id, q] of Object.entries(MIEJSCA)) {
  const plik = join(cache, `${id}.json`);
  let dane;
  if (existsSync(plik)) {
    dane = JSON.parse(readFileSync(plik, "utf8"));
  } else {
    const url = new URL("https://nominatim.openstreetmap.org/search");
    url.search = new URLSearchParams({ q, countrycodes: "pl", format: "jsonv2", addressdetails: "1", limit: "3" });
    const odp = await fetch(url, { headers: { "User-Agent": UA, "Accept-Language": "pl" } });
    if (odp.status === 403 || odp.status === 429) {
      console.error(`Nominatim odmówił (${odp.status}) — zatrzymuję się.`);
      process.exit(1);
    }
    if (!odp.ok) throw new Error(`${id}: HTTP ${odp.status}`);
    dane = { zapytanie: q, url: url.toString(), pobrano: new Date().toISOString(), wyniki: await odp.json() };
    writeFileSync(plik, JSON.stringify(dane, null, 2));
    await czekaj(1500);
  }
  const w = dane.wyniki[0];
  if (!w) { console.warn(`${id}: brak wyniku dla „${q}”`); continue; }
  const a = w.address ?? {};
  console.log(`${id.padEnd(10)} ${(+w.lat).toFixed(5)}, ${(+w.lon).toFixed(5)}  ${w.display_name}`);
  wiersze.push(
    `  ('${id}', ${(+w.lat).toFixed(5)}, ${(+w.lon).toFixed(5)}, ` +
    `'Nominatim (© OpenStreetMap, ODbL), ${dane.pobrano.slice(0, 10)}: ${w.osm_type}/${w.osm_id}', ` +
    `${a.municipality ? `'${a.municipality.replace(/'/g, "''")}'` : "null"})`
  );
}

writeFileSync(join(root, "db", "90_polozenie.sql"),
`-- Porcja 90: położenie miejsc na mapie (po wszystkich porcjach, które dodają miejsca).
-- WYGENEROWANE przez badania/nominatim.mjs z badania/nominatim/*.json — nie edytuj ręcznie.

update miejsce m set lat = v.lat, lon = v.lon, polozenie_zrodlo = v.zrodlo,
                     gmina = coalesce(m.gmina, v.gmina)
from (values
${wiersze.join(",\n")}
) v(id, lat, lon, zrodlo, gmina)
where m.id = v.id;

do $$ begin
  if exists (select 1 from miejsce where lat is null) then
    raise exception 'plik 90: są miejsca bez położenia: %',
      (select string_agg(id, ', ') from miejsce where lat is null);
  end if;
end $$;
`);
console.log("Zapisano db/90_polozenie.sql");
