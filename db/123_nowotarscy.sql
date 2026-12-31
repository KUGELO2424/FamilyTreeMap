-- Porcja 123 (31.12.2026): nowa gałąź – Nowotarscy i Cieślikowie (rodzina Jacka Nowotarskiego, drugiego męża Moniki).
-- Wszystko od Grzegorza (pewność 'rodzina'). Żyjących (Jacek, Zofia, Stanisław ur. 1945, Monika) nie szukamy w serwisach.

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, uwagi) values
  ('wrzos', 'Wrzos', 'wieś', 'Przytyk', 'radomski', 'mazowieckie',
   'Wieś w gminie Przytyk na zachód od Radomia. Groby Stanisława i Marianny Cieślików.');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne,
                   zg_data, zg_rok, zg_miejsce, zyje, rod, pewnosc, uwagi) values
  ('jacek-nowotarski-1967', 'Jacek', 'Nowotarski', null, 'M', '1967-05-18', 1967, false, 'radom', true,
   null, null, null, true, '{nowotarski}', 'rodzina', 'Drugi mąż Moniki. Żyje.'),
  ('stanislaw-nowotarski-1945', 'Stanisław', 'Nowotarski', null, 'M', '1945-09-10', 1945, false, 'radom', true,
   null, null, null, true, '{nowotarski}', 'rodzina', 'Ojciec Jacka. Żyje (wg rodziny nie podano daty śmierci).'),
  ('zofia-nowotarska-1947', 'Zofia', 'Nowotarska', 'Cieślik', 'K', '1947-06-21', 1947, false, null, false,
   null, null, null, true, '{nowotarski}', 'rodzina', 'Matka Jacka. Żyje. Miejsce urodzenia przekazane jako „Wir” – do wyjaśnienia (może skrót, np. Wrzos, gdzie pochowani są jej rodzice).'),
  ('tadeusz-nowotarski-1913', 'Tadeusz', 'Nowotarski', null, 'M', '1913-11-12', 1913, false, null, false,
   '1991-12-28', 1991, 'radom', false, '{nowotarski}', 'rodzina', 'Dziadek Jacka. Pochowany w Radomiu na Firleju. Rodzina podała „żył 82 lata”, ale z dat wychodzi 78 – wiek mógł się pomylić ze Stanisławą (81).'),
  ('stanislawa-nowotarska-1913', 'Stanisława', 'Nowotarska', null, 'K', '1913-08-24', 1913, false, null, false,
   '1995-03-23', 1995, 'radom', false, '{nowotarski}', 'rodzina', 'Babcia Jacka. Pochowana w Radomiu na Firleju. Rodzina podała „żyła 78 lat”, z dat wychodzi 81. Nazwiska panieńskiego nie znamy.'),
  ('stanislaw-cieslik-1921', 'Stanisław', 'Cieślik', null, 'M', null, 1921, false, null, false,
   '2009-04-09', 2009, null, false, '{nowotarski}', 'rodzina', 'Ojciec Zofii. Pochowany we Wrzosie.'),
  ('marianna-cieslik-1926', 'Marianna', 'Cieślik', 'Malik', 'K', null, 1926, false, null, false,
   '2010-08-24', 2010, null, false, '{nowotarski}', 'rodzina', 'Matka Zofii. Pochowana we Wrzosie. W rodzinie nazwisko Malik, w dokumentach chyba Molik.'),
  ('jan-malik', 'Jan', 'Malik', null, 'M', null, null, false, null, false,
   null, null, null, false, '{nowotarski}', 'rodzina', 'Ojciec Marianny Cieślik. W rodzinie Malik, w dokumentach chyba Molik.'),
  ('ewa-malik', 'Ewa', 'Malik', null, 'K', null, null, false, null, false,
   null, null, null, false, '{nowotarski}', 'rodzina', 'Matka Marianny Cieślik. Nazwiska panieńskiego nie znamy.');

update osoba set nazwisko = 'Nowotarska',
  uwagi = uwagi || ' 31.12.2026: po drugim ślubie z Jackiem Nowotarskim nosi nazwisko Nowotarska (wcześniej Kucharska).'
where id = 'monika-kucharska-1970';

update malzenstwo set kolejnosc_b = 1 where a = 'rafal-kucharski-1969' and b = 'monika-kucharska-1970';

