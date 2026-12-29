# Skąd bierzemy dane i jak działa nasz backend

Opis dla osoby, która robi własne drzewo rodziny, oraz dla jej Claude Code. Wygląd strony opisuje osobny plik `FRONT.md`. Osoby występujące w przykładach są fikcyjne.

**Dla Claude Code:** potraktuj ten dokument jako wzór architektury, a nie listę zadań do bezrefleksyjnego wykonania. Zanim cokolwiek zbudujesz, zapytaj właściciela projektu, od kogo zaczyna drzewo i jakie ma dokumenty. Zasady korzystania z serwisów obowiązują od pierwszego zapytania.

## Całość w skrócie

```text
Geneteka ──► przeglądarka sterowana przez użytkownika ──► odpowiedzi JSON / dane
       └──► opcjonalny tryb API, tylko jeśli jest dozwolony ─┘
Metryki, Skanoteka ──► skany JPG na dysku ────────────────┐
                                                         ├──► zbuduj.sh ──► Postgres ──► Next.js
Rodzina (opowieści, groby) ──► pliki SQL ────────────────┘
```

1. **Źródłem prawdy są pliki, a nie baza.** Bazę można skasować i odbudować jednym poleceniem.
2. **Każdy fakt ma dowód i stopień pewności.** Zawsze wiadomo, skąd pochodzi informacja.
3. **Nie pobieramy tych samych danych bez potrzeby.** Surowe odpowiedzi i skany zostają na dysku.
4. **Każdy użytkownik może uruchomić własną sesję przeglądarkową.** Dostęp nie jest przypisany do jednego właściciela klucza API ani do jednego konta aplikacji. Każda osoba korzysta z serwisu w ramach własnego dostępu i zgodnie z zasadami serwisu.

## Skąd są dane

| Źródło                                | Co daje                                                     | Sposób pozyskiwania                                                                                       |
| ------------------------------------- | ----------------------------------------------------------- | --------------------------------------------------------------------------------------------------------- |
| Geneteka (`geneteka.genealodzy.pl`)   | indeksy urodzeń, ślubów i zgonów, często z linkiem do skanu | domyślnie zwykła przeglądarka sterowana przez Playwright; API tylko wtedy, gdy jego użycie jest dozwolone |
| Metryki i Skanoteka (`genealodzy.pl`) | zdjęcia ksiąg                                               | przeglądarka lub skrypt zgodny z zasadami serwisu i `robots.txt`                                          |
| `archive.org`                         | dawna prasa z wyszukiwaniem w tekście                       | oficjalne API lub strona, z uwzględnieniem limitów usługi                                                 |
| Nominatim (OpenStreetMap)             | położenie wsi na mapie                                      | pojedyncze zapytania zgodne z polityką użycia                                                             |
| Rodzina                               | opowieści, groby, dokumenty z domowego archiwum             | wpis ręczny z oznaczeniem „rodzina”                                                                       |

Niektóre serwisy ograniczają automatyczne pobieranie lub wymagają logowania. W takim przypadku użytkownik otwiera stronę w swojej przeglądarce, wykonuje czynności dostępne dla niego i może zapisać do projektu dozwolone wyniki, np. notatkę, zrzut ekranu lub pobrany dokument. Nie wolno obchodzić logowania, CAPTCHA, blokad ani ograniczeń dostępu. Jeżeli w tych serwisach nic nie znajdziesz, możesz spróbować sam znaleźć inne serwisy gdzie mogą być takie dane. Niektóre rodziny mieszkały poza granicami Polski.

## Zasady wobec serwisów

