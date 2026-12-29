-- Porcja 38 (29.12.2026, 22:29–23:12, praca nocna): Milewscy/Firnissowie (bez wyniku), Kowalscy i Orliccy (rodzice i dziadkowie Cecylii), Cielniakowie.
-- Odczyty skanów: badania/skany/1861-jasieniec-U-16-kowalski-orlicka.md, 1859-lewiczyn-M-9-kowalski-orlicka.md,
--   1838-lewiczyn-U-34-jakub-kowalski.md, 1832-lewiczyn-M-27-jan-kowalski-rupinska.md. Dziennik zapytań: badania/geneteka/README.md.
-- Akty z Królestwa Polskiego pisane po polsku (do 1867) mają daty w nowym stylu – bez przeliczania.
-- Wynik:
--  * Jakub Kowalski (ojciec Cecylii) ur. 15.07.1838 w Borutach (par. Lewiczyn, pow. grójecki), syn Jana i Józefy z Rupińskich;
--    ślub 06.11.1859 w Lewiczynie z Marianną Orlicką (ur. ok. 1839, córką Szymona i Ludwiki z Krawendowskich).
--    Dzieci w indeksie: Jan Wincenty 1861 Kociszew (skan: Jakub pisarz dworski, 23 l.), Marcel Rafał 1862 Tczów, Bronisława Tekla 1865 Odechów,
--    Cecylia Waleria 1866 Zakrzew, Józef Wacław 1869 Zakrzew.
--  * Jan Kowalski (ur. ok. 1807) i Józefa Rupińska (ur. ok. 1817) – ślub 25.11.1832 w Lewiczynie; ich rodzice: Błażej i Maryanna z Trynkasów
--    Kowalscy, Walenty i Karolina z Dadatków Rupińscy (ósme pokolenie od Grzegorza).
--  * Cielniakowie: ślub Grzegorza (s. Urbana i Józefy Drozd) z Maryanną Wojtal (c. Józefa i Agnieszki Piątek), Radom św. Jan 02.02.1898 (akt 41);
--    Jan ur. 05.11.1898 Radom św. Jan (akt 1266); brat Aleksander 1904–1906. To samo pochodzenie Grzegorza co w zgonie 120/1939 Wierzbica.
--  * Bez wyniku: Maria Milewska ur. 1895–1930 (śląskie, mazowieckie), Stefan Milewski ur. 1860–1910 (śląskie), Milewski × Jadwiga
--    (śląskie, mazowieckie), Firniss/Firnis (Geneteka, FamilySearch: Śląsk tylko Bytom 1886), Grobonet (Radom nie ma cmentarzy w systemie).

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, uwagi) values
  ('boruty', 'Boruty', 'wieś', null, 'grójecki', 'mazowieckie',
   'W XIX w. w parafii Lewiczyn. Tu urodził się Jakub Kowalski (akt 34/1838). Położenie gminy do sprawdzenia.'),
  ('lewiczyn', 'Lewiczyn', 'wieś', 'gmina Belsk Duży', 'grójecki', 'mazowieckie',
   'Siedziba parafii; śluby Kowalskich 1832 (akt 27) i 1859 (akt 9).'),
  ('kociszew', 'Kociszew', 'wieś', null, 'grójecki', 'mazowieckie',
   'W 1861 r. w parafii Jasieniec (pow. grójecki). Jakub Kowalski był tu pisarzem dworskim (akt 16/1861).');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:jasieniec:1861:U:16', 'akt urodzenia',
   'Akt urodzenia Jana Wincentego Kowalskiego, Jasieniec 1861 (Kociszew)', 1861, '16', 'Jasieniec rzymskokatolicka', 'Kociszew', 'polski',
   '{"data":"1861-01-21","ojciec":"Jakub Kowalski, pisarz dworski w Kociszewie, 23 l., podpisał akt","matka":"Maryanna z Orlickich, 22 l.","swiadkowie":["Jan Kowalski, karbowy, 45 l., Kociszew","Szymon Orlicki, ekonom, 50 l., Kociszew"],"chrzestni":"Karol Mieczkiewicz (?) i Maryanna Gerner (?)","skan":"014-017.jpg (7 z 44)"}',
   'https://metryki.genealodzy.pl/index.php?op=pg&id=56&sy=1861&kt=1&plik=014-017.jpg', '2026-12-29 22:52+01', 'browser',
   'Odczytane ze skanu (badania/skany/1861-jasieniec-U-16-kowalski-orlicka.md). Świadkowie noszą imiona ojców młodych z aktu ślubu 1859 – akt nie nazywa ich dziadkami.'),
  ('skan:lewiczyn:1859:M:9', 'akt ślubu',
   'Akt ślubu Jakuba Kowalskiego i Marianny Orlickiej, Lewiczyn 1859 (Grotów Dolny)', 1859, '9', 'Lewiczyn rzymskokatolicka', 'Lewiczyn', 'polski',
   '{"data":"1859-11-06","pan_mlody":"Jakub Kowalski, kawaler, dozorca gospodarstwa, 21 l., ur. w Borutach (?), mieszka w Oczesałach","rodzice_pana_mlodego":"Jan i Józefa z Rupińskich Kowalscy","panna_mloda":"Maryanna Orlicka, panna, 20 l., ur. w Piekartach (?), mieszka przy rodzicach w Grotowie Dolnym","rodzice_panny_mlodej":"Szymon i Ludwika z Krawendowskich Orliccy","swiadkowie":["Franciszek (?) Wysocki, organista w Lewiczynie, 36 l.","Feliks Mi…, karbowy z Oczesał, 40 l."],"skan":"008-009.jpg (5 z 9), karta 32"}',
   'https://metryki.genealodzy.pl/index.php?op=pg&id=65&sy=1859&kt=2&plik=008-009.jpg', '2026-12-29 22:55+01', 'browser',
   'Odczytane ze skanu (badania/skany/1859-lewiczyn-M-9-kowalski-orlicka.md). W indeksie Geneteki „Jakub Kowal” – na marginesie nazwisko przeniesione („Kowal-ski”).'),
  ('skan:lewiczyn:1838:U:34', 'akt urodzenia',
   'Akt urodzenia Jakuba Kowalskiego, Lewiczyn 1838 (Boruty)', 1838, '34', 'Lewiczyn rzymskokatolicka', 'Boruty', 'polski',
   '{"data":"1838-07-15","ojciec":"Jan Kowalski, gospodarz w Borutach, 30 l., niepiśmienny","matka":"Józefa z Rupińskich, 22 l.","swiadkowie":["Walenty Walczak, gospodarz w Grotowie, 40 l.","Andrzej Wieczorek, Boruty, 39 l."],"chrzestni":"Walenty Walczak i Maryanna Kalinowska (?)","skan":"034-039.jpg (8 z 11)"}',
   'https://metryki.genealodzy.pl/index.php?op=pg&id=65&sy=1838&kt=1&plik=034-039.jpg', '2026-12-29 22:59+01', 'browser',
   'Odczytane ze skanu (badania/skany/1838-lewiczyn-U-34-jakub-kowalski.md).'),
  ('skan:lewiczyn:1832:M:27', 'akt ślubu',
   'Akt ślubu Jana Kowalskiego i Józefy Rupińskiej, Lewiczyn 1832 (Widów)', 1832, '27', 'Lewiczyn rzymskokatolicka', 'Lewiczyn', 'polski',
   '{"data":"1832-11-25","pan_mlody":"Jan Kowalski, młodzian, 25 l., ur. w Grotowie (?), utrzymuje się z wyrobku","rodzice_pana_mlodego":"nieżyjący Błażej i Maryanna z Trynkasów (?) Kowalscy","panna_mloda":"Józefa Rupińska, panna, 15 l. 8 mies., ur. w Wilczogórze (?), mieszka przy matce w Widowie","rodzice_panny_mlodej":"nieżyjący Walenty i żyjąca Karolina z Dadatków Rupińscy","swiadkowie":["Grzegorz Kalinowski, 40 l., gospodarz w Oczesałach","Feliks Katany (?), 39 l., gospodarz w Oczesałach"],"zgoda":"ustna zgoda obecnej matki panny młodej","skan":"027.jpg (10 z 12)"}',
   'https://metryki.genealodzy.pl/index.php?op=pg&id=65&sy=1832&kt=2&plik=027.jpg', '2026-12-29 23:01+01', 'browser',
   'Odczytane ze skanu (badania/skany/1832-lewiczyn-M-27-jan-kowalski-rupinska.md). Indeks Geneteki: matka pana młodego „Marianna Trynkos”, matka panny młodej „Karolina Dadatek”.'),
  ('geneteka:radom-jan:1898:M:41', 'akt ślubu',
   'Indeks aktu ślubu Grzegorza Cielniaka i Maryanny Wojtal, Radom św. Jan 1898', 1898, '41', 'radom-jan-rk', 'Radom', 'rosyjski',
   '{"data":"1898-02-02","pan_mlody":"Grzegorz Cielniak","rodzice_pana_mlodego":"Urban, Józefa Drozd","panna_mloda":"Maryanna Wojtal","rodzice_panny_mlodej":"Józef, Agnieszka Piątek (w indeksie „Piąek”)"}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2930143', '2026-12-29 23:09+01', 'browser',
   'Tylko indeks Geneteki; skan w Szukajwarchiwach (AP Radom 58/156/0/1/81, 458 skanów) – nieprzeglądany.'),
  ('geneteka:radom-jan:1898:U:1266', 'akt urodzenia',
   'Indeks aktu urodzenia Jana Cielniaka, Radom św. Jan 1898', 1898, '1266', 'radom-jan-rk', 'Radom', 'rosyjski',
   '{"data_urodzenia":"1898-11-05","dziecko":"Jan Cielniak","ojciec":"Grzegorz","matka":"Marianna Wojtala"}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2930143', '2026-12-29 23:11+01', 'browser',
   'Tylko indeks Geneteki. Rodzeństwo w indeksie: Aleksander ur. 12.12.1904 (akt 1570/1904, Maryackie), zm. 02.02.1906 (akt 60/1906).');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne, zg_data, zg_rok, zg_miejsce, uwagi) values
  ('jan-kowalski-1807', 'Jan', 'Kowalski', null, 'M', false, '{szlezyngier}', 'pewne', null, 1807, true, null, false, null, null, null,
   'Dziadek Cecylii. W 1832 r. młodzian, 25 l., ur. w Grotowie (?), z wyrobku; syn nieżyjących Błażeja i Maryanny z Trynkasów (akt ślubu 27/1832 Lewiczyn, skan). W 1838 gospodarz w Borutach, 30 l. (akt 34/1838). Dzieci w Borutach: Jakub 1838, Józef 1841, Marianna 1850, Antonina 1853, Paweł 1855, Antoni Teofil 1858 (indeksy). Może to on był świadkiem „Jan Kowalski, karbowy, 45 l.” w Kociszewie 1861 – wiek się nie zgadza (powinien mieć ok. 53).'),
  ('jozefa-rupinska', 'Józefa', 'Kowalska', 'Rupińska', 'K', false, '{szlezyngier}', 'pewne', null, 1817, true, null, false, null, null, null,
   'Babka Cecylii. W 1832 r. panna 15 l. 8 mies. (ur. ok. III 1817) w Wilczogórze (?), mieszkała z matką w Widowie; córka nieżyjącego Walentego i Karoliny z Dadatków (akt ślubu 27/1832 Lewiczyn, skan). W 1838 r. 22 l. (akt 34/1838).'),
  ('blazej-kowalski', 'Błażej', 'Kowalski', null, 'M', false, '{szlezyngier}', 'pewne', null, null, false, null, false, null, null, null,
   'Ojciec Jana (ur. ok. 1807). W 1832 r. już nie żył (akt ślubu 27/1832 Lewiczyn, skan).'),
  ('maryanna-trynkos', 'Maryanna', 'Kowalska', 'Trynkos', 'K', false, '{szlezyngier}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Matka Jana Kowalskiego. W 1832 r. już nie żyła. Nazwisko rodowe: w akcie „z Trynkasów” (?), w indeksie Geneteki „Trynkos”.'),
  ('walenty-rupinski', 'Walenty', 'Rupiński', null, 'M', false, '{szlezyngier}', 'pewne', null, null, false, null, false, null, null, null,
   'Ojciec Józefy. W 1832 r. już nie żył (akt ślubu 27/1832 Lewiczyn, skan).'),
  ('karolina-dadatek', 'Karolina', 'Rupińska', 'Dadatek', 'K', false, '{szlezyngier}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Matka Józefy; w 1832 r. żyła, mieszkała w Widowie, ustnie zgodziła się na ślub córki (akt 27/1832 Lewiczyn, skan: „z Dadatków”). Pisownię nazwiska trzeba sprawdzić w innych aktach.'),
  ('szymon-orlicki', 'Szymon', 'Orlicki', null, 'M', false, '{szlezyngier}', 'pewne', null, 1811, true, null, false, null, null, null,
   'Ojciec Marianny. W 1859 r. mieszkał w Grotowie Dolnym (akt ślubu 9/1859 Lewiczyn, skan). Prawdopodobnie ten „Szymon Orlicki, ekonom, 50 l.” z Kociszewa, świadek chrztu wnuka w 1861 r. (akt 16/1861 Jasieniec) – stąd ur. ok. 1811. W Genetece brak jego ślubu i urodzeń dzieci.'),
  ('ludwika-krawendowska', 'Ludwika', 'Orlicka', 'Krawendowska', 'K', false, '{szlezyngier}', 'pewne', null, null, false, null, false, null, null, null,
   'Matka Marianny (akt ślubu 9/1859 Lewiczyn, skan: „z Krawendowskich”).'),
  ('urban-cielniak', 'Urban', 'Cielniak', null, 'M', false, '{szlezyngier}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Ojciec Grzegorza: indeks aktu ślubu 41/1898 Radom św. Jan i indeks aktu zgonu Grzegorza 120/1939 Wierzbica.'),
  ('jozefa-drozd', 'Józefa', 'Cielniak', 'Drozd', 'K', false, '{szlezyngier}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Matka Grzegorza: indeks aktu ślubu 41/1898 Radom św. Jan („Drozd”) i indeks aktu zgonu 120/1939 Wierzbica („Drożdż”).'),
  ('jozef-wojtal', 'Józef', 'Wojtal', null, 'M', false, '{szlezyngier}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Ojciec Maryanny: indeks aktu ślubu 41/1898 Radom św. Jan.'),
  ('agnieszka-piatek', 'Agnieszka', 'Wojtal', 'Piątek', 'K', false, '{szlezyngier}', 'niepewne', null, null, false, null, false, null, null, null,
   'Matka Maryanny: indeks aktu ślubu 41/1898 Radom św. Jan – „Agnieszka Piąek” (literówka indeksu, zapewne Piątek).');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('jakub-kowalski', 'jan-kowalski-1807', 'pewne', 'Akt urodzenia 34/1838 Lewiczyn (skan) i akt ślubu 9/1859 Lewiczyn (skan): syn Jana i Józefy z Rupińskich.'),
  ('jakub-kowalski', 'jozefa-rupinska', 'pewne', 'Akt urodzenia 34/1838 Lewiczyn (skan) i akt ślubu 9/1859 Lewiczyn (skan).'),
  ('marianna-orlicka', 'szymon-orlicki', 'pewne', 'Akt ślubu 9/1859 Lewiczyn (skan): córka Szymona i Ludwiki z Krawendowskich.'),
  ('marianna-orlicka', 'ludwika-krawendowska', 'pewne', 'Akt ślubu 9/1859 Lewiczyn (skan).'),
  ('jan-kowalski-1807', 'blazej-kowalski', 'pewne', 'Akt ślubu 27/1832 Lewiczyn (skan).'),
  ('jan-kowalski-1807', 'maryanna-trynkos', 'pewne', 'Akt ślubu 27/1832 Lewiczyn (skan); nazwisko rodowe niepewne w pisowni.'),
  ('jozefa-rupinska', 'walenty-rupinski', 'pewne', 'Akt ślubu 27/1832 Lewiczyn (skan).'),
  ('jozefa-rupinska', 'karolina-dadatek', 'pewne', 'Akt ślubu 27/1832 Lewiczyn (skan).'),
  ('grzegorz-cielniak', 'urban-cielniak', 'prawdopodobne', 'Indeksy: ślub 41/1898 Radom św. Jan i zgon 120/1939 Wierzbica – syn Urbana i Józefy Drozd/Drożdż.'),
  ('grzegorz-cielniak', 'jozefa-drozd', 'prawdopodobne', 'Jak wyżej.'),
  ('maryanna-wojtala', 'jozef-wojtal', 'prawdopodobne', 'Indeks aktu ślubu 41/1898 Radom św. Jan.'),
  ('maryanna-wojtala', 'agnieszka-piatek', 'prawdopodobne', 'Indeks aktu ślubu 41/1898 Radom św. Jan („Piąek”).');

