// Urzędy, majątki i inne wzmianki z życia osób – z dowodów w prasie, kalendarzykach i drukach.
// Pomijamy role rodzinne (ojciec, panna młoda…) i ogólne „wzmianka”, bo nic nie mówią o życiu osoby,
// oraz herbarze i opracowania, w których rok dokumentu to rok wydania, a nie wydarzenia.

const ROLE_RODZINNE = /^(dziecko|ojciec|matka|pan młody|panna młoda|zmarł|świadek|chrzest|urodzon|ochrzczon|wdowa|pochowan|syn |córka|żona|mąż|zgłaszający|wymieniony|wzmianka|żyjąca|brat|siostra|główna postać|autor biogramu)/i;
const RODZAJE_Z_ZYCIA = /^(wzmianka prasowa|kalendarz informacyjny|obwieszczenie|druk|nekrolog|rękopis|rejestr represjonowanych|wywód szlachectwa)/i;

export const SQL_WZMIANKI = `
  select dw.osoba, dw.rola, dw.pewnosc, d.id as dokument, d.tytul, d.rodzaj, d.rok
    from dowod dw join dokument d on d.id = dw.dokument
   where d.rok is not null`;

export function wzmiankiZZycia(wiersze) {
  // Kilka ról tej samej osoby w jednym dokumencie (np. sekretarz sejmowy i wydawca) – jedna pozycja.
  const po = new Map();
  for (const w of wiersze) {
    if (!RODZAJE_Z_ZYCIA.test(w.rodzaj) || ROLE_RODZINNE.test(w.rola) || /błędnie|kandydat/i.test(w.rola)) continue;
    const rola = w.rola.replace(/\s*\(\d{4}\)\s*$/, '');
    const klucz = `${w.osoba}|${w.dokument}`;
    const byl = po.get(klucz);
    if (byl) { if (!byl.role.includes(rola)) byl.role.push(rola); continue; }
    po.set(klucz, { ...w, role: [rola], zrodlo: krotkiTytul(w.tytul) });
  }
  return [...po.values()].map((w) => ({ ...w, rola: w.role.join(', ') })).sort((a, b) => a.rok - b.rok);
}

// „Kuryer Litewski 1825, nr 111 (21 IX), dodatek, s. 8: exdywizja…” → „Kuryer Litewski 1825, nr 111 (21 IX), dodatek, s. 8”
export function krotkiTytul(t) {
  const i = t.indexOf(': ');
  const s = i > 0 ? t.slice(0, i) : t;
  return s.length > 90 ? s.slice(0, 88) + '…' : s;
}

// Druk wydany po śmierci osoby (np. praca Mateusza drukowana w 1825 r.) – dopisek, żeby rok nie mylił.
export function poSmierci(w, o) {
  const zg = o.zg_data ? new Date(o.zg_data).getFullYear() : o.zg_rok;
  return zg && w.rok > zg ? ' (wydane po śmierci)' : '';
}