1. **Sprawdź zasady przed automatyzacją.** Każdy użytkownik odpowiada za korzystanie z serwisu zgodnie z jego regulaminem, polityką prywatności, `robots.txt` i limitami. Zgoda udzielona jednemu projektowi nie oznacza automatycznie zgody dla innych projektów.
2. **Nie podszywaj się pod użytkownika ani przeglądarkę.** Automatyzacja ma sterować prawdziwą sesją przeglądarkową i wykonywać zwykłe czynności dostępne w interfejsie. Nie należy fałszować nagłówków, fingerprintu, ciasteczek ani tożsamości w celu obejścia zabezpieczeń.
3. **Odmowa oznacza stop.** Po odpowiedzi 403 lub 429, komunikacie o blokadzie albo żądaniu CAPTCHA automatyzacja zatrzymuje się. Nie ponawia agresywnie prób i nie obchodzi blokady.
4. **Wspólny limit dla wspólnego projektu.** Jeśli wiele osób korzysta z jednej instancji aplikacji, wszystkie zadania muszą przechodzić przez wspólną kolejkę i limiter. Nie uruchamiamy równoległych sesji tylko po to, by zwiększyć liczbę zapytań.
5. **Osobne sesje użytkowników.** Gdy każdy użytkownik uruchamia aplikację lokalnie, może mieć własny profil przeglądarki i własną kolejkę. Nadal obowiązują limity serwisu; rozdzielenie użytkowników nie daje prawa do ich obchodzenia.
6. **Nie przechowuj cudzych danych logowania.** Profil przeglądarki i sesja powinny należeć do użytkownika. Nie zapisuj haseł w kodzie, repozytorium ani logach.
7. **Dane osób żyjących traktuj szczególnie ostrożnie.** Nie wysyłaj ich do zewnętrznych usług bez podstawy i zgody. Domyślnie nie wyszukujemy osób żyjących.

## Geneteka krok po kroku

### Tryb zalecany: przeglądarka użytkownika

Każdy użytkownik może uruchomić własną sesję przeglądarkową. Aplikacja nie wymaga, aby wszyscy korzystali z jednego klucza API ani z konta właściciela projektu.

Przykładowy przebieg:

1. Użytkownik wybiera rodzaj aktu: urodzenie, ślub albo zgon, parafię, nazwiska i zakres lat.
2. Aplikacja otwiera Genetekę w przeglądarce sterowanej przez Playwright.
3. Wyszukiwanie jest wykonywane przez interfejs strony, tak jak zrobiłby to użytkownik.
4. Aplikacja odczytuje widoczne wyniki i zapisuje je lokalnie wraz z adresem strony, datą pobrania i informacją o trybie pozyskania.
5. Użytkownik może przejrzeć wyniki i zatwierdzić je przed dodaniem do drzewa.

Nie należy automatycznie omijać CAPTCHA, logowania, limitów ani innych mechanizmów kontroli. Jeżeli serwis zablokuje automatyzację lub wymaga działania człowieka, należy zatrzymać automat i poprosić użytkownika o samodzielne wykonanie czynności.

### Tryb API

Geneteka może wykorzystywać żądania sieciowe do pobierania danych, ale nie zakładaj, że endpoint dostępny z przeglądarki jest publicznym API przeznaczonym do dowolnej automatyzacji. Tryb API powinien być wyłączony domyślnie i włączany tylko po sprawdzeniu aktualnych zasad serwisu oraz uzyskaniu wymaganej zgody.

Nie uzależniaj podstawowego działania aplikacji od jednego klucza API ani od zgody przypisanej do jednego użytkownika. Jeżeli tryb API jest niedostępny, użytkownicy nadal mogą korzystać z trybu przeglądarkowego w zakresie dozwolonym przez serwis.

### Parametry spotykane w zapytaniach Geneteki

W niektórych żądaniach używanych przez stronę można spotkać następujące parametry. Ich obecność i znaczenie mogą się zmieniać; nie traktuj ich jako gwarantowanego, stabilnego publicznego API.

| Parametr                           | Znaczenie                                                                   |
| ---------------------------------- | --------------------------------------------------------------------------- |
| `bdm`                              | `B` – urodzenia, `S` – śluby, `D` – zgony                                   |
| `w`                                | województwo, np. `05ld` – łódzkie                                           |
| `rid`                              | identyfikator parafii; znaczenie należy potwierdzić w aktualnym interfejsie |
| `search_lastname`, `search_name`   | nazwisko i imię pierwszej osoby                                             |
| `search_lastname2`, `search_name2` | druga osoba: np. małżonek, a przy urodzeniach lub zgonach matka             |
| `from_date`, `to_date`             | zakres lat                                                                  |
| `pair=1`                           | wyszukiwanie pary nazwisk, jeśli dana funkcja jest obsługiwana              |
| `start`, `length`                  | początek i rozmiar strony wyników                                           |

Strona może przesyłać także parametry tabeli, np. `draw`, `columns[...]` i `order[...]`. Nie buduj na nich krytycznej funkcjonalności bez ponownego sprawdzenia działania aktualnej strony.

