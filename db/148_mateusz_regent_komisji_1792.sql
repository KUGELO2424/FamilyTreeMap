-- Porcja 148 (2.01.2027): testament i śmierć Mateusza (pytanie 93).
-- Śmierć znana już z ksiąg Pińska (Czeppe): 5 VI 1797 w Nienkowiczach. Tadeusz Czacki żył do 1813 r., więc zapis
-- („odkazany”, Kraushar s. 353) z 1797 r. jest chronologicznie możliwy; testamentu w drukach nie znaleziono:
-- Polona „po Nielubowiczu” (0), „od Nielubowicza” (3 – recenzja Narbutta 1836/37, znana); IA FTS
-- „Nielubowicz” AND „testament” / „Poryck” / „rękopis” – bez testamentu.
-- Nowe: Korzon, Wewnętrzne dzieje Polski za Stanisława Augusta, t. 3 (Kraków 1897), s. 83: 1 VI 1792 Komisja Skarbowa
-- tworzy „kasę obozową pod bokiem JK. Mci”; zakupiono „drugi powóz pół-kryty pod regenta jej Nielubowicza i aplikanta
-- Łączyńskiego”. Pasuje do Orgelbranda („był regentem”), ale Korzon nie podaje imienia ani, która to komisja
-- (koronna czy litewska, w której Mateusz był sekretarzem 1790–1793) – niepewne.
-- Poza tym: Akty Wileńskie t. 20 – testament kanonika Wilczopolskiego 1610: kamienica w Wilnie „od pana Jana
-- Nielubowicza kupiony” – XVII w., bez związku z naszą linią (tylko notatka).

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('ia:wewntrznedziejep03korzuoft:s83', 'opracowanie',
   'T. Korzon, Wewnętrzne dzieje Polski za Stanisława Augusta (1764–1794), t. 3 (Kraków 1897), s. 83: kasa obozowa króla, czerwiec 1792 – „regent jej Nielubowicz”', 1897, null, null, 'Kraków', 'polski',
   '{"tekst":"Jakoż Komisya Skarbowa zajęła się dnia 1 czerwca utworzeniem „kasy obozowej pod bokiem JK. Mci”. Zakupiono powóz 6-konny pod kasę, drugi powóz pół-kryty pod regenta jej Nielubowicza i aplikanta Łączyńskiego; dnia 8-go czerwca wypłacono do niej 500.000, w dniu 22-im tegoż m. 100.000 złp.","przypis":"Prot. Ekon. A/30, str. 1503, 1563, 1575, 1761, 2009"}',
   'https://archive.org/details/wewntrznedziejep03korzuoft/page/83',
   '{/skany/ia_korzon_wewnetrzne_dzieje_t3_1897_s83_regent_nielubowicz.jpg}', '2027-01-02 16:40+01', 'browser',
   'Domena publiczna (Korzon zm. 1918; egzemplarz University of Toronto w Internet Archive, skan n118). Bez imienia; „regent” kasy obozowej przy królu w 1792 r.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz from dokument d join (values
  ('ia:wewntrznedziejep03korzuoft:s83', 'mateusz-tukalski-nielubowicz', 'wzmianka', 'niepewne',
   'Regent Komisji Skarbowej Nielubowicz przy kasie obozowej króla (VI 1792). Mateusz był wtedy sekretarzem Komisji Skarbowej W.Ks.Lit. i bliskim współpracownikiem króla, a Orgelbrand nazywa go regentem – ale imienia brak i nie wiadomo, która komisja.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set uwagi = uwagi || ' Porcja 148: Korzon (Wewnętrzne dzieje, t. 3, 1897, s. 83) – w czerwcu 1792 przy kasie obozowej króla jechał „regent jej [Komisji Skarbowej] Nielubowicz” z aplikantem Łączyńskim (niepewne, imienia brak). Testamentu (zapisu rękopisów dla Czackiego) w drukach nie znaleziono.'
  where id = 'mateusz-tukalski-nielubowicz';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 148: Mateusz zm. 5 VI 1797 (Czeppe), Czacki zm. 1813 – zapis testamentowy możliwy. Testamentu nie ma w Polonie ani IA (frazy „po Nielubowiczu”, „od Nielubowicza”, IA: Nielubowicz + testament/Poryck/rękopis). Zostają: księgi grodzkie/ziemskie pińskie 1797–1798 (oblata testamentu, NGAB/NIAB), inwentarz rękopisów Porycka (Biblioteka Czartoryskich – proweniencja rkp. 1363 IV).'
  where id = 93;
