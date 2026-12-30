-- Porcja 58 (30.12.2026): Lipcowie z Młodyń – zgon Sebastiana Lipca 1810 (Bukówno 19/1810, skan) i ślub jego syna Michała 1822 (Bukówno 3/1822, skan; świadek Mateusz Woytal).
insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:bukowno:1810:Z:19', 'akt zgonu', 'Akt zgonu Sebastiana Lipca, Bukówno 1810', 1810, '19', 'Bukówno rzymskokatolicka', 'Młodynie', 'polski',
   '{"data_aktu":"1810-12-27","data_zgonu":"1810-12-24 (?)","miejsce":"Młodynie, dom nr 15","zmarly":"Sebestyan Lipiec, komornik, lat 65, żonaty","zglaszajacy":["Michał Lipiec, 24 l., komornik, syn zmarłego","Tomasz Bąk, ok. 50 l., bliski krewny"],"skan":"AP Radom 58/128/0/1/1 (j. 2925920), skan 9, lewa strona"}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2925920', '2026-12-30 12:20+01', 'browser',
   'Trop z Geneteki (D, Lipiec 1810–1849). Odczyt: badania/skany/1810-bukowno-Z-19-sebastian-lipiec.md'),
  ('skan:bukowno:1822:M:3', 'akt ślubu', 'Akt ślubu Michała Lipca i Anny Kępińskiej, Bukówno 1822', 1822, '3', 'Bukówno rzymskokatolicka', 'Młodynie', 'polski',
   '{"data":"1822-01-23 (?)","pan_mlody":"Michał Lipiec, służący parobek, wdowiec, 34 l., syn po niegdy Sebastyanie i Agnieszce Lipcach, w asystencji brata Franciszka Lipca, gospodarza w Młodyniach","panna_mloda":"Anna Kępińska, 17 l., córka Józefa i Barbary z Rzanków Kępińskich, Młodynie nr 5","swiadkowie":["Franciszek Lipiec","Wojciech Rzanek","Paweł Kwaczyński","Mateusz Woytal – wszyscy pełnoletni gospodarze z Młodyń"],"skan":"AP Radom 58/128/0/1/4 (j. 2925923), skan 4"}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2925923', '2026-12-30 12:23+01', 'browser',
   'Trop z Geneteki (M, Lipiec 1810–1830). Odczyt: badania/skany/1810-bukowno-Z-19-sebastian-lipiec.md');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne, zg_data, zg_rok, zg_miejsce, uwagi) values
  ('michal-lipiec', 'Michał', 'Lipiec', null, 'M', false, '{}', 'pewne', null, 1787, true, null, false, null, null, null,
   'Syn Sebastiana i Agnieszki Lipców z Młodyń (akt ślubu 3/1822 Bukówno, skan). W 1810 r. 24 l., komornik, zgłasza zgon ojca (akt 19/1810). 23.01.1822 jako wdowiec, 34 l., parobek, żeni się z Anną Kępińską; świadek Mateusz Woytal. 14.02.1823 z Mateuszem zgłasza zgon Wincentego Woytala. Brat Marty – prawdopodobne (ci sami rodzice, ta sama wieś; żaden akt nie nazywa ich rodzeństwem).'),
  ('franciszek-lipiec', 'Franciszek', 'Lipiec', null, 'M', false, '{}', 'pewne', null, 1780, true, null, false, null, null, null,
   'Brat Michała („w asystencji brata Franciszka Lipca, gospodarza w Młodyniach”, akt 3/1822 Bukówno, skan). Krewny zgłaszający zgon Mateusza Woytala (akt 14/1824), świadek na ślubie Jana Woytala 1830 (50 l. → ur. ok. 1780). Że to brat Marty – prawdopodobne. Indeks: ojciec Szczepana (ślub 1827 z Zuzanną Gajdą, siostrą Petroneli) – niepowiązane, tylko imię i wieś.');