insert into malzenstwo (a, b, data, rok, miejsce, pewnosc, uwagi) values
  ('jan-kowalski-1807', 'jozefa-rupinska', '1832-11-25', 1832, 'lewiczyn', 'pewne', 'Akt ślubu 27/1832 Lewiczyn (skan); ona miała 15 l. 8 mies.'),
  ('blazej-kowalski', 'maryanna-trynkos', null, null, null, 'pewne', 'Rodzice Jana – akt ślubu syna 27/1832.'),
  ('walenty-rupinski', 'karolina-dadatek', null, null, null, 'pewne', 'Rodzice Józefy – akt ślubu córki 27/1832.'),
  ('szymon-orlicki', 'ludwika-krawendowska', null, null, null, 'pewne', 'Rodzice Marianny – akt ślubu córki 9/1859; ich ślubu brak w Genetece (op=se: Orlicki + Krawendowska tylko 1 akt, ślub córki).'),
  ('urban-cielniak', 'jozefa-drozd', null, null, null, 'prawdopodobne', 'Rodzice Grzegorza – indeksy 1898 i 1939.'),
  ('jozef-wojtal', 'agnieszka-piatek', null, null, null, 'prawdopodobne', 'Rodzice Maryanny – indeks 1898.');

update malzenstwo set data = '1859-11-06', rok = 1859, miejsce = 'lewiczyn', pewnosc = 'prawdopodobne',
  uwagi = 'Akt ślubu 9/1859 Lewiczyn (skan): Jakub Kowalski, 21 l., i Maryanna Orlicka, 20 l. Że to rodzice Cecylii, wskazują: te same imiona i nazwiska obojga, '
       || 'jedyna taka para w indeksach mazowieckich 1835–1866 i seria dzieci 1861 Kociszew, 1862 Tczów, 1865 Odechów, 1866 Zakrzew (Cecylia), 1869 Zakrzew. '
       || 'Wieku rodziców w akcie Cecylii nie znamy (Zakrzew 1866 bez skanu online).'
