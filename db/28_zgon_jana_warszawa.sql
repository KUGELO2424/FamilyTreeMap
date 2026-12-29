-- Porcja 28 (29.12.2026, 19:57–20:05): Geneteka (zgony, Warszawa, Tukalski 1905–1912) i skany w metryki.genealodzy.pl
-- (Archiwum Archidiecezjalne Warszawskie, parafia św. Aleksandra, zespół 9214d). Dzienniki: badania/geneteka/README.md,
-- badania/skany/1909-warszawa-Z-575-jan-tukalski.md.
-- Wynik: Jan Antoni (zm. 1909) był synem Benedykta i Pauliny O'Bryn – bratem Władysława. Dlatego Jan, jego żona
-- Leokadia, syn Kazimierz (z Nienkowicz) i synowa Edyta wchodzą do drzewa.

insert into miejsce (id, nazwa, rodzaj, powiat, wojewodztwo, kraj, uwagi) values
  ('warszawa', 'Warszawa', 'miasto', null, 'województwo mazowieckie', 'Polska',
   'W 1909–1911 Królestwo Polskie, gubernia warszawska. Jan Antoni i Leokadia Tukalscy-Nielubowiczowie mieszkali przy ul. Hożej nr hip. 1649A (parafia św. Aleksandra).'),
  ('petersburg', 'Petersburg', 'miasto', null, null, 'Rosja',
   'Sankt Petersburg. Kaplica Maltańska (kościół św. Jana Jerozolimskiego przy Korpusie Paziów) – ślub Kazimierza T.-N. z Edytą Ratyńską 1905.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('metryki:9214d:531:575', 'akt zgonu',
   'Akt zgonu nr 575/1909, parafia rzymskokatolicka św. Aleksandra w Warszawie: Jan Antoni Tukalski-Nielubowicz', 1909, '575', 'Warszawa św. Aleksander', 'Warszawa', 'rosyjski',
   '{"spisano":"18 IX / 1 X 1909, 9 rano, kancelaria parafii św. Aleksandra","zglaszajacy":["Teodor Tyszka (?)","Stanisław Wojciechowski (?)"],"zgon":"wczoraj (17/30 IX 1909), 9 rano, Warszawa, ul. Hoża nr 1649A","zmarly":"Jan Antoni Tukalski-Nielubowicz (Tukalski Nielubowicz), żonaty, ziemianin (?)","wiek":82,"urodzony":"wieś Nienkowicze (Неньковичи), pow. piński, gub. mińska","rodzice":"Benedykt i Paulina z domu O''Bryn (О''Брынъ), małżonkowie","wdowa":"Leokadia z domu Mogilnicka","indeks_geneteka":"rok 1909, akt 575, uwagi: 82 l, żona Leokadia Mogilnicka (indeksowała mariamikołaj)"}',
   'https://metryki.genealodzy.pl/index.php?op=pg&id=3&sy=531&kt=1&plik=574-579.jpg', '2026-12-29 20:00+01', 'browser',
   'Odczytane ze skanu (plik 574-579.jpg, lewa strona, akt środkowy) – szczegóły w badania/skany/1909-warszawa-Z-575-jan-tukalski.md. Data i wiek zgadzają się z nekrologiem w Kurjerze Warszawskim 270/1909.'),
  ('metryki:9214d:533:187', 'akt zgonu',
   'Akt zgonu nr 187/1911, parafia rzymskokatolicka św. Aleksandra w Warszawie: Leokadia Tukalska-Nielubowicz z Mogilnickich', 1911, '187', 'Warszawa św. Aleksander', 'Warszawa', 'rosyjski',
   '{"spisano":"7/20 V 1911, kancelaria parafii św. Aleksandra","zglaszajacy":["Bronisław Drozdowski (?)","Józef Trepecki (?)"],"zgon":"V 1911 (dzień nieczytelny w odczycie, przed 20 V n. st.), 8 rano, Warszawa, ul. Hoża nr 1649A","zmarla":"Leokadia Tukalska-Nielubowicz (Leokadja Tukalska-Nielubowicz), wdowa, ziemianka","wiek":71,"urodzona":"wieś Jełenki (?) (Еленкахъ?), gub. grodzieńska","rodzice":"Jan i Julia z domu Wereszczaka, małżonkowie Mogilniccy (Mogilnickich)","indeks_geneteka":"rok 1911, akt 187, rodzice Jan, Julia Wereszczaka; uwagi: zd Mogielnicka wdowa 71"}',
   'https://metryki.genealodzy.pl/index.php?op=pg&id=3&sy=533&kt=1&plik=184-189.jpg', '2026-12-29 20:04+01', 'browser',
   'Odczytane ze skanu (plik 184-189.jpg, prawa strona, pierwszy akt). Ten sam adres co u Jana w 1909, więc to jego wdowa. Nazwa wsi urodzenia i dzień zgonu niepewne.');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_rok, ur_okolo, ur_miejsce, zg_data, zg_rok, zg_miejsce, uwagi) values
  ('jan-tukalski-nielubowicz', 'Jan Antoni', 'Tukalski-Nielubowicz', null, 'M', false, '{tukalski}', 'pewne', 1827, true, 'nienkowicze', '1909-09-30', 1909, 'warszawa',
   'Syn Benedykta i Pauliny O''Bryn, brat Władysława. Ziemianin, właściciel Nienkowicz (Informator 1889/90: „I. B. Tukalski-Nielubowicz, maj. Nienkowicze”). Zmarł w Warszawie przy ul. Hożej, pochowany „w grobach rodzinnych” (Kurjer Warszawski 270/1909).'),
  ('leokadia-mogilnicka', 'Leokadia', 'Tukalska-Nielubowicz', 'Mogilnicka', 'K', false, '{tukalski}', 'pewne', 1840, true, null, null, 1911, 'warszawa',
   'Córka Jana i Julii z Wereszczaków Mogilnickich, ur. w gub. grodzieńskiej (wieś Jełenki?). Wdowa po Janie Antonim, zm. w maju 1911 w Warszawie, ul. Hoża (akt 187/1911 św. Aleksander). Indeks Geneteki pisze „Mogielnicka”, akt – Mogilnicka.'),
  ('kazimierz-tukalski-nielubowicz', 'Kazimierz', 'Tukalski-Nielubowicz', null, 'M', false, '{tukalski}', 'prawdopodobne', null, false, null, null, null, null,
   'Syn Jana (Słowo 151/1905). Właściciel Nienkowicz: 1905 (Kraj, Słowo), 1914 – 2120 dzies. (Nad Świsłoczą), 1925–1930 przejęcia części na rzecz państwa, 1927 – ok. 3113 dzies. w gm. Moroczno (Gazeta Sądowa 39/1927), 200 ha do parcelacji (Czas 8/1927). W 1939 Nienkowicze w rękach „p. N. Nielubowiczowej” – może już nie żył.'),
  ('edyta-ratynska', 'Edyta', 'Tukalska-Nielubowicz', 'Ratyńska', 'K', false, '{tukalski}', 'prawdopodobne', null, false, null, null, null, null,
   'Córka Bohdana Ratyńskiego i jego żony, właścicieli dóbr Sińcze w pow. ihumeńskim (gub. mińska). Ślub z Kazimierzem 14 VI 1905 (n. st.) w Petersburgu (Kraj 24/1905, Słowo 151/1905).');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('jan-tukalski-nielubowicz', 'benedykt-tukalski-nielubowicz', 'pewne', 'Akt zgonu 575/1909 Warszawa św. Aleksander: „syn Benedykta i Pauliny z O''Brynów”; urodzony w Nienkowiczach, majątku Benedykta.'),
  ('jan-tukalski-nielubowicz', 'paulina-obrien', 'pewne', 'Akt zgonu 575/1909 Warszawa św. Aleksander: matka Paulina z domu O''Bryn.'),
  ('kazimierz-tukalski-nielubowicz', 'jan-tukalski-nielubowicz', 'prawdopodobne', 'Słowo 151/1905: Kazimierz, właściciel Nienkowicz, „syn pp. Janostwa Tukalskich-Nielubowiczów”; Jan był wcześniej właścicielem Nienkowicz (1889/90). Imię ojca i majątek się zgadzają; brak aktu urodzenia.'),
  ('kazimierz-tukalski-nielubowicz', 'leokadia-mogilnicka', 'niepewne', 'W 1905 żyła „pani Janowa”, a w 1909 Jan zostawił wdowę Leokadię – raczej matka Kazimierza, ale Jan mógł mieć wcześniej inną żonę. Brak aktu urodzenia Kazimierza.');

