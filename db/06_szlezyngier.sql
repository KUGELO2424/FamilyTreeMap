-- Porcja 06: linia Szlezyngierów i Budzyńskich (Geneteka, 29.12.2026 13:11–13:27).
-- Źródła: badania/geneteka/wyniki/S-07mz-wszystkie-szlezyngier.json, B-13sk-wszystkie-szlezyngier-kowalska.json.
-- Wszystko z samego indeksu: pewność 'prawdopodobne'. Dopasowanie: Karol + Józefa + nazwisko Budzyńska, jak w pamięci rodziny.

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, uwagi) values
  ('regimin', 'Regimin', 'wieś', 'gmina Regimin', 'ciechanowski', 'mazowieckie',
   'W 1925 r. w parafii Lekowo. Tu wzięli ślub Karol Szlezyngier i Józefa Budzyńska.'),
  ('rytwiany', 'Rytwiany', 'wieś', 'gmina Rytwiany', 'staszowski', 'świętokrzyskie',
   'W 1893 r. w parafii Staszów. Tu urodził się Zygmunt Izydor, brat Karola.');

update osoba set pewnosc = 'prawdopodobne',
  uwagi = 'W akcie ślubu 22/1925 (Lekowo, indeks) jako Karol Roman, syn Franciszka i Cecylii z d. Kowalska. '
       || 'Rodzeństwo: Zygmunt Izydor (ur. 1893 w Rytwianach), Cecylia Janina, Genowefa Helena, Antoni (ur. 1905 w Suchowoli); '
       || 'Zygmunt, Cecylia i Genowefa brali śluby w Radomiu w latach 1916–1926. Urodzenia Karola (ok. 1894–1903) nie ma w indeksie.'
where id = 'karol-szlezyngier';

update osoba set pewnosc = 'prawdopodobne',
  uwagi = 'Córka Józefa Budzyńskiego i Feliksy z d. Niewiadomska (akt ślubu 22/1925, Lekowo, indeks).'
where id = 'jozefa-szlezyngier';

update malzenstwo set rok = 1925, miejsce = 'regimin', pewnosc = 'prawdopodobne',
  uwagi = 'Akt 22/1925, parafia rzymskokatolicka Lekowo, miejscowość Regimin (pow. ciechanowski). Dokładnej daty indeks nie podaje.'
where a = 'karol-szlezyngier' and b = 'jozefa-szlezyngier';

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, uwagi) values
  ('franciszek-szlezyngier', 'Franciszek', 'Szlezyngier', null, 'M', false, '{szlezyngier}', 'prawdopodobne',
   'Ojciec Karola. Pisany też Szlezengier. Mieszkał w Rytwianach (1893), Suchowoli koło Osieka (1905), potem jego dzieci żyły w Radomiu (1916–1926).'),
  ('cecylia-kowalska', 'Cecylia', 'Szlezyngier', 'Kowalska', 'K', false, '{szlezyngier}', 'prawdopodobne',
   'Matka Karola. Ta sama para rodziców w pięciu aktach dzieci (1893–1926).'),
  ('jozef-budzynski', 'Józef', 'Budzyński', null, 'M', false, '{szlezyngier}', 'prawdopodobne',
   'Ojciec Józefy (akt ślubu 22/1925, Lekowo).'),
  ('feliksa-niewiadomska', 'Feliksa', 'Budzyńska', 'Niewiadomska', 'K', false, '{szlezyngier}', 'prawdopodobne',
   'Matka Józefy (akt ślubu 22/1925, Lekowo).');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('karol-szlezyngier', 'franciszek-szlezyngier', 'prawdopodobne', 'Indeks aktu ślubu 22/1925: ojciec Franciszek.'),
  ('karol-szlezyngier', 'cecylia-kowalska', 'prawdopodobne', 'Indeks aktu ślubu 22/1925: matka Cecylia z d. Kowalska.'),
  ('jozefa-szlezyngier', 'jozef-budzynski', 'prawdopodobne', 'Indeks aktu ślubu 22/1925: ojciec Józef.'),
  ('jozefa-szlezyngier', 'feliksa-niewiadomska', 'prawdopodobne', 'Indeks aktu ślubu 22/1925: matka Feliksa z d. Niewiadomska.');

