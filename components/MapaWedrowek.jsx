'use client';
import { useEffect, useRef } from 'react';
import 'leaflet/dist/leaflet.css';

const KOLORY = ['#1a5fb4', '#7a3fa0', '#1d7a46', '#b4500b'];
const SZARY = '#7d8ca3';
const esc = (s) => String(s).replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' })[c]);

// strzalki: [{ skad:{nazwa,lat,lon}, dokad:{…}, kolor, rok, pewna, opis(html) }]
export default function MapaWedrowek({ strzalki }) {
  const el = useRef(null);

  useEffect(() => {
    let mapa;
    let anulowano = false;
    import('leaflet').then(({ default: L }) => {
      if (anulowano || !el.current) return;
      const spokojnie = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
      mapa = L.map(el.current, { scrollWheelZoom: false, zoomAnimation: !spokojnie, fadeAnimation: !spokojnie });
      L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
        maxZoom: 18,
        attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a>',
      }).addTo(mapa);

      const warstwa = L.layerGroup().addTo(mapa);
      const punkty = new Map();
      for (const s of strzalki) for (const p of [s.skad, s.dokad]) punkty.set(p.nazwa, p);

      // Strzałki rysujemy w pikselach (łuk + grot), więc po każdym powiększeniu od nowa.
      const rysuj = () => {
        warstwa.clearLayers();
        for (const s of strzalki) {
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
          const styl = { color: kolor, weight: 4, opacity: 0.85, dashArray: s.pewna ? null : '2 8', lineCap: 'round' };
          const linia = L.polyline(ll(luk), styl).bindPopup(s.opis, { maxWidth: 340 }).addTo(warstwa);
          L.polyline(ll(grot), { ...styl, dashArray: null }).bindPopup(s.opis, { maxWidth: 340 }).addTo(warstwa);
          if (s.rok && dl > 70) {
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

      const wszystkie = [...punkty.values()].map((p) => [p.lat, p.lon]);
      if (wszystkie.length === 1) mapa.setView(wszystkie[0], 10);
      else if (wszystkie.length) mapa.fitBounds(wszystkie, { padding: [40, 40], maxZoom: 10 });
      else mapa.setView([51.4, 21.1], 7);
      rysuj();
      mapa.on('zoomend', rysuj);
    });
    return () => { anulowano = true; mapa?.remove(); };
  }, [strzalki]);

  return (
    <div className="karta mapa-ramka">
      <div ref={el} className="mapa" role="region" aria-label="Mapa przeprowadzek. Pod mapą jest to samo opisane słowami." />
      <p className="podpowiedz" style={{ margin: '.5rem 0 0' }}>Kliknij strzałkę albo rok, żeby zobaczyć, kto się przeniósł i skąd to wiemy. Powiększasz guzikami + i − w rogu mapy.</p>
    </div>
  );
}
