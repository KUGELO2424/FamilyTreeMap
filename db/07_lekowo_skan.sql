-- Porcja 07: skan aktu ślubu 22/1925, parafia Lekowo (GenBaza, AP Mława), odczytany 29.12.2026.
-- Pełny odczyt: badania/skany/1925-lekowo-M-22-szlezyngier-budzynska.md.
-- Skan potwierdza indeks Geneteki z porcji 06, więc pewność rośnie do 'pewne'.

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, uwagi) values
  ('tursko-wielkie', 'Tursko Wielkie', 'wieś', 'gmina Osiek', 'staszowski', 'świętokrzyskie',
   'W 1900 r. w parafii Niekrasów. Tu urodził się Karol Roman Szlezyngier (akt ślubu 22/1925).');

update osoba set ur_rok = 1900, ur_okolo = true, ur_miejsce = 'tursko-wielkie', ur_miejsce_pewne = true, pewnosc = 'pewne',
  uwagi = 'Akt ślubu 22/1925 (Lekowo, skan): 25 lat, urodzony w Tursku Wielkim, parafia Niekrasów, w 1925 r. mieszkał w Warszawie (parafia św. Stanisława). '
       || 'Zawód częściowo nieczytelny („k… technikiem”?). Syn Franciszka i Cecylii z d. Kowalska. '
       || 'Rodzeństwo: Zygmunt Izydor (ur. 1893 w Rytwianach), Cecylia Janina, Genowefa Helena, Antoni (ur. 1905 w Suchowoli).'
where id = 'karol-szlezyngier';

update osoba set ur_rok = 1907, ur_okolo = true, ur_miejsce = 'regimin', ur_miejsce_pewne = true, pewnosc = 'pewne',
  uwagi = 'Akt ślubu 22/1925 (Lekowo, skan): 18 lat, urodzona i mieszkająca w Regiminie przy ojcu stolarzu. Córka Józefa Budzyńskiego i zmarłej Feliksy z d. Niewiadomska.'
where id = 'jozefa-szlezyngier';

update osoba set pewnosc = 'pewne',
  uwagi = 'Ojciec Karola. Pisany też Szlezengier. Mieszkał w Rytwianach (1893), Tursku Wielkim (ok. 1900), Suchowoli koło Osieka (1905); '
       || 'w 1925 r. prawdopodobnie żył (akt ślubu syna nie pisze „zmarły”).'
where id = 'franciszek-szlezyngier';

update osoba set pewnosc = 'pewne',
  uwagi = 'Matka Karola. Ta sama para rodziców w pięciu aktach dzieci (1893–1926). W 1925 r. prawdopodobnie żyła.'
where id = 'cecylia-kowalska';

update osoba set pewnosc = 'pewne',
  uwagi = 'Ojciec Józefy. Stolarz w Regiminie; żył w 1925 r. i był obecny przy ślubie córki (ustne zezwolenie, bo była niepełnoletnia).'
where id = 'jozef-budzynski';

update osoba set pewnosc = 'pewne', zg_rok = null,
  uwagi = 'Matka Józefy. Zmarła przed 24.05.1925 („niegdy Feliksy” w akcie ślubu córki). Zgon szukać w parafii Lekowo ok. 1907–1925.'
where id = 'feliksa-niewiadomska';

update rodzic set pewnosc = 'pewne', uzasadnienie = 'Akt ślubu 22/1925, Lekowo (skan).'
where dziecko in ('karol-szlezyngier', 'jozefa-szlezyngier')
  and rodzic in ('franciszek-szlezyngier', 'cecylia-kowalska', 'jozef-budzynski', 'feliksa-niewiadomska');

update malzenstwo set data = '1925-05-24', rok = 1925, miejsce = 'regimin', pewnosc = 'pewne',
  uwagi = 'Akt 22/1925, parafia rzymskokatolicka Lekowo (akt zapisany przy Regiminie). Zapowiedzi w Lekowie i w Warszawie u św. Stanisława. Skan w GenBazie.'
