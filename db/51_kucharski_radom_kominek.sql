-- Porcja 51 (30.12.2026): Kucharscy w Radomiu – śluby fary 1938 i 1941 (skorowidze, negatywne), kandydat: Józef × Marianna Kominek (zgon dziecka 1940).
insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('geneteka:radom-opieki:1940:Z:16', 'indeks zgonu', 'Geneteka: zgon Józefa Kucharskiego, Radom Opieki NMP 1940', 1940, '16', 'Radom Opieki NMP', 'Kiedrzyn', 'polski',
   '{"zmarly":"Józef Kucharski","ojciec":"Józef","matka":"Marianna Kominek","miejscowosc":"Kiedrzyn","data_zgonu":"1940-01-11","skan":"FamilySearch 3:1:S3HT-DRRS-7F7 – zastrzeżony"}',
   'https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=D&w=07mz&rid=D&search_lastname=Kucharski&search_lastname2=Kominek&from_date=1890&to_date=1980',
   '2026-12-30 10:18+01', 'browser',
   'Kandydat: dziecko pary Józef Kucharski × Marianna Kominek z Radomia-Kiedrzyna. Skan w FamilySearch niedostępny online. Wiek zmarłego nieznany. Notatka: badania/notatki/kucharski-radom-1938-1941.md.'),
  ('skan:radom-fara:1938:M:skorowidz', 'skorowidz ślubów', 'Skorowidz ślubów fary św. Jana w Radomiu 1938 – litera K', 1938, null, 'Radom św. Jan Chrzciciel', 'Radom', 'polski',
   '{"jednostka":"58/156/0/1/172","skany":"176–177","kucharski":["Jan × Zofia Nowak, akt 144"]}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/38108152', '2026-12-30 10:12+01', 'browser',
   'Wynik negatywny: brak ślubu Józefa Kucharskiego.'),
  ('skan:radom-fara:1941:M:skorowidz', 'skorowidz ślubów', 'Skorowidz ślubów fary św. Jana w Radomiu 1941 – litera K', 1941, null, 'Radom św. Jan Chrzciciel', 'Radom', 'polski',
   '{"jednostka":"58/156/0/1/180","skany":"159","kucharski":[],"podobne":["Kucharczyk Edward × Marianna Sobień, akt 73"]}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/39842702', '2026-12-30 10:14+01', 'browser',
   'Wynik negatywny: brak Kucharskich.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('geneteka:radom-opieki:1940:Z:16', 'jozef-kucharski', 'ojciec zmarłego (kandydat)', 'niepewne', 'Józef Kucharski z Radomia-Kiedrzyna, żona Marianna z Kominków, dziecko zm. 1940 – imiona, miasto i czas zgodne; tożsamość niepotwierdzona.'),
  ('geneteka:radom-opieki:1940:Z:16', 'marianna-kucharska', 'matka zmarłego (kandydatka)', 'niepewne', 'Marianna z Kominków – hipoteza nazwiska rodowego.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update osoba set uwagi = coalesce(uwagi || ' ', '') || 'Porcja 51: kandydatki – Marianna Wachnicka (ślub z Józefem Janem Kucharskim, Radom Opieki NMP 176/1923) albo Marianna z Kominków, Radom-Kiedrzyn (zgon syna Józefa 11.01.1940, Opieki NMP 16/1940). Niepotwierdzone.'
where id = 'marianna-kucharska';
update osoba set uwagi = coalesce(uwagi || ' ', '') || 'Porcja 51: kandydaci – Józef Jan (syn Jana i Anieli Idzikowskiej) × Marianna Wachnicka, Opieki NMP 176/1923; mąż Marianny Kominek, Kiedrzyn, 1940. Fara 14/1922 (× Marianna Gałecka) odpada – Józef żenił się ponownie 1926.'
where id = 'jozef-kucharski';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' 30.12.2026 (porcja 51): fara radomska 1920–1941 bez ślubu Józefa z Marianną (Geneteka + skorowidze 1938, 1941). Kandydatki: Marianna Wachnicka (ślub z Józefem Janem, Opieki NMP 176/1923) oraz Marianna z Kominków (Radom-Kiedrzyn; zgon syna Józefa 11.01.1940, Opieki NMP 16/1940; skan FS zastrzeżony) – zapytać Halinę o nazwisko „Kominek” i Kiedrzyn. Nieprzejrzane: Opieki NMP 1936–41, NSJ 1935–41. Starsze pary w Radomiu: Józef × Marianna Szewczyk (córki ślub 1929–30), Józef × Marianna Świtek (córki ślub 1932–33).'
where id = 10;
