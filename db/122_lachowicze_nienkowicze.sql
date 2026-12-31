-- Porcja 122 (31.12.2026)
-- Lachowicze, Nienkowicze, Mutwica (dobra wymieniane jako „rodowe” Tukalskich) w SGKP i AWAK t. 1–39 (pełny tekst IA).
-- 1) AWAK t. 18 nr 350 (2 VII 1660, kopa 20 VI 1660, s. 407–409): wśród ludzi kopnych „z Lachowicz Harasym Samsonowicz,
--    iegomości xiędza Tukalskiego”. To pierwsze źródło z epoki łączące Tukalskiego z Lachowiczami, za życia Józefa
--    (wtedy archimandryty leszczyńskiego), na dwa lata przed aktem o Poczapowie (1662). Wieś miała wtedy kilku
--    właścicieli: Tukalskiego, pana Bucelę i panią Szyrminę.
-- 2) AWAK t. 18 nr 323 (10 XII 1649, s. 376 nn.): Lachowicze w pow. pińskim. Zeznanie złożono przed Jerzym
--    Nielubowiczem Tukalskim, wojskim i podstarościm pińskim. Poddani Gabriela Tomaszewicza Szyrmy z Lachowicz
--    przyłączyli się do kozaków i spalili dwór Zuzanny Sipajłówny Jasińskiej we wsi Lachowicze. Wśród nich był
--    Matfiej Karpowicz – w 1660 r. „Matfiej Karpowicz, pani Szyrminey”, więc odczyt listy z 1660 r. jest spójny.
-- 3) SGKP t. 5 s. 56–57: Lachowicze pińskie (przy drodze z Wólki Dostojowskiej do Janowa) – w 1569 r. dobra stołowe,
--    potem niegrodowe starostwo lachowickie; spustoszone w 1661 i 1678 r.; w 1776 r. trzymał je Onufry Bęklewski.
-- 4) SGKP t. 7 s. 105: Nienkowicze „dawniej własność biskupów unickich pińsko-turowskich, dziś Nielubowicza” –
--    to dobra nabyte później (u Czeppego od 1761 r.), a nie najstarsze rodowe.
-- Mutwica: hasło SGKP t. 6 s. 820 („dziedzictwo dawne Nielubowiczów”) jest już w porcji 19; w kopii IA OCR go nie
-- wyłapuje (trafiają tylko rzeki tej nazwy). Wyniki ujemne: w AWAK Mutwica jest tylko pospolitym
-- słowem („niskie, bagniste miejsce”) i nazwą cerkwi z XVII-wiecznego spisu brzeskiego (t. 3) – bez związku
-- z Tukalskimi. Nienkowicze w AWAK (t. 37, 1812) to inna miejscowość. Lachowicze z AWAK t. 4, 8, 28, 29, 31, 34 i 39
-- to Lachowicze nowogródzkie (Sapiehów, Chodkiewiczów) lub mścisławskie.

