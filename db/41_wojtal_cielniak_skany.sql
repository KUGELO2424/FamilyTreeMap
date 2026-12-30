-- Porcja 41 (30.12.2026 rano): skan ślubu Grzegorza Cielniaka i Marianny Wojtal (Radom św. Jan 41/1898)
-- i skan jej urodzenia (Bukówno 22/1869). Odczyty: badania/skany/1898-radom-jan-M-41-cielniak-wojtal.md,
-- badania/skany/1869-bukowno-U-22-marianna-wojtal.md.
-- Wynik: Q16 rozwiązane – Marianna ur. 1869 Młodynie (par. Bukówno), 28 l. w 1898; Grzegorz ur. ok. 1873 Wierzchowiny (par. Goryń).
-- Matki obojga zmarły przed 1898 r.

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, parafia, uwagi) values
  ('mlodynie', 'Młodynie', 'wieś', 'gmina Radzanów', 'białobrzeski', 'mazowieckie', 'Bukówno',
   'W XIX w. parafia Bukówno. Dziś Młodynie Górne i Dolne; akty nie rozróżniają – położenie Młodyń Górnych. Miejsce urodzenia Marianny Wojtal (1869).'),
  ('wierzchowiny', 'Wierzchowiny', 'wieś', 'gmina Jedlińsk', 'radomski', 'mazowieckie', 'Goryń',
   'W 1898 r. podane jako parafia Goryń. Miejsce urodzenia Grzegorza Cielniaka (ok. 1873), ok. 2,5 km od Bierwiec, gdzie urodził się jego ojciec Urban.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:radom-jan:1898:M:41', 'akt ślubu',
   'Akt ślubu Grzegorza Cielniaka i Marianny Wojtal, Radom św. Jan 1898 (skan)', 1898, '41', 'radom-jan-rk', 'Radom', 'rosyjski',
   '{"data":"1898-02-02 (21 I st. st.)","pan_mlody":"Grzegorz Cielniak, kawaler, robotnik, syn Urbana i zmarłej Józefy z Drozdów, ur. Wierzchowiny, par. Goryń, 24 l.","panna_mloda":"Marianna Wojtal, panna, z Radomia, córka Józefa i zmarłej Agnieszki z Pientków (Пёнтек), ur. Młodynie, par. Bukówno, 28 l.","swiadkowie":["Wojciech Ko… (?), 24 l., robotnik","Józef Adamski (?), 23 l., kowal"],"zapowiedzi":"16, 23, 30 I 1898","skan":"AP Radom 58/156/0/1/81, skan 281 z 458"}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2930143', '2026-12-30 08:30+01', 'browser',
   'Odczytane ze skanu (badania/skany/1898-radom-jan-M-41-cielniak-wojtal.md). Potwierdza indeks geneteka:radom-jan:1898:M:41.'),
  ('skan:bukowno:1869:U:22', 'akt urodzenia',
   'Akt urodzenia Marianny Wojtal, Bukówno 1869 (Młodynie)', 1869, '22', 'Bukówno rzymskokatolicka', 'Młodynie', 'rosyjski',
   '{"data":"maj 1869 (dzień niepewny)","dziecko":"Marianna","ojciec":"Józef Wojtal, 26 (?) l., w wojsku (?)","matka":"Agnieszka z Pentków, 22 l.","zglaszajaca":"Petronela Wojtalowa, obecna przy porodzie, 52 l., z Młodyń","chrzestni":["Walenty Wojtal","Katarzyna (?) O…"],"skan":"AP Radom 58/128/0/1/51, skan 8"}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2925970', '2026-12-30 08:35+01', 'browser',
   'Odczytane ze skanu (badania/skany/1869-bukowno-U-22-marianna-wojtal.md); pismo słabe, data dzienna niepewna.');

update osoba set ur_rok = 1869, ur_okolo = false, ur_miejsce = 'mlodynie', ur_miejsce_pewne = true, pewnosc = 'pewne',
  uwagi = coalesce(uwagi || ' ', '') || 'Ur. w maju 1869 w Młodyniach, par. Bukówno (akt 22/1869, skan); w 1898 r. 28 l., ur. w Młodyniach, par. Bukówno (akt ślubu 41/1898 Radom św. Jan, skan). W akcie ślubu zapisana jako Wojtal.'
where id = 'maryanna-wojtala';

update osoba set ur_miejsce = 'wierzchowiny', ur_miejsce_pewne = true,
  uwagi = coalesce(uwagi || ' ', '') || 'Akt ślubu 41/1898 Radom św. Jan (skan): ur. we Wierzchowinach, par. Goryń, 24 l., robotnik.'