insert into malzenstwo (a, b, pewnosc, uwagi) values
  ('franciszek-szlezyngier', 'cecylia-kowalska', 'prawdopodobne', 'Wiemy z aktów dzieci (1893–1926). Ślubu jeszcze nie znaleźliśmy; pierwsze znane dziecko ur. 1893.'),
  ('jozef-budzynski', 'feliksa-niewiadomska', 'prawdopodobne', 'Wiemy z aktu ślubu córki (1925).');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('geneteka:lekowo:1925:M:22', 'indeks: akt ślubu',
   'Ślub Karola Romana Szlezyngiera i Józefy Budzyńskiej, Lekowo 1925 (indeks Geneteki)', 1925, '22', 'lekowo-rk', 'Regimin', 'polski',
   '{"pan_mlody":{"imie":"Karol Roman","nazwisko":"Szlezyngier","ojciec":"Franciszek","matka":"Cecylia Kowalska"},
     "panna_mloda":{"imie":"Józefa","nazwisko":"Budzyńska","ojciec":"Józef","matka":"Feliksa Niewiadomska"}}',
   'http://metryki.genbaza.pl/genbaza,list,241192,1', '2026-12-29 13:19+01', 'browser',
   'Skan w genbazie (metryki.genbaza.pl), jeszcze nieoglądany. Poda wiek i miejsce urodzenia obojga.'),
  ('geneteka:radom-jan:1916:M:125', 'indeks: akt ślubu',
   'Ślub Zygmunta Szlezyngiera i Władysławy Stawowskiej, Radom 1916 (indeks Geneteki)', 1916, '125', 'radom-jan-rk', 'Radom', 'polski',
   '{"pan_mlody":{"imie":"Zygmunt","nazwisko":"Szlezyngier","ojciec":"Franciszek","matka":"Cecylia Kowalska"},"panna_mloda":{"imie":"Władysława","nazwisko":"Stawowska"}}',
   'https://metryki.genealodzy.pl/ar4-zs156-sy1916b-kt1', '2026-12-29 13:19+01', 'browser', 'Brat Karola.'),
  ('geneteka:radom-jan:1918:M:295', 'indeks: akt ślubu',
   'Ślub Zygmunta Podhajnego i Cecylii Janiny Szlezyngier, Radom 1918 (indeks Geneteki)', 1918, '295', 'radom-jan-rk', 'Radom', 'polski',
   '{"data":"1918-11-12","panna_mloda":{"imie":"Cecylja Janina","nazwisko":"Szlezyngier","ojciec":"Franciszek","matka":"Cecylja Kowalska"}}',
   null, '2026-12-29 13:19+01', 'browser', 'Siostra Karola.'),
  ('geneteka:radom-nmp:1926:M:1', 'indeks: akt ślubu',
   'Ślub Stanisława Cali i Genowefy Heleny Szlezyngier, Radom 1926 (indeks Geneteki)', 1926, '1', 'radom-nmp-rk', 'Radom', 'polski',
   '{"panna_mloda":{"imie":"Genowefa Helena","nazwisko":"Szlezyngier","ojciec":"Franciszek","matka":"Cecylia Kowalska"}}',
   'https://www.familysearch.org/ark:/61903/3:1:S3HY-67YS-TGX?i=334&wc=9TM7-C68%3A21713801%2C48550701%2C33405501&cc=1407440', '2026-12-29 13:19+01', 'browser', 'Siostra Karola.'),
  ('geneteka:staszow:1893:U:107', 'indeks: akt urodzenia',
   'Urodzenie Zygmunta Izydora Szlezengiera, Staszów 1893 (indeks Geneteki)', 1893, '107', 'staszow-rk', 'Rytwiany', 'polski',
   '{"data_ur":"1893-04-05","imie":"Zygmunt Izydor","nazwisko":"Szlezengier","ojciec":"Franciszek","matka":"Cecylia Kowalska","ksiegi":"AP Kielce Oddział w Sandomierzu"}',
   'https://metryki.genealodzy.pl/metryki.php?op=kt&ar=7&zs=0246d&sy=185&kt=1', '2026-12-29 13:25+01', 'browser', 'Brat Karola.'),
  ('geneteka:osiek:1905:U:5', 'indeks: akt urodzenia',
   'Urodzenie Antoniego Szlezengiera, Osiek 1905 (indeks Geneteki)', 1905, '5', 'osiek-rk', 'Suchowola', 'polski',
   '{"data_ur":"1905-01-16","imie":"Antoni","nazwisko":"Szlezengier","ojciec":"Franciszek","matka":"Cecylia Kowalska","ksiegi":"AP Kielce Oddział w Sandomierzu"}',
   null, '2026-12-29 13:25+01', 'browser', 'Brat Karola.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, 'prawdopodobne', v.uz
from (values
  ('geneteka:lekowo:1925:M:22', 'karol-szlezyngier', 'pan młody', 'Imię i nazwisko zgodne z pamięcią rodziny; żona Józefa Budzyńska też.'),
  ('geneteka:lekowo:1925:M:22', 'jozefa-szlezyngier', 'panna młoda', 'Imię i nazwisko rodowe zgodne z pamięcią rodziny.'),
  ('geneteka:lekowo:1925:M:22', 'franciszek-szlezyngier', 'ojciec pana młodego', 'Tylko indeks.'),
  ('geneteka:lekowo:1925:M:22', 'cecylia-kowalska', 'matka pana młodego', 'Tylko indeks.'),
  ('geneteka:lekowo:1925:M:22', 'jozef-budzynski', 'ojciec panny młodej', 'Tylko indeks.'),
  ('geneteka:lekowo:1925:M:22', 'feliksa-niewiadomska', 'matka panny młodej', 'Tylko indeks.'),
  ('geneteka:radom-jan:1916:M:125', 'franciszek-szlezyngier', 'ojciec pana młodego', 'Ta sama para rodziców co u Karola.'),
  ('geneteka:radom-jan:1916:M:125', 'cecylia-kowalska', 'matka pana młodego', 'Ta sama para rodziców co u Karola.'),
  ('geneteka:radom-jan:1918:M:295', 'franciszek-szlezyngier', 'ojciec panny młodej', 'Ta sama para rodziców co u Karola.'),
  ('geneteka:radom-jan:1918:M:295', 'cecylia-kowalska', 'matka panny młodej', 'Ta sama para rodziców co u Karola.'),
  ('geneteka:radom-nmp:1926:M:1', 'franciszek-szlezyngier', 'ojciec panny młodej', 'Ta sama para rodziców co u Karola.'),
  ('geneteka:radom-nmp:1926:M:1', 'cecylia-kowalska', 'matka panny młodej', 'Ta sama para rodziców co u Karola.'),
  ('geneteka:staszow:1893:U:107', 'franciszek-szlezyngier', 'ojciec', 'Ta sama para rodziców; nazwisko zapisane Szlezengier.'),
  ('geneteka:staszow:1893:U:107', 'cecylia-kowalska', 'matka', 'Ta sama para rodziców.'),
  ('geneteka:osiek:1905:U:5', 'franciszek-szlezyngier', 'ojciec', 'Ta sama para rodziców; nazwisko zapisane Szlezengier.'),
  ('geneteka:osiek:1905:U:5', 'cecylia-kowalska', 'matka', 'Ta sama para rodziców.')
) v(klucz, osoba, rola, uz)
join dokument d on d.klucz = v.klucz;

update pytanie set status = 'rozwiazane',
  wynik = '1925, parafia rzymskokatolicka Lekowo (Regimin, pow. ciechanowski), akt 22 (indeks Geneteki). Ślub katolicki.'
where osoba = 'karol-szlezyngier' and tresc like 'Kiedy i gdzie Karol Szlezyngier ożenił się%';

update pytanie set
  jak_sprawdzic = 'Rodzice pobrali się w 1925 r., więc Jerzy urodził się później (ok. 1926–1930). Indeksy urodzeń Radomia kończą się na 1921, Gródka i Brzeźnicy na 1920–1922: '
               || 'zapytać Lidię, odpis z USC lub księgi parafii po 1925 r. (Garbatka od 1932, Gródek, Radom).'
where osoba = 'jerzy-szlezyngier';

insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet) values
  ('karol-szlezyngier', 'Kiedy i gdzie urodził się Karol Roman Szlezyngier?',
   'Skan aktu ślubu 22/1925 w genbazie (wiek, miejsce urodzenia). Rodzina mieszkała w Rytwianach (1893) i Suchowoli (1905): parafie Staszów i Osiek, lata ok. 1894–1903.', 1),
  ('jozefa-szlezyngier', 'Skąd pochodziła Józefa Budzyńska i dlaczego ślub był w Lekowie, daleko od Radomia?',
   'Skan aktu 22/1925; Geneteka: urodzenia Budzyńskich w parafii Lekowo i okolicy ok. 1895–1905.', 2),
  ('franciszek-szlezyngier', 'Gdzie i kiedy pobrali się Franciszek Szlezyngier i Cecylia Kowalska? Skąd pochodził Franciszek?',
   'Śluby ok. 1885–1893 w okolicy Staszowa i Osieka (pisownia Szlezengier); akt urodzenia Zygmunta 107/1893 na metryki (Staszów, AP Sandomierz) poda wiek rodziców.', 1);
