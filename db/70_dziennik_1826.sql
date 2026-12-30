-- Porcja 70 (30.12.2026): zakończenie pracy Mateusza w „Dzienniku Warszawskim” 1826 t. III s. 73 (Polona, domena publiczna).
-- Spis ogólny tomów I–IV (t. IV nr 13, czerwiec 1826) podaje komplet: „Nielubowicz Mateusz – O woynie szwedzkiey w Polszcze
-- za Augusta II. przez Karola XII. prowadzoney T. II. 218, 296. i T. III. 73.” – praca ukazała się w trzech częściach.
-- Orgelbrand, Encyklopedyja powszechna (1859–1868) t. XIX: brak skanu w Polonie, na Commons (tylko t. 1–7) i w wynikach dLibra.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:dziennik-warszawski:1826:t3-4', 'druk',
   'Dziennik Warszawski 1826, t. III s. 73 (ciąg dalszy pracy Mateusza) i spis ogólny tomów I–IV',
   1826, null, null, 'Warszawa', 'polski',
   '{"czasopismo":"Dziennik Warszawski",
     "t3":{"polona":"3b427fce-de94-43cb-8748-e71f02129f60","numer":"nr 10 (marzec 1826) + spis rzeczy t. III","skan_idx":113,"spis":"O woynie szwedzkiey za Augusta II przez Karola XII w Polszcze prowadzoney, rękopism Mateusza Nielubowicza (ciąg dalszy) str. 73"},
     "t4":{"polona":"db4aae2d-36aa-400f-8054-e25d816a9fbb","numer":"nr 13 (czerwiec 1826) + spis rzeczy ogólny t. I–IV","skan_idx":133,"spis":"Nielubowicz Mateusz – O woynie szwedzkiey w Polszcze za Augusta II. przez Karola XII. prowadzoney T. II. 218, 296. i T. III. 73."}}',
   'https://polona.pl/item-view/db4aae2d-36aa-400f-8054-e25d816a9fbb',
   array['polona_1826_db4aae2d_spis_ogolny.jpg','polona_1826_3b427fce_spis_t3.jpg'],
   '2026-12-30 17:04+01', 'browser',
   'Oba spisy sprawdzone na skanach. Samej strony 73 t. III nie oglądano. W spisie autorów Mateusz figuruje jako „Nielubowicz Mateusz” – bez przydomka Tukalski.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, 'mateusz-tukalski-nielubowicz', 'autor', 'prawdopodobne'::pewnosc,
  'Spis ogólny t. I–IV wymienia trzy części pracy „Nielubowicz Mateusz” (t. II s. 218, 296; t. III s. 73) – ta sama praca co w 1825 r., przypisywana Mateuszowi przez notatki rodziny i biogram Sobieszczańskiego.'
from dokument d where d.klucz = 'polona:dziennik-warszawski:1826:t3-4';

update pytanie set
  wynik = 'Praca w trzech częściach: Dziennik Warszawski 1825 t. II s. 218 (listopad) i s. 296 (grudzień), 1826 t. III s. 73 (styczeń–marzec) – potwierdza spis ogólny tomów I–IV (czerwiec 1826). Skany spisów i strony tytułowej w serwisie.'
where id = 63;

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (65, 'mateusz-tukalski-nielubowicz', 'Co mówi biogram Mateusza w Encyklopedyi powszechnej Orgelbranda (t. XIX, s. 361, autor prawdopodobnie Sobieszczański)?',
   'Skanu t. XIX nie ma w Polonie ani na Wikimedia Commons (tylko t. 1–7). Sprawdzić egzemplarz papierowy (BN, BUW, biblioteki wojewódzkie) albo inne biblioteki cyfrowe (FBC, Google Books). Porównać daty urodzenia i śmierci z aktami pińskimi (chrzest 1745, zm. 1797).', 3, 'otwarte');
