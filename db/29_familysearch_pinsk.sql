-- Porcja 29 (29.12.2026, 20:30–21:10): Geneteka (Warszawa, Białoruś: Pińsk) i FamilySearch
-- („Беларусь, Минск Метрические Книги, 1700–1965”, kolekcja 4158550: księgi rzymskokatolickiej parafii w Pińsku,
-- Narodowe Archiwum Historyczne Białorusi w Mińsku). Na FamilySearch zalogował się właściciel; przeglądane ręcznie,
-- pojedyncze strony, nic nie pobrane. Dziennik: badania/familysearch/README.md, odczyty: badania/skany/1898-1911-pinsk-familysearch-tukalscy.md, badania/familysearch/README.md.
-- Daty w polach osoby/małżeństwa – nowy styl (kalendarz gregoriański); w aktach pińskich daty są w starym stylu (+12 dni w XIX w., +13 w XX w.).
-- Wynik:
--  * Anna, żona Stanisława Benedykta, to Anna z Korsaków (Корсакъ), nie „Skorsak” (drzewo.txt: „z domu Skorsak” = „z d. Korsak”).
--  * Stanisław Benedykt: ur. 28 III 1865 s. st., ślub 30 XI 1896 s. st., zm. 22 II 1911 s. st. w pociągu na stacji Łuków (udar), pochowany 2 IV 1911 s. st. w Pińsku.
--  * Nowa córka: Sylwia Maria (ur. 23 X 1897 s. st. w Mutwicy, zm. 26 III 1911 s. st. w Milanówku?, pow. błoński).
--  * Hieronim Jan: ur. 30 I 1902 s. st. (12 II n. st.) w Mutwicy – akt chrztu, nie 10.12.1902 jak w drzewo.txt.
--  * Kazimierz: ur. 29 VII 1878 s. st. w Nienkowiczach, syn Jana i Leokadii z Mogilnickich; chrzestny – stryj Władysław.
--  * Władysław: ślub z Malwiną Jurkowską (córką Karola) 28 IV 1864 s. st., zm. 24 VIII 1907 s. st. (indeks).
--  * Aleksander T.-N. (świadek chrztu Hieronima 1902), jego żona Helena z Młodzianowskich (Gazeta Sądowa 9/1933: siostra Hipolita Młodzianowskiego) i córka Irena (ur. 1890) – gałąź boczna, związek nieustalony.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('familysearch:007766651:793:26', 'akt urodzenia',
   'Akt chrztu nr 26/1898, parafia rzymskokatolicka w Pińsku: Sylwia Maria Tukalska-Nielubowicz', 1898, '26', 'Pińsk rzymskokatolicka', 'Pińsk', 'rosyjski',
   '{"chrzest":"18 I 1898 s. st., kościół parafialny rzymskokatolicki w Pińsku, wikariusz ks. Mackiewicz","dziecko":"Sylwia-Maria (Сильвiя-Марiя)","rodzice":"szlachta Stanisław i Anna z Korsaków (ур. Корсакъ) Tukalscy-Nielubowiczowie, prawowici małżonkowie","urodzona":"23 X 1897 s. st., majątek Mutwica, parafia pińska","chrzestni":"Antoni (?) Andrzejewicz (?) z Leontyną (?) Ordą (?)","obecni":"Antoni Paszkiewicz (?) i Elena Nielubowicz","indeks_geneteka":"1898, akt 26, Pińsk, Tukalska-Nielubowicz Sylwia Maria, ojciec Stanisław, matka Anna Korsak; uwagi: szlachta (indeksował Rafał_Albiński)","film":"007766651, zdjęcie 793"}',
   'https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSM4-8S6C?i=788&cat=782578', '2026-12-29 20:55+01', 'browser',
   'Odczytane ze skanu (prawa strona, drugi akt). Link z Geneteki prowadzi do zdjęcia 789 (początek roku 1898); akt jest na zdjęciu 793. Indeks FamilySearch: ur. 23 X 1897.'),
  ('familysearch:007766805:136:26', 'akt zgonu',
   'Akt zgonu (pochówku) nr 26/1911, parafia rzymskokatolicka w Pińsku: Stanisław Benedykt Tukalski-Nielubowicz', 1911, '26', 'Pińsk rzymskokatolicka', 'Pińsk', 'rosyjski',
   '{"zgon":"22 II 1911 s. st. (7 III n. st.), w wagonie pociągu pasażerskiego na stacji Łuków, na udar (апоплектическiй ударъ?)","zmarly":"Stanisław-Benedykt Władysławowicz Tukalski-Nielubowicz, szlachcic powiatu pińskiego gub. mińskiej","wiek":45,"pozostawil":"żonę Annę Iwanównę z Korsaków, syna Hieronima-Iwana i córkę Sylwię-Marię","pochowek":"2 IV 1911 s. st., cmentarz rzymskokatolicki w Pińsku, ks. Wojtkiewicz (?); ciało przywiezione ze stacji Łuków za zezwoleniem gubernatora siedleckiego z 24 II 1911 nr 124 (?)","indeks_familysearch":"Станиславь-Венедикт Владиславов Тукальский, 45 l., zm. 22 февраля 1911","film":"007766805, zdjęcie 136"}',
   'https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSMZ-QZXQ', '2026-12-29 21:05+01', 'browser',
   'Odczytane ze skanu (lewa strona, akt środkowy). Rozwiązuje zagadkę 49: aktu nie ma w Łukowie, bo zgon wpisano w Pińsku przy pogrzebie. Zgadza się z Kurjerem Warszawskim 67/1911 (zgon w pociągu) i Słowem 72/1911 (l. 45, Pińsk).'),
  ('familysearch:007766805:136:27', 'akt zgonu',
   'Akt zgonu (pochówku) nr 27/1911, parafia rzymskokatolicka w Pińsku: Sylwia Maria Tukalska-Nielubowicz', 1911, '27', 'Pińsk rzymskokatolicka', 'Pińsk', 'rosyjski',
   '{"zgon":"26 III 1911 s. st. (8 IV n. st.), wieś Milanówek (?) (Миланувекъ?), pow. błoński, gub. warszawska, na suchoty (?)","zmarla":"Sylwia-Maria, córka szlachty Stanisława-Benedykta i Anny z Korsaków Tukalskich-Nielubowiczów","wiek":13,"pochowek":"2 IV 1911 s. st., cmentarz rzymskokatolicki w Pińsku; ciało przywiezione za zezwoleniem gubernatora warszawskiego z 28 III 1911 nr 1060","indeks_familysearch":"Сильвия-Мария Тукальская-Нелюбович, 13 l., zm. 26 марта 1911 (drugi wpis indeksu: Мария Тукальская, ojciec Венедикт, matka Анна Корсак)","film":"007766805, zdjęcie 136"}',
   'https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSMZ-QZXQ', '2026-12-29 21:07+01', 'browser',
   'Odczytane ze skanu (lewa strona, dolny akt). Ojciec i córka pochowani tego samego dnia. Nazwa wsi i przyczyna zgonu niepewne.'),
  ('familysearch:007766801:119:103', 'akt urodzenia',
   'Akt chrztu nr 103/1878, parafia rzymskokatolicka w Pińsku: Kazimierz Tukalski-Nielubowicz', 1878, '103', 'Pińsk rzymskokatolicka', 'Pińsk', 'rosyjski',
   '{"chrzest":"VIII 1878 s. st. (dzień nieczytelny), kościół parafialny w Pińsku, ks. Stefan Wojniłowicz (?)","dziecko":"Kazimierz","rodzice":"szlachta Jan i Leokadia z Mogilnickich (изъ Могильницкихъ) Tukalscy-Nielubowiczowie, prawowici małżonkowie","urodzony":"29 VII 1878 s. st. (10 VIII n. st.), Nienkowicze, parafia pińska","chrzestni":"Władysław Tukalski-Nielubowicz z Anną Kurczewską (?), wdową","obecni":"Wiktor Skirmunt (?) z Anielą (?), wdową","indeks_familysearch":"Казимир Тукальский, ur. 29 июля 1878, ojciec Ян, matka Леокадия Мошивницкая (błąd indeksu)","film":"007766801, zdjęcie 119"}',
   'https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSM4-8S96-N', '2026-12-29 21:10+01', 'browser',
   'Odczytane ze skanu (akt 103, obie strony). Indeks FamilySearch przekręca nazwisko matki („Мошивницкая”), skan ma „изъ Могильницкихъ”.'),
  ('familysearch:007766802:855:179', 'akt urodzenia',
   'Akt chrztu nr 179/1902, parafia rzymskokatolicka w Pińsku: Hieronim Jan Tukalski-Nielubowicz', 1902, '179', 'Pińsk rzymskokatolicka', 'Pińsk', 'rosyjski',
   '{"chrzest":"1 VI 1902 s. st., kościół parafialny w Pińsku, wikariusz ks. Radziwiłowski (?)","dziecko":"Hieronim-Iwan (Геронимъ-Иванъ)","rodzice":"szlachta powiatu pińskiego Stanisław i Anna z Korsaków Tukalscy-Nielubowiczowie, prawowici małżonkowie","urodzony":"30 I 1902 s. st. (12 II n. st.), majątek Mutwica, parafia pińska","chrzestni":"Jerzy (?) Konstantynowicz (?) Julecki (?) z Marią Radziewiczówną (?)","obecni":"Aleksander Tukalski-Nielubowicz i Anna Dzikowska (?)","indeks_familysearch":"Геронимь-Иван Тукальский-Немобовичев, ur. 30 января 1902","film":"007766802, zdjęcie 855"}',
   'https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSM4-WS7H-H', '2026-12-29 21:15+01', 'browser',
   'Odczytane ze skanu (prawa strona, pierwszy akt). Data urodzenia różni się od drzewo.txt (10.12.1902) – akt chrztu jest źródłem pierwotnym.'),
  ('familysearch-indeks:6VS5-3RBP', 'indeks: akt urodzenia',
   'Indeks FamilySearch: urodzenie Stanisława Tukalskiego, syna Władysława i Malwiny Jurkowskiej, 28 III 1865', 1865, null, 'Pińsk rzymskokatolicka (?)', null, 'rosyjski',
   '{"osoba":"Станислав Тукальский","urodzenie":"28 марта 1865 г.","rodzice":"Владислав Тукальский, Мальвина Юрковска","obraz":"https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSM4-7S61-M"}',
   'https://www.familysearch.org/ark:/61903/1:1:6VS5-3RBP', '2026-12-29 21:00+01', 'browser', 'Tylko indeks; skanu nie czytałem.'),
  ('familysearch-indeks:6VSL-P4LM', 'indeks: akt ślubu',
   'Indeks FamilySearch: ślub Władysława Nielubowicza (syna Benedykta) z Malwiną Jurkowską (córką Karola), 28 IV 1864', 1864, null, 'Pińsk rzymskokatolicka (?)', null, 'rosyjski',
   '{"pan_mlody":"Владислав Нелюбович, 30 l., ojciec Бенедикт","panna_mloda":"Мальвина Юрковска, 19 l., ojciec Каралй (Karol) Юрковский","data":"28 апреля 1864 г.","obraz":"https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSM4-7S61-3"}',
   'https://www.familysearch.org/ark:/61903/1:1:6VSL-P4LM', '2026-12-29 21:02+01', 'browser', 'Tylko indeks; skanu nie czytałem.'),
  ('familysearch-indeks:6VSL-DWCY', 'indeks: akt ślubu',
   'Indeks FamilySearch: ślub Stanisława-Benedykta Tukalskiego-Nielubowicza (syna Władysława) z Anną Korsak (córką Iwana), 30 XI 1896', 1896, null, 'Pińsk rzymskokatolicka (?)', null, 'rosyjski',
   '{"pan_mlody":"Станислав-Бенедикт Тукальский-Нелюбович, 31 l., ojciec Владислав","panna_mloda":"Анна Корсак, 21 l., ojciec Иван Корсак","data":"30 Nov 1896"}',
   'https://www.familysearch.org/ark:/61903/1:1:6VSL-DWCY', '2026-12-29 20:59+01', 'browser', 'Tylko indeks; skanu nie czytałem.'),
  ('familysearch-indeks:6VS2-XJNH', 'indeks: akt zgonu',
   'Indeks FamilySearch: zgon Władysława Benedyktowicza Tukalskiego, 74 l., 24 VIII 1907', 1907, null, 'Pińsk rzymskokatolicka (?)', null, 'rosyjski',
   '{"osoba":"Владислав Венедиктович Тукальский, 74 l.","zgon":"24 августа 1907 г.","zona":"Мальвина Карловна Юрковска","obraz":"https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSMZ-QZB7"}',
   'https://www.familysearch.org/ark:/61903/1:1:6VS2-XJNH', '2026-12-29 21:01+01', 'browser', 'Tylko indeks; skanu nie czytałem.'),
  ('familysearch-indeks:6VS2-ZX5V', 'indeks: akt zgonu',
   'Indeks FamilySearch: zgon Leokadii Iwanówny Tukalskiej-Nielubowicz, 73 l., 18 V 1911', 1911, null, null, null, 'rosyjski',
   '{"osoba":"Леокадия Ивановна Тукальская-Нелюбович, 73 l.","zgon":"18 мая 1911 г., gub. mińska","obraz":"https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSM4-89GB-Y"}',
   'https://www.familysearch.org/ark:/61903/1:1:6VS2-ZX5V', '2026-12-29 21:08+01', 'browser', 'Tylko indeks; to pewnie wpis w księdze mińskiej (Pińsk?) o zgonie w Warszawie lub o pochówku – skanu nie czytałem.'),
  ('familysearch-indeks:6VS2-DYX7', 'indeks: akt urodzenia',
   'Indeks FamilySearch: urodzenie Ireny Tukalskiej-Nielubowicz, córki Aleksandra i Heleny Młodzianowskiej, 20 IX 1890', 1890, null, null, null, 'rosyjski',
   '{"osoba":"Ирена Тукальска-Келюбович (sic)","urodzenie":"20 сентября 1890 г., gub. mińska","rodzice":"Александр Тукальский, Елена Млоддановска (?)","obraz":"https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSM4-8S9S-Y"}',
   'https://www.familysearch.org/ark:/61903/1:1:6VS2-DYX7', '2026-12-29 21:09+01', 'browser', 'Tylko indeks; skanu nie czytałem. Nazwisko matki w indeksie zniekształcone.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('polona:c50123e5-dd6d-4040-992c-44ddd0d07467:s9', 'wzmianka prasowa',
   'Gazeta Sądowa Warszawska R. 61, nr 9 (27 II 1933), s. 137: orzeczenie Sądu Najwyższego w sprawie ze skargi Heleny Tukalskiej-Nielubowicz (opieka nad Hipolitem Młodzianowskim)', 1933, null, null, 'Równe', 'polski',
   '{"sad":"Sąd Najwyższy, posiedzenie 14/28 X 1932, sygn. N I C 3092-31; decyzja Sądu Okręgowego w Równem z 30 VI 1931","osoby":"Helena Tukalska-Nielubowicz(owa) – siostra rodzona ubezwłasnowolnionego; Hipolit-Marian Młodzianowski – umysłowo chory; Józef Puławski – członek rady familijnej; nadleśniczy Studziński","sprawa":"usunięcie siostry z rady familijnej – Sąd Okręgowy uchylił, SN oddalił kasację opiekuna"}',
   'https://polona.pl/item-view/c50123e5-dd6d-4040-992c-44ddd0d07467?page=8', '2026-12-29 21:05+01', 'browser',
   'Warstwa OCR Polony, skan 9. Potwierdza nazwisko rodowe Heleny (Młodzianowska), zniekształcone w indeksie FamilySearch.');

