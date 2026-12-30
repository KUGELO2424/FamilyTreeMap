-- Porcja 85 (30.12.2026): nowe wzmianki z Polony znalezione przez błędy OCR („Nielubowioz” zamiast „Nielubowicz”)
-- i przez zapytanie "Aleksander Tukalski". Wcześniejszy przegląd 1154 trafień „Nielubowicz” ich nie obejmował.
--  * Kalendarzyk Polityczny Wileński 1810, s. 113: Benedykt Nielubowicz wśród uczniów celujących szkoły pińskiej
--    (klasy wyższe) – zgadza się z chrztem Benedykta w 1793 r. (w 1809/10 miał ok. 16 lat) i z Pińskiem jako miejscem rodziny.
--    Na tej samej stronie w szkole lubieszowskiej (klasy wyższe) „Karol Iurkowski” – może ojciec Malwiny (Karol Jurkowski,
--    parafia lubieszowska), ale to tylko imię + nazwisko + okolica, więc niepewne.
--  * Słowo 135/1900: Kazimierz T.-N. ukończył Cesarską Szkołę Prawa w Petersburgu z wielkim złotym medalem (ranga kl. IX).
--  * Słowo 61/1901: Aleksander T.-N. wybrany do rady nadzorczej spółki W. Wiryon i S-ka (Komisja Poleska Mińskiego Tow. Rolniczego, Pińsk).
--    Obok „S. Nielubowicz” – może Stanisław T.-N. (1865–1911), ale bez drugiego członu nazwiska – nie przypisuję.
--  * Lista członków Warszawskiego Oddziału Cesarskiego Tow. Prawidłowego Myślistwa 1915, s. 9, nr 204:
--    „Nielubowicz–Tukalski Aleksander. – Al. Ujazdowska 20” – Aleksander żył w 1915 i mieszkał w Warszawie.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:kalendarzyk-wilenski:1810:113', 'kalendarz informacyjny',
   'Kalendarzyk Polityczny na rok 1810 dla Wydziału Uniwersytetu Imperatorskiego Wileńskiego, s. 113: „Uczniowie celujący” – szkoła pińska, klasy wyższe: „…Benedykt Nielubowicz”', 1810, null, null, 'Wilno', 'polski',
   '{"dzial":"UCZNIOWIE CELUIĄCY w Imperatorskim Wileńskim Uniwersytecie i jego wydziale (s. 100 nn.)","tekst":"W szkole Pińskiey, z klass wyż. Paweł Pietkiewicz, Antoni Chmielewski, Eliiasz Raykiewicz, Ludwik Malczewski, Dominik Pieczora, Mi. Orda, Kaspar Budziński, Benedykt Nielubowicz. Z klass niż. Leon Kraszewski, Kazimierz Kondracki, Karol Kaczanowski, Wincenty Zienkiewicz, Stanisław Pieczora, Tomasz Wagner, Piotr Orda, Ian Sobolewski, Serafin Korsak, Michał Szemetiło. W szkole Lubieszow. Z klass wyż. Karol Iurkowski, Grzegorz Trochimowicz, …"}',
   'https://polona.pl/item-view/fcfbdfa1-6648-46f0-a844-ce6772c425e2?page=134', '{polona_kalendarzyk1810_fcfbdfa1_s135.jpg}', '2026-12-30 21:35+01', 'browser',
   'Skan 135 (Polona, domena publiczna), odczyt sprawdzony na skanie. Szkoła pińska = szkoła powiatowa (dawniej pijarska) w Pińsku.'),
  ('polona:slowo:1900:135', 'wzmianka prasowa',
   'Słowo R. 19, nr 135 (15 VI 1900), s. 2: „Wiadomości osobiste” – Kazimierz Tukalski-Nielubowicz ukończył Cesarską Szkołę Prawa w Petersburgu', 1900, null, null, 'Warszawa', 'polski',
   '{"tekst":"Cesarską szkołę prawa w Petersburgu ukończył między innymi z odznaczeniem (wielki medal złoty z rangą kl. IX), rodak nasz p. Kazimierz Tukalski-Nielubowicz, z powiatu mińskiego."}',
   'https://polona.pl/item-view/d8ec387b-a0d4-459f-b981-74248262d4be?page=1', '{polona_slowo1900_135_s2_kazimierz.jpg}', '2026-12-30 21:30+01', 'browser',
   'OCR w Polonie: „Nielubowioz”. „Z powiatu mińskiego” – raczej z guberni mińskiej (Nienkowicze leżały w pow. pińskim gub. mińskiej).'),
  ('polona:slowo:1901:61', 'wzmianka prasowa',
   'Słowo R. 20, nr 61 (14 III 1901), s. 5: Komisja Poleska Mińskiego Tow. Rolniczego (Pińsk, 9 III) – do rady nadzorczej spółki W. Wiryon i S-ka wybrani „S. Świerzyński, S. Nielubowicz i Aleksander Tukalski-Nielubowicz”', 1901, null, null, 'Pińsk', 'polski',
   '{"tekst":"Przy balotowaniu wyszli z urny pp. S. Świerzyński, S. Nielubowicz i Aleksander Tukalski-Nielubowicz, którzy, nie posiadając udziałów Tow. leśnego, będą tem silniejszym łącznikiem na gruncie bezstronnym."}',
   'https://polona.pl/item-view/395660db-5c72-4a66-b9b4-9bfb656b01fb?page=4', '{polona_slowo1901_61_s5_aleksander.jpg}', '2026-12-30 21:24+01', 'browser',
   'Korespondencja z Pińska, zebranie w sali ratusza pińskiego pod przewodnictwem ks. Hieronima Druckiego-Lubeckiego. OCR: „Nielubowioz”.'),
  ('polona:myslistwo:1915:9', 'druk',
   'Lista członków Warszawskiego Oddziału Cesarskiego Towarzystwa Prawidłowego Myślistwa 1915, s. 9, nr 204: „Nielubowicz–Tukalski Aleksander. – Al. Ujazdowska 20”', 1915, null, null, 'Warszawa', 'polski',
   '{"tekst":"204. Nielubowicz—Tukalski Aleksander. — Al. Ujazdowska 20."}',
   'https://polona.pl/item-view/8661c4fd-7bd4-45cd-9cf3-030993412311?page=10', '{polona_myslistwo1915_8661c4fd_s11.jpg}', '2026-12-30 21:40+01', 'browser',
   'Skan 11 (Polona, domena publiczna).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('polona:kalendarzyk-wilenski:1810:113', 'benedykt-tukalski-nielubowicz', 'uczeń celujący szkoły pińskiej (klasy wyższe), 1809/10', 'prawdopodobne', 'Imię, nazwisko, Pińsk i wiek (ochrzczony 1793) zgadzają się; innego Benedykta Nielubowicza w tym czasie nie znamy.'),
  ('polona:kalendarzyk-wilenski:1810:113', 'malwina-jurkowska', 'wzmianka o (może) ojcu, Karolu Jurkowskim, uczniu szkoły w Lubieszowie', 'niepewne', 'Tylko imię i nazwisko ojca oraz parafia lubieszowska; Malwina ur. ok. 1845, więc Karol miałby wtedy ok. 50 lat.'),
  ('polona:slowo:1900:135', 'kazimierz-tukalski-nielubowicz', 'absolwent Cesarskiej Szkoły Prawa w Petersburgu (1900)', 'prawdopodobne', 'Imię i podwójne nazwisko, gubernia mińska, wiek (ur. 1878) – pasuje do ukończenia szkoły w 1900 r.'),
  ('polona:slowo:1901:61', 'aleksander-tukalski-nielubowicz', 'członek Komisji Poleskiej Mińskiego Tow. Rolniczego, wybrany do rady nadzorczej', 'pewne', 'Pełne imię i podwójne nazwisko, Pińsk, ziemianin – zgadza się z aktem 19/1891 (Planta-Murowana).'),
  ('polona:myslistwo:1915:9', 'aleksander-tukalski-nielubowicz', 'członek Towarzystwa Myśliwskiego, adres w Warszawie (1915)', 'prawdopodobne', 'Pełne imię i podwójne nazwisko; w 1911 r. rodzina była już związana z Warszawą (ślub Marty, zgony Jana i Leokadii).')
) as x(klucz, osoba, rola, pewnosc, uz) on x.klucz = d.klucz;