update osoba set rod = (select rod from osoba where id = 'marta-lipiec') where id in ('michal-lipiec', 'franciszek-lipiec');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('michal-lipiec', 'sebastian-lipiec', 'prawdopodobne', 'Akt ślubu 3/1822: syn po niegdy Sebastyanie i Agnieszce Lipcach (Młodynie); akt zgonu 19/1810: Michał, ojciec zmarłego Sebastiana. Że to ci sami rodzice co Marty – imiona, wieś i Mateusz Woytal jako świadek.'),
  ('michal-lipiec', 'agnieszka-lipiec', 'prawdopodobne', 'Jak wyżej.'),
  ('franciszek-lipiec', 'sebastian-lipiec', 'prawdopodobne', 'Akt ślubu 3/1822: Franciszek Lipiec, brat Michała.'),
  ('franciszek-lipiec', 'agnieszka-lipiec', 'prawdopodobne', 'Jak wyżej.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('skan:bukowno:1810:Z:19', 'sebastian-lipiec', 'zmarły', 'prawdopodobne', 'Sebastian Lipiec, komornik z Młodyń, 65 l., żonaty, ojciec Michała. Jedyny zmarły Sebastian Lipiec w Bukównie 1810–1826; imienia żony akt nie podaje.'),
  ('skan:bukowno:1810:Z:19', 'michal-lipiec', 'syn zmarłego, zgłaszający', 'pewne', 'Michał Lipiec, 24 l., komornik, ojciec zmarłego to Sebastian.'),
  ('skan:bukowno:1822:M:3', 'michal-lipiec', 'pan młody', 'pewne', 'Michał Lipiec, wdowiec, 34 l., syn Sebastiana i Agnieszki.'),
  ('skan:bukowno:1822:M:3', 'sebastian-lipiec', 'ojciec pana młodego (nie żył)', 'prawdopodobne', 'Niegdy Sebastyan Lipiec.'),
  ('skan:bukowno:1822:M:3', 'agnieszka-lipiec', 'matka pana młodego (nie żyła)', 'prawdopodobne', 'Niegdy Agnieszka – nie żyła 23.01.1822.'),
  ('skan:bukowno:1822:M:3', 'franciszek-lipiec', 'brat pana młodego, świadek', 'pewne', 'Brat Franciszek Lipiec, gospodarz w Młodyniach.'),
  ('skan:bukowno:1822:M:3', 'mateusz-wojtal', 'świadek', 'prawdopodobne', 'Mateusz Woytal, pełnoletni gospodarz z Młodyń – mąż Marty, szwagier pana młodego.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update osoba set zg_data = '1810-12-24', zg_rok = 1810, zg_miejsce = 'mlodynie', ur_rok = 1745, ur_okolo = true,
  uwagi = uwagi || ' Porcja 58: zm. 24 (?) XII 1810 w Młodyniach, dom nr 15, komornik, 65 l., żonaty (akt 19/1810 Bukówno, skan) – zgłosił syn Michał i Tomasz Bąk, „bliski krewny”. Identyfikacja prawdopodobna: imię, wieś, syn Michał (syn Sebastiana i Agnieszki wg aktu 3/1822).'
where id = 'sebastian-lipiec';

update osoba set
  uwagi = uwagi || ' Porcja 58: żyła 27.12.1810 (mąż zmarł „żonaty”), nie żyła 23.01.1822 (akt ślubu syna Michała). Zgonu brak w indeksie Bukówna 1810–1849 pod nazwiskiem Lipiec.'
where id = 'agnieszka-lipiec';

update osoba set
  uwagi = uwagi || ' Porcja 58: rodzeństwo (prawdopodobne): Franciszek (ur. ok. 1780) i Michał (ur. ok. 1787) Lipcowie z Młodyń; Mateusz Woytal świadkował na ślubie Michała 1822.'
where id = 'marta-lipiec';

insert into ciekawostka (osoba, temat, tytul, tresc, dokument, pewnosc)
select 'marta-lipiec', 'Rodzina', 'Szwagrowie z Młodyń',
  'Lipcowie i Wojtalowie z Młodyń wciąż pojawiają się razem w tych samych aktach. W 1822 r. Mateusz Wojtal był świadkiem na ślubie Michała Lipca, brata swojej żony Marty. '
  || 'Rok później Michał razem z Mateuszem zgłaszał śmierć jego siedmioletniego syna Wincentego. W 1824 r. śmierć samego Mateusza zgłosił drugi brat Marty, Franciszek Lipiec. '
  || 'Ten sam Franciszek w 1830 r. był świadkiem na ślubie jej syna Jana.',
  d.id, 'prawdopodobne'::pewnosc
from dokument d where d.klucz = 'skan:bukowno:1822:M:3';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 58: Sebastian Lipiec zm. 24.12.1810 Młodynie, 65 l. (akt 19/1810); bracia Marty Franciszek i Michał (ślub 3/1822). Agnieszka zm. 1811–1821 – zgonu brak w indeksie pod Lipiec; nazwisko rodowe nieznane.'
where id = 55;
