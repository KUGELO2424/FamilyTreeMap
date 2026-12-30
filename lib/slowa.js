// Zwykłe słowa i drobne formatowanie wspólne dla wszystkich stron.

export const PEWNOSC = {
  pewne: { znak: '✓', slowo: 'Potwierdzone', klasa: 'p-pewne' },
  prawdopodobne: { znak: '≈', slowo: 'Bardzo możliwe', klasa: 'p-prawdo' },
  niepewne: { znak: '?', slowo: 'Nie wiemy na pewno', klasa: 'p-niepewne' },
  rodzina: { znak: '♥', slowo: 'Z opowieści rodziny', klasa: 'p-rodzina' },
  legenda: { znak: '~', slowo: 'Rodzinna legenda', klasa: 'p-niepewne' },
};

export const RODY = {
  kucharski: { nazwa: 'Kucharscy', nr: 0 },
  sikora: { nazwa: 'Sikorowie', nr: 1 },
  szlezyngier: { nazwa: 'Szlezyngierowie i Cielniakowie', nr: 2 },
  tukalski: { nazwa: 'Tukalscy-Nielubowiczowie', nr: 3 },
};

const MIESIACE = ['stycznia', 'lutego', 'marca', 'kwietnia', 'maja', 'czerwca', 'lipca',
  'sierpnia', 'września', 'października', 'listopada', 'grudnia'];

export function data(d, rok, okolo) {
  if (d) {
    const x = new Date(d);
    return `${x.getDate()} ${MIESIACE[x.getMonth()]} ${x.getFullYear()}`;
  }
  if (rok) return (okolo ? 'ok. ' : '') + rok;
  return null;
}

export function lata(o) {
  const ur = o.ur_rok ? (o.ur_okolo ? 'ok. ' : '') + o.ur_rok : '?';
  if (o.zyje) return `ur. ${ur}`;
  const zg = o.zg_rok ? (o.zg_okolo ? 'ok. ' : '') + o.zg_rok : '?';
  if (!o.ur_rok && !o.zg_rok) return 'daty nieznane';
  return `${ur} – ${zg}`;
}

export function pelneImie(o) {
  const rodowe = o.nazwisko_rodowe && o.nazwisko_rodowe !== o.nazwisko ? ` z d. ${o.nazwisko_rodowe}` : '';
  return `${o.imie} ${o.nazwisko ?? ''}${rodowe}`.trim();
}

export function inicjaly(o) {
  return ((o.imie?.[0] ?? '') + (o.nazwisko?.[0] ?? '')).toUpperCase() || '?';
}

export function kolorRodu(o) {
  const r = (o.rod ?? []).find((x) => RODY[x]);
  return r ? RODY[r].nr : null;
}

// Grupy rodzajów dokumentów do filtrów „O czym?”.
export function grupaDokumentu(rodzaj) {
  if (/^akt|skorowidz/.test(rodzaj)) return 'akty';
  if (/indeks/.test(rodzaj)) return 'indeksy';
  if (/rodzin/.test(rodzaj)) return 'rodzina';
  return 'inne';
}

export const GRUPY_DOKUMENTOW = {
  akty: 'Akty i księgi',
  indeksy: 'Wpisy z indeksów',
  rodzina: 'Od rodziny',
  inne: 'Prasa, książki, spisy',
};
