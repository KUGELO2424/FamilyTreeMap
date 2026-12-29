# Geneteka: jak szukamy

Zasady: `badania/zasady.md`. Tylko pojedyncze wyszukiwania w przeglądarce, **co najmniej 2 minuty odstępu** (robots.txt: `Crawl-delay: 120`). Wyników nie publikujemy, trzymamy lokalnie w `wyniki/`.

## Parametry adresu (sprawdzone 29.12.2026)

`https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=<B|S|D>&w=<województwo>&rid=<id>&search_lastname=&search_name=&search_lastname2=&search_name2=&from_date=&to_date=`

- `bdm`: `B` urodzenia, `S` śluby, `D` zgony.
- **`rid` jest inny dla każdego rodzaju aktu w tej samej parafii.** Przy złym `rid` strona po cichu pokazuje urodzenia. Najpewniej przełączać rodzaj zakładkami nad tabelą: ich linki mają właściwy `rid`.
- Opcje (checkboxy): `exac=1` dokładne, `pair=1` para, `parents=1` bez rodziców, `near=1` parafie w promieniu 15 km.
- Daty urodzenia, miejsce przechowywania ksiąg i linki do skanów (FamilySearch, metryki) są w dymkach i ikonach przy wierszu.
- Wiele aktów z lat 1915–1925 jest zindeksowanych dwa razy: z księgi parafialnej i z duplikatu w AP Radom.

| Parafia | woj. | U (B) | M (S) | Z (D) |
|---|---|---|---|---|
| Wierzbica | 07mz | 7936 | 3793 | 7935 |

**Co jest zindeksowane** (strona „Opracowane zasoby”, dymki przy nazwie parafii, 29.12.2026):

| Parafia | U | M | Z |
|---|---|---|---|
| Wierzbica | 1810–14, 1816–40, 1907–26 | 1810–14, 1816–40, 1878–1903, 1914–44 | 1810–14, 1816–40, 1915–48 |

Pusty wynik w latach spoza tych zakresów nic nie znaczy: wtedy trzeba przeglądać skany (metryki, AP Radom, kod 0170d).

## Dziennik wyszukiwań

| Czas | Rodzaj | Parafia | Zapytanie | Wynik | Plik |
|---|---|---|---|---|---|
| 29.12 12:0x | B | Wierzbica | Cielniak 1907–1926 | 8 wierszy (4 akty Jana i Grzegorza) | `wyniki/B-07mz-7936-cielniak-1907-1926.json` |
| 29.12 12:35 | S (zły rid) | Wierzbica | Cielniak 1895–1925, near | strona pokazała urodzenia: zapytanie stracone | — |
| 29.12 12:40 | S | Wierzbica | Klimer 1860–1944, near | 7 wierszy: śluby 1895 (Feliks+Katarzyna Bieniek), 1919 (Jan Cielniak+Stanisława), 1930, 1943; 1893 Karolina Klimer z d. Siwirska | `wyniki/S-07mz-3793-klimer-1860-1944-near.json` |
| 29.12 12:41 | S | Wierzbica | Duralski 1920–1944, near (**za wcześnie, ~45 s**) | 38 wierszy, nic o Stanisławie | `wyniki/S-07mz-3793-duralski-1920-1944-near.json` |
| 29.12 12:41 | skan | metryki | Wierzbica 1895 małżeństwa, 41-45.jpg | odczyt aktu 44/1895 | `../skany/1895-wierzbica-M-44-klimer-bieniek.md` |
| 29.12 12:44 | D | Wierzbica | Cielniak 1900–1948, near | 7 wierszy: zgon Jana 08.04.1938 (akt 16/1938) | `wyniki/D-07mz-7935-cielniak-1900-1948-near.json` |
| 29.12 12:46 | S | Wierzbica | Cielniak 1860–1894, near | 0 wyników | `wyniki/S-07mz-3793-cielniak-1860-1894-near.json` |
| 29.12 12:48 | S | Wierzbica | Wojtala 1860–1903, near | 17 wierszy, wszystkie Iłża, nic trafnego | `wyniki/S-07mz-3793-wojtala-1860-1903-near.json` |
| 29.12 12:50 | B | Wierzbica | Cielniak 1880–1906, near | 0 wyników | `wyniki/B-07mz-7936-cielniak-1880-1906-near.json` |
| 29.12 13:02 | D | Wierzbica | Klimer 1860–1948, near | 6 wierszy: zgon Feliksa 20.12.1935 Szczepanówka (akt 80/1935), dzieci Maryanny Klimer i Balany | `wyniki/D-07mz-7935-klimer-1860-1948-near.json` |
| 29.12 13:04 | B | Wierzbica | Bieniek 1855–1885, near | 12 wierszy spoza Wierzbicy; urodzenia Wierzbicy z tych lat chyba niezindeksowane | `wyniki/B-07mz-7936-bieniek-1855-1885-near.json` |