where a = 'jakub-kowalski' and b = 'marianna-orlicka';

update malzenstwo set data = '1898-02-02', rok = 1898, miejsce = 'radom', pewnosc = 'prawdopodobne',
  uwagi = 'Indeks aktu ślubu 41/1898 Radom św. Jan: Grzegorz (s. Urbana i Józefy Drozd) i Maryanna Wojtal (c. Józefa i Agnieszki Piątek). Syn Jan ur. 05.11.1898.'
where a = 'grzegorz-cielniak' and b = 'maryanna-wojtala';

update osoba set ur_data = '1838-07-15', ur_rok = 1838, ur_okolo = false, ur_miejsce = 'boruty', ur_miejsce_pewne = true,
  uwagi = 'Ojciec Cecylii Kowalskiej. Ur. 15.07.1838 w Borutach, parafia Lewiczyn, syn Jana i Józefy z Rupińskich (akt 34/1838, skan). '
       || 'Ślub 06.11.1859 w Lewiczynie z Maryanną Orlicką (akt 9/1859, skan): kawaler, dozorca gospodarstwa w Oczesałach, 21 l. '
       || 'W 1861 r. pisarz dworski w Kociszewie (par. Jasieniec), umiał pisać (akt 16/1861, skan). Dzieci (indeksy): Jan Wincenty 1861 Kociszew, '
       || 'Marcel Rafał 1862 Tczów (Kroczów), Bronisława Tekla 1865 Odechów (Niedarczów Górny), Cecylia Waleria 1866 i Józef Wacław 1869 Zakrzew (Oblas). '
       || 'Często zmieniał miejsce – typowe dla oficjalisty dworskiego.'
