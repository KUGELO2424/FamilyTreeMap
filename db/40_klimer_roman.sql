-- Porcja 40 (29.12.2026, 23:37–23:53, praca nocna): Klimerowie i Wojtalowie.
-- Odczyty: badania/skany/1893-kowala-M-41-jablonski-klimer.md, badania/skany/1865-odechow-Z-23-roman-klimer.md.
-- Wynik:
--  * Q18: Karolina z Siwirskich Klimer, która w 1893 r. wyszła w Kowali za Konstantego Jabłońskiego, była wdową po Romanie zmarłym 22.03.1865;
--    akt zgonu 23/1865 Odechów: Roman Klimer, młynarz, 38 l., zm. 22.03.1865 w Kowalkowie, żona Karolina z Siwierskich. To matka Feliksa.
--    Karolina ur. ok. 1830 (63 l. w 1893), córka Franciszka i Petroneli z Dębskich Siwirskich, urodzona w parafii Iłża (?).
--  * Rodzeństwo Feliksa: Jan 1853 (Iłża), Antonina 1856–1862, Katarzyna 1864–1865.
--  * Wojtalowie: jedyna kandydatka na Maryannę z ślubu 1898 – Marianna Wojtal ur. 1869 w Młodyniach (par. Bukówno), córka Józefa i Agnieszki „Pentki”
--    (indeks; Pentka ≈ Piątek?). Nie łączę – tylko w pytaniu 16.
--  * Bez wyniku: ślub Romana Klimera (S 1840–1865), urodzenie Romana (B 1818–1835), Siwierski + Dębska, ślub Józefa Wojtala z Agnieszką.

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, uwagi) values
  ('kowalkow', 'Kowalków', 'wieś', 'gmina Kazanów', 'zwoleński', 'mazowieckie',
   'W 1865 r. w parafii Odechów. Tu zmarł Roman Klimer, młynarz (akt 23/1865). Położenie: jedyny Kowalków w mazowieckim w Nominatim, ok. 5 km od Odechowa.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:kowala:1893:M:41', 'akt ślubu',
   'Akt ślubu Konstantego Jabłońskiego i Karoliny z Siwirskich Klimer, Kowala 1893 (Parznica)', 1893, '41', 'Kowala rzymskokatolicka', 'Kowala', 'rosyjski',
   '{"pan_mlody":"Konstanty Jabłoński, wdowiec, syn Wojciecha i Joanny z Chyłkowskich, 74 (?) l.","panna_mloda":"Karolina z Siwirskich Klimer, wdowa po Romanie Klimerze zm. 22 III 1865, córka Franciszka i Petroneli z Dębskich Siwirskich, ur. w parafii Iłża (?), mieszka przy krewnych w Parznicy (?), 63 l.","swiadkowie":["Izydor Ciesik (?), kowal, 31 l.","Stanisław O… (?), 34 l."],"skan":"041-044.jpg (12 z 19)"}',
   'https://metryki.genealodzy.pl/index.php?op=pg&id=858&sy=1893&kt=2&plik=041-044.jpg', '2026-12-29 23:43+01', 'browser',
   'Odczytane ze skanu (badania/skany/1893-kowala-M-41-jablonski-klimer.md). Data śmierci pierwszego męża zgadza się z aktem zgonu 23/1865 Odechów.'),
  ('skan:odechow:1865:Z:23', 'akt zgonu',
   'Akt zgonu Romana Klimera, Odechów 1865 (Kowalków)', 1865, '23', 'Odechów rzymskokatolicka', 'Kowalków', 'polski',
   '{"data_zgonu":"1865-03-22","zmarly":"Roman Klimer, młynarz, 38 l.","wdowa":"Karolina z Siwierskich","miejsce":"Kowalków","rodzice":"nie podano","skan":"021-028.jpg (5 z 16)"}',
   'https://metryki.genealodzy.pl/index.php?op=pg&id=840&sy=1865&kt=3&plik=021-028.jpg', '2026-12-29 23:46+01', 'browser',
   'Odczytane ze skanu (badania/skany/1865-odechow-Z-23-roman-klimer.md).');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne, zg_data, zg_rok, zg_miejsce, uwagi) values
  ('franciszek-siwirski', 'Franciszek', 'Siwirski', null, 'M', false, '{szlezyngier}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Ojciec Karoliny (akt ślubu 41/1893 Kowala, skan).'),
  ('petronela-debska', 'Petronela', 'Siwirska', 'Dębska', 'K', false, '{szlezyngier}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Matka Karoliny (akt ślubu 41/1893 Kowala, skan: „z Dębskich”).');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('karolina-siwierska', 'franciszek-siwirski', 'prawdopodobne', 'Akt ślubu 41/1893 Kowala (skan); że to ta sama Karolina co matka Feliksa – patrz uzasadnienie przy osobie.'),
  ('karolina-siwierska', 'petronela-debska', 'prawdopodobne', 'Jak wyżej.');

