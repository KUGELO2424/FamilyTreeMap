-- Porcja 15: Szlezyngierowie i Kowalscy w Radomiu (Geneteka, 29.12.2026 15:36–16:02), indeksy bez skanów.
-- Źródła: badania/geneteka/wyniki/S-71wa-szlezyngier-kowalska.json, D-07mz-szlezyngier-kowalska.json,
--   B-07mz-kowalska-cecylia-orlicka-1855-1872.json, D-07mz-szlezyngier-franciszek.json; zgon Antoniego 1905 tylko w README.
-- Bez wyniku: ślub Franciszka i Cecylii (S mazowieckie i Warszawa Szlezyngier + Kowalska, S mazowieckie Kowalska Cecylia 1883–1893),
--   urodzenie Franciszka (B mazowieckie Szlezyngier Franciszek 1855–1872, B świętokrzyskie Szlezengier Franciszek 1850–1872,
--   B Szlezyngier/Szlezengier + Stadnicka w obu województwach), ślub Józefa Szlezengiera ze Stadnicką (S świętokrzyskie),
--   urodzenie Cecylii w świętokrzyskim (B Kowalska Cecylia + Orlicka 1855–1872).

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, uwagi) values
  ('oblas', 'Oblas', 'wieś', 'gmina Przytyk', 'radomski', 'mazowieckie',
   'W XIX w. w parafii Zakrzew (Zakrzów) pod Radomiem. Tu urodziła się Cecylia Waleria Kowalska (akt 67/1866).');

update osoba set nazwisko_rodowe = 'Kowalska', ur_data = '1866-11-06', ur_rok = 1866, ur_okolo = false, ur_miejsce = 'oblas',
  zg_data = '1931-09-17', zg_rok = 1931, zg_okolo = false, zg_miejsce = 'radom',
  uwagi = 'Matka Karola. Cecylia Waleria Kowalska, ur. 06.11.1866 w Oblasie, parafia Zakrzew (akt 67/1866, indeks). '
       || 'Córka Jakuba i Marianny z Orlickich. W akcie 102/1899 „Cecylia z Kowalskich”, 33 lata, co zgadza się z datą urodzenia. '
       || 'Ta sama para rodziców w siedmiu aktach dzieci (1893–1943). Zm. 17.09.1931 w Radomiu, parafia Opieki NMP (akt 161/1931, indeks; '
       || 'zapisana jako Cecylja Szlezyngier z d. Kowalska, córka Jakóba i Marjanny Orlickiej).'
where id = 'cecylia-kowalska';

update osoba set zg_data = '1933-05-20', zg_rok = 1933, zg_okolo = false, zg_miejsce = 'radom',
  uwagi = uwagi || ' Prawdopodobnie zm. 20.05.1933 w Radomiu, parafia Opieki NMP (akt 110/1933, indeks): Franciszek Szlezyngier, '
       || 'syn Józefa i Marianny z d. Stadnicka. Indeks nie podaje wieku ani żony; za identyfikacją przemawia ta sama parafia co zgon Cecylii (1931) '
       || 'i to, że rodzina od ok. 1909 r. mieszkała w Radomiu. Do potwierdzenia na skanie. Jeśli to on, nie jest tym samym Franciszkiem co '
       || 'Szlezengier z Wąchocka (syn Józefa i Józefy Sarzyńskiej).'
where id = 'franciszek-szlezyngier';

update osoba set zg_data = '1945-08-27', zg_rok = 1945, zg_okolo = false, zg_miejsce = 'radom',
  uwagi = replace(uwagi, 'Rodzeństwo: Zygmunt Izydor (ur. 1893 w Rytwianach), Cecylia Janina, Genowefa Helena, Antoni (ur. 1905 w Suchowoli).',
            'Rodzeństwo: Zygmunt Izydor (ur. 1893 w Rytwianach, ślub 1916 Radom), Cecylia Janina (ślub 1918 Radom), Genowefa Helena (ślub 1926 Radom), '
         || 'Janina Marta (ślub 1943 Warszawa-Mokotów, św. Michał, akt 278, z Bolesławem Leonem Paluchowskim), '
         || 'Antonina (zm. 02.10.1912 Radom, św. Jan, akt 830), Antoni (ur. 16.01.1905 w Suchowoli, zm. 31.08.1905 tamże, Osiek akt 95).')
       || ' Zm. 27.08.1945 w Radomiu, parafia św. Jana Chrzciciela (akt 654/1945, indeks; syn Franciszka i Cecylii z d. Kowalska).'