where id = 'jakub-kowalski';

update osoba set nazwisko_rodowe = 'Orlicka', ur_rok = 1839, ur_okolo = true,
  uwagi = 'Matka Cecylii Kowalskiej. Córka Szymona i Ludwiki z Krawendowskich; w 1859 r. panna, 20 l., ur. w Piekartach (?), mieszkała z rodzicami w Grotowie Dolnym (akt ślubu 9/1859 Lewiczyn, skan). '
       || 'W 1861 r. 22 l. (akt 16/1861 Jasieniec, skan). Jej urodzenia nie ma w indeksach Geneteki.'
where id = 'marianna-orlicka';

update osoba set ur_data = '1898-11-05', ur_rok = 1898, ur_okolo = false, ur_miejsce = 'radom', ur_miejsce_pewne = true,
  uwagi = replace(uwagi, 'Daty i miejsca urodzenia nie znamy: urodzenia Wierzbicy z lat 1841–1906 nie są zindeksowane w Genetece.',
    'Ur. 05.11.1898 w Radomiu, parafia św. Jana (akt 1266/1898, indeks Geneteki: ojciec Grzegorz, matka Marianna Wojtala). Rodzice pobrali się 02.02.1898 w tej samej parafii. Brat Aleksander (1904–1906).')
where id = 'jan-cielniak';