insert into malzenstwo (a, b, kolejnosc_b, pewnosc, uwagi) values
  ('jacek-nowotarski-1967', 'monika-kucharska-1970', 2, 'rodzina', 'Drugie małżeństwo Moniki.'),
  ('stanislaw-nowotarski-1945', 'zofia-nowotarska-1947', null, 'rodzina', null),
  ('tadeusz-nowotarski-1913', 'stanislawa-nowotarska-1913', null, 'rodzina', null),
  ('stanislaw-cieslik-1921', 'marianna-cieslik-1926', null, 'rodzina', null),
  ('jan-malik', 'ewa-malik', null, 'rodzina', null);

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie)
select d, r, 'rodzina', 'Wg Grzegorza (31.12.2026).' from (values
  ('jacek-nowotarski-1967', 'stanislaw-nowotarski-1945'),
  ('jacek-nowotarski-1967', 'zofia-nowotarska-1947'),
  ('stanislaw-nowotarski-1945', 'tadeusz-nowotarski-1913'),
  ('stanislaw-nowotarski-1945', 'stanislawa-nowotarska-1913'),
  ('zofia-nowotarska-1947', 'stanislaw-cieslik-1921'),
  ('zofia-nowotarska-1947', 'marianna-cieslik-1926'),
  ('marianna-cieslik-1926', 'jan-malik'),
  ('marianna-cieslik-1926', 'ewa-malik')
) v(d, r);

insert into dokument (klucz, rodzaj, tytul, rok, jezyk, tresc, pobrano, tryb_pozyskania, uwagi) values
  ('rodzina:nowotarscy:2026-12-31', 'relacja rodzinna',
   'Rodzina Jacka Nowotarskiego – spisane od Grzegorza', 2026, 'polski',
   '{"wpisy":["Jacek Nowotarski ur. 18.05.1967 Radom – drugi mąż Moniki, która nosi teraz nazwisko Nowotarska","Zofia Nowotarska ur. 21.06.1947 „Wir”","Stanisław Nowotarski ur. 10.09.1945 Radom","Stanisław Cieślik ur. 1921, zm. 9.04.2009, pochowany Wrzos","Marianna Cieślik z d. Malik (Molik) ur. 1926, zm. 24.08.2010, pochowana Wrzos","Rodzice Marianny: Ewa i Jan Malik (w dokumentach chyba Molik)","Stanisława Nowotarska 24.08.1913 – 23.03.1995, Firlej (Radom), „żyła 78 lat”","Tadeusz Nowotarski 12.11.1913 – 28.12.1991, Firlej (Radom), „żył 82 lata”"],"przekazal":"Grzegorz Kucharski"}',
   '2026-12-31 12:00+01', 'rodzina',
   'Przekazane w rozmowie 31.12.2026. Podany wiek zmarłych Nowotarskich nie zgadza się z datami (z dat: Tadeusz 78, Stanisława 81).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, 'rodzina'::pewnosc, x.uz from dokument d join (values
  ('jacek-nowotarski-1967', 'wymieniony', 'ur. 18.05.1967 w Radomiu; drugi mąż Moniki.'),
  ('monika-kucharska-1970', 'wymieniony', 'Nosi teraz nazwisko Nowotarska.'),
  ('stanislaw-nowotarski-1945', 'wymieniony', 'ur. 10.09.1945 w Radomiu.'),
  ('zofia-nowotarska-1947', 'wymieniony', 'ur. 21.06.1947 („Wir”), z d. Cieślik.'),
  ('tadeusz-nowotarski-1913', 'wymieniony', '12.11.1913 – 28.12.1991, pochowany Radom-Firlej.'),
  ('stanislawa-nowotarska-1913', 'wymieniony', '24.08.1913 – 23.03.1995, pochowana Radom-Firlej.'),
  ('stanislaw-cieslik-1921', 'wymieniony', 'ur. 1921, zm. 9.04.2009, pochowany we Wrzosie.'),
  ('marianna-cieslik-1926', 'wymieniony', 'ur. 1926, zm. 24.08.2010, pochowana we Wrzosie; z d. Malik/Molik.'),
  ('jan-malik', 'wymieniony', 'Ojciec Marianny.'),
  ('ewa-malik', 'wymieniony', 'Matka Marianny.')
) as x(osoba, rola, uz) on d.klucz = 'rodzina:nowotarscy:2026-12-31';

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
(87, 'tadeusz-nowotarski-1913',
 'Gdzie urodził się Tadeusz Nowotarski (12.11.1913) i kim byli jego rodzice? Skąd pochodzą radomscy Nowotarscy?',
 'Geneteka (urodzenia 1913, Radom i okolice); akt zgonu 1991 w USC Radom (adnotacje); akt ślubu z Stanisławą (ok. 1935–1945).',
 1, 'otwarte'),
(88, 'stanislawa-nowotarska-1913',
 'Jakie było nazwisko panieńskie Stanisławy Nowotarskiej (24.08.1913 – 23.03.1995)?',
 'Akt ślubu z Tadeuszem Nowotarskim (ok. 1935–1945, Radom?) – Geneteka, metryki parafii radomskich; akt urodzenia syna Stanisława (10.09.1945, Radom).',
 2, 'otwarte'),
(89, 'marianna-cieslik-1926',
 'Czy Marianna Cieślik (ur. 1926) to z domu Malik, czy Molik? Gdzie się urodziła?',
 'Urodzenia 1926 w parafiach koło Wrzosu (Przytyk, Wrzos) – Geneteka; akt ślubu z Stanisławem Cieślikiem.',
 3, 'otwarte');
