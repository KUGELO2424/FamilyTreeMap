// Pobiera skany z listy (TSV: nazwa<TAB>adres), jeden po drugim, z przerwą.
// Uczciwy podpis, bez ponawiania: odpowiedź inna niż 200 albo nie-JPEG kończy pracę.
// Użycie: node badania/pobieranie/pobierz.mjs lista.tsv [przerwa_s]
import fs from 'node:fs';
const [lista, przerwa = '60'] = process.argv.slice(2);
const wiersze = fs.readFileSync(lista, 'utf8').split('\n').map((w) => w.trim()).filter((w) => w && !w.startsWith('#'));
const spij = (s) => new Promise((r) => setTimeout(r, s * 1000));
let pierwszy = true;
for (const w of wiersze) {
  const [nazwa, adres] = w.split('\t');
  const cel = `public/skany/${nazwa}`;
  if (fs.existsSync(cel)) { console.log(`jest już: ${nazwa}`); continue; }
  if (!pierwszy) await spij(Number(przerwa));
  pierwszy = false;
  const odp = await fetch(adres, { headers: { 'User-Agent': 'drzewo-genealogia/1.0' } });
  const bufor = Buffer.from(await odp.arrayBuffer());
  if (odp.status !== 200 || bufor[0] !== 0xff || bufor[1] !== 0xd8) {
    console.error(`STOP: ${nazwa} – status ${odp.status}, ${odp.headers.get('content-type')}, ${bufor.length} B`);
    process.exit(1);
  }
  fs.writeFileSync(cel, bufor);
  console.log(`${new Date().toLocaleTimeString('pl')} ${nazwa} ${(bufor.length / 1048576).toFixed(2)} MB`);
}
console.log('koniec');
