-- Porcja 76 (30.12.2026): diariusz sejmu grodzieńskiego 1793 i dwie inne drukowane wzmianki z Polony.
-- Rękopis diariusza (AGAD, Zbiór Branickich z Suchej, rkp. 55/70) nie ma skanów ani opisu jednostki w szukajwarchiwach.
-- Strona tytułowa jest znana z opisu Iłowajskiego (1872). Edycja H. Olszewskiego była na CD-ROM-ie Biblioteki Kórnickiej,
-- a jej strona www (bkpan.poznan.pl/…/SEJM1793) zwraca dziś 404.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:ilowajski:sejm-grodzienski-1793:s8', 'opracowanie',
   'D. Iłowajski, Sejm grodzieński roku 1793. Ostatni sejm Rzeczypospolitej Polskiej, Poznań 1872, s. 8 – rękopiśmienny diariusz sejmu 1793 z dopiskiem, że to „praca Macieja Nielubowicza, komisarza skarbu litewskiego”',
   1872, null, null, 'Poznań', 'polski',
   '{"polona":"a78fe393-531c-4c2d-bd5f-f50bda70ed73","skan_idx":15,
     "tekst":"U dołu na téj tytułowéj stronicy znajduje się taka uwaga, że to jest praca Macieja Nielubowicza, komisarza skarbu litewskiego. Dzięki dopiskom (ktoś domieścił), uzupełnił ten dyaryusz, a dla pamięci potomnych złożył w bibliotece Grodzieńskiéj księży Dominikanów.",
     "dalej":"Iłowajski: egzemplarz u p. Laskiego nie jest kopią dziennika sejmowego, bo ma późniejsze dopiski; diariusz „tchnie współczuciem dla opozycyi i jest wrogiem dla Rossyi”; główny tekst redagował według niego sekretarz sejmowy (Jeziorkowski, u Iłowajskiego „Jezierski”)."}',
   'https://polona.pl/item-view/a78fe393-531c-4c2d-bd5f-f50bda70ed73',
   array['polona_ilowajski1872_a78fe393_s8.jpg'],
   '2026-12-30 19:37+01', 'browser',
   'Rękopis: AGAD, Zbiór Branickich z Suchej, rkp. 55/70 (wg Czeppe, przyp. 53). Imię „Maciej” to u Iłowajskiego pomyłka albo spolszczenie; w 1793 r. komisarzem skarbu litewskim był tylko Mateusz Tukalski Nielubowicz (od 23.11.1793). Czeppe uważa, że Mateusz raczej tylko skopiował i uzupełnił cudzy diariusz, bo w czasie sejmu komisja obradowała w Wilnie.'),
  ('polona:korzon:wewnetrzne-dzieje:t3:s74', 'opracowanie',
   'T. Korzon, Wewnętrzne dzieje Polski za Stanisława Augusta, t. 3, Kraków–Warszawa 1884, s. 74 – Nielubowicz regentem Kasy Obozowej pod bokiem JK Mci (czerwiec 1792)',
   1884, null, null, null, 'polski',
   '{"polona":"204535f5-fe40-4672-8a03-3a07edcd2595","skan_idx":81,
     "tekst":"Jakoż Komisyja Skarbowa zajęła się d. 1 Czerwca utworzeniem „kasy obozowéj pod bokiem JK. Mci”. Zakupiono powóz 6-konny pod kasę, drugi powóz pół-kryty pod regenta jéj Nielubowicza i aplikanta Łączyńskiego; d. 8 Czerwca wypłacono do niéj 500.000, w d. 22 t. m. 100.000 złp."}',
   'https://polona.pl/item-view/204535f5-fe40-4672-8a03-3a07edcd2595',
   array['polona_korzon_t3_204535f5_s74.jpg'],
   '2026-12-30 19:39+01', 'browser',
   'Źródło Korzona: Protokół Komisji Skarbowej Obojga Narodów (Prot. Ek. A/30, s. 1503–2009). Bez imienia; Czeppe (s. 286) łączy tę funkcję z Mateuszem, oddelegowanym z litewskiej Komisji do Komisji Obojga Narodów.'),
  ('polona:orgelbrand:t5:chominski:s452', 'opracowanie',
   'Encyklopedyja powszechna S. Orgelbranda, t. 5, Warszawa 1861, s. 452, hasło „Chomiński” – marszałek sejmu grodzieńskiego 1784 mianuje Nielubowicza sekretarzem sejmowym',
   1861, null, null, 'Warszawa', 'polski',
   '{"polona":"a3c231e2-a189-4ca4-94f7-193b1be1a391","skan_idx":919,
     "tekst":"Chomiński zobaczył się znowu z królem na sejmie grodzieńskim, na który stanął posłem pińskim. Marszałek starej laski oboźny koronny Krasiński, podał go dnia 4 Października na marszałka sejmowego i obrany jednomyślnie. Sekretarzem sejmowym mianował Chomiński Nielubowicza i zaraz od niego przyjąwszy przysięgę […]"}',
   'https://polona.pl/item-view/a3c231e2-a189-4ca4-94f7-193b1be1a391',
   array['polona_orgelbrand_t5_a3c231e2_s452.jpg'],
   '2026-12-30 19:41+01', 'browser',
   'Marszałek Stanisław Chomiński był posłem pińskim i starostą pińskim, a we wrześniu 1784 r. gościł króla w Pińsku (poświęcenie sztandarów odprawiał Naruszewicz). To wspiera tezę, że sekretarzem sejmu 1784 był Mateusz z Pińska, pomocnik Naruszewicza. Skan 918 to duplikat tej samej strony.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, 'mateusz-tukalski-nielubowicz', v.rola, v.p::pewnosc, v.uz from (values
  ('polona:ilowajski:sejm-grodzienski-1793:s8','autor (przypisany)','prawdopodobne','„Komisarz skarbu litewskiego” Nielubowicz w 1793 r. to Mateusz (komisarz od 23.11.1793); imię „Maciej” to pomyłka. Niepewne jest samo autorstwo: dopisek jest jedynym dowodem, a Czeppe sądzi, że Mateusz skopiował cudzy tekst.'),
  ('polona:korzon:wewnetrzne-dzieje:t3:s74','wymieniony','prawdopodobne','Regent Kasy Obozowej „Nielubowicz” (czerwiec 1792), bez imienia; zgodne z oddelegowaniem Mateusza do Komisji Skarbowej Obojga Narodów (Czeppe).'),
  ('polona:orgelbrand:t5:chominski:s452','wymieniony','prawdopodobne','Sekretarz sejmu 1784 „Nielubowicz”, mianowany przez posła pińskiego Chomińskiego; zgodne z Czeppe i konstytucjami 1784.')
) v(dok, rola, p, uz) join dokument d on d.klucz = v.dok;

