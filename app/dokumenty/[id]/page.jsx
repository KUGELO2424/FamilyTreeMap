import fs from 'node:fs/promises';
import path from 'node:path';
import Link from 'next/link';
import { notFound } from 'next/navigation';
import { q } from '@/lib/db';
import { Notatka, Znaczek } from '@/components/Klocki';
import { sciezkaSkanu, zrodloSkanu } from '@/components/Skany';

export const dynamic = 'force-dynamic';

const NAZWY_POL = {
  data: 'Data', data_aktu: 'Data aktu', data_zgonu: 'Data zgonu', data_urodzenia: 'Data urodzenia',
  pan_mlody: 'Pan młody', panna_mloda: 'Panna młoda', swiadkowie: 'Świadkowie', zapowiedzi: 'Zapowiedzi',
  dziecko: 'Dziecko', ojciec: 'Ojciec', matka: 'Matka', zmarla: 'Zmarła', zmarly: 'Zmarły', dzieci: 'Dzieci',
  zglaszajacy: 'Zgłaszający', indeks_familysearch: 'Indeks FamilySearch', indeks_geneteka: 'Indeks Geneteki', skan: 'Gdzie jest skan', miejscowosc: 'Miejscowość', rodzenstwo: 'Rodzeństwo',
};

export async function generateMetadata({ params }) {
  const { id } = await params;
  const [d] = /^\d+$/.test(id) ? await q('select tytul from dokument where id = $1', [id]) : [];
  return { title: d ? `${d.tytul} – dokumenty` : 'Nie ma takiego dokumentu' };
}

export default async function Dokument({ params }) {
  const { id } = await params;
  if (!/^\d+$/.test(id)) notFound();
  const [d] = await q('select d.*, p.nazwa as parafia_nazwa from dokument d left join parafia p on p.id = d.parafia where d.id = $1', [id]);
  if (!d) notFound();
  const osoby = await q(`select dw.rola, dw.pewnosc, dw.uzasadnienie, o.id, o.imie, o.nazwisko
                           from dowod dw join osoba o on o.id = dw.osoba where dw.dokument = $1 order by o.ur_rok nulls last`, [id]);
  const notatka = await czytajNotatke(d.uwagi);
  const tresc = Object.entries(d.tresc ?? {});

  return (
    <>
      <p className="podpowiedz"><Link href="/dokumenty">← Wszystkie dokumenty</Link></p>
      <section className="karta glowna">
        <small className="podpowiedz">{d.rodzaj}{d.rok ? ` · ${d.rok}` : ''}{d.nr_aktu ? ` · akt nr ${d.nr_aktu}` : ''}</small>
        <h1 className="tytul-dokumentu">{d.tytul}</h1>
        <dl className="fakty">
          {d.parafia && (<><dt>Parafia</dt><dd>{d.parafia_nazwa ?? d.parafia}</dd></>)}
          {d.miejscowosc && (<><dt>Miejscowość</dt><dd>{d.miejscowosc}</dd></>)}
          {d.jezyk && (<><dt>Język</dt><dd>{d.jezyk}</dd></>)}
          {d.pobrano && (<><dt>Sprawdzone</dt><dd>{new Date(d.pobrano).toLocaleDateString('pl-PL')}</dd></>)}
        </dl>
        {d.url && (
          <p style={{ marginBottom: 0 }}>
            <a className="guzik" href={d.url} target="_blank" rel="noreferrer">Zobacz u źródła ↗</a>
          </p>
        )}
      </section>

      {d.obrazy?.length > 0 && (
        <>
          <h2>{d.obrazy.length > 1 ? 'Skany' : 'Skan'}</h2>
          <p className="podpowiedz">Kliknij skan, żeby otworzyć go w pełnej wielkości i powiększyć.</p>
          {d.obrazy.map((src, i) => (
            <figure key={src} className="karta skan">
              <a href={sciezkaSkanu(src)} target="_blank" rel="noreferrer">
                {/* Zwykły <img> w pełnej jakości – pismo ma być czytelne. */}
                <img src={sciezkaSkanu(src)} alt={`Skan ${i + 1}: ${d.tytul}`} loading={i ? 'lazy' : 'eager'} />
              </a>
              {zrodloSkanu(d.url) && <figcaption>Źródło: {zrodloSkanu(d.url)}</figcaption>}
            </figure>
          ))}
        </>
      )}

      {tresc.length > 0 && (
        <>
          <h2>Co jest w dokumencie</h2>
          <div className="karta">
            <dl className="fakty">
              {tresc.map(([k, v]) => (
                <Wiersz key={k} k={k} v={v} />
              ))}
            </dl>
          </div>
        </>
      )}

      {d.tlumaczenie && (<><h2>Tłumaczenie</h2><div className="karta cytat">{d.tlumaczenie}</div></>)}

      {notatka && (
        <details className="karta" open style={{ marginTop: '1.6rem' }}>
          <summary>Pełny odczyt i nasze uwagi</summary>
          <div><Notatka tekst={notatka} /></div>
        </details>
      )}

      <h2>Kogo dotyczy</h2>
      {osoby.length === 0 ? <p>Nie powiązaliśmy go jeszcze z nikim z drzewa.</p> : (
        <ul className="lista">
          {osoby.map((o, i) => (
            <li key={i} className="karta">
              <div className="rzad" style={{ justifyContent: 'space-between' }}>
                <span><Link href={`/osoba/${o.id}`}>{o.imie} {o.nazwisko}</Link> – {o.rola}</span>
                <Znaczek p={o.pewnosc} />
              </div>
              <p style={{ margin: '.3rem 0 0' }}>{o.uzasadnienie}</p>
            </li>
          ))}
        </ul>
      )}

      {d.uwagi && !notatka && (<><h2>Uwagi</h2><p>{d.uwagi}</p></>)}
    </>
  );
}

