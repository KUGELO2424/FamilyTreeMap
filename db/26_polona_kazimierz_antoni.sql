-- Porcja 26 (29.12.2026, 19:29–19:45): Polona – ślub Kazimierza 1905 i sprzedaż majątku Antoniego 1925.
-- Dziennik: badania/polona/README.md. Kazimierz i Antoni (XX w.) nie są w bazie jako osoby: brak drugiego
-- szczegółu łączącego ich z linią Stanisława (tylko nazwisko i majątki w pow. pińskim), więc tylko dokumenty i zagadka 48.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('polona:7688d658-0691-496d-872a-d5753c68c59f:s24', 'wzmianka prasowa',
   'Kraj (Petersburg) R. 24, nr 24 (30 VI 1905), s. 22: „Zaślubiny i zaręczyny”', 1905, null, 'kaplica Maltańska', 'Petersburg', 'polski',
   '{"tekst":"W dn. 14 czerwca n. st. w kaplicy Maltańskiej w Petersburgu pobłogosławiony został związek małżeński p. Kazimierza Tukalskiego-Nielubowicza, właściciela dóbr Niańkiewicze w Pińskiem, z panną Edytą Ratyńską, córką pp. Bohdanostwa Ratyńskich, właścicieli dóbr Sińcze w pow. ihumeńskim.","data_slubu":"1905-06-14 (nowy styl)"}',
   'https://polona.pl/item-view/7688d658-0691-496d-872a-d5753c68c59f?page=23', '2026-12-29 19:33+01', 'browser',
   'Odczyt z warstwy OCR (skan 24). Niańkiewicze = Nienkowicze (Неньковичі) koło Mutwicy. Kaplica Maltańska = kościół św. Jana Jerozolimskiego przy Korpusie Paziów w Petersburgu.'),
  ('polona:51a85f36-a94d-40c5-bc67-68ab08e21d0a:s16', 'obwieszczenie hipoteczne',
   'Gazeta Sądowa Warszawska R. 53, nr 7 (14 II 1925), s. 112: Wydział Hipoteczny Sądu Okręgowego w Pińsku – wywołanie do pierwiastkowej regulacji hipotecznej', 1925, null, null, 'Pohost Zahorodzki', 'polski',
   '{"tekst":"Dnia 26 września 1925 r. 21/979. Majątek ziemski Planta-Murowana w gm. Pohost-Zahorodzkie, pow. Pińskim, powierzchni około 2239,90 dzies. nabyty przez Aleksandrę Korol od Antoniego Tukalskiego-Nielubowicza.","wystawca":"Pisarz Hipoteczny S. Kwiatkowski, Pińsk 31 I 1925","kopie":["Obwieszczenia Publiczne R. 9, nr 12 (11 II 1925), s. 6 – ten sam tekst (wycinek: „2239,80 dzies.”)"]}',
   'https://polona.pl/item-view/51a85f36-a94d-40c5-bc67-68ab08e21d0a?page=15', '2026-12-29 19:43+01', 'browser',
   'Odczyt z warstwy OCR (skan 16). Termin 26 IX 1925 to termin zgłaszania praw, nie data sprzedaży; sprzedaż wcześniejsza. Obszar 2239,90 (Gazeta Sądowa) lub 2239,80 (Obwieszczenia) – OCR. Skan Obwieszczeń 12/1925 nie wczytał się (serwer obrazów).');

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (odczytane): Kazimierz T.-N., „właściciel dóbr Niańkiewicze w Pińskiem”, wziął ślub 14 VI 1905 (n. st.) w kaplicy Maltańskiej w Petersburgu z Edytą Ratyńską, córką Bohdana i jego żony, właścicieli dóbr Sińcze w pow. ihumeńskim (Kraj 24/1905). '
  || 'Antoni T.-N. sprzedał Aleksandrze Korol majątek Planta-Murowana w gm. Pohost Zahorodzki, pow. piński, ok. 2240 dzies. (Sąd Okręgowy w Pińsku, ogłoszenie z 31 I 1925; Gazeta Sądowa 7/1925, Obwieszczenia Publiczne 12/1925). Pokrewieństwo obu z Władysławem i Stanisławem nieznane.'
where id = 48;

update miejsce set uwagi = uwagi
  || ' 1905: właściciel Kazimierz T.-N. (ślub w Petersburgu z Edytą Ratyńską, Kraj 24/1905).'
where id = 'nienkowicze';
