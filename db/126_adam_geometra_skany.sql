-- Porcja 126 (31.12.2026): Adam Nowotarski, geometra z Radomia – ślub 1930 w Białej Podlaskiej; skany do aktów Nowotarskich.
-- Prośba właściciela (31.12.2026): „zapisuj też skany co znajdziesz”. Pobrane przez badania/pobieranie/pobierz.mjs (lista nowotarscy.tsv, przerwa 60 s):
--   Metryki PTG (Skanoteka, AP Radom) – przyciskiem „Pobierz zdjęcie”, jak w porcjach 59 i 67;
--   AGAD, zesp. 301 (metrykalia lwowskie) – otwarty serwis archiwum;
--   Lubgens (fotolubgens.lubgens.eu) – zdjęcie księgi parafialnej z Krzeszowa, ze znakiem „Lubelskie Korzenie”.
-- FamilySearch nadal NIE pobieramy. szukajwarchiwach: wyszukiwarka niedostępna, link do skanu z Dukli 1901 – 404.

update dokument d set obrazy = v.obrazy::text[]
from (values
  ('skan:radom-jan:1939:M:259',                    '{/skany/radom-jan_1939_M_259.jpg}'),
  ('skan:agad-301-1169:rozdol:1857:michal-ludwik', '{/skany/agad_301-1169_0097_rozdol_1857.jpg}'),
  ('skan:agad-301-847:lwow-szpital:1887:471',      '{/skany/agad_301-847_0122_lwow_1887_Z_471.jpg}'),
  ('skan:krzeszow:1913:U:147',                     '{/skany/lubgens_krzeszow_1913_U_147.jpg}')
) as v(klucz, obrazy)
where d.klucz = v.klucz;

update dokument set
  uwagi = 'Skan pobrany z Metryk PTG (Archiwum Państwowe w Radomiu, dostęp: skanoteka.genealodzy.pl) – prawa strona arkusza 258–259. Pełny odczyt potwierdza „urodzonym w Laszkach, parafii Jarosław” i świadka „Łukasza Kusz, kupca”. Pod aktem podpisy: Stanisława z Kuszów Nowotarska, Adam Nowotar[ski], Łukasz Kusz, Tadeusz Marjan Nowotarski.'
where klucz = 'skan:radom-jan:1939:M:259';

update dokument set uwagi = uwagi || ' Skan zapisany w repozytorium (AGAD, zesp. 301, sygn. 1169, skan 0097).' where klucz = 'skan:agad-301-1169:rozdol:1857:michal-ludwik';
update dokument set uwagi = uwagi || ' Skan zapisany w repozytorium (AGAD, zesp. 301, sygn. 847, skan 0122).' where klucz = 'skan:agad-301-847:lwow-szpital:1887:471';
update dokument set uwagi = 'Znaleziony przez Geneteka (B, podkarpackie, Kusz Stanisława 1910–1916). Zdjęcie księgi z archiwum parafialnego w Krzeszowie – Lubgens (Lubelskie Korzenie), zapisane w repozytorium. Data i miejsce zgadzają się z aktem ślubu 1939.' where klucz = 'skan:krzeszow:1913:U:147';

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, pobrano, tryb_pozyskania, uwagi) values
  ('geneteka:biala-podlaska-nmp:1930:S:16', 'indeks: akt ślubu', 'Geneteka: ślub Adama Nowotarskiego i Janiny Jaworowskiej, Biała Podlaska – par. Narodzenia NMP 16/1930', 1930, '16', 'Biała Podlaska – Narodzenia NMP', 'Biała Podlaska', 'polski',
   '{"pan_mlody":"Adam Nowotarski","panna_mloda":"Janina Jaworowska","rodzice":"w indeksie nie podano","skan":"brak linku w Genetece"}', null,
   'https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=S&w=03lb&rid=S&search_lastname=Nowotarski&search_lastname2=Jaworowska', '2026-12-31 17:57+01', 'browser',
   'Ta sama para co rodzice Jana Nowotarskiego zm. 1936 w Radomiu (par. Opieki NMP). Adam to zapewne geometra – świadek ślubu Tadeusza w 1939 r., który podpisał się pod aktem. Rodziców Adama indeks nie podaje, więc jego pokrewieństwo z Tadeuszem dalej nieznane.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, 'tadeusz-nowotarski-1913', 'brak wpisu', 'niepewne'::pewnosc, 'Ślub Adama Nowotarskiego, świadka na ślubie Tadeusza (1939); bez rodziców w indeksie – pokrewieństwa nie da się stąd ustalić.'
from dokument d where d.klucz = 'geneteka:biala-podlaska-nmp:1930:S:16';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 126: Adam ożenił się 1930 w Białej Podlaskiej (par. Narodzenia NMP, akt 16) z Janiną Jaworowską – pełny akt (AP Lublin / USC Biała Podlaska) poda wiek i rodziców Adama. Kandydaci z indeksów podkarpackich: Adam Karol ur. 4.11.1901 w Dukli (s. Antoniego i Franciszki Fornal) i Adam ur. 18.07.1912 w Głogowie Małopolskim (s. Władysława i Antoniny Dziadeckiej) – żaden nie jest synem Kazimierza. Dzieci Kazimierza z Franciszką Wisłocką w Genetece brak.'
where id = 90;
