-- Porcja 77 (30.12.2026): drukowany Dyaryusz sejmu grodzieńskiego 1784 (Warszawa 1785), egzemplarz BN SD XVIII.4.1837 w Polonie.
-- Karta tytułowa nie podaje autora ani redaktora. Sekretarz sejmowy pojawia się w tekście w dwóch miejscach: mianowanie i przysięga
-- (s. 11) oraz ceremonia zamknięcia sejmu (s. 557). Polona ma jeszcze dwa egzemplarze: 45d566a7 (BN) i a7c59e33 (BJ).

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:dyaryusz-seymu-grodzienskiego:1784', 'druk urzędowy',
   'Dyaryusz Seymu Wolnego Ordynaryinego Grodzienskiego Szescioniedzielnego Roku Panskiego MDCCLXXXIV. Dnia 4. Miesiąca Pazdziernika Odprawuiącego się, Warszawa 1785, Drukarnia J.K.Mci i Rzeczypospolitey u XX. Scholarum Piarum – karta tytułowa, s. 11 (mianowanie sekretarza Nielubowicza) i s. 557 (zamknięcie sejmu)',
   1785, null, null, 'Grodno', 'polski',
   '{"polona":"3d7ef997-f294-413a-b7f6-154ba9251cb1","sygnatura":"BN SD XVIII.4.1837",
     "skany":{"tytul":5,"s11":19,"s557":585},
     "s11":"„Gdy iedynie moc naszą stanowienia Praw nowych gruntuie i utwierdza posłuszeństwo dawnym, za tych więc idąc przepisem, Ciebie W. Mci Panie Nielubowiczu Sekretarzem Seymowym Koła Rycerskiego mianuiąc, do obowiązania wiary twoiey zwykłą przysięgą wzywam i przywołuię.” Po odbytey przysiędze Sekretarza, delegował Jmć Pan Marszałek z denuncyacyą na dzień iutrzeyszy do Króla i Senatu […] (koniec Sesji I, 4 października 1784; mówi marszałek Stanisław Chomiński, starosta i poseł piński).",
     "s557":"Przystąpił zatym Jmć Pan Marszałek Seymowy do ucałowania Ręki J. K. Mci: gdzie Nayiaśnieyszy Pan z Tronu łaskawie na niego Order Orła Białego włożyć raczył; Potym czytał Jmć Pan Sekretarz Turnum Woiewodztw, wedle którego przystępowali Jchmć Panowie Posłowie do ucałowania Ręki J. K. Mci, a gdy ią wszyscy, a naostatek Sekretarz Seymowy, ucałowali; udał się Nayiaśnieyszy Pan z Stanami do Kaplicy Zamkowey na TE DEUM LAUDAMUS.",
     "poslowie_pinscy":"Chomiński Starosta Piński, Marszałek Seymowy, Kurzeniecki Chorąży Piński (s. 6)"}',
   'https://polona.pl/item-view/3d7ef997-f294-413a-b7f6-154ba9251cb1',
   array['polona_dyaryusz1784_3d7ef997_tytul.jpg','polona_dyaryusz1784_3d7ef997_s11.jpg','polona_dyaryusz1784_3d7ef997_s557.jpg'],
   '2026-12-30 20:15+01', 'browser',
   'Tom ma 557 numerowanych stron i „Omyłki”. Brak OCR, więc strony z nazwiskiem znalazłem, oglądając skany. Diariusz nie podaje imienia sekretarza. Konstytucje tego samego sejmu (polona:c0ca70a3…) podpisał „Mateusz Tukalski Nielubowicz, Sekr. Seymowy”, więc to ta sama osoba. Czeppe i Uruski uważają Mateusza za redaktora diariusza, ale druk sam tego nie mówi.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, 'mateusz-tukalski-nielubowicz', 'sekretarz sejmowy', 'pewne'::pewnosc,
  'Mianowany i zaprzysiężony 4.10.1784 (s. 11), na zamknięciu sejmu odczytał turnus województw i jako ostatni ucałował rękę króla (s. 557). Imię i pełne nazwisko podają Konstytucje 1784 tego samego sejmu.'
from dokument d where d.klucz = 'polona:dyaryusz-seymu-grodzienskiego:1784';

-- Orgelbrand t. 5 s. 452 zgadza się teraz z drukiem źródłowym, więc podnoszę pewność.
update dowod set pewnosc = 'pewne'::pewnosc,
  uzasadnienie = uzasadnienie || ' Potwierdzone samym Dyaryuszem 1784 s. 11 (porcja 77).'
where osoba = 'mateusz-tukalski-nielubowicz'
  and dokument = (select id from dokument where klucz = 'polona:orgelbrand:t5:chominski:s452');

insert into ciekawostka (osoba, temat, tytul, tresc, dokument, pewnosc)
select 'mateusz-tukalski-nielubowicz', 'Majątki i praca', 'Przysięga w Grodnie, 4 października 1784',
  'Pierwszego dnia sejmu grodzieńskiego nowo obrany marszałek, poseł piński Stanisław Chomiński, zwrócił się do niego słowami: „Ciebie W. Mci Panie Nielubowiczu Sekretarzem Seymowym Koła Rycerskiego mianuiąc, do obowiązania wiary twoiey zwykłą przysięgą wzywam”. '
  || 'Przez sześć tygodni Mateusz prowadził pisarską stronę obrad izby poselskiej. Ostatniego dnia, gdy król włożył marszałkowi Order Orła Białego, to on odczytał kolejność województw, według której posłowie podchodzili do tronu, a sam ucałował rękę Stanisława Augusta jako ostatni. Potem wszyscy poszli do kaplicy zamkowej na Te Deum. '
  || 'Drukowany diariusz tego sejmu (Warszawa 1785) ma 557 stron.',
  d.id, 'pewne'::pewnosc
from dokument d where d.klucz = 'polona:dyaryusz-seymu-grodzienskiego:1784';