const SLOWA = {
  slub: 'ślub', slubu: 'ślubu', ur: 'urodzenia', zg: 'zgonu', jul: '(kalendarz juliański)', chrzcil: 'chrzcił', ksiadz: 'ksiądz', ksiegi: 'księgi',
  majatek: 'majątek', maz: 'mąż', miejscowosc: 'miejscowość', mieszkancy: 'mieszkańcy', mlodego: 'młodego', mloda: 'młoda', mlodej: 'młodej', mlody: 'młody',
  ogloszenie: 'ogłoszenie', okreg: 'okręg', pochowek: 'pochówek', pochowanie: 'pochowanie', pozostawil: 'pozostawił', pozostawila: 'pozostawiła',
  przedslubna: 'przedślubna', sad: 'sąd', sasiedztwo: 'sąsiedztwo', spisal: 'spisał', swiadkowie: 'świadkowie', tresc: 'treść', udzielil: 'udzielił',
  wlasciciele: 'właściciele', zglaszajaca: 'zgłaszająca', zglaszajacy: 'zgłaszający', zmarla: 'zmarła', zmarly: 'zmarły', zona: 'żona',
  zrodla: 'źródła', zrodlo: 'źródło', zyja: 'żyją', rodzenstwo: 'rodzeństwo', stanislawa: 'Stanisława', pinsk: 'Pińsk', familysearch: 'FamilySearch',
  geneteka: 'Geneteki', ha: '(ha)', nr: 'nr', wladyslaw: 'Władysław', dzial: 'dział', stryjowie: 'stryjowie', liczba: 'liczba',
};

function nazwaPola(k) {
  if (NAZWY_POL[k]) return NAZWY_POL[k];
  if (/[A-ZĄĆĘŁŃÓŚŹŻ ]/.test(k)) return k;
  const s = k.split('_').map((w) => SLOWA[w] ?? w).join(' ');
  return s.charAt(0).toUpperCase() + s.slice(1);
}

function jakoTekst(v) {
  if (v === true) return 'tak';
  if (v === false) return 'nie';
  if (Array.isArray(v)) return v.map(jakoTekst).join('; ');
  if (v && typeof v === 'object') return Object.entries(v).map(([k, x]) => `${nazwaPola(k).toLowerCase()}: ${jakoTekst(x)}`).join(', ');
  return String(v);
}

function Wiersz({ k, v }) {
  return (<><dt>{nazwaPola(k)}</dt><dd>{jakoTekst(v)}</dd></>);
}

// Notatka z odczytem leży w repozytorium (badania/...md); czytamy tylko pliki z katalogu badania.
async function czytajNotatke(uwagi) {
  const m = uwagi?.match(/badania\/[\w\-./ąćęłńóśźżĄĆĘŁŃÓŚŹŻ]+?\.md/);
  if (!m) return null;
  const baza = path.join(process.cwd(), 'badania');
  const plik = path.join(baza, m[0].slice('badania/'.length));
  if (!plik.startsWith(baza + path.sep)) return null;
  try { return await fs.readFile(plik, 'utf8'); } catch { return null; }
}
