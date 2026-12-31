'use client';
import { useCallback, useEffect, useRef, useState } from 'react';
import Link from 'next/link';
import { Miniatura, sciezkaSkanu } from '@/components/Skany';

// Galeria na stronie osoby: kliknięcie w miniaturę otwiera skan na cały ekran, tytuł prowadzi do dokumentu.
export function GaleriaSkanow({ skany }) {
  const [nr, setNr] = useState(null);
  const lista = skany.map((s) => ({ src: sciezkaSkanu(s.src), tytul: s.tytul, href: `/dokumenty/${s.id}` }));
  return (
    <>
      <ul className="siatka lista">
        {skany.map((s, i) => (
          <li key={s.src} className="karta kafel-skanu">
            <button type="button" className="otworz" onClick={() => setNr(i)} aria-label={`Powiększ skan: ${s.tytul}`}>
              <Miniatura src={s.src} alt="" />
              <span className="lupa" aria-hidden="true">⤢ Powiększ</span>
            </button>
            <b>{s.tytul}</b>
            <Link href={`/dokumenty/${s.id}`}>Co jest w tym dokumencie →</Link>
          </li>
        ))}
      </ul>
      {nr !== null && <Przegladarka lista={lista} nr={nr} setNr={setNr} zamknij={() => setNr(null)} />}
    </>
  );
}

// Skany na stronie dokumentu: pełna szerokość, kliknięcie otwiera powiększenie.
export function SkanyDokumentu({ obrazy, tytul, zrodlo }) {
  const [nr, setNr] = useState(null);
  const lista = obrazy.map((src, i) => ({ src: sciezkaSkanu(src), tytul: obrazy.length > 1 ? `${tytul} (${i + 1}/${obrazy.length})` : tytul }));
  return (
    <>
      {lista.map((s, i) => (
        <figure key={s.src} className="karta skan">
          <button type="button" onClick={() => setNr(i)} aria-label={`Powiększ skan ${i + 1}`}>
            {/* Zwykły <img> w pełnej jakości – pismo ma być czytelne. */}
            <img src={s.src} alt={`Skan ${i + 1}: ${tytul}`} loading={i ? 'lazy' : 'eager'} />
            <span className="lupa" aria-hidden="true">⤢ Powiększ</span>
          </button>
          {zrodlo && <figcaption>Źródło: {zrodlo}</figcaption>}
        </figure>
      ))}
      {nr !== null && <Przegladarka lista={lista} nr={nr} setNr={setNr} zamknij={() => setNr(null)} />}
    </>
  );
}

const MIN = 1, MAX = 8;

