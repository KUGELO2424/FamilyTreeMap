'use client';
import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { Kafelek } from '@/components/Klocki';
import { lata, pelneImie } from '@/lib/slowa';

const MIN = 0.06, MAX = 1.6;
const bez = (s) => s.toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/ł/g, 'l');

export default function Plansza({ osoby, kreski, pasy = [], szer, wys, w, h, start, wybrany: wybranyStart }) {
  const okno = useRef(null);
  const [widok, setWidok] = useState(null); // { x, y, s }
  const [wybrany, setWybrany] = useState(wybranyStart);
  const [szukaj, setSzukaj] = useState('');
  // Osoba pod myszką (albo z fokusem klawiatury): jej kreski świecą, reszta przygasa.
  const [nad, setNad] = useState(null);
  const bliscy = useMemo(() => {
    if (!nad) return null;
    const b = new Set([nad]);
    for (const k of kreski) if (k.ids?.includes(nad)) for (const x of k.ids) b.add(x);
    return b;
  }, [nad, kreski]);
  const ciag = useRef(null);
  const palce = useRef(new Map());
  const przeciagnieto = useRef(false);
  const gdzie = useMemo(() => new Map(osoby.map((o) => [o.id, o])), [osoby]);

  const rozmiar = () => {
    const r = okno.current.getBoundingClientRect();
    return [r.width, r.height];
  };
  const ogranicz = (s) => Math.min(MAX, Math.max(MIN, s));

  const pokaz = useCallback((id, s = 1) => {
    const o = gdzie.get(id);
    if (!o || !okno.current) return;
    const [vw, vh] = rozmiar();
    setWidok({ s, x: vw / 2 - (o.x + w / 2) * s, y: vh / 2 - (o.y + h / 2) * s });
  }, [gdzie, w, h]);

  const calosc = () => {
    const [vw, vh] = rozmiar();
    const s = ogranicz(Math.min(vw / szer, vh / wys));
    setWidok({ s, x: (vw - szer * s) / 2, y: (vh - wys * s) / 2 });
  };

  const przybliz = (k, px, py) => setWidok((v) => {
    const [vw, vh] = rozmiar();
    px ??= vw / 2; py ??= vh / 2;
    const s = ogranicz(v.s * k);
    return { s, x: px - (px - v.x) * (s / v.s), y: py - (py - v.y) * (s / v.s) };
  });

  useEffect(() => { pokaz(start, 0.85); }, [pokaz, start]);

  // Kółko myszy powiększa tylko wewnątrz planszy (musi być nasłuch nie-pasywny).
  useEffect(() => {
    const el = okno.current;
    const kolko = (e) => {
      e.preventDefault();
      const r = el.getBoundingClientRect();
      przybliz(Math.exp(-e.deltaY * 0.0015), e.clientX - r.left, e.clientY - r.top);
    };
    el.addEventListener('wheel', kolko, { passive: false });
    return () => el.removeEventListener('wheel', kolko);
  }, []);

  const wcisniety = (e) => {
    palce.current.set(e.pointerId, [e.clientX, e.clientY]);
    przeciagnieto.current = false;
    ciag.current = { px: e.clientX, py: e.clientY };
  };
  const ruch = (e) => {
    if (!palce.current.has(e.pointerId)) return;
    const poprzednio = palce.current.get(e.pointerId);
    palce.current.set(e.pointerId, [e.clientX, e.clientY]);
    if (palce.current.size === 2) {
      // Dwa palce: szczypanie.
      const [a, b] = [...palce.current.values()];
      const inny = [...palce.current.entries()].find(([k]) => k !== e.pointerId)[1];
      const przed = Math.hypot(poprzednio[0] - inny[0], poprzednio[1] - inny[1]);
      const teraz = Math.hypot(a[0] - b[0], a[1] - b[1]);
      const r = okno.current.getBoundingClientRect();
      if (przed > 0) przybliz(teraz / przed, (a[0] + b[0]) / 2 - r.left, (a[1] + b[1]) / 2 - r.top);
      przeciagnieto.current = true;
      return;
    }
    const dx = e.clientX - poprzednio[0], dy = e.clientY - poprzednio[1];
    if (!przeciagnieto.current && Math.hypot(e.clientX - ciag.current.px, e.clientY - ciag.current.py) < 5) return;
    if (!przeciagnieto.current) okno.current.setPointerCapture(e.pointerId);
    przeciagnieto.current = true;
    setWidok((v) => ({ ...v, x: v.x + dx, y: v.y + dy }));
  };
  const puszczony = (e) => { palce.current.delete(e.pointerId); };

  const klawisz = (e) => {
    const krok = 80;
    const ruchy = { ArrowLeft: [krok, 0], ArrowRight: [-krok, 0], ArrowUp: [0, krok], ArrowDown: [0, -krok] };
    if (e.target !== okno.current) return;
    if (ruchy[e.key]) { e.preventDefault(); setWidok((v) => ({ ...v, x: v.x + ruchy[e.key][0], y: v.y + ruchy[e.key][1] })); }
    else if (e.key === '+' || e.key === '=') przybliz(1.25);
    else if (e.key === '-') przybliz(0.8);
  };

  // Gdy klawiszem Tab przejdziemy na osobę poza widokiem, plansza sama do niej podjeżdża.
  const fokus = (e) => {
    const id = e.target.closest('[data-id]')?.dataset.id;
    setNad(id ?? null);
    if (!id || !widok) return;
    const o = gdzie.get(id);
    const [vw, vh] = rozmiar();
    const sx = o.x * widok.s + widok.x, sy = o.y * widok.s + widok.y;
    if (sx < 0 || sy < 0 || sx + w * widok.s > vw || sy + h * widok.s > vh) pokaz(id, Math.max(widok.s, 0.7));
  };

  const wybierz = (id) => {
    setWybrany(id);
    setSzukaj('');
    pokaz(id, 1);
    const u = new URL(window.location.href);
    u.searchParams.set('kto', id);
    window.history.replaceState(null, '', u);
  };

  const trafienia = useMemo(() => {
    const t = bez(szukaj.trim());
    if (t.length < 2) return [];
    return osoby.filter((o) => bez(`${pelneImie(o)} ${o.ur_rok ?? ''}`).includes(t)).slice(0, 8);
  }, [szukaj, osoby]);

  return (
    <>
      <div className="szukaj" style={{ position: 'relative' }}>
        <label htmlFor="kogo" style={{ position: 'absolute', left: '-9999px' }}>Znajdź osobę</label>
        <input id="kogo" value={szukaj} onChange={(e) => setSzukaj(e.target.value)} placeholder="Znajdź osobę: imię, nazwisko, rok…" autoComplete="off"
          onKeyDown={(e) => { if (e.key === 'Enter' && trafienia[0]) wybierz(trafienia[0].id); }} />
        {szukaj.trim().length >= 2 && (
          <ul className="podpowiedzi karta" role="list">
            {trafienia.length === 0 && <li>Nic takiego nie mamy.</li>}
            {trafienia.map((o) => (
              <li key={o.id}><button type="button" onClick={() => wybierz(o.id)}><b>{pelneImie(o)}</b> <small>{lata(o)}</small></button></li>
            ))}
          </ul>
        )}
      </div>

      <div className="rzad" style={{ margin: '.8rem 0' }}>
        <button type="button" className="guzik jasny maly" onClick={() => przybliz(1.25)}>+ Większe</button>
        <button type="button" className="guzik jasny maly" onClick={() => przybliz(0.8)}>− Mniejsze</button>
        <button type="button" className="guzik jasny maly" onClick={calosc}>Cała plansza</button>
        <button type="button" className="guzik jasny maly" onClick={() => pokaz(start, 0.85)}>Wróć na początek</button>
      </div>

      <div ref={okno} className="plansza duza" tabIndex={0} aria-label="Plansza z całą rodziną. Strzałki przesuwają, plus i minus powiększają."
        onPointerDown={wcisniety} onPointerMove={ruch} onPointerUp={puszczony} onPointerCancel={puszczony}
        onClickCapture={(e) => { if (przeciagnieto.current) { e.preventDefault(); e.stopPropagation(); przeciagnieto.current = false; } }}
        onKeyDown={klawisz} onFocus={fokus}>
        <div className="plansza-tresc" style={{ width: szer, height: wys, transform: widok ? `translate(${widok.x}px, ${widok.y}px) scale(${widok.s})` : undefined, visibility: widok ? 'visible' : 'hidden' }}>
          {pasy.map((p) => (
            <div key={p.rod} className={`plansza-pas r${p.nr}`} style={{ left: p.x, width: p.w, height: wys }}>
              <span>{p.nazwa}</span>
            </div>
          ))}
          {kreski.map((k, i) => {
            const jasna = nad && k.ids?.includes(nad);
            return (
              <div key={i} className={`kreska ${k.kolor !== null && k.kolor !== undefined ? `r${k.kolor}` : ''} ${k.przerywana ? 'przerywana' : ''} ${jasna ? 'jasna' : ''}`}
                style={{ left: k.x, top: k.y, width: k.w || undefined, height: k.h || undefined, ...(k.w ? { borderTopWidth: jasna ? 6 : 3 } : { borderLeftWidth: jasna ? 6 : 3 }) }} />
            );
          })}
          {osoby.map((o) => (
            <div key={o.id} data-id={o.id} className={`plansza-pole ${bliscy?.has(o.id) ? (o.id === nad ? 'pod-mysza' : 'bliski') : ''}`} style={{ left: o.x, top: o.y, width: w, height: h }}
              onPointerEnter={(e) => { if (e.pointerType === 'mouse') setNad(o.id); }} onPointerLeave={() => setNad((n) => (n === o.id ? null : n))}>
              <Kafelek o={o} klasa={o.id === wybrany ? 'wybrany' : ''} />
            </div>
          ))}
        </div>
      </div>
      <p className="podpowiedz">Kolor kreski to gałąź rodziny. Najedź myszką na osobę: jej kreski pogrubią się, a rodzice, małżonkowie i dzieci dostaną kolorową obwódkę. Przerywana kreska: tego pokrewieństwa nie jesteśmy pewni. Kliknij osobę, żeby otworzyć jej stronę.</p>
    </>
  );
}
