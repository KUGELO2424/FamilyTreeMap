-- Porcja 113 (31.12.2026): Adam Tukalski-Nielubowicz, podsędek ziemski piński, w Kuryerze Litewskim 1817 i 1823
-- (pełny tekst w IA, egzemplarze JBC). Lachowicze/Krzywicki: tę samą relację powtarza Niesiecki w wyd. Bobrowicza (t. 9),
-- więc źródłem jest herbarz 1757; AVAK i druki w IA nie mają sporu o testament metropolity (wynik ujemny).
-- Antoni (kapitan dragonii 1757): w drukach IA brak dalszych wzmianek (wynik ujemny).

insert into dokument (klucz, rodzaj, tytul, rok, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
('druk:kuryer-litewski:1817:95', 'wzmianka prasowa',
 'Kuryer Litewski 1817, nr 95 (27 XI), dodatek: Sąd Exdywizorski dóbr ks. Karola Druckiego-Lubeckiego – Adam Tukalski Nielubowicz, podsędek ziemski, exdywizor',
 1817, 'Pińsk', 'pl',
 '{"fragment":"Wiktor Orda Sądów Prezydent … Adam Tukalski Nielubowicz Podsędek Ziem. P[owia]tu [Piń.] Exdywizor, Hipolit Korsak Exdywizor, Jan Rodcewicz Płotnicki Regent Exdywizyi Ziemskich P[owia]tu Pińskiego","termin":"16 kwietnia 1818","uwaga_ocr":"OCR czyta skrót powiatu jako „Pruż.”, ale pozostali podpisani to urzędnicy pińscy"}'::jsonb,
 'https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS019494_68341136', '{}', '2026-12-31', 'browser',
 'Egzemplarz Jagiellońskiej Biblioteki Cyfrowej w Internet Archive; odczyt z warstwy OCR.'),
('druk:kuryer-litewski:1823:80', 'wzmianka prasowa',
 'Kuryer Litewski 1823, nr 80 (4 VII), dodatek: extrakt rezolucji Pińskiej Dworzańskiej Opieki poświadczony przez Adama Tukalskiego Nielubowicza, podsędka ziemskiego pińskiego',
 1823, 'Pińsk', 'pl',
 '{"fragment":"takowy extrakt rezolucyi Pińskiey Dworzańskiey Opieki wolno podać do Gazety Kuryera Litewskiego świadczę. Adam Tukalski Nielubowicz Podsędek Ziem. Piński"}'::jsonb,
 'https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS019494_68367023', '{}', '2026-12-31', 'browser',
 'Egzemplarz JBC w Internet Archive; odczyt z warstwy OCR (data extraktu w OCR zniekształcona).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz from dokument d join (values
 ('druk:kuryer-litewski:1817:95', 'adam-tukalski-nielubowicz', 'wzmiankowany', 'prawdopodobne',
  'Pełne nazwisko „Tukalski Nielubowicz” i urząd podsędka ziemskiego – ten sam co w Kalendarzykach 1818 i 1822 i w Kuryerze 1820.'),
 ('druk:kuryer-litewski:1823:80', 'adam-tukalski-nielubowicz', 'wzmiankowany', 'prawdopodobne',
  'Pełne nazwisko „Tukalski Nielubowicz” i urząd podsędka ziemskiego pińskiego.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set uwagi = uwagi || ' Porcja 113: w Kuryerze Litewskim jako „Adam Tukalski Nielubowicz, podsędek ziemski” – 1817 (exdywizor dóbr ks. Druckiego-Lubeckiego, nr 95) i 1823 (nr 80) – więc urząd sprawował co najmniej 1817–1823.'
  where id = 'adam-tukalski-nielubowicz';

update dokument set uwagi = uwagi || ' Relację o Krzywickim powtarza Niesiecki w wyd. Bobrowicza (t. 9, hasło Tukalski) – nie jest więc niezależnym źródłem.'
  where klucz = 'druk:herbarz-wielu-domow-1757:tukalscy';
