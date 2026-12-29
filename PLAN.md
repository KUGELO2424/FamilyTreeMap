# Plan pracy: drzewo rodziny Kucharskich

Cel pierwszy: w każdej linii dojść do osób urodzonych przed 1900 rokiem.
Architektura według `Skad_bierzemy_dane_i_backend_poprawiony.md`, wygląd według `FRONT.md`.

## Co już wiemy (z `drzewo.txt`)

Pięć linii do przodków sprzed 1900 roku. Oceniłem, jak dobrym tropem jest każda z nich:

| Linia | Najstarsi znani | Miejsca | Trop |
|---|---|---|---|
| **Szlezyngier / Budzyńska** | Karol Szlezyngier + Józefa Budzyńska → Jerzy | Garbatka (?) | **mocny**: rzadkie nazwisko (od Schlesinger), może parafia ewangelicka |
| **Cielniak / Klimer** | Stanisława Klimer (1. v. Cielniak, 2. v. Duralska) → Stanisława, ur. 15.05.1925 | Wierzbica | **mocny**: znamy datę i parafię, Klimer to rzadkie nazwisko |
| **Tukalski-Nielubowicz** | Hieronim + Maria (rodzice Marii: Stefan i Jadwiga) → Seweryn, ur. 1946 | Koszalin | **średni**: Koszalin w 1946 to prawie na pewno przesiedleńcy, rodzina pewnie z Kresów. Ród szlachecki, więc herbarze mogą dać więcej niż metryki |
| **Kucharski** | Józef + Marianna → Ryszard, ur. 1942 | Radom (?) | **słaby**: popularne nazwisko, nie znamy nazwiska panieńskiego Marianny |
| **Sikora** | Stanisław + Stanisława → Halina, ur. 1944 | Radom (?) | **słaby**: popularne nazwisko, brak dat i miejsc |

Ważne ograniczenia prawne:
- Akty urodzeń młodsze niż 100 lat oraz akty ślubów i zgonów młodsze niż 80 lat leżą w USC i nie ma ich w internecie. Dla linii Kucharski i Sikora pierwszym krokiem są odpisy zupełne z USC (np. akt urodzenia Ryszarda z 1942 i Haliny z 1944 podaje wiek rodziców i nazwisko panieńskie matki). Jako zstępny możesz je zamówić sam.
- Osób żyjących nie wyszukuję w zewnętrznych serwisach. Ich dane zostają w lokalnej bazie z oznaczeniem `zyje = true`.

## Środowisko (sprawdzone)

- Docker 27 działa, Node 24, npm 11, git są.
- **Pythona nie ma**, więc skrypty z dokumentu (`szukaj.py`, `indeksy.py`, `kolejka.py`) piszę w TypeScripcie (Node + `tsx`), a `zbuduj.sh` jako skrypt Node lub PowerShell.
- Do przeglądania stron służy przeglądarka wbudowana w aplikację Claude (to ten sam pomysł co Playwright w dokumencie: prawdziwa sesja, którą widzisz i możesz przejąć).

## Fazy

### Faza 0. Fundament (~1 sesja)
1. `git init`, struktura katalogów: `db/`, `badania/<źródło>/`, `skany/`, `app/`, `HANDOFF.md`.
2. `docker-compose.yml` z Postgres 17 na `127.0.0.1:5434`, hasło w `.env` poza Gitem.
3. `db/schema.sql` według dokumentu. Dodaję od razu tabele `miejsce` (z położeniem na mapę) i `ciekawostka`.
4. Skrypt budowania: kasuje schemat, wykonuje `schema.sql` i `db/NN_*.sql` w jednej transakcji, a potem uruchamia kontrole (rodzic starszy od dziecka, brak duplikatów, każdy dowód ma uzasadnienie).
5. `db/01_rodzina.sql`: wszystko z `drzewo.txt` z pewnością `rodzina`, wraz z pytaniami do tabeli `pytanie` („Nazwisko panieńskie Marianny Kucharskiej?”, „Rodzice Hieronima?”…).