-- Anna z Korsaków
update osoba set nazwisko = 'Tukalska-Nielubowicz', nazwisko_rodowe = 'Korsak', pewnosc = 'pewne',
  uwagi = uwagi || ' 29.12.2026 (porcja 29): nazwisko rodowe to Korsak (Корсакъ) – akty chrztu Sylwii 1898 i Hieronima 1902, akt zgonu męża 1911 („Анну Ивановну урожденную Корсакъ”). „Skorsak” w drzewo.txt to zrośnięte „z d. Korsak”. Córka Iwana (Jana) Korsaka; w 1896 miała 21 lat (indeks ślubu), zgadza się z ur. 1875 w indeksie IPN.'
where id = 'anna-skorsak';

-- Stanisław Benedykt
update osoba set ur_data = '1865-04-09', ur_rok = 1865, ur_okolo = false, pewnosc = 'pewne',
  uwagi = uwagi || ' 29.12.2026 (porcja 29, FamilySearch): ur. 28 III 1865 s. st. (indeks: syn Władysława i Malwiny Jurkowskiej); ślub z Anną Korsak 30 XI 1896 s. st. (indeks, 31 l.); zm. 22 II 1911 s. st. w wagonie pociągu na stacji Łuków na udar, pochowany 2 IV 1911 s. st. na cmentarzu rzymskokatolickim w Pińsku (akt 26/1911 Pińsk, odczytany ze skanu). Zostawił żonę Annę, syna Hieronima i córkę Sylwię.'
