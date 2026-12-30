<div align="center">

# 🌳 Nasza rodzina

**Drzewo genealogiczne Kucharskich, Sikorów, Szlezyngierów, Cielniaków i Tukalskich-Nielubowiczów, odtworzone z ksiąg parafialnych, archiwów i dawnej prasy.**

Każdy fakt ma swój dokument, a każdy dokument ma stopień pewności.

### [👉 Zobacz stronę: family-tree-map.vercel.app](https://family-tree-map.vercel.app)

![Najstarszy rok urodzenia](https://img.shields.io/badge/najstarszy_przodek-ok._1704-b5651d)
![Osoby](https://img.shields.io/badge/osoby-110-2e7d32)
![Dokumenty](https://img.shields.io/badge/dokumenty-132-1565c0)
![Skany w repo](https://img.shields.io/badge/skany_w_repo-20_akt%C3%B3w-6a1b9a)
![Next.js](https://img.shields.io/badge/Next.js-16-000000?logo=nextdotjs)
![Vercel](https://img.shields.io/badge/Vercel-online-000000?logo=vercel)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-17-336791?logo=postgresql&logoColor=white)

<img src="docs/wedrowki.jpg" alt="Zakładka Wędrówki: mapa przeprowadzek przodków" width="760">

</div>

---

## Co tu jest

To nie jest zwykły eksport z programu genealogicznego. To **baza badań**: każda osoba, każde małżeństwo i każde pokrewieństwo stoi na dowodach, a przy każdym dowodzie zapisano, *dlaczego* uznajemy, że dokument mówi właśnie o tej osobie.

- **110 osób** w pięciu rodach, najstarsza urodzona około 1704 roku
- **132 dokumenty**: akty urodzeń, ślubów i zgonów, indeksy, wzmianki w prasie, herbarze, spisy represjonowanych
- **392 dowody**, każdy z uzasadnieniem i pewnością
- **27 parafii** od Radomszczyzny po Polesie
- **20 najważniejszych aktów** w postaci skanów, trzymanych w repozytorium

## Zakładki

| | Zakładka | Co pokazuje |
|---|---|---|
| 🌳 | **Drzewo** | przodków wybranej osoby, pokolenie po pokoleniu, w kolorach rodów |
| 👪 | **Cała rodzina** | jedną planszę z wszystkimi osobami i małżeństwami, z ograniczoną liczbą skrzyżowań linii |
| 📍 | **Gdzie żyli** | mapę miejsc urodzeń, ślubów i zgonów |
| 🧭 | **Wędrówki** | strzałki przeprowadzek przodków w linii prostej, z rokiem pierwszego śladu i najdłuższą drogą każdego rodu |
| 💡 | **Ciekawostki** | historie wyczytane z dokumentów, np. ślub w kaplicy Maltańskiej w Petersburgu, śmierć w pociągu pod Łukowem albo szwagrów z Młodyń |
| 📜 | **Dokumenty** | katalog wszystkich źródeł z wyszukiwarką, filtrami i miniaturami skanów |
| ❓ | **Zagadki** | otwarte pytania badawcze z podpowiedzią, gdzie szukać odpowiedzi |

<p align="center">
  <img src="docs/dokumenty.jpg" alt="Katalog dokumentów z miniaturami skanów" width="49%">
  <img src="docs/osoba.jpg" alt="Strona osoby" width="49%">
</p>

## Jak to działa

```text
księgi parafialne, indeksy,       badania/         db/NN_*.sql       Postgres 17      Next.js 16
prasa, herbarze, archiwa   ──►   notatki, skany ──►  porcje danych ──►  (Docker)   ──►  strona www
                                 i dzienniki        z dowodami
```

1. **Poszukiwania.** Każde zapytanie do serwisu jest zapisane w dzienniku w `badania/<źródło>/`. Każdy odczytany skan ma notatkę w `badania/skany/` z transkrypcją i tłumaczeniem z łaciny lub rosyjskiego.
2. **Porcje danych.** Wyniki trafiają do kolejnych plików `db/NN_*.sql`. Jedna porcja to jeden temat, na przykład `57_mateusz_wojtal_zgon.sql`. Porcje zawierają kontrole, które zatrzymują budowę przy błędzie.
3. **Budowa bazy.** `npm run db:build` robi kopię zapasową, stawia schemat od zera, wgrywa wszystkie porcje po kolei i sprawdza spójność, np. czy rodzic jest starszy od dziecka.
4. **Strona.** Next.js (App Router, komponenty serwerowe) czyta bazę bezpośrednio. Mapy rysuje Leaflet.

### Model danych

| Tabela | Co trzyma |
|---|---|
| `osoba` | imiona, daty i miejsca z flagą „około” i „niepewne”, ród, pewność |
| `dokument` | źródło: rodzaj, parafia, nr aktu, treść w JSON, tłumaczenie, adres, **skany** |
| `dowod` | powiązanie dokument ↔ osoba: rola, pewność, **uzasadnienie** |
| `rodzic`, `malzenstwo` | relacje, każda z pewnością i uzasadnieniem |
| `pytanie` | otwarte zagadki z planem, jak je rozwiązać |
| `ciekawostka`, `miejsce`, `parafia` | historie, współrzędne miejsc, parafie |

### Stopnie pewności

`pewne` (akt odczytany ze skanu) → `prawdopodobne` (zgadza się kilka szczegółów) → `niepewne` (trop do sprawdzenia) → `rodzina` (przekaz rodzinny, czeka na dokument).

**Samo nazwisko nie wystarcza.** Osobę z dokumentu łączymy z kimś w drzewie dopiero wtedy, gdy zgadzają się co najmniej dwa inne szczegóły, np. miejscowość, imiona rodziców albo wiek.

## Źródła

| Serwis | Do czego |
|---|---|
| [szukajwarchiwach.gov.pl](https://www.szukajwarchiwach.gov.pl) | skany ksiąg z Archiwum Państwowego w Radomiu |
| [metryki.genealodzy.pl](https://metryki.genealodzy.pl) | Skanoteka PTG: skany ksiąg parafialnych |
| [geneteka.genealodzy.pl](https://geneteka.genealodzy.pl) | indeksy urodzeń, ślubów i zgonów |
| [FamilySearch](https://www.familysearch.org) | księgi z Polesia i Kresów (tylko przeglądanie) |
| [polona.pl](https://polona.pl) | dawna prasa, herbarze, księgi hipoteczne |
| [GenBaza](https://genbaza.pl) | skany z archiwów wschodnich |

Skany w [`public/skany/`](public/skany) pochodzą z zasobów **Archiwum Państwowego w Radomiu** (przez szukajwarchiwach.gov.pl) i **Skanoteki Polskiego Towarzystwa Genealogicznego**. Pod każdym skanem na stronie jest podpis źródła.

## Zasady pracy

Projekt jest prowadzony z szacunkiem dla serwisów, z których korzysta:

- **przerwy między zapytaniami**: Geneteka co najmniej 120 s, Metryki i Polona co najmniej 60 s; pilnuje tego `node badania/czekaj.mjs <serwis>`
- **żadnego obchodzenia zabezpieczeń**: logowanie i CAPTCHA zostają dla człowieka, blokada albo błąd 429 kończy pracę
- **żadnego masowego pobierania**: z FamilySearch i PTG nic się nie ściąga hurtem, a 20 skanów w repo pobrano pojedynczo, co 60 s, za zgodą właściciela projektu
- **osoby żyjące** nie są wyszukiwane w żadnym zewnętrznym serwisie
- **uczciwy podpis** klienta (`drzewo-genealogia/1.0`), bez podszywania się pod przeglądarkę

Szczegóły dla każdego serwisu są w [`badania/zasady.md`](badania/zasady.md).

## Uruchomienie

Potrzebne są Docker i Node 24.

```bash
cp .env.example .env          # ustaw własne hasło do bazy
npm install
npm run db:up                 # Postgres 17 na 127.0.0.1:5434
npm run db:build              # schemat + wszystkie porcje + kontrole
npm run dev                   # http://localhost:3010
```

### Wersja online

Strona działa na **Vercelu**, a dane czyta z darmowej bazy **Neon** (Postgres, Frankfurt). Lokalna baza w Dockerze zostaje miejscem pracy, a Neon jest jej kopią:

```bash
npm run db:build              # przebuduj lokalnie i sprawdź
npm run db:neon               # wyślij gotową bazę do Neona (adres: NEON_DATABASE_URL w .env)
vercel deploy --prod          # albo po prostu git push, gdy repo jest podpięte do Vercela
```

Na Vercel trafia tylko to, czego potrzebuje strona (zob. `.vercelignore`). Notatki z `badania/skany/` są dołączane, bo strona dokumentu pokazuje pełny odczyt aktu.

## Struktura repozytorium

```text
app/            strony (Drzewo, Cała rodzina, Gdzie żyli, Wędrówki, Ciekawostki, Dokumenty, Zagadki)
components/     plansze drzewa, mapy Leaflet, galeria skanów
lib/            dostęp do bazy, układ drzewa, wyliczanie wędrówek
db/             schema.sql + porcje danych NN_*.sql + skrypt budowy
badania/        dzienniki zapytań, notatki ze skanów, tłumaczenia, zasady serwisów
public/skany/   skany 20 najważniejszych aktów
```

## Co dalej

Otwarte zagadki są w zakładce **Zagadki** i w tabeli `pytanie`. Najbliższe tematy:

- zgon Agnieszki Lipiec z Młodyń (między 1811 a 1821)
- ślub Kucharskiego z Kominkówną w Radomiu
- linia Sikorów sprzed 1900 roku

---

<div align="center">
<sub>Zbudowane z pomocą <a href="https://claude.com/claude-code">Claude Code</a> · dane genealogiczne zebrane z publicznych zasobów archiwalnych</sub>
</div>
