import 'server-only';
import pg from 'pg';

// Jedno połączenie na proces (w trybie dev Next przeładowuje moduły).
const pool = globalThis.__drzewoPool ??= new pg.Pool({
  connectionString: process.env.DATABASE_URL,
  max: 4,
});

export async function q(sql, params = []) {
  const { rows } = await pool.query(sql, params);
  return rows;
}

// Cała rodzina naraz: osób jest ok. 100, więc prościej trzymać je w pamięci.
export async function rodzina() {
  const [osoby, rodzice, malzenstwa, pobyty] = await Promise.all([
    q(`select o.*, m.nazwa as ur_miejsce_nazwa, z.nazwa as zg_miejsce_nazwa,
              (select count(*)::int from dowod d where d.osoba = o.id) as dowody
         from osoba o
         left join miejsce m on m.id = o.ur_miejsce
         left join miejsce z on z.id = o.zg_miejsce`),
    q(`select * from rodzic`),
    q(`select ma.*, mi.nazwa as miejsce_nazwa from malzenstwo ma left join miejsce mi on mi.id = ma.miejsce`),
    q(`select p.*, mi.nazwa as miejsce_nazwa from pobyt p join miejsce mi on mi.id = p.miejsce`),
  ]);
  for (const o of osoby) o.rod = tablica(o.rod);
  const po = new Map(osoby.map((o) => [o.id, o]));
  const rodziceOsoby = new Map();
  const dzieciOsoby = new Map();
  for (const r of rodzice) {
    if (!po.has(r.dziecko) || !po.has(r.rodzic)) continue;
    (rodziceOsoby.get(r.dziecko) ?? rodziceOsoby.set(r.dziecko, []).get(r.dziecko)).push(r);
    (dzieciOsoby.get(r.rodzic) ?? dzieciOsoby.set(r.rodzic, []).get(r.rodzic)).push(r);
  }
  // Ojciec przed matką.
  for (const lista of rodziceOsoby.values())
    lista.sort((a, b) => (po.get(a.rodzic).plec === 'M' ? -1 : 1) - (po.get(b.rodzic).plec === 'M' ? -1 : 1));
  for (const lista of dzieciOsoby.values())
    lista.sort((a, b) => (po.get(a.dziecko).ur_rok ?? 9999) - (po.get(b.dziecko).ur_rok ?? 9999));
  const pobytyOsoby = new Map();
  for (const p of pobyty) (pobytyOsoby.get(p.osoba) ?? pobytyOsoby.set(p.osoba, []).get(p.osoba)).push(p);
  return { osoby: po, rodziceOsoby, dzieciOsoby, malzenstwa, pobytyOsoby };
}

export const KORZEN = 'grzegorz-kucharski-1999';
// Od kogo liczymy linie przodków na mapie wędrówek: Grzegorz i – dla Nowotarskich – Jacek (drugi mąż mamy).
export const KORZENIE = [KORZEN, 'jacek-nowotarski-1967'];

// Tablice enumów (rod[]) pg oddaje jako tekst „{a,b}”.
export function tablica(v) {
  if (Array.isArray(v)) return v;
  if (typeof v !== 'string') return [];
  return v.replace(/^{|}$/g, '').split(',').filter(Boolean);
}
