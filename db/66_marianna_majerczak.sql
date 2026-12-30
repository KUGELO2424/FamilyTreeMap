-- Porcja 66 (30.12.2026): kandydatka na nazwisko rodowe Marianny Kucharskiej (ur. 7.04.1912) – Maryanna Majerczak,
-- Radom fara 634/1912 (Glinice), córka Franciszka i Anny z Wiśniewskich. Transkrypcja: badania/skany/1910-1936-kucharscy-radom.md

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, parafia, uwagi) values
  ('glinice', 'Glinice', 'wieś (dziś dzielnica Radomia)', 'Radom', 'Radom', 'mazowieckie', 'radom-jan-rk',
   'W 1912 r. w parafii św. Jana (fara) w Radomiu. Rodzina Franciszka Majerczaka i Anny z Wiśniewskich.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:radom-jan:1912:U:634', 'akt urodzenia', 'Akt urodzenia Maryanny Majerczak, Radom św. Jan 634/1912', 1912, '634', 'Radom, św. Jan Chrzciciel', 'Glinice', 'rosyjski',
   '{"data_aktu":"1912-04-08","urodzenie":"1912-04-07 17:00, Glinice","dziecko":"Marianna","ojciec":"Franciszek Majerczak, robotnik z Glinic, 41 l.","matka":"Anna z Wiśniewskich, 31 l.","swiadkowie":["Antoni Wurkiewicz (?)","Jakub Romańczak (?), stolarze z Glinic"],"chrzestni":["Jakub Romańczak (?)","Marianna Wiktorkiewicz (?)"],"margines":"brak pieczątki USC","rodzenstwo_geneteka":["Stanisława 633/1912 (bliźniaczka)","Jadwiga 1121/1913","NN 9/1915","Wacław 821/1916","Stefania 419/1919"]}',
   'Działo się w Radomiu 26 marca / 8 kwietnia 1912. Franciszek Majerczak, robotnik z Glinic, 41 l., okazał dziecię płci żeńskiej urodzone w Glinicach 25 marca / 7 kwietnia br. o 5 po południu z żony Anny z Wiśniewskich, 31 l.; dano imię Marianna.',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2930174', '2026-12-30 15:15+01', 'browser',
   'AP Radom 58/156/0/1/112, skan 124 (tylko podgląd). Nazwiska potwierdzone indeksem Geneteka. Jedyna Marianna urodzona 7.04.1912 wśród aktów fary 622–663.');

update osoba set uwagi = uwagi || ' Porcja 66: najmocniejsza kandydatka – Maryanna Majerczak ur. 7.04.1912 w Glinicach (Radom fara 634/1912), córka Franciszka i Anny z Wiśniewskich; dzień urodzenia zgodny z nagrobkiem, jedyna taka Marianna w farze. Brak potwierdzenia (pieczątki zgonu, aktu ślubu) – rodziców nie dopisano do drzewa.'
where id = 'marianna-kucharska';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, 'marianna-kucharska', 'dziecko (kandydatka)', 'prawdopodobne'::pewnosc,
  'Imię, dokładna data (7.04.1912) i miejsce (Radom) zgodne z nagrobkiem na Firleju; jedyna taka Marianna w aktach 622–663 fary. Brak dopisku o ślubie lub zgonie.'
from dokument d where d.klucz = 'skan:radom-jan:1912:U:634';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 66: urodzenia fary 1912 (akty 622–663) – jedyna Marianna ur. 7.04.1912 to Maryanna Majerczak z Glinic (634/1912; ojciec Franciszek, matka Anna Wiśniewska; bliźniaczka Stanisława 633). Ślubu Kucharski × Majerczak brak w Geneteka. Do potwierdzenia: zapytać Halinę o nazwisko „Majerczak”/Glinice; akt ślubu (skorowidz fary 1942, Opieki NMP 1930–41); akt urodzenia Ryszarda 1942.'
where id = 10;

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Dalej (15:30–15:40): fara św. Jana jest na Szukajwarchiwach tylko do 1941 r. – śluby 1942 i akt ur. Ryszarda (1942) niedostępne online. Skorowidz ślubów fary 1935 bez Józefa. Geneteka: Marianna Majerczak nie wychodzi za nikogo w latach 1925–1950 (nie przeczy kandydaturze). Najpewniej ślub 1942 albo w innej parafii (Opieki NMP 1936–41 bez duplikatów). Potwierdzenie możliwe od rodziny albo z akt USC (nie kontaktujemy się).'
where id = 10;
