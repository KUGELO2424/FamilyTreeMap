-- Porcja 01: to, co wie rodzina (drzewo.txt, 29.12.2026) i odpowiedzi z rozmowy tego dnia.
-- Wszystko ma pewność 'rodzina', dopóki nie znajdziemy dokumentu.
-- Formy nazwisk: żeńskie (Kucharska, Tukalska-Nielubowicz) tam, gdzie w polszczyźnie się odmieniają.

insert into miejsce (id, nazwa, rodzaj, powiat, wojewodztwo, uwagi) values
  ('radom',     'Radom',     'miasto', 'Radom',          'mazowieckie',          null),
  ('kozienice', 'Kozienice', 'miasto', 'kozienicki',     'mazowieckie',          null),
  ('wierzbica', 'Wierzbica', 'wieś',   'radomski',       'mazowieckie',          'Wieś gminna i parafia na południe od Radomia.'),
  ('garbatka',  'Garbatka',  'wieś',   'kozienicki',     'mazowieckie',          'Dziś Garbatka-Letnisko; do sprawdzenia, czy chodzi o nią, czy o inną Garbatkę.'),
  ('wroclaw',   'Wrocław',   'miasto', 'Wrocław',        'dolnośląskie',         null),
  ('koszalin',  'Koszalin',  'miasto', 'Koszalin',       'zachodniopomorskie',   'W 1946 r. miasto zasiedlane przez przesiedleńców.');

-- id: imie-nazwisko[-rok]; N.N. = nie znamy imienia
insert into osoba
  (id, imie, nazwisko, nazwisko_rodowe, plec, ur_data, ur_rok, ur_miejsce, ur_miejsce_pewne, zyje, rod, pewnosc, uwagi)