where id = 'stanislaw-tukalski-nielubowicz';

-- Hieronim
update osoba set ur_data = '1902-02-12', ur_rok = 1902, ur_miejsce = 'mutwica', pewnosc = 'pewne',
  uwagi = uwagi || ' 29.12.2026 (porcja 29): akt chrztu 179/1902 Pińsk (skan FamilySearch): ur. 30 I 1902 s. st. = 12 II 1902 n. st. w majątku Mutwica, ochrzczony 1 VI 1902; rodzice Stanisław i Anna z Korsaków; obecny Aleksander T.-N. Data z drzewo.txt (10.12.1902) nie zgadza się z aktem – może to data z późniejszego dokumentu albo pomyłka.'
where id = 'hieronim-tukalski-nielubowicz';

-- Kazimierz
update osoba set ur_data = '1878-08-10', ur_rok = 1878, ur_okolo = false, ur_miejsce = 'nienkowicze', ur_miejsce_pewne = true, pewnosc = 'pewne',
  uwagi = uwagi || ' 29.12.2026 (porcja 29): akt chrztu 103/1878 Pińsk (skan FamilySearch): ur. 29 VII 1878 s. st. (10 VIII n. st.) w Nienkowiczach, syn Jana i Leokadii z Mogilnickich; chrzestny – stryj Władysław T.-N.'
