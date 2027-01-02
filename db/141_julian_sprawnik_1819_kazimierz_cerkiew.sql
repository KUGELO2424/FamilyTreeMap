-- Porcja 141 (2.01.2027): Internet Archive, pełny tekst.
-- 1) „Wizyta jeneralna w gub. Mińskiej w r. 1819” Józefa Twardowskiego (Archiwum do dziejów literatury i oświaty w Polsce, t. 10,
--    s. 508–509 i 557): ziemski sprawnik pow. pińskiego Julian Nielubowicz pomaga zakładać szkółki parafialne (Horodno, Nobel,
--    okolica szlachecka Serniki). Sprawnik był przewodniczącym Sądu Niższego – zgodne z „komisarzem Sądu Niższego” Juliana w Kalendarzykach 1818–1825.
-- 2) Mińskie Wiadomości Eparchialne 1912 nr 12, s. 451–452: podziękowanie biskupa słuckiego Jana dla właściciela Nienkowicz
--    Kazimierza Tukalskiego-Nielubowicza za 100 rb na remont cerkwi w Nienkowiczach (pow. piński).

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('ia:archiwum-oswiaty-t10:wizyta-1819', 'opracowanie',
   'J. Twardowski, Wizyta jeneralna w gub. Mińskiej w r. 1819 (Archiwum do dziejów literatury i oświaty w Polsce, t. 10), s. 508–509, 557: ziemski sprawnik piński Julian Nielubowicz', 1819, null, null, 'Pińsk', 'polski',
   '{"s327":"Szczególniej gorliwy sprawnik powiatu Pińskiego P. Julian Nielubowicz, wpływem swoim obiecuje i może namówić wiele zgromadzeń miejskich i szlacheckich do ustanowienia podobnych szkółek","s508":"pismo nr 14 z 22 maja [1819] do rektora Malewskiego – pomoc „od światłego i uczonego naszego ziemskiego sprawnika, W. Juliana Nielubowicza”","s509":"szkółki parafialne w Horodnie, Noblu i okolicy szlacheckiej Sernikach","s557":"prośba o podziękowanie od Uniwersytetu dla sprawnika pińskiego"}',
   null, 'https://archive.org/details/archiwumdodziej00litegoog',
   '{/skany/ia_archiwum_oswiaty_t10_s508_julian_sprawnik_1819.jpg}', '2027-01-02 14:55+01', 'api',
   'Druk w domenie publicznej (skan Google Books w IA, leaf 515 = s. 508).'),
  ('ia:minskie-eparchialne:1912:12', 'wzmianka prasowa',
   'Минскія епархіальныя вѣдомости 1912 nr 12, s. 451–452: podziękowanie biskupa dla Kazimierza Tukalskiego-Nielubowicza, właściciela Nienkowicz, za 100 rb na remont cerkwi', 1912, '12', null, 'Nienkowicze', 'rosyjski',
   '{"wycinek":"Изъявлена благодарность Преосвященнѣйшаго Іоанна Епископа Слуцкаго … владѣльцу имѣнія Неньковичи Казиміру Тукальскому Нелюбовичу за пожертвованіе имъ 100 рублей на ремонтъ Неньковичской церкви, Пинскаго уѣзда"}',
   'Wyrażono podziękowanie biskupa słuckiego Jana … właścicielowi majątku Nienkowicze Kazimierzowi Tukalskiemu-Nielubowiczowi za ofiarowanie 100 rubli na remont cerkwi w Nienkowiczach, pow. piński.',
   'https://archive.org/details/minskie-eparhialnye-vedomosti-1968-1920', '{}', '2027-01-02 14:20+01', 'api', 'Tekst OCR (djvu.txt); skanu nie pobrano.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('ia:archiwum-oswiaty-t10:wizyta-1819', 'julian-tukalski-nielubowicz', 'urzędnik', 'prawdopodobne', 'Julian Nielubowicz, ziemski sprawnik pow. pińskiego 1819 – to samo imię, powiat i urząd (Sąd Niższy) co w Kalendarzykach 1818–1825.'),
  ('ia:minskie-eparchialne:1912:12', 'kazimierz-tukalski-nielubowicz', 'fundator', 'pewne', 'Właściciel Nienkowicz Kazimierz Tukalski-Nielubowicz.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set uwagi = uwagi || ' Porcja 141: w 1819 r. ziemski sprawnik pow. pińskiego (przewodniczący Sądu Niższego); wizytator szkół Józef Twardowski chwali go jako „światłego i uczonego”, który pomaga zakładać szkółki parafialne w Horodnie, Noblu i Sernikach (Archiwum do dziejów literatury i oświaty, t. 10, s. 508–509).'
  where id = 'julian-tukalski-nielubowicz';

update osoba set uwagi = uwagi || ' Porcja 141: w 1912 r. ofiarował 100 rb na remont cerkwi w Nienkowiczach (Mińskie Wiadomości Eparchialne 1912 nr 12).'
  where id = 'kazimierz-tukalski-nielubowicz';

insert into pobyt (osoba, miejsce, rok_od, rok_do, rodzaj, opis, pewnosc, zrodlo) values
  ('julian-tukalski-nielubowicz', 'pinsk', 1819, 1819, 'praca', 'ziemski sprawnik pow. pińskiego', 'prawdopodobne', 'Twardowski, Wizyta jeneralna 1819 (Archiwum do dziejów literatury i oświaty t. 10, s. 508)');
