-- Porcja 10: Budzyńscy z Regimina (Geneteka, 29.12.2026 14:43–14:45), indeks bez skanów.
-- Źródła: badania/geneteka/wyniki/B-07mz-wszystkie-budzynski-niewiadomska-1895-1915.json,
--         D-07mz-wszystkie-budzynska-feliksa-1906-1925.json.
-- Dopasowanie: ta sama para rodziców (Józef i Feliksa z Niewiadomskich), ta sama parafia i wieś co w akcie ślubu 22/1925 (skan).

update osoba set ur_rok = 1906, ur_okolo = true, ur_miejsce_pewne = false,
  uwagi = 'Akt urodzenia 4/1906, Lekowo (indeks Geneteki; miejscowość w indeksie: Lekowo, w akcie ślubu: urodzona w Regiminie). '
       || 'Niski numer aktu znaczy, że urodziła się na przełomie 1905 i 1906 r.; w maju 1925 r. podano 18 lat. '
       || 'Akt ślubu 22/1925 (Lekowo, skan): mieszkała w Regiminie przy ojcu stolarzu. Córka Józefa Budzyńskiego i Feliksy z d. Niewiadomska. '
       || 'Rodzeństwo (indeks): Janina (ok. 1890–1925, zamężna Żylak), Józef (1896), Marianna (1899), Elżbieta (1901–1914), Aleksandra (1903), '
       || 'Władysława (1908), Stanisław (1910–1910), Stefania (zm. 1910), Władysław (1912).'
where id = 'jozefa-szlezyngier';

update osoba set ur_rok = 1864, ur_okolo = true, zg_rok = 1920, zg_miejsce = 'regimin',
  uwagi = 'Matka Józefy. Zmarła w 1920 r. w Regiminie, 56 lat (akt zgonu 53/1920, Lekowo, indeks: „domo Niewiadomska, pozostawiła męża Józefa”). '
       || 'Córka Szymona i Marianny. Co najmniej dziesięcioro dzieci, ok. 1890–1912, wszystkie w Regiminie.'
where id = 'feliksa-niewiadomska';

update osoba set
  uwagi = 'Ojciec Józefy. Stolarz w Regiminie; żył w 1925 r. i był obecny przy ślubie córki (ustne zezwolenie, bo była niepełnoletnia). '
       || 'Wdowiec od 1920 r. Dzieci rodzone w Regiminie od ok. 1890 do 1912 r., więc ur. ok. 1860–1870.'
where id = 'jozef-budzynski';

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, uwagi) values
  ('szymon-niewiadomski', 'Szymon', 'Niewiadomski', null, 'M', false, '{szlezyngier}', 'prawdopodobne',
   'Ojciec Feliksy Budzyńskiej (akt zgonu 53/1920, Lekowo, indeks). Feliksa ur. ok. 1864, więc on ok. 1820–1845.'),
  ('marianna-niewiadomska', 'Marianna', 'Niewiadomska', null, 'K', false, '{szlezyngier}', 'prawdopodobne',
   'Matka Feliksy Budzyńskiej (akt zgonu 53/1920, Lekowo, indeks). Nazwisko rodowe nieznane.');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('feliksa-niewiadomska', 'szymon-niewiadomski', 'prawdopodobne', 'Indeks aktu zgonu 53/1920, Lekowo: ojciec Szymon; zgadzają się nazwisko rodowe, wieś i mąż Józef.'),
  ('feliksa-niewiadomska', 'marianna-niewiadomska', 'prawdopodobne', 'Indeks aktu zgonu 53/1920, Lekowo: matka Marianna.');

insert into malzenstwo (a, b, pewnosc, uwagi) values
  ('szymon-niewiadomski', 'marianna-niewiadomska', 'prawdopodobne', 'Rodzice Feliksy (indeks aktu zgonu 1920).');

update malzenstwo set
  uwagi = 'Wiemy z aktu ślubu córki (1925) i z aktów dzieci. Najstarsza znana córka Janina ur. ok. 1890, więc ślub ok. 1885–1890, prawdopodobnie w Lekowie.'
