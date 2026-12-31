import Link from 'next/link';
import { PEWNOSC, RODY, inicjaly, kolorRodu, koloryRodow, lata, pelneImie } from '@/lib/slowa';

export function Znaczek({ p }) {
  const z = PEWNOSC[p];
  if (!z) return null;
  return <span className={`znaczek ${z.klasa}`} title={z.opis}><span aria-hidden="true">{z.znak}</span>{z.slowo}</span>;
}

// Co znaczą znaczki pewności – rozwijane objaśnienie przy źródłach.
export function LegendaPewnosci() {
  return (
    <details className="legenda-pewnosci">
      <summary>Co znaczą znaczki pewności?</summary>
      <ul>
        {Object.keys(PEWNOSC).map((p) => <li key={p}><Znaczek p={p} /><span>{PEWNOSC[p].opis}</span></li>)}
      </ul>
    </details>
  );
}

export function Kafelek({ o, klasa = '' }) {
  const k = kolorRodu(o);
  const wiele = koloryRodow(o);
  // Osoba z kilku gałęzi: kółko podzielone na ich kolory.
  const tecza = wiele.length > 1
    ? { background: `conic-gradient(${wiele.map((n, i) => `var(--r${n}t) ${(i / wiele.length) * 100}% ${((i + 1) / wiele.length) * 100}%`).join(', ')})`, borderColor: 'var(--tekst)' }
    : undefined;
  const niepewna = ['niepewne', 'legenda'].includes(o.pewnosc);
  return (
    <Link href={`/osoba/${o.id}`} title={pelneImie(o)} className={`osoba ${k !== null ? 'r' + k : ''} ${niepewna ? 'niepewna' : ''} ${klasa}`}>
      <span className="kolko" aria-hidden="true" style={tecza}>{inicjaly(o)}</span>
      <span><b>{pelneImie(o)}</b><small>{lata(o)}{niepewna ? ' · ? niepewne' : o.pewnosc === 'prawdopodobne' ? ' · ≈ możliwe' : ''}</small></span>
    </Link>
  );
}

export function Pigulka({ href, wybrana, liczba, kolor, children }) {
  return (
    <Link href={href} className={`pigulka ${wybrana ? 'wybrana' : ''} ${kolor !== undefined ? `r${kolor}` : ''}`} aria-current={wybrana ? 'true' : undefined} scroll={false}>
      {children}{liczba !== undefined && <span>{liczba}</span>}
    </Link>
  );
}

// Filtr czterech gałęzi – wszędzie ten sam, każda gałąź w swoim stałym kolorze.
// adres(klucz | null) → link; liczba(klucz | null) → ile pozycji.
export function FiltrRodow({ wybrany, adres, liczba, pytanie = 'Która gałąź?', wszystkie = 'Wszystkie' }) {
  return (
    <>
      <p>{pytanie}</p>
      <div className="rzad">
        <Pigulka href={adres(null)} wybrana={!wybrany} liczba={liczba?.(null)}>{wszystkie}</Pigulka>
        {Object.entries(RODY).map(([k, v]) => (
          <Pigulka key={k} href={adres(k)} wybrana={wybrany === k} liczba={liczba?.(k)} kolor={v.nr}>
            <i className={`kropka r${v.nr}`} aria-hidden="true" />{v.nazwa}
          </Pigulka>
        ))}
      </div>
    </>
  );
}

// Bardzo mały czytnik Markdownu dla notatek ze skanów: nagłówki, listy, tabele, pogrubienia.
export function Notatka({ tekst }) {
  const bloki = [];
  const linie = tekst.split(/\r?\n/);
  for (let i = 0; i < linie.length; i++) {
    const l = linie[i];
    if (/^\s*$/.test(l)) continue;
    if (/^#{1,3} /.test(l)) { const n = l.match(/^#+/)[0].length; bloki.push({ t: 'h', n, s: l.slice(n + 1) }); continue; }
    if (/^\|/.test(l)) {
      const wiersze = [];
      while (i < linie.length && /^\|/.test(linie[i])) { if (!/^\|[\s|:-]+\|$/.test(linie[i])) wiersze.push(linie[i].slice(1, -1).split('|').map((c) => c.trim())); i++; }
      i--; bloki.push({ t: 'tab', wiersze }); continue;
    }
    if (/^\s*- /.test(l)) {
      const el = [];
      while (i < linie.length && /^\s*- /.test(linie[i])) { el.push(linie[i].replace(/^\s*- /, '')); i++; }
      i--; bloki.push({ t: 'ul', el }); continue;
    }
    bloki.push({ t: 'p', s: l });
  }
  return bloki.map((b, i) => {
    if (b.t === 'h') return b.n === 1 ? <h3 key={i}>{wiersz(b.s)}</h3> : <h3 key={i}>{wiersz(b.s)}</h3>;
    if (b.t === 'ul') return <ul key={i}>{b.el.map((e, j) => <li key={j}>{wiersz(e)}</li>)}</ul>;
    if (b.t === 'tab') return (
      <div className="tabela" key={i}><table>
        <thead><tr>{b.wiersze[0].map((c, j) => <th key={j}>{wiersz(c)}</th>)}</tr></thead>
        <tbody>{b.wiersze.slice(1).map((w, k) => <tr key={k}>{w.map((c, j) => <td key={j}>{wiersz(c)}</td>)}</tr>)}</tbody>
      </table></div>
    );
    return <p key={i}>{wiersz(b.s)}</p>;
  });
}

function wiersz(s) {
  return s.split(/(\*\*[^*]+\*\*|`[^`]+`)/).map((c, i) =>
    c.startsWith('**') ? <strong key={i}>{c.slice(2, -2)}</strong> : c.startsWith('`') ? <code key={i}>{c.slice(1, -1)}</code> : c);
}
