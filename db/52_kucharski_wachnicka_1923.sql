-- Porcja 52 (30.12.2026): skan ślubu Józefa Jana Kucharskiego i Marianny Wachnickiej, Radom Opieki NMP 176/1923 (kandydat na rodziców Ryszarda).
insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:radom-opieki:1923:M:176', 'akt ślubu', 'Akt ślubu Józefa Jana Kucharskiego i Marianny Wachnickiej, Radom Opieki NMP 1923', 1923, '176', 'Radom Opieki NMP', 'Radom', 'polski',
   '{"data":"1923-12-26","pan_mlody":"Józef Jan Kucharski, kawaler, 23 l., syn Jana i Anieli z Idzikowskich, ur. Warszawa (par. św. Trójcy), mieszka Radom, ul. Wysoka (?) 50","panna_mloda":"Marjanna Wachnicka, panna, 24 l., córka Franciszka i Matyldy z Iwańskich, ur. we wsi Ostrówce/Okrutnice (?) par. Cerekiew (?), mieszka gmina Zakrzew (?) / Radom ul. Tokarska (?)","swiadkowie":["Feliks Pakosiński (?)","Władysław Oryż (?)"],"zapowiedzi":"11, 18, 25 XI 1923","skan":"FamilySearch 3:1:S3HY-DRVS-DGV, zdjęcie 424/436"}',
   'https://www.familysearch.org/ark:/61903/3:1:S3HY-DRVS-DGV', '2026-12-30 10:40+01', 'browser',
   'Kandydat na ślub rodziców Ryszarda – niepotwierdzony. Odczyt: badania/skany/1923-radom-opieki-M-176-kucharski-wachnicka.md.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('skan:radom-opieki:1923:M:176', 'jozef-kucharski', 'pan młody (kandydat)', 'niepewne', 'Józef Jan Kucharski, ur. ok. 1900 Warszawa, mieszkaniec Radomia – imię, miasto zgodne; 19 lat przed urodzeniem Ryszarda.'),
  ('skan:radom-opieki:1923:M:176', 'marianna-kucharska', 'panna młoda (kandydatka)', 'niepewne', 'Marianna Wachnicka, ur. ok. 1899 – w 1942 miałaby ok. 43 l.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 52: skan 176/1923 odczytany – Józef Jan (ur. ok. 1900 Warszawa, par. św. Trójcy; syn Jana i Anieli z Idzikowskich) × Marianna Wachnicka (ur. ok. 1899, par. Cerekiew ?; córka Franciszka i Matyldy z Iwańskich), ślub 26.12.1923. Słabszy kandydat niż para z Kominków (wiek Marianny w 1942 ok. 43).'
where id = 10;