values
  -- pokolenie 1
  ('grzegorz-kucharski-1999', 'Grzegorz', 'Kucharski', null, 'M', '1999-10-16', 1999, 'kozienice', true, true,
     '{kucharski,sikora,szlezyngier,tukalski}', 'rodzina', 'Autor drzewa.'),
  ('krzysztof-kucharski-1991', 'Krzysztof', 'Kucharski', null, 'M', '1991-10-21', 1991, 'radom', true, true,
     '{kucharski,sikora,szlezyngier,tukalski}', 'rodzina', 'Brat Grzegorza.'),

  -- pokolenie 2
  ('rafal-kucharski-1969', 'Rafał', 'Kucharski', null, 'M', '1969-01-12', 1969, 'radom', true, true,
     '{kucharski,sikora}', 'rodzina', null),
  ('monika-kucharska-1970', 'Monika', 'Kucharska', 'Tukalska-Nielubowicz', 'K', '1970-08-20', 1970, 'radom', true, true,
     '{szlezyngier,tukalski}', 'rodzina', 'W drzewo.txt zapisana jako „Monika Kucharski”.'),
  ('ewa-tukalska-nielubowicz-1976', 'Ewa', 'Tukalska-Nielubowicz', null, 'K', '1976-04-21', 1976, 'radom', true, true,
     '{szlezyngier,tukalski}', 'rodzina', 'Siostra Moniki.'),

  -- pokolenie 3 (dziadkowie)
  ('ryszard-kucharski-1942', 'Ryszard', 'Kucharski', null, 'M', '1942-09-17', 1942, 'radom', false, false,
     '{kucharski}', 'rodzina', 'Miejsce urodzenia z pytajnikiem w drzewo.txt. Nie żyje (wg rozmowy 29.12.2026); daty śmierci nie znamy.'),
  ('halina-kucharska-1944', 'Halina', 'Kucharska', 'Sikora', 'K', '1944-02-10', 1944, 'radom', false, true,
     '{sikora}', 'rodzina', 'Miejsce urodzenia z pytajnikiem w drzewo.txt. Żyje: najlepsze źródło o linii Sikorów.'),
  ('seweryn-tukalski-nielubowicz-1946', 'Seweryn', 'Tukalski-Nielubowicz', null, 'M', '1946-03-22', 1946, 'koszalin', true, true,
     '{tukalski}', 'rodzina', 'Żyje.'),
  ('lidia-tukalska-nielubowicz-1947', 'Lidia', 'Tukalska-Nielubowicz', 'Szlezyngier', 'K', '1947-10-25', 1947, 'wroclaw', true, true,
     '{szlezyngier}', 'rodzina', 'Żyje.'),

  -- pokolenie 4 (pradziadkowie)
  ('jozef-kucharski', 'Józef', 'Kucharski', null, 'M', null, null, null, true, false,
     '{kucharski}', 'rodzina', null),
  ('marianna-kucharska', 'Marianna', 'Kucharska', null, 'K', null, null, null, true, false,
     '{kucharski}', 'rodzina', 'Nazwiska rodowego nie znamy.'),
  ('stanislaw-sikora', 'Stanisław', 'Sikora', null, 'M', null, null, null, true, false,
     '{sikora}', 'rodzina', null),
  ('stanislawa-sikora', 'Stanisława', 'Sikora', null, 'K', null, null, null, true, false,
     '{sikora}', 'rodzina', 'Nazwiska rodowego nie znamy.'),
  ('jerzy-szlezyngier', 'Jerzy', 'Szlezyngier', null, 'M', null, null, 'garbatka', false, false,
     '{szlezyngier}', 'rodzina', 'W drzewo.txt: „Daty nie znam – Garbatka (?)”.'),
  ('stanislawa-szlezyngier-1925', 'Stanisława', 'Szlezyngier', 'Cielniak', 'K', '1925-05-15', 1925, 'wierzbica', true, false,
     '{szlezyngier}', 'rodzina', 'Akt urodzenia z 1925 r. ma już ponad 100 lat: powinien być w parafii Wierzbica lub w archiwum.'),
  ('hieronim-tukalski-nielubowicz', 'Hieronim', 'Tukalski-Nielubowicz', null, 'M', null, null, null, true, false,
     '{tukalski}', 'rodzina', 'W drzewo.txt zapisany jako „Hieromin” (literówka potwierdzona).'),
  ('maria-tukalska-nielubowicz', 'Maria', 'Tukalska-Nielubowicz', 'Milewska', 'K', null, null, null, true, false,
     '{tukalski}', 'rodzina', 'Z domu Milewska (drzewo.txt po aktualizacji 29.12.2026); rodzice: Stefan Milewski i Jadwiga z d. Firniss.'),

  -- pokolenie 5 (prapradziadkowie)
  ('karol-szlezyngier', 'Karol', 'Szlezyngier', null, 'M', null, null, null, true, false,
     '{szlezyngier}', 'rodzina', null),
  ('jozefa-szlezyngier', 'Józefa', 'Szlezyngier', 'Budzyńska', 'K', null, null, null, true, false,
     '{szlezyngier}', 'rodzina', null),
  ('jan-cielniak', 'N.N.', 'Cielniak', null, 'M', null, null, null, true, false,
     '{szlezyngier}', 'rodzina', 'Ojciec Stanisławy (ur. 1925), pierwszy mąż Stanisławy z d. Klimer. Rodzina nie znała imienia; id nadane po znalezieniu aktu ślubu (porcja 04).'),
  ('stanislawa-klimer', 'Stanisława', 'Cielniak', 'Klimer', 'K', null, null, null, true, false,
     '{szlezyngier}', 'rodzina', 'Dwa małżeństwa: najpierw Cielniak, potem Duralski. Po drugim ślubie zapewne Duralska.'),
  ('nn-duralski', 'N.N.', 'Duralski', null, 'M', null, null, null, true, false,
     '{szlezyngier}', 'rodzina', 'Drugi mąż Stanisławy z d. Klimer. Nie jest naszym przodkiem.'),
  ('stefan-milewski', 'Stefan', 'Milewski', null, 'M', null, null, null, true, false,
     '{tukalski}', 'rodzina', 'Ojciec Marii Tukalskiej-Nielubowicz. Zmarł w Radomiu (w drzewo.txt „zmarła” – literówka). Dat nie znamy.'),
  ('jadwiga-milewska', 'Jadwiga', 'Milewska', 'Firniss', 'K', null, null, null, true, false,
     '{tukalski}', 'rodzina', 'Matka Marii Tukalskiej-Nielubowicz. W drzewo.txt „Jadwiga Firniss”: przyjmujemy, że to nazwisko panieńskie (mąż Milewski). Zmarła w Radomiu, dat nie znamy.');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie)
