import Link from 'next/link';
import { q, tablica } from '@/lib/db';
import { FiltrRodow, Pigulka, Znaczek } from '@/components/Klocki';
import { Miniatura } from '@/components/Skany';
import { GRUPY_DOKUMENTOW, RODY, grupaDokumentu } from '@/lib/slowa';

export const dynamic = 'force-dynamic';
export const metadata = { title: 'Dokumenty – drzewo rodziny' };

const PORCJA = 12;

export default async function Dokumenty({ searchParams }) {
  const sp = await searchParams;
  const wszystkie = await q(`
    select d.id, d.tytul, d.rodzaj, d.rok, d.parafia, d.miejscowosc, d.jezyk, d.url, d.obrazy,
           coalesce(array_agg(distinct r) filter (where r is not null), '{}') as rody,
           coalesce(array_agg(distinct o.imie || ' ' || coalesce(o.nazwisko, '')) filter (where o.id is not null), '{}') as osoby,
           (array_agg(dw.pewnosc order by dw.pewnosc))[1] as pewnosc
      from dokument d
      left join dowod dw on dw.dokument = d.id
      left join osoba o on o.id = dw.osoba
      left join lateral unnest(o.rod) r on true
     group by d.id
     order by d.rok nulls last, d.id`);
  for (const d of wszystkie) { d.rody = tablica(d.rody).map(String); d.grupa = grupaDokumentu(d.rodzaj); }

  const grupa = GRUPY_DOKUMENTOW[sp.grupa] ? sp.grupa : null;
  const rod = RODY[sp.rod] ? sp.rod : null;
  const tylkoSkany = sp.skan === '1';
  const szukaj = (sp.q ?? '').trim();
  const ile = Math.max(parseInt(sp.ile) || PORCJA, PORCJA);

  const pasuje = (d, { g = grupa, r = rod, s = tylkoSkany } = {}) =>
    (!g || d.grupa === g) && (!r || d.rody.includes(r)) && (!s || d.obrazy?.length > 0) &&
    (!szukaj || `${d.tytul} ${d.parafia ?? ''} ${d.miejscowosc ?? ''} ${d.osoby.join(' ')} ${d.rok ?? ''}`.toLowerCase().includes(szukaj.toLowerCase()));

  const adres = (zmiany) => {
    const p = { ...(grupa && { grupa }), ...(rod && { rod }), ...(tylkoSkany && { skan: '1' }), ...(szukaj && { q: szukaj }), ...zmiany };
    for (const k of Object.keys(p)) if (p[k] == null) delete p[k];
    const s = new URLSearchParams(p).toString();
    return '/dokumenty' + (s ? '?' + s : '');
  };

  const wynik = wszystkie.filter((d) => pasuje(d));
  const widoczne = wynik.slice(0, ile);

  return (
    <>
      <h1>Dokumenty</h1>
      <p className="podpowiedz">Kliknij dokument, żeby zobaczyć, co w nim jest, kogo dotyczy i gdzie leży skan.</p>

      <form className="szukaj" action="/dokumenty">
        {grupa && <input type="hidden" name="grupa" value={grupa} />}
        {rod && <input type="hidden" name="rod" value={rod} />}
        {tylkoSkany && <input type="hidden" name="skan" value="1" />}
        <label htmlFor="q" className="sr" style={{ position: 'absolute', left: '-9999px' }}>Szukaj</label>
        <input id="q" name="q" defaultValue={szukaj} placeholder="Szukaj: nazwisko, wieś, rok…" />
        <button className="guzik">Szukaj</button>
      </form>

      <div className="filtry">
        <p>O czym?</p>
        <div className="rzad">
          <Pigulka href={adres({ grupa: null })} wybrana={!grupa} liczba={wszystkie.filter((d) => pasuje(d, { g: null })).length}>Wszystko</Pigulka>
          {Object.entries(GRUPY_DOKUMENTOW).map(([k, n]) => (
            <Pigulka key={k} href={adres({ grupa: k })} wybrana={grupa === k} liczba={wszystkie.filter((d) => pasuje(d, { g: k })).length}>{n}</Pigulka>
          ))}
        </div>
        <p>Ze skanem?</p>
        <div className="rzad">
          <Pigulka href={adres({ skan: null })} wybrana={!tylkoSkany} liczba={wszystkie.filter((d) => pasuje(d, { s: false })).length}>Wszystkie</Pigulka>
          <Pigulka href={adres({ skan: '1' })} wybrana={tylkoSkany} liczba={wszystkie.filter((d) => pasuje(d, { s: true })).length}>Tylko ze skanem</Pigulka>
        </div>
        <FiltrRodow pytanie="O której gałęzi?" wszystkie="Cała rodzina" wybrany={rod} adres={(k) => adres({ rod: k })} liczba={(k) => wszystkie.filter((d) => pasuje(d, { r: k })).length} />
      </div>

      {wynik.length === 0 ? (
        <div className="karta pusto">Nic takiego nie mamy. <Link href="/dokumenty">Pokaż wszystko</Link></div>
      ) : (
        <>
          <ul className="siatka lista">
            {widoczne.map((d) => (
              <li key={d.id}>
                <Link href={`/dokumenty/${d.id}`} className="karta kafel-dokumentu">
                  {d.rody.length > 0 && (
                    <span className="paski-rodow" aria-label={`Gałęzie: ${Object.keys(RODY).filter((k) => d.rody.includes(k)).map((k) => RODY[k].nazwa).join(', ')}`}>
                      {Object.keys(RODY).filter((k) => d.rody.includes(k)).map((k) => <i key={k} className={`r${RODY[k].nr}`} />)}
                    </span>
                  )}
                  {d.obrazy?.length > 0 && <Miniatura src={d.obrazy[0]} alt="" />}
                  <small className="drobny">{d.rodzaj}{d.rok ? ` · ${d.rok}` : ''}</small>
                  <b style={{ display: 'block', margin: '.2rem 0 .4rem' }}>{d.tytul}</b>
                  {d.osoby.length > 0 && <small>O kim: {d.osoby.slice(0, 4).join(', ')}{d.osoby.length > 4 ? ` i ${d.osoby.length - 4} innych` : ''}</small>}
                  <div className="dol"><Znaczek p={d.pewnosc} /></div>
                </Link>
              </li>
            ))}
          </ul>
          <p className="podpowiedz" style={{ marginTop: '1rem' }}>Widać {widoczne.length} z {wynik.length}.</p>
          {widoczne.length < wynik.length && (
            <Link className="guzik" href={adres({ ile: String(ile + PORCJA) })} scroll={false}>Pokaż jeszcze {Math.min(PORCJA, wynik.length - widoczne.length)}</Link>
          )}
        </>
      )}
    </>
  );
}
