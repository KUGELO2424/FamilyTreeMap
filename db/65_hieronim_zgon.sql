-- Porcja 65 (30.12.2026): rok zgonu Hieronima Tukalskiego-Nielubowicza – 1972 (informacja od Grzegorza)

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('rodzina:rozmowa:2026-12-30:hieronim', 'relacja', 'Informacja rodzinna: rok zgonu Hieronima Tukalskiego-Nielubowicza', 1972, null, null, null, 'polski',
   '{"wpisy":["Hieronim Tukalski-Nielubowicz zmarł 1972"],"przekazal":"Grzegorz Kucharski"}',
   null, '2026-12-30 15:25+01', 'rodzina',
   'Przekazane 30.12.2026 w rozmowie. Dokładna data i miejsce zgonu nie podane.');

update osoba set zg_rok = 1972, zg_okolo = false, zyje = false,
  uwagi = uwagi || ' Porcja 65 (od Grzegorza): zmarł w 1972 r.; dokładna data i miejsce nieznane.'
where id = 'hieronim-tukalski-nielubowicz';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, 'hieronim-tukalski-nielubowicz', 'zmarły', 'rodzina'::pewnosc, 'Rok zgonu 1972 według rodziny.'
from dokument d where d.klucz = 'rodzina:rozmowa:2026-12-30:hieronim';
