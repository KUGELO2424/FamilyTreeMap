-- Porcja 14: Niewiadomscy i Iwińscy z Niechodzina (Geneteka, 29.12.2026 15:03–15:27), indeksy bez skanów.
-- Źródła: badania/geneteka/wyniki/S-07mz-wszystkie-niewiadomski-szymon-1830-1880.json,
--   B-07mz-wszystkie-niewiadomski-olszewska-1815-1845.json, B-07mz-wszystkie-iwinska-marianna-1825-1845.json,
--   D-07mz-wszystkie-niewiadomski-szymon-1865-1925.json, S-07mz-wszystkie-niewiadomska-marianna-1866-1885.json.
-- Bez wyniku: zgon i ślub Józefa Budzyńskiego st., zgon i powtórny ślub Ludwiki, ślub Józefa Niewiadomskiego z Józefą Olszewską,
--   ślub Jana Iwińskiego z Franciszką Dyfer, zgon Marianny Kaczorowskiej (wynik obcięty), zgon Józefa Budzyńskiego (ur. 1859) po 1925.

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, uwagi) values
  ('ujazdowek', 'Ujazdówek', 'wieś', 'gmina Ciechanów', 'ciechanowski', 'mazowieckie',
   'W 1839 r. w parafii Ciechanów, ok. 4 km od Niechodzina. Tu urodził się Szymon Niewiadomski (akt 48/1839).');

update osoba set ur_data = '1839-03-24', ur_rok = 1839, ur_okolo = false, ur_miejsce = 'ujazdowek',
  zg_rok = 1866, zg_okolo = true, zg_miejsce = 'niechodzin',
  uwagi = 'Ojciec Feliksy Budzyńskiej. Szymon Józef, ur. 24.03.1839 w Ujazdówku, parafia Ciechanów (akt 48/1839, indeks z sumariusza). '
       || 'Syn Józefa i Józefy z Olszewskich. Ślub w 1860 r. w Ciechanowie (Niechodzin, akt 14) z Marianną Iwińską. '
       || 'Prawdopodobnie zmarł w 1866 r. w Niechodzinie (akt zgonu 58/1866, indeks bez wieku i rodziców); '
       || 'pewne jest, że nie żył w 1871 r., gdy Marianna jako wdowa wyszła ponownie za mąż.'
where id = 'szymon-niewiadomski';

update osoba set nazwisko_rodowe = 'Iwińska', ur_data = '1839-07-28', ur_rok = 1839, ur_okolo = false, ur_miejsce = 'niechodzin',
  uwagi = 'Matka Feliksy Budzyńskiej. Marianna Anna Iwińska (w 1882 r. zapisana jako Iwońska), ur. 28.07.1839 w Niechodzinie, parafia Ciechanów (akt 110/1839, indeks z sumariusza). '
       || 'Córka Jana i Franciszki (z d. Dyfer według aktu urodzenia, Bazylak według aktu ślubu z 1871 r. – do sprawdzenia na skanie). '
       || '1° 1860 Szymon Niewiadomski (Ciechanów, akt 14); 2° 1871 jako wdowa Antoni Kaczorowski (Ciechanów, Niechodzin, akt 28). '
       || 'Żyła w 1882 r. (wymieniona w akcie ślubu córki). Zgonu nie znaleziono.'
where id = 'marianna-niewiadomska';

update osoba set
  uwagi = uwagi || ' Ojciec zmarł prawdopodobnie w 1866 r., gdy miała ok. roku; od 1871 r. ojczymem był Antoni Kaczorowski.'
