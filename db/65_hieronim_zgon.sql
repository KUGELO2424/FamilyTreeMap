-- Porcja 65 (30.12.2026): zgon Hieronima Tukalskiego-Nielubowicza i Marii z Milewskich – nagrobek na cmentarzu
-- rzymskokatolickim przy ul. Limanowskiego w Radomiu (zdjęcie od Grzegorza; zdjęcie NIE w repozytorium, tylko odczyt).
-- Wcześniej tego dnia Grzegorz podał rok zgonu Hieronima 1972; nagrobek mówi 16.01.1975 – przyjęto nagrobek.

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, parafia, uwagi) values
  ('radom-limanowskiego', 'Radom – cmentarz przy ul. Limanowskiego', 'cmentarz', 'Radom', 'Radom', 'mazowieckie', null,
   'Cmentarz rzymskokatolicki przy ul. Limanowskiego w Radomiu (stary cmentarz). Grób Hieronima (†1975) i Marii (†1997) Tukalskich-Nielubowiczów.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('rodzina:rozmowa:2026-12-30:hieronim', 'relacja', 'Informacja rodzinna: rok zgonu Hieronima Tukalskiego-Nielubowicza', 1972, null, null, null, 'polski',
   '{"wpisy":["Hieronim Tukalski-Nielubowicz zmarł 1972"],"przekazal":"Grzegorz Kucharski"}',
   null, '2026-12-30 15:25+01', 'rodzina',
   'Przekazane 30.12.2026 w rozmowie. Chwilę później Grzegorz przysłał zdjęcie nagrobka z datą 16.01.1975 – rok 1972 to zapewne pomyłka pamięci.'),
  ('rodzina:grob-tukalskich-limanowskiego', 'nagrobek', 'Grób Hieronima i Marii Tukalskich-Nielubowiczów, Radom, cmentarz przy ul. Limanowskiego (zdjęcie od rodziny)', 1997, null, null, 'Radom', 'polski',
   '{"napis":["Ś.P.","HIERONIM","TUKALSKI-NIELUBOWICZ","ŻYŁ LAT 72 ZM 16 01 1975","MARIA","TUKALSKA-NIELUBOWICZ","ŻYŁA LAT 76 ZM 04 08 1997","„…BO IDĘ PRZYGOTOWAĆ WAM MIEJSCE. A JEŻELI ODEJDĘ I PRZYGOTUJĘ WAM MIEJSCE, PRZYBĘDĘ ZNOWU I PRZYJMĘ WAS DO SIEBIE, ABYŚCIE I WY BYLI TAM, GDZIE JA BĘDĘ” EW. ŚW. JANA"],"przekazal":"Grzegorz Kucharski"}',
   null, '2026-12-30 15:30+01', 'rodzina',
   'Zdjęcie przysłane 30.12.2026 (nie dołączone do repozytorium). Granitowa tablica z krzyżem. Wiek Hieronima (72 lata) zgadza się z ur. 10.12.1902. Wiek Marii 76 lat → ur. ok. 1920–1921.');

update osoba set zg_data = '1975-01-16', zg_rok = 1975, zg_okolo = false, zg_miejsce = 'radom', zyje = false,
  uwagi = uwagi || ' Porcja 65: zm. 16.01.1975 (nagrobek, Radom, cmentarz przy ul. Limanowskiego; „żył lat 72”). Rodzina podała najpierw rok 1972 – nagrobek ma pierwszeństwo.'
where id = 'hieronim-tukalski-nielubowicz';

update osoba set zg_data = '1997-08-04', zg_rok = 1997, zg_okolo = false, zg_miejsce = 'radom', zyje = false,
  ur_rok = coalesce(ur_rok, 1921), ur_okolo = case when ur_rok is null then true else ur_okolo end,
  uwagi = coalesce(uwagi, '') || ' Porcja 65: zm. 4.08.1997, „żyła lat 76” (ur. ok. 1920–1921), pochowana z mężem w Radomiu, cmentarz przy ul. Limanowskiego (nagrobek).'
where id = 'maria-tukalska-nielubowicz';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('rodzina:rozmowa:2026-12-30:hieronim', 'hieronim-tukalski-nielubowicz', 'zmarły', 'rodzina', 'Rok zgonu 1972 według pamięci rodziny – sprzeczny z nagrobkiem (1975).'),
  ('rodzina:grob-tukalskich-limanowskiego', 'hieronim-tukalski-nielubowicz', 'pochowany', 'pewne', 'Nagrobek: żył lat 72, zm. 16.01.1975.'),
  ('rodzina:grob-tukalskich-limanowskiego', 'maria-tukalska-nielubowicz', 'pochowana', 'pewne', 'Nagrobek: żyła lat 76, zm. 4.08.1997.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;
