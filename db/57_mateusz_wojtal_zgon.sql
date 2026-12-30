-- Porcja 57 (30.12.2026): zgon Mateusza Woytala (Bukówno 14/1824, skan), drugi ślub wdowy Marty z Janem Sobkowiczem (Bukówno 11/1826, skan),
-- zgon syna Wincentego 2/1823 (skan; Mateusz żył 14.02.1823). Nowi: rodzice Marty – Sebastian i Agnieszka Lipcowie; drugi mąż Marty Jan Sobkowicz.
insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:bukowno:1824:Z:14', 'akt zgonu', 'Akt zgonu Mateusza Woytala, Bukówno 1824', 1824, '14', 'Bukówno rzymskokatolicka', 'Młodynie', 'polski',
   '{"data_aktu":"1824-11-06","data_zgonu":"1824-11-06","miejsce":"Młodynie, dom nr 8","zmarly":"Mateusz Woytal, lat 46 (?), mąż Marty z Lipców","zglaszajacy":["Michał Woytal, krewny zmarłego","Franciszek Lipiec, krewny zmarłego"],"skorowidz":"Rejestr alfabetyczny zeyścia 1824: 14 – Woytal Mateusz – karta 18","skan":"AP Radom 58/128/0/1/6 (j. 2925925), skan 13, lewa strona"}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2925925', '2026-12-30 12:25+01', 'browser',
   'Brak w indeksie Geneteki. Odczyt: badania/skany/1824-bukowno-Z-14-mateusz-wojtal.md'),
  ('skan:bukowno:1826:M:11', 'akt ślubu', 'Akt ślubu Jana Sobkowicza i Marty z Lipców Woytalowej, Bukówno 1826', 1826, '11', 'Bukówno rzymskokatolicka', 'Młodynie', 'polski',
   '{"data":"1826-06-28","pan_mlody":"Jan Sobkowicz, w Młodyniach, wdowiec po Katarzynie z Hebdów, 29 l. (?), ur. w Świętomarzy (?), syn niegdy Wincentego i Małgorzaty","panna_mloda":"Marta z Lipców Woytalowa, wdowa, 42 l., córka niegdy Sebastiana i Agnieszki Lipców z Młodyń","swiadkowie":["Franciszek Pendrski (?), gospodarz z Bukówna, 32 l.","Walenty B… (?), gospodarz z Młodyń, 70 l."],"zapowiedzi":"4, 11 i 18 VI 1826","umowa_przedslubna":"nie zawarto","skan":"AP Radom 58/128/0/1/8 (j. 2925927), skan 17, lewa strona"}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2925927', '2026-12-30 12:15+01', 'browser',
   'Trop z Geneteki (S, Sobkowicz 1818–1835). Odczyt: badania/skany/1826-bukowno-M-11-sobkowicz-wojtal.md'),
  ('skan:bukowno:1823:Z:2', 'akt zgonu', 'Akt zgonu Wincentego Woytali, Bukówno 1823', 1823, '2', 'Bukówno rzymskokatolicka', 'Młodynie', 'polski',
   '{"data_aktu":"1823-02-14","data_zgonu":"1823-02-13","zmarly":"Wincenty Woytala, syn Mateusza i Marty z Lipców, lat 7 (?)","zglaszajacy":["Mateusz Woytal, ojciec","Michał Lipiec"],"skan":"AP Radom 58/128/0/1/5 (j. 2925924), skan 20"}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2925924', '2026-12-30 12:12+01', 'browser',
   'Mateusz żył 14.02.1823. Skorowidz zgonów 1823 (skan 24): Mateusza brak. Odczyt: badania/skany/1824-bukowno-Z-14-mateusz-wojtal.md');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne, zg_data, zg_rok, zg_miejsce, uwagi) values
  ('sebastian-lipiec', 'Sebastian', 'Lipiec', null, 'M', false, '{}', 'pewne', null, null, false, null, false, null, null, null,
   'Ojciec Marty: akt ślubu 11/1826 Bukówno (skan) – „córka po niegdy Sebastyanie i Agnieszce małżonkach Lipcach w Młodyniach zamieszkałych”. Zmarł przed 1826.'),
  ('agnieszka-lipiec', 'Agnieszka', 'Lipiec', null, 'K', false, '{}', 'pewne', null, null, false, null, false, null, null, null,
   'Matka Marty: akt ślubu 11/1826 Bukówno (skan). Nazwisko rodowe nieznane. Zmarła przed 1826.'),
  ('jan-sobkowicz', 'Jan', 'Sobkowicz', null, 'M', false, '{}', 'pewne', null, 1797, true, null, false, null, null, null,
   'Drugi mąż Marty: akt ślubu 11/1826 Bukówno (skan) – wdowiec po Katarzynie z Hebdów (ślub Bukówno 11/1823 wg Geneteki), 29 l. (?), ur. w Świętomarzy (?), syn Wincentego i Małgorzaty. Zgon nie szukany (przed 1849, bo Marta umiera jako wdowa).');

update osoba set rod = (select rod from osoba where id = 'marta-lipiec') where id in ('sebastian-lipiec', 'agnieszka-lipiec');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('marta-lipiec', 'sebastian-lipiec', 'pewne', 'Akt ślubu 11/1826 Bukówno: Marta z Lipców Woytalowa, wdowa, 42 l., z Młodyń, córka Sebastiana i Agnieszki Lipców.'),
  ('marta-lipiec', 'agnieszka-lipiec', 'pewne', 'Jak wyżej.');

