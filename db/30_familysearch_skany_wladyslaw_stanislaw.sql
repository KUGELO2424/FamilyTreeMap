-- Porcja 30 (29.12.2026, 21:15–21:40): skany FamilySearch (kolekcja 4158550) dla czterech aktów, które w porcji 29
-- znaliśmy tylko z indeksu. Odczyty i tłumaczenia: badania/skany/1864-1907-familysearch-wladyslaw-stanislaw.md,
-- dziennik: badania/familysearch/README.md. Daty w aktach – stary styl; w polach bazy – nowy styl.
-- Wynik:
--  * Ślub Władysława i Malwiny: 28 IV 1864 w kościele w Lubieszowie (parafia Malwiny); rodzice Malwiny – Karol i Ewelina (?) z Obuchowskich (?) Jurkowscy.
--    W akcie Władysław jest synem „Benedykta i Pauliny z O'Brinów” – kolejne potwierdzenie matki.
--  * Stanisław Benedykt: ur. 28 III 1865 w majątku Newel (?), ochrzczony w Pińsku 22 IV 1865 (akt 32); chrzestni – stryj Iwan (Jan) Nielubowicz i babka Paulina Nielubowicz, wdowa
--    (czyli Benedykt nie żył już w 1865).
--  * Władysław: zm. 24 VIII 1907 w Mutwicy na dyzenterię, 74 l., pochowany 27 VIII 1907 na cmentarzu w Nienkowiczach (akt 110/1907 Pińsk);
--    zostawił żonę Malwinę Karolównę z Jurkowskich i syna Stanisława-Benedykta.
--  * Ślub Stanisława i Anny: 30 XI 1896 w kościele w Prużanie (parafia Anny, gub. grodzieńska), z dyspensą Stolicy Apostolskiej
--    od pokrewieństwa II/III stopnia, bez zapowiedzi; Anna – córka Iwana i An… (?) z Gryszkiewiczów (?) Korsaków, z majątku Kut… (?) w parafii prużańskiej.

