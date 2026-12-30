-- Porcja 69 (30.12.2026): praca Mateusza w „Dzienniku Warszawskim” 1825 (Polona, domena publiczna, 2 strony w serwisie)
-- oraz rękopisy Hieronima w Ossolineum (rekopisy.ossolineum.pl) i w Bibliotece Kórnickiej (platforma.bk.pan.pl).
-- Kalendarzyk polityczny 1792 (Polona eb9b022b, bez warstwy tekstowej): przejrzane strony L6–L7 (woj. brzeskie lit., pow. piński) –
-- Tukalskich-Nielubowiczów wśród urzędników ziemskich pińskich nie ma; działu komisji skarbowych nie przeglądano.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:dziennik-warszawski:1825:t2', 'druk',
   'Dziennik Warszawski 1825, t. II, nr 6 (listopad) s. 218 i nr 7 (grudzień) s. 296 – „O woynie szwedzkiey w Polszcze za Augusta II, rękopism Mateusza Nielubowicza”',
   1825, null, null, 'Warszawa', 'polski',
   '{"czasopismo":"Dziennik Warszawski","tom":"1825 t. II",
     "nr6":{"polona":"e22322a4-5e79-4957-ab6d-566a2a433ef4","strona":218,"skan_idx":89,"tytul":"O WOYNIE SZWEDZKIEY W POLSZCZE ZA AUGUSTA II. rękopism MATEUSZA NIELUBOWICZA"},
     "nr7":{"polona":"04cd4fb8-57ae-44a1-95ee-121779d80619","skan_idx":145,"spis":"O woynie szwedzkiey w Polszcze za Augusta II, rękopism Mateusza NIELUBOWICZA (ciąg dalszy) str. 296"},
     "kopie_BN":{"nr5":"56fd0460-ffeb-4453-9b0c-f70940fd9374","nr6":"d189eb64-515e-442e-9fff-81bd54e63c4c","nr7":"47a8a85c-ff18-4a4f-b68e-40d5e5fe8152"},
     "uwaga":"Na s. 218 autor pisze, że pracy nie będzie drukował ani pod nią podpisywał swojego imienia."}',
   'https://polona.pl/item-view/e22322a4-5e79-4957-ab6d-566a2a433ef4',
   array['polona_1825_e22322a4_s218.jpg','polona_1825_04cd4fb8_spis.jpg'],
   '2026-12-30 16:46+01', 'browser',
   'Strona tytułowa pracy (s. 218) i spis treści nr 7 sprawdzone na skanach. Druk pośmiertny (Mateusz zm. 1797). Kto przekazał rękopis redakcji – nie sprawdzono; notatki rodziny (AGAD 1/399/0/-/468) mówią o kontynuacji w 1826 r. – nie sprawdzono.'),
  ('ossolineum:rkp:tukalski-nielubowicz', 'rękopis',
   'Rękopisy Hieronima Tukalskiego-Nielubowicza w Ossolineum (Wrocław): „Pół wieku wspomnień” 1902–1960 (15444/II, 9 tomów), biografia Rodziewiczówny, listy, monografie',
   1966, null, null, 'Wrocław', 'polski',
   '{"inwentarzowe":[
       "14550/II „Od powstania styczniowego 1863 r. do powstania warszawskiego 1944 r. Biografia Marii Rodziewiczówny” (1958–1968, k. 252, Mf BN)",
       "14568/II i 14569/II listy Jadwigi Skirmunttówny do Hieronima i do Marii Tukalskiej 1941–1964 oraz kopie odpowiedzi Hieronima 1948–1964 (dot. głównie Rodziewiczówny)",
       "14570/II odpisy 49 listów Marii Rodziewiczówny 1879–1944, wstęp i komentarz Hieronima (1955–1965)",
       "15443/II „Wspomnienia żołnierza” na podstawie ustnych relacji Jana Zadruskiego (1972)",
       "15444/II „Hieronim Tukalski-Nielubowicz: Pół wieku wspomnień”. Lata 1902–1960. Pol., niem. 1941–1966. 9 woluminów (k. 267; 322; 123; 135; 268; 146; 169; 118; I, 365). Mf BN",
       "15820/II „Józef Haller (Monografia)” (1969)"],
     "akcesyjne":[
       "86/68 „Mateusz Tukalski-Nielubowicz. Rozprawa monograficzna”",
       "140/69 korespondencja Eryka Hallera i Hieronima 1968–1969",
       "125/71 „Zygmunt Bolesław Zieliński. Wielki żołnierz Legionów”",
       "21/74 biografia Rodziewiczówny, egzemplarz poprawiony"],
     "kornik":[
       "BK 11926 „Pół wieku wspomnień […]. Sylwetki” (1970, 127 k.; „część 4-ta, tom X”; m.in. Władysław T.-N., powstaniec 1863; Rada Opiekuńcza Miejska w Radomiu)",
       "BK 11928 „Moje psy – przyjaciele i konie”, gawęda (1973, 135 k.): dworek na Polesiu, Koszalin i Cieszyn k. Koszalina, Radom, Kozienice",
       "BK 13556 „Mateusz Tukalski-Nielubowicz” – wypisy ze źródeł (ok. 1970, 7 k.)",
       "BK 13631 Irena Hołyńska, „Wspomnienia. Dwory na Kresach” (1954) z dedykacją dla Hieronima (1971) i jego księgozbioru"]}',
   'https://rekopisy.ossolineum.pl/inventory-manuscripts?q=Tukalski', '{}',
   '2026-12-30 16:47+01', 'browser',
   'Opisy katalogowe (Ossolineum: inwentarz i rękopisy akcesyjne; Kórnik: platforma.bk.pan.pl). Rękopisów nie czytano; nie są zdigitalizowane (mikrofilmy w BN). Katalog BK podaje lata życia Hieronima 1902–1972, ale gawęda z 1973 r. i nagrobek (zm. 16.01.1975) przeczą rokowi 1972.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('polona:dziennik-warszawski:1825:t2', 'mateusz-tukalski-nielubowicz', 'autor', 'prawdopodobne',
   'Druk podpisany „rękopism Mateusza Nielubowicza”. Notatki rodziny (AGAD 1/399/0/-/468) i biogram Sobieszczańskiego przypisują tę pracę Mateuszowi, sekretarzowi sejmu 1784; innego piszącego Mateusza Nielubowicza w tym czasie nie znamy.'),
  ('ossolineum:rkp:tukalski-nielubowicz', 'hieronim-tukalski-nielubowicz', 'autor', 'pewne',
   'Pełne imię i nazwisko autora w opisach Ossolineum; „Pół wieku wspomnień” obejmuje lata 1902–1960 (Hieronim ur. 1902); gawęda BK 11928 wymienia Polesie, Radom i Kozienice – zgodnie z jego życiorysem.'),
  ('ossolineum:rkp:tukalski-nielubowicz', 'mateusz-tukalski-nielubowicz', 'wzmianka', 'pewne',
   'Ossolineum akc. 86/68: monografia Hieronima o Mateuszu; BK 13556: wypisy o Mateuszu, „sekretarzu skarbu litewskiego”.'),
  ('ossolineum:rkp:tukalski-nielubowicz', 'wladyslaw-tukalski-nielubowicz', 'wzmianka', 'prawdopodobne',
   'BK 11926 (Pół wieku wspomnień, cz. 4, t. X): „Władysław Tukalski-Nielubowicz, powstaniec 1863 r.” – dziadek Hieronima.'),
  ('ossolineum:rkp:tukalski-nielubowicz', 'maria-tukalska-nielubowicz', 'wzmianka', 'niepewne',
   'Ossolineum 14568/II–14569/II: listy Jadwigi Skirmunttówny „do Hieronima Tukalskiego-Nielubowicza i do Marii Tukalskiej” 1941–1964 – najpewniej jego żona Maria (ur. 1921), ale opis nie mówi tego wprost.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

insert into ciekawostka (osoba, temat, tytul, tresc, dokument, pewnosc)
select v.osoba, v.temat, v.tytul, v.tresc, d.id, v.pewnosc::pewnosc
from (values
  ('mateusz-tukalski-nielubowicz', 'Dokumenty', 'Tekst, który miał nie trafić do druku',
   'Mateusz napisał historię wojny szwedzkiej za Augusta II i zastrzegł na pierwszej stronie, że nie będzie jej drukował ani podpisywał swoim imieniem. '
   || 'Wydrukowano ją 28 lat po jego śmierci, w „Dzienniku Warszawskim” z listopada i grudnia 1825 r., pod tytułem „rękopism Mateusza Nielubowicza”.',
   'polona:dziennik-warszawski:1825:t2', 'prawdopodobne'),
  ('hieronim-tukalski-nielubowicz', 'Rodzina', 'Dziewięć tomów wspomnień',
   'Hieronim przez 25 lat (1941–1966) spisywał „Pół wieku wspomnień” o latach 1902–1960 – w Ossolineum leży dziewięć tomów, razem ok. 2000 kart. '
   || 'Napisał też biografię Marii Rodziewiczówny, monografie gen. Józefa Hallera i swojego przodka Mateusza, a w gawędzie o psach i koniach opisał dworek na Polesiu, Koszalin, Radom i Kozienice.',
   'ossolineum:rkp:tukalski-nielubowicz', 'pewne')
) v(osoba, temat, tytul, tresc, dok, pewnosc)
join dokument d on d.klucz = v.dok;

update pytanie set status = 'rozwiazane',
  wynik = 'Dziennik Warszawski 1825 t. II: nr 6 (listopad) s. 218 – początek, nr 7 (grudzień) s. 296 – ciąg dalszy (Polona e22322a4 i 04cd4fb8; skany w serwisie). Kontynuacja w 1826 r. niesprawdzona.'
where id = 63;

update pytanie set
  jak_sprawdzic = 'Ossolineum (Wrocław), czytelnia rękopisów lub mikrofilm w BN: 15444/II „Pół wieku wspomnień” (9 tomów, 1902–1960) – zwłaszcza tom I (dzieciństwo w Mutwicy, rodzice, dziadek Władysław). Kórnik BK 11926 to „część 4-ta, tom X”. Antologia KARTY „Czas ziemiaństwa” (ISBN 978-83-65979-01-8) – przypis wskaże, z którego tomu wzięto fragment.'
where id = 62;

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (64, 'mateusz-tukalski-nielubowicz', 'Co Hieronim ustalił o Mateuszu w monografii (Ossolineum akc. 86/68)?',
   'Zamówić w Ossolineum rękopis akcesyjny 86/68 „Mateusz Tukalski-Nielubowicz. Rozprawa monograficzna” (lub skan). Porównać z wypisami BK 13556 i z PSB.', 2, 'otwarte');