where id = 'kazimierz-tukalski-nielubowicz';

update rodzic set pewnosc = 'pewne', uzasadnienie = 'Akt chrztu 103/1878 Pińsk: syn Jana i Leokadii z Mogilnickich Tukalskich-Nielubowiczów. Wcześniej: Słowo 151/1905 („syn pp. Janostwa”).'
where dziecko = 'kazimierz-tukalski-nielubowicz' and rodzic = 'jan-tukalski-nielubowicz';
update rodzic set pewnosc = 'pewne', uzasadnienie = 'Akt chrztu 103/1878 Pińsk: matka Leokadia z Mogilnickich (indeks FamilySearch błędnie „Мошивницкая”).'
where dziecko = 'kazimierz-tukalski-nielubowicz' and rodzic = 'leokadia-mogilnicka';

update rodzic set pewnosc = 'pewne', uzasadnienie = 'Akt chrztu 179/1902 Pińsk (skan): syn Stanisława i Anny z Korsaków Tukalskich-Nielubowiczów; akt zgonu ojca 26/1911 wymienia syna Hieronima-Iwana.'
where dziecko = 'hieronim-tukalski-nielubowicz' and rodzic in ('stanislaw-tukalski-nielubowicz', 'anna-skorsak');

update rodzic set pewnosc = 'pewne', uzasadnienie = 'Akt zgonu 26/1911 Pińsk: „Станиславъ-Бенедиктъ Владиславовъ” (syn Władysława); indeks urodzenia 1865 (rodzice Władysław i Malwina Jurkowska) i indeks ślubu 1896 (ojciec Władysław).'
where dziecko = 'stanislaw-tukalski-nielubowicz' and rodzic = 'wladyslaw-tukalski-nielubowicz';
update rodzic set pewnosc = 'prawdopodobne', uzasadnienie = 'Indeks FamilySearch urodzenia 28 III 1865: matka Malwina Jurkowska (skanu nie czytałem); zgadza się z drzewo.txt.'
where dziecko = 'stanislaw-tukalski-nielubowicz' and rodzic = 'malwina-jurkowska';

