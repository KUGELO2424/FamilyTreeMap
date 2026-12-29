#!/usr/bin/env node
// Zamienia badania/parafie.json na db/03_parafie.sql.
// Użycie: node badania/parafie_sql.mjs

import { readFileSync, writeFileSync } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";

const root = join(dirname(fileURLToPath(import.meta.url)), "..");
const parafie = JSON.parse(readFileSync(join(root, "badania", "parafie.json"), "utf8"));
const SPRAWDZONO = "2026-12-29";

const lit = (v) =>
  v === null || v === undefined || v === "" ? "null"
  : typeof v === "number" || typeof v === "boolean" ? String(v)
  : typeof v === "object" ? `'${JSON.stringify(v).replace(/'/g, "''")}'::jsonb`
  : `'${String(v).replace(/'/g, "''")}'`;

const kol = ["id", "nazwa", "wyznanie", "miejscowosc", "od_roku", "macierzysta", "archiwum", "zespol",
  "zespol_url", "akta_lata", "skany_online", "geneteka", "pewnosc", "uwagi"];

const wiersze = parafie.map((p) => "  (" + [...kol.map((k) => lit(p[k])), lit(SPRAWDZONO)].join(", ") + ")");

writeFileSync(join(root, "db", "03_parafie.sql"),
`-- Porcja 03: parafie i miejsca przechowywania ksiąg (stan na ${SPRAWDZONO}).
-- WYGENEROWANE przez badania/parafie_sql.mjs z badania/parafie.json — szczegóły i linki w badania/parafie.md.

insert into parafia (${kol.join(", ")}, sprawdzono) values
${wiersze.join(",\n")};

-- Do jakiej parafii należały nasze miejsca w interesującym nas czasie.
update miejsce set parafia = 'wierzbica-rk' where id = 'wierzbica';
update miejsce set parafia = 'kozienice-rk' where id = 'kozienice';
update miejsce set parafia = 'grodek-rk',
  uwagi = uwagi || ' Przed 1932 r. Garbatka należała do parafii Gródek (część może do Brzeźnicy); własna parafia od 22.02.1932.'
  where id = 'garbatka';
`);
console.log(`Zapisano db/03_parafie.sql (${parafie.length} parafii)`);