insert into dokument (klucz, rodzaj, tytul, rok, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
('druk:avak-18:350', 'druk',
 'Akty Wileńskiej Komisji Archeograficznej t. 18 (1891), nr 350, s. 407–409: 1660 r., 2 VII, gród piński – sprawa Krzysztofa Ostrożeckiego Hołowni o kradzieże w Popinie; relacja woźnych z kopy 20 VI 1660, wśród ludzi kopnych „z Lachowicz Harasym Samsonowicz, iegomości xiędza Tukalskiego”',
 1660, 'Popina', 'pl',
 '{"akt":"Zeznanie przed Wojciechem Zieleńskim, stolnikiem i podstarościm pińskim (starostą był Karol Młocki); skarga Krzysztofa Ostrożeckiego Hołowni na urzędnika wojewodziny brzeskiej Justyny Jałowickiej Maksymilianowej Brzozowskiej i jej poddanych z Popiny o kradzieże (m.in. okradanie cerkwi przez Miska Mielnikowicza).","kopa":"Relacja jenerałów Wojciecha Sarnowskiego i Daniela Nowickiego: druga kopa 20 VI 1660 „przy zebranych na kopę z różnych wsi ludziach”.","lista_kopnikow":"„z Osowiec Matchwiey Łukaszow Prystupa, Stepan Petrowicz, z Wielcza Ławryn Andruchowicz, Jowchim Moysiewicz, z Bielina Wielkiego Łazko Chroicewicz y Łukasz Micewicz, dzierżawy iegomości pana Sebestyana Pocieia, z Lachowicz Harasym Samsonowicz, iegomości xiędza Tukalskiego, Jarosz Koniuchowicz, iegomości pana Buceli, Matpchey Karpowicz, pani Szyrminey, z Karłowicz Hryc Maskalewicz, iegomości pana Terleckiego, Iwan Maximowicz, pana Wiśniewskiego” (s. 408; interpunkcja moja – po imieniu chłopa następuje jego pan).","wniosek":"W 1660 r. część wsi Lachowicze w pow. pińskim należała do „księdza Tukalskiego”. Jedyny znany wtedy duchowny tego nazwiska to Józef Nielubowicz Tukalski, archimandryta leszczyński (w 1662 r. właściciel dziedzicznego Poczapowa). Herbarz z 1757 r. podaje, że po jego śmierci sługa Krzywicki zabrał właśnie Lachowicze i Poczapów."}',
 'https://archive.org/details/bel-arch-avak',
 '{}', '2026-12-31', 'browser',
 'Plik AVAK_18, skany 468–469 (BookReader). Tekst polski, czytany wzrokowo ze skanu (OCR IA go zniekształca). Imienia księdza akt nie podaje.'),
('druk:avak-18:323', 'druk',
 'Akty Wileńskiej Komisji Archeograficznej t. 18 (1891), nr 323, s. 376 nn.: 1649 r., 10 XII, gród piński – skarga Zuzanny Sipajłówny Mikołajowej Jasińskiej na poddanych Gabriela Tomaszewicza Szyrmy z Lachowicz, którzy z kozakami spalili jej dwór we wsi Lachowicze; zeznanie przed Jerzym Nielubowiczem Tukalskim, wojskim i podstarościm pińskim',
 1649, 'Lachowicze', 'pl',
 '{"przed_kim":"„przede mną Jurjem Nielubowiczem Tukalskim – wojskim i podstarościm pińskim” (starosta: ks. Albrycht Stanisław Radziwiłł)","skarga":"Zuzanna Sipajłówna Mikołajowa Jasińska, ziemianka pow. pińskiego: 11 X 1648 poddani pana Gabriela Tomaszewicza Szyrmy, lachowiccy – Marko Wetlenica Pinczukiewicz, Karp Michnowicz, Matfiej Karpowicz, Sawoscian Karłowicz i inni, pokozaczywszy się, z kozakami najechali jej dwór we wsi Lachowicze w pow. pińskim, zrabowali i spalili; kopa 20 XI 1649 w jej dworze w Lachowiczach.","uwaga":"We wsi Lachowicze siedziała wtedy drobna szlachta (Szyrma, Jasińska) – w 1649 r. Tukalscy nie są tam wymienieni."}',
 'https://archive.org/details/bel-arch-avak',
 '{}', '2026-12-31', 'browser',
 'Plik AVAK_18, skan 437. Czytane wzrokowo ze skanu. Ten sam Matfiej Karpowicz w 1660 r. jako poddany „pani Szyrminey” z Lachowicz (nr 350).'),
('slownik:sgkp:5:lachowicze', 'slownik',
 'Słownik geograficzny Królestwa Polskiego t. 5 (1884), s. 56–57: Lachowicze 3), wś i folw., pow. piński; niegrodowe starostwo lachowickie',
 1884, 'Warszawa', 'pl',
 '{"haslo":"Wieś i folwark w pow. pińskim, okr. polic. lubieszowski, gm. dubojska, ku granicy pow. słonimskiego, przy gościńcu z Wólki Dostojowskiej do Janowa; wieś z cerkwią, 23 osady; folwark (dziedzictwo Ordow?) 2133 morgi.","starostwo":"Niegrodowe starostwo lachowickie w woj. brzeskim, pow. pińskim; według spisów podskarbińskich z 1569 r. dobra Lachowicze z przyległościami należały do dóbr stołowych królewskich. W 1776 r. posiadał je Onufry Bęklewski (kwarta 400 zł, hyberna 120 zł). Z powodu zniszczenia przez wojska nieprzyjacielskie w latach 1661 i 1678 sejmy uwolniły je od opłat skarbowych.","inne":"Hasło wymienia też Lachowicze w pow. słuckim (Chodkiewiczowie, Sapiehowie), nowogródzkim, mozyrskim i sieńskim – to inne miejscowości."}',
 'https://archive.org/details/slownik-5',
 '{}', '2026-12-31', 'browser',
 'Plik „Slownik 5_djvu.txt”. O Tukalskich hasło milczy. Wieś była w XVII w. dzielona między szlachtę (AWAK t. 18 nr 323, 350); stosunek do królewskiego starostwa lachowickiego niejasny.'),
('slownik:sgkp:7:nienkowicze', 'slownik',
 'Słownik geograficzny Królestwa Polskiego t. 7 (1886), s. 105: Nienkowicze, wś i folw., pow. piński',
 1886, 'Warszawa', 'pl',
 '{"haslo":"Wieś i folwark, pow. piński, 3 okr. polic., gm. Moroczna; 193 mieszkańców, cerkiew parafialna Pokrowska, gorzelnia; 3068 dziesięcin ziemi. Dawniej własność biskupów unickich pińsko-turowskich, dziś Nielubowicza (Ks. M.)."}',
 'https://archive.org/details/slownik-7',
 '{}', '2026-12-31', 'browser',
 'Plik „Slownik 7_djvu.txt”. Nienkowicze to więc dawne dobra biskupie, przejęte przez Nielubowiczów później (Czeppe: od 1761 r., porcja 20), a nie dobra z czasów metropolity Józefa – wbrew „Prawosławnej encyklopedii”.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz from dokument d join (values
  ('druk:avak-18:350', 'jozef-tukalski-nielubowicz-metropolita', 'właściciel', 'prawdopodobne',
   '„Iegomość xiądz Tukalski” jako pan chłopa z Lachowicz w pow. pińskim (20 VI 1660). Zgadzają się: nazwisko, stan duchowny, powiat, czas (archimandryta 1660, Poczapów 1662) i późniejsza wiadomość herbarza 1757, że jego dobrami były Lachowicze i Poczapów. Imienia akt nie podaje.'),
  ('druk:avak-18:323', 'jerzy-nielubowicz-tukalski', 'urzędnik', 'pewne',
   'Zeznanie z 10 XII 1649 przyjęte „przede mną Jurjem Nielubowiczem Tukalskim – wojskim i podstarościm pińskim”; sprawa dotyczy wsi Lachowicze.'),
  ('slownik:sgkp:5:lachowicze', 'jozef-tukalski-nielubowicz-metropolita', 'brak wpisu', 'niepewne',
   'Hasło o Lachowiczach pińskich (dawne dobra stołowe, starostwo niegrodowe) nie wspomina Tukalskich.'),
  ('slownik:sgkp:7:nienkowicze', 'jozef-tukalski-nielubowicz-metropolita', 'brak wpisu', 'niepewne',
   'Nienkowicze były dawniej dobrami biskupów unickich pińsko-turowskich, a Nielubowiczowie objęli je później; to nie dobra rodowe z XVII w.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set uwagi = uwagi || ' Porcja 122: AWAK t. 18 nr 350 – 20 VI 1660 r. chłop z Lachowicz (pow. piński) Harasym Samsonowicz był poddanym „iegomości xiędza Tukalskiego”, więc w 1660 r. Józef miał część Lachowicz (prawdopodobne); obok niego w tej wsi pan Bucela i pani Szyrmina. Nienkowicze, wg SGKP dawne dobra biskupów unickich, przeszły na Nielubowiczów później – nie były jego dobrami.'
where id = 'jozef-tukalski-nielubowicz-metropolita';

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
(86, 'jozef-tukalski-nielubowicz-metropolita',
 'Jak Józef Tukalski (ks. Tukalski, 1660) wszedł w posiadanie części Lachowicz w pow. pińskim, skoro w 1649 r. wieś dzielili Gabriel Tomaszewicz Szyrma i Zuzanna Jasińska? Czy była to część dziedziczna (po Dymitrze lub Olszewskich), kupiona, czy dzierżawa królewskiego starostwa lachowickiego?',
 'Księgi grodzkie i ziemskie pińskie 1649–1675 (NIAB, Mińsk) – zapisy Szyrmów, Bucelów i Jasińskich; lustracje i sumariusze królewszczyzn woj. brzeskiego (AGAD, Metryka Litewska – nadania starostwa lachowickiego); proces z Krzywickim o testament po 1675 r. (Trybunał Litewski).',
 2, 'otwarte');
