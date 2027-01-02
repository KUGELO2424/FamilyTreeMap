-- Porcja 154 (2.01.2027): Tomasz Nielubowicz (pytanie 94) w drukach emigracyjnych i w katalogu rękopisów BN.
-- IA (kopie JBC, domena publiczna): Okólniki Towarzystwa Demokratycznego Polskiego – spisy członków:
--   1842/43 okólnik 7 – „Nielubowicz Tomasz, Chartres”; 1843/45 okólnik 6 – „Nielubowicz Tomasz, Sours”;
--   1845/46 okólnik 4 – „Nielubowicz Tomasz, Chartres”. Demokrata Polski: 16 XI 1844 (składki, „Sours: Nielubowicz”),
--   6 III 1847 („Chartres; Nielubowicz, fr. 5”). Sours – wieś pod Chartres (Eure-et-Loir).
-- Polona: Katalog rękopisów BN t. 3 (zbiory batignolskie, 1933): s. 30 – korespondent Centralizacji TDP;
--   s. 131 – w papierach A. Hłuszniewicza list Tomasza Nielubowicza (1854), zapewne z ostatniego roku życia.
-- Artykuł H. Więckowskiej (Przegląd Współczesny 1933) – brak w Polonie i IA. Publikacje chronione (tylko odsyłacze):
--   B. Micewski, Bogdan Jański (1983) s. 237; Roczniki Biblioteczne 15 (1971) z. 1/2 s. 29; Prace Herkulesa (2012) s. 222.
-- Żaden z tych druków nie mówi nic o rodzinie – pochodzenie nadal nieznane.

insert into dokument (klucz, rodzaj, tytul, rok, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('ia:NDIGCZAS030747_85148167:n12', 'opracowanie',
   'Okólniki Towarzystwa Demokratycznego Polskiego 1842/1843, okólnik 7 – spis członków: „Nielubowicz Tomasz, Chartres”', 1842, 'Poitiers', 'polski',
   '{"tekst":"Neumark Leon, Hâvre. Niedziałkowski Józef, Paryż. Nielubowicz Tomasz, Chartres."}',
   'https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS030747_85148167',
   '{/skany/ia_okolniki_tdp_1842_nielubowicz_chartres.jpg}', '2027-01-02 17:46+01', 'api',
   'Internet Archive (kopia JBC), domena publiczna. Te same wpisy: okólnik 6 z 1843/45 („Sours”), okólnik 4 z 1845/46 („Chartres”).'),
  ('ia:NDIGCZAS029634_84886624:s2', 'gazeta',
   'Demokrata Polski R. 9, cz. 4 (6 III 1847) – składki sekcji: „Chartres; Nielubowicz, fr. 5” (także 16 XI 1844: „Sours: Nielubowicz”)', 1847, 'Paryż', 'polski',
   '{"tekst":"Chartres; Nielubowicz, fr. 5, — Mickanieski, fr. 5"}',
   'https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS029634_84886624', '{}', '2027-01-02 17:46+01', 'api',
   'Internet Archive (kopia JBC), domena publiczna.'),
  ('polona:dcc08ab9-d01b-4dba-aa03-2e66ef68408b:s30-131', 'opracowanie',
   'Katalog rękopisów Biblioteki Narodowej t. 3: zbiory batignolskie (Warszawa 1933), s. 30 (korespondenci Centralizacji TDP) i s. 131 (papiery A. Hłuszniewicza: Tomasz Nielubowicz, 1854)', 1933, 'Warszawa', 'polski',
   '{"tekst":"s. 30: … Józef Niedziałkowski, Tomasz Nielubowicz, Karol Neimke … ; s. 131: … Leonard Niedźwiecki (1853), Tomasz Nielubowicz (1854), Władysław Niementowski (1851) …"}',
   'https://polona.pl/preview/dcc08ab9-d01b-4dba-aa03-2e66ef68408b',
   '{/skany/polona_katalog_bn_t3_1933_s30_nielubowicz_tdp.jpg,/skany/polona_katalog_bn_t3_1933_s131_nielubowicz_1854.jpg}', '2027-01-02 17:52+01', 'browser',
   'Polona, domena publiczna. Numery rękopisów: zob. nagłówki tych pozycji w katalogu; list Słowackiego i 7 listów towiańczyków – rkps 2413 (wg „Czasu” 1933).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, 'tomasz-nielubowicz-1813', 'wymieniony', 'pewne'::pewnosc, x.u from dokument d join (values
  ('ia:NDIGCZAS030747_85148167:n12', 'Członek TDP w Chartres 1842 (Sours 1843–45, Chartres 1845–46) – zgodne z biografią w „Czasie” 1933'),
  ('ia:NDIGCZAS029634_84886624:s2', 'Składki na TDP z Chartres/Sours 1844 i 1847'),
  ('polona:dcc08ab9-d01b-4dba-aa03-2e66ef68408b:s30-131', 'Korespondent Centralizacji TDP; list z 1854 r. w papierach A. Hłuszniewicza')
) as x(k, u) on d.klucz = x.k;

update osoba set uwagi = uwagi || ' Porcja 154: spisy członków TDP – 1842 Chartres, 1843–45 Sours (pod Chartres), 1845–46 Chartres; składki w „Demokracie Polskim” 1844 i 1847; listy w zbiorach batignolskich BN (katalog t. 3 s. 30 i 131, list z 1854).'
  where id = 'tomasz-nielubowicz-1813';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 154: Okólniki TDP 1842–46 i Demokrata Polski 1844/1847 – tylko miejsca (Chartres, Sours), bez rodziny. Artykułu Więckowskiej brak w Polonie i IA (biblioteka). Chronione: Micewski, Bogdan Jański (1983) s. 237; Roczniki Biblioteczne 15 (1971) s. 29. Dalej: Archives départementales d''Eure-et-Loir (zasiłki uchodźców 1833–48, mogą podać miejsce urodzenia i rodziców), dossier réfugié w Archives nationales F/7 (seria uchodźców polskich).'
  where id = 94;
