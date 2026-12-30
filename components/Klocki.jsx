import Link from 'next/link';
import { PEWNOSC, inicjaly, kolorRodu, lata, pelneImie } from '@/lib/slowa';

export function Znaczek({ p }) {
  const z = PEWNOSC[p];
  if (!z) return null;
  return <span className={`znaczek ${z.klasa}`}><span aria-hidden="true">{z.znak}</span>{z.slowo}</span>;
}

export function Kafelek({ o, klasa = '' }) {
  const k = kolorRodu(o);
  const niepewna = ['niepewne', 'legenda'].includes(o.pewnosc);
  return (
    <Link href={`/osoba/${o.id}`} className={`osoba ${k !== null ? 'r' + k : ''} ${niepewna ? 'niepewna' : ''} ${klasa}`}>
      <span className="kolko" aria-hidden="true">{inicjaly(o)}</span>
      <span><b>{pelneImie(o)}</b><small>{lata(o)}{niepewna ? ' · niepewne' : ''}</small></span>
    </Link>
  );
}

export function Pigulka({ href, wybrana, liczba, children }) {
  return (
    <Link href={href} className={`pigulka ${wybrana ? 'wybrana' : ''}`} aria-current={wybrana ? 'true' : undefined} scroll={false}>
      {children}{liczba !== undefined && <span>{liczba}</span>}
    </Link>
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
