# Zasady korzystania z serwisów genealogicznych

Data sprawdzenia: **29.12.2026**.
Zakres: regulaminy, strony informacyjne, robots.txt. Nie wyszukiwaliśmy żadnych osób ani nazwisk.
Ten raport to streszczenie zwykłymi słowami, a nie porada prawna.

## Tabela zbiorcza

| Serwis | Logowanie? | Automatyzacja dozwolona? | Limity | Licencja danych / skanów | Nasz tryb |
|---|---|---|---|---|---|
| Geneteka (PTG) | Nie | **Niejasne.** Masowe pobieranie: **nie** | robots.txt: `Crawl-delay: 120` s. Regulamin limitów nie podaje. Brak API | Baza chroniona ustawą o ochronie baz danych. Darmowe użycie do celów hobbystycznych wolno. Nie wolno kopiować znacznej części bazy ani publikować jej części na innej stronie | **Ręcznie przez przeglądarkę** |
| Metryki / Skanoteka (PTG) | Nie | **Niejasne.** Masowe pobieranie: **nie** | robots.txt: `Crawl-delay: 60` s. Brak API | Te same zasady PTG co Geneteka. O licencji pojedynczych skanów regulamin milczy | **Ręcznie przez przeglądarkę** |
| szukajwarchiwach.gov.pl (NAC) | Nie | **Niejasne.** Regulaminu i robots.txt nie udało się sprawdzić (ochrona antybotowa) | Nie udało się sprawdzić | Kopie wolno używać „w dowolny sposób”, także pobierać, chyba że opis mówi inaczej. Zalecane podanie źródła | **Ręcznie przez przeglądarkę** |
| FamilySearch | Tak, dla wielu obrazów i części funkcji | **Nie.** Masowe pobieranie zakazane bez pisemnej zgody. API tylko dla zatwierdzonych firm i organizacji | Brak publicznych liczb | Tylko do osobistego, niekomercyjnego użytku. Nie wolno publikować na innej stronie. Część obrazów tylko w ośrodkach FamilySearch | **Ręcznie przez przeglądarkę** |
| epaveldas.lt (Litwa, w tym metryki LVIA) | Nie do przeglądania. Konto do funkcji dodatkowych | **Niejasne.** Regulamin milczy. Brak pliku robots.txt | Brak informacji | Licencja przy każdym obiekcie (Creative Commons lub Rights Statements). Obiekty bez praw autorskich: wolno z podaniem źródła epaveldas.lt | **Ręcznie przez przeglądarkę** |
| NIAB (Białoruś) | Brak metryk online w samym archiwum | Nie dotyczy | Nie dotyczy | Kopie płatne, na pisemne zamówienie | **Ręcznie (korespondencja)** |
| archive.org | Nie do czytania. Konto do wysyłania i niektórych zbiorów | **Tak**, według zasad dla botów | Brak liczb. Trzeba szanować 429 i `Retry-After`. Przykład: 4 wątki, 1 s przerwy | Licencja zależy od pozycji. Odpowiedzialność za prawa autorskie leży na użytkowniku | **API** |
| Nominatim (OSM) | Nie | **Tak**, ale z ostrymi limitami | Maks. **1 zapytanie/s**. Skrypty cykliczne lub dłuższe niż 1 dzień: **4 zapytania/min**. Własny User-Agent. Wyniki trzeba cache’ować | Dane OSM na licencji ODbL. Wymagana atrybucja | **Skrypt z limitem** (API) |
| Polona (BN) | Nie, do przeglądania i pobierania | **Niejasne.** Regulamin zakazuje tylko zakłócania pracy systemu. Brak pliku robots.txt. Jest IIIF | Brak liczb | Domena publiczna: wolno wszystko, także komercyjnie, z podaniem autora i tytułu | **Ręcznie**. Pojedyncze manifesty IIIF skryptem z limitem |
| GenBaza (genbaza.pl, metryki.genbaza.pl; Fundacja Cyfrowa Genealogia) | Nie do oglądania skanów (dzienny limit bez konta). Konto do pobierania w pełnej rozdzielczości i części katalogów | **Czytanie wolno, także agentom AI, w tempie człowieka** (§ 7). Zakaz: masowego, seryjnego, automatycznego pobierania; obchodzenia zabezpieczeń i limitów; eksploracji danych i trenowania modeli | Limity techniczne serwisu, dzienny limit skanów bez logowania. robots.txt przekierowuje na stronę główną. Przyjmujemy 60 s przerwy (`czekaj.mjs genbaza`) | Pojedyncze skany i indeksy do poszukiwań genealogicznych wolno oglądać, zapisywać i publikować z podaniem źródła GenBaza (§ 6 ust. 4). Baza danych chroniona | **Tylko właściciel, ręcznie**: stopka stron prosi agentów o przerwanie pracy. Claude odczytuje zapisane przez właściciela obrazy aktów |
| FBC (fbc.pionier.net.pl) | Nie udało się sprawdzić | **Nie udało się sprawdzić** (strona weryfikacji przeglądarki) | Nie udało się sprawdzić | Nie udało się sprawdzić | **Ręcznie przez przeglądarkę** |
| grobonet.com | Wyszukiwanie bez logowania. Część usług płatna | **Niejasne.** Regulamin milczy. robots.txt niczego nie blokuje | Brak informacji | Dane wolno używać tylko do informacji o pochowanych i miejscu pochówku | **Ręcznie przez przeglądarkę** |
| Cmentarze w Radomiu (Firlej, Limanowskiego) | — | Nie znaleziono oficjalnej wyszukiwarki | — | — | **Ręcznie / kontakt z zarządcą** |