select d, r, 'rodzina', 'Wg drzewo.txt.'
from (values
  ('grzegorz-kucharski-1999', 'rafal-kucharski-1969'),
  ('grzegorz-kucharski-1999', 'monika-kucharska-1970'),
  ('krzysztof-kucharski-1991', 'rafal-kucharski-1969'),
  ('krzysztof-kucharski-1991', 'monika-kucharska-1970'),
  ('rafal-kucharski-1969', 'ryszard-kucharski-1942'),
  ('rafal-kucharski-1969', 'halina-kucharska-1944'),
  ('monika-kucharska-1970', 'seweryn-tukalski-nielubowicz-1946'),
  ('monika-kucharska-1970', 'lidia-tukalska-nielubowicz-1947'),
  ('ewa-tukalska-nielubowicz-1976', 'seweryn-tukalski-nielubowicz-1946'),
  ('ewa-tukalska-nielubowicz-1976', 'lidia-tukalska-nielubowicz-1947'),
  ('ryszard-kucharski-1942', 'jozef-kucharski'),
  ('ryszard-kucharski-1942', 'marianna-kucharska'),
  ('halina-kucharska-1944', 'stanislaw-sikora'),
  ('halina-kucharska-1944', 'stanislawa-sikora'),
  ('lidia-tukalska-nielubowicz-1947', 'jerzy-szlezyngier'),
  ('lidia-tukalska-nielubowicz-1947', 'stanislawa-szlezyngier-1925'),
  ('seweryn-tukalski-nielubowicz-1946', 'hieronim-tukalski-nielubowicz'),
  ('seweryn-tukalski-nielubowicz-1946', 'maria-tukalska-nielubowicz'),
  ('jerzy-szlezyngier', 'karol-szlezyngier'),
  ('jerzy-szlezyngier', 'jozefa-szlezyngier'),
  ('stanislawa-szlezyngier-1925', 'jan-cielniak'),
  ('stanislawa-szlezyngier-1925', 'stanislawa-klimer'),
  ('maria-tukalska-nielubowicz', 'stefan-milewski'),
  ('maria-tukalska-nielubowicz', 'jadwiga-milewska')
) v(d, r);

insert into malzenstwo (a, b, kolejnosc_b, pewnosc, uwagi) values
  ('rafal-kucharski-1969', 'monika-kucharska-1970', null, 'rodzina', null),
  ('ryszard-kucharski-1942', 'halina-kucharska-1944', null, 'rodzina', null),
  ('seweryn-tukalski-nielubowicz-1946', 'lidia-tukalska-nielubowicz-1947', null, 'rodzina', null),
  ('jozef-kucharski', 'marianna-kucharska', null, 'rodzina', null),
  ('stanislaw-sikora', 'stanislawa-sikora', null, 'rodzina', null),
  ('jerzy-szlezyngier', 'stanislawa-szlezyngier-1925', null, 'rodzina', null),
  ('hieronim-tukalski-nielubowicz', 'maria-tukalska-nielubowicz', null, 'rodzina', null),
  ('karol-szlezyngier', 'jozefa-szlezyngier', null, 'rodzina', null),
  ('jan-cielniak', 'stanislawa-klimer', 1, 'rodzina', 'Ślub zapewne przed 1925 r. (urodzenie córki).'),
  ('nn-duralski', 'stanislawa-klimer', 2, 'rodzina', null),
  ('stefan-milewski', 'jadwiga-milewska', null, 'rodzina', null);

