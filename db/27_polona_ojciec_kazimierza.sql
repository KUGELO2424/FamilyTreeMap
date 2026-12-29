-- Porcja 27 (29.12.2026, 19:38–19:54): Polona – ojciec Kazimierza z Nienkowicz, Nienkowicze 1927 i 1939, Anna 1925.
-- Dziennik: badania/polona/README.md. Kazimierz i Jan nadal nie są osobami w bazie: związek Jana z Benedyktem
-- (a więc z linią Stanisława) to wciąż tylko hipoteza (zagadka 47).

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('polona:a3c9dca6-bead-4a1d-a8be-f877ae144e4c:s3', 'wzmianka prasowa',
   'Słowo R. 24, nr 151 (19 VI 1905), s. 2: „Wiadomości osobiste” – ślub Kazimierza Tukalskiego-Nielubowicza', 1905, null, 'kaplica Maltańska', 'Petersburg', 'polski',
   '{"tekst":"W d. 11 [14?] czerwca, w kaplicy Maltańskiej w Petersburgu, o godz. 4-ej po poł. ksiądz prałat Świderski pobłogosławił związek małżeński p. Kazimierza Tukalskiego-Nielubowicza, właściciela dóbr Niańkiewicze w Pińskiem, syna pp. Janostwa Tukalskich-Nielubowiczów, z panną Edytą Ratyńską, córką pp. Bohdanostwa Ratyńskich, właścicieli dóbr Sińcze, w powiecie ihumeńskim.","ojciec_pana_mlodego":"Jan Tukalski-Nielubowicz (żył w 1905)"}',
   'https://polona.pl/item-view/a3c9dca6-bead-4a1d-a8be-f877ae144e4c?page=2', '2026-12-29 19:46+01', 'browser',
   'Odczyt z warstwy OCR (skan 3). OCR: „W (I. 11 czerwca” – „Kraj” 24/1905 podaje 14 czerwca n. st., więc 11 to pewnie błąd OCR (1 zamiast 4). Nazwisko panny młodej w OCR zniekształcone („Katyńską”), „Kraj” ma „Ratyńską”. „Pp. Janostwa” bez „ś. p.” – oboje rodzice żyli w 1905.'),
  ('polona:83ecaffe-7121-40bb-b16e-ebf49ba32162:s3', 'wzmianka prasowa',
   'Czas R. 80, nr 8 (12 I 1927), s. 2: wykaz majątków do parcelacji w 1927 r.', 1927, null, null, 'Nienkowicze', 'polski',
   '{"tekst":"Pow. piński: … 200 ha z maj. Nienkowicze wł. Kazimierza Tukalskiego Nielubowicza."}',
   'https://polona.pl/item-view/83ecaffe-7121-40bb-b16e-ebf49ba32162?page=2', '2026-12-29 19:47+01', 'browser',
   'Odczyt z warstwy OCR (skan 3). To samo w Dzienniku Urzędowym Ministerstwa Reform Rolnych 1/2 (1927), s. 33, poz. 286 (wycinek wyszukiwarki).'),
  ('polona:679b16c4-6e59-4e45-bfdd-97b06e177ac9:s10', 'wzmianka prasowa',
   'Czas R. 92, nr 190 (12 VII 1939), s. 9: rynek drzewny – sprzedaż drewna z Nienkowicz', 1939, null, null, 'Nienkowicze', 'polski',
   '{"tekst":"„Przedsiębiorstwo Budowlane” z Pińska … nabyło u p. N. Nielubowiczowej w Nienkowiczach (gmina Moroczno) ok. 1.000–1.200 m sześć. surowca dębowego po cenie zł 29 za m sześć. loco las."}',
   'https://polona.pl/item-view/679b16c4-6e59-4e45-bfdd-97b06e177ac9?page=9', '2026-12-29 19:43+01', 'browser',
   'Odczyt z warstwy OCR (skan 10). W 1939 r. Nienkowicze w rękach kobiety, „p. N. Nielubowiczowej” – inicjał może być zniekształcony; może wdowa po Kazimierzu (Edyta?) – niesprawdzone.'),
  ('polona:01753003-9db0-4ceb-95ac-599bb7d4beac:s5', 'obwieszczenie hipoteczne',
   'Obwieszczenia Publiczne R. 9, nr 82 (14 X 1925), s. 4: Sąd Okręgowy w Pińsku – regulacja hipoteczna, poz. 25', 1925, null, null, null, 'polski',
   '{"wycinki":["25) Na żądanie Anny Tukalskiej - Nielubowiczowej","pow. pińskim, powierzchni 1156 dzies. 537 sążni kw., pozostały w spadku po Władysławie i Stanisławie-Benedykcie Tukalskich-Nielubowiczach"]}',
   'https://polona.pl/item-view/01753003-9db0-4ceb-95ac-599bb7d4beac?page=4', '2026-12-29 19:51+01', 'browser',
   'Tylko wycinki z wyszukiwarki pełnotekstowej: trafienie jest na skanie 5, ale warstwa OCR się nie wczytała (jak w Obwieszczeniach 12/1925). Nazwy majątku nie znam – może Mutwica (w 1926 r. 1247 dzies.) albo inny majątek. Że oba wycinki to ta sama pozycja 25, jest prawdopodobne, ale niesprawdzone.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('polona:01753003-9db0-4ceb-95ac-599bb7d4beac:s5', 'anna-skorsak', 'wnioskodawczyni regulacji hipotecznej (1925)', 'niepewne',
   'Anna Tukalska-Nielubowiczowa żąda regulacji majątku w pow. pińskim pozostałego po Władysławie i Stanisławie-Benedykcie – pasuje do wdowy po Stanisławie. Tylko wycinki, skan nieodczytany.'),
  ('polona:01753003-9db0-4ceb-95ac-599bb7d4beac:s5', 'stanislaw-tukalski-nielubowicz', 'spadkodawca (zm. przed 1925)', 'prawdopodobne',
   '„Stanisław-Benedykt” Tukalski-Nielubowicz razem z Władysławem jako spadkodawcy majątku w pow. pińskim – ta sama para co w hipotece Mutwicy 1926.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (Słowo 151/1905, odczytane): Kazimierz z Nienkowicz był „synem pp. Janostwa Tukalskich-Nielubowiczów”, oboje rodzice żyli w czerwcu 1905. '
  || 'Zgadza się z Janem zm. 1909 i z „I. B.” na Nienkowiczach w 1889/90: Nienkowicze przeszły z Jana na syna Kazimierza. Nadal brak dowodu, że Jan był synem Benedykta.'
where id = 47;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (porcja 27): ojciec Kazimierza – Jan (Słowo 151/1905), zob. zagadka 47. Nienkowicze: 200 ha do parcelacji 1927 (Czas 8/1927); w 1939 drewno sprzedaje „p. N. Nielubowiczowa w Nienkowiczach” (Czas 190/1939). '
  || 'Obwieszczenia Publiczne 82/1925 s. 4 (wycinki): Anna T.-N. żąda regulacji majątku 1156 dzies. 537 sążni w pow. pińskim po Władysławie i Stanisławie-Benedykcie; Obwieszczenia 20/1926 s. 10 – kolejna wzmianka „Stanisławie-Benedykcie Tukałskim-Nielubowiczu” (nieotwarte). '
  || 'Nie dało wyników: „Kazimierz Tukalski-Nielubowicz” (fraza), „Tukalska-Nielubowicz” (tylko wzmianki po 1927), „z Ratyńskich” (32 trafienia, żadne o Edycie).'
where id = 48;

update miejsce set uwagi = uwagi
  || ' Kazimierz był synem Jana (Słowo 151/1905). 1927: 200 ha do parcelacji; 1939: „p. N. Nielubowiczowa w Nienkowiczach” (Czas 190/1939).'
where id = 'nienkowicze';
