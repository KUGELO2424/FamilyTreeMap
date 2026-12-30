#!/usr/bin/env node
// Przenosi lokalną bazę (Docker) do Neona, z którego czyta strona na Vercelu.
// Najpierw npm run db:build, potem npm run db:neon. Adres Neona: NEON_DATABASE_URL w .env.
import { spawnSync } from 'node:child_process';
import { readFileSync } from 'node:fs';

const env = Object.fromEntries(readFileSync(new URL('../.env', import.meta.url), 'utf8')
  .split('\n').map((w) => w.match(/^([A-Z_]+)=(.*)$/)).filter(Boolean).map((m) => [m[1], m[2].trim()]));
const NEON_URL = process.env.NEON_DATABASE_URL ?? env.NEON_DATABASE_URL;
if (!NEON_URL) { console.error('Brak NEON_DATABASE_URL w .env'); process.exit(1); }

const dump = spawnSync('docker', ['exec', 'drzewo-db', 'pg_dump', '-U', 'drzewo', '-d', 'drzewo', '--no-owner', '--no-privileges', '--clean', '--if-exists'],
  { encoding: 'utf8', maxBuffer: 1 << 30 });
if (dump.status !== 0) { console.error('pg_dump nie powiódł się:\n' + dump.stderr); process.exit(1); }

// Adres idzie przez zmienną środowiskową, nie przez argumenty – nie trafi do listy procesów.
const opcje = { encoding: 'utf8', env: { ...process.env, NEON_URL }, maxBuffer: 1 << 30 };
const wgraj = spawnSync('docker', ['exec', '-i', '-e', 'NEON_URL', 'drzewo-db', 'sh', '-c', 'psql "$NEON_URL" -v ON_ERROR_STOP=1 -q -1'], { ...opcje, input: dump.stdout });
if (wgraj.status !== 0) { console.error('Wgrywanie do Neona nie powiodło się (Neon bez zmian):\n' + wgraj.stderr); process.exit(1); }

const ile = spawnSync('docker', ['exec', '-e', 'NEON_URL', 'drzewo-db', 'sh', '-c',
  `psql "$NEON_URL" -tAc "select (select count(*) from osoba) || ' osób, ' || (select count(*) from dokument) || ' dokumentów'"`], opcje);
console.log('Neon zaktualizowany: ' + ile.stdout.trim());