insert into malzenstwo (a, b, data, rok, miejsce, kolejnosc_b, pewnosc, uwagi) values
  ('sebastian-lipiec', 'agnieszka-lipiec', null, null, null, null, 'pewne', 'Rodzice Marty (akt 11/1826 Bukówno).'),
  ('jan-sobkowicz', 'marta-lipiec', '1826-06-28', 1826, 'bukowno', 2, 'pewne',
   'Bukówno 28.06.1826 (akt 11/1826, skan): on wdowiec po Katarzynie z Hebdów, ona wdowa po Mateuszu Woytalu.');

update malzenstwo set kolejnosc_b = 1,
  uwagi = 'Rodzice Jana (akt 3/1830 Bukówno). Mateusz zm. 6.11.1824 (akt 14/1824); Marta wyszła powtórnie za Jana Sobkowicza 28.06.1826.'
where a = 'mateusz-wojtal' and b = 'marta-lipiec';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('skan:bukowno:1824:Z:14', 'mateusz-wojtal', 'zmarły', 'pewne', 'Mateusz Woytal z Młodyń, mąż Marty z Lipców; zgłasza m.in. Franciszek Lipiec.'),
  ('skan:bukowno:1824:Z:14', 'marta-lipiec', 'żona zmarłego', 'pewne', 'Wymieniona jako żona Mateusza.'),
  ('skan:bukowno:1826:M:11', 'marta-lipiec', 'panna młoda (wdowa)', 'pewne', 'Marta z Lipców Woytalowa, wdowa, 42 l., Młodynie.'),
  ('skan:bukowno:1826:M:11', 'mateusz-wojtal', 'zmarły mąż panny młodej', 'pewne', 'Marta jest już wdową – Mateusz zmarł przed 4.06.1826.'),
  ('skan:bukowno:1826:M:11', 'jan-sobkowicz', 'pan młody', 'pewne', 'Jan Sobkowicz, wdowiec po Katarzynie z Hebdów.'),
  ('skan:bukowno:1826:M:11', 'sebastian-lipiec', 'ojciec panny młodej (nie żył)', 'pewne', 'Córka po niegdy Sebastianie Lipcu.'),
  ('skan:bukowno:1826:M:11', 'agnieszka-lipiec', 'matka panny młodej (nie żyła)', 'pewne', 'Córka po niegdy Agnieszce.'),
  ('skan:bukowno:1823:Z:2', 'mateusz-wojtal', 'ojciec zmarłego, zgłaszający', 'pewne', 'Mateusz Woytal zgłasza zgon syna Wincentego 14.02.1823 – żył wtedy.'),
  ('skan:bukowno:1823:Z:2', 'marta-lipiec', 'matka zmarłego', 'pewne', 'Marta z Lipców Woytalowa.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update osoba set zg_data = '1824-11-06', zg_rok = 1824, zg_okolo = false, zg_miejsce = 'mlodynie', pewnosc = 'pewne',
  uwagi = uwagi || ' Porcja 57: zm. 6.11.1824 w Młodyniach, dom nr 8, lat 46 (?) (akt 14/1824 Bukówno, skan; brak w Genetece) – zgłosili krewni Michał Woytal i Franciszek Lipiec. Żył 14.02.1823 (zgłosił zgon syna Wincentego, akt 2/1823). Wiek 46 → ur. ok. 1778; z aktu 1811 – ok. 1781.'
where id = 'mateusz-wojtal';

update osoba set
  uwagi = uwagi || ' Porcja 57: wdowa od 6.11.1824; 28.06.1826 wyszła za Jana Sobkowicza, wdowca (akt 11/1826 Bukówno, skan) – 42 l. (ur. ok. 1784), córka zm. Sebastiana i Agnieszki Lipców.'
where id = 'marta-lipiec';

update pytanie set status = 'rozwiazane',
  wynik = 'Mateusz Woytal zm. 6.11.1824 Młodynie (akt 14/1824 Bukówno, skan, brak w Genetece). Marta wyszła powtórnie za Jana Sobkowicza 28.06.1826 (akt 11/1826) – jej rodzice: Sebastian i Agnieszka Lipcowie. Starsze rodzeństwo Józefa (Walenty 1840) z indeksu. Śluby Wojtal × Lipiec i Gajda × Baczeńska sprzed 1810 nadal nieznane – osobna zagadka 55.',
  jak_sprawdzic = jak_sprawdzic || ' Porcja 57: zgon Mateusza znaleziony w skorowidzu zgonów 1824 (j. 2925925, skan 13).'
where id = 54;

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status)
select 55, 'mateusz-wojtal',
  'Kiedy i gdzie pobrali się Mateusz Wojtal i Marta Lipiec (ok. 1800–1810) oraz Jan Gajda i Franciszka Baczeńska (przed 1810)? Skąd pochodził Mateusz?',
  'Najstarsze dziecko Mateusza i Marty z indeksu: Feliks †1810, więc ślub ok. 1805–1809. Księgi Bukówna sprzed 1810 (akta parafialne, nie USC) – ustalić zasób: Archiwum Diecezjalne w Radomiu albo Sandomierzu, FamilySearch. Michał Woytal (ur. ok. 1799) i Wawrzyniec Woytal (gospodarz w Bukównie, ok. 1800) – możliwi krewni Mateusza. Zgon Sebastiana Lipca (przed 1826) w indeksie Bukówna 1810–1826.',
  3, 'otwarte'
where not exists (select 1 from pytanie where id = 55);
