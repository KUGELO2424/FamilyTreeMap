-- Porcja 133: Kazimierz Nowotarski – nauczyciel szkół ludowych 1887–1906 (Szematyzmy Galicji): Turkocin → Toustobady → Żuków → Strutyn → Laszki;
-- brat Aleksander – Hanaczów → Horożanka → Jarosław

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, pobrano, tryb_pozyskania, uwagi, obrazy) values
  ('polona:szematyzm-galicji-1895:s470', 'szematyzm urzędowy',
   'Szematyzm Królestwa Galicyi i Lodomeryi … na rok 1895, Lwów, s. 470 – 45. W powiecie podhajeckim, szkoły 1-klasowe',
   1895, null, null, 'Lwów', 'polski',
   '{"wpis":"Horożanka. Nowotarski Aleksander. … Toustobady. Nowotarski Kazimierz, pr.","odczyt":"Aleksander – nauczyciel w Horożance, Kazimierz – nauczyciel prowizoryczny w Toustobabach (pow. podhajecki)","1888":"Szematyzm 1888, s. 411 – obaj nadal w pow. przemyślańskim (indeks: Aleksander 411, Kazimierz 411)","1891":"Szematyzm 1891, s. 471: „Turkocin. Nowotarski Kazimierz, zast.”; Aleksander w Hanaczowie"}',
   null, 'https://polona.pl/item-view/9d9c0e97-53d3-43e6-87e7-bd0f17a5ce8b?page=503', '2026-12-31 20:07+01', 'browser',
   'Polona, egzemplarz BN (domena publiczna), skan 504.', '{/skany/polona_szematyzm_galicji_1895_s470.jpg}'),
  ('polona:szematyzm-galicji-1899:s504', 'szematyzm urzędowy',
   'Szematyzm Królestwa Galicyi i Lodomeryi … na rok 1899, Lwów, s. 504 – szkoły ludowe w powiecie brzeżańskim, 1-klasowe',
   1899, null, null, 'Lwów', 'polski',
   '{"wpis":"Żuków. Nowotarski Kazimierz.","odczyt":"Kazimierz – nauczyciel szkoły 1-klasowej w Żukowie (pow. brzeżański)","obok":"Aleksander w tym roczniku s. 483 (reprezentant nauczycieli w radzie szkolnej okręgowej) i s. 565 (2-klasowa szkoła, pow. podhajecki)"}',
   null, 'https://polona.pl/item-view/335aa07d-1584-4f66-a30e-037ac2981d73?page=541', '2026-12-31 20:10+01', 'browser',
   'Polona, egzemplarz BN (domena publiczna), skan 542.', '{/skany/polona_szematyzm_galicji_1899_s504.jpg}'),
  ('polona:szematyzm-galicji-1903:s664', 'szematyzm urzędowy',
   'Szematyzm Królestwa Galicyi i Lodomeryi … na rok 1903, Lwów, s. 664 – szkoły ludowe w powiecie złoczowskim, 1-klasowe',
   1903, null, null, 'Lwów', 'polski',
   '{"wpis":"Strutyn. Nowotarski Kazimierz.","odczyt":"Kazimierz – nauczyciel szkoły 1-klasowej w Strutynie (pow. złoczowski)","inny_kazimierz":"s. 767: „Offic. Nowotarski Kazimierz” – urząd pocztowy w Krakowie (inna osoba; także 1906, s. 806)"}',
   null, 'https://polona.pl/item-view/44bec824-1b46-41a4-8d49-a11b62127cce?page=699', '2026-12-31 20:15+01', 'browser',
   'Polona, egzemplarz BN (domena publiczna), skan 700.', '{/skany/polona_szematyzm_galicji_1903_s664.jpg}'),
  ('polona:szematyzm-galicji-1906:s590', 'szematyzm urzędowy',
   'Szematyzm Królestwa Galicyi i Lodomeryi … na rok 1906, Lwów, s. 590 – szkoły ludowe w powiecie jarosławskim',
   1906, null, null, 'Lwów', 'polski',
   '{"wpis":"4-kl. im. Konarskiego w Jarosławiu … Naucz. … Nowotarski Aleksander. … 2-klasowe … Laszki. N. k. Nowotarski Kazimierz.","odczyt":"Kazimierz – nauczyciel kierujący (N. k.) szkoły 2-klasowej w Laszkach; Aleksander – nauczyciel szkoły 4-klasowej im. Konarskiego w Jarosławiu"}',
   null, 'https://polona.pl/item-view/fbfad3ee-74bd-485e-a8e6-b8576b3e3436?page=623', '2026-12-31 20:19+01', 'browser',
   'Polona, egzemplarz BN (domena publiczna), skan 624. Laszki i Jarosław zgadzają się ze ślubem Kazimierza w Jarosławiu 1904 i z zamieszkaniem rodziny w Laszkach.', '{/skany/polona_szematyzm_galicji_1906_s590.jpg}');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d join (values
  ('polona:szematyzm-galicji-1895:s470', 'kazimierz-nowotarski', 'nauczyciel w Toustobabach', 'prawdopodobne', 'Ciąg kariery od Turkocina (1887–1891) – razem z bratem Aleksandrem przeniesiony do pow. podhajeckiego.'),
  ('polona:szematyzm-galicji-1895:s470', 'aleksander-nowotarski-1860', 'nauczyciel w Horożance', 'prawdopodobne', 'Razem z Kazimierzem w tym samym powiecie, ciąg kariery od Hanaczowa.'),
  ('polona:szematyzm-galicji-1899:s504', 'kazimierz-nowotarski', 'nauczyciel w Żukowie', 'prawdopodobne', 'Ciąg kariery nauczycielskiej (jedyny Kazimierz Nowotarski–nauczyciel w szematyzmie).'),
  ('polona:szematyzm-galicji-1903:s664', 'kazimierz-nowotarski', 'nauczyciel w Strutynie', 'prawdopodobne', 'Ciąg kariery nauczycielskiej; drugi Kazimierz w tym roczniku to urzędnik pocztowy w Krakowie.'),
  ('polona:szematyzm-galicji-1906:s590', 'kazimierz-nowotarski', 'nauczyciel kierujący szkoły w Laszkach', 'pewne', 'Laszki – tam mieszkała rodzina Kazimierza po ślubie w Jarosławiu 1904; na tej samej stronie brat Aleksander (Jarosław). Imię, nazwisko, miejsce i brat zgadzają się.'),
  ('polona:szematyzm-galicji-1906:s590', 'aleksander-nowotarski-1860', 'nauczyciel szkoły im. Konarskiego w Jarosławiu', 'prawdopodobne', 'Obok brata Kazimierza (Laszki); ciąg kariery nauczycielskiej.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

-- wpis z 1887 (Turkocin) teraz potwierdzony ciągiem kariery
update dowod set pewnosc = 'prawdopodobne', uzasadnienie = uzasadnienie || ' Porcja 133: potwierdzone ciągiem kariery Turkocin (1887–1891) → Toustobady (1895) → Żuków (1899) → Strutyn (1903) → Laszki (1906).'
where osoba = 'kazimierz-nowotarski' and dokument = (select id from dokument where klucz = 'polona:szematyzm-galicji-1887:s411');

update osoba set
  uwagi = uwagi || ' Porcja 133: NAUCZYCIEL szkół ludowych wg Szematyzmów Galicji: Turkocin, pow. przemyślański (1887–1891, zastępca), Toustobady, pow. podhajecki (1895, prowizoryczny), Żuków, pow. brzeżański (1899), Strutyn, pow. złoczowski (1903), Laszki, pow. jarosławski – nauczyciel kierujący szkoły 2-klasowej (1906). Brat Aleksander przez lata uczył w tych samych powiatach.'
where id = 'kazimierz-nowotarski';

update osoba set
  uwagi = uwagi || ' Porcja 133: dalsza kariera nauczycielska: Hanaczów (do 1891), Horożanka, pow. podhajecki (1895), pow. podhajecki 1899–1903, szkoła 4-klasowa im. Konarskiego w Jarosławiu (1906).'
where id = 'aleksander-nowotarski-1860';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 133: Kazimierz był nauczycielem ludowym 1887–1906 (Turkocin → Toustobady → Żuków → Strutyn → Laszki, kierownik szkoły 2-kl.). Dalej: szematyzmy 1909–1914 (czy nadal w Laszkach), Szematyzm Rady Szkolnej Krajowej, „Szkoła” (pismo TNSL) – nekrolog nauczyciela (zgon przed 1939); żona Franciszka Wisłocka zapewne z okresu Żuków/Strutyn (ślub ok. 1895–1903).'
where id = 90;
