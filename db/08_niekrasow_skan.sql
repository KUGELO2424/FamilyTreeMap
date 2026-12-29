-- Porcja 08: skan aktu urodzenia 102/1899, parafia Niekrasów (GenBaza, AP Sandomierz), odczytany 29.12.2026.
-- Pełny odczyt: badania/skany/1899-niekrasow-U-102-karol-roman-szlezyngier.md.
-- Geneteka nie ma tego aktu pod nazwiskiem Szlezyngier; znaleziony przez skorowidz w samej księdze.

update osoba set ur_data = '1899-08-09', ur_rok = 1899, ur_okolo = false, ur_miejsce = 'tursko-wielkie', ur_miejsce_pewne = true, pewnosc = 'pewne',
  uwagi = 'Akt urodzenia 102/1899 (Niekrasów, skan): ur. 28 lipca / 9 sierpnia 1899 r. o 2 w nocy w Tursku, ochrzczony 4/16 września 1899 r. '
       || 'przez ks. Szymona Nowickiego, chrzestni Feliks (?) Kozłowski i Bronisława Kamieńska. '
       || 'Akt ślubu 22/1925 (Lekowo, skan): 25 lat, urodzony w Tursku Wielkim, w 1925 r. mieszkał w Warszawie (parafia św. Stanisława). '
       || 'Zawód częściowo nieczytelny („k… technikiem”?). Syn Franciszka i Cecylii z d. Kowalska. '
       || 'Rodzeństwo: Zygmunt Izydor (ur. 1893 w Rytwianach), Cecylia Janina, Genowefa Helena, Antoni (ur. 1905 w Suchowoli).'
where id = 'karol-szlezyngier';

update osoba set ur_rok = 1864, ur_okolo = true,
  uwagi = 'Ojciec Karola. Pisany też Szlezengier; w akcie 102/1899 sam podpisał się po polsku „Franiszek Szlezingier” (zapis w nawiasie). '
       || 'W 1899 r. 35 lat, nauczyciel szkoły w Tursku, umiał pisać (podpisał akt). '
       || 'Mieszkał w Rytwianach (1893), Tursku (1899), Suchowoli koło Osieka (1905); w 1925 r. prawdopodobnie żył (akt ślubu syna nie pisze „zmarły”).'
where id = 'franciszek-szlezyngier';

update osoba set ur_rok = 1866, ur_okolo = true,
  uwagi = 'Matka Karola. W akcie 102/1899 „Cecylia z Kowalskich”, 33 lata. Ta sama para rodziców w pięciu aktach dzieci (1893–1926). W 1925 r. prawdopodobnie żyła.'