where id = 'feliksa-niewiadomska';

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, uwagi) values
  ('jozef-niewiadomski', 'Józef', 'Niewiadomski', null, 'M', false, '{szlezyngier}', 'prawdopodobne',
   'Ojciec Szymona Niewiadomskiego (akty 48/1839 i 14/1860, Ciechanów, indeksy). W 1839 r. w Ujazdówku. Ur. ok. 1790–1818.'),
  ('jozefa-olszewska', 'Józefa', 'Niewiadomska', 'Olszewska', 'K', false, '{szlezyngier}', 'prawdopodobne',
   'Matka Szymona Niewiadomskiego (akty 48/1839 i 14/1860, Ciechanów, indeksy).'),
  ('jan-iwinski', 'Jan', 'Iwiński', null, 'M', false, '{szlezyngier}', 'prawdopodobne',
   'Ojciec Marianny Iwińskiej (akty 110/1839, 14/1860, 28/1871, Ciechanów, indeksy). W 1839 r. w Niechodzinie. Ur. ok. 1790–1818.'),
  ('franciszka-dyfer', 'Franciszka', 'Iwińska', 'Dyfer', 'K', false, '{szlezyngier}', 'prawdopodobne',
   'Matka Marianny Iwińskiej. Nazwisko rodowe niepewne: Dyfer w indeksie aktu urodzenia 110/1839, Bazylak w indeksie aktu ślubu 28/1871. Rozstrzygnie skan.'),
  ('antoni-kaczorowski', 'Antoni', 'Kaczorowski', null, 'M', false, '{szlezyngier}', 'prawdopodobne',
   'Drugi mąż Marianny z Iwińskich, ojczym Feliksy. Syn Wojciecha i Katarzyny z d. Kordalska. Ślub 1871, Ciechanów (Niechodzin, akt 28).');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('szymon-niewiadomski', 'jozef-niewiadomski', 'prawdopodobne', 'Indeksy aktów 48/1839 i 14/1860, Ciechanów: ojciec Józef.'),
  ('szymon-niewiadomski', 'jozefa-olszewska', 'prawdopodobne', 'Indeksy aktów 48/1839 i 14/1860, Ciechanów: matka Józefa z d. Olszewska.'),
  ('marianna-niewiadomska', 'jan-iwinski', 'prawdopodobne', 'Indeksy aktów 110/1839, 14/1860 i 28/1871, Ciechanów: ojciec Jan.'),
  ('marianna-niewiadomska', 'franciszka-dyfer', 'prawdopodobne', 'Indeksy aktów 110/1839, 14/1860 i 28/1871: matka Franciszka (nazwisko rodowe rozbieżne: Dyfer/Bazylak).');

insert into malzenstwo (a, b, pewnosc, uwagi) values
  ('jozef-niewiadomski', 'jozefa-olszewska', 'prawdopodobne', 'Rodzice Szymona (1839). Ślubu nie ma w indeksie Geneteki 1810–1839.'),
  ('jan-iwinski', 'franciszka-dyfer', 'prawdopodobne', 'Rodzice Marianny (1839). Ślubu nie ma w indeksie Geneteki 1810–1839.'),
  ('antoni-kaczorowski', 'marianna-niewiadomska', 'prawdopodobne', 'Akt ślubu 28/1871, Ciechanów, Niechodzin (indeks): Marianna jako wdowa Niewiadomska z d. Iwińska.');

update malzenstwo set rok = 1860, miejsce = 'niechodzin', pewnosc = 'prawdopodobne',
  uwagi = 'Akt ślubu 14/1860, parafia Ciechanów, Niechodzin (indeks bez daty). Oboje mieli ok. 21 lat. Małżeństwo zakończyła śmierć Szymona (prawdopodobnie 1866).'