---

## 1. Geneteka (geneteka.genealodzy.pl) i PTG (genealodzy.pl)

**Główne źródło zasad:** sekcja „Zasady korzystania z bazodanowych serwisów PTG” na stronie [O Genetece](https://geneteka.genealodzy.pl/ogenetece.php). Bez daty i bez numeru wersji.
Dodatkowo: [Regulamin portalu i forum genealodzy.pl](https://genealodzy.pl/ptg-op-regulamin.phtml) (przyjęty 28.10.2014, ostatnia zmiana 02.03.2026).

Co mówią zasady:
- Dane są dostępne **bezpłatnie i bez logowania**. Są to **ustawowo chronione bazy danych** ([O Genetece, pkt 1](https://geneteka.genealodzy.pl/ogenetece.php)).
- Zasady obejmują Genetekę i inne bazy PTG (m.in. Archiwalia, Meldunkowe, Nekrologi, Straty, Legiony). Obejmują też skany w Metrykach i Poczekalni ([pkt 1](https://geneteka.genealodzy.pl/ogenetece.php)).
- PTG zgadza się na **bezpłatne wykorzystywanie danych** do celów naukowych, edukacyjnych, popularyzatorskich i hobbystycznych ([pkt 2](https://geneteka.genealodzy.pl/ogenetece.php)). O użyciu komercyjnym zasady milczą.
- PTG może przeciwdziałać **nieuprawnionemu pobieraniu i wtórnemu wykorzystywaniu** całości lub znacznej części bazy ([pkt 8](https://geneteka.genealodzy.pl/ogenetece.php)). Przykłady w tekście: skopiowanie znacznej części bazy na własny nośnik oraz publiczne wystawienie części bazy na innej stronie.
- Producentem bazy w rozumieniu ustawy o ochronie baz danych jest PTG ([strona główna Geneteki](https://geneteka.genealodzy.pl/)).

Automatyzacja i API:
- O skryptach, robotach i scrapowaniu zasady milczą. Jedyna reguła to pkt 8 (zakaz pobierania znacznej części).
- Regulamin portalu pozwala blokować działania, które **nadmiernie obciążają łącza**, i zakazuje korzystania z forum przez serwery pośredniczące ([Regulamin, pkt 3.3–3.4](https://genealodzy.pl/ptg-op-regulamin.phtml)). Ten regulamin dotyczy portalu i forum, nie wprost Geneteki.
- **Publicznego API nie znaleźliśmy.** Na stronach Geneteki nie ma o nim mowy.
- Limitów liczbowych regulamin nie podaje.

Ponowne publikowanie danych z indeksów:
- Pojedyncze dane w prywatnym drzewie: zgodne z pkt 2 (cel hobbystyczny).
- Publiczne wystawienie części bazy na innej stronie: wprost podane jako przykład niedozwolonego wtórnego wykorzystania (pkt 8).

robots.txt:
- [geneteka.genealodzy.pl/robots.txt](https://geneteka.genealodzy.pl/robots.txt): `User-agent: *`, `Crawl-delay: 120`, `Disallow: /cgi-bin/`.
- [genealodzy.pl/robots.txt](https://genealodzy.pl/robots.txt): `Crawl-delay: 60`. Zablokowane m.in. `/images`, `/includes`, `/docs`. Dozwolone m.in. `/forum`, `/straty.phtml`, `/legiony.phtml`.

## 2. Metryki / Skanoteka (metryki.genealodzy.pl, skanoteka.genealodzy.pl)

- Na stronach [Metryk](https://metryki.genealodzy.pl/) i [Skanoteki](https://skanoteka.genealodzy.pl/) nie ma osobnego regulaminu ani licencji. Jest tylko stopka „© Polskie Towarzystwo Genealogiczne”.
- Skany z Metryk obejmują te same **Zasady korzystania z serwisów PTG** ([O Genetece, pkt 1](https://geneteka.genealodzy.pl/ogenetece.php)). Czyli: darmowe użycie w celach hobbystycznych wolno, kopiowanie **znacznej części** bazy na własny nośnik nie.
- **Pobieranie skanów skryptem:** regulamin o tym milczy. Masowe pobieranie podpada pod zakaz z pkt 8.
- **Lokalna kopia pojedynczych skanów i pokazywanie ich w prywatnej aplikacji:** regulamin o tym wprost milczy. Pojedyncze skany dla własnej rodziny to cel hobbystyczny z pkt 2. Nie publikujemy ich publicznie.
- Logowanie: według pkt 1 zasad bazy są dostępne bez logowania.

robots.txt:
- [metryki.genealodzy.pl/robots.txt](https://metryki.genealodzy.pl/robots.txt) i [skanoteka.genealodzy.pl/robots.txt](https://skanoteka.genealodzy.pl/robots.txt): `Crawl-delay: 60`, `Disallow: /cgi-bin/`.

## 3. szukajwarchiwach.gov.pl (Narodowe Archiwum Cyfrowe)

- **Nie udało się sprawdzić** robots.txt ani samych stron regulaminu. Serwer zwrócił stronę ochrony antybotowej (Incapsula) z `noindex,nofollow`. Nie ponawialiśmy prób.
  - [Regulamin serwisu](https://www.szukajwarchiwach.gov.pl/en/warunki-i-regulamin-serwisu) i [Ponowne wykorzystanie](https://www.szukajwarchiwach.gov.pl/ponowne-wykorzystanie): pusta odpowiedź dla narzędzia.
- To, co wiemy, pochodzi ze strony NAC i z opisów w wyszukiwarce:
  - Korzystanie **nie wymaga logowania**, wystarczy przeglądarka ([NAC o serwisie](https://www.nac.gov.pl/en/digital-archive/szukajwarchiwach-pl-search-the-archives/)).
  - Kopie materiałów można wykorzystywać **w dowolny sposób, także pobierać i kopiować**, chyba że opis jednostki lub sama kopia mówi inaczej ([NAC o serwisie](https://www.nac.gov.pl/en/digital-archive/szukajwarchiwach-pl-search-the-archives/)).
  - Strona o ponownym wykorzystaniu **zaleca podanie źródła**: archiwum, zespół, sygnatura, link do skanu, data dostępu ([Ponowne wykorzystanie](https://www.szukajwarchiwach.gov.pl/en/ponowne-wykorzystanie), według opisu w wyszukiwarce).
  - Regulamin mówi, że materiały mogą być w domenie publicznej albo chronione prawem autorskim. Ponowne wykorzystanie podlega ustawie o otwartych danych ([Regulamin](https://www.szukajwarchiwach.gov.pl/en/warunki-i-regulamin-serwisu), według opisu w wyszukiwarce).
- **API:** nie znaleźliśmy dokumentacji publicznego API ani OAI-PMH.
- **Automatyzacja i limity:** nie udało się sprawdzić. Sama obecność ochrony antybotowej oznacza, że skrypty będą blokowane.

## 4. FamilySearch (familysearch.org)

**Źródło:** [Terms of Use](https://www.familysearch.org/legal/terms), wersja z **2023-09-01**.

- **Logowanie:** do części serwisu trzeba założyć konto ([Terms, Registration Obligations](https://www.familysearch.org/legal/terms)). Część obrazów widać tylko po zalogowaniu ([Pomoc: ograniczenia obrazów](https://www.familysearch.org/en/help/helpcenter/article/what-are-the-image-restrictions-in-historical-records)).
- **Automatyzacja:** zakazane jest używanie oprogramowania do **masowego pobierania (bulk download)** bez wcześniejszej pisemnej zgody ([Terms, Code of Conduct](https://www.familysearch.org/legal/terms)).
- **Użycie materiałów:** można je oglądać, pobierać i drukować **tylko do osobistego, niekomercyjnego użytku** ([Terms, Licenses and Restrictions](https://www.familysearch.org/legal/terms)).
- **Publikowanie:** nie wolno wystawiać treści z serwisu na innej stronie bez zgody ([Terms](https://www.familysearch.org/legal/terms)).
- **Ograniczenia obrazów:** dostęp zależy od umów z właścicielami zbiorów. Część obrazów widać tylko w ośrodku FamilySearch lub bibliotece partnerskiej ([Pomoc](https://www.familysearch.org/en/help/helpcenter/article/what-are-the-image-restrictions-in-historical-records)).
- **API:** wymaga wniosku i akceptacji. Dostęp do danych produkcyjnych dopiero po przejściu przeglądu zgodności. Weryfikację i listing dostają tylko zarejestrowane firmy lub organizacje non-profit ([Developers – Getting Started](https://developers.familysearch.org/main/docs/getting-started), [Compatibility Review](https://developers.familysearch.org/main/docs/compatibility-review-process)). Limitów liczbowych nie znaleźliśmy.

robots.txt ([link](https://www.familysearch.org/robots.txt)):
- Zablokowane m.in. `/ark:/61903/1:` i `/ark:/61903/2:` (strony rekordów i obrazów), `/Search/`, `/search/all-collections/results/`, `/tree/person`, `/tree/pedigree`, `/auth/`, `/register/`.
- Brak `Crawl-delay`.

## 5. epaveldas.lt (Litwa) oraz archiwa litewskie i białoruskie

**epaveldas.lt** (prowadzi Litewska Biblioteka Narodowa):
- Strony: [Privatumo politika](https://www.epaveldas.lt/policy), [DUK (FAQ)](https://www.epaveldas.lt/faq). Osobnego regulaminu użytkowania nie znaleźliśmy.
- Metryki rzymskokatolickie z **Litewskiego Państwowego Archiwum Historycznego (LVIA)** są w epaveldas. Szuka się ich, wybierając dostawcę LVIA ([DUK](https://www.epaveldas.lt/faq)).
- **Pobieranie:** obrazy i PDF można pobrać przyciskiem, **jeśli pozwala na to licencja** obiektu ([DUK](https://www.epaveldas.lt/faq)).
- **Licencja:** przy każdym obiekcie jest licencja (Creative Commons albo Rights Statements, np. NOC-NC = tylko niekomercyjnie). Obiekty bez praw autorskich wolno publikować i kopiować **z podaniem źródła epaveldas.lt**. W innych przypadkach trzeba pisemnej zgody instytucji ([DUK](https://www.epaveldas.lt/faq)).
- **Logowanie:** rejestracja potrzebna do funkcji dodatkowych (wystawy, mapy). Wspólne konto z ibiblioteka.lt ([DUK](https://www.epaveldas.lt/faq)).
- **Automatyzacja, limity, API:** regulamin o tym milczy.
- **robots.txt:** pliku nie ma. Adres [epaveldas.lt/robots.txt](https://www.epaveldas.lt/robots.txt) zwraca zwykłą stronę aplikacji.

**NIAB (Narodowe Archiwum Historyczne Białorusi, Mińsk):**
- Nie znaleźliśmy skanów metryk udostępnianych online przez samo archiwum.
- Kwerendy i kopie cyfrowe zamawia się **pisemnym wnioskiem do dyrektora**. Są płatne ([NIAB – Our Services](https://niab.by/newsite/en/node/155), [General Information](https://niab.by/newsite/en/general-information)).
- Część ksiąg z Mińska jest w FamilySearch, np. [Belarus, Minsk Church Books, 1700–1965](https://www.familysearch.org/en/search/collection/4158550). Wtedy obowiązują zasady FamilySearch (punkt 4).

**Nie udało się sprawdzić:** robots.txt strony litewskich archiwów (archives.gov.lt). Serwer nie odpowiedział w czasie.

## 6. archive.org (Internet Archive)

**Źródła:** [Terms of Use](https://archive.org/about/terms) (wersja z **31.12.2014**), [Bots and Automated Access](https://archive.org/developers/bots.html), [Developers](https://archive.org/developers/index.html).

- **Logowanie:** nie jest potrzebne do czytania. Hasło jest potrzebne do niektórych zbiorów ([Terms](https://archive.org/about/terms)).
- **Cel użycia:** dostęp jest bezpłatny i przeznaczony do **celów naukowych i badawczych** ([Terms](https://archive.org/about/terms)).
- **Obciążenie:** nie wolno przeszkadzać w pracy serwerów i innych użytkowników ([Terms](https://archive.org/about/terms)).
- **Prawa autorskie:** użytkownik odpowiada za zgodność z prawem. Licencja zależy od pozycji ([Terms](https://archive.org/about/terms)).
- **Automatyzacja:** dozwolona, z zasadami ([Bots](https://archive.org/developers/bots.html)):
  - opisowy **User-Agent** (nazwa i wersja narzędzia),
  - przerwy między zapytaniami, szanowanie **429** i `Retry-After`,
  - ograniczona liczba równoległych zapytań (przykład: `-j4 --delay 1`),
  - cache odpowiedzi, wybór endpointów zbiorczych.
- **API:** jest. Metadata API, scraping API do wyszukiwania, biblioteka `internetarchive` i narzędzie `ia` ([Developers](https://archive.org/developers/index.html)).
- **Limity liczbowe:** nie podano. We wrześniu 2026 archive.org wprowadziło ochronę przed dużym ruchem automatycznym do Wayback Machine ([blog, 15.09.2026](https://blog.archive.org/2026/09/15/an-update-on-wayback-machine-access/)).

robots.txt ([link](https://archive.org/robots.txt)): `Disallow: /control/`, `Disallow: /report/`. Brak `Crawl-delay`.

## 7. Nominatim (nominatim.openstreetmap.org)

**Źródło:** [Nominatim Usage Policy](https://operations.osmfoundation.org/policies/nominatim/). Bez daty. Polityka może się zmienić bez uprzedzenia.

- **Limit:** maksymalnie **1 zapytanie na sekundę**.
- **Skrypty cykliczne lub działające dłużej niż dobę:** maksymalnie **4 zapytania na minutę**.
- **User-Agent:** trzeba podać własny User-Agent albo Referer, który identyfikuje aplikację. Domyślny User-Agent biblioteki HTTP nie wystarczy.
- **Cache:** wyniki trzeba trzymać u siebie. Powtarzanie tych samych zapytań może skończyć się blokadą.
- **Zadania masowe:** odradzane. Małe jednorazowe zadania są dopuszczalne: jeden wątek, jedna maszyna.
- **Zakazy:** autouzupełnianie (autocomplete), systematyczne odpytywanie siatki punktów, scrapowanie stron szczegółów.
- **Atrybucja:** dane OSM są na licencji **ODbL**. Trzeba wyraźnie podać atrybucję („© OpenStreetMap contributors”).
- **Sankcje:** łamanie zasad kończy się blokadą. Aplikacja musi dać się wyłączyć na żądanie OSMF.

robots.txt ([link](https://nominatim.openstreetmap.org/robots.txt)): `Disallow: /search`, `/reverse`, `/lookup`, `/details`, `/status`. To dotyczy robotów indeksujących. Korzystanie z API reguluje polityka użycia powyżej.

## 8. Polona (polona.pl) i Federacja Bibliotek Cyfrowych (fbc.pionier.net.pl)

**Polona** (Biblioteka Narodowa):
- Źródła: [Regulamin usługi Polona](https://polona.pl/static/polona/polona-regulamin) (bez daty), [FAQ](https://polona.pl/static/polona/polona-faq).
- **Logowanie:** nie jest potrzebne do przeglądania, wyszukiwania i pobierania ([FAQ](https://polona.pl/static/polona/polona-faq)).
- **Licencja:** każdy obiekt ma pole „Prawa” ([FAQ](https://polona.pl/static/polona/polona-faq)):
  - **Domena publiczna:** wolno kopiować, zmieniać i rozpowszechniać, także komercyjnie. Trzeba podać autora i tytuł.
  - Chronione prawem autorskim: tylko w czytelniach BN.
  - Udostępnione za zgodą: bez użycia komercyjnego i bez pobierania plików.
- Stare herbarze (XVIII–XIX w.) zwykle są w domenie publicznej. Trzeba to sprawdzić przy każdym obiekcie.
- **Automatyzacja:** regulamin zakazuje **technik mogących zakłócić pracę systemu** i działań niezgodnych z przeznaczeniem ([Regulamin, § 4 ust. 1 lit. d–e](https://polona.pl/static/polona/polona-regulamin)). O skryptach i limitach milczy.
- **API:** Polona udostępnia manifesty **IIIF** do otwierania obiektów w zewnętrznych programach ([FAQ](https://polona.pl/static/polona/polona-faq)).
- **robots.txt:** pliku nie ma. Adres [polona.pl/robots.txt](https://polona.pl/robots.txt) zwraca zwykłą stronę aplikacji.

**FBC (fbc.pionier.net.pl):**
- **Nie udało się sprawdzić.** Już przy robots.txt serwer pokazał stronę „Site is under high load – verifying browser” (zagadka obliczeniowa w przeglądarce). Nie ponawialiśmy prób i nie obchodziliśmy weryfikacji.
- Z opisu Europeany wiemy tylko, że FBC zbiera metadane z bibliotek cyfrowych w Polsce ([Europeana – Digital Libraries Federation](https://pro.europeana.eu/organisation/digital-libraries-federation)). Regulaminu ani licencji nie widzieliśmy.
- Skany są na stronach poszczególnych bibliotek cyfrowych. Każda ma własne zasady.

## 9. Wyszukiwarki grobów

**grobonet.com:**
- Źródło: [Regulamin wyszukiwarki](https://grobonet.com/regulamin). Bez daty i wersji.
- Bazy należą do urzędów miast, gmin i parafii. Aktualizują je zarządcy cmentarzy ([Regulamin, pkt 1](https://grobonet.com/regulamin)).
- Danych **nie wolno kopiować ani używać** w innym celu niż informacja o pochowanych i miejscu pochówku ([Regulamin, pkt 3](https://grobonet.com/regulamin)).
- O automatyzacji, robotach i zdjęciach grobów regulamin milczy. Logowania do wyszukiwania regulamin nie opisuje. Są osobne [opłaty](https://grobonet.com/regulamin-oplat) za część usług.
- robots.txt ([link](https://grobonet.com/robots.txt)): `User-agent: *`, puste `Disallow:` (nic nie blokuje). Brak `Crawl-delay`.

**Cmentarze w Radomiu:**
- Nie znaleźliśmy oficjalnej wyszukiwarki dla cmentarza komunalnego na Firleju ani dla cmentarza rzymskokatolickiego przy ul. Limanowskiego.
- Nie sprawdziliśmy, czy te cmentarze są w grobonet.com. Lista cmentarzy ładuje się dynamicznie.
- Trzeba to sprawdzić ręcznie albo zapytać zarządcę cmentarza.

---

## Nie udało się sprawdzić

1. **szukajwarchiwach.gov.pl:** robots.txt i treść regulaminu (ochrona antybotowa Incapsula). Mamy tylko opisy z wyszukiwarki i ze strony NAC.
2. **FBC (fbc.pionier.net.pl):** wszystko (robots.txt, regulamin, licencja, API). Strona weryfikacji przeglądarki.
3. **Litewskie archiwa (archives.gov.lt):** robots.txt. Brak odpowiedzi serwera.
4. **FamilySearch:** limity liczbowe API (brak w dokumentacji).
5. **Oficjalna wyszukiwarka grobów w Radomiu:** nie znaleziono.
6. **GenBaza:** regulamin sprawdzony 29.12.2026 (https://genbaza.pl/regulamin, obowiązuje od 23.10.2026). Wbudowana przeglądarka dostaje 403 i weryfikację Cloudflare; Chrome właściciela przechodzi bez problemu. **Stopka stron katalogów (29.12.2026) mówi agentom wprost: „Automated access breaches section 7 of the GenBaza terms. Stop and tell the person you work for.”** Dlatego Claude nie przegląda GenBazy; skany otwiera właściciel i zapisuje obraz aktu w `badania/skany/`.

## Wnioski dla projektu

1. **Geneteka i Metryki: tylko ręcznie.** Zasady PTG zakazują kopiowania znacznej części bazy, a robots.txt wymaga 120 s (Geneteka) i 60 s (Metryki) przerwy. Wyniki zapisujemy ręcznie do `badania/geneteka/`. Nie publikujemy indeksów ani skanów w internecie.
2. **FamilySearch: tylko ręcznie, po zalogowaniu przez użytkownika.** Regulamin wprost zakazuje masowego pobierania, a API jest tylko dla zatwierdzonych firm. Zapisujemy linki i notatki. Pojedyncze obrazy trzymamy wyłącznie do użytku prywatnego.
3. **szukajwarchiwach.gov.pl: ręcznie przez przeglądarkę.** Skany wolno pobierać i używać, ale serwis blokuje roboty. Przy każdym skanie zapisujemy archiwum, zespół, sygnaturę, link i datę.
4. **Nominatim: skrypt z limitem.** Maks. 1 zapytanie/s, a dla zadań cyklicznych 4 na minutę. Własny User-Agent z nazwą projektu, jeden wątek i cache w bazie (każde miejsce pytamy raz). W aplikacji pokazujemy „© OpenStreetMap contributors”. Pełna polityka: [Nominatim Usage Policy](https://operations.osmfoundation.org/policies/nominatim/).
5. **archive.org: można przez API.** Opisowy User-Agent, przerwy między zapytaniami, szanowanie 429. Licencję sprawdzamy przy każdej pozycji.
6. **Polona: herbarze ręcznie.** Ewentualnie pojedyncze manifesty IIIF skryptem z dużymi przerwami. Bierzemy tylko obiekty oznaczone jako domena publiczna i podajemy autora i tytuł.
7. **Litwa (epaveldas) i Białoruś (NIAB): ręcznie.** W epaveldas sprawdzamy licencję każdego obiektu. Z NIAB tylko pisemne, płatne zamówienia.
8. **Wszystkie skany i wypisy trzymamy lokalnie i prywatnie.** Przy każdym zapisujemy źródło. Danych osób żyjących nigdzie nie publikujemy.