insert into dokument (klucz, rodzaj, tytul, rok, jezyk, tresc, pobrano, tryb_pozyskania, uwagi) values
  ('rodzina:drzewo.txt:2026-12-29', 'relacja rodzinna',
   'Spisane z pamięci rodziny (drzewo.txt)', 2026, 'polski',
   '{"plik":"drzewo.txt","spisal":"Grzegorz Kucharski"}', '2026-12-29 10:29+01', 'rodzina',
   'Pierwszy spis: imiona, daty i miejsca urodzenia czterech pokoleń.'),
  ('rodzina:rozmowa:2026-12-29', 'relacja rodzinna',
   'Odpowiedzi w rozmowie: kto żyje, poprawki literówek', 2026, 'polski',
   '{"zyja":["Halina","Lidia","Seweryn"],"poprawki":{"Hieromin":"Hieronim","Serweryn":"Seweryn"}}',
   '2026-12-29 11:35+01', 'rodzina',
   'Spośród dziadków i pradziadków żyją tylko Halina, Lidia i Seweryn.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, o.id, 'wymieniony', 'rodzina', 'Osoba i jej dane spisane z pamięci rodziny.'
from osoba o join dokument d on d.klucz = 'rodzina:drzewo.txt:2026-12-29';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, 'rodzina', v.uz
from (values
  ('halina-kucharska-1944', 'żyjąca', 'Potwierdzone w rozmowie.'),
  ('lidia-tukalska-nielubowicz-1947', 'żyjąca', 'Potwierdzone w rozmowie.'),
  ('seweryn-tukalski-nielubowicz-1946', 'żyjący', 'Potwierdzone w rozmowie.'),
  ('ryszard-kucharski-1942', 'zmarły', 'Nie ma go wśród żyjących dziadków.'),
  ('hieronim-tukalski-nielubowicz', 'wymieniony', 'Poprawka imienia: Hieronim, nie Hieromin.')
) v(osoba, rola, uz)
join dokument d on d.klucz = 'rodzina:rozmowa:2026-12-29';

-- Aktualizacja drzewo.txt tego samego dnia: nazwiska Milewskich i miejsce zgonu.
update osoba set zg_miejsce = 'radom' where id in ('stefan-milewski', 'jadwiga-milewska');

insert into dokument (klucz, rodzaj, tytul, rok, jezyk, tresc, pobrano, tryb_pozyskania, uwagi) values
  ('rodzina:drzewo.txt:2026-12-29:aktualizacja', 'relacja rodzinna',
   'Uzupełnienie drzewo.txt: rodzina Marii Tukalskiej-Nielubowicz', 2026, 'polski',
   '{"plik":"drzewo.txt","zmiany":["Maria z domu Milewskich","Jadwiga Firniss zmarła w Radomiu","Stefan Milewski zmarł w Radomiu"]}',
   '2026-12-29 12:50+01', 'rodzina', 'Dopisane przez Grzegorza w trakcie fazy 2.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, 'rodzina', v.uz
from (values
  ('maria-tukalska-nielubowicz', 'wymieniony', 'Nazwisko rodowe: Milewska.'),
  ('stefan-milewski', 'zmarły', 'Nazwisko Milewski; zmarł w Radomiu.'),
  ('jadwiga-milewska', 'zmarły', 'Jadwiga z d. Firniss; zmarła w Radomiu.')
) v(osoba, rola, uz)
join dokument d on d.klucz = 'rodzina:drzewo.txt:2026-12-29:aktualizacja';

-- Zagadki do rozwiązania. Priorytet 1 = to otwiera dalsze pokolenia.
insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet) values
  ('stanislawa-szlezyngier-1925', 'Jak miał na imię ojciec Stanisławy (ur. 15.05.1925 w Wierzbicy)?',
   'Akt urodzenia 1925, parafia Wierzbica: Geneteka, skany w archiwum (prawdopodobnie AP Radom) albo kancelaria parafii.', 1),
  ('stanislawa-klimer', 'Kiedy i gdzie Cielniak ożenił się ze Stanisławą Klimer?',
   'Śluby w parafii Wierzbica i okolicznych ok. 1910–1925; wyszukiwanie pary nazwisk Cielniak + Klimer.', 1),
  ('stanislawa-klimer', 'Kim byli rodzice Stanisławy z d. Klimer?',
   'Akt jej ślubu z Cielniakiem lub z Duralskim; Klimer to rzadkie nazwisko, więc dobry trop.', 2),
  ('jerzy-szlezyngier', 'Kiedy i gdzie urodził się Jerzy Szlezyngier? Czy w Garbatce?',
   'Urodzenia ok. 1915–1928 w parafii Garbatka i parafiach, z których ją wydzielono. Warianty: Schlesinger, Szlezynger, Szlesinger.', 1),
  ('karol-szlezyngier', 'Kiedy i gdzie Karol Szlezyngier ożenił się z Józefą Budzyńską? Jakiego byli wyznania?',
   'Śluby ok. 1900–1925, para nazwisk Szlezyngier + Budzyńska; sprawdzić także parafie ewangelickie (Radom, Kozienice).', 1),
  ('lidia-tukalska-nielubowicz-1947', 'Kiedy i gdzie pobrali się Jerzy Szlezyngier i Stanisława Cielniak? Dlaczego Lidia urodziła się we Wrocławiu?',
   'Zapytać Lidię. Ślub ok. 1945–1947: akt ma już blisko 80 lat.', 2),
  ('hieronim-tukalski-nielubowicz', 'Kim byli rodzice Hieronima Tukalskiego-Nielubowicza?',
   'Zapytać Seweryna; akt ślubu Hieronima i Marii; herbarze (ród Tukalskich-Nielubowiczów); spisy przesiedleńców (PUR).', 1),
  ('seweryn-tukalski-nielubowicz-1946', 'Skąd Tukalscy-Nielubowiczowie przybyli do Koszalina przed 1946 rokiem?',
   'Zapytać Seweryna. Karty ewakuacyjne PUR w archiwum (Koszalin/Szczecin); prawdopodobnie Kresy Wschodnie.', 1),
  ('jadwiga-milewska', 'Kiedy zmarli Stefan Milewski i Jadwiga z d. Firniss? Skąd pochodziła rodzina Firniss?',
   'Wyszukiwarki grobów cmentarzy w Radomiu; Firniss to rzadkie nazwisko, prawdopodobnie niemieckie: sprawdzić parafię ewangelicką w Radomiu (Geneteka).', 2),
  ('marianna-kucharska', 'Jakie nazwisko rodowe miała Marianna Kucharska? Kiedy urodzili się ona i Józef?',
   'Zapytać Halinę; odpis zupełny aktu urodzenia Ryszarda (1942) z USC Radom; nagrobek.', 1),
  ('stanislawa-sikora', 'Jakie nazwisko rodowe miała Stanisława Sikora? Skąd pochodzili Sikorowie?',
   'Zapytać Halinę (córka, żyje); odpis zupełny aktu urodzenia Haliny (1944).', 1),
  ('ryszard-kucharski-1942', 'Czy Ryszard urodził się w Radomiu? Kiedy zmarł i gdzie jest pochowany?',
   'Zapytać Halinę; wyszukiwarki grobów cmentarzy w Radomiu.', 2),
  ('nn-duralski', 'Jak miał na imię Duralski, drugi mąż Stanisławy z d. Klimer?',
   'Akt drugiego ślubu; przy okazji poda datę śmierci pierwszego męża (Cielniaka).', 3);