-- Leokadia: data zgonu z indeksu
update osoba set uwagi = uwagi || ' 29.12.2026: indeks FamilySearch (księgi mińskie) – zgon 18 V 1911, 73 l. („Леокадия Ивановна”); pasuje do aktu warszawskiego spisanego 20 V n. st. Skanu mińskiego nie czytałem.'
where id = 'leokadia-mogilnicka';

-- Władysław i Malwina
update osoba set ur_rok = 1834, ur_okolo = true, zg_data = '1907-09-06', zg_rok = 1907,
  uwagi = uwagi || ' 29.12.2026 (porcja 29, indeksy FamilySearch): ślub z Malwiną Jurkowską 28 IV 1864 s. st. (30 l., ojciec Benedykt); zm. 24 VIII 1907 s. st. (= 6 IX n. st.), 74 l., „Владислав Венедиктович”, żona Malwina Karolówna. W 1878 chrzestny bratanka Kazimierza.'
where id = 'wladyslaw-tukalski-nielubowicz';
update osoba set nazwisko = 'Tukalska-Nielubowicz', nazwisko_rodowe = 'Jurkowska', ur_rok = 1845, ur_okolo = true, pewnosc = 'prawdopodobne',
  uwagi = uwagi || ' 29.12.2026 (indeksy FamilySearch): córka Karola Jurkowskiego; w 1864 przy ślubie miała 19 lat; w 1907 wdowa („Мальвина Карловна Юрковска”).'
