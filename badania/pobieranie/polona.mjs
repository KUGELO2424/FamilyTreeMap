// Pobiera pojedyncze strony z Polony (IIIF), tylko z obiektów w domenie publicznej.
// Lista TSV: nazwa<TAB>uuid<TAB>indeks_strony (0 = pierwszy skan, jak parametr ?page= w item-view).
// Przerwa między obiektami (domyślnie 60 s). Bez ponawiania: błąd kończy pracę.
// Użycie: node badania/pobieranie/polona.mjs lista.tsv [przerwa_s] [szerokość]
import fs from 'node:fs';
const [lista, przerwa = '60', szer = '2400'] = process.argv.slice(2);
const UA = { headers: { 'User-Agent': 'drzewo-genealogia/1.0' } };
const spij = (s) => new Promise((r) => setTimeout(r, s * 1000));
const api = 'https://polona.pl/api/library-object-query/digital-objects/';
const json = async (u) => { const o = await fetch(u, UA); if (o.status !== 200) throw new Error(`${o.status} ${u}`); return o.json(); };
let pierwszy = true;
for (const w of fs.readFileSync(lista, 'utf8').split('\n').map((x) => x.trim()).filter((x) => x && !x.startsWith('#'))) {
  const [nazwa, uuid, idx] = w.split('\t');
  const cel = `public/skany/${nazwa}`;
  if (fs.existsSync(cel)) { console.log(`jest już: ${nazwa}`); continue; }
  if (!pierwszy) await spij(Number(przerwa));
  pierwszy = false;
  const det = await json(`${api}${uuid}/front-office-details`);
  const lic = det?.license?.baseName;
  const zaw = await json(`${api}${uuid}/contents`);
  if (lic !== 'Domena Publiczna' || zaw.copyrightProtected) { console.log(`POMIJAM ${nazwa}: licencja „${lic}”`); continue; }
  const strona = zaw.pages[0].content[Number(idx)];
  const iiif = strona?.iiifImageAPIManifest?.replace(/\/info\.json$/, '');
  if (!iiif) { console.error(`STOP: ${nazwa} – brak IIIF dla strony ${idx}`); process.exit(1); }
  let odp = await fetch(`${iiif}/full/${szer},/0/default.jpg`, UA);
  // IIIF 3 nie powiększa: strona węższa niż ${szer} px daje 400 – wtedy bierzemy rozmiar oryginalny.
  if (odp.status === 400) odp = await fetch(`${iiif}/full/max/0/default.jpg`, UA);
  const buf = Buffer.from(await odp.arrayBuffer());
  if (odp.status !== 200 || buf[0] !== 0xff || buf[1] !== 0xd8) { console.error(`STOP: ${nazwa} – status ${odp.status}, ${buf.length} B`); process.exit(1); }
  fs.writeFileSync(cel, buf);
  console.log(`${new Date().toLocaleTimeString('pl')} ${nazwa} (skan ${strona.label?.pageNumber ?? Number(idx) + 1}, ${strona.fileName}) ${(buf.length / 1048576).toFixed(2)} MB`);
}
console.log('koniec');
