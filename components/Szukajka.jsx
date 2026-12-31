'use client';
import { useEffect, useId, useMemo, useRef, useState } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { inicjaly, kolorRodu, lata, pelneImie } from '@/lib/slowa';

const bez = (s) => s.toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/ł/g, 'l');
let pamiec = null; // lista osób pobierana raz na kartę przeglądarki

// Szybki skok do osoby: wpisz imię, nazwisko albo rok. Strzałki wybierają, Enter otwiera.
// skrot – klawisz „/” przenosi kursor do pola (tylko w nagłówku).
export default function Szukajka({ duza = false, skrot = false }) {
  const router = useRouter();
  const id = useId();
  const pole = useRef(null);
  const [osoby, setOsoby] = useState(pamiec);
  const [tekst, setTekst] = useState('');
  const [otwarta, setOtwarta] = useState(false);
  const [wybrany, setWybrany] = useState(0);

  const wczytaj = () => {
    if (pamiec) return;
    pamiec = fetch('/api/osoby').then((r) => r.json());
    pamiec.then((l) => { pamiec = l; setOsoby(l); }).catch(() => { pamiec = null; });
  };
  useEffect(() => { if (Array.isArray(pamiec)) setOsoby(pamiec); }, []);

  useEffect(() => {
    if (!skrot) return;
    const klawisz = (e) => {
      if (e.key !== '/' || e.ctrlKey || e.metaKey || /input|textarea|select/i.test(document.activeElement?.tagName)) return;
      e.preventDefault();
      pole.current?.focus();
    };
    window.addEventListener('keydown', klawisz);
    return () => window.removeEventListener('keydown', klawisz);
  }, [skrot]);

  const trafienia = useMemo(() => {
    const t = bez(tekst.trim());
    if (!Array.isArray(osoby) || t.length < 2) return [];
    const slowa = t.split(/\s+/);
    return osoby
      .map((o) => ({ o, s: bez(`${pelneImie(o)} ${o.ur_rok ?? ''} ${o.zg_rok ?? ''}`) }))
      .filter(({ s }) => slowa.every((w) => s.includes(w)))
      .sort((a, b) => (b.s.startsWith(slowa[0]) - a.s.startsWith(slowa[0])))
      .slice(0, 8).map(({ o }) => o);
  }, [tekst, osoby]);

  const idz = (o) => {
    setOtwarta(false); setTekst('');
    pole.current?.blur();
    router.push(`/osoba/${o.id}`);
  };

  const klawisze = (e) => {
    if (e.key === 'ArrowDown') { e.preventDefault(); setWybrany((w) => Math.min(w + 1, trafienia.length - 1)); }
    else if (e.key === 'ArrowUp') { e.preventDefault(); setWybrany((w) => Math.max(w - 1, 0)); }
    else if (e.key === 'Enter' && trafienia[wybrany]) { e.preventDefault(); idz(trafienia[wybrany]); }
    else if (e.key === 'Escape') { setOtwarta(false); pole.current?.blur(); }
  };

  const pokaz = otwarta && tekst.trim().length >= 2;
  return (
    <div className={`szukajka ${duza ? 'duza' : ''}`} role="search">
      <label htmlFor={id} className="sr">Znajdź osobę w drzewie</label>
      <input ref={pole} id={id} type="search" value={tekst} autoComplete="off" spellCheck={false}
        placeholder={duza ? 'Znajdź osobę: imię, nazwisko albo rok…' : 'Znajdź osobę…'}
        role="combobox" aria-expanded={pokaz} aria-controls={`${id}-l`} aria-autocomplete="list"
        aria-activedescendant={pokaz && trafienia[wybrany] ? `${id}-${wybrany}` : undefined}
        onFocus={() => { wczytaj(); setOtwarta(true); }}
        onBlur={() => setTimeout(() => setOtwarta(false), 150)}
        onChange={(e) => { setTekst(e.target.value); setWybrany(0); setOtwarta(true); }}
        onKeyDown={klawisze} />
      {skrot && <kbd aria-hidden="true">/</kbd>}
      {pokaz && (
        <ul className="wyniki" id={`${id}-l`} role="listbox" aria-label="Znalezione osoby">
          {!Array.isArray(osoby) && <li className="brak">Wczytuję…</li>}
          {Array.isArray(osoby) && trafienia.length === 0 && <li className="brak">Nie mamy nikogo takiego w drzewie.</li>}
          {trafienia.map((o, i) => {
            const k = kolorRodu(o);
            return (
              <li key={o.id} role="presentation">
                <Link id={`${id}-${i}`} role="option" aria-selected={i === wybrany} href={`/osoba/${o.id}`} className={k !== null ? `r${k}` : ''}
                  onMouseDown={(e) => e.preventDefault()} onClick={(e) => { e.preventDefault(); idz(o); }} onMouseEnter={() => setWybrany(i)}>
                  <span className="kolko" aria-hidden="true">{inicjaly(o)}</span>
                  <span><b>{pelneImie(o)}</b><small>{lata(o)}</small></span>
                </Link>
              </li>
            );
          })}
        </ul>
      )}
    </div>
  );
}
