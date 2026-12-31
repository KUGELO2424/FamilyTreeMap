#!/usr/bin/env node
// Odbudowuje bazę z plików: schema.sql + db/NN_*.sql + kontrole.sql, w jednej transakcji.
// Przed przebudową robi kopię zapasową do kopie/ (poza Gitem).
// Użycie: npm run db:build   (opcja --bez-kopii pomija kopię)

import { spawnSync } from "node:child_process";
import { readFileSync, readdirSync, mkdirSync, writeFileSync, existsSync } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";

const root = join(dirname(fileURLToPath(import.meta.url)), "..");
const db = join(root, "db");
const KONTENER = "drzewo-db";
const PSQL = ["exec", "-i", "-e", "PGCLIENTENCODING=UTF8", KONTENER, "psql", "-U", "drzewo", "-d", "drzewo"];

function docker(args, input) {
  const r = spawnSync("docker", args, { input, encoding: "utf8", maxBuffer: 1 << 30 });
  if (r.error) throw r.error;
  return r;
}

// 1. Czy kontener działa?
const stan = docker(["inspect", "-f", "{{.State.Running}}", KONTENER]);
if (stan.stdout.trim() !== "true") {
  console.error(`Kontener ${KONTENER} nie działa. Uruchom: docker compose up -d`);
  process.exit(1);
}

// 2. Kopia zapasowa (gdy baza ma już tabele).
if (!process.argv.includes("--bez-kopii")) {
  const ma = docker([...PSQL, "-tAc", "select to_regclass('public.osoba') is not null"]);
  if (ma.stdout.trim() === "t") {
    const dump = docker(["exec", KONTENER, "pg_dump", "-U", "drzewo", "-d", "drzewo"]);
    if (dump.status !== 0) {
      console.error("Kopia zapasowa nie powiodła się, przerywam.\n" + dump.stderr);
      process.exit(1);
    }
    const kopie = join(root, "kopie");
    mkdirSync(kopie, { recursive: true });
    const plik = join(kopie, `drzewo-${new Date().toISOString().replace(/[:.]/g, "-")}.sql`);
    writeFileSync(plik, dump.stdout);
    console.log(`Kopia zapasowa: ${plik}`);
  }
}

// 3. Składamy skrypt.
const porcje = readdirSync(db).filter((f) => /^\d+_.*\.sql$/.test(f)).sort((a, b) => parseInt(a) - parseInt(b) || a.localeCompare(b));
const czesci = ["set client_min_messages = warning; drop schema public cascade; create schema public;",readFileSync(join(db, "schema.sql"), "utf8")];

// Wyniki z indeksów (Geneteka itp.) zamienione na SQL — pojawią się w kolejnych fazach.
const indeksy = join(db, "wygenerowane", "indeksy.sql");
if (existsSync(indeksy)) czesci.push(readFileSync(indeksy, "utf8"));

for (const f of porcje) czesci.push(`-- ===== ${f} =====\n` + readFileSync(join(db, f), "utf8"));
czesci.push(readFileSync(join(db, "kontrole.sql"), "utf8"));

// 4. Jedna transakcja; błąd = nic się nie zmienia.
const wynik = docker([...PSQL, "-v", "ON_ERROR_STOP=1", "-q", "-1"], czesci.join("\n\n"));
if (wynik.status !== 0) {
  console.error("Budowa NIE powiodła się, baza bez zmian:\n" + wynik.stderr);
  process.exit(1);
}

// 5. Podsumowanie.
const pods = docker([
  ...PSQL, "-tAF", " ", "-c",
  `select 'osoby', count(*) from osoba union all
   select '  w tym żyjące', count(*) from osoba where zyje union all
   select 'relacje rodzic-dziecko', count(*) from rodzic union all
   select 'małżeństwa', count(*) from malzenstwo union all
   select 'dokumenty', count(*) from dokument union all
   select 'dowody', count(*) from dowod union all
   select 'pobyty (praca, mieszkanie…)', count(*) from pobyt union all
   select 'miejsca BEZ położenia na mapie', count(*) from miejsce where lat is null union all
   select 'otwarte pytania', count(*) from pytanie where status = 'otwarte' union all
   select 'najstarszy znany rok urodzenia', min(ur_rok) from osoba`,
]);
console.log(`Zbudowano z ${porcje.length} plików: ${porcje.join(", ")}`);
console.log(pods.stdout.trim().split("\n").map((l) => "  " + l).join("\n"));