where id = 'cecylia-kowalska';

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:niekrasow:1899:U:102', 'akt urodzenia',
   'Akt urodzenia Karola Romana Szlezyngiera, Niekrasów 1899', 1899, '102', 'niekrasow-rk', 'Tursko', 'rosyjski',
   '{"data_aktu":"1899-09-16","data_aktu_jul":"1899-09-04","godzina_aktu":"17",
     "dziecko":{"imiona":"Karol Roman","plec":"M","urodzony":"1899-08-09","urodzony_jul":"1899-07-28","godzina":"2 w nocy","miejsce":"Tursko"},
     "ojciec":{"imie":"Franciszek","nazwisko":"Szlezyngier (ros. Шлезингер; pol. w nawiasie: Franiszek Szlezingier)","wiek":35,"zawod":"nauczyciel szkoły w Tursku","podpisal":true},
     "matka":{"imie":"Cecylia","nazwisko_rodowe":"Kowalska","wiek":33},
     "swiadkowie":["Jan Szada (?), 48 lat, rolnik z Turska","Józef Żywa (?), 60 lat, rolnik z Turska"],
     "chrzestni":["Feliks (?) Kozłowski","Bronisława Kamieńska"],
     "chrzcil":"ks. Szymon Nowicki, miejscowy proboszcz",
     "skorowidz":"poz. 136: Шлезингеръ Карлъ Романъ, akt 102",
     "archiwum":"AP Kielce Oddział w Sandomierzu (AP_Sandomierz-24), Niekrasów_243, księga 1899, plik 026 (strona 27 z 74), prawa strona"}',
   'Tłumaczenie z rosyjskiego: Działo się w Niekrasowie 4 (16) września 1899 r. o godz. 5 po południu. Stawił się Franciszek Szlezyngier (Franiszek Szlezingier), '
   || 'lat 35, nauczyciel szkoły w Tursku, w obecności Jana Szady (?), lat 48, i Józefa Żywy (?), lat 60, rolników zamieszkałych w Tursku, i okazał Nam dziecię płci męskiej, '
   || 'oświadczając, że urodziło się ono w Tursku 28 lipca (9 sierpnia) bieżącego roku o godz. 2 w nocy z jego prawowitej żony Cecylii z Kowalskich, lat 33. '
   || 'Dziecięciu temu na Chrzcie Świętym, odprawionym dziś przez ks. Szymona Nowickiego, miejscowego proboszcza, nadano imiona Karol Roman, '
   || 'a chrzestnymi byli Feliks (?) Kozłowski i Bronisława Kamieńska. Akt ten stawiającemu i świadkom przeczytany, przez Nas i ojca dziecka podpisany.',
   'https://genbaza.pl/metryki/qxq1x2p0pg/ap-sandomierz-24/niekrasow-243/1899/27',
   '2026-12-29 14:08+01', 'browser',
   'Skan przeglądany online w Chrome właściciela, nie pobrany (GenBaza). Data podwójna: kalendarz juliański (cerkiewny) i gregoriański; obowiązuje gregoriańska. '
   || 'Pełny odczyt: badania/skany/1899-niekrasow-U-102-karol-roman-szlezyngier.md.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, 'pewne', v.uz
from (values
  ('karol-szlezyngier', 'dziecko', 'Imiona Karol Roman, miejsce Tursko i rodzice zgodne z aktem ślubu 22/1925; rok zgodny z wiekiem 25 lat w 1925 r.'),
  ('franciszek-szlezyngier', 'ojciec', 'Zgłaszający, 35 lat, nauczyciel w Tursku; podpisał akt.'),
  ('cecylia-kowalska', 'matka', 'Cecylia z Kowalskich, 33 lata.')
) v(osoba, rola, uz)
join dokument d on d.klucz = 'skan:niekrasow:1899:U:102';

update rodzic set uzasadnienie = 'Akt ślubu 22/1925, Lekowo (skan) i akt urodzenia 102/1899, Niekrasów (skan).'
where dziecko = 'karol-szlezyngier' and rodzic in ('franciszek-szlezyngier', 'cecylia-kowalska');

update pytanie set status = 'rozwiazane',
  wynik = 'Akt 102/1899, Niekrasów (skan w GenBazie, AP Sandomierz): ur. 9.08.1899 w Tursku, ochrzczony 16.09.1899. '
       || 'Geneteka go nie ma pod tym nazwiskiem (indeks skrócony); znaleziony w skorowidzu księgi, poz. 136 „Шлезингеръ”.'
where osoba = 'karol-szlezyngier' and tresc like 'Akt urodzenia Karola Romana Szlezyngiera%';

update pytanie set
  jak_sprawdzic = coalesce(jak_sprawdzic || ' ', '')
               || 'Nowy trop (akt 102/1899): Franciszek był w 1899 r. nauczycielem szkoły w Tursku, ur. ok. 1864. Nauczyciele w Królestwie często przenosili się z posadą: '
               || 'szukać ślubu ok. 1888–1893 w okolicy Staszowa i Osieka, a pochodzenia także dalej (spisy nauczycieli, Dzienniki Urzędowe, księgi skorowidzów w GenBazie).'
where osoba = 'franciszek-szlezyngier' and tresc like 'Gdzie i kiedy pobrali się Franciszek%';
