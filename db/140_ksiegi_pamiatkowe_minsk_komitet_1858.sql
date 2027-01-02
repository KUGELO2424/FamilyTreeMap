-- Porcja 140 (2.01.2027): rosyjskie druki urzędowe z Internet Archive (pełny tekst).
-- 1) Mateusz Julian (ur. 1823), syn Adama = „Матвей Адамовичъ Тукальскій-Нелюбовичъ”, sekretarz kolegialny, członek
--    Mińskiego Komitetu Gubernialnego do spraw włościańskich z pow. pińskiego (1858) – Sbornik prawitielstwiennych
--    rasporiażenij po ustrojstwu byta kriestjan, t. 1 (1869), s. 262–263; ta sama lista w „Sowriemienniku” 1858
--    (przedruk w dziełach Czernyszewskiego, t. 4, 1906).
-- 2) Pamiatnaja kniżka gub. mińskiej na 1903 r. (wyd. 1904), wykaz ziemian pow. pińskiego: s. 48 nr 45 Władysław
--    Benedyktowicz (Wiesznia, gm. Witczewska, 3 stan, poczta Stolin); s. 52 nr 97 Iwan (Jan) Benedyktowicz (Nienkowicze,
--    gm. Moroczna, 2 stan, poczta Pińsk), nr 98 Stanisław Władysławowicz (Mutwica, gm. Moroczna, 2 stan, poczta Pińsk).
-- 3) Pamiatnaja kniżka gub. mińskiej na 1914 r. (wyd. 1915), s. 190: Kazimierz Iwanowicz – honorowy sędzia pokoju pow. pińskiego.
-- Wynik ujemny / bez zmian w drzewie: Osip (Józef) i Bolesław Adamowicze Nielubowiczowie – urzędnicy w Grodnie 1864–1902,
--   Henryk Adamowicz Nielubowicz – buchalter w Siedlcach 1886–1896; zawsze bez „Tukalski” (zob. porcja 115) – nie łączę z Adamem (zm. 1838).
-- Józef Nielubowicz – kasjer w Grodnie i członek loży masońskiej w Grodnie (ok. 1810–1820; JBC i „O masonii w Polsce”) – też bez „Tukalski”.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('ia:sbornik-komitety:1858:minsk', 'spis urzędowy',
   'Sbornik prawitielstwiennych rasporiażenij po ustrojstwu byta kriestjan, t. 1 (1869), s. 262–263: skład Mińskiego Komitetu Gubernialnego (1858) – Matwiej Adamowicz Tukalski-Nielubowicz', 1858, null, null, 'Mińsk', 'rosyjski',
   '{"wycinek":"Пинскому: 9) Кол. Рег. Александръ Александровичъ Скирмунтъ, 10) Кол. Секр. Матвѣй Адамовичъ Тукальскій-Нелюбовичъ; Кандидатъ, отставной Ротмистръ Адамъ Игнатьевичъ Статковскій","komitet":"Минскій Губернскій Комитетъ (по улучшенію быта помѣщичьихъ крестьянъ)","przewodniczacy":"gubernialny marszałek szlachty Ludwik Antonowicz Słotwiński","ta_sama_lista":"Sowriemiennik 1858 – przedruk: Czernyszewski, Połnoje sobranije soczinienij t. 4 (1906), ia: completecollecte0004ngch"}',
   'https://archive.org/details/sbornikpravitel01otdigoog', '{}', '2027-01-02 14:30+01', 'api',
   'Skan Google Books w IA; strony nie pobrano. Komitety gubernialne działały 1858–1859 (przygotowanie uwłaszczenia).'),
  ('ia:pamiatnaja-minsk:1903:ziemianie-pinsk', 'spis adresowy',
   'Pamiatnaja kniżka Minskoj gubiernii na 1903 god, wykaz ziemian pow. pińskiego, s. 48 i 52: Władysław, Iwan (Jan) i Stanisław Tukalscy-Nielubowiczowie', 1903, null, null, 'Pińsk', 'rosyjski',
   '{"s48_nr45":"Нелюбовичъ-Тукальскій Владиславъ Венедиктовичъ, губ. секр. | Вешня, Витчевской [волости], 3 [станъ] | Столинъ","s52_nr97":"Тукальскій-Нелюбовичъ Иванъ Венедиктовичъ, двор. | Неньковичи, Морочанской, 2 | Пинскъ","s52_nr98":"Тукальскій-Нелюбовичъ Станиславъ Владиславовичъ, двор. | Мутвица, Морочанской, 2 | Пинскъ","kolumny":"nazwisko i stan – majątek, gmina, stan policyjny – poczta"}',
   'https://archive.org/details/TheMemorialBooksOfTheMinskProvince',
   '{/skany/ia_pamiatnaja_minsk_1903_s48_wladyslaw_wiesznia.jpg,/skany/ia_pamiatnaja_minsk_1903_s52_jan_stanislaw.jpg}',
   '2027-01-02 14:38+01', 'api', 'Plik 1903_PK_Minskoy_gub_1904, strony (leaf) 416 i 420. Domena publiczna.'),
  ('ia:pamiatnaja-minsk:1914:pinsk-sedziowie', 'spis urzędowy',
   'Pamiatnaja kniżka Minskoj gubiernii na 1914 god (wyd. 1915), s. 190: Kazimierz Iwanowicz Tukalski-Nielubowicz – honorowy sędzia pokoju pow. pińskiego', 1914, null, null, 'Pińsk', 'rosyjski',
   '{"wycinek":"Почетн. мир. судьи: … Ив. Мих. Орда, к. а. Никол. Георг. Мревловъ и Каз. Ив. Тукальскій-Нелюбовичъ","dzial":"Pińskij ujezd – Ujezdnyj Sjezd"}',
   'https://archive.org/details/TheMemorialBooksOfTheMinskProvince',
   '{/skany/ia_pamiatnaja_minsk_1914_s190_kazimierz_sedzia.jpg}',
   '2027-01-02 14:39+01', 'api', 'Plik 1914_Pam_kn_Minsk_gub_1915, leaf 205. Domena publiczna.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('ia:sbornik-komitety:1858:minsk', 'mateusz-julian-tukalski-nielubowicz', 'członek komitetu', 'pewne', '„Матвѣй Адамовичъ Тукальскій-Нелюбовичъ”, sekretarz kolegialny, członek z pow. pińskiego – imię, patronimik (syn Adama), nazwisko i powiat zgodne.'),
  ('ia:pamiatnaja-minsk:1903:ziemianie-pinsk', 'wladyslaw-tukalski-nielubowicz', 'właściciel', 'pewne', 'Władysław Benedyktowicz, sekretarz gubernialny – Wiesznia.'),
  ('ia:pamiatnaja-minsk:1903:ziemianie-pinsk', 'jan-tukalski-nielubowicz', 'właściciel', 'pewne', 'Iwan Benedyktowicz – Nienkowicze.'),
  ('ia:pamiatnaja-minsk:1903:ziemianie-pinsk', 'stanislaw-tukalski-nielubowicz', 'właściciel', 'pewne', 'Stanisław Władysławowicz – Mutwica.'),
  ('ia:pamiatnaja-minsk:1914:pinsk-sedziowie', 'kazimierz-tukalski-nielubowicz', 'sędzia', 'pewne', '„Каз. Ив.” – Kazimierz syn Jana (Iwana), właściciel Nienkowicz w pow. pińskim.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set pewnosc = 'pewne', uwagi = uwagi || ' Porcja 140: w 1858 r. „Матвѣй Адамовичъ Тукальскій-Нелюбовичъ”, sekretarz kolegialny, był członkiem Mińskiego Komitetu Gubernialnego (przygotowanie uwłaszczenia chłopów) z pow. pińskiego (Sbornik prawitielstwiennych rasporiażenij, t. 1, 1869, s. 262–263).'
  where id = 'mateusz-julian-tukalski-nielubowicz';

update osoba set uwagi = uwagi || ' Porcja 140: w 1914 r. honorowy sędzia pokoju pow. pińskiego (Pamiatnaja kniżka Minskoj gub. na 1914, s. 190).'
  where id = 'kazimierz-tukalski-nielubowicz';

update osoba set uwagi = uwagi || ' Porcja 140: w wykazie ziemian pow. pińskiego 1903 – Wiesznia, gm. Witczewska, poczta Stolin; ranga: sekretarz gubernialny (Pamiatnaja kniżka Minskoj gub. na 1903, s. 48).'
  where id = 'wladyslaw-tukalski-nielubowicz';

insert into pobyt (osoba, miejsce, rok_od, rok_do, rodzaj, opis, pewnosc, zrodlo) values
  ('mateusz-julian-tukalski-nielubowicz', 'minsk', 1858, 1859, 'praca', 'członek Mińskiego Komitetu Gubernialnego z pow. pińskiego (sekretarz kolegialny)', 'pewne', 'Sbornik prawitielstwiennych rasporiażenij, t. 1 (1869), s. 262–263'),
  ('kazimierz-tukalski-nielubowicz', 'pinsk', 1914, 1914, 'praca', 'honorowy sędzia pokoju pow. pińskiego', 'pewne', 'Pamiatnaja kniżka Minskoj gub. na 1914, s. 190'),
  ('stanislaw-tukalski-nielubowicz', 'mutwica', 1903, 1903, 'mieszkanie', 'właściciel majątku Mutwica (gm. Moroczna)', 'pewne', 'Pamiatnaja kniżka Minskoj gub. na 1903, s. 52');