Odpowiedź w formacie danych tabelarycznych może zawierać pola takie jak `recordsFiltered` (liczba wyników) i `data` (wiersze). Typowe dane indeksu obejmują:

- **Urodzenia i zgony:** rok, numer aktu, imię, nazwisko, rodziców, parafię, miejscowość i uwagi.
- **Śluby:** rok, numer aktu, dane męża i jego rodziców oraz dane żony i jej rodziców, parafię, miejscowość i uwagi.

W szczegółach wpisu mogą występować odnośniki do skanów, uwagi i identyfikatory wpisów. Jeżeli serwis udostępnia trwały identyfikator, można go zachować jako klucz źródłowy, ale należy sprawdzić, czy rzeczywiście jest stabilny.

### Skrypty i moduły

| Plik / moduł          | Co robi                                                                                                   |
| --------------------- | --------------------------------------------------------------------------------------------------------- |
| `szukaj.py`           | zamienia „parafia, nazwiska, lata” na zadanie wyszukiwania                                                |
| `geneteka_browser.py` | uruchamia sesję przeglądarkową użytkownika i obsługuje wyszukiwanie przez interfejs                       |
| `geneteka_api.py`     | opcjonalny adapter API; działa wyłącznie po świadomym włączeniu i potwierdzeniu, że użycie jest dozwolone |
| `kolejka.py`          | zarządza kolejką, blokadą i limitami                                                                      |
| `indeksy.py pokaz`    | wypisuje zapisane wyniki w czytelnej postaci                                                              |
| `indeksy.py sql`      | zamienia zatwierdzone dane na polecenia `INSERT`                                                          |

Wyniki należy zapisywać lokalnie, np. jako `badania/geneteka/wyniki/<identyfikator>.json`. Rekord powinien zawierać co najmniej: źródło, adres strony, datę pobrania, tryb pozyskania (`browser` lub `api`), parametry wyszukiwania oraz surowe dane, które wolno przechowywać.

Kolejka może być plikiem `kolejka.tsv` albo tabelą w bazie. Zadanie uznaje się za wykonane dopiero wtedy, gdy zapisano poprawny wynik lub jednoznaczny status, np. „brak wyników po poprawnym wyszukiwaniu”. Identyfikator zadania powinien być deterministyczny, np. skrót parametrów wyszukiwania. Blokada procesu zapobiega uruchomieniu dwóch workerów dla tej samej kolejki.

**Ważne:** przy jednej wspólnej instancji aplikacji limiter musi być współdzielony przez wszystkich użytkowników. Nie wolno pozwolić, aby każdy worker uruchamiał własny niezależny limit i w efekcie zwiększał łączną częstotliwość zapytań. W instalacji lokalnej limiter działa osobno dla danej instalacji, ale użytkownik nadal musi przestrzegać zasad serwisu.

### Skąd wiemy, że odpowiedź jest dobra

Wyniki z wyszukiwarki mogą być niepełne, błędne lub nie pasować do zapytania. Dlatego:

- **Kontrola zapytania:** zapisujemy parametry wyszukiwania i sprawdzamy, czy wynik dotyczy właściwej parafii, zakresu lat i nazwiska.
- **Filtrowanie:** wiersz niepasujący do kryteriów trafia do odrzucenia lub ręcznej weryfikacji.
- **Weryfikacja liczby wyników:** sama liczba wyników bez odpowiadających jej rekordów nie oznacza „braku wyników”.
- **Potwierdzenie przez człowieka:** przed użyciem ważnego rekordu w drzewie należy porównać go ze skanem lub innym dokumentem.
- **Ślad pochodzenia:** przechowujemy źródłowy adres, czas pobrania i informację, czy wynik pochodził z przeglądarki, czy z dozwolonego trybu API.

Nie uznawaj zera wyników za dowód, że aktu nie ma, jeżeli wyszukiwanie zakończyło się błędem, stronę zablokowano albo nie udało się odczytać wyników.

### O co pytać najpierw

Przy ograniczonym czasie warto zachować następującą kolejność:

1. **Śluby przodków w linii prostej.** Akt ślubu często podaje rodziców obojga małżonków, co pozwala znaleźć kolejne pokolenie.
2. **Urodzenia dzieci danej pary.** Wiek rodziców może pomóc oszacować ich daty urodzenia.
3. **Zgony.** Późniejsze akty mogą zawierać imiona rodziców i inne informacje.
4. **Rodzeństwo** – na końcu, gdy linia główna jest lepiej udokumentowana.