where id = 'malwina-jurkowska';

update malzenstwo set data = '1864-05-10', rok = 1864, pewnosc = 'prawdopodobne',
  uwagi = 'Indeks FamilySearch: ślub 28 IV 1864 s. st. (= 10 V n. st.), Władysław 30 l., syn Benedykta; Malwina 19 l., córka Karola. Skanu nie czytałem.'
where a = 'wladyslaw-tukalski-nielubowicz' and b = 'malwina-jurkowska';
update malzenstwo set data = '1896-12-12', rok = 1896, pewnosc = 'pewne',
  uwagi = 'Indeks FamilySearch: ślub 30 XI 1896 s. st. (= 12 XII n. st.), Stanisław-Benedykt 31 l., syn Władysława; Anna Korsak 21 l., córka Iwana. Małżeństwo potwierdzają akty chrztu dzieci (1898, 1902) i akt zgonu Stanisława (1911).'
where a = 'stanislaw-tukalski-nielubowicz' and b = 'anna-skorsak';

-- Nowe osoby
insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne, zg_data, zg_rok, zg_miejsce, uwagi) values
  ('sylwia-tukalska-nielubowicz', 'Sylwia Maria', 'Tukalska-Nielubowicz', null, 'K', false, '{tukalski}', 'pewne', '1897-11-04', 1897, false, 'mutwica', true, '1911-04-08', 1911, null,
   'Córka Stanisława Benedykta i Anny z Korsaków, siostra Hieronima. Ur. 23 X 1897 s. st. w Mutwicy, ochrzczona 18 I 1898 s. st. w Pińsku (akt 26/1898). Zm. 26 III 1911 s. st. w wieku 13 lat we wsi Milanówek (?) pow. błoński (suchoty?), miesiąc po ojcu; pochowana z nim 2 IV 1911 s. st. w Pińsku (akt 27/1911).'),
  ('aleksander-tukalski-nielubowicz', 'Aleksander', 'Tukalski-Nielubowicz', null, 'M', false, '{tukalski}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Obecny przy chrzcie Hieronima 1 VI 1902 w Pińsku (akt 179/1902). Indeks FamilySearch: ojciec Ireny (ur. 20 IX 1890), żona Helena z Młodzianowskich. Pokrewieństwo z linią Stanisława nieustalone (zagadka 48).'),
  ('helena-mlodzianowska', 'Helena', 'Tukalska-Nielubowicz', 'Młodzianowska', 'K', false, '{tukalski}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Żona Aleksandra T.-N., matka Ireny (indeks FamilySearch 1890: „Елена Млоддановска” – zniekształcone Młodzianowska). Gazeta Sądowa Warszawska 9/1933, s. 137: Helena Tukalska-Nielubowiczowa, „siostra rodzona” umysłowo chorego Hipolita-Mariana Młodzianowskiego, członkini jego rady familijnej (Sąd Okręgowy w Równem 1931, Sąd Najwyższy 28 X 1932) – żyła w 1931–1932. Może to też „Elena Nielubowicz”, obecna przy chrzcie Sylwii 1898 (niesprawdzone).'),
  ('irena-tukalska-nielubowicz', 'Irena', 'Tukalska-Nielubowicz', null, 'K', false, '{tukalski}', 'prawdopodobne', '1890-10-02', 1890, false, null, false, null, null, null,
   'Indeks FamilySearch: ur. 20 IX 1890 s. st. (2 X n. st.) w gub. mińskiej, córka Aleksandra T.-N. i Heleny. Skanu nie czytałem.');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('sylwia-tukalska-nielubowicz', 'stanislaw-tukalski-nielubowicz', 'pewne', 'Akt chrztu 26/1898 Pińsk i akt zgonu 27/1911 Pińsk (skany): córka Stanisława(-Benedykta) i Anny z Korsaków; akt zgonu ojca 26/1911 wymienia córkę Sylwię-Marię.'),
  ('sylwia-tukalska-nielubowicz', 'anna-skorsak', 'pewne', 'Akt chrztu 26/1898 Pińsk i akt zgonu 27/1911 Pińsk (skany): matka Anna z Korsaków.'),
  ('irena-tukalska-nielubowicz', 'aleksander-tukalski-nielubowicz', 'prawdopodobne', 'Indeks FamilySearch urodzenia 1890 (skanu nie czytałem).'),
  ('irena-tukalska-nielubowicz', 'helena-mlodzianowska', 'prawdopodobne', 'Indeks FamilySearch urodzenia 1890 (skanu nie czytałem).');