update osoba set uwagi = uwagi || ' 30.12.2026 (porcja 85): w roku szkolnym 1809/10 uczeń celujący klas wyższych szkoły w Pińsku (Kalendarzyk Polityczny Wileński 1810, s. 113) – zgadza się z chrztem w 1793 r.'
where id = 'benedykt-tukalski-nielubowicz';

update osoba set uwagi = uwagi || ' 30.12.2026 (porcja 85): w 1900 r. ukończył Cesarską Szkołę Prawa (Училище правоведения) w Petersburgu z wielkim złotym medalem i rangą kl. IX (Słowo 135/1900) – był więc prawnikiem i urzędnikiem w randze radcy tytularnego.'
where id = 'kazimierz-tukalski-nielubowicz';

update osoba set uwagi = uwagi || ' 30.12.2026 (porcja 85): III 1901 członek Komisji Poleskiej Mińskiego Tow. Rolniczego w Pińsku, wybrany do rady nadzorczej spółki leśnej W. Wiryon i S-ka (Słowo 61/1901). W 1915 r. członek Warszawskiego Oddziału Cesarskiego Tow. Prawidłowego Myślistwa, mieszkał w Warszawie, Al. Ujazdowskie 20 (Lista członków 1915, nr 204) – żył więc jeszcze w 1915 r.'
where id = 'aleksander-tukalski-nielubowicz';

update osoba set uwagi = uwagi || ' 30.12.2026 (porcja 85): w Kalendarzyku Wileńskim 1810 (s. 113) wśród uczniów celujących szkoły w Lubieszowie jest „Karol Iurkowski” – może jej ojciec (niepewne).'
where id = 'malwina-jurkowska';
