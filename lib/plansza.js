// Układ planszy „Cała rodzina”: pokolenia w rzędach (najstarsi u góry),
// małżonkowie obok siebie, dzieci pod rodzicami. Kreski to proste prostokąty.
// Każda z czterech gałęzi ma stały pas (kolumnę) – zawsze w tej samej kolejności, z odstępem,
// żeby kreski różnych rodzin się nie mieszały. Osoby z dwóch gałęzi (np. ojciec Kucharski z matką
// z Sikorów) stoją w wąskim pasie pomiędzy nimi. Pas dzieli się jeszcze na rodzinę ojca (lewo) i matki (prawo)
// dziadka/babci korzenia; ich rodzice stoją pośrodku jako para łącząca obie rodziny.
import { RODY } from './slowa.js';

export const W = 290, H = 92, ODST = 28, ODST_PARA = 14, RZAD = 186, MARGINES = 60, LUKA = 240, GORA = 110;

// Kolejność pasów od lewej: linia ojca (Kucharscy, Sikorowie), potem linia matki (Tukalscy, Szlezyngierowie),
// na końcu rodzina drugiego męża mamy (Nowotarscy).
export const PASY = ['kucharski', 'sikora', 'tukalski', 'szlezyngier', 'nowotarski'];

const srednia = (xs) => xs.reduce((s, x) => s + x, 0) / xs.length;

// Tylko osoby z jednej gałęzi (filtr „pokaż jedną rodzinę”).
export function tylkoRod(r, rod) {
  const osoby = new Map([...r.osoby].filter(([, o]) => o.rod.includes(rod)));
  const przytnij = (m) => new Map([...m]
    .filter(([k]) => osoby.has(k))
    .map(([k, l]) => [k, l.filter((x) => osoby.has(x.rodzic) && osoby.has(x.dziecko))])
    .filter(([, l]) => l.length));
  return {
    osoby,
    rodziceOsoby: przytnij(r.rodziceOsoby),
    dzieciOsoby: przytnij(r.dzieciOsoby),
    malzenstwa: r.malzenstwa.filter((m) => osoby.has(m.a) && osoby.has(m.b)),
  };
}

// Kolor kreski rodziny: gałąź ojca, jeśli należy do jednej; osoby z kilku gałęzi – szara.
function kolorOsoby(o) {
  const rody = (o?.rod ?? []).filter((x) => RODY[x]);
  return rody.length === 1 ? RODY[rody[0]].nr : null;
}