where a = 'szymon-niewiadomski' and b = 'marianna-niewiadomska';

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('geneteka:ciechanow:1839:U:48', 'indeks: akt urodzenia',
   'Urodzenie Szymona Józefa Niewiadomskiego, Ciechanów 1839 (indeks Geneteki)', 1839, '48', 'ciechanow-rk', 'Ujazdówek', 'polski',
   '{"data_ur":"1839-03-24","imie":"Szymon Józef","nazwisko":"Niewiadomski","ojciec":"Józef","matka":"Józefa Olszewska","uwagi":"z sumariusza 1835-1842"}',
   null, '2026-12-29 15:13+01', 'browser', null),
  ('geneteka:ciechanow:1839:U:110', 'indeks: akt urodzenia',
   'Urodzenie Marianny Anny Iwińskiej, Ciechanów 1839 (indeks Geneteki)', 1839, '110', 'ciechanow-rk', 'Niechodzin', 'polski',
   '{"data_ur":"1839-07-28","imie":"Marianna Anna","nazwisko":"Iwińska","ojciec":"Jan","matka":"Franciszka Dyfer","uwagi":"z sumariusza 1835-1842"}',
   null, '2026-12-29 15:17+01', 'browser', null),
  ('geneteka:ciechanow:1860:M:14', 'indeks: akt ślubu',
   'Ślub Szymona Niewiadomskiego i Marianny Iwińskiej, Ciechanów 1860 (indeks Geneteki)', 1860, '14', 'ciechanow-rk', 'Niechodzin', 'polski',
   '{"pan_mlody":{"imie":"Szymon","nazwisko":"Niewiadomski","ojciec":"Józef","matka":"Józefa Olszewska"},"panna_mloda":{"imie":"Marianna","nazwisko":"Iwińska","ojciec":"Jan","matka":"Franciszka"}}',
   null, '2026-12-29 15:11+01', 'browser', null),
  ('geneteka:ciechanow:1866:Z:58', 'indeks: akt zgonu',
   'Zgon Szymona Niewiadomskiego, Ciechanów 1866 (indeks Geneteki)', 1866, '58', 'ciechanow-rk', 'Niechodzin', 'polski',
   '{"imie":"Szymon","nazwisko":"Niewiadomski"}',
   null, '2026-12-29 15:21+01', 'browser', 'Indeks bez wieku, rodziców i żony. Skan potwierdzi, czy to ojciec Feliksy.'),
  ('geneteka:ciechanow:1871:M:28', 'indeks: akt ślubu',
   'Ślub Antoniego Kaczorowskiego i Marianny Niewiadomskiej z d. Iwińskiej, Ciechanów 1871 (indeks Geneteki)', 1871, '28', 'ciechanow-rk', 'Niechodzin', 'rosyjski',
   '{"pan_mlody":{"imie":"Antoni","nazwisko":"Kaczorowski","ojciec":"Wojciech","matka":"Katarzyna Kordalska"},"panna_mloda":{"imie":"Marianna","nazwisko":"Niewiadomska","nazwisko_rodowe":"Iwińska","ojciec":"Jan","matka":"Franciszka Bazylak"}}',
   null, '2026-12-29 15:23+01', 'browser', 'Matka panny młodej tu z d. Bazylak; w akcie urodzenia 110/1839 Dyfer.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz
from (values
  ('geneteka:ciechanow:1860:M:14', 'szymon-niewiadomski', 'pan młody', 'prawdopodobne', 'Para i wieś zgodne z aktami urodzenia (1865) i ślubu (1882) Feliksy.'),
  ('geneteka:ciechanow:1860:M:14', 'marianna-niewiadomska', 'panna młoda', 'prawdopodobne', 'Iwińska = Iwońska z aktu 65/1882.'),
  ('geneteka:ciechanow:1860:M:14', 'jozef-niewiadomski', 'ojciec pana młodego', 'prawdopodobne', 'Wymieniony w indeksie.'),
  ('geneteka:ciechanow:1860:M:14', 'jozefa-olszewska', 'matka pana młodego', 'prawdopodobne', 'Wymieniona w indeksie.'),
  ('geneteka:ciechanow:1860:M:14', 'jan-iwinski', 'ojciec panny młodej', 'prawdopodobne', 'Wymieniony w indeksie.'),
  ('geneteka:ciechanow:1860:M:14', 'franciszka-dyfer', 'matka panny młodej', 'prawdopodobne', 'Wymieniona w indeksie (bez nazwiska rodowego).'),
  ('geneteka:ciechanow:1839:U:48', 'szymon-niewiadomski', 'dziecko', 'prawdopodobne', 'Imię, nazwisko i oboje rodzice zgodni z aktem ślubu 14/1860.'),
  ('geneteka:ciechanow:1839:U:48', 'jozef-niewiadomski', 'ojciec', 'prawdopodobne', 'Wymieniony w indeksie.'),
  ('geneteka:ciechanow:1839:U:48', 'jozefa-olszewska', 'matka', 'prawdopodobne', 'Wymieniona w indeksie.'),
  ('geneteka:ciechanow:1839:U:110', 'marianna-niewiadomska', 'dziecko', 'prawdopodobne', 'Imię, nazwisko, rodzice (Jan, Franciszka) i wieś zgodni z aktami ślubu 1860 i 1871.'),
  ('geneteka:ciechanow:1839:U:110', 'jan-iwinski', 'ojciec', 'prawdopodobne', 'Wymieniony w indeksie.'),
  ('geneteka:ciechanow:1839:U:110', 'franciszka-dyfer', 'matka', 'prawdopodobne', 'Wymieniona w indeksie z nazwiskiem rodowym Dyfer.'),
  ('geneteka:ciechanow:1866:Z:58', 'szymon-niewiadomski', 'zmarły', 'niepewne', 'Ta sama wieś; indeks bez wieku i rodziców. Wspiera to powtórny ślub wdowy w 1871 r.'),
  ('geneteka:ciechanow:1871:M:28', 'marianna-niewiadomska', 'panna młoda (wdowa)', 'prawdopodobne', 'Niewiadomska z d. Iwińska, córka Jana i Franciszki, Niechodzin.'),
  ('geneteka:ciechanow:1871:M:28', 'antoni-kaczorowski', 'pan młody', 'prawdopodobne', 'Wymieniony w indeksie.'),
  ('geneteka:ciechanow:1871:M:28', 'jan-iwinski', 'ojciec panny młodej', 'prawdopodobne', 'Wymieniony w indeksie.'),
  ('geneteka:ciechanow:1871:M:28', 'franciszka-dyfer', 'matka panny młodej', 'niepewne', 'W indeksie z d. Bazylak – rozbieżność z aktem 110/1839.')
) v(dok, osoba, rola, p, uz)
join dokument d on d.klucz = v.dok;

update pytanie set status = 'rozwiazane',
  wynik = 'Ślub 1860, Ciechanów, Niechodzin, akt 14 (indeks). Szymon ur. 24.03.1839 Ujazdówek (akt 48), syn Józefa i Józefy z Olszewskich; '
       || 'Marianna ur. 28.07.1839 Niechodzin (akt 110), córka Jana i Franciszki. Szymon zm. prawdopodobnie 1866 (akt 58), Marianna 2° 1871 Antoni Kaczorowski.'
where osoba = 'szymon-niewiadomski' and tresc like 'Ślub Szymona Niewiadomskiego%';

update pytanie set
  jak_sprawdzic = jak_sprawdzic || ' Sprawdzone 29.12.2026 bez wyniku: zgony Budzyński Józef 1855–1860, śluby Budzyński Józef + Pawłowska 1825–1858, '
               || 'Budzyńska Ludwika (śluby 1858–1875, zgony 1858–1915), wszystko w mazowieckim. Zostają skany ksiąg Lekowa 1858–1859 i Sulerzyża.'
where osoba = 'jozef-budzynski-st' and tresc like 'Zgon Józefa Budzyńskiego%';

insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet) values
  ('franciszka-dyfer', 'Nazwisko rodowe Franciszki, matki Marianny Iwińskiej: Dyfer czy Bazylak?',
   'Skany: akt urodzenia 110/1839 i akt ślubu 28/1871, parafia Ciechanów (GenBaza AP Mława lub metryki, za zgodą właściciela).', 3),
  ('feliksa-niewiadomska', 'Rodzeństwo Feliksy: czy Józefa Szelkowska z d. Niewiadomska (zm. 1899 Ciechanów, akt 243, córka Szymona i Marianny) to jej siostra?',
   'Geneteka: urodzenia Niewiadomski + Iwińska 1860–1866 (Ciechanów); ślub Szelkowski + Niewiadomska.', 3);