where id = 'karol-szlezyngier';

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, uwagi) values
  ('jakub-kowalski', 'Jakub', 'Kowalski', null, 'M', false, '{szlezyngier}', 'prawdopodobne',
   'Ojciec Cecylii Kowalskiej (akt urodzenia 67/1866 Zakrzew i akt zgonu 161/1931 Radom NMP, indeksy). W 1866 r. w Oblasie.'),
  ('marianna-orlicka', 'Marianna', 'Kowalska', 'Orlicka', 'K', false, '{szlezyngier}', 'prawdopodobne',
   'Matka Cecylii Kowalskiej (akt urodzenia 67/1866 Zakrzew i akt zgonu 161/1931 Radom NMP, indeksy).'),
  ('jozef-szlezyngier', 'Józef', 'Szlezyngier', null, 'M', false, '{szlezyngier}', 'niepewne',
   'Ojciec Franciszka według indeksu aktu zgonu 110/1933 (Radom NMP). Niepewne, bo nie wiadomo jeszcze, czy ten akt dotyczy ojca Karola.'),
  ('marianna-stadnicka', 'Marianna', 'Szlezyngier', 'Stadnicka', 'K', false, '{szlezyngier}', 'niepewne',
   'Matka Franciszka według indeksu aktu zgonu 110/1933 (Radom NMP). Niepewne z tego samego powodu co Józef.');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('cecylia-kowalska', 'jakub-kowalski', 'prawdopodobne', 'Indeksy aktów 67/1866 (Zakrzew) i 161/1931 (Radom NMP): ojciec Jakub.'),
  ('cecylia-kowalska', 'marianna-orlicka', 'prawdopodobne', 'Indeksy aktów 67/1866 (Zakrzew) i 161/1931 (Radom NMP): matka Marianna z d. Orlicka.'),
  ('franciszek-szlezyngier', 'jozef-szlezyngier', 'niepewne', 'Tylko indeks aktu zgonu 110/1933 (Radom NMP), identyfikacja prawdopodobna.'),
  ('franciszek-szlezyngier', 'marianna-stadnicka', 'niepewne', 'Tylko indeks aktu zgonu 110/1933 (Radom NMP), identyfikacja prawdopodobna.');

