import Link from 'next/link';
import { q, tablica } from '@/lib/db';
import { Pigulka, Znaczek } from '@/components/Klocki';
import { GRUPY_DOKUMENTOW, RODY, grupaDokumentu } from '@/lib/slowa';

export const dynamic = 'force-dynamic';
export const metadata = { title: 'Dokumenty – drzewo rodziny' };

const PORCJA = 12;

export default async function Dokumenty({ searchParams }) {
  const sp = await searchParams;
  const wszystkie = await q(`
    select d.id, d.tytul, d.rodzaj, d.rok, d.parafia, d.miejscowosc, d.jezyk, d.url,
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
  const szukaj = (sp.q ?? '').trim();
  const ile = Math.max(parseInt(sp.ile) || PORCJA, PORCJA);

  const pasuje = (d, { g = grupa, r = rod } = {}) =>
    (!g || d.grupa === g) && (!r || d.rody.includes(r)) &&
    (!szukaj || `${d.tytul} ${d.parafia ?? ''} ${d.miejscowosc ?? ''} ${d.osoby.join(' ')} ${d.rok ?? ''}`.toLowerCase().includes(szukaj.toLowerCase()));

  const adres = (zmiany) => {
    const p = { ...(grupa && { grupa }), ...(rod && { rod }), ...(szukaj && { q: szukaj }), ...zmiany };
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
        <p>O kim?</p>
        <div className="rzad">
          <Pigulka href={adres({ rod: null })} wybrana={!rod} liczba={wszystkie.filter((d) => pasuje(d, { r: null })).length}>Cała rodzina</Pigulka>
          {Object.entries(RODY).map(([k, v]) => (
            <Pigulka key={k} href={adres({ rod: k })} wybrana={rod === k} liczba={wszystkie.filter((d) => pasuje(d, { r: k })).length}>{v.nazwa}</Pigulka>
          ))}
        </div>
      </div>

      {wynik.length === 0 ? (
        <div className="karta pusto">Nic takiego nie mamy. <Link href="/dokumenty">Pokaż wszystko</Link></div>
      ) : (
        <>
          <ul className="siatka lista">
            {widoczne.map((d) => (
              <li key={d.id}>
                <Link href={`/dokumenty/${d.id}`} className="karta" style={{ display: 'block', height: '100%', textDecoration: 'none', color: 'inherit' }}>
                  <small className="podpowiedz">{d.rodzaj}{d.rok ? ` · ${d.rok}` : ''}</small>
                  <b style={{ display: 'block', margin: '.2rem 0 .4rem' }}>{d.tytul}</b>
                  {d.osoby.length > 0 && <small>O kim: {d.osoby.slice(0, 4).join(', ')}{d.osoby.length > 4 ? ` i ${d.osoby.length - 4} innych` : ''}</small>}
                  <div style={{ marginTop: '.5rem' }}><Znaczek p={d.pewnosc} /></div>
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
