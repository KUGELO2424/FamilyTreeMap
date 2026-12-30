-- Porcja 44 (30.12.2026 rano): ślub Romana (Romualda) Klimera i Karoliny Siewierskiej – Krzyżanowice 6/1844 (skan FamilySearch),
-- urodzenie Romualda – Ciepielów 22/1825 (indeks Geneteki). Odczyt: badania/skany/1844-krzyzanowice-M-6-klimer-siewierska.md.

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, uwagi) values
  ('tymienica', 'Tymienica', 'wieś', 'gmina Chotcza', 'lipski', 'mazowieckie',
   'W 1825 r. w parafii Ciepielów. Tu ur. Romuald (Roman) Klimer. Dziś Tymienica Stara i Nowa; punkt z Nominatim (Tymienica, Tymienica Stara).');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:krzyzanowice:1844:M:6', 'akt ślubu',
   'Akt ślubu Romualda Klimera i Karoliny Siewierskiej, Krzyżanowice 1844 (Trupienie)', 1844, '6', 'Krzyżanowice rzymskokatolicka', 'Krzyżanowice', 'polski',
   '{"data":"1844-11-27","pan_mlody":"Romuald Klimer, młodzian, młynarz w Trupieniu, syn Karola i Maryanny z Wietrzyńskich, ur. Tymienica par. Ciepielów, 20 l.","panna_mloda":"Karolina Siewierska, panna, 16 l., córka Franciszka i Petroneli z …(?) Siewierskich, młynarzy w Trupieniu, tamże urodzona","swiadkowie":["Adam W…ski (?), 70 (?) l.","Stanisław W… (?), młynarz na Wójtostwie, 36 l."],"zapowiedzi":"10, 17, 24 XI 1844","skan":"FamilySearch, Krzyżanowice Marriages 1826–1858, obraz 102 z 184"}',
   'https://www.familysearch.org/ark:/61903/3:1:939V-5VS4-9', '2026-12-30 09:05+01', 'browser',
   'Odczytane ze skanu (badania/skany/1844-krzyzanowice-M-6-klimer-siewierska.md). Nazwisko matki panny młodej nieczytelne: indeks „Nobis”, akt 41/1893 „Dębska”.'),
  ('geneteka:ciepielow:1825:U:22', 'indeks urodzeń',
   'Indeks: urodzenie Romualda Klimera, Ciepielów 1825 (Tymienica)', 1825, '22', 'Ciepielów rzymskokatolicka', 'Tymienica', 'polski',
   '{"data_urodzenia":"1825-02-05","dziecko":"Romuald Klimer","ojciec":"Karól","matka":"Maryanna Wietrzyńska","skan":"metryki.genealodzy.pl, AP Kielce, Ciepielów 1825a"}',
   'https://metryki.genealodzy.pl/metryki.php?op=kt&ar=5&zs=2842d&sy=1825a&kt=1', '2026-12-30 09:10+01', 'browser',
   'Geneteka, B, mazowieckie, Klimer 1815–1835. Skanu nie oglądano. W tym samym zapytaniu: Karolina Klimer ur. 01.11.1819 Borów, par. Odechów, córka Karola i Marianny Wietrzyńskiej.');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne, zg_data, zg_rok, zg_miejsce, uwagi) values
  ('karol-klimer', 'Karol', 'Klimer', null, 'M', false, '{szlezyngier}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Ojciec Romualda (Romana). 1844: sztelmach (?) na Wójtostwie (?). Dzieci: Karolina ur. 1819 Borów (par. Odechów), Romuald ur. 1825 Tymienica (par. Ciepielów).'),
  ('marianna-wietrzynska', 'Maryanna', 'Klimer', 'Wietrzyńska', 'K', false, '{szlezyngier}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Matka Romualda (Romana): „Maryanny z Wietrzyńskich” (akt ślubu 6/1844 Krzyżanowice, skan; indeks urodzenia 22/1825 Ciepielów).');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('roman-klimer', 'karol-klimer', 'prawdopodobne', 'Akt ślubu 6/1844 Krzyżanowice (skan): syn Karola i Maryanny z Wietrzyńskich; indeks 22/1825 Ciepielów. Tożsamość Romuald = Roman – patrz uwagi przy osobie.'),
  ('roman-klimer', 'marianna-wietrzynska', 'prawdopodobne', 'Jak wyżej.');

insert into malzenstwo (a, b, data, rok, miejsce, pewnosc, uwagi) values
  ('karol-klimer', 'marianna-wietrzynska', null, null, null, 'prawdopodobne', 'Rodzice Romualda (akt 6/1844) i Karoliny (indeks Odechów 1819). Ślub przed 1819 – nie szukany.');