insert into malzenstwo (a, b, pewnosc, uwagi) values
  ('jakub-kowalski', 'marianna-orlicka', 'prawdopodobne', 'Rodzice Cecylii (1866). Ślubu nie szukano.'),
  ('jozef-szlezyngier', 'marianna-stadnicka', 'niepewne', 'Rodzice Franciszka według aktu zgonu 110/1933. Ślubu nie ma w indeksie świętokrzyskim (Szlezengier Józef + Stadnicka).');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('geneteka:zakrzew:1866:U:67', 'indeks: akt urodzenia',
   'Urodzenie Cecylii Walerii Kowalskiej, Zakrzew 1866 (indeks Geneteki)', 1866, '67', 'zakrzew-rk', 'Oblas', 'rosyjski',
   '{"data_ur":"1866-11-06","imie":"Cecylia Waleria","nazwisko":"Kowalska","ojciec":"Jakub","matka":"Marianna Orlicka","archiwum":"AP Radom"}',
   null, '2026-12-29 15:46+01', 'browser', null),
  ('geneteka:radom-jan:1912:Z:830', 'indeks: akt zgonu',
   'Zgon Antoniny Szlezyngier, Radom 1912 (indeks Geneteki)', 1912, '830', 'radom-jan-rk', 'Radom', 'rosyjski',
   '{"data_zg":"1912-10-02","imie":"Antonina","nazwisko":"Szlezyngier","ojciec":"Franciszek","matka":"Cecylia Kowalska"}',
   null, '2026-12-29 15:40+01', 'browser', 'Indeks bez wieku. Siostra Karola.'),
  ('geneteka:radom-nmp:1931:Z:161', 'indeks: akt zgonu',
   'Zgon Cecylii Szlezyngier z d. Kowalskiej, Radom 1931 (indeks Geneteki)', 1931, '161', 'radom-nmp-rk', 'Radom', 'polski',
   '{"data_zg":"1931-09-17","imie":"Cecylja","nazwisko":"Szlezyngier","nazwisko_rodowe":"Kowalska","ojciec":"Jakób","matka":"Marjanna Orlicka"}',
   null, '2026-12-29 15:40+01', 'browser', null),
  ('geneteka:radom-nmp:1933:Z:110', 'indeks: akt zgonu',
   'Zgon Franciszka Szlezyngiera, Radom 1933 (indeks Geneteki)', 1933, '110', 'radom-nmp-rk', 'Radom', 'polski',
   '{"data_zg":"1933-05-20","imie":"Franciszek","nazwisko":"Szlezyngier","ojciec":"Józef","matka":"Marjanna Stadnicka"}',
   null, '2026-12-29 15:56+01', 'browser', 'Indeks bez wieku i żony. Skan potwierdzi, czy to ojciec Karola.'),
  ('geneteka:warszawa-mokotow:1943:M:278', 'indeks: akt ślubu',
   'Ślub Bolesława Leona Paluchowskiego i Janiny Marty Szlezyngier, Warszawa-Mokotów 1943 (indeks Geneteki)', 1943, '278', 'warszawa-mokotow-michal-rk', 'Warszawa', 'polski',
   '{"pan_mlody":{"imie":"Bolesław Leon","nazwisko":"Paluchowski","ojciec":"Józef","matka":"Karolina Olewińska"},"panna_mloda":{"imie":"Janina Marta","nazwisko":"Szlezyngier","ojciec":"Franciszek","matka":"Cecylia Kowalska"},"archiwum":"Archiwum Archidiecezjalne Warszawskie"}',
   null, '2026-12-29 15:38+01', 'browser', 'Siostra Karola.'),
  ('geneteka:radom-jan:1945:Z:654', 'indeks: akt zgonu',
   'Zgon Karola Romana Szlezyngiera, Radom 1945 (indeks Geneteki)', 1945, '654', 'radom-jan-rk', 'Radom', 'polski',
   '{"data_zg":"1945-08-27","imie":"Karol Roman","nazwisko":"Szlezyngier","ojciec":"Franciszek","matka":"Cecylia Kowalska"}',
   null, '2026-12-29 15:40+01', 'browser', null),
  ('geneteka:osiek:1905:Z:95', 'indeks: akt zgonu',
   'Zgon Antoniego Szlezengiera, Osiek 1905 (indeks Geneteki)', 1905, '95', 'osiek-rk', 'Suchowola', 'rosyjski',
   '{"data_zg":"1905-08-31","imie":"Antoni","nazwisko":"Szlezengier","ojciec":"Franciszek","matka":"Cecylia Kowalska"}',
   null, '2026-12-29 15:42+01', 'browser', 'Brat Karola, zmarł jako niemowlę.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz
from (values
  ('geneteka:zakrzew:1866:U:67', 'cecylia-kowalska', 'dziecko', 'prawdopodobne', 'Imię, nazwisko i rodzice zgodni z aktem zgonu 161/1931; rok zgodny z wiekiem w akcie 102/1899.'),
  ('geneteka:zakrzew:1866:U:67', 'jakub-kowalski', 'ojciec', 'prawdopodobne', 'Wymieniony w indeksie.'),
  ('geneteka:zakrzew:1866:U:67', 'marianna-orlicka', 'matka', 'prawdopodobne', 'Wymieniona w indeksie.'),
  ('geneteka:radom-nmp:1931:Z:161', 'cecylia-kowalska', 'zmarła', 'prawdopodobne', 'Szlezyngier z d. Kowalska, Radom, gdzie mieszkały dzieci.'),
  ('geneteka:radom-nmp:1931:Z:161', 'jakub-kowalski', 'ojciec zmarłej', 'prawdopodobne', 'Wymieniony w indeksie.'),
  ('geneteka:radom-nmp:1931:Z:161', 'marianna-orlicka', 'matka zmarłej', 'prawdopodobne', 'Wymieniona w indeksie.'),
  ('geneteka:radom-nmp:1933:Z:110', 'franciszek-szlezyngier', 'zmarły', 'niepewne', 'Imię, nazwisko, miasto i parafia zgodne; indeks bez wieku i żony.'),
  ('geneteka:radom-nmp:1933:Z:110', 'jozef-szlezyngier', 'ojciec zmarłego', 'niepewne', 'Wymieniony w indeksie.'),
  ('geneteka:radom-nmp:1933:Z:110', 'marianna-stadnicka', 'matka zmarłego', 'niepewne', 'Wymieniona w indeksie.'),
  ('geneteka:radom-jan:1945:Z:654', 'karol-szlezyngier', 'zmarły', 'prawdopodobne', 'Oba imiona i oboje rodzice zgodni z aktem urodzenia 102/1899.'),
  ('geneteka:radom-jan:1945:Z:654', 'franciszek-szlezyngier', 'ojciec zmarłego', 'prawdopodobne', 'Wymieniony w indeksie.'),
  ('geneteka:radom-jan:1945:Z:654', 'cecylia-kowalska', 'matka zmarłego', 'prawdopodobne', 'Wymieniona w indeksie.'),
  ('geneteka:radom-jan:1912:Z:830', 'franciszek-szlezyngier', 'ojciec zmarłej', 'prawdopodobne', 'Para rodziców Franciszek i Cecylia Kowalska.'),
  ('geneteka:radom-jan:1912:Z:830', 'cecylia-kowalska', 'matka zmarłej', 'prawdopodobne', 'Para rodziców Franciszek i Cecylia Kowalska.'),
  ('geneteka:warszawa-mokotow:1943:M:278', 'franciszek-szlezyngier', 'ojciec panny młodej', 'prawdopodobne', 'Para rodziców Franciszek i Cecylia Kowalska.'),
  ('geneteka:warszawa-mokotow:1943:M:278', 'cecylia-kowalska', 'matka panny młodej', 'prawdopodobne', 'Para rodziców Franciszek i Cecylia Kowalska.'),
  ('geneteka:osiek:1905:Z:95', 'franciszek-szlezyngier', 'ojciec zmarłego', 'prawdopodobne', 'Ten sam Antoni co w akcie urodzenia 5/1905, Suchowola.'),
  ('geneteka:osiek:1905:Z:95', 'cecylia-kowalska', 'matka zmarłego', 'prawdopodobne', 'Ten sam Antoni co w akcie urodzenia 5/1905, Suchowola.')
) v(dok, osoba, rola, p, uz)
join dokument d on d.klucz = v.dok;

update pytanie set
  jak_sprawdzic = jak_sprawdzic || ' Dalej sprawdzone 29.12.2026 bez wyniku: śluby Szlezyngier + Kowalska w mazowieckim (5 wpisów, same dzieci), Warszawie i łódzkim; '
               || 'śluby Kowalska Cecylia 1883–1893 w mazowieckim. Nowe tropy: Cecylia ur. 1866 w Oblasie, parafia Zakrzew pod Radomiem, więc ślub '
               || 'mógł być w Zakrzewie ok. 1886–1892 (szukać w skanach ksiąg Zakrzewa, AP Radom). Franciszek zm. prawdopodobnie 1933 w Radomiu jako syn '
               || 'Józefa i Marianny Stadnickiej, czyli raczej nie jest Franciszkiem z Wąchocka (matka Sarzyńska).'
where id = 22;

insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet) values
  ('franciszek-szlezyngier', 'Czy akt zgonu 110/1933 (Radom, Opieki NMP) dotyczy ojca Karola? Ile miał lat i gdzie się urodził?',
   'Skan aktu 110/1933 parafii Opieki NMP w Radomiu (Archiwum Parafialne lub AP Radom): wiek ok. 69 lat, wdowiec po Cecylii, miejsce urodzenia.', 2),
  ('franciszek-szlezyngier', 'Urodzenie Franciszka, syna Józefa Szlezyngiera i Marianny Stadnickiej, ok. 1862–1866.',
   'Najpierw skan aktu 110/1933 (miejsce urodzenia). Geneteka bez wyniku w mazowieckim i świętokrzyskim (Szlezyngier/Szlezengier, Stadnicka). '
   || 'Sprawdzić inne pisownie (Szlezinger, Schlesinger, Ślezyngier) i województwa łódzkie, lubelskie.', 2),
  ('cecylia-kowalska', 'Ślub Jakuba Kowalskiego i Marianny Orlickiej, rodziców Cecylii (przed 1866, okolice Zakrzewa).',
   'Geneteka: S mazowieckie Kowalski Jakub + Orlicka, ok. 1845–1866.', 3);
