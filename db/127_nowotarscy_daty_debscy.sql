-- Porcja 127 (31.12.2026, 18:34–19:00): daty w gałęzi Nowotarskich – Geneteka (ręcznie, co ≥120 s).
-- Znalezione: urodzenie Ewy Dębskiej (Wrzos 1904) i ślub jej rodziców Andrzeja Dębskiego i Zofii Idzikowskiej (Wrzos 1891).
-- Bez wyniku (zapisane w badania/geneteka/wyniki/): Jan Malik (s. Jakuba i Katarzyny Safarz/Szafarz) 1880–1902; Helena Wrona (c. Franciszka i Marii Brzozowskiej);
--   Rozalia Kusz (Krzeszów) 1880–1898; Apolonia Dębińska (podlaskie 1820–1836); Dębiński × Dramińska; Nowotarski × Sozańska / × Gabryelowicz (tylko znany ślub 1855).
-- Stanisław Cieślik (ur. 1921): jedyny kandydat w indeksie to akt 76/1921 Sucha Poduchowna (Jan × Rozalia Wiącek) – za mało zgodnych danych, nie wpisujemy.

update osoba set ur_data = '1904-09-11', ur_rok = 1904, ur_okolo = false, ur_miejsce = 'wirowek', ur_miejsce_pewne = true,
  uwagi = uwagi || ' Porcja 127: urodzona 11.09.1904 w Wirówku, par. Wrzos (akt 112/1904, w indeksie także „Dembska”) – przy ślubie w 1920 r. miała 16 lat.'
where id = 'ewa-malik';

update malzenstwo set rok = 1891, miejsce = 'wrzos', pewnosc = 'prawdopodobne',
  uwagi = 'Ślub w parafii Wrzos 1891, akt 12 (Geneteka). Andrzej – syn Antoniego i Marianny ze Zdralów; Zofia – córka Józefa i Magdaleny z Koziełów.'
where a = 'andrzej-debski' and b = 'zofia-debska-idzikowska';

update osoba set uwagi = coalesce(uwagi || ' ', '') || 'Porcja 127: syn Antoniego Dębskiego i Marianny z domu Zdral; ślub z Zofią Idzikowską 1891 w parafii Wrzos (akt 12).'
where id = 'andrzej-debski';
update osoba set uwagi = coalesce(uwagi || ' ', '') || 'Porcja 127: córka Józefa Idzikowskiego i Magdaleny z domu Kozieł; ślub z Andrzejem Dębskim 1891 w parafii Wrzos (akt 12).'
where id = 'zofia-debska-idzikowska';

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, pobrano, tryb_pozyskania, uwagi) values
  ('geneteka:wrzos:1904:U:112', 'indeks: akt urodzenia', 'Geneteka: urodzenie Ewy Dębskiej, Wrzos 112/1904', 1904, '112', 'Wrzos', 'Wirówek', 'polski',
   '{"dziecko":"Ewa Dębska (Dembska)","data_urodzenia":"11.09.1904","ojciec":"Andrzej","matka":"Zofia Idzikowska","ksiegi":"Archiwum Państwowe w Radomiu"}', null,
   'https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=B&w=07mz&rid=B&search_lastname=D%C4%99bska&search_name=Ewa&search_lastname2=Idzikowska&from_date=1890&to_date=1905', '2026-12-31 18:35+01', 'browser',
   'Sam indeks. Ta sama miejscowość (Wir/Wirówek), parafia i rodzice co w akcie ślubu z Janem Malikiem (1920).'),
  ('geneteka:wrzos:1891:S:12', 'indeks: akt ślubu', 'Geneteka: ślub Andrzeja Dębskiego i Zofii Idzikowskiej, Wrzos 12/1891', 1891, '12', 'Wrzos', null, 'polski',
   '{"pan_mlody":"Andrzej Dębski, syn Antoniego i Marianny Zdral","panna_mloda":"Zofia Idzikowska, córka Józefa i Magdaleny Kozieł"}', null,
   'https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=S&w=07mz&rid=S&search_lastname=D%C4%99bski&search_name=Andrzej&search_lastname2=Idzikowska&search_name2=Zofia', '2026-12-31 18:37+01', 'browser',
   'Sam indeks. Ta sama para i parafia co rodzice Ewy Dębskiej (ur. 1904, ślub 1920).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz from dokument d join (values
  ('geneteka:wrzos:1904:U:112', 'ewa-malik', 'dziecko', 'prawdopodobne', 'Ewa Dębska, c. Andrzeja i Zofii Idzikowskiej, Wirówek.'),
  ('geneteka:wrzos:1904:U:112', 'andrzej-debski', 'ojciec', 'prawdopodobne', 'Ojciec dziecka.'),
  ('geneteka:wrzos:1904:U:112', 'zofia-debska-idzikowska', 'matka', 'prawdopodobne', 'Matka dziecka.'),
  ('geneteka:wrzos:1891:S:12', 'andrzej-debski', 'pan młody', 'prawdopodobne', 'Andrzej Dębski, s. Antoniego i Marianny Zdral.'),
  ('geneteka:wrzos:1891:S:12', 'zofia-debska-idzikowska', 'panna młoda', 'prawdopodobne', 'Zofia Idzikowska, c. Józefa i Magdaleny Kozieł.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 127: urodzeń Jarosławia/Laszek z ok. 1880 i 1905–1913 brak w Genetece. AGAD 301 sygn. 1169 to księga chrztów Rozdołu ok. 1850–1872 (skan 0097 = 1857, 0160 = 1871), sygn. 1170 od 1873 – jeśli Kazimierz urodził się w Rozdole, będzie tam; rodzina mieszkała jednak w Chodorowie od 1860.'
where id = 90;

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 127: w Genetece para Nowotarski–Sozańska: 0 aktów; Nowotarski–Gabryelowicz: tylko ślub 1855. Rodzice Apolonii (Dębiński × Dramińska) w indeksach nieobecni (podlaskie, mazowieckie).'
where id = 91;