where a = 'jozef-budzynski' and b = 'feliksa-niewiadomska';

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('geneteka:lekowo:1906:U:4', 'indeks: akt urodzenia',
   'Urodzenie Józefy Budzyńskiej, Lekowo 1906 (indeks Geneteki)', 1906, '4', 'lekowo-rk', 'Lekowo', 'rosyjski',
   '{"imie":"Józefa","nazwisko":"Budzyńska","ojciec":"Józef","matka":"Feliksa Niewiadomska","ksiegi":"AP Warszawa Oddział w Mławie"}',
   null, '2026-12-29 14:43+01', 'browser',
   'Indeks bez linku do skanu. Skan prawdopodobnie w GenBazie (AP_Mława-76, Lekowo_145), jak akt ślubu z 1925 r.'),
  ('geneteka:lekowo:1920:Z:53', 'indeks: akt zgonu',
   'Zgon Feliksy Budzyńskiej z d. Niewiadomskiej, Lekowo 1920 (indeks Geneteki)', 1920, '53', 'lekowo-rk', 'Regimin', 'polski',
   '{"imie":"Feliksa","nazwisko":"Budzyńska","nazwisko_rodowe":"Niewiadomska","wiek":56,"ojciec":"Szymon","matka":"Marianna","uwagi":"pozostawiła męża Józefa","ksiegi":"AP Warszawa Oddział w Mławie"}',
   null, '2026-12-29 14:45+01', 'browser', 'Dokładnej daty zgonu indeks nie podaje.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, 'prawdopodobne', v.uz
from (values
  ('geneteka:lekowo:1906:U:4', 'jozefa-szlezyngier', 'dziecko', 'Imię, nazwisko i oboje rodzice zgodni z aktem ślubu 22/1925 (skan); rok zgodny z wiekiem 18 lat.'),
  ('geneteka:lekowo:1906:U:4', 'jozef-budzynski', 'ojciec', 'Ta sama para rodziców.'),
  ('geneteka:lekowo:1906:U:4', 'feliksa-niewiadomska', 'matka', 'Ta sama para rodziców.'),
  ('geneteka:lekowo:1920:Z:53', 'feliksa-niewiadomska', 'zmarła', 'Nazwisko rodowe Niewiadomska, wieś Regimin, mąż Józef; zgodne z aktem ślubu córki („niegdy Feliksy”, 1925).'),
  ('geneteka:lekowo:1920:Z:53', 'jozef-budzynski', 'mąż zmarłej', 'Wymieniony w uwagach indeksu.'),
  ('geneteka:lekowo:1920:Z:53', 'szymon-niewiadomski', 'ojciec zmarłej', 'Wymieniony w indeksie.'),
  ('geneteka:lekowo:1920:Z:53', 'marianna-niewiadomska', 'matka zmarłej', 'Wymieniona w indeksie.')
) v(dok, osoba, rola, uz)
join dokument d on d.klucz = v.dok;

update pytanie set status = 'rozwiazane',
  wynik = 'Józefa: akt urodzenia 4/1906, Lekowo (indeks). Feliksa: zm. 1920 w Regiminie, akt zgonu 53/1920 (indeks), 56 lat, córka Szymona i Marianny.'
where osoba = 'jozefa-szlezyngier' and tresc like 'Akt urodzenia Józefy Budzyńskiej%';

insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet) values
  ('jozef-budzynski', 'Gdzie i kiedy pobrali się Józef Budzyński i Feliksa Niewiadomska? Skąd pochodził Józef?',
   'Geneteka: śluby Budzyński + Niewiadomska ok. 1883–1892 (Lekowo i okolice, pow. ciechanowski i przasnyski). Akt ślubu poda wiek i rodziców obojga.', 2),
  ('jozefa-szlezyngier', 'Skan aktu urodzenia 4/1906 (Lekowo): dokładna data i miejsce urodzenia Józefy',
   'GenBaza AP_Mława-76, Lekowo_145, rocznik 1906 (za zgodą właściciela).', 3);