### Faza 1. Rozpoznanie źródeł (przed pierwszym zapytaniem)
1. Przeczytać regulaminy i `robots.txt`: Geneteka, Metryki/Skanoteka, szukajwarchiwach.gov.pl, FamilySearch, epaveldas.lt (Litwa). Zapisać w `badania/zasady.md`, co wolno automatyzować, a co tylko ręcznie.
2. Mapa parafii: Wierzbica, Garbatka (i parafie, z których ją wydzielono), parafie Radomia, Kozienice, ewangelicka parafia w Radomiu. Dla każdej: jakie lata indeksuje Geneteka, czy są skany i w którym Archiwum Państwowym leżą księgi (najpewniej AP Radom).

### Faza 2. Rój badawczy
Każda linia z tabeli dostaje własnego agenta badawczego, a koordynator (ja) scala wyniki, pilnuje reguły „samo nazwisko nie wystarcza” i pisze pliki SQL.
- Agenci pracują równolegle tylko tam, gdzie to bezpieczne: wyszukiwarki internetowe, herbarze (Polona, biblioteki cyfrowe), inwentarze archiwów, wyszukiwarki grobów, dawna prasa.
- **Aktualizacja po Fazie 1:** zasady Geneteki, Metryk i FamilySearch (`badania/zasady.md`) nie pozwalają na masowe pobieranie, a Geneteka ma w robots.txt `Crawl-delay: 120`. Zamiast automatu z kolejką: **pojedyncze, ręczne wyszukiwania** w przeglądarce, z wynikami zapisanymi lokalnie.
- **Geneteka i inne serwisy z limitami idą przez jedną wspólną kolejkę z limiterem**, nie równolegle. Zgodnie z dokumentem rój nie może zwiększać liczby zapytań. Blokada, CAPTCHA, 403 lub 429 oznaczają stop i prośbę do Ciebie.
- Kolejność według dokumentu: najpierw śluby w linii prostej, potem urodzenia dzieci, potem zgony, rodzeństwo na końcu.
- Kolejność linii: Cielniak/Klimer i Szlezyngier/Budzyńska (najmocniejsze tropy), potem Tukalski-Nielubowicz, na końcu Kucharski i Sikora (kiedy przyjdą odpisy z USC).

### Faza 3. Skany i tłumaczenia
Dla każdego legalnie dostępnego skanu: znaleźć akt, wyciąć go, przeczytać, przetłumaczyć (polski, łacina, rosyjski po 1868 roku), wypisać świadków, chrzestnych i wiek osób, a niepewne słowa oznaczyć wprost. Przy datach z zaboru rosyjskiego zapisać obie daty (kalendarz juliański i gregoriański). Każdy dokument trafia do tabeli `dokument` i do `dowod` z uzasadnieniem.

### Faza 4. Aplikacja Next.js (równolegle z fazą 2, kiedy baza ma już dane)
Według `FRONT.md`: jeden plik CSS, krój Nunito, bez Tailwinda.
Kolejność stron: **Drzewo** i **strona osoby** → **Dokumenty** (skan i tłumaczenie) → **Zagadki** (tabela `pytanie`) → **Cała rodzina** (plansza) → **Gdzie żyli** (Leaflet) → **Ciekawostki**.
Cztery kolory rodów: Kucharski, Sikora, Szlezyngier/Cielniak, Tukalski-Nielubowicz.

### Faza 5. Kontrola po każdej porcji
Lista z dokumentu: czy baza się buduje, czy daty są sensowne, czy są duplikaty, czy każdy fakt ma źródło, czy strony działają w Chrome i Firefoksie oraz na telefonie. Na koniec każdej sesji aktualizacja `HANDOFF.md`.

## Odpowiedzi właściciela (29.12.2026)

1. Żyją Halina, Lidia i Seweryn. Ryszard i pokolenia starsze nie żyją.
2. „Hieromin” to Hieronim, a „Serweryn” to Seweryn (literówki).
3. Domowe dokumenty, zdjęcia i groby: na razie brak, wrócimy do tego później.
4. Odpisy z USC: na razie nie. Linie Kucharski i Sikora czekają, chyba że coś wyjdzie z indeksów.
5. Repozytorium w tym folderze. Faza 0 zrobiona, szczegóły w `HANDOFF.md`.

Nadal otwarte: rozmowa z Haliną, Lidią i Sewerynem to najszybsza droga do nazwisk panieńskich i wsi pochodzenia (lista pytań w tabeli `pytanie`).
