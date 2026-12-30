-- Porcja 45 (30.12.2026 rano): Karol Klimer i Maryanna Wietrzyńska – Geneteka (S Klimer 1795–1830, S Wietrzyńska 1805–1825, Z Klimer 1809–1880).
--  * Ślubu Karola z Maryanną brak. Jest ślub Karola Klimera z Elżbietą Lakierowicz, Borów (par. Odechów), 25.01.1809 – możliwe pierwsze małżeństwo; nie łączę.
--  * Anna Klimer, córka Karola i Maryanny Wietrzyńskiej, zm. 19.04.1825 Tymienica (Ciepielów 32/1825) – siostra Romualda (może bliźniaczka).
--  * Józefa Klimer, córka Romana i Karoliny, 1 rok, zm. 14.07.1852 Seredzice Bliższe (Iłża 171/1852) – nowe dziecko Romana.
--  * Kandydatka na Maryannę: Marianna Klimer, 90 l., wdowa, zm. 25.05.1879 Wójtowski Młyn (Iłża 250/1879) – rodzice Romualda w 1844 r. mieszkali „na Wójtostwie”. Nie łączę.
--  * Zgonu Karola Klimera w indeksach (mazowieckie) brak; przed 1879 wdowa.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('geneteka:ciepielow:1825:Z:32', 'indeks zgonów', 'Indeks: zgon Anny Klimer, Ciepielów 1825 (Tymienica)', 1825, '32', 'Ciepielów rzymskokatolicka', 'Tymienica', 'polski',
   '{"data_zgonu":"1825-04-19","zmarla":"Anna Klimer","ojciec":"Karól","matka":"Maryanna Wietrzyńska"}',
   'https://metryki.genealodzy.pl/metryki.php?op=kt&ar=5&zs=2842d&sy=1825c&kt=1', '2026-12-30 09:02+01', 'browser', 'Geneteka, Z, mazowieckie, Klimer 1809–1880. Skanu nie oglądano.'),
  ('geneteka:ilza:1852:Z:171', 'indeks zgonów', 'Indeks: zgon Józefy Klimer, Iłża 1852 (Seredzice Bliższe)', 1852, '171', 'Iłża rzymskokatolicka', 'Seredzice Bliższe', 'polski',
   '{"data_zgonu":"1852-07-14","zmarla":"Józefa Klimer, 1 rok","ojciec":"Roman","matka":"Karolina"}',
   null, '2026-12-30 09:02+01', 'browser', 'Geneteka, Z, mazowieckie, Klimer 1809–1880. Bez linku do skanu.'),
  ('geneteka:ilza:1879:Z:250', 'indeks zgonów', 'Indeks: zgon Marianny Klimer, wdowy, Iłża 1879 (Wójtowski Młyn)', 1879, '250', 'Iłża rzymskokatolicka', 'Wójtowski Młyn', 'polski',
   '{"data_zgonu":"1879-05-25","zmarla":"Marianna Klimer, 90 l., wdowa","rodzice":"w indeksie brak"}',
   null, '2026-12-30 09:02+01', 'browser', 'Geneteka, Z, mazowieckie, Klimer 1809–1880. Kandydatka na Maryannę z Wietrzyńskich – nie połączona. Skan: AP Radom 58/441/0 (Iłża, od 1876), jednostka nieustalona.');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne, zg_data, zg_rok, zg_miejsce, uwagi) values
  ('anna-klimer-1825', 'Anna', 'Klimer', null, 'K', false, '{szlezyngier}', 'prawdopodobne', null, 1825, true, 'tymienica', false, '1825-04-19', 1825, 'tymienica',
   'Córka Karola i Maryanny Wietrzyńskiej, zm. 19.04.1825 Tymienica (indeks Ciepielów 32/1825). Wieku w indeksie brak – może bliźniaczka Romualda (ur. 05.02.1825).'),
  ('jozefa-klimer-1851', 'Józefa', 'Klimer', null, 'K', false, '{szlezyngier}', 'prawdopodobne', null, 1851, true, null, false, '1852-07-14', 1852, null,
   'Córka Romana i Karoliny, zm. 14.07.1852 w Seredzicach Bliższych (par. Iłża), 1 rok (indeks Iłża 171/1852).');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('anna-klimer-1825', 'karol-klimer', 'prawdopodobne', 'Indeks Ciepielów Z 32/1825: rodzice Karól i Maryanna Wietrzyńska, Tymienica – jak przy urodzeniu Romualda.'),
  ('anna-klimer-1825', 'marianna-wietrzynska', 'prawdopodobne', 'Jak wyżej.'),
  ('jozefa-klimer-1851', 'roman-klimer', 'prawdopodobne', 'Indeks Iłża Z 171/1852: rodzice Roman i Karolina, Seredzice Bliższe – tam ur. 1853 Jan, syn Romana i Karoliny z Siwierskich.'),
  ('jozefa-klimer-1851', 'karolina-siwierska', 'prawdopodobne', 'Jak wyżej.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('geneteka:ciepielow:1825:Z:32', 'anna-klimer-1825', 'zmarła', 'prawdopodobne', 'Anna Klimer.'),
  ('geneteka:ciepielow:1825:Z:32', 'karol-klimer', 'ojciec', 'prawdopodobne', 'Karól.'),
  ('geneteka:ciepielow:1825:Z:32', 'marianna-wietrzynska', 'matka', 'prawdopodobne', 'Maryanna Wietrzyńska.'),
  ('geneteka:ilza:1852:Z:171', 'jozefa-klimer-1851', 'zmarła', 'prawdopodobne', 'Józefa Klimer, 1 rok.'),
  ('geneteka:ilza:1852:Z:171', 'roman-klimer', 'ojciec', 'prawdopodobne', 'Roman.'),
  ('geneteka:ilza:1852:Z:171', 'karolina-siwierska', 'matka', 'prawdopodobne', 'Karolina.'),
  ('geneteka:ilza:1879:Z:250', 'marianna-wietrzynska', 'zmarła (kandydatka)', 'niepewne', 'Marianna Klimer, wdowa, 90 l. (ur. ok. 1789), Wójtowski Młyn – rodzice Romualda w 1844 r. „na Wójtostwie”. Brak imion rodziców i męża w indeksie.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update osoba set uwagi = uwagi || ' Porcja 45: córka Anna zm. 1825 Tymienica. Ślubu z Maryanną w indeksach brak; 25.01.1809 w Borowie (par. Odechów) Karol Klimer wziął ślub z Elżbietą Lakierowicz, a 28.10.1809 zmarła tam Rozalia, 2-dniowa córka Karola – możliwe pierwsze małżeństwo, nie łączę. Zgonu Karola w indeksach mazowieckich brak; w 1879 Marianna Klimer była wdową.'
where id = 'karol-klimer';
update osoba set uwagi = uwagi || ' Porcja 45: kandydatka – Marianna Klimer, wdowa, 90 l., zm. 25.05.1879 Wójtowski Młyn, par. Iłża (indeks 250/1879); zgodne miejsce („na Wójtostwie” 1844). Do potwierdzenia skanem (rodzice/mąż).'
where id = 'marianna-wietrzynska';
update osoba set uwagi = uwagi || ' Porcja 45: córka Józefa zm. 1852 Seredzice Bliższe (1 rok).' where id = 'roman-klimer';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' 30.12.2026 (porcja 45): ślubu Klimer × Wietrzyńska w Genetece brak (S 1795–1830); Wietrzyńscy liczni w Tymienicy (par. Ciepielów) i Zajączkowie (par. Chotcza). Kandydatka na zgon Maryanny: Iłża 250/1879, Wójtowski Młyn, 90 l. – sprawdzić skan (AP Radom 58/441/0). Zgonu Karola brak.'
where osoba = 'karol-klimer' and status = 'otwarte';