insert into malzenstwo (a, b, data, rok, miejsce, pewnosc, uwagi) values
  ('franciszek-siwirski', 'petronela-debska', null, null, null, 'prawdopodobne', 'Rodzice Karoliny – akt ślubu córki 41/1893 Kowala.');

update osoba set ur_rok = 1827, ur_okolo = true, zg_data = '1865-03-22', zg_rok = 1865, zg_miejsce = 'kowalkow', pewnosc = 'pewne',
  uwagi = 'Ojciec Feliksa. Młynarz. Zm. 22.03.1865 w Kowalkowie, parafia Odechów, 38 l. (akt 23/1865, skan; rodziców nie podano). '
       || 'Żona Karolina z Siwierskich. Dzieci (indeksy): Jan ur. 29.05.1853 Seredzice Bliższe (par. Iłża), Antonina ur. 30.05.1856 Iłża (zm. 1862 Czerwona, par. Wielgie), '
       || 'Feliks ur. ok. 1861 w Wierzbicy, Katarzyna ur. 1864 Kowalków (zm. 1865). Ślubu i urodzenia Romana brak w Genetece (mazowieckie).'
where id = 'roman-klimer';

update osoba set ur_rok = 1830, ur_okolo = true, pewnosc = 'prawdopodobne',
  uwagi = 'Matka Feliksa („Karoliny z Siwierskich”, akt 44/1895). Żona Romana Klimera, młynarza (akt zgonu 23/1865 Odechów). '
       || 'Jako wdowa po Romanie zmarłym 22.03.1865 wyszła 1893 r. w Kowali za Konstantego Jabłońskiego (akt 41/1893, skan): 63 l., córka Franciszka i Petroneli z Dębskich, '
       || 'ur. w parafii Iłża (?), mieszkała w Parznicy (?). Zgodność daty śmierci męża co do dnia łączy oba akty.'
where id = 'karolina-siwierska';

update malzenstwo set pewnosc = 'pewne',
  uwagi = coalesce(uwagi || ' ', '') || 'Akt zgonu Romana 23/1865 Odechów (skan): „owdowiałą żonę Karolinę z Siwierskich”. Dzieci od 1853 r. (Iłża) – ślub ok. 1850–1852, w indeksach brak.'
where a = 'roman-klimer' and b = 'karolina-siwierska';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('skan:odechow:1865:Z:23', 'roman-klimer', 'zmarły', 'pewne', 'Roman Klimer, młynarz, 38 l.'),
  ('skan:odechow:1865:Z:23', 'karolina-siwierska', 'wdowa', 'pewne', 'Karolina z Siwierskich.'),
  ('skan:kowala:1893:M:41', 'karolina-siwierska', 'panna młoda', 'prawdopodobne', 'Karolina z Siwirskich Klimer, wdowa po Romanie zm. 22 III 1865, 63 l.'),
  ('skan:kowala:1893:M:41', 'roman-klimer', 'wymieniony', 'prawdopodobne', 'Zmarły pierwszy mąż Karoliny, data śmierci zgodna z aktem 23/1865.'),
  ('skan:kowala:1893:M:41', 'franciszek-siwirski', 'ojciec panny młodej', 'prawdopodobne', 'Franciszek Siwirski.'),
  ('skan:kowala:1893:M:41', 'petronela-debska', 'matka panny młodej', 'prawdopodobne', 'Petronela z Dębskich.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update pytanie set status = 'rozwiazane',
  wynik = '29.12.2026 (porcja 40): tak. Skan aktu 41/1893 Kowala: Karolina z Siwirskich Klimer, 63 l., wdowa po Romanie zm. 22 III 1865, córka Franciszka i Petroneli z Dębskich. Skan aktu zgonu 23/1865 Odechów: Roman Klimer, młynarz, 38 l., zm. 22 III 1865 w Kowalkowie, żona Karolina z Siwierskich.'
where id = 18;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (porcje 38–40): ślub z Grzegorzem 02.02.1898 Radom św. Jan (akt 41, indeks: „Maryanna Wojtal”, córka Józefa i Agnieszki Piątek). Jedyna kandydatka w indeksach mazowieckich: Marianna Wojtal ur. 1869 Młodynie, par. Bukówno (akt 22/1869), córka Józefa i Agnieszki „Pentka” – do potwierdzenia wiekiem w skanie ślubu 1898 (Szukajwarchiwach, AP Radom 58/156/0/1/81). Ślubu Józefa Wojtala z Agnieszką w indeksach brak.'
where id = 16;
