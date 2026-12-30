// Układ planszy „Cała rodzina”: pokolenia w rzędach (najstarsi u góry),
// małżonkowie obok siebie, dzieci pod rodzicami. Kreski to proste prostokąty.

export const W = 270, H = 76, ODST = 28, ODST_PARA = 14, RZAD = 170, MARGINES = 60;

export function rozloz(r, korzen) {
  const { osoby, rodziceOsoby, dzieciOsoby, malzenstwa } = r;
  const malz = new Map();
  for (const m of malzenstwa) {
    if (!osoby.has(m.a) || !osoby.has(m.b)) continue;
    (malz.get(m.a) ?? malz.set(m.a, []).get(m.a)).push(m.b);
    (malz.get(m.b) ?? malz.set(m.b, []).get(m.b)).push(m.a);
  }
  const rodzice = (id) => (rodziceOsoby.get(id) ?? []).map((x) => x.rodzic);
  const dzieci = (id) => (dzieciOsoby.get(id) ?? []).map((x) => x.dziecko);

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
    czlonkowie.sort((a, b) => (osoby.get(a).plec === 'M' ? 0 : 1) - (osoby.get(b).plec === 'M' ? 0 : 1) || (osoby.get(a).ur_rok ?? 0) - (osoby.get(b).ur_rok ?? 0));
    const pierwszy = osoby.get(czlonkowie[0]);
    bloki.push({
      nr: bloki.length, czlonkowie, gen: gen.get(o.id),
      szer: czlonkowie.length * W + (czlonkowie.length - 1) * ODST_PARA,
      klucz: [RODY_KOLEJNOSC.indexOf(pierwszy.rod?.[0]) + 1 || 9, pierwszy.ur_rok ?? 9999],
      x: 0,
    });
  }

  // 3. Rzędy i kolejność: kilka przejść góra–dół, każdy blok ciągnie pod/nad swoich krewnych.
  const pokolenia = [...new Set(bloki.map((b) => b.gen))].sort((a, b) => b - a);
  const rzedy = pokolenia.map((g) => bloki.filter((b) => b.gen === g).sort((a, b) => a.klucz[0] - b.klucz[0] || a.klucz[1] - b.klucz[1]));
  for (const rzad of rzedy) ulozWRzedzie(rzad, rzad.map((b, i) => i * (W + ODST)));

  const srodekOsoby = (id) => {
    const b = bloki[blokOsoby.get(id)];
    return b.x + b.czlonkowie.indexOf(id) * (W + ODST_PARA) + W / 2;
  };
  const chciany = (b, krewni) => {
    const xs = b.czlonkowie.flatMap(krewni).filter((k) => gen.get(k) !== b.gen).map(srodekOsoby);
    if (!xs.length) return null;
    return xs.reduce((s, x) => s + x, 0) / xs.length - b.szer / 2;
  };
  for (let przejscie = 0; przejscie < 8; przejscie++) {
    const wDol = przejscie % 2 === 0;
    const kolejnosc = wDol ? rzedy : [...rzedy].reverse();
    for (const rzad of kolejnosc) {
      const cele = rzad.map((b) => chciany(b, wDol ? rodzice : dzieci) ?? chciany(b, wDol ? dzieci : rodzice) ?? b.x);
      const pary = rzad.map((b, i) => [b, cele[i]]).sort((a, b) => a[1] - b[1]);
      rzad.splice(0, rzad.length, ...pary.map((p) => p[0]));
      ulozWRzedzie(rzad, pary.map((p) => p[1]));
    }
  }

  // 4. Współrzędne osób.
  const minX = Math.min(...bloki.map((b) => b.x));
  const rzadY = new Map(pokolenia.map((g, i) => [g, MARGINES + i * RZAD]));
  const pola = [];
  for (const b of bloki) for (const [i, id] of b.czlonkowie.entries()) {
    pola.push({ id, x: b.x - minX + MARGINES + i * (W + ODST_PARA), y: rzadY.get(b.gen) });
  }
  // Puste pasy, wolne we wszystkich rzędach naraz, ściskamy – rzędy zostają względem siebie wyrównane.
  const zajete = pola.map((p) => [p.x, p.x + W]).sort((a, b) => a[0] - b[0]);
  const ciecia = [];
  let koniec = -Infinity;
  for (const [a, b] of zajete) {
    if (koniec > -Infinity && a - koniec > ODST * 2) ciecia.push([koniec, a - koniec - ODST * 2]);
    koniec = Math.max(koniec, b);
  }
  for (const p of pola) p.x -= ciecia.filter(([gdzie]) => gdzie <= p.x).reduce((s, [, o]) => s + o, 0);
  const gdzie = new Map(pola.map((p) => [p.id, p]));

  // 5. Kreski: małżeństwa w poziomie, rodzina: rodzice → szyna → dzieci.
  const kreski = [];
  const pozioma = (x1, x2, y, przerywana) => kreski.push({ x: Math.min(x1, x2), y, w: Math.abs(x2 - x1), h: 0, przerywana });
  const pionowa = (x, y1, y2, przerywana) => kreski.push({ x, y: Math.min(y1, y2), w: 0, h: Math.abs(y2 - y1), przerywana });
  for (const b of bloki) for (let i = 0; i + 1 < b.czlonkowie.length; i++) {
    const p = gdzie.get(b.czlonkowie[i]);
    pozioma(p.x + W, p.x + W + ODST_PARA, p.y + H / 2);
  }
  const rodziny = new Map();
  for (const [dziecko, lista] of rodziceOsoby) {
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
    const zbieg = dol + 14;
    for (const p of rp) pionowa(p.x + W / 2, p.y + H, zbieg, f.niepewne);
    const xs = rp.map((p) => p.x + W / 2);
    if (xs.length > 1) pozioma(Math.min(...xs), Math.max(...xs), zbieg, f.niepewne);
    const pien = xs.reduce((s, x) => s + x, 0) / xs.length;
    const szyna = Math.max(gora - 24 - (nr++ % 4) * 9, zbieg);
    pionowa(pien, zbieg, szyna, f.niepewne);
    const dx = dz.map((p) => p.x + W / 2);
    pozioma(Math.min(pien, ...dx), Math.max(pien, ...dx), szyna, f.niepewne);
    for (const p of dz) pionowa(p.x + W / 2, szyna, p.y, f.niepewne);
  }

  const szer = Math.max(...pola.map((p) => p.x)) + W + MARGINES;
  const wys = Math.max(...pola.map((p) => p.y)) + H + MARGINES;
  return { pola, kreski, szer, wys };
}

const RODY_KOLEJNOSC = ['kucharski', 'sikora', 'szlezyngier', 'tukalski'];

// Bloki w kolejności, każdy jak najbliżej celu, bez nachodzenia; potem cały rząd przesunięty tak,
// żeby średnio stał tam, gdzie chciał.
function ulozWRzedzie(rzad, cele) {
  let koniec = -Infinity;
  for (const [i, b] of rzad.entries()) {
    b.x = Math.max(cele[i], koniec + ODST);
    koniec = b.x + b.szer;
  }
  const przes = rzad.reduce((s, b, i) => s + (b.x - cele[i]), 0) / rzad.length;
  for (const b of rzad) b.x -= przes;
}