// Skan na cały ekran: kółko myszy, dwa palce, przyciski i klawisze +/−/0 powiększają; przeciąganie przesuwa;
// dwuklik przełącza między całością a zbliżeniem; strzałki ←/→ przechodzą między skanami; Esc zamyka.
function Przegladarka({ lista, nr, setNr, zamknij }) {
  const okno = useRef(null);
  const scena = useRef(null);
  const [w, setW] = useState({ s: 1, x: 0, y: 0 });
  const palce = useRef(new Map());
  const s = lista[nr];

  useEffect(() => {
    const d = okno.current;
    d.showModal();
    const stary = document.body.style.overflow;
    document.body.style.overflow = 'hidden';
    return () => { document.body.style.overflow = stary; };
  }, []);
  useEffect(() => { setW({ s: 1, x: 0, y: 0 }); }, [nr]);

  // Przybliżenie o k wokół punktu p (względem środka sceny), żeby punkt pod kursorem został w miejscu.
  const przybliz = useCallback((k, px = 0, py = 0) => setW((v) => {
    const s2 = Math.min(MAX, Math.max(MIN, v.s * k));
    if (s2 === 1) return { s: 1, x: 0, y: 0 };
    const r = s2 / v.s;
    return { s: s2, x: px - (px - v.x) * r, y: py - (py - v.y) * r };
  }), []);
  const wzgledem = (e) => {
    const r = scena.current.getBoundingClientRect();
    return [e.clientX - r.left - r.width / 2, e.clientY - r.top - r.height / 2];
  };

  useEffect(() => {
    const el = scena.current;
    const kolko = (e) => { e.preventDefault(); przybliz(Math.exp(-e.deltaY * 0.002), ...wzgledem(e)); };
    el.addEventListener('wheel', kolko, { passive: false });
    return () => el.removeEventListener('wheel', kolko);
  }, [przybliz]);

  const poprzedni = () => nr > 0 && setNr(nr - 1);
  const nastepny = () => nr < lista.length - 1 && setNr(nr + 1);
  const klawisz = (e) => {
    if (e.key === '+' || e.key === '=') przybliz(1.4);
    else if (e.key === '-') przybliz(1 / 1.4);
    else if (e.key === '0') setW({ s: 1, x: 0, y: 0 });
    else if (e.key === 'ArrowLeft') poprzedni();
    else if (e.key === 'ArrowRight') nastepny();
  };

  const wcisniety = (e) => { palce.current.set(e.pointerId, [e.clientX, e.clientY]); e.currentTarget.setPointerCapture(e.pointerId); };
  const puszczony = (e) => palce.current.delete(e.pointerId);
  const ruch = (e) => {
    const p = palce.current;
    if (!p.has(e.pointerId)) return;
    const [ax, ay] = p.get(e.pointerId);
    if (p.size === 2) {
      const [, inny] = [...p.entries()].find(([k]) => k !== e.pointerId);
      const przed = Math.hypot(ax - inny[0], ay - inny[1]);
      const po = Math.hypot(e.clientX - inny[0], e.clientY - inny[1]);
      const r = scena.current.getBoundingClientRect();
      if (przed > 0) przybliz(po / przed, (e.clientX + inny[0]) / 2 - r.left - r.width / 2, (e.clientY + inny[1]) / 2 - r.top - r.height / 2);
    } else {
      setW((v) => (v.s > 1 ? { ...v, x: v.x + e.clientX - ax, y: v.y + e.clientY - ay } : v));
    }
    p.set(e.pointerId, [e.clientX, e.clientY]);
  };

  return (
    <dialog ref={okno} className="podglad" aria-label={`Skan: ${s.tytul}`} onClose={zamknij} onKeyDown={klawisz}>
      <div className="podglad-pasek">
        <span className="tytul">{s.tytul}{lista.length > 1 && <small>{nr + 1} z {lista.length}</small>}</span>
        <button type="button" onClick={() => przybliz(1 / 1.4)} aria-label="Pomniejsz" title="Pomniejsz (−)">−</button>
        <button type="button" onClick={() => przybliz(1.4)} aria-label="Powiększ" title="Powiększ (+)">+</button>
        <button type="button" onClick={() => setW({ s: 1, x: 0, y: 0 })} title="Cały skan (0)">Cały</button>
        <a className="przycisk" href={s.src} target="_blank" rel="noreferrer" title="Otwórz plik w nowej karcie">↗<span className="sr">Otwórz plik</span></a>
        <button type="button" onClick={() => okno.current.close()} aria-label="Zamknij" title="Zamknij (Esc)" autoFocus>✕</button>
      </div>
      <div ref={scena} className="podglad-scena" onPointerDown={wcisniety} onPointerMove={ruch} onPointerUp={puszczony} onPointerCancel={puszczony}
        onDoubleClick={(e) => (w.s > 1 ? setW({ s: 1, x: 0, y: 0 }) : przybliz(2.5, ...wzgledem(e)))}>
        <img src={s.src} alt={s.tytul} draggable={false} style={{ transform: `translate(${w.x}px, ${w.y}px) scale(${w.s})` }} />
      </div>
      {nr > 0 && <button type="button" className="strzalka lewa" onClick={poprzedni} aria-label="Poprzedni skan">←</button>}
      {nr < lista.length - 1 && <button type="button" className="strzalka prawa" onClick={nastepny} aria-label="Następny skan">→</button>}
      <p className="podglad-podpis">
        {s.href ? <Link href={s.href} style={{ color: '#f4ede0', pointerEvents: 'auto' }}>Otwórz dokument</Link> : 'Kółko myszy lub dwa palce powiększają, przeciągnij, żeby przesunąć'}
      </p>
    </dialog>
  );
}
