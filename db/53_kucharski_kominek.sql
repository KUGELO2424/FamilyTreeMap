-- Porcja 53 (30.12.2026): szukanie ślubu Józefa Kucharskiego i Marianny Kominek; kandydatka Maryanna Kominek ur. 1916 Tomaszów (Radom św. Jan 1328/1916).
insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('geneteka:radom-fara:1916:U:1328', 'indeks: akt urodzenia', 'Indeks urodzenia Maryanny Kuminek (Kominek), Radom św. Jan 1916', 1916, '1328', 'Radom św. Jan Chrzciciel', 'Tomaszów', 'polski',
   '{"dziecko":"Maryanna Kuminek","ojciec":"Jan","matka":"Maryanna Zamolska","miejscowosc":"Tomaszów","rodzenstwo":["Weronika 1126/1914","Helena 353/1920"]}',
   'https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=B&w=07mz&rid=B&search_lastname=Kominek&search_name=Marianna&from_date=1895&to_date=1922', '2026-12-30 10:57+01', 'browser',
   'Kandydatka na Mariannę z Kominków, matkę Ryszarda – zgodność imienia, nazwiska, okolicy i wieku; niepotwierdzona. Notatka: badania/notatki/kucharski-kominek-slub.md.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('geneteka:radom-fara:1916:U:1328', 'marianna-kucharska', 'dziecko (kandydatka)', 'niepewne', 'Jedyna Marianna Kominek z okolic Radomu w wieku pasującym do urodzenia dzieci w 1939–1942; brak aktu ślubu łączącego ją z Józefem Kucharskim.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 53: Geneteka ma śluby Opieki NMP tylko do 1935; FamilySearch śluby Radomia do 1934; duplikatów Opieki NMP 1936–41 nie znaleziono w AP Radom (58/152–204). Kandydatka: Maryanna Kominek ur. 1916 Tomaszów (Radom św. Jan 1328/1916), córka Jana i Marianny Zamolskiej. Do przejrzenia: skorowidze ślubów fary 1936, 1937, 1939, 1940; pytanie do Haliny.'
where id = 10;
