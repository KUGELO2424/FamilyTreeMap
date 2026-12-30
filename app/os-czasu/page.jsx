import Link from 'next/link';
import { q, rodzina } from '@/lib/db';
import { FiltrRodow, Pigulka } from '@/components/Klocki';
import { RODY, data, kolorRodu, pelneImie, wiekZmarlego } from '@/lib/slowa';
import { HISTORIA, GDZIE } from '@/lib/historia';
import { SQL_WZMIANKI, poSmierci, wzmiankiZZycia } from '@/lib/zdarzenia';

export const dynamic = 'force-dynamic';
export const metadata = { title: 'Oś czasu – drzewo rodziny' };

const RODZAJE = {
  ur: 'Narodziny',
  slub: 'Ślub',
  zg: 'Śmierć',
  zycie: 'Z dokumentów',
};

export default async function OsCzasu({ searchParams }) {
  const sp = await searchParams;
  const rod = RODY[sp.rod] ? sp.rod : null;
  const bezHistorii = sp.historia === 'nie';
  const r = await rodzina();
  const wzmianki = wzmiankiZZycia(await q(SQL_WZMIANKI));

  const wszystkie = [];
  for (const o of r.osoby.values()) {
    const rok = o.ur_data ? new Date(o.ur_data).getFullYear() : o.ur_rok;
    if (rok) wszystkie.push({ typ: 'ur', rok, data: o.ur_data, okolo: o.ur_okolo, osoby: [o], miejsce: o.ur_miejsce_nazwa });
    const rokZ = o.zg_data ? new Date(o.zg_data).getFullYear() : o.zg_rok;
    if (rokZ && !o.zyje) wszystkie.push({ typ: 'zg', rok: rokZ, data: o.zg_data, okolo: o.zg_okolo, osoby: [o], miejsce: o.zg_miejsce_nazwa, wiek: wiek(o) });
  }
  for (const m of r.malzenstwa) {
    const rok = m.data ? new Date(m.data).getFullYear() : m.rok;
    const a = r.osoby.get(m.a), b = r.osoby.get(m.b);
    if (rok && a && b) wszystkie.push({ typ: 'slub', rok, data: m.data, osoby: [a, b], miejsce: m.miejsce_nazwa });
  }
  for (const w of wzmianki) {
    const o = r.osoby.get(w.osoba);
    if (o) wszystkie.push({ typ: 'zycie', rok: w.rok, osoby: [o], rola: w.rola + poSmierci(w, o), zrodlo: w.zrodlo, dokument: w.dokument });
  }

  const pasuje = (z) => !rod || z.osoby.some((o) => o.rod.includes(rod));
  const rodzinne = wszystkie.filter(pasuje);
  const historia = bezHistorii ? [] : HISTORIA.map((h) => ({ typ: 'hist', ...h, zyli: zyjacyW(h.rok, r.osoby, rod) }))
    // Wydarzenie historyczne pokazujemy, gdy ktoś z wybranej gałęzi wtedy żył albo gdy oś i tak obejmuje ten rok.
    .filter((h) => h.zyli.length > 0 || (rodzinne.length && h.rok >= Math.min(...rodzinne.map((z) => z.rok)) && h.rok <= Math.max(...rodzinne.map((z) => z.rok))));

  const KOL = { hist: 0, ur: 1, slub: 2, zycie: 3, zg: 4 };
  const lista = [...rodzinne, ...historia].sort((a, b) =>
    a.rok - b.rok || (a.data && b.data ? new Date(a.data) - new Date(b.data) : 0) || KOL[a.typ] - KOL[b.typ]);

  const dekady = new Map();
  for (const z of lista) {
    const d = Math.floor(z.rok / 10) * 10;
    (dekady.get(d) ?? dekady.set(d, []).get(d)).push(z);
  }
  const stulecia = [...new Set([...dekady.keys()].map((d) => Math.floor(d / 100) * 100))];
  const adres = (zm) => {
    const p = new URLSearchParams();
    const x = { rod, historia: bezHistorii ? 'nie' : null, ...zm };
    for (const [k, v] of Object.entries(x)) if (v) p.set(k, v);
    const s = p.toString();
    return s ? `/os-czasu?${s}` : '/os-czasu';
  };

  return (
    <>
      <h1>Oś czasu</h1>
      <p className="podpowiedz">Życie rodziny rok po roku: narodziny, śluby, śmierci i urzędy z dawnych gazet i kalendarzy. Między nimi wielkie wydarzenia historii – i kto z rodziny je przeżył.</p>
      <div className="filtry">
        <FiltrRodow wybrany={rod} adres={(k) => adres({ rod: k })}
          liczba={(k) => (k ? wszystkie.filter((z) => z.osoby.some((o) => o.rod.includes(k))).length : wszystkie.length)} />
        <p>Historia w tle?</p>
        <div className="rzad">
          <Pigulka href={adres({ historia: null })} wybrana={!bezHistorii}>Pokaż</Pigulka>
          <Pigulka href={adres({ historia: 'nie' })} wybrana={bezHistorii}>Tylko rodzina</Pigulka>
        </div>
        <p>Skocz do wieku:</p>
        <div className="rzad">
          {stulecia.map((s) => <a key={s} className="pigulka" href={`#w${s}`}>{wiekRzymski(s)}</a>)}
        </div>
      </div>

      {lista.length === 0 && <div className="karta pusto">Nic tu nie ma. <Link href="/os-czasu">Pokaż wszystko</Link></div>}

      <ol className="os">
        {[...dekady.entries()].map(([d, zdarzenia]) => (
          <li key={d} className="os-dekada" id={d % 100 === 0 || d === [...dekady.keys()][0] ? `w${Math.floor(d / 100) * 100}` : undefined}>
            <h2>{d}–{d + 9}</h2>
            <ol>
              {zdarzenia.map((z, i) => <Zdarzenie key={i} z={z} />)}
            </ol>
          </li>
        ))}
      </ol>
    </>
  );
}

