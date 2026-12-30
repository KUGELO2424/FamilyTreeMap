'use client';
import { useEffect, useRef } from 'react';
import 'leaflet/dist/leaflet.css';

const KOLORY = ['#1a5fb4', '#7a3fa0', '#1d7a46', '#b4500b'];
const SZARY = '#7d8ca3';

const esc = (s) => String(s).replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' })[c]);

export default function Mapa({ punkty }) {
  const el = useRef(null);

  useEffect(() => {
    let mapa;
    let anulowano = false;
    import('leaflet').then(({ default: L }) => {
      if (anulowano || !el.current) return;
      const spokojnie = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
      mapa = L.map(el.current, { scrollWheelZoom: false, zoomAnimation: !spokojnie, fadeAnimation: !spokojnie });
      // Podkład OSM przygaszony w CSS (.mapa .leaflet-tile-pane): widać nasze kropki, a nie drogi.
      L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
        maxZoom: 18,
        attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a>',
      }).addTo(mapa);

      const granice = [];
      for (const p of [...punkty].sort((a, b) => b.osoby.length - a.osoby.length)) {
        const kolor = p.kolor === null ? SZARY : KOLORY[p.kolor];
        const promien = 7 + Math.min(p.osoby.length, 12) * 1.2;
        const lista = p.osoby.length
          ? `<ul style="margin:.4rem 0 0;padding-left:1.1rem">${p.osoby.map((o) => `<li><a href="/osoba/${esc(o.id)}">${esc(o.imie)}</a> – ${esc(o.co.join(', '))}</li>`).join('')}</ul>`
          : '<p style="margin:.3rem 0 0">Nikogo jeszcze tu nie przypisaliśmy.</p>';
        L.circleMarker([p.lat, p.lon], { radius: promien, color: '#fff', weight: 2, fillColor: kolor, fillOpacity: 0.9 })
          .bindTooltip(esc(p.nazwa), { direction: 'top', offset: [0, -promien] })
          .bindPopup(`<b style="font-size:1.05rem">${esc(p.nazwa)}</b>${p.gdzie ? `<br><small>${esc(p.gdzie)}</small>` : ''}${lista}`, { maxWidth: 320 })
          .addTo(mapa);
        granice.push([p.lat, p.lon]);
      }
      if (granice.length === 1) mapa.setView(granice[0], 11);
      else mapa.fitBounds(granice, { padding: [30, 30], maxZoom: 11 });
    });
    return () => { anulowano = true; mapa?.remove(); };
  }, [punkty]);

  return (
    <div className="karta mapa-ramka">
      <div ref={el} className="mapa" role="region" aria-label="Mapa miejsc rodziny. Pod mapą jest ta sama lista do przeczytania." />
      <p className="podpowiedz" style={{ margin: '.5rem 0 0' }}>Powiększasz guzikami + i − w rogu mapy albo dwuklikiem.</p>
    </div>
  );
}
