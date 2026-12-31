import Link from 'next/link';
import { notFound } from 'next/navigation';
import { q, rodzina } from '@/lib/db';
import { Kafelek, LegendaPewnosci, Znaczek } from '@/components/Klocki';
import { RODY, data, kolorRodu, lata, pelneImie } from '@/lib/slowa';
import { GaleriaSkanow } from '@/components/Podglad';
import Zyciorys from '@/components/Zyciorys';
import { SQL_WZMIANKI, wzmiankiZZycia } from '@/lib/zdarzenia';

export const dynamic = 'force-dynamic';

export async function generateMetadata({ params }) {
  const { id } = await params;
  const [o] = await q('select imie, nazwisko from osoba where id = $1', [id]);
  return { title: o ? `${o.imie} ${o.nazwisko ?? ''} – drzewo rodziny` : 'Nie ma takiej osoby' };
}

export default async function Osoba({ params }) {
  const { id } = await params;
  const r = await rodzina();
  const o = r.osoby.get(id);
  if (!o) notFound();

  const rodzice = (r.rodziceOsoby.get(id) ?? []).map((x) => ({ ...x, o: r.osoby.get(x.rodzic) }));
  const dzieci = (r.dzieciOsoby.get(id) ?? []).map((x) => ({ ...x, o: r.osoby.get(x.dziecko) }));
  const pobyty = [...(r.pobytyOsoby.get(id) ?? [])].sort((a, b) => (a.rok_od ?? a.rok_do ?? 9999) - (b.rok_od ?? b.rok_do ?? 9999));
  const malzenstwa = r.malzenstwa.filter((m) => m.a === id || m.b === id)
    .map((m) => ({ ...m, o: r.osoby.get(m.a === id ? m.b : m.a) })).filter((m) => m.o);
  const rodzenstwo = [...new Set(rodzice.flatMap((x) => (r.dzieciOsoby.get(x.rodzic) ?? []).map((d) => d.dziecko)))]
    .filter((x) => x !== id).map((x) => r.osoby.get(x));

  const [dowody, pytania, ciekawostki, wzmiankiSurowe] = await Promise.all([
    q(`select dw.rola, dw.pewnosc, dw.uzasadnienie, d.id, d.tytul, d.rodzaj, d.rok, d.obrazy
         from dowod dw join dokument d on d.id = dw.dokument
        where dw.osoba = $1 order by d.rok nulls last, d.id`, [id]),
    q(`select * from pytanie where osoba = $1 and status = 'otwarte' order by priorytet`, [id]),
    q(`select * from ciekawostka where osoba = $1`, [id]),
    q(`${SQL_WZMIANKI} and dw.osoba = $1`, [id]),
  ]);
  const wzmianki = wzmiankiZZycia(wzmiankiSurowe);

  // Ten sam skan przy kilku rolach (np. matka i świadek) pokazujemy raz; pierwszy obraz dokumentu.
  const skany = [...new Map(dowody.filter((d) => d.obrazy?.length).map((d) => [d.obrazy[0], { id: d.id, tytul: d.tytul, src: d.obrazy[0] }])).values()];

  const k = kolorRodu(o);
  const ur = data(o.ur_data, o.ur_rok, o.ur_okolo);
  const zg = data(o.zg_data, o.zg_rok, o.zg_okolo);

  const spis = [
    ['zyciorys', 'Życiorys'],
    skany.length && ['skany', 'Skany', skany.length],
    ['zrodla', 'Skąd to wiemy', dowody.length],
    pytania.length && ['pytania', 'Czego nie wiemy', pytania.length],
    ciekawostki.length && ['ciekawostki', 'Ciekawostki', ciekawostki.length],
  ].filter(Boolean);

  return (
    <>
      <nav className="na-skroty" aria-label="Ta osoba w innych widokach">
        <Link className="guzik jasny maly" href={`/?od=${id}`}>Przodkowie w drzewie</Link>
        <Link className="guzik jasny maly" href={`/rodzina?kto=${id}`}>Na planszy całej rodziny</Link>
      </nav>

      <p className="etykieta pierwsza">{rodzice.length ? 'Rodzice' : 'Rodziców jeszcze nie znamy'}</p>
      {rodzice.length > 0 && (
        <div className="pietro">{rodzice.map((x) => <Kafelek key={x.rodzic} o={x.o} />)}</div>
      )}

      <section className={`karta glowna ${k !== null ? 'r' + k : ''}`} aria-labelledby="imie">
        <div className="osoba-tytul">
          <div>
            <h1 id="imie">{pelneImie(o)}</h1>
            <span className="lata">{lata(o)}</span>
          </div>
          <Znaczek p={o.pewnosc} />
        </div>
        <dl className="fakty">
          <dt>Urodzenie</dt>
          <dd>{ur ?? 'nie wiemy'}{o.ur_miejsce_nazwa ? `, ${o.ur_miejsce_nazwa}${o.ur_miejsce_pewne ? '' : ' (?)'}` : ''}</dd>
          <dt>Śmierć</dt>
          <dd>{o.zyje ? 'żyje' : zg ? `${zg}${o.zg_miejsce_nazwa ? `, ${o.zg_miejsce_nazwa}` : ''}` : 'nie wiemy'}</dd>
          {o.rod.length > 0 && (<><dt>Gałąź</dt><dd>{o.rod.map((x) => RODY[x]?.nazwa ?? x).join(', ')}</dd></>)}
          {malzenstwa.map((m) => (
            <MalzenstwoWiersz key={m.id} m={m} />
          ))}
          {pobyty.length > 0 && (<><dt>Gdzie bywał{o.plec === 'K' ? 'a' : ''}</dt><dd>{pobyty.map((p, i) => (
            <span key={p.id}>{i > 0 && '; '}<Link href={`/mapa#${p.miejsce}`}>{p.miejsce_nazwa}</Link>{p.rok_od || p.rok_do ? ` ${p.rok_od && p.rok_do && p.rok_do !== p.rok_od ? `${p.rok_od}–${p.rok_do}` : p.rok_od ?? `do ${p.rok_do}`}` : ''}{p.opis ? ` – ${p.opis}` : ''}{p.pewnosc !== 'pewne' && ' (?)'}</span>
          ))}</dd></>)}
        </dl>
        {o.uwagi && (
          <details className="notatki">
            <summary>Notatki z poszukiwań</summary>
            <p>{o.uwagi}</p>
          </details>
        )}
      </section>

      {malzenstwa.length > 0 && (
        <>
          <p className="etykieta">{malzenstwa.length > 1 ? 'Małżonkowie' : o.plec === 'K' ? 'Mąż' : 'Żona'}</p>
          <div className="pietro">{malzenstwa.map((m) => <Kafelek key={m.id} o={m.o} />)}</div>
        </>
      )}
      <p className="etykieta">{dzieci.length ? `Dzieci (${dzieci.length})` : 'Dzieci nie mamy w drzewie'}</p>
      {dzieci.length > 0 && <div className="pietro">{dzieci.map((x) => <Kafelek key={x.dziecko} o={x.o} />)}</div>}

      {rodzenstwo.length > 0 && (
        <details className="karta" style={{ marginTop: '1.5rem' }} open={rodzenstwo.length <= 6}>
          <summary>Rodzeństwo ({rodzenstwo.length})</summary>
          <div className="pietro" style={{ justifyContent: 'flex-start' }}>{rodzenstwo.map((x) => <Kafelek key={x.id} o={x} />)}</div>
        </details>
      )}

      <nav className="spis" aria-label="Na tej stronie">
        {spis.map(([h, n, ile]) => <a key={h} href={`#${h}`}>{n}{ile ? <span>{ile}</span> : null}</a>)}
      </nav>

      <div id="zyciorys">
        <Zyciorys o={o} rodzice={rodzice} malzenstwa={malzenstwa} dzieci={dzieci} dowody={dowody} wzmianki={wzmianki} />
      </div>

      {skany.length > 0 && (
        <>
          <h2 id="skany">Zdjęcia i skany</h2>
          <p className="podpowiedz">Kliknij skan, żeby obejrzeć go na całym ekranie i powiększyć.</p>
          <GaleriaSkanow skany={skany} />
        </>
      )}

      <h2 id="zrodla">Skąd to wiemy</h2>
      <LegendaPewnosci />
      {dowody.length === 0 ? (
        <p>Nie mamy jeszcze żadnego dokumentu o tej osobie.</p>
      ) : (
        <>
        <ul className="lista">
          {dowody.slice(0, POKAZ).map((d, i) => <Dowod key={i} d={d} />)}
        </ul>
        {dowody.length > POKAZ && (
          <details className="wiecej">
            <summary className="guzik jasny">Pokaż jeszcze {dowody.length - POKAZ}</summary>
            <ul className="lista">{dowody.slice(POKAZ).map((d, i) => <Dowod key={i} d={d} />)}</ul>
          </details>
        )}
        </>
      )}

      {pytania.length > 0 && (
        <>
          <h2 id="pytania">Czego jeszcze nie wiemy</h2>
          <ul className="lista">
            {pytania.map((p) => (
              <li key={p.id} className="karta"><b>{p.tresc}</b>{p.jak_sprawdzic && <details className="notatki"><summary>Jak to sprawdzić</summary><p>{p.jak_sprawdzic}</p></details>}</li>
            ))}
          </ul>
        </>
      )}

      {ciekawostki.length > 0 && (
        <>
          <h2 id="ciekawostki">Ciekawostki</h2>
          <ul className="lista">{ciekawostki.map((c) => <li key={c.id} className="karta"><h3>{c.tytul}</h3><p>{c.tresc}</p></li>)}</ul>
        </>
      )}
    </>
  );
}

const POKAZ = 5;

function Dowod({ d }) {
  return (
    <li className="karta dowod">
      <div className="naglowek-dowodu">
        <Link href={`/dokumenty/${d.id}`}>{d.tytul}</Link>
        <Znaczek p={d.pewnosc} />
      </div>
      <p className="drobny">W dokumencie jako: {d.rola}</p>
      <p style={{ margin: '.3rem 0 0' }}>{d.uzasadnienie}</p>
    </li>
  );
}

function MalzenstwoWiersz({ m }) {
  const kiedy = data(m.data, m.rok);
  return (
    <>
      <dt>Ślub</dt>
      <dd>{[kiedy, m.miejsce_nazwa].filter(Boolean).join(', ') || 'data nieznana'}<br /><small>{m.o.plec === 'K' ? 'żona' : 'mąż'}: <Link href={`/osoba/${m.o.id}`}>{pelneImie(m.o)}</Link></small></dd>
    </>
  );
}