insert into miejsce (id, nazwa, rodzaj, powiat, wojewodztwo, kraj, uwagi) values
  ('lubieszow', 'Lubieszów', 'miasteczko', 'rejon kamieński (Kamień Koszyrski)', 'obwód wołyński', 'Ukraina',
   'W 1864 gubernia mińska, powiat piński (Любешов). Parafia rzymskokatolicka – ślub Władysława T.-N. z Malwiną Jurkowską 1864.'),
  ('pruzany', 'Prużana', 'miasto', 'rejon prużański', 'obwód brzeski', 'Białoruś',
   'W 1896 gubernia grodzieńska, powiat prużański (Пружаны). Parafia rzymskokatolicka – ślub Stanisława Benedykta T.-N. z Anną Korsak 1896.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('familysearch:007766650:433:1', 'akt ślubu',
   'Akt ślubu nr 1/1864, parafia rzymskokatolicka w Lubieszowie: Władysław Nielubowicz i Malwina Jurkowska', 1864, '1', 'Lubieszów rzymskokatolicka', 'Lubieszów', 'rosyjski',
   '{"slub":"28 IV 1864 s. st. (10 V n. st.), kościół parafialny rzymskokatolicki w Lubieszowie, ks. Jerzy (?) Leonowicz (?), administrator parafii; trzy zapowiedzi (19, 22 (?) i 26 IV)","pan_mlody":"szlachcic Władysław Nielubowicz, kawaler, 30 l., z parafii pińskiej","panna_mloda":"szlachcianka Malwina Jurkowska, panna, 19 l., z parafii lubieszowskiej","rodzice_pana_mlodego":"szlachta Benedykt i Paulina z O''Brinów (?) Tukalscy-Nielubowiczowie, prawowici małżonkowie","rodzice_panny_mlodej":"szlachta Karol i Ewelina (?) z Obuchowskich (?) Jurkowscy, prawowici małżonkowie","swiadkowie":"szlachta Dymitr (?) Radziejewski (?), Artemiusz (?) Tarasiewicz (?), Ludwik Balski (?) i inni","indeks_familysearch":"6VSL-P4LM: Владислав Нелюбович, 30 l., ojciec Бенедикт; Мальвина Юрковска, 19 l., ojciec Карл","film":"007766650, zdjęcie 433, prawa strona, akt 1"}',
   'https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSM4-7S61-3', '2026-12-29 21:18+01', 'browser',
   'Odczytane ze skanu. Imię matki Malwiny i nazwiska świadków niepewne.'),
  ('familysearch:007766650:475:32', 'akt urodzenia',
   'Akt chrztu nr 32/1865, parafia rzymskokatolicka w Pińsku: Stanisław Benedykt Tukalski-Nielubowicz', 1865, '32', 'Pińsk rzymskokatolicka', 'Pińsk', 'rosyjski',
   '{"chrzest":"22 IV 1865 s. st. (4 V n. st.), kościół parafialny w Pińsku, o. Cyryl (?) Zienkiewicz, franciszkanin, wikariusz","dziecko":"Stanisław Benedykt","rodzice":"szlachta, ziemianie Władysław i Malwina z Jurkowskich Tukalscy-Nielubowiczowie, prawowici małżonkowie","urodzony":"28 III 1865 s. st. (9 IV n. st.), majątek Newel (?) (Невель?), parafia pińska","chrzestni":"szlachta, ziemianie Iwan (Jan) Nielubowicz z Pauliną Nielubowicz, wdową","obecni":"szlachcic Ludwik Stelski (?) i Stefania Andrzejewicz (?), wdowa","indeks_familysearch":"6VS5-3RBP: Станислав Тукальский, ur. 28 марта 1865, rodzice Владислав Тукальский, Мальвина Юрковска","film":"007766650, zdjęcie 475, prawa strona, akt 32"}',
   'https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSM4-7S61-M', '2026-12-29 21:25+01', 'browser',
   'Odczytane ze skanu. Nazwa majątku urodzenia niepewna (Newel nad Piną?). Chrzestni to stryj Jan Antoni i babka Paulina z O''Brienów.'),
  ('familysearch:007766805:24:110', 'akt zgonu',
   'Akt zgonu (pochówku) nr 110/1907, parafia rzymskokatolicka w Pińsku: Władysław Tukalski-Nielubowicz', 1907, '110', 'Pińsk rzymskokatolicka', 'Pińsk', 'rosyjski',
   '{"zgon":"24 VIII 1907 s. st. (6 IX n. st.), majątek Mutwica, na dyzenterię","zmarly":"Władysław Benedyktowicz Tukalski-Nielubowicz, szlachcic powiatu pińskiego gub. mińskiej, ziemianin majątku Mutwica, parafianin kościoła pińskiego","wiek":74,"pozostawil":"żonę Malwinę Karolównę z Jurkowskich i syna Stanisława-Benedykta","pochowek":"27 VIII 1907 s. st., ks. Zd. (?) Wojciechowski, cmentarz rzymskokatolicki w Nienkowiczach (?)","indeks_familysearch":"6VS2-XJNH: Владислав Венедиктович Тукальский, 74 l., zm. 24 августа 1907, żona Мальвина Карловна Юрковска","film":"007766805, zdjęcie 24, lewa strona, akt 110"}',
   'https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSMZ-QZB7', '2026-12-29 21:30+01', 'browser',
   'Odczytane ze skanu. Miejsce pochówku („на Неньковичскомъ … кладбищѣ”) zgadza się z drzewo.txt („pochowany w Jenkowiczach”).'),
  ('familysearch:007766645:459:12', 'akt ślubu',
   'Akt ślubu nr 12/1896, parafia rzymskokatolicka w Prużanie: Stanisław Benedykt Tukalski-Nielubowicz i Anna Korsak', 1896, '12', 'Prużana rzymskokatolicka', 'Prużana', 'rosyjski',
   '{"slub":"30 XI 1896 s. st. (12 XII n. st.), kościół parafialny rzymskokatolicki w Prużanie, ks. dziekan prużański (?), na podstawie dyspensy Stolicy Apostolskiej od pokrewieństwa II i III stopnia, bez zapowiedzi","pan_mlody":"szlachcic Stanisław-Benedykt Tukalski-Nielubowicz, kawaler, 31 l., z majątku Newel (?), parafia pińska, gub. mińska","panna_mloda":"szlachcianka Anna Korsak, panna, 21 l., z majątku Kut… (?), parafia prużańska","rodzice_pana_mlodego":"szlachta Władysław i Malwina z Jurkowskich Tukalscy-Nielubowiczowie","rodzice_panny_mlodej":"szlachta Iwan (Jan) i An… (?) z Gryszkiewiczów (?) Korsakowie","indeks_familysearch":"6VSL-DWCY: Станислав-Бенедикт Тукальский-Нелюбович, 31 l., ojciec Владислав; Анна Корсак, 21 l., ojciec Иван Корсак","film":"007766645, zdjęcie 459, lewa strona, akt 12"}',
   'https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSM4-DSWF-G', '2026-12-29 21:36+01', 'browser',
   'Odczytane ze skanu (kolumny 1–3; świadków nie odczytano). Księga Prużany zamknięta przez dziekana prużańskiego w I 1897. Dyspensa od pokrewieństwa II/III stopnia: Stanisław i Anna byli krewnymi – może przez Jurkowskich albo O''Brienów; do ustalenia.');

