-- Porcja 11: ślub Józefa Budzyńskiego i Feliksy Niewiadomskiej (Geneteka, 29.12.2026 14:50), indeks bez skanu.
-- Źródło: badania/geneteka/wyniki/S-07mz-wszystkie-budzynski-niewiadomska-1880-1895.json.
-- Dopasowanie: imiona pary, nazwisko rodowe Feliksy i oboje jej rodzice (Szymon, Marianna) zgodne z aktem zgonu 53/1920 (Lekowo).

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, uwagi) values
  ('niechodzin', 'Niechodzin', 'wieś', 'gmina Ciechanów', 'ciechanowski', 'mazowieckie',
   'W 1882 r. w parafii Ciechanów. Tu pobrali się Józef Budzyński i Feliksa Niewiadomska (akt 65/1882).');

update malzenstwo set rok = 1882, miejsce = 'niechodzin', pewnosc = 'prawdopodobne',
  uwagi = 'Akt ślubu 65/1882, parafia Ciechanów, miejscowość Niechodzin (indeks Geneteki, bez daty). Feliksa miała ok. 18 lat. '
       || 'Ok. 1890 r. rodzina już w Regiminie (parafia Lekowo).'
where a = 'jozef-budzynski' and b = 'feliksa-niewiadomska';

update osoba set
  uwagi = uwagi || ' Ślub w 1882 r. w parafii Ciechanów (Niechodzin, akt 65). Syn Józefa i Ludwiki z d. Pawłowska.'
where id = 'jozef-budzynski';

update osoba set nazwisko_rodowe = 'Iwońska',
  uwagi = 'Matka Feliksy Budzyńskiej. Z domu Iwońska (indeks aktu ślubu 65/1882, Ciechanów); imię także w akcie zgonu córki 53/1920.'
where id = 'marianna-niewiadomska';

update osoba set
  uwagi = uwagi || ' Wymieniony też w akcie ślubu córki 65/1882 (Ciechanów, Niechodzin).'
where id = 'szymon-niewiadomski';

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, uwagi) values
  ('jozef-budzynski-st', 'Józef', 'Budzyński', null, 'M', false, '{szlezyngier}', 'prawdopodobne',
   'Ojciec Józefa Budzyńskiego, dziadek Józefy (indeks aktu ślubu 65/1882, Ciechanów). Syn ur. ok. 1855–1862, więc on ok. 1810–1840.'),
  ('ludwika-pawlowska', 'Ludwika', 'Budzyńska', 'Pawłowska', 'K', false, '{szlezyngier}', 'prawdopodobne',
   'Matka Józefa Budzyńskiego, babka Józefy (indeks aktu ślubu 65/1882, Ciechanów).');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('jozef-budzynski', 'jozef-budzynski-st', 'prawdopodobne', 'Indeks aktu ślubu 65/1882, Ciechanów: ojciec Józef.'),
  ('jozef-budzynski', 'ludwika-pawlowska', 'prawdopodobne', 'Indeks aktu ślubu 65/1882, Ciechanów: matka Ludwika z d. Pawłowska.');

insert into malzenstwo (a, b, pewnosc, uwagi) values
  ('jozef-budzynski-st', 'ludwika-pawlowska', 'prawdopodobne', 'Rodzice Józefa Budzyńskiego (indeks aktu ślubu syna, 1882).');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('geneteka:ciechanow:1882:M:65', 'indeks: akt ślubu',
   'Ślub Józefa Budzyńskiego i Feliksy Niewiadomskiej, Ciechanów 1882 (indeks Geneteki)', 1882, '65', 'ciechanow-rk', 'Niechodzin', 'rosyjski',
   '{"pan_mlody":{"imie":"Józef","nazwisko":"Budzyński","ojciec":"Józef","matka":"Ludwika Pawłowska"},
     "panna_mloda":{"imie":"Feliksa","nazwisko":"Niewiadomska","ojciec":"Szymon","matka":"Marianna Iwońska"},
     "ksiegi":"AP Warszawa Oddział w Mławie"}',
   null, '2026-12-29 14:50+01', 'browser',
   'Indeks bez daty i wieku. Skan poda wiek i miejsce urodzenia obojga (prawdopodobnie GenBaza, AP Mława, Ciechanów).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, 'prawdopodobne', v.uz
from (values
  ('geneteka:ciechanow:1882:M:65', 'jozef-budzynski', 'pan młody', 'Imię, nazwisko i żona zgodne z aktami dzieci i ślubu córki (1925).'),
  ('geneteka:ciechanow:1882:M:65', 'feliksa-niewiadomska', 'panna młoda', 'Oboje rodzice (Szymon, Marianna) zgodni z jej aktem zgonu 53/1920.'),
  ('geneteka:ciechanow:1882:M:65', 'szymon-niewiadomski', 'ojciec panny młodej', 'Wymieniony w indeksie.'),
  ('geneteka:ciechanow:1882:M:65', 'marianna-niewiadomska', 'matka panny młodej', 'Wymieniona w indeksie z nazwiskiem rodowym Iwońska.'),
  ('geneteka:ciechanow:1882:M:65', 'jozef-budzynski-st', 'ojciec pana młodego', 'Wymieniony w indeksie.'),
  ('geneteka:ciechanow:1882:M:65', 'ludwika-pawlowska', 'matka pana młodego', 'Wymieniona w indeksie.')
) v(dok, osoba, rola, uz)
join dokument d on d.klucz = v.dok;

update pytanie set status = 'rozwiazane',
  wynik = 'Ślub 1882, parafia Ciechanów, Niechodzin, akt 65 (indeks). Józef: syn Józefa i Ludwiki z Pawłowskich. Feliksa: córka Szymona i Marianny z Iwońskich.'
where osoba = 'jozef-budzynski' and tresc like 'Gdzie i kiedy pobrali się Józef Budzyński%';

insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet) values
  ('jozef-budzynski', 'Skan aktu ślubu 65/1882 (Ciechanów): wiek i miejsce urodzenia Józefa i Feliksy',
   'GenBaza AP Mława, parafia Ciechanów, rocznik 1882 (za zgodą właściciela). Potem Geneteka: urodzenie Józefa ok. 1855–1862 (ojciec Józef, matka Ludwika Pawłowska) i Feliksy ok. 1863–1865 (Szymon, Marianna Iwońska).', 2);
