-- Porcja 54 (30.12.2026): zgon Marty Wojtalowej z Lipców (Bukówno 4/1849, skan); rodzeństwo Jana Wojtala i dzieci Jana z Petronelą (Geneteka); nazwisko rodowe matki Haliny.
insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:bukowno:1849:Z:4', 'akt zgonu', 'Akt zgonu Marty Wojtalowej, Bukówno 1849', 1849, '4', 'Bukówno', 'Młodynie', 'polski',
   '{"data_aktu":"1849-01-23","data_zgonu":"1849-01-22","zmarla":"Marta Wojtalowa, lat 80, wdowa, mieszkała przy córce","dzieci":["Jan","Maryanna"],"zglaszajacy":["Szczepan Lipiec, l. 40 (?)","Michał Wojtal, l. 50 (?)"],"skan":"Szukajwarchiwach j. 2925950, skan 17"}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2925950', '2026-12-30 11:20+01', 'browser',
   'Odczyt: badania/skany/1849-bukowno-Z-4-marta-wojtal.md'),
  ('geneteka:bukowno:1811-1847:U:wojtal', 'indeks urodzeń', 'Geneteka – urodzenia Wojtal/Wojtala w parafii Bukówno 1811–1876', null, null, 'Bukówno', 'Młodynie', 'polski',
   '{"dzieci_Mateusza_i_Marty_Lipiec":["Jan 5/1811","Wincenty 13/1814","Jakub 22/1816 (w indeksie ojciec Walenty)","Antoni 26/1817","Michał 36/1819","Marianna 10/1823"],"dzieci_Jana_i_Petroneli_Gajda":["Walenty 4/1840","Józef 2/1843","Grzegorz 3/1847"]}',
   'https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=B&w=07mz&rid=6175&search_lastname=Wojtala&from_date=1800&to_date=1900', '2026-12-30 11:06+01', 'browser',
   'Zgony dzieci Mateusza w indeksie: Feliks 4/1810, Jakub 15/1816, Antoni 33/1818, Wincenty 2/1823.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('skan:bukowno:1849:Z:4', 'marta-lipiec', 'zmarła', 'pewne', 'Marta Wojtalowa, wdowa, Młodynie, dzieci Jan i Maryanna.'),
  ('skan:bukowno:1849:Z:4', 'mateusz-wojtal', 'mąż zmarłej (nie żył)', 'pewne', 'Marta jest wdową – Mateusz zmarł przed 22.01.1849.'),
  ('skan:bukowno:1849:Z:4', 'jan-wojtala-1843', 'syn zmarłej', 'pewne', 'Wymieniony jako żyjący syn Jan.'),
  ('geneteka:bukowno:1811-1847:U:wojtal', 'jan-wojtala-1843', 'dziecko / ojciec', 'prawdopodobne', 'Rodzeństwo Jana i jego dzieci według indeksu.'),
  ('geneteka:bukowno:1811-1847:U:wojtal', 'jozef-wojtal', 'dziecko', 'prawdopodobne', 'Rodzeństwo Józefa: Walenty 1840, Grzegorz 1847.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update osoba set zg_data = '1849-01-22', zg_rok = 1849, zg_miejsce = 'mlodynie',
  uwagi = coalesce(uwagi || ' ', '') || 'Zm. 22.01.1849 Młodynie, wdowa, lat 80 wg aktu (Bukówno 4/1849, skan). Dzieci (Geneteka): Feliks †1810, Jan 1811, Wincenty 1814 †1823, Jakub 1816 †1816, Antoni 1817 †1818, Michał 1819, Marianna 1823.'
where id = 'marta-lipiec';
update osoba set uwagi = coalesce(uwagi || ' ', '') || 'Zmarł przed 22.01.1849 (żona wdową w akcie zgonu 4/1849); zgonu brak w indeksie Bukówna 1819–1910.'
where id = 'mateusz-wojtal';
update osoba set uwagi = coalesce(uwagi || ' ', '') || 'Dzieci z Petronelą Gajdą (Geneteka, Bukówno): Walenty 4/1840, Józef 2/1843, Grzegorz 3/1847. Żył 22.01.1849. Zgonu Jana i Petroneli brak w indeksie Bukówna do 1910.'
where id = 'jan-wojtala-1843';
update osoba set nazwisko_rodowe = 'Wójcik',
  uwagi = coalesce(uwagi || ' ', '') || 'Z domu Wójcik – relacja rodzinna (Grzegorz, 30.12.2026).'
where id = 'stanislawa-sikora';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 54: Marta zm. 22.01.1849 jako wdowa (skan 4/1849), żyjące dzieci Jan i Maryanna; rodzeństwo Jana z indeksu urodzeń. Zgonu Mateusza brak w indeksie 1819–1910 – zmarł zapewne 1823–1849 (szukać w skorowidzach zgonów Bukówna ok. 1824–1848, jednostki ok. 2925920–2925949). Śluby Wojtal × Lipiec i Gajda × Baczeńska przed 1810 – księgi Bukówna sprzed 1810 nie ustalone.'
where id = 54;