update osoba set ur_miejsce_pewne = false,
  uwagi = uwagi || ' 29.12.2026 (porcja 30, skan aktu 32/1865 Pińsk): ochrzczony 22 IV 1865 s. st. jako „Stanisław Benedykt”, ur. w majątku Newel (?) parafii pińskiej; chrzestni stryj Iwan (Jan) i babka Paulina Nielubowicz, wdowa. W 1896 nadal „z majątku Newel (?)”. Ślub w Prużanie z dyspensą od pokrewieństwa II/III stopnia.'
where id = 'stanislaw-tukalski-nielubowicz';

update osoba set pewnosc = 'pewne', zg_miejsce = 'mutwica',
  uwagi = uwagi || ' 29.12.2026 (porcja 30, skany): ślub 28 IV 1864 w Lubieszowie (akt 1/1864); zm. 24 VIII 1907 s. st. w Mutwicy na dyzenterię, 74 l., ziemianin Mutwicy, pochowany 27 VIII 1907 na cmentarzu w Nienkowiczach (akt 110/1907 Pińsk).'
where id = 'wladyslaw-tukalski-nielubowicz';

update osoba set pewnosc = 'pewne', ur_rok = 1845, ur_okolo = true,
  uwagi = uwagi || ' 29.12.2026 (porcja 30, skan aktu ślubu 1/1864 Lubieszów): córka szlachty Karola i Eweliny (?) z Obuchowskich (?) Jurkowskich, z parafii lubieszowskiej; w 1907 przeżyła męża.'
where id = 'malwina-jurkowska';

update osoba set
  uwagi = uwagi || ' 29.12.2026 (porcja 30, skan aktu ślubu 12/1896 Prużana): córka Iwana i An… (?) z Gryszkiewiczów (?) Korsaków, z majątku Kut… (?) parafii prużańskiej (gub. grodzieńska). Ślub z dyspensą od pokrewieństwa II/III stopnia – była krewną męża.'
where id = 'anna-skorsak';

update osoba set
  uwagi = uwagi || ' 29.12.2026: w 1865 „Паулина Нелюбовичъ, вдова” – chrzestna wnuka Stanisława (akt 32/1865 Pińsk); w akcie ślubu syna Władysława (1864) „Павлины съ Обриновъ (?)”.'
where id = 'paulina-obrien';

update osoba set
  uwagi = uwagi || ' 29.12.2026: w IV 1865 Paulina była już wdową (akt 32/1865 Pińsk) – zgadza się z datą zgonu 1856.'
where id = 'benedykt-tukalski-nielubowicz';

update malzenstwo set miejsce = 'lubieszow', pewnosc = 'pewne',
  uwagi = 'Akt ślubu 1/1864 Lubieszów (skan): 28 IV 1864 s. st. (= 10 V n. st.); Władysław 30 l., syn Benedykta i Pauliny; Malwina 19 l., córka Karola i Eweliny (?) z Obuchowskich (?) Jurkowskich. Trzy zapowiedzi.'
where a = 'wladyslaw-tukalski-nielubowicz' and b = 'malwina-jurkowska';

update malzenstwo set miejsce = 'pruzany',
  uwagi = 'Akt ślubu 12/1896 Prużana (skan): 30 XI 1896 s. st. (= 12 XII n. st.), z dyspensą Stolicy Apostolskiej od pokrewieństwa II/III stopnia, bez zapowiedzi; Stanisław-Benedykt 31 l., syn Władysława i Malwiny; Anna Korsak 21 l., córka Iwana i An… (?) z Gryszkiewiczów (?). Potwierdzają je też akty chrztu dzieci (1898, 1902) i zgonu Stanisława (1911).'
where a = 'stanislaw-tukalski-nielubowicz' and b = 'anna-skorsak';