insert into malzenstwo (a, b, rok, miejsce, pewnosc, uwagi) values
  ('jan-tukalski-nielubowicz', 'leokadia-mogilnicka', null, null, 'pewne', 'Akt zgonu Jana 575/1909: „zostawił wdowę Leokadię z Mogilnickich”. Data i miejsce ślubu nieznane.'),
  ('kazimierz-tukalski-nielubowicz', 'edyta-ratynska', 1905, 'petersburg', 'prawdopodobne', 'Ślub 14 VI 1905 (n. st.) w kaplicy Maltańskiej w Petersburgu, udzielił ks. prałat Świderski (Kraj 24/1905, Słowo 151/1905). Dwie niezależne notatki prasowe, aktu nie widziałem.');
update malzenstwo set data = '1905-06-14' where a = 'kazimierz-tukalski-nielubowicz' and b = 'edyta-ratynska';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('metryki:9214d:531:575', 'jan-tukalski-nielubowicz', 'zmarły', 'pewne', 'Akt zgonu, odczytany ze skanu.'),
  ('metryki:9214d:531:575', 'benedykt-tukalski-nielubowicz', 'ojciec zmarłego', 'pewne', 'Benedykt jako ojciec Jana Antoniego, urodzonego w Nienkowiczach.'),
  ('metryki:9214d:531:575', 'paulina-obrien', 'matka zmarłego', 'pewne', 'Paulina z domu O''Bryn (О''Брынъ) – potwierdza nazwisko rodowe O''Brien z drzewo.txt i Czeppe.'),
  ('metryki:9214d:531:575', 'leokadia-mogilnicka', 'wdowa', 'pewne', 'Wdowa Leokadia z Mogilnickich.'),
  ('metryki:9214d:533:187', 'leokadia-mogilnicka', 'zmarła', 'pewne', 'Akt zgonu, odczytany ze skanu; ten sam adres co Jana (Hoża 1649A).'),
  ('polona:a3c9dca6-bead-4a1d-a8be-f877ae144e4c:s3', 'kazimierz-tukalski-nielubowicz', 'pan młody', 'prawdopodobne', 'Notatka prasowa o ślubie, podaje ojca Jana.'),
  ('polona:a3c9dca6-bead-4a1d-a8be-f877ae144e4c:s3', 'edyta-ratynska', 'panna młoda', 'prawdopodobne', 'Notatka prasowa o ślubie.'),
  ('polona:a3c9dca6-bead-4a1d-a8be-f877ae144e4c:s3', 'jan-tukalski-nielubowicz', 'ojciec pana młodego', 'prawdopodobne', '„Syn pp. Janostwa Tukalskich-Nielubowiczów”.'),
  ('polona:7688d658-0691-496d-872a-d5753c68c59f:s24', 'kazimierz-tukalski-nielubowicz', 'pan młody', 'prawdopodobne', 'Notatka prasowa o ślubie (data 14 VI n. st.).'),
  ('polona:7688d658-0691-496d-872a-d5753c68c59f:s24', 'edyta-ratynska', 'panna młoda', 'prawdopodobne', 'Notatka prasowa o ślubie, podaje rodziców Bohdanostwa Ratyńskich z Sińcza.'),
  ('polona:83ecaffe-7121-40bb-b16e-ebf49ba32162:s3', 'kazimierz-tukalski-nielubowicz', 'właściciel Nienkowicz (1927)', 'prawdopodobne', 'Parcelacja 200 ha z Nienkowicz.'),
  ('polona:ea603603-4a56-4368-b827-71ca39566023:s9', 'jan-tukalski-nielubowicz', 'zmarły', 'pewne', 'Nekrolog: ta sama data zgonu i wiek co w akcie 575/1909.'),
  ('polona:f2a6669f-c208-41f0-a262-d48acb2e63e3:s105', 'kazimierz-tukalski-nielubowicz', 'właściciel Nienkowicz (1914)', 'prawdopodobne', 'Spis właścicieli ziemskich pow. pińskiego 1914.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update pytanie set status = 'rozwiazane',
  wynik = 'Tak. Akt zgonu 575/1909 (Warszawa św. Aleksander, skan w metryki.genealodzy.pl): Jan Antoni T.-N., 82 l., ur. w Nienkowiczach, syn Benedykta i Pauliny z O''Brynów – brat Władysława. Żona Leokadia z Mogilnickich (zm. 1911), syn Kazimierz z Nienkowicz.'
where id = 47;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (porcja 28): Kazimierz jest bratankiem Władysława (syn jego brata Jana), czyli stryjecznym bratem Stanisława Benedykta – dodany do drzewa. Zostają: Antoni (Planta-Murowana 1925), Władysław z Wieszni (1927) i Anna z Wieszni (1914).'
where id = 48;

update pytanie set wynik = wynik || ' 29.12.2026: akt zgonu syna Jana Antoniego (575/1909 Warszawa św. Aleksander) pisze „урожденной О''Брынъ” – nazwisko potwierdzone w akcie metrykalnym.'
where id = 40;