update osoba set zg_data = '1939-12-15', zg_rok = 1939, zg_miejsce = 'wierzbica',
  uwagi = 'Ojciec Jana. Syn Urbana i Józefy z d. Drozd (Drożdż). Ślub z Maryanną Wojtal 02.02.1898, Radom św. Jan (akt 41/1898, indeks). '
       || 'Prawdopodobnie zm. 15.12.1939 w Wierzbicy (akt 120/1939, indeks: syn Urbana i Józefy z d. Drożdż – te same imiona rodziców co w akcie ślubu 1898). '
       || 'Wtedy też to on miał córki z Eleonorą z d. Mierzwa (1915, 1918), czyli Maryanna zmarła przed ok. 1914 r. Wieku w indeksach brak.'
where id = 'grzegorz-cielniak';

update osoba set nazwisko_rodowe = 'Wojtala',
  uwagi = 'Matka Jana Cielniaka. W indeksie ślubu 41/1898 Radom św. Jan „Maryanna Wojtal”, córka Józefa i Agnieszki Piątek („Piąek”). '
       || 'Synowie: Jan (1898), Aleksander (1904–1906, Maryackie). Jeśli Grzegorz ożenił się ponownie z Eleonorą Mierzwą, Maryanna zmarła przed ok. 1914 r.'
