-- Porcja 88 (30.12.2026): ks. Witold Nielubowicz-Tukalski (ok. 1903–1936) – gałąź grodzieńska, pokrewieństwo z pińską nieznane.
--  Polona, fraza „Witold Nielubowicz” (12 trafień): święcenia III 1928 (Głos Wileński 12/1928), wikary w Oszmianie (VII 1928)
--  i Widzach (IX 1928, „Nielubowicz-Tuzalski”), prefekt w Lidzie 1929–1935, potem w Święcianach; zm. 14 IV 1936 w Wilnie,
--  33 lata, „pochodził z Grodna, z znanej rodziny” (Nasz Przyjaciel 17/1936). Nekrolog w Kurjerze Wileńskim 104/1936
--  dały szkoły ze Święcian – rodziny nie wymienia.
--  Nie dodajemy go jako osoby: jedyny wspólny element z naszą linią to nazwisko (zasada: nazwisko to za mało).

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:nasz-przyjaciel:1936:17', 'nekrolog prasowy',
   'Nasz Przyjaciel R. 9, nr 17 (26 IV 1936), s. 5: „Ś. p. Ks. Witold Nielubowicz-Tukalski”', 1936, null, null, 'Wilno', 'polski',
   '{"tekst":"Dn. 14 b. m. zmarł w szpitalu w Wilnie młody, bo zaledwie 33 lata mający, kapłan, Ks. Witold Nielubowicz-Tukalski. Pochodził z Grodna, z znanej rodziny. Po ukończeniu gimnazjum wstępuje do seminarjum w Wilnie, gdzie odbywa studja teologiczne. W r. 1928, wyświęcony na kapłana, jest kolejno wikarjuszem w Oszmianie i Brasławiu, a w r. 1929 obejmuje stanowisko prefekta gimnazjum w Lidzie. Na stanowisku tem pozostaje do r. 1935. Straszna choroba – rak … nie mógł już spełniać obowiązków prefekta gimnazjum w Święcianach …","inne_wzmianki":["Kurjer Wileński 104/1936 s. 2: nekrolog od dyrekcji gimnazjum im. J. Piłsudskiego i seminarium nauczycielskiego w Święcianach – zm. 14 IV 1936 o godz. 16 w Wilnie","Głos Wileński 12/1928 s. 5: święcenia kapłańskie","Dziennik Wileński 152/1928: wikary w Oszmianie; 221/1928: wikary w Widzach","Informator kościoła katolickiego 1936, s. 190","Przegląd Wileński 11/12 1930"]}',
   'https://polona.pl/item-view/dbce6878-a261-41c4-aba9-d154e003306c?page=4', '{polona_nasz_przyjaciel1936_17_witold.jpg}', '2026-12-30 21:50+01', 'browser',
   'Gałąź grodzieńska; z linią pińską (Mateusz → Benedykt → Jan) niepowiązany. Zob. pytanie 70.');

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (70, null,
   'Czy grodzieńscy Nielubowiczowie-Tukalscy (ks. Witold, ur. ok. 1903 w Grodnie, zm. 1936; Jan, Ignacy i Julian w Kalendarzykach 1818–1825 i w gub. grodzieńskiej) to ta sama rodzina co pińska linia Mateusza?',
   'Księga wywodowa szlachty gub. grodzieńskiej (NGAB, f. 332) i mińskiej 1832 (f. 319); akt urodzenia Witolda ok. 1903 w Grodnie (Fara) – imiona rodziców; schematyzm archidiecezji wileńskiej 1929–1936 (rok i miejsce urodzenia księży).',
   3, 'otwarte');