function Zdarzenie({ z }) {
  if (z.typ === 'hist') {
    return (
      <li className="os-hist">
        <span className="os-rok">{z.rok}</span>
        <div>
          <b>{z.tytul}</b> <small className="os-gdzie">{GDZIE[z.gdzie]}</small>
          <p>{z.opis}</p>
          {z.zyli.length > 0 && (
            <p className="drobny">
              Żyli wtedy: {z.zyli.slice(0, 8).map((x, i) => (
                <span key={x.o.id}>{i > 0 && ', '}<Link href={`/osoba/${x.o.id}`}>{x.o.imie} {x.o.nazwisko}</Link>{x.lat !== null && ` (${x.lat === 0 ? 'niemowlę' : `${x.okolo ? 'ok. ' : ''}${x.lat} ${lata(x.lat)}`})`}</span>
              ))}
              {z.zyli.length > 8 && ` i jeszcze ${z.zyli.length - 8} ${z.zyli.length - 8 === 1 ? 'osoba' : 'osób'}`}
            </p>
          )}
        </div>
      </li>
    );
  }
  const k = kolorRodu({ rod: [...new Set(z.osoby.flatMap((o) => o.rod))] });
  const kiedy = z.data ? data(z.data) : (z.okolo ? 'ok. ' : '') + z.rok;
  const imie = (o) => <Link href={`/osoba/${o.id}`}>{pelneImie(o)}</Link>;
  return (
    <li className={`os-rodz ${k !== null ? 'r' + k : ''}`}>
      <span className="os-rok">{z.rok}</span>
      <div>
        <small className="os-typ">{RODZAJE[z.typ]}</small>{' '}
        {z.typ === 'slub' ? <>{imie(z.osoby[0])} i {imie(z.osoby[1])}</> : imie(z.osoby[0])}
        {z.typ === 'zycie' ? (
          <> – {z.rola}<br /><small className="drobny">Źródło: <Link href={`/dokumenty/${z.dokument}`}>{z.zrodlo}</Link></small></>
        ) : (
          <Szczegoly s={[z.data || z.okolo ? kiedy : null, z.miejsce, z.wiek ? `w wieku ${z.wiek}` : null].filter(Boolean).join(', ')} />
        )}
      </div>
    </li>
  );
}

function Szczegoly({ s }) {
  return s ? <small className="drobny"> · {s}</small> : null;
}

function lataOsoby(o) {
  return {
    ur: o.ur_data ? new Date(o.ur_data).getFullYear() : o.ur_rok,
    zg: o.zg_data ? new Date(o.zg_data).getFullYear() : o.zg_rok,
  };
}

function wiek(o) {
  const w = wiekZmarlego(o);
  return w ? `${w.okolo ? 'ok. ' : ''}${w.lat} ${w.lat === 1 ? 'roku' : 'lat'}` : null;
}

// Żyjący w danym roku: tylko ci, których lata życia znamy (albo żyją do dziś).
function zyjacyW(rok, osoby, rod) {
  const wynik = [];
  for (const o of osoby.values()) {
    if (rod && !o.rod.includes(rod)) continue;
    const { ur, zg } = lataOsoby(o);
    if (!ur || ur > rok) continue;
    if (!(o.zyje || (zg && zg >= rok))) continue;
    wynik.push({ o, lat: rok - ur, okolo: o.ur_okolo });
  }
  return wynik.sort((a, b) => b.lat - a.lat);
}

function lata(n) {
  if (n === 1) return 'rok';
  const j = n % 10, d = n % 100;
  return j >= 2 && j <= 4 && !(d >= 12 && d <= 14) ? 'lata' : 'lat';
}

function wiekRzymski(s) {
  const w = s / 100 + 1;
  return ({ 16: 'XVI', 17: 'XVII', 18: 'XVIII', 19: 'XIX', 20: 'XX', 21: 'XXI' })[w] ?? `${w}.`;
}
