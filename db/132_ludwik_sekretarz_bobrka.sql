-- Porcja 132: Ludwik Nowotarski – sekretarz Wydziału powiatowego w Bóbrce (szematyzmy Galicji 1882–1885); posada wolna w 1886;
-- synowie Aleksander i Kazimierz – nauczyciele szkół ludowych w pow. przemyślańskim (szematyzm 1887)

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, pobrano, tryb_pozyskania, uwagi, obrazy) values
  ('polona:szematyzm-galicji-1882:s227', 'szematyzm urzędowy',
   'Szematyzm Królestwa Galicyi i Lodomeryi z Wielkiem Księstwem Krakowskiem na rok 1882, Lwów, s. 227 – 2. Rada powiatowa w Bóbrce, Wydział powiatowy',
   1882, null, null, 'Lwów', 'polski',
   '{"wpis":"2. Rada powiatowa w Bóbrce … Wydział powiatowy … Urzędnicy. Sekr. Nowotarski Ludwik. Lustr. Pollo Jan.","odczyt":"Ludwik Nowotarski – sekretarz Wydziału powiatowego (samorząd powiatu) w Bóbrce","to_samo_1885":"Szematyzm na rok 1885, s. 210 (skan 238): identyczny wpis „Sekr. Nowotarski Ludwik. Lustr. Pollo Jan.”","brak_1876":"Szematyzm na rok 1876 – Ludwika brak (w indeksie tylko Jan, Piotr, Teofil)","brak_1870":"Szematyzm na rok 1870 – Ludwika brak (w indeksie tylko Piotr)"}',
   null,
   'https://polona.pl/item-view/ce53e11b-f779-4246-893e-5c3908e6ce7a?page=256', '2026-12-31 19:44+01', 'browser',
   'Polona, egzemplarz BN (domena publiczna), skan 257. Rocznik 1885: https://polona.pl/item-view/a9a9a220-0fbe-4e28-a633-9c71e84325eb?page=237. Znalezione wyszukiwaniem w obiekcie „Nowotarski” (indeks nazwisk na końcu tomu).',
   '{/skany/polona_szematyzm_galicji_1882_s227.jpg}'),
  ('polona:szematyzm-galicji-1886:s210', 'szematyzm urzędowy',
   'Szematyzm Królestwa Galicyi i Lodomeryi z Wielkiem Księstwem Krakowskiem na rok 1886, Lwów, s. 210 – 2. Rada powiatowa w Bóbrce, Wydział powiatowy',
   1886, null, null, 'Lwów', 'polski',
   '{"wpis":"Urzędnicy. Sekr. Posada opróżniona. Lustr. Pelo Jan.","odczyt":"W 1886 r. posada sekretarza Wydziału powiatowego w Bóbrce wolna; w indeksie nazwisk tomu brak Ludwika Nowotarskiego (są Aleksander, Jan, Teofil, Władysław)."}',
   null,
   'https://polona.pl/item-view/86afacb6-2ff5-4391-9f8a-5fb30cefb57f?page=235', '2026-12-31 19:58+01', 'browser',
   'Polona, egzemplarz BN (domena publiczna), skan 236. Szematyzm na rok X oddaje stan z końca roku X−1, więc Ludwik odszedł z posady (zapewne zmarł) ok. 1885.',
   '{/skany/polona_szematyzm_galicji_1886_s210.jpg}'),
  ('polona:szematyzm-galicji-1887:s411', 'szematyzm urzędowy',
   'Szematyzm Królestwa Galicyi i Lodomeryi z Wielkiem Księstwem Krakowskiem na rok 1887, Lwów, s. 411 – szkoły ludowe w powiecie przemyślańskim, szkoły 1-klasowe',
   1887, null, null, 'Lwów', 'polski',
   '{"wpis":"Hanaczów. Nawotarski [!] Aleksander. … Turkocin. Nowotarski Kazimierz.","odczyt":"Aleksander Nowotarski – nauczyciel szkoły 1-klasowej w Hanaczowie; Kazimierz Nowotarski – nauczyciel szkoły 1-klasowej w Turkocinie (pow. przemyślański, sąsiedni z bóbreckim)","obok":"Na tej samej stronie Podhajczyki i Wyżniany – tam Aleksander ożenił się 26.11.1886 i tam zmarła 1887 jego córka Jadwiga.","1885_1886":"W szematyzmach 1885 (s. 410) i 1886 (s. 410) Aleksander Nowotarski też w tym spisie (nauczyciel); Kazimierza jeszcze brak."}',
   null,
   'https://polona.pl/item-view/43e85209-ce14-479d-8122-fc50c11e9363?page=422', '2026-12-31 19:53+01', 'browser',
   'Polona, egzemplarz BN (domena publiczna), skan 423. W indeksie nazwisk tomu: „Nowotarski Aleksander 411 … Kazimierz 411”.',
   '{/skany/polona_szematyzm_galicji_1887_s411.jpg}');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d join (values
  ('polona:szematyzm-galicji-1882:s227', 'ludwik-nowotarski', 'sekretarz Wydziału powiatowego w Bóbrce', 'prawdopodobne', 'Zgadza się imię, zawód (w akcie zgonu żony 1887 „vidua Ludovici secretarii”) i miejsce: Strzeliska, gdzie ur. się 1867 syn Kazimierz, leżały w powiecie bóbreckim. Wpis w szematyzmach 1882 i 1885.'),
  ('polona:szematyzm-galicji-1886:s210', 'ludwik-nowotarski', 'brak – posada sekretarza wolna', 'prawdopodobne', 'Posada wolna w szematyzmie na 1886 r. (stan z końca 1885), a w 1887 r. żona już wdową – Ludwik zmarł najpewniej w 1885 r., najpóźniej przed 3.08.1887.'),
  ('polona:szematyzm-galicji-1887:s411', 'aleksander-nowotarski-1860', 'nauczyciel szkoły ludowej w Hanaczowie', 'prawdopodobne', 'Imię, okolica (Podhajczyki/Wyżniany, gdzie się ożenił 1886, w tym samym powiecie i na tej samej stronie) i obecność brata Kazimierza w tym samym spisie.'),
  ('polona:szematyzm-galicji-1887:s411', 'kazimierz-nowotarski', 'nauczyciel szkoły ludowej w Turkocinie', 'niepewne', 'Imię i wiek pasują (20 lat, po szkole realnej 1880–1884), w tym samym powiecie uczy brat Aleksander. Brak drugiego niezależnego potwierdzenia.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set zg_rok = 1885, zg_okolo = true,
  uwagi = uwagi || ' Porcja 132: wg Szematyzmów Galicji sekretarz Wydziału powiatowego (Rady powiatowej) w Bóbrce – wpis w rocznikach 1882 i 1885, brak w 1870 i 1876; w roczniku 1886 posada „opróżniona”, Ludwika brak w indeksie. Zmarł zapewne ok. 1885 (najpóźniej przed 3.08.1887). Zgonu brak w Genetece (Ukraina 1880–1890, wyszukiwanie 31.12.2026).'
where id = 'ludwik-nowotarski';

update osoba set
  uwagi = uwagi || ' Porcja 132: w 1885–1887 nauczyciel szkoły ludowej 1-klasowej w Hanaczowie (pow. przemyślański) – Szematyzm Galicji 1885, 1886, 1887 (s. 410–411).'
where id = 'aleksander-nowotarski-1860';

update osoba set
  uwagi = uwagi || ' Porcja 132: możliwe (niepewne), że to Kazimierz Nowotarski, nauczyciel szkoły ludowej w Turkocinie (pow. przemyślański) wg Szematyzmu Galicji 1887, s. 411 – obok brata Aleksandra (Hanaczów).'
where id = 'kazimierz-nowotarski';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 132: Szematyzm Galicji 1887, s. 411 – Kazimierz Nowotarski nauczycielem w Turkocinie (pow. przemyślański), obok brata Aleksandra (niepewne). Dalej: szematyzmy 1888–1914 (kariera nauczycielska, przenosiny – może do Laszek / Jarosławia), oraz szematyzmy szkolne.'
where id = 90;

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 132: Ludwik był sekretarzem Wydziału powiatowego w Bóbrce (Szematyzm Galicji 1882, s. 227; 1885, s. 210); w roczniku 1886 posada wolna – zmarł zapewne ok. 1885. Do sprawdzenia: zgony rz.-kat. Bóbrka 1885–1886 (AGAD 301 / CPAHU), szematyzmy 1877–1881 (od kiedy na posadzie), „Gazeta Lwowska” 1885 (nekrolog, konkurs na posadę sekretarza w Bóbrce).'
where id = 91;