where id = 'grzegorz-cielniak';

update osoba set ur_rok = 1843, ur_okolo = true, pewnosc = 'pewne',
  uwagi = coalesce(uwagi || ' ', '') || 'W 1869 r. 26 (?) l., zapewne w wojsku (akt urodzenia córki 22/1869 Bukówno); żył w 1898 r. Zgłaszająca urodzenie Petronela Wojtalowa (52 l.) to może jego matka, a chrzestny Walenty Wojtal – brat; niepowiązani.'
where id = 'jozef-wojtal';

update osoba set nazwisko_rodowe = 'Piątek', ur_rok = 1847, ur_okolo = true, pewnosc = 'pewne',
  uwagi = coalesce(uwagi || ' ', '') || 'Nazwisko w aktach: „Pentka” (1869), „Пёнтек” = Pientek/Piątek (1898). W 1869 r. 22 l.; zmarła przed lutym 1898 („zmarłej Agnieszki”).'
where id = 'agnieszka-piatek';

update osoba set uwagi = coalesce(uwagi || ' ', '') || 'Zmarła przed lutym 1898 („zmarłej Józefy z domu Drozd”, akt ślubu syna 41/1898 Radom św. Jan, skan).'
where id = 'jozefa-drozd';

update rodzic set pewnosc = 'pewne', uzasadnienie = 'Akt ślubu 41/1898 Radom św. Jan (skan) i akt urodzenia 22/1869 Bukówno (skan).'
where dziecko = 'maryanna-wojtala';
update rodzic set pewnosc = 'pewne', uzasadnienie = coalesce(uzasadnienie || ' ', '') || 'Potwierdzone skanem aktu ślubu 41/1898 Radom św. Jan.'
where dziecko = 'grzegorz-cielniak';
update malzenstwo set pewnosc = 'pewne', data = '1898-02-02', rok = 1898, miejsce = 'radom',
  uwagi = coalesce(uwagi || ' ', '') || 'Akt 41/1898 Radom św. Jan, skan.'
where a = 'grzegorz-cielniak' and b = 'maryanna-wojtala';
update malzenstwo set pewnosc = 'pewne', uwagi = coalesce(uwagi || ' ', '') || 'Akt urodzenia córki 22/1869 Bukówno (skan): „prawowitej żony Józefa Wojtala”.'
where a = 'jozef-wojtal' and b = 'agnieszka-piatek';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('skan:radom-jan:1898:M:41', 'grzegorz-cielniak', 'pan młody', 'pewne', 'Grzegorz Cielniak, 24 l., ur. Wierzchowiny, par. Goryń.'),
  ('skan:radom-jan:1898:M:41', 'maryanna-wojtala', 'panna młoda', 'pewne', 'Marianna Wojtal, 28 l., ur. Młodynie, par. Bukówno.'),
  ('skan:radom-jan:1898:M:41', 'urban-cielniak', 'ojciec pana młodego', 'pewne', 'Urban.'),
  ('skan:radom-jan:1898:M:41', 'jozefa-drozd', 'matka pana młodego', 'pewne', 'Zmarła Józefa z domu Drozd.'),
  ('skan:radom-jan:1898:M:41', 'jozef-wojtal', 'ojciec panny młodej', 'pewne', 'Józef.'),
  ('skan:radom-jan:1898:M:41', 'agnieszka-piatek', 'matka panny młodej', 'pewne', 'Zmarła Agnieszka z domu Пёнтек.'),
  ('skan:bukowno:1869:U:22', 'maryanna-wojtala', 'dziecko', 'pewne', 'Marianna, ur. Młodynie.'),
  ('skan:bukowno:1869:U:22', 'jozef-wojtal', 'ojciec', 'pewne', 'Józef Wojtal, 26 (?) l.'),
  ('skan:bukowno:1869:U:22', 'agnieszka-piatek', 'matka', 'pewne', 'Agnieszka z Pentków, 22 l.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update pytanie set status = 'rozwiazane',
  wynik = '30.12.2026 (porcja 41): akt ślubu 41/1898 Radom św. Jan (skan): Marianna Wojtal, 28 l., ur. w Młodyniach, par. Bukówno, córka Józefa i zmarłej Agnieszki z Pientków. Akt urodzenia 22/1869 Bukówno (skan): Marianna, córka Józefa Wojtala i Agnieszki z Pentków, ur. w Młodyniach w maju 1869.'
where id = 16;
