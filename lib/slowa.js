// Zwykłe słowa i drobne formatowanie wspólne dla wszystkich stron.

export const PEWNOSC = {
  pewne: { znak: '✓', slowo: 'Potwierdzone', klasa: 'p-pewne', opis: 'Jest czarno na białym w dokumencie, który widzieliśmy.' },
  prawdopodobne: { znak: '≈', slowo: 'Bardzo możliwe', klasa: 'p-prawdo', opis: 'Wszystko się zgadza, ale brakuje dokumentu, który by to przesądził.' },
  niepewne: { znak: '?', slowo: 'Nie wiemy na pewno', klasa: 'p-niepewne', opis: 'Trop, który trzeba jeszcze sprawdzić.' },
  rodzina: { znak: '♥', slowo: 'Z opowieści rodziny', klasa: 'p-rodzina', opis: 'Wiemy od bliskich, dokumentu nie ma na stronie.' },
  legenda: { znak: '~', slowo: 'Rodzinna legenda', klasa: 'p-niepewne', opis: 'Opowieść przekazywana w rodzinie, której nie da się (jeszcze) potwierdzić.' },
};

// Gałęzie: zawsze w tej kolejności i zawsze w tym samym kolorze (nr → --r0…--r4 w CSS).
// Nowotarscy to rodzina Jacka, drugiego męża Moniki – osobna gałąź, nie przodkowie Grzegorza.
export const RODY = {
  kucharski: { nazwa: 'Kucharscy', nr: 0 },
  sikora: { nazwa: 'Sikorowie', nr: 1 },
  tukalski: { nazwa: 'Tukalscy-Nielubowiczowie', nr: 3 },
  szlezyngier: { nazwa: 'Szlezyngierowie', nr: 2 },
  nowotarski: { nazwa: 'Nowotarscy', nr: 4 },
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

// Kolor osoby: jej gałąź. Kto należy do kilku gałęzi (np. najmłodsi) – kolor bez gałęzi, a w kółku wszystkie kolory.
export function kolorRodu(o) {
  const r = koloryRodow(o);
  return r.length === 1 ? r[0] : null;
}

export function koloryRodow(o) {
  return Object.keys(RODY).filter((x) => (o.rod ?? []).includes(x)).map((x) => RODY[x].nr);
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

// Wiek w chwili śmierci: dokładnie, gdy znamy obie pełne daty; inaczej z różnicy lat („około”).
export function wiekZmarlego(o) {
  if (o.ur_data && o.zg_data) {
    const u = new Date(o.ur_data), z = new Date(o.zg_data);
    let n = z.getFullYear() - u.getFullYear();
    if (z.getMonth() < u.getMonth() || (z.getMonth() === u.getMonth() && z.getDate() < u.getDate())) n--;
    return { lat: n, okolo: false };
  }
  const ur = o.ur_data ? new Date(o.ur_data).getFullYear() : o.ur_rok;
  const zg = o.zg_data ? new Date(o.zg_data).getFullYear() : o.zg_rok;
  if (!ur || !zg) return null;
  return { lat: zg - ur, okolo: true };
}