update rodzic set pewnosc = 'pewne', uzasadnienie = 'Akt chrztu 32/1865 Pińsk (skan): syn Władysława i Malwiny z Jurkowskich; akt ślubu 12/1896 Prużana: te same imiona rodziców.'
where dziecko = 'stanislaw-tukalski-nielubowicz' and rodzic = 'malwina-jurkowska';
update rodzic set uzasadnienie = uzasadnienie || ' Akt chrztu 32/1865 Pińsk (skan) i akt zgonu Władysława 110/1907 (zostawił syna Stanisława-Benedykta).'
where dziecko = 'stanislaw-tukalski-nielubowicz' and rodzic = 'wladyslaw-tukalski-nielubowicz';
update rodzic set uzasadnienie = uzasadnienie || ' Akt ślubu 1/1864 Lubieszów (skan): syn Benedykta i Pauliny z O''Brinów (?); akt zgonu 110/1907: „Владиславъ Венедиктовичъ”.'
where dziecko = 'wladyslaw-tukalski-nielubowicz' and rodzic in ('benedykt-tukalski-nielubowicz', 'paulina-obrien');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('familysearch:007766650:433:1', 'wladyslaw-tukalski-nielubowicz', 'pan młody', 'pewne', 'Akt ślubu, odczytany ze skanu.'),
  ('familysearch:007766650:433:1', 'malwina-jurkowska', 'panna młoda', 'pewne', 'Akt ślubu, odczytany ze skanu.'),
  ('familysearch:007766650:433:1', 'benedykt-tukalski-nielubowicz', 'ojciec pana młodego', 'pewne', 'Benedykt Tukalski-Nielubowicz.'),
  ('familysearch:007766650:433:1', 'paulina-obrien', 'matka pana młodego', 'prawdopodobne', 'Paulina „съ Обриновъ (?)” – nazwisko rodowe odczytane niepewnie, ale pasuje do O''Bryn z aktu 575/1909.'),
  ('familysearch:007766650:475:32', 'stanislaw-tukalski-nielubowicz', 'ochrzczony', 'pewne', 'Akt chrztu, odczytany ze skanu.'),
  ('familysearch:007766650:475:32', 'wladyslaw-tukalski-nielubowicz', 'ojciec', 'pewne', 'Władysław T.-N., ziemianin.'),
  ('familysearch:007766650:475:32', 'malwina-jurkowska', 'matka', 'pewne', 'Malwina z Jurkowskich.'),
  ('familysearch:007766650:475:32', 'jan-tukalski-nielubowicz', 'chrzestny', 'prawdopodobne', '„Иванъ Нелюбовичъ” – stryj dziecka; imię i nazwisko się zgadzają, w akcie bez pokrewieństwa.'),
  ('familysearch:007766650:475:32', 'paulina-obrien', 'chrzestna', 'prawdopodobne', '„Павлина Нелюбовичъ, вдова” – babka dziecka; imię, nazwisko i wdowieństwo się zgadzają.'),
  ('familysearch:007766805:24:110', 'wladyslaw-tukalski-nielubowicz', 'zmarły', 'pewne', 'Akt zgonu, odczytany ze skanu.'),
  ('familysearch:007766805:24:110', 'malwina-jurkowska', 'wdowa', 'pewne', '„Мальвину Карловну урожд. Юрковскую”.'),
  ('familysearch:007766805:24:110', 'stanislaw-tukalski-nielubowicz', 'syn zmarłego', 'pewne', '„Сына Станислава-Бенедикта”.'),
  ('familysearch:007766645:459:12', 'stanislaw-tukalski-nielubowicz', 'pan młody', 'pewne', 'Akt ślubu, odczytany ze skanu.'),
  ('familysearch:007766645:459:12', 'anna-skorsak', 'panna młoda', 'pewne', 'Anna Korsak, 21 l.'),
  ('familysearch:007766645:459:12', 'wladyslaw-tukalski-nielubowicz', 'ojciec pana młodego', 'pewne', 'Władysław T.-N.'),
  ('familysearch:007766645:459:12', 'malwina-jurkowska', 'matka pana młodego', 'pewne', 'Malwina z Jurkowskich.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet, status) values
  ('anna-skorsak',
   'Jak Anna Korsak była spokrewniona z mężem Stanisławem Benedyktem? Ślub w Prużanie 1896 wymagał dyspensy od pokrewieństwa II/III stopnia.',
   'Pokrewieństwo II/III stopnia (kanoniczne) = wspólni dziadkowie jednej strony i pradziadkowie drugiej. Szukać rodziców Iwana Korsaka i jego żony (z Gryszkiewiczów?) – księgi Prużany i Pińska na FamilySearch (kolekcja 4158550), Geneteka (gub. grodzieńska). Sprawdzić, czy któraś babka Anny była z Jurkowskich, Tukalskich albo O''Brienów.',
   2, 'otwarte');