insert into malzenstwo (a, b, rok, miejsce, pewnosc, uwagi) values
  ('aleksander-tukalski-nielubowicz', 'helena-mlodzianowska', null, null, 'prawdopodobne', 'Rodzice Ireny (indeks FamilySearch 1890). Data i miejsce ślubu nieznane. Brat Heleny, Hipolit-Marian Młodzianowski, pod opieką sądu w Równem 1931.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('familysearch:007766651:793:26', 'sylwia-tukalska-nielubowicz', 'ochrzczona', 'pewne', 'Akt chrztu, odczytany ze skanu.'),
  ('familysearch:007766651:793:26', 'stanislaw-tukalski-nielubowicz', 'ojciec', 'pewne', 'Stanisław T.-N., szlachcic.'),
  ('familysearch:007766651:793:26', 'anna-skorsak', 'matka', 'pewne', 'Anna z Korsaków (ур. Корсакъ).'),
  ('familysearch:007766805:136:26', 'stanislaw-tukalski-nielubowicz', 'zmarły', 'pewne', 'Akt zgonu i pochówku, odczytany ze skanu; patronimik Władysławowicz.'),
  ('familysearch:007766805:136:26', 'anna-skorsak', 'wdowa', 'pewne', '„Анну Ивановну урожденную Корсакъ”.'),
  ('familysearch:007766805:136:26', 'hieronim-tukalski-nielubowicz', 'syn zmarłego', 'pewne', '„Сына Геронима Ивана”.'),
  ('familysearch:007766805:136:26', 'sylwia-tukalska-nielubowicz', 'córka zmarłego', 'pewne', '„Дочь Сильвiю-Марiю”.'),
  ('familysearch:007766805:136:26', 'wladyslaw-tukalski-nielubowicz', 'ojciec zmarłego (patronimik)', 'pewne', '„Станиславъ-Бенедиктъ Владиславовъ”.'),
  ('familysearch:007766805:136:27', 'sylwia-tukalska-nielubowicz', 'zmarła', 'pewne', 'Akt zgonu i pochówku, odczytany ze skanu.'),
  ('familysearch:007766805:136:27', 'stanislaw-tukalski-nielubowicz', 'ojciec zmarłej', 'pewne', 'Stanisław-Benedykt.'),
  ('familysearch:007766805:136:27', 'anna-skorsak', 'matka zmarłej', 'pewne', 'Anna z Korsaków.'),
  ('familysearch:007766801:119:103', 'kazimierz-tukalski-nielubowicz', 'ochrzczony', 'pewne', 'Akt chrztu, odczytany ze skanu.'),
  ('familysearch:007766801:119:103', 'jan-tukalski-nielubowicz', 'ojciec', 'pewne', 'Jan Tukalski-Nielubowicz.'),
  ('familysearch:007766801:119:103', 'leokadia-mogilnicka', 'matka', 'pewne', 'Leokadia z Mogilnickich.'),
  ('familysearch:007766801:119:103', 'wladyslaw-tukalski-nielubowicz', 'chrzestny', 'prawdopodobne', 'Władysław Tukalski-Nielubowicz – stryj dziecka (imię i nazwisko się zgadzają, w akcie bez pokrewieństwa).'),
  ('familysearch:007766802:855:179', 'hieronim-tukalski-nielubowicz', 'ochrzczony', 'pewne', 'Akt chrztu, odczytany ze skanu.'),
  ('familysearch:007766802:855:179', 'stanislaw-tukalski-nielubowicz', 'ojciec', 'pewne', 'Stanisław T.-N., szlachcic pow. pińskiego.'),
  ('familysearch:007766802:855:179', 'anna-skorsak', 'matka', 'pewne', 'Anna z Korsaków.'),
  ('familysearch:007766802:855:179', 'aleksander-tukalski-nielubowicz', 'obecny przy chrzcie', 'pewne', 'Aleksander Tukalski-Nielubowicz.'),
  ('familysearch-indeks:6VS5-3RBP', 'stanislaw-tukalski-nielubowicz', 'urodzony', 'prawdopodobne', 'Indeks: Stanisław, syn Władysława i Malwiny Jurkowskiej.'),
  ('familysearch-indeks:6VS5-3RBP', 'wladyslaw-tukalski-nielubowicz', 'ojciec', 'prawdopodobne', 'Indeks.'),
  ('familysearch-indeks:6VS5-3RBP', 'malwina-jurkowska', 'matka', 'prawdopodobne', 'Indeks.'),
  ('familysearch-indeks:6VSL-P4LM', 'wladyslaw-tukalski-nielubowicz', 'pan młody', 'prawdopodobne', 'Indeks: Władysław, 30 l., syn Benedykta.'),
  ('familysearch-indeks:6VSL-P4LM', 'malwina-jurkowska', 'panna młoda', 'prawdopodobne', 'Indeks: Malwina Jurkowska, 19 l., córka Karola.'),
  ('familysearch-indeks:6VSL-P4LM', 'benedykt-tukalski-nielubowicz', 'ojciec pana młodego', 'prawdopodobne', 'Indeks.'),
  ('familysearch-indeks:6VSL-DWCY', 'stanislaw-tukalski-nielubowicz', 'pan młody', 'prawdopodobne', 'Indeks: 31 l., syn Władysława.'),
  ('familysearch-indeks:6VSL-DWCY', 'anna-skorsak', 'panna młoda', 'prawdopodobne', 'Indeks: Anna Korsak, 21 l., córka Iwana.'),
  ('familysearch-indeks:6VS2-XJNH', 'wladyslaw-tukalski-nielubowicz', 'zmarły', 'prawdopodobne', 'Indeks: Władysław Benedyktowicz, 74 l., 24 VIII 1907 s. st.'),
  ('familysearch-indeks:6VS2-XJNH', 'malwina-jurkowska', 'wdowa', 'prawdopodobne', 'Indeks: Malwina Karolówna Jurkowska.'),
  ('familysearch-indeks:6VS2-ZX5V', 'leokadia-mogilnicka', 'zmarła', 'prawdopodobne', 'Indeks: Leokadia Iwanówna T.-N., 73 l., 18 V 1911.'),
  ('familysearch-indeks:6VS2-DYX7', 'irena-tukalska-nielubowicz', 'urodzona', 'prawdopodobne', 'Indeks.'),
  ('familysearch-indeks:6VS2-DYX7', 'aleksander-tukalski-nielubowicz', 'ojciec', 'prawdopodobne', 'Indeks.'),
  ('familysearch-indeks:6VS2-DYX7', 'helena-mlodzianowska', 'matka', 'prawdopodobne', 'Indeks, nazwisko zniekształcone („Млоддановска”).'),
  ('polona:c50123e5-dd6d-4040-992c-44ddd0d07467:s9', 'helena-mlodzianowska', 'skarżąca, siostra Hipolita Młodzianowskiego', 'prawdopodobne', 'Helena Tukalska-Nielubowiczowa, siostra rodzona Hipolita-Mariana Młodzianowskiego – zgadza się imię, nazwisko męża i nazwisko rodowe z indeksu 1890.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update pytanie set status = 'rozwiazane',
  wynik = '29.12.2026 (porcja 29): akt 26/1911 w księdze zgonów parafii rzymskokatolickiej w Pińsku (FamilySearch, film 007766805, zdjęcie 136): zm. 22 II 1911 s. st. w wagonie pociągu pasażerskiego na stacji Łuków (udar), 45 l., pochowany 2 IV 1911 s. st. na cmentarzu w Pińsku. Zostawił żonę Annę Iwanównę z Korsaków, syna Hieronima-Iwana i córkę Sylwię-Marię.'
where id = 49;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (porcja 29): Kazimierz potwierdzony aktem chrztu 1878 (syn Jana i Leokadii z Mogilnickich, chrzestny Władysław). Nowy: Aleksander T.-N. – obecny przy chrzcie Hieronima 1902, ojciec Ireny (ur. 1890), żona Helena z Młodzianowskich (Gazeta Sądowa 9/1933). Sprawdzić skan urodzenia Ireny 1890 (FamilySearch 3Q9M-CSM4-8S9S-Y) i indeks FamilySearch dla Aleksandra/Antoniego (urodzenia ok. 1850–1870).'
where id = 48;
