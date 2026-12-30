-- Porcja 84 (30.12.2026): ojciec Rafała – Mieczysław Chrzanowski, „b. radca komitetu Towarzystwa Kredytowego Ziemskiego” (KW 293/1911).
-- Kandydat (Polona, zapytanie "Mieczysław Chrzanowski", 297 trafień): Mieczysław Chrzanowski, właściciel dóbr Mieczownica
-- (pow. koniński, gub. kaliska; później gm. Ostrowite, pow. słupecki), RADCA KOMITETU T.K.Z. (Gazeta Kaliska 126/1906).
-- Zgadzają się: imię + nazwisko + urząd w komitecie TKZ („b. radca” w 1911 = był nim wcześniej). Pewność: prawdopodobne.
-- Inne wzmianki o nim: Rolnik i Hodowca 48/1890 i 18/1904; Gazeta Rolnicza 44 i 48/1901 (list z Mieczownicy 15 XI 1901);
-- Żychliński, Złota księga R. 26 (1904) s. 151 – mowa nad grobem Zygmunta Wyganowskiego, prezesa dyrekcji TKZ w Kaliszu;
-- Gloger, Budownictwo drzewne t. 1 (1907) s. 296 i t. 2 s. 145; Przegląd Polski 33/1906 („z Kaliskiego”); Kalendarz Kaliski 1881 (sędzia gminny?).
-- Rodzina Chrzanowskich siedziała w Mieczownicy od co najmniej 1842 („Wójt Gminy Mieczownicy Chrzanowski”, Dz. Urz. Gub. Kaliskiej 11/1842);
-- w 1925 gorzelnia w Mieczownicy – właściciel Janusz Chrzanowski (Obwieszczenia Publiczne 53 A/1925) – może brat Rafała.
-- Geneteka (wielkopolskie): U Chrzanowski Rafał 1860–1895 – 0.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:gazeta-kaliska:1906:126', 'wzmianka prasowa',
   'Gazeta Kaliska R. 14, nr 126 (8 V 1906): wybory – „Mieczysław Chrzanowski właściciel dóbr Mieczownica w powiecie konińskim, radca komitetu T. K. Z.”', 1906, null, null, 'Kalisz', 'polski',
   '{"tekst":"Mieczysław Chrzanowski właściciel dóbr Mieczownica w powiecie konińskim, radca komitetu T. K. Z.; … Mieczysław Chrzanowski głosów 133"}',
   'https://polona.pl/objects?searchCategory=text&fulltextQuery=%22Mieczys%C5%82aw%20Chrzanowski%22&searchTab=fulltext', '{}', '2026-12-30 21:17+01', 'browser',
   'Fragment z wyników wyszukiwania pełnotekstowego Polony (OCR), strona gazety nie otwierana. Kontekst: lista kandydatów z głosami – najpewniej wybory do Dumy 1906.'),
  ('polona:zychlinski:zlota-ksiega:26:151', 'książka',
   'Żychliński, Złota księga szlachty polskiej R. 26 (1904), s. 151: pogrzeb Zygmunta Wyganowskiego w Kaliszu – mowy nad grobem „Stanisław Kurnatowski z Radolina i Mieczysław Chrzanowski z Mieczownicy”', 1904, null, null, 'Kalisz', 'polski',
   '{"tekst":"Nad mogiłą wygłosili mowy żałobne, podnoszące zasługi zmarłego jako obywatela i człowieka, ziemianie pp. Stanisław Kurnatowski z Radolina i Mieczysław Chrzanowski z Mieczownicy."}',
   'https://polona.pl/item-view/72c60751-b6e0-4d14-90bc-7b46f6c62b39?page=158', '{}', '2026-12-30 21:18+01', 'browser',
   'Odczyt z warstwy OCR (skan 159). Wyganowski był prezesem dyrekcji szczegółowej TKZ w Kaliszu – Chrzanowski z kręgu TKZ.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('polona:gazeta-kaliska:1906:126', 'rafal-chrzanowski', 'wzmianka o (prawdopodobnym) ojcu, Mieczysławie Chrzanowskim z Mieczownicy', 'prawdopodobne', 'Imię ojca i urząd radcy komitetu TKZ zgadzają się z Kurjerem Warszawskim 293/1911; brak dokumentu łączącego wprost Rafała z Mieczownicą.'),
  ('polona:zychlinski:zlota-ksiega:26:151', 'rafal-chrzanowski', 'wzmianka o (prawdopodobnym) ojcu', 'niepewne', 'Ten sam Mieczysław Chrzanowski z Mieczownicy w kręgu TKZ w Kaliszu.')
) as x(klucz, osoba, rola, pewnosc, uz) on x.klucz = d.klucz;

update osoba set uwagi = uwagi || ' 30.12.2026 (porcja 84): ojciec to prawdopodobnie Mieczysław Chrzanowski, właściciel Mieczownicy (pow. koniński, gub. kaliska; gm. Ostrowite), radca komitetu TKZ w 1906 r. (Gazeta Kaliska 126/1906). Rodzina w Mieczownicy od co najmniej 1842 r.; w 1925 właścicielem był Janusz Chrzanowski (może brat). Urodzenia Rafała w Genetece (wielkopolskie, 1860–1895) brak – szukać w księgach parafii Ostrowite.'
where id = 'rafal-chrzanowski';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' 30.12.2026 (porcja 84): rodzina pana młodego – prawdopodobnie Chrzanowscy z Mieczownicy (gm. Ostrowite, pow. słupecki/koniński). Parafia Ostrowite (albo Mieczownica, jeśli była tam parafia) – sprawdzić urodzenie Rafała i ewentualny ślub.'
where id = 69;