insert into ciekawostka (osoba, temat, tytul, tresc, dokument, pewnosc)
select 'mateusz-tukalski-nielubowicz', 'Majątki i praca', 'Diariusz ostatniego sejmu',
  'W Archiwum Głównym Akt Dawnych leży ponad 1600-stronicowy rękopis „Diariusza sejmu ekstraordynaryjnego pod związkiem konfederacyi targowickiej 1793 roku”, sejmu, który zatwierdził drugi rozbiór. '
  || 'Na karcie tytułowej ktoś dopisał, że to praca „Macieja” (czyli Mateusza) Nielubowicza, komisarza skarbu litewskiego, który złożył go w bibliotece dominikanów w Grodnie „dla pamięci potomnych”. '
  || 'Rosyjski historyk Iłowajski pisał w 1872 r., że diariusz „tchnie współczuciem dla opozycyi”, więc pod zaborami nie mógł być wydany. Maria Czeppe przypuszcza, że Mateusz raczej przepisał i uzupełnił dziennik sekretarza sejmowego, niż napisał go sam.',
  d.id, 'prawdopodobne'::pewnosc
from dokument d where d.klucz = 'polona:ilowajski:sejm-grodzienski-1793:s8';

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (67, 'mateusz-tukalski-nielubowicz',
   'Czy diariusz sejmu grodzieńskiego 1793 (AGAD, Zbiór Branickich z Suchej, rkp. 55/70) jest pisany ręką Mateusza i co dokładnie mówi dopisek na karcie tytułowej?',
   'Rękopis nie ma skanów ani opisu w szukajwarchiwach. Można: (1) zamówić skan karty tytułowej w AGAD – tylko za zgodą użytkownika; (2) sprawdzić edycję H. Olszewskiego (CD-ROM „Diariusze sejmów 1764 i 1793”, Biblioteka Kórnicka) i jego artykuł „O sejmie grodzieńskim 1793 r. i wydawnictwie jego diariusza” (Kraków 1999, s. 87 i n.); (3) J. Wąsicki, „Diariusze Sejmu Grodzieńskiego 1793 roku”, CPH 1951; (4) porównać pismo z listami Mateusza do króla (Czeppe).',
   3, 'otwarte');