Nazwiska mogą występować w kilku wariantach pisowni. Rzadkie nazwisko panieńskie bywa lepszym tropem niż popularne nazwisko po mężu.

## Skany

Skrypt do pobierania skanów powinien działać tylko w zakresie dozwolonym przez dany serwis. Przed automatyzacją sprawdza się regulamin, `robots.txt` i limity. Jeśli automatyczne pobieranie jest zabronione, użytkownik otwiera stronę samodzielnie i zapisuje dokument w sposób udostępniony przez serwis.

Po uzyskaniu legalnie dostępnego obrazu Claude może:

1. Obejrzeć całą stronę i znaleźć akt po numerze oraz nazwie miejscowości.
2. Wyciąć sam akt i przeczytać go ponownie w powiększeniu.
3. Zapisać streszczenie po polsku, świadków, chrzestnych i wiek osób. Niepewne słowa oznaczyć wprost.
4. Umieścić wycinek i całą stronę w `app/public/skany/`, jeżeli warunki licencji i serwisu na to pozwalają.

Akty z zaboru rosyjskiego bywają sporządzone po polsku, a w późniejszym okresie po rosyjsku. Mogą zawierać daty według dwóch kalendarzy. Przy przepisywaniu należy zachować datę oryginalną oraz jawnie opisać zastosowaną konwersję; nie zakładać jej bez sprawdzenia.

## Baza

Postgres 17 w Dockerze. W konfiguracji deweloperskiej port jest wystawiony wyłącznie na localhost:

```yaml
services:
  db:
    image: postgres:17
    container_name: drzewo-db
    restart: unless-stopped
    environment:
      POSTGRES_USER: drzewo
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD}
      POSTGRES_DB: drzewo
    ports:
      - "127.0.0.1:5434:5432"
    volumes:
      - drzewo-db:/var/lib/postgresql/data

volumes:
  drzewo-db:
```

Hasła nie powinny być wpisywane na stałe do pliku Compose ani commitowane do repozytorium. Przechowuj je w lokalnym pliku `.env`, który jest wykluczony z Gita.

Najważniejsze tabele, w uproszczeniu:

```sql
create type pewnosc as enum ('pewne','prawdopodobne','niepewne','rodzina','legenda');

create table osoba (
  id text primary key,
  imie text not null,
  nazwisko text,
  nazwisko_rodowe text,
  plec char(1) check (plec in ('K','M')),
  ur_data date,
  ur_rok int,
  ur_okolo boolean not null default false,
  ur_miejsce text,
  zg_data date,
  zg_rok int,
  zg_miejsce text,
  zyje boolean not null default false,
  pewnosc pewnosc not null,
  uwagi text
);

create table rodzic (
  dziecko text not null references osoba on delete cascade,
  rodzic text not null references osoba on delete cascade,
  pewnosc pewnosc not null,
  uzasadnienie text,
  primary key (dziecko, rodzic),
  check (dziecko <> rodzic)
);

create table malzenstwo (
  id serial primary key,
  a text not null references osoba on delete cascade,
  b text not null references osoba on delete cascade,
  data date,
  rok int,
  miejsce text,
  pewnosc pewnosc not null,
  unique (a, b)
);

create table dokument (
  id serial primary key,
  klucz text unique not null,
  rodzaj text not null,
  tytul text not null,
  rok int,
  nr_aktu text,
  parafia text,
  miejscowosc text,
  tresc jsonb not null default '{}',
  tlumaczenie text,
  url text,
  obrazy text[] not null default '{}',
  pobrano timestamptz,
  tryb_pozyskania text
);

create table dowod (
  dokument int not null references dokument on delete cascade,
  osoba text not null references osoba on delete cascade,
  rola text not null,
  pewnosc pewnosc not null,
  uzasadnienie text not null,
  primary key (dokument, osoba, rola)
);

create table pytanie (
  id serial primary key,
  osoba text references osoba on delete set null,
  tresc text not null,
  jak_sprawdzic text,
  status text not null default 'otwarte'
    check (status in ('otwarte','rozwiazane','odrzucone')),
  wynik text
);
```

