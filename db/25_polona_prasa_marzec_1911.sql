-- Porcja 25 (29.12.2026, 18:40–19:26): Polona – prasa warszawska z 8–20 III 1911 (nekrolog Stanisława Benedykta).
-- Dziennik: badania/polona/README.md. Szukanie w obiekcie („Tukalski”, w nr 68–69 KW też „Nielubowicz”).
-- Przejrzane bez trafień: Kurjer Warszawski nr 68–79 i dod. poranne 68–69, Kurjer Polski 68, Kurjer Poranny 69, Słowo 68–71 i 73.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('polona:4f154285-77e0-4d0d-859f-f01b0b03ee09:s2', 'wzmianka prasowa',
   'Kurjer Warszawski R. 91, nr 67 (8 III 1911), dodatek poranny, s. 2: „Nagły zgon”', 1911, null, null, 'Łuków', 'polski',
   '{"tekst":"Nagły zgon. Wczoraj, w pociągu pocztowym na odnodze brzeskiej od st. Łuków, zmarł nagle w wagonie 2-ej kl. obywatel ziemski z pow. pińskiego, ś. p. Stanisław Tukalski-Nielubowicz.","dzial":"Kronika"}',
   'https://polona.pl/item-view/4f154285-77e0-4d0d-859f-f01b0b03ee09?page=1', '2026-12-29 19:04+01', 'browser',
   'Odczyt z warstwy OCR (skan 2), poprawione oczywiste błędy OCR („Stunialaw”, „r.uków”, „obvwatel”). „Odnoga brzeska” = linia kolei nadwiślańskiej Łuków – Brześć.'),
  ('polona:5f0e2c73-7571-402a-b7e5-7b1d71454c75:s5', 'wzmianka prasowa',
   'Słowo (Warszawa) R. 30, nr 72 (13 III 1911), s. 5: „Lista zmarłych”', 1911, null, null, 'Pińsk', 'polski',
   '{"tekst":"W Pińsku Tukalski-Nielubowicz Stanisław, obywatel ziemski, l. 45.","dzial":"Lista zmarłych (układ według miejscowości: W Warszawie, W Kaliszu, …, W Pińsku, W Poznaniu)"}',
   'https://polona.pl/item-view/5f0e2c73-7571-402a-b7e5-7b1d71454c75?page=4', '2026-12-29 19:25+01', 'browser',
   'Odczyt z warstwy OCR (skan 5; „Nlelubowicz”, „1 45” = l. 45). Lista zmarłych powstawała z klepsydr; „W Pińsku” przy zgonie w Łukowie wskazuje raczej miejsce, skąd wydano klepsydrę (pogrzeb, dom rodziny), a nie miejsce śmierci.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('polona:4f154285-77e0-4d0d-859f-f01b0b03ee09:s2', 'stanislaw-tukalski-nielubowicz', 'zmarły', 'prawdopodobne',
   'Imię i nazwisko, data (7 III 1911) i stacja Łuków jak w Słowie 67/1911; „obywatel ziemski z pow. pińskiego” zgodne z Mutwicą.'),
  ('polona:5f0e2c73-7571-402a-b7e5-7b1d71454c75:s5', 'stanislaw-tukalski-nielubowicz', 'zmarły', 'prawdopodobne',
   'Imię i nazwisko, „obywatel ziemski”, wiek 45 (Słowo 67: 46) i data numeru tuż po zgonie; Pińsk zgodny z drzewo.txt (pochowany w Pińsku).')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update osoba set uwagi = uwagi
  || ' Kurjer Warszawski 67/1911, dod. poranny, s. 2: zmarł nagle „w pociągu pocztowym na odnodze brzeskiej od st. Łuków … w wagonie 2-ej kl.”, „obywatel ziemski z pow. pińskiego”. '
  || 'Słowo 72/1911 (13 III), „Lista zmarłych”: „W Pińsku Tukalski-Nielubowicz Stanisław, obywatel ziemski, l. 45” – klepsydra wyszła zapewne z Pińska, co wspiera pogrzeb w Pińsku (drzewo.txt). Wiek 45–46, więc ur. ok. 1864–1865. '
  || 'Płatnego nekrologu z miejscem i datą pogrzebu w Kurjerze Warszawskim 68–79 i Słowie 68–73 nie znaleziono (wyszukiwanie OCR).'
where id = 'stanislaw-tukalski-nielubowicz';

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026: prasa z 8–20 III 1911 bez nekrologu z miejscem pogrzebu; Słowo 72/1911 wpisuje zgon „W Pińsku” (lista z klepsydr), więc najpierw parafia rzymskokatolicka w Pińsku 1911 (pochówek i zapewne akt zgonu).'
where id = 49;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (Polona, wycinki wyszukiwarki, nieotwarte): Kraj 24/1905 s. 23 – Kazimierz T.-N., „właściciel dóbr Niańkiewicze w Pińskiem”, z panną Edytą Ratyńską (zaręczyny lub ślub 1905); '
  || 'Obwieszczenia Publiczne 12/1925 s. 5 i Gazeta Sądowa 7/1925 s. 15 – Aleksandra Korol nabyła od Antoniego T.-N. majątek ok. 2240 dzies. w pow. pińskim (inny Antoni niż pułkownik z XVIII w.; Antoni T.-N. pisał też o języku – Książka 11/1903, Przewodnik Bibliograficzny 11/1903); '
  || 'Warszawianka 113/1927 s. 11 – „Tukalski-Nielubowicz Władysław” na liście licytacji Wileńskiego Banku Ziemskiego (Wiesznia), obok Mutwicy.'
where id = 48;