update osoba set ur_data = '1825-02-05', ur_rok = 1825, ur_okolo = false, ur_miejsce = 'tymienica', ur_miejsce_pewne = true,
  uwagi = uwagi || ' 30.12.2026 (porcja 44): w aktach jako Romuald. Ślub 27.11.1844 Krzyżanowice (akt 6, skan): młynarz w Trupieniu, 20 l., ur. w Tymienicy par. Ciepielów, syn Karola i Maryanny z Wietrzyńskich. Urodzenie 05.02.1825 Tymienica (indeks 22/1825 Ciepielów; skanu nie oglądano). Wiek w akcie zgonu (38) zaniżony o ok. 2 lata. Siostra (prawdopodobnie) Karolina ur. 1819 Borów, par. Odechów.'
where id = 'roman-klimer';

update osoba set ur_rok = 1828, ur_okolo = true,
  uwagi = uwagi || ' 30.12.2026 (porcja 44): ślub 27.11.1844 Krzyżanowice (akt 6, skan): panna, 16 l., córka Franciszka i Petroneli, młynarzy w Trupieniu, „tamże urodzona”. Indeks Geneteki dopisuje ur. Pakosław (206/1828 Iłża) – nie sprawdzane. Nazwisko matki: „Nobis” (indeks 1844) czy „Dębska” (akt 1893) – nierozstrzygnięte.'
where id = 'karolina-siwierska';

update osoba set uwagi = uwagi || ' 1844: młynarz w Trupieniu (akt ślubu córki 6/1844 Krzyżanowice).' where id = 'franciszek-siwirski';
update osoba set uwagi = uwagi || ' W akcie ślubu córki 6/1844 Krzyżanowice nazwisko nieczytelne, indeks Geneteki: „Nobis”.' where id = 'petronela-debska';

update malzenstwo set data = '1844-11-27', rok = 1844,
  uwagi = 'Ślub 27.11.1844 we wsi Krzyżanowice (akt 6/1844, skan FamilySearch): Romuald Klimer, 20 l., i Karolina Siewierska, 16 l., oboje z Trupienia. '
       || 'Akt zgonu Romana 23/1865 Odechów (skan): „owdowiałą żonę Karolinę z Siwierskich”.'
where a = 'roman-klimer' and b = 'karolina-siwierska';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('skan:krzyzanowice:1844:M:6', 'roman-klimer', 'pan młody', 'prawdopodobne', 'Romuald Klimer, młynarz, 20 l.; żona Karolina Siewierska, córka Franciszka i Petroneli – zgodne z aktami 1865 i 1893.'),
  ('skan:krzyzanowice:1844:M:6', 'karolina-siwierska', 'panna młoda', 'prawdopodobne', 'Karolina Siewierska, 16 l., córka Franciszka i Petroneli.'),
  ('skan:krzyzanowice:1844:M:6', 'karol-klimer', 'ojciec pana młodego', 'prawdopodobne', 'Karol Klimer.'),
  ('skan:krzyzanowice:1844:M:6', 'marianna-wietrzynska', 'matka pana młodego', 'prawdopodobne', 'Maryanna z Wietrzyńskich.'),
  ('skan:krzyzanowice:1844:M:6', 'franciszek-siwirski', 'ojciec panny młodej', 'prawdopodobne', 'Franciszek Siewierski, młynarz w Trupieniu.'),
  ('skan:krzyzanowice:1844:M:6', 'petronela-debska', 'matka panny młodej', 'prawdopodobne', 'Petronela z …(?) – nazwisko nieczytelne.'),
  ('geneteka:ciepielow:1825:U:22', 'roman-klimer', 'dziecko', 'prawdopodobne', 'Romuald, ur. 05.02.1825 Tymienica; zgodne z aktem 6/1844 (miejsce, rodzice).'),
  ('geneteka:ciepielow:1825:U:22', 'karol-klimer', 'ojciec', 'prawdopodobne', 'Karól.'),
  ('geneteka:ciepielow:1825:U:22', 'marianna-wietrzynska', 'matka', 'prawdopodobne', 'Maryanna Wietrzyńska.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet, status) values
  ('karolina-siwierska', 'Jak brzmiało nazwisko panieńskie matki Karoliny Siewierskiej – Nobis czy Dębska? Gdzie urodziła się Karolina (Pakosław 1828?)',
   'Geneteka/Metryki: Iłża 206/1828 (urodzenie Karoliny, skan); ślub Franciszka Siewierskiego z Petronelą ok. 1820–1828 (Iłża, Krzyżanowice).', 2, 'otwarte'),
  ('karol-klimer', 'Skąd pochodzili Karol Klimer i Maryanna Wietrzyńska? Kiedy i gdzie wzięli ślub?',
   'Geneteka S: Klimer + Wietrzyńska ok. 1810–1819 (Odechów, Ciepielów, okolice); zgony Karola i Maryanny po 1844.', 2, 'otwarte');