Można później dodać miejsca z położeniem na mapie, historię zamieszkania i ciekawostki.

### Stopnie pewności

| Stopień         | Kiedy                                                          |
| --------------- | -------------------------------------------------------------- |
| `pewne`         | dokument potwierdza informację i wiadomo, że dotyczy tej osoby |
| `prawdopodobne` | większość danych się zgadza, ale brakuje jednego potwierdzenia |
| `niepewne`      | dobry trop bez wystarczającego potwierdzenia                   |
| `rodzina`       | opowieść rodzinna bez dokumentu                                |
| `legenda`       | dawne podanie, przechowywane jako ciekawostka                  |

**Samo nazwisko nie wystarcza, żeby dołączyć kogoś do drzewa.** Potrzebne są co najmniej dwie dodatkowe zgodności, np. wieś, imię ojca, małżonek lub wiek. Wiek w starych aktach bywa szacunkowy i może różnić się o wiele lat.

### Przebudowa

Każda porcja odkryć to kolejny numerowany plik, np. `db/12_slub_nowakow.sql`:

```sql
insert into osoba
  (id,imie,nazwisko,nazwisko_rodowe,plec,ur_rok,ur_okolo,pewnosc,uwagi)
values
  ('jan-now','Jan','Nowak',null,'M',1850,true,'prawdopodobne',
   'Rok urodzenia wyliczony z wieku w dniu ślubu.'),
  ('anna-now','Anna','Nowak','Kowalska','K',1853,true,'prawdopodobne',null);

insert into malzenstwo (a,b,data,rok,miejsce,pewnosc)
values ('jan-now','anna-now','1875-02-07',1875,'Przykładów','pewne');

insert into dokument
  (klucz,rodzaj,tytul,rok,nr_aktu,parafia,tresc,tlumaczenie,obrazy,pobrano,tryb_pozyskania)
values
  ('skan:przykladow:1875:M:3','akt ślubu',
   'Akt ślubu: Jan Nowak i Anna Kowalska',1875,'3','Przykładów',
   '{"świadkowie":"Piotr Zieliński, 40 lat"}',
   'Ślub wzięli Jan Nowak, 25 lat, i Anna Kowalska, 22 lata.',
   '{/skany/przykladow_1875_M_3.jpg}','2026-01-10 12:00','manual');

insert into dowod
select d.id, v.osoba, v.rola, 'pewne'::pewnosc,
       'Zgadza się wieś, wiek i imiona rodziców.'
from (values ('jan-now','pan młody'),('anna-now','panna młoda')) v(osoba,rola)
join dokument d on d.klucz = 'skan:przykladow:1875:M:3';

-- Kontrola: literówka w kluczu zatrzyma całą budowę.
do $$ begin
  if (select count(*) from dowod w
      join dokument d on d.id = w.dokument
      where d.klucz = 'skan:przykladow:1875:M:3') <> 2
  then raise exception 'plik 12: brakuje dowodów'; end if;
end $$;
```

`db/zbuduj.sh` składa pliki i wykonuje je w jednej transakcji. Przed przebudową należy wykonać kopię zapasową bazy:

```sh
#!/bin/sh
set -eu
cd "$(dirname "$0")/.."

T=$(mktemp)
trap 'rm -f "$T"' EXIT

{
  echo 'drop schema public cascade; create schema public;'
  cat db/schema.sql
  python3 badania/indeksy.py sql
  cat db/[0-9]*.sql
} > "$T"

docker exec -i drzewo-db \
  psql -U drzewo -d drzewo -v ON_ERROR_STOP=1 -q -1 < "$T"
```

Jeżeli import zawiera szerokie wyszukiwania, mogą pojawić się osoby niezwiązane z drzewem. Nie usuwaj ich bezwarunkowo na podstawie samego źródła. Najpierw oznacz rekordy jako niepowiązane albo przenieś je do osobnego zbioru; usuwanie powinno być jawne i odwracalne. Surowe dane źródłowe zachowuj zgodnie z zasadami serwisu.

## Backend strony

Osobnego serwera API nie ma. Strony Next.js działają na serwerze i pytają Postgresa przez paczkę `pg`:

```ts
import { Pool } from "pg";

const g = globalThis as unknown as { pool?: Pool };
const pool = (g.pool ??= new Pool({
  connectionString: process.env.DATABASE_URL,
}));

export async function q<T>(sql: string, params: unknown[] = []): Promise<T[]> {
  return (await pool.query(sql, params)).rows as T[];
}
```

