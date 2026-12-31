'use client';
import { useEffect, useRef, useState } from 'react';
import 'leaflet/dist/leaflet.css';

// Kolejność jak RODY[…].nr w lib/slowa.js (0 Kucharscy, 1 Sikorowie, 2 Szlezyngierowie, 3 Tukalscy, 4 Nowotarscy).
const KOLORY = ['#1a5fb4', '#7a3fa0', '#1d7a46', '#b4500b', '#b8285a'];
const SZARY = '#7d8ca3';

const esc = (s) => String(s).replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' })[c]);

export default function Mapa({ punkty }) {
  const el = useRef(null);
  const [dalej, setDalej] = useState(0);

  useEffect(() => {
    let mapa;
    let anulowano = false;
    import('leaflet').then(({ default: L }) => {
      if (anulowano || !el.current) return;
      const spokojnie = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
      mapa = L.map(el.current, { scrollWheelZoom: true, wheelPxPerZoomLevel: 90, zoomAnimation: !spokojnie, fadeAnimation: !spokojnie });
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
      // Na start pokazujemy skupisko: miejsca do ~500 km od mediany; dalsze widać po pomniejszeniu.
      const med = (i) => [...granice].map((g) => g[i]).sort((a, b) => a - b)[Math.floor(granice.length / 2)];
      const srodek = L.latLng(med(0), med(1));
      const blisko = granice.filter((g) => srodek.distanceTo(g) < 500000);
      const widok = blisko.length ? blisko : granice;
      if (widok.length === 1) mapa.setView(widok[0], 11);
      else mapa.fitBounds(widok, { padding: [30, 30], maxZoom: 11 });
      setDalej(granice.length - widok.length);
    });
    return () => { anulowano = true; mapa?.remove(); };
  }, [punkty]);

  return (
    <div className="karta mapa-ramka">
      <div ref={el} className="mapa" role="region" aria-label="Mapa miejsc rodziny. Pod mapą jest ta sama lista do przeczytania." />
      <p className="podpowiedz" style={{ margin: '.5rem 0 0' }}>Powiększasz kółkiem myszy, guzikami + i − w rogu mapy albo dwuklikiem.{dalej > 0 && ` Jeszcze ${dalej} ${dalej === 1 ? 'miejsce leży' : dalej < 5 ? 'miejsca leżą' : 'miejsc leży'} dalej – pomniejsz mapę, żeby je zobaczyć.`}</p>
    </div>
  );
}