where id = 'maryanna-wojtala';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('skan:jasieniec:1861:U:16', 'jakub-kowalski', 'ojciec', 'pewne', 'Jakub Kowalski, pisarz dworski, 23 l.'),
  ('skan:jasieniec:1861:U:16', 'marianna-orlicka', 'matka', 'pewne', 'Maryanna z Orlickich, 22 l.'),
  ('skan:jasieniec:1861:U:16', 'szymon-orlicki', 'świadek', 'prawdopodobne', 'Szymon Orlicki, ekonom, 50 l. – akt nie nazywa go dziadkiem.'),
  ('skan:jasieniec:1861:U:16', 'jan-kowalski-1807', 'świadek', 'niepewne', 'Jan Kowalski, karbowy, 45 l. – wiek nie zgadza się z aktami 1832 i 1838.'),
  ('skan:lewiczyn:1859:M:9', 'jakub-kowalski', 'pan młody', 'pewne', 'Jakub Kowalski, 21 l., ur. w Borutach (?).'),
  ('skan:lewiczyn:1859:M:9', 'marianna-orlicka', 'panna młoda', 'pewne', 'Maryanna Orlicka, 20 l.'),
  ('skan:lewiczyn:1859:M:9', 'jan-kowalski-1807', 'ojciec pana młodego', 'pewne', 'Jan Kowalski.'),
  ('skan:lewiczyn:1859:M:9', 'jozefa-rupinska', 'matka pana młodego', 'pewne', 'Józefa z Rupińskich.'),
  ('skan:lewiczyn:1859:M:9', 'szymon-orlicki', 'ojciec panny młodej', 'pewne', 'Szymon Orlicki.'),
  ('skan:lewiczyn:1859:M:9', 'ludwika-krawendowska', 'matka panny młodej', 'pewne', 'Ludwika z Krawendowskich.'),
  ('skan:lewiczyn:1838:U:34', 'jakub-kowalski', 'dziecko', 'pewne', 'Jakub, ur. 15.07.1838 w Borutach.'),
  ('skan:lewiczyn:1838:U:34', 'jan-kowalski-1807', 'ojciec', 'pewne', 'Jan Kowalski, gospodarz, 30 l.'),
  ('skan:lewiczyn:1838:U:34', 'jozefa-rupinska', 'matka', 'pewne', 'Józefa z Rupińskich, 22 l.'),
  ('skan:lewiczyn:1832:M:27', 'jan-kowalski-1807', 'pan młody', 'pewne', 'Jan Kowalski, 25 l.'),
  ('skan:lewiczyn:1832:M:27', 'jozefa-rupinska', 'panna młoda', 'pewne', 'Józefa Rupińska, 15 l. 8 mies.'),
  ('skan:lewiczyn:1832:M:27', 'blazej-kowalski', 'ojciec pana młodego', 'pewne', 'Błażej, nieżyjący.'),
  ('skan:lewiczyn:1832:M:27', 'maryanna-trynkos', 'matka pana młodego', 'pewne', 'Maryanna z Trynkasów (?), nieżyjąca.'),
  ('skan:lewiczyn:1832:M:27', 'walenty-rupinski', 'ojciec panny młodej', 'pewne', 'Walenty, nieżyjący.'),
  ('skan:lewiczyn:1832:M:27', 'karolina-dadatek', 'matka panny młodej', 'pewne', 'Karolina z Dadatków, żyjąca.'),
  ('geneteka:radom-jan:1898:M:41', 'grzegorz-cielniak', 'pan młody', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:radom-jan:1898:M:41', 'maryanna-wojtala', 'panna młoda', 'prawdopodobne', 'Tylko indeks („Wojtal”).'),
  ('geneteka:radom-jan:1898:M:41', 'urban-cielniak', 'ojciec pana młodego', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:radom-jan:1898:M:41', 'jozefa-drozd', 'matka pana młodego', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:radom-jan:1898:M:41', 'jozef-wojtal', 'ojciec panny młodej', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:radom-jan:1898:M:41', 'agnieszka-piatek', 'matka panny młodej', 'niepewne', 'Tylko indeks („Piąek”).'),
  ('geneteka:radom-jan:1898:U:1266', 'jan-cielniak', 'dziecko', 'prawdopodobne', 'Tylko indeks; rodzice Grzegorz i Marianna Wojtala – zgodne z aktem ślubu 1919 i zgonu 1938.'),
  ('geneteka:radom-jan:1898:U:1266', 'grzegorz-cielniak', 'ojciec', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:radom-jan:1898:U:1266', 'maryanna-wojtala', 'matka', 'prawdopodobne', 'Tylko indeks.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update pytanie set status = 'rozwiazane',
  wynik = '29.12.2026 (porcja 38): ślub 06.11.1859 w Lewiczynie, akt 9 (skan) – Jakub Kowalski, 21 l., ur. 15.07.1838 w Borutach (akt 34/1838), syn Jana i Józefy z Rupińskich; Maryanna Orlicka, 20 l., córka Szymona i Ludwiki z Krawendowskich. Dziadkowie Jakuba: ślub 25.11.1832 Lewiczyn (akt 27).'
where id = 35;

update pytanie set status = 'rozwiazane',
  wynik = '29.12.2026 (porcja 38): ur. 05.11.1898 w Radomiu, parafia św. Jana, akt 1266/1898 (indeks Geneteki; rodzice Grzegorz i Marianna Wojtala). Skan w Szukajwarchiwach (AP Radom 58/156/0/1/81) – nieprzeglądany.'
where id = 14;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (porcja 38): indeks aktu ślubu 41/1898 Radom św. Jan – Grzegorz Cielniak, syn Urbana i Józefy Drozd, ożenił się z Maryanną Wojtal. Te same imiona rodziców co w zgonie 120/1939 Wierzbica („Drożdż”), więc identyfikacja prawdopodobna; zostaje potwierdzić wiek na skanach (1898 lub 1939).'
where id = 15;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (porcja 38, Geneteka): Maria Milewska ur. 1895–1930 (śląskie, mazowieckie) – brak córki Stefana i Jadwigi; Stefan Milewski ur. 1860–1910 w śląskim – brak; Milewski Stefan × Jadwiga – brak (śląskie 1880–1930, mazowieckie 1895–1930); jedyny ślub Stefana Milewskiego w śląskim: Sosnowiec-Pogoń 57/1922 z Marianną Dziechciarz (inna żona). Firnis/Firniss – te same 36 aktów (tylko śląskie i opolskie). FamilySearch: Firniss w 1870–1915 to głównie Badenia/Hanower; na Górnym Śląsku tylko Bytom 1886 (Gertrud Catharina, c. Josepha i Marie Sybon). Grobonet nie obejmuje cmentarzy Radomia.'
where id = 9;