- `DATABASE_URL` jest w `app/.env.local`, poza Gitem, np. `postgresql://drzewo:HASLO@127.0.0.1:5434/drzewo`.
- Strona publiczna powinna tylko czytać. Zmiany danych wykonuje się przez kontrolowane operacje administracyjne lub pliki SQL.
- Wartości od użytkownika przekazuj jako parametry (`$1`, `$2`), nigdy przez wklejanie do tekstu zapytania.
- Daty można zwracać jako tekst, np. `to_char(ur_data,'DD.MM.YYYY')`, aby uniknąć przesunięć dnia wynikających ze stref czasowych.
- Aplikacja z danymi osób żyjących nie powinna być wystawiana do internetu bez logowania, kontroli dostępu, ochrony przed nadużyciami i przeglądu bezpieczeństwa.
- Nie udostępniaj publicznie portu Postgresa. Dostęp do bazy powinien być ograniczony do serwera aplikacji.

### Wielu użytkowników i sesje przeglądarkowe

Jeżeli z aplikacji korzysta wiele osób, rozdziel dane i sesje:

- Każdy użytkownik ma własny profil przeglądarki i własną sesję. Nie współdziel plików cookies ani zapisanych haseł.
- Wspólna aplikacja przechowuje zadania w bazie i przypisuje je do użytkownika.
- Worker uruchamiający Playwright korzysta z profilu przypisanego do danego użytkownika.
- Wyniki mają właściciela, źródło i historię importu.
- Wspólny limiter chroni serwis przed nadmierną liczbą zapytań, niezależnie od liczby użytkowników.
- Użytkownik może wylogować sesję i usunąć zapisany profil. Sekrety i ciasteczka nie trafiają do logów ani repozytorium.

Przeglądarka sterowana przez Playwright nie oznacza obchodzenia ograniczeń serwisu. Jeżeli serwis nie pozwala na automatyzację, należy ograniczyć się do ręcznego użycia strony przez użytkownika.

## Co sprawdzamy po każdej zmianie

- Czy baza zbudowała się poprawnie i czy liczba osób oraz dokumentów zmieniła się zgodnie z oczekiwaniami.
- Czy rodzic jest starszy od dziecka w realistycznym zakresie i czy nikt nie zmarł przed urodzeniem.
- Czy rekordy mają źródło, uzasadnienie i odpowiedni stopień pewności.
- Czy nie powstały duplikaty osób, dokumentów ani małżeństw.
- Czy każda strona otwiera się bez błędów w konsoli, w Chrome i Firefoksie, na komputerze i telefonie.
- Czy testy Playwright sprawdzają interfejs, ale nie obchodzą mechanizmów zabezpieczających zewnętrzne serwisy.
- Czy użytkownicy nie widzą danych ani sesji przeglądarkowych innych osób.
- Czy limiter działa wspólnie dla wszystkich workerów danej instalacji.

## Od czego zacząć u siebie

1. Spisać to, co wie rodzina: imiona, daty, wsie, nazwiska panieńskie i zdjęcia nagrobków. Wszystko oznaczyć jako `rodzina`.
2. Postawić bazę i `zbuduj.sh`, a następnie wpisać pierwsze osoby.
3. Zdobyć jeden mocny dokument, najlepiej akt ślubu dziadków lub pradziadków. Nowszych aktów szukać w urzędzie stanu cywilnego, starszych w archiwach.
4. Sprawdzić zasady Geneteki i innych serwisów. Zacząć od ręcznego korzystania z przeglądarki; automatyzację włączyć wyłącznie w dozwolonym zakresie.
5. Skonfigurować tryb przeglądarkowy tak, aby każdy użytkownik miał własną sesję. Tryb API pozostawić wyłączony, dopóki jego użycie nie zostanie potwierdzone jako dozwolone.
6. Dodać kolejkę, limiter i kontrolę poprawności wyników. Najpierw wyszukiwać śluby w linii prostej.
7. Prowadzić plik `HANDOFF.md`: co zrobione, co jest w kolejce i jakie są tropy. Dzięki temu kolejna rozmowa z Claude może zacząć od miejsca, w którym skończyła poprzednia.
