'use client';
import { useEffect, useMemo, useRef, useState } from 'react';
import 'leaflet/dist/leaflet.css';

// Kolejność jak RODY[…].nr w lib/slowa.js (0 Kucharscy, 1 Sikorowie, 2 Szlezyngierowie, 3 Tukalscy, 4 Nowotarscy).
const KOLORY = ['#1a5fb4', '#7a3fa0', '#1d7a46', '#b4500b', '#b8285a'];
const SZARY = '#7d8ca3';
const esc = (s) => String(s).replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' })[c]);

// strzalki: [{ skad:{nazwa,lat,lon}, dokad:{…}, kolor, rok, pewna, opis(html) }]
export default function MapaWedrowek({ strzalki }) {
  const el = useRef(null);
  const mapaRef = useRef(null);
  // Oś czasu: pokazujemy przeprowadzki do wybranego roku; ostatnie 30 lat jaskrawo, starsze blado.
  const lata = useMemo(() => strzalki.map((s) => s.rok).filter(Boolean), [strzalki]);
  const od = lata.length ? Math.min(...lata) : 1700, doR = lata.length ? Math.max(...lata) : 2000;
  const [rok, setRok] = useState(doR);
  const [gra, setGra] = useState(false);
  useEffect(() => { setRok(doR); setGra(false); }, [doR]);
  useEffect(() => {
    if (!gra) return;
    const t = setInterval(() => setRok((r) => {
      if (r >= doR) { setGra(false); return doR; }
      return Math.min(doR, r + 2);
    }), 120);
    return () => clearInterval(t);
  }, [gra, doR]);
  const caly = rok >= doR;
  const widoczne = useMemo(
    () => strzalki.filter((s) => (s.rok ? s.rok <= rok : caly)).map((s) => ({ ...s, stara: !caly && s.rok && s.rok < rok - 30 })),
    [strzalki, rok, caly],
  );
  const terazWidac = widoczne.filter((s) => !s.stara).length;

  // Mapa powstaje raz; strzałki rysujemy od nowa przy każdej zmianie roku.
  useEffect(() => {
    let mapa;
    let anulowano = false;
    import('leaflet').then(({ default: L }) => {
      if (anulowano || !el.current) return;
      const spokojnie = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
      mapa = L.map(el.current, { scrollWheelZoom: true, wheelPxPerZoomLevel: 90, zoomAnimation: !spokojnie, fadeAnimation: !spokojnie });
      L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
        maxZoom: 18,
        attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a>',
      }).addTo(mapa);

      const warstwa = L.layerGroup().addTo(mapa);
      const wszystkiePunkty = new Map();
      for (const s of strzalki) for (const p of [s.skad, s.dokad]) wszystkiePunkty.set(p.nazwa, p);

      // Strzałki rysujemy w pikselach (łuk + grot), więc po każdym powiększeniu od nowa.
      const rysuj = () => {
        warstwa.clearLayers();
        const lista = mapaRef.current?.lista ?? [];
        const punkty = new Map();
        for (const s of lista) for (const p of [s.skad, s.dokad]) punkty.set(p.nazwa, p);
        for (const s of lista) {
          const kolor = s.kolor === null ? SZARY : KOLORY[s.kolor];
          const a = mapa.latLngToLayerPoint([s.skad.lat, s.skad.lon]);
          const b = mapa.latLngToLayerPoint([s.dokad.lat, s.dokad.lon]);
          const dx = b.x - a.x, dy = b.y - a.y, dl = Math.hypot(dx, dy);
          if (dl < 4) continue;
          // Lekki łuk w prawo: strzałki tam i z powrotem się nie nakładają.
          const ugiecie = Math.min(dl * 0.18, 60);
          const c = L.point((a.x + b.x) / 2 - (dy / dl) * ugiecie, (a.y + b.y) / 2 + (dx / dl) * ugiecie);
          const luk = [];
          for (let t = 0; t <= 1.0001; t += 0.05) {
            const u = 1 - t;
            luk.push(L.point(u * u * a.x + 2 * u * t * c.x + t * t * b.x, u * u * a.y + 2 * u * t * c.y + t * t * b.y));
          }
          // Koniec łuku odsunięty od kropki, żeby grot był widoczny.
          const kon = luk.at(-1), prz = luk.at(-3);
          const kx = kon.x - prz.x, ky = kon.y - prz.y, kl = Math.hypot(kx, ky) || 1;
          const ux = kx / kl, uy = ky / kl;
          const czubek = L.point(kon.x - ux * 7, kon.y - uy * 7);
          luk[luk.length - 1] = czubek;
          const grot = [
            L.point(czubek.x - ux * 13 - uy * 7, czubek.y - uy * 13 + ux * 7),
            czubek,
            L.point(czubek.x - ux * 13 + uy * 7, czubek.y - uy * 13 - ux * 7),
          ];
          const ll = (pts) => pts.map((p) => mapa.layerPointToLatLng(p));
          const styl = { color: kolor, weight: s.stara ? 3 : 4, opacity: s.stara ? 0.25 : 0.85, dashArray: s.pewna ? null : '2 8', lineCap: 'round' };
          const linia = L.polyline(ll(luk), styl).bindPopup(s.opis, { maxWidth: 340 }).addTo(warstwa);
          L.polyline(ll(grot), { ...styl, dashArray: null }).bindPopup(s.opis, { maxWidth: 340 }).addTo(warstwa);
          if (s.rok && dl > 70 && !s.stara) {
            const srodek = luk[Math.floor(luk.length / 2)];
            L.marker(mapa.layerPointToLatLng(srodek), {
              icon: L.divIcon({ className: 'rok-strzalki', html: `<span style="border-color:${kolor}">${esc(s.rok)}</span>`, iconSize: null }),
              keyboard: false,
            }).on('click', () => linia.openPopup()).addTo(warstwa);
          }
        }
        for (const p of punkty.values())
          L.circleMarker([p.lat, p.lon], { radius: 6, color: '#fff', weight: 2, fillColor: '#1b2b44', fillOpacity: 0.9 })
            .bindTooltip(esc(p.nazwa), { direction: 'top', offset: [0, -6] })
            .addTo(warstwa);
      };

      const wszystkie = [...wszystkiePunkty.values()].map((p) => [p.lat, p.lon]);
      if (wszystkie.length === 1) mapa.setView(wszystkie[0], 10);
      else if (wszystkie.length) mapa.fitBounds(wszystkie, { padding: [40, 40], maxZoom: 10 });
      else mapa.setView([51.4, 21.1], 7);
      mapaRef.current = { ...(mapaRef.current ?? {}), rysuj };
      rysuj();
      mapa.on('zoomend', rysuj);
    });
    return () => { anulowano = true; mapa?.remove(); mapaRef.current = null; };
  }, [strzalki]);

  useEffect(() => {
    mapaRef.current = { ...(mapaRef.current ?? {}), lista: widoczne };
    mapaRef.current.rysuj?.();
  }, [widoczne]);

  return (
    <div className="karta mapa-ramka">
      {lata.length > 1 && (
        <div className="os-czasu">
          <button type="button" className="guzik jasny maly" onClick={() => { if (caly && !gra) setRok(od); setGra((g) => !g); }} aria-pressed={gra}>
            {gra ? '❚❚ Zatrzymaj' : '▶ Odtwórz'}
          </button>
          <label htmlFor="rok-wedrowek" className="os-rok">{caly ? 'Wszystkie lata' : `Do roku ${rok}`}</label>
          <input id="rok-wedrowek" type="range" min={od} max={doR} step={1} value={rok}
            onChange={(e) => { setGra(false); setRok(Number(e.target.value)); }}
            aria-valuetext={caly ? 'wszystkie lata' : `do roku ${rok}`} />
          <span className="drobny">{od}</span><span className="drobny">{doR}</span>
          <p className="podpowiedz" style={{ margin: 0, flexBasis: '100%' }}>
            Przeciągnij suwak w lewo albo w prawo. {caly ? `Widać wszystkie przeprowadzki (${widoczne.length}).` : `Jaskrawe strzałki to przeprowadzki z ostatnich 30 lat przed ${rok} (${terazWidac}), blade – starsze.`}
          </p>
        </div>
      )}
      <div ref={el} className="mapa" role="region" aria-label="Mapa przeprowadzek. Pod mapą jest to samo opisane słowami." />
      <p className="podpowiedz" style={{ margin: '.5rem 0 0' }}>Kliknij strzałkę albo rok, żeby zobaczyć, kto się przeniósł i skąd to wiemy. Powiększasz kółkiem myszy albo guzikami + i − w rogu mapy.</p>
    </div>
  );
}