where a = 'karol-szlezyngier' and b = 'jozefa-szlezyngier';

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:lekowo:1925:M:22', 'akt ślubu',
   'Akt ślubu Karola Romana Szlezyngiera i Józefy Budzyńskiej, Lekowo 1925', 1925, '22', 'lekowo-rk', 'Regimin', 'polski',
   '{"data":"1925-05-24","godzina":"13","swiadkowie":["Ignacy Balcerek (?), organista, 36 lat","Stanisław Ogłódzki (?), kościelny, 41 lat"],
     "pan_mlody":{"imie":"Karol Roman","nazwisko":"Szlezyngier","stan":"kawaler","zawod":"k… technik (?)","wiek":25,"urodzony":"Tursko Wielkie, parafia Niekrasów","zamieszkaly":"Warszawa, parafia św. Stanisława","ojciec":"Franciszek","matka":"Cecylia z Kowalskich"},
     "panna_mloda":{"imie":"Józefa","nazwisko":"Budzyńska","stan":"panna","wiek":18,"urodzona":"Regimin","zamieszkala":"Regimin, przy ojcu stolarzu","ojciec":"Józef, stolarz","matka":"Feliksa z Niewiadomskich (zm.)"},
     "zapowiedzi":["1925-04-19","1925-04-26","1925-05-03"],"umowa_przedslubna":false,"udzielil":"ks. Antoni Gutkowski, proboszcz Lekowa",
     "archiwum":"AP Mława (AP_Mława-76), Lekowo_145, księga 1925 MZ, strona 13 (plik _012_al)"}',
   'Akt po polsku, tłumaczenie niepotrzebne. Streszczenie: 24 maja 1925 r. w Lekowie, w obecności świadków Ignacego Balcerka (?) i Stanisława Ogłódzkiego (?), '
   || 'zawarto małżeństwo między Karolem Romanem Szlezyngierem, kawalerem, lat 25, urodzonym w Tursku Wielkim (parafia Niekrasów), mieszkającym w Warszawie '
   || '(parafia św. Stanisława), synem Franciszka i Cecylii z Kowalskich, a Józefą Budzyńską, panną, lat 18, urodzoną i mieszkającą w Regiminie przy ojcu stolarzu, '
   || 'córką Józefa i zmarłej Feliksy z Niewiadomskich. Ojciec panny młodej ustnie zezwolił na ślub. Ślubu udzielił ks. Antoni Gutkowski.',
   'https://genbaza.pl/metryki/8xr8tnd0an/ap-mlawa-76/lekowo-145/1925-mz/13',
   '2026-12-29 13:45+01', 'browser',
   'Skan przeglądany online w Chrome właściciela, nie pobrany (GenBaza, fot. Wawrzyniec Myśliński). Pełny odczyt: badania/skany/1925-lekowo-M-22-szlezyngier-budzynska.md.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, 'pewne', v.uz
from (values
  ('karol-szlezyngier', 'pan młody', 'Imię, nazwisko i żona zgodne z pamięcią rodziny; wiek 25 lat, ur. w Tursku Wielkim.'),
  ('jozefa-szlezyngier', 'panna młoda', 'Imię i nazwisko rodowe zgodne z pamięcią rodziny; wiek 18 lat, ur. w Regiminie.'),
  ('franciszek-szlezyngier', 'ojciec pana młodego', 'Wymieniony w akcie.'),
  ('cecylia-kowalska', 'matka pana młodego', 'Wymieniona w akcie z nazwiskiem rodowym.'),
  ('jozef-budzynski', 'ojciec panny młodej', 'Wymieniony w akcie; stolarz, obecny przy ślubie.'),
  ('feliksa-niewiadomska', 'matka panny młodej', 'Wymieniona w akcie jako zmarła („niegdy”).')
) v(osoba, rola, uz)
join dokument d on d.klucz = 'skan:lekowo:1925:M:22';

update pytanie set status = 'rozwiazane',
  wynik = 'Ok. 1899–1900 w Tursku Wielkim, parafia Niekrasów (akt ślubu 22/1925, skan: 25 lat). Akt urodzenia jeszcze nieodnaleziony.'
where osoba = 'karol-szlezyngier' and tresc = 'Kiedy i gdzie urodził się Karol Roman Szlezyngier?';

update pytanie set status = 'rozwiazane',
  wynik = 'Z Regiminu (parafia Lekowo): tam się urodziła ok. 1907 i mieszkała przy ojcu stolarzu. Ślub w parafii panny młodej, jak było przyjęte.'
where osoba = 'jozefa-szlezyngier' and tresc like 'Skąd pochodziła Józefa Budzyńska%';

update pytanie set
  jak_sprawdzic = 'Rodzice pobrali się 24.05.1925 w Lekowie; Karol mieszkał wtedy w Warszawie (par. św. Stanisława), Józefa w Regiminie. '
               || 'Jerzy mógł się urodzić w Warszawie, w Regiminie albo w okolicy Kozienic, ok. 1926–1930. Zapytać Lidię; księgi po 1925 r. (Warszawa św. Stanisław, Lekowo, Gródek, Garbatka od 1932).'
where osoba = 'jerzy-szlezyngier';

insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet) values
  ('karol-szlezyngier', 'Akt urodzenia Karola Romana Szlezyngiera (Tursko Wielkie, ok. 1899–1900)',
   'Geneteka (29.12.2026): indeks urodzeń Niekrasowa (rid 9) obejmuje 1895–1904, ale jest skrócony (bez rodziców) i nie ma w nim nazwiska Szlezyngier ani podobnych; w całym świętokrzyskim 1885–1912 też nie. '
   || 'Metryki.genealodzy.pl (zespół 0243d) nie mają skanów z 1899–1900. Zostają: GenBaza (AP_Sandomierz-24), szukajwarchiwach.gov.pl, FamilySearch (logowanie właściciela), kancelaria parafii Niekrasów. '
   || 'Możliwe też, że chrzest był w sąsiedniej parafii (Osiek, Połaniec, Tursko) albo że wiek w akcie ślubu jest przybliżony.', 2),
  ('jozefa-szlezyngier', 'Akt urodzenia Józefy Budzyńskiej (Regimin, ok. 1906–1907) i zgon jej matki Feliksy',
   'Geneteka: parafia Lekowo, urodzenia Budzyńskich 1905–1908, zgony 1907–1925.', 2),
  ('karol-szlezyngier', 'Kiedy Karol i Józefa przenieśli się z Warszawy i Regimina w okolice Garbatki?',
   'Urodzenie Jerzego, spisy mieszkańców, pamięć rodziny (Lidia).', 2);