export function rozloz(r, korzen, { pasy: zPasami = true } = {}) {
  const { osoby, rodziceOsoby, dzieciOsoby, malzenstwa } = r;
  const malz = new Map();
  for (const m of malzenstwa) {
    if (!osoby.has(m.a) || !osoby.has(m.b)) continue;
    (malz.get(m.a) ?? malz.set(m.a, []).get(m.a)).push(m.b);
    (malz.get(m.b) ?? malz.set(m.b, []).get(m.b)).push(m.a);
  }
  const rodzice = (id) => (rodziceOsoby.get(id) ?? []).map((x) => x.rodzic);
  const dzieci = (id) => (dzieciOsoby.get(id) ?? []).map((x) => x.dziecko);

  // 0. Pas osoby: średnia z jej gałęzi (Kucharski+Sikora = 0,5; wszystkie cztery = 1,5).
  //    Kto nie ma gałęzi – bierze pas najbliższych krewnych.
  const pas = new Map();
  for (const o of osoby.values()) {
    const p = (o.rod ?? []).map((x) => PASY.indexOf(x)).filter((i) => i >= 0);
    if (p.length) pas.set(o.id, Math.round(srednia(p) * 2) / 2);
  }
  for (let zmiana = true; zmiana;) {
    zmiana = false;
    for (const o of osoby.values()) {
      if (pas.has(o.id)) continue;
      const xs = [...rodzice(o.id), ...dzieci(o.id), ...(malz.get(o.id) ?? [])].filter((k) => pas.has(k)).map((k) => pas.get(k));
      if (xs.length) { pas.set(o.id, Math.round(srednia(xs) * 2) / 2); zmiana = true; }
    }
  }
  for (const o of osoby.values()) if (!pas.has(o.id)) pas.set(o.id, 1.5);

  // 1. Pokolenie: od korzenia, rodzic +1, dziecko −1, małżonek tak samo.
  const gen = new Map();
  const obejdz = (start, g0) => {
    const kolejka = [[start, g0]];
    gen.set(start, g0);
    while (kolejka.length) {
      const [id, g] = kolejka.shift();
      for (const [n, dg] of [...rodzice(id).map((x) => [x, 1]), ...dzieci(id).map((x) => [x, -1]), ...(malz.get(id) ?? []).map((x) => [x, 0])]) {
        if (gen.has(n)) continue;
        gen.set(n, g + dg);
        kolejka.push([n, g + dg]);
      }
    }
  };
  if (osoby.has(korzen)) obejdz(korzen, 0);
  const reszta = [...osoby.values()].filter((o) => !gen.has(o.id)).sort((a, b) => (a.ur_rok ?? 9999) - (b.ur_rok ?? 9999));
  const samotni = reszta.filter((o) => !o.ur_rok && !rodzice(o.id).length && !dzieci(o.id).length && !malz.has(o.id));
  for (const o of reszta) if (!gen.has(o.id) && !samotni.includes(o)) obejdz(o.id, o.ur_rok ? Math.round((1999 - o.ur_rok) / 30) : 0);
  // Bez dat i bez krewnych: osobny rząd pod wszystkimi.
  const najnizej = Math.min(0, ...gen.values());
  for (const o of samotni) gen.set(o.id, najnizej - 1);

  // 1b. Podział gałęzi na dwie rodziny: w każdym pasie głową jest dziadek/babcia korzenia (pokolenie 2).
  //     Krewni jego ojca idą w lewą część pasu, krewni matki – w prawą; sami rodzice głowy
  //     (para łącząca obie rodziny), głowa i jej potomkowie zostają pośrodku.
  const strona = new Map();
  if (zPasami) {
    for (const [i] of PASY.entries()) {
      const glowa = [...osoby.values()].find((o) => gen.get(o.id) === 2 && pas.get(o.id) === i);
      if (!glowa) continue;
      const rg = rodzice(glowa.id).map((id) => osoby.get(id)).filter(Boolean);
      const ojciec = rg.find((o) => o.plec === 'M'), matka = rg.find((o) => o.plec === 'K');
      const stop = new Set([glowa.id, ojciec?.id, matka?.id].filter(Boolean));
      const etykiety = new Map();
      for (const [rodzic, s] of [[ojciec, -1], [matka, 1]]) {
        if (!rodzic) continue;
        const kolejka = rodzice(rodzic.id).filter((k) => !stop.has(k));
        const byl = new Set(kolejka);
        while (kolejka.length) {
          const id = kolejka.shift();
          (etykiety.get(id) ?? etykiety.set(id, new Set()).get(id)).add(s);
          for (const n of [...rodzice(id), ...dzieci(id), ...(malz.get(id) ?? [])]) {
            if (stop.has(n) || byl.has(n) || pas.get(n) !== i) continue;
            byl.add(n); kolejka.push(n);
          }
        }
      }
      for (const [id, s] of etykiety) if (s.size === 1) strona.set(id, [...s][0]);
    }
  }
  const PODPAS = 0.2;
  const glownyPas = (k) => Math.round(k * 2) / 2;
  const kolBloku = (czlonkowie) => {
    const p = czlonkowie.map((id) => pas.get(id));
    if (p.every((x) => x === p[0]) && Number.isInteger(p[0])) {
      const s = srednia(czlonkowie.map((id) => strona.get(id) ?? 0));
      return p[0] + (s < -0.25 ? -PODPAS : s > 0.25 ? PODPAS : 0);
    }
    return Math.round(srednia(p) * 2) / 2;
  };
  // Odstęp między sąsiednimi kolumnami: duży między gałęziami, mniejszy między rodzinami jednej gałęzi.
  const lukaKol = (k1, k2) => {
    if (k1 === k2) return null;
    const g1 = glownyPas(k1), g2 = glownyPas(k2);
    if (g1 === g2) return LUKA * 0.45;
    return Number.isInteger(g1) && Number.isInteger(g2) ? LUKA : LUKA / 2;
  };

  // 2. Bloki: małżonkowie z tego samego pokolenia stoją razem (mężczyźni po lewej).
  const blokOsoby = new Map();
  const bloki = [];
  for (const o of osoby.values()) {
    if (blokOsoby.has(o.id)) continue;
    const czlonkowie = [];
    const stos = [o.id];
    while (stos.length) {
      const id = stos.pop();
      if (blokOsoby.has(id)) continue;
      blokOsoby.set(id, bloki.length);
      czlonkowie.push(id);
      for (const s of malz.get(id) ?? []) if (gen.get(s) === gen.get(id)) stos.push(s);
    }
    czlonkowie.sort((a, b) => (pas.get(a) ?? 0) - (pas.get(b) ?? 0) || (osoby.get(a).plec === 'M' ? 0 : 1) - (osoby.get(b).plec === 'M' ? 0 : 1) || (osoby.get(a).ur_rok ?? 0) - (osoby.get(b).ur_rok ?? 0));
    bloki.push({
      nr: bloki.length, czlonkowie, gen: gen.get(o.id),
      kol: zPasami ? kolBloku(czlonkowie) : 0,
      szer: czlonkowie.length * W + (czlonkowie.length - 1) * ODST_PARA,
      rok: osoby.get(czlonkowie[0]).ur_rok ?? 9999,
      x: 0,
    });
  }

  // 3. Kolejność w rzędach: w każdym rzędzie najpierw pas (gałąź), w pasie – barycentrum krewnych
  //    z wyborem ułożenia o najmniejszej liczbie skrzyżowań kresek.
  const pokolenia = [...new Set(bloki.map((b) => b.gen))].sort((a, b) => b - a);
  const kolumny = [...new Set(bloki.map((b) => b.kol))].sort((a, b) => a - b);
  const rzedy = pokolenia.map((g) => bloki.filter((b) => b.gen === g).sort((a, b) => a.kol - b.kol || a.rok - b.rok));
  const ciasno = (rzad) => {
    let x = 0, poprz = null;
    for (const b of rzad) {
      if (poprz !== null && b.kol !== poprz) x += lukaKol(poprz, b.kol);
      b.x = x; x += b.szer + ODST; poprz = b.kol;
    }
  };
  rzedy.forEach(ciasno);

  const srodekOsoby = (id) => {
    const b = bloki[blokOsoby.get(id)];
    return b.x + b.czlonkowie.indexOf(id) * (W + ODST_PARA) + W / 2;
  };
  const krewni = (b, wGore) => b.czlonkowie.flatMap(wGore ? rodzice : dzieci).filter((k) => gen.get(k) !== b.gen);
  const cel = (b, wGore) => {
    const xs = krewni(b, wGore).map(srodekOsoby);
    return xs.length ? srednia(xs) - b.szer / 2 : null;
  };

  const krawedzie = [];
  for (const o of osoby.values()) for (const p of rodzice(o.id)) krawedzie.push([o.id, p]);
  const przeciecia = () => {
    const xs = krawedzie.map(([d, p]) => [gen.get(d), srodekOsoby(d), srodekOsoby(p)]);
    let n = 0;
    for (let i = 0; i < xs.length; i++) for (let j = i + 1; j < xs.length; j++) {
      if (xs[i][0] !== xs[j][0]) continue;
      if ((xs[i][1] - xs[j][1]) * (xs[i][2] - xs[j][2]) < 0) n++;
    }
    const dlugosc = xs.reduce((s, [, a, b]) => s + Math.abs(a - b), 0);
    return n * 100000 + dlugosc;
  };
  const zapisz = () => rzedy.map((r) => [...r]);
  let najlepsze = zapisz(), najmniej = przeciecia();
  for (let i = 0; i < 24; i++) {
    const wDol = i % 2 === 0;
    for (const rzad of wDol ? rzedy : [...rzedy].reverse()) {
      const klucz = new Map(rzad.map((b) => [b, cel(b, wDol) ?? cel(b, !wDol) ?? b.x]));
      rzad.sort((a, b) => a.kol - b.kol || klucz.get(a) - klucz.get(b));
      ciasno(rzad);
      const n = przeciecia();
      if (n < najmniej) { najmniej = n; najlepsze = zapisz(); }
    }
  }
  for (const [i, r] of najlepsze.entries()) { rzedy[i].splice(0, rzedy[i].length, ...r); ciasno(rzedy[i]); }
  for (let zmiana = true, runda = 0; zmiana && runda < 20; runda++) {
    zmiana = false;
    for (const rzad of rzedy) for (let i = 0; i + 1 < rzad.length; i++) {
      if (rzad[i].kol !== rzad[i + 1].kol) continue;
      [rzad[i], rzad[i + 1]] = [rzad[i + 1], rzad[i]];
      ciasno(rzad);
      const n = przeciecia();
      if (n < najmniej) { najmniej = n; zmiana = true; }
      else { [rzad[i], rzad[i + 1]] = [rzad[i + 1], rzad[i]]; ciasno(rzad); }
    }
  }

  // 3b. Pozycje metodą priorytetów: blok z największą liczbą krewnych w sąsiednim rzędzie staje
  //     nad/pod nimi, pozostałe dopasowują się, nie zmieniając kolejności. Między pasami – odstęp LUKA.
  const odstep = (a, b) => (a.kol !== b.kol ? lukaKol(a.kol, b.kol) : ODST);
  const ustaw = (rzad, kier) => {
    const cele = rzad.map((b) => {
      if (kier === 'oba') { const xs = [...krewni(b, true), ...krewni(b, false)].map(srodekOsoby); return xs.length ? srednia(xs) - b.szer / 2 : b.x; }
      return cel(b, kier === 'gora') ?? b.x;
    });
    const prio = rzad.map((b) => (kier === 'oba' ? krewni(b, true).length + krewni(b, false).length : krewni(b, kier === 'gora').length));
    const postawiony = rzad.map(() => false);
    for (const i of rzad.map((_, i) => i).sort((a, b) => prio[b] - prio[a])) {
      let L = -Infinity, R = Infinity, acc = 0;
      for (let j = i - 1; j >= 0; j--) { acc += rzad[j].szer + odstep(rzad[j], rzad[j + 1]); if (postawiony[j]) { L = rzad[j].x + acc; break; } }
      acc = rzad[i].szer;
      for (let k = i + 1; k < rzad.length; k++) { acc += odstep(rzad[k - 1], rzad[k]); if (postawiony[k]) { R = rzad[k].x - acc; break; } acc += rzad[k].szer; }
      rzad[i].x = Math.min(Math.max(cele[i], L), R);
      postawiony[i] = true;
    }
  };
  for (let i = 0; i < 6; i++) {
    for (const rzad of rzedy) ustaw(rzad, 'gora');
    for (const rzad of [...rzedy].reverse()) ustaw(rzad, 'dol');
  }
  for (let i = 0; i < 3; i++) for (const rzad of rzedy) ustaw(rzad, 'oba');

  // 3c. Pasy rozsuwamy tak, żeby żaden nie zachodził na sąsiedni w żadnym rzędzie,
  //     a puste pionowe pasma w środku pasa ściskamy (rzędy zostają względem siebie wyrównane).
  const kolX = new Map(), kolSzer = new Map();
  let x0 = 0, poprz = null;
  for (const k of kolumny) {
    const g = bloki.filter((b) => b.kol === k);
    const zaj = g.map((b) => [b.x, b.x + b.szer]).sort((a, b) => a[0] - b[0]);
    const ciecia = [];
    let kon = -Infinity;
    for (const [a, b] of zaj) { if (kon > -Infinity && a - kon > ODST * 2) ciecia.push([kon, a - kon - ODST * 2]); kon = Math.max(kon, b); }
    const przed = new Map(g.map((b) => [b, b.x]));
    for (const b of g) b.x -= ciecia.filter(([gdzie]) => gdzie <= przed.get(b)).reduce((s, [, o]) => s + o, 0);
    const min = Math.min(...g.map((b) => b.x)), max = Math.max(...g.map((b) => b.x + b.szer));
    if (poprz !== null) x0 += lukaKol(poprz, k);
    for (const b of g) b.x += x0 - min;
    kolX.set(k, x0); kolSzer.set(k, max - min);
    x0 += max - min; poprz = k;
  }

  // 4. Współrzędne osób.
  const rzadY = new Map(pokolenia.map((g, i) => [g, GORA + i * RZAD]));
  const pola = [];
  for (const b of bloki) for (const [i, id] of b.czlonkowie.entries()) {
    pola.push({ id, x: b.x + MARGINES + i * (W + ODST_PARA), y: rzadY.get(b.gen) });
  }
  const gdzie = new Map(pola.map((p) => [p.id, p]));

  // 5. Kreski: małżeństwa w poziomie, rodzina: rodzice → szyna → dzieci.
  //    Każda kreska pamięta, czyje to powiązanie (ids) – do podświetlania po najechaniu na osobę.
  const kreski = [];
  const pozioma = (x1, x2, y, przerywana, ids, kolor) => kreski.push({ x: Math.min(x1, x2), y, w: Math.abs(x2 - x1), h: 0, przerywana, ids, kolor });
  const pionowa = (x, y1, y2, przerywana, ids, kolor) => kreski.push({ x, y: Math.min(y1, y2), w: 0, h: Math.abs(y2 - y1), przerywana, ids, kolor });
  for (const b of bloki) for (let i = 0; i + 1 < b.czlonkowie.length; i++) {
    const p = gdzie.get(b.czlonkowie[i]);
    pozioma(p.x + W, p.x + W + ODST_PARA, p.y + H / 2, false, [b.czlonkowie[i], b.czlonkowie[i + 1]], kolorOsoby(osoby.get(b.czlonkowie[i])));
  }
  const rodziny = new Map();
  for (const [dziecko, lista] of rodziceOsoby) {
    if (!lista.length) continue;
    const klucz = lista.map((x) => x.rodzic).sort().join('+');
    const f = rodziny.get(klucz) ?? rodziny.set(klucz, { rodzice: lista.map((x) => x.rodzic), dzieci: [], niepewne: false }).get(klucz);
    f.dzieci.push(dziecko);
    if (lista.some((x) => x.pewnosc === 'niepewne' || x.pewnosc === 'legenda')) f.niepewne = true;
  }
  let nr = 0;
  for (const f of rodziny.values()) {
    const rp = f.rodzice.map((id) => gdzie.get(id));
    const dz = f.dzieci.map((id) => gdzie.get(id));
    const dol = Math.max(...rp.map((p) => p.y)) + H;
    const gora = Math.min(...dz.map((p) => p.y));
    if (gora <= dol) continue;
    const wszyscy = [...f.rodzice, ...f.dzieci];
    const kolor = kolorOsoby(osoby.get(f.rodzice[0]));
    const zbieg = dol + 14;
    for (const [i, p] of rp.entries()) pionowa(p.x + W / 2, p.y + H, zbieg, f.niepewne, [f.rodzice[i], ...f.dzieci], kolor);
    const xs = rp.map((p) => p.x + W / 2);
    if (xs.length > 1) pozioma(Math.min(...xs), Math.max(...xs), zbieg, f.niepewne, wszyscy, kolor);
    const pien = srednia(xs);
    const szyna = Math.max(gora - 24 - (nr++ % 4) * 9, zbieg);
    pionowa(pien, zbieg, szyna, f.niepewne, wszyscy, kolor);
    const dx = dz.map((p) => p.x + W / 2);
    pozioma(Math.min(pien, ...dx), Math.max(pien, ...dx), szyna, f.niepewne, wszyscy, kolor);
    for (const [i, p] of dz.entries()) pionowa(p.x + W / 2, szyna, p.y, f.niepewne, [f.dzieci[i], ...f.rodzice], kolor);
  }

  const szer = Math.max(...pola.map((p) => p.x)) + W + MARGINES;
  const wys = Math.max(...pola.map((p) => p.y)) + H + MARGINES;
  // Pasy gałęzi (tło i podpis u góry planszy).
  const pasy = !zPasami ? [] : PASY.map((rod, i) => {
    const ks = kolumny.filter((k) => glownyPas(k) === i);
    if (!ks.length) return null;
    const od = Math.min(...ks.map((k) => kolX.get(k))), doo = Math.max(...ks.map((k) => kolX.get(k) + kolSzer.get(k)));
    return { rod, nr: RODY[rod].nr, nazwa: RODY[rod].nazwa, x: od + MARGINES - 30, w: doo - od + 60 };
  }).filter(Boolean);
  return { pola, kreski, szer, wys, pasy };
}
