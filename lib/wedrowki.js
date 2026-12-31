// Wędrówki: skąd dokąd przenosili się przodkowie w linii prostej.
// Ślad = osoba była w danym miejscu w danym roku (urodzenie, ślub, śmierć, urodzenie dziecka, pobyt: praca, mieszkanie, nauka…).
// Przeprowadzka = dwa kolejne ślady tej samej linii w różnych miejscach.
import { pelneImie } from './slowa';

const PEWNE = new Set(['pewne']);

// Ślady jednej osoby, posortowane po roku. Bez roku – na końcu, w kolejności życia.
function slady(o, rodzina) {
  const s = [];
  const dodaj = (miejsce, rok, co, pewny) => miejsce && s.push({ miejsce, rok: rok ?? null, co, pewny });
  dodaj(o.ur_miejsce, o.ur_rok, 'urodzenie', o.ur_miejsce_pewne !== false && PEWNE.has(o.pewnosc));
  for (const m of rodzina.malzenstwa)
    if (m.a === o.id || m.b === o.id) dodaj(m.miejsce, m.rok, 'ślub', PEWNE.has(m.pewnosc));
  for (const r of rodzina.dzieciOsoby.get(o.id) ?? []) {
    const d = rodzina.osoby.get(r.dziecko);
    dodaj(d.ur_miejsce, d.ur_rok, `urodzenie dziecka (${d.imie})`, d.ur_miejsce_pewne !== false && PEWNE.has(r.pewnosc));
  }
  for (const p of rodzina.pobytyOsoby?.get(o.id) ?? []) {
    if (p.rodzaj === 'pochowek') continue; // grób to nie przeprowadzka – miejsce śmierci już jest
    // Pobyt to dwa ślady: początek i (gdy znany) koniec – żeby kolejność w czasie była dobra.
    dodaj(p.miejsce, p.rok_od ?? p.rok_do, p.opis ?? p.rodzaj, PEWNE.has(p.pewnosc));
    if (p.rok_od && p.rok_do && p.rok_do !== p.rok_od) dodaj(p.miejsce, p.rok_do, p.opis ?? p.rodzaj, PEWNE.has(p.pewnosc));
  }
  dodaj(o.zg_miejsce, o.zg_rok, 'śmierć', PEWNE.has(o.pewnosc));
  // Bez roku zostaje tylko urodzenie (na początku) i śmierć (na końcu) – reszty nie da się ustawić w czasie.
  const kolej = { urodzenie: 0, ślub: 1, śmierć: 3 };
  const czas = (x) => x.rok ?? (x.co === 'urodzenie' ? -1e4 : 1e4);
  return s
    .filter((x) => x.rok || x.co === 'urodzenie' || x.co === 'śmierć')
    .map((x, i) => ({ ...x, i }))
    .sort((a, b) => czas(a) - czas(b) || (kolej[a.co] ?? 2) - (kolej[b.co] ?? 2) || a.i - b.i);
}

// Przodkowie korzeni (z nimi samymi) i dla każdego – dziecko, przez które prowadzi linia.
function przodkowie(korzenie, rodzina) {
  const start = [].concat(korzenie).filter((k) => rodzina.osoby.has(k));
  const wynik = new Map(start.map((k) => [k, null]));
  const kolejka = [...start];
  while (kolejka.length) {
    const id = kolejka.shift();
    for (const r of rodzina.rodziceOsoby.get(id) ?? [])
      if (!wynik.has(r.rodzic)) { wynik.set(r.rodzic, id); kolejka.push(r.rodzic); }
  }
  return wynik;
}

export function wedrowki(rodzina, korzenie) {
  const linia = przodkowie(korzenie, rodzina);
  const strzalki = new Map(); // klucz: skąd>dokąd>ród
  const sladyOsob = new Map();

  for (const id of linia.keys()) {
    const o = rodzina.osoby.get(id);
    const s = slady(o, rodzina);
    sladyOsob.set(id, s);
    const rod = o.rod[0] ?? null;
    for (let i = 1; i < s.length; i++) {
      const a = s[i - 1], b = s[i];
      if (a.miejsce === b.miejsce) continue;
      const k = `${a.miejsce}>${b.miejsce}>${rod}`;
      const st = strzalki.get(k) ?? { skad: a.miejsce, dokad: b.miejsce, rod, rok: b.rok, pewna: true, kto: [] };
      if (b.rok && (!st.rok || b.rok < st.rok)) st.rok = b.rok;
      st.pewna &&= a.pewny && b.pewny;
      // Kto wracał tą samą drogą (A → B → A → B), jest przy strzałce raz – z pierwszym przejściem.
      if (!st.kto.some((x) => x.id === id)) st.kto.push({ id, imie: pelneImie(o), od: a.rok, do: b.rok, skad: a.co, dokad: b.co, pewna: a.pewny && b.pewny });
      strzalki.set(k, st);
    }
  }

  // Najdłuższa znana droga rodu: od przodka w dół linii do korzenia, kolejne różne miejsca.
  const drogi = {};
  for (const id of linia.keys()) {
    const o = rodzina.osoby.get(id);
    const rod = o.rod[0];
    if (!rod) continue;
    // Wszystkie datowane ślady linii od przodka do nas, po kolei w czasie.
    const wszystkie = [];
    for (let x = id, pok = 0; x; x = linia.get(x), pok++)
      for (const sl of sladyOsob.get(x)) if (sl.rok) wszystkie.push({ ...sl, pok, osoba: x });
    wszystkie.sort((a, b) => a.rok - b.rok || a.pok - b.pok);
    const miejsca = [];
    for (const sl of wszystkie) {
      const ost = miejsca.at(-1);
      if (!ost || ost.miejsce !== sl.miejsce) miejsca.push({ miejsce: sl.miejsce, rok: sl.rok, osoba: sl.osoba });
    }
    // Tylko odcinek, który zaczyna się w rodzie (po rodzicach z innego rodu nie idziemy w górę – i tak startujemy od przodka).
    if (miejsca.length > 1 && (!drogi[rod] || miejsca.length > drogi[rod].miejsca.length))
      drogi[rod] = { od: id, miejsca };
  }

  return { strzalki: [...strzalki.values()], drogi, liczbaPrzodkow: linia.size };
}
