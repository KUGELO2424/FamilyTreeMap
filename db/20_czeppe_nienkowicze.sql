-- Porcja 20: artykuł M. Czeppe o Mateuszu Tukalskim Nielubowiczu (RCIN, IH PAN) – 29.12.2026.
-- Artykuł cytuje księgi metrykalne Pińska (NGAB Mińsk), księgę wywodową guberni mińskiej 1832, RGIA i bazę rodro.pl „Polesie”.
-- Wszystko tu to źródło wtórne (opracowanie naukowe) cytujące akty, więc pewność 'prawdopodobne'; skanów aktów nie widziałem.
-- Najważniejsze: Władysław (1834–1907), syn Benedykta i Pauliny O'Brien, był dziadkiem Hieronima, autora biogramu z 1972 r.
-- – to potwierdza linię z drzewo.txt. „Jenkowicze” z drzewo.txt to Nienkowicze (Неньковичі), majątek rodu obok Mutwicy.

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, kraj, parafia, uwagi) values
  ('nienkowicze', 'Nienkowicze', 'wieś', 'hromada Zarzeczne', 'rejon warasski', 'obwód rówieński', 'Ukraina', 'Pińsk (rzymskokatolicka)',
   'Неньковичі (też Nieńkowicze, Niańkowicze). Dawniej pow. piński, gubernia mińska; ok. 7 km na NE od Mutwicy. '
   || 'Dziedziczny majątek Tukalskich Nielubowiczów: kupiony przez Antoniego w 1761 r., z Mutwicą odziedziczony przez Mateusza (intromisja 1787). '
   || 'W drzewo.txt jako „Jenkowicze na Ukrainie”. Cmentarz przy cerkwi greckokatolickiej (pochówek Mateusza 1797). '
   || 'Akty rodziny zapisywano w księgach rzymskokatolickiej parafii Pińsk (NGAB f. 592 i f. 937). Dwór z biblioteką: pożar 1880, '
   || 'grabież w I wojnie, spłonął w 1937 („Dziennik Bydgoski”) lub w maju 1942 (wg Hieronima). Czeppe, s. 288–289, 302–306.');

-- Mateusz
update osoba set
  pewnosc = 'prawdopodobne',
  ur_rok = 1745, ur_okolo = true,
  zg_data = '1797-06-05', zg_rok = 1797, zg_okolo = false, zg_miejsce = 'nienkowicze',
  uwagi = uwagi
  || ' Czeppe (artykuł o biogramie dla PSB): daty z drzewo.txt (1733–1796) pochodzą z biogramu Hieronima z 1972 r., a rok 1730/1733 był tylko domysłem '
  || '(„rówieśnik Naruszewicza”). Według ksiąg Pińska: w październiku 1745 r. w Pińsku ochrzczono Mateusza Rafała, syna Antoniego i Joanny z Rychterskich '
  || '(strony uszkodzone, NGAB f. 592 op. 2 nr 15 s. 71); zm. 5.06.1797 w Nienkowiczach jako major, pochowany na cmentarzu przy cerkwi greckokatolickiej '
  || '(Pińsk Zgony 1797, NGAB f. 937 op. 4 nr 196 s. 372v). Ślub 31.05.1772 w Pińsku z Bogumiłą z Rodziewiczów. '
  || 'Kariera: 1765 chorąży (popis szlachty pińskiej), 1766 chorąży Regimentu Konnego Pińskiego, 1773 porucznik i deputat piński na Trybunał Litewski, '
  || 'metrykant w Metryce Litewskiej, 1779–1781 sekretarz (kopista) Adama Naruszewicza, kapitan, 1784 sekretarz sejmu grodzieńskiego i autor Diariusza (1785), '
  || '1785 katalog biblioteki (1264 dzieła), 1787–1790 superintendent ceł na spławie jurborskim, major, 1790–1793 sekretarz Komisji Skarbowej W.Ks.Lit., '
  || '1793 komisarz tej komisji, 1794 w Deputacji Skarbowej insurekcji, 1795 reces. Dobra: Nienkowicze i Mutwica (pow. piński), dożywocie Ładoroż (1774). '
  || 'Dzieci: Marianna Teresa (chrz. 21.09.1773, zm. 1848), Anna (ur. 10.09.1774, ∞ 1802 Wiktor Kurzeniecki, zm. 1848 w Duboj), '
  || 'Genowefa Scholastyka (1779–1780), Julian (ur. ok. 1777/1781, zm. 6.11.1846 w Mutwicy), Adam (zm. 1.06.1838 w Plancie), '
  || 'Benedykt, a w spisie 1795 także Joanna i Antonina. Biogram w PSB zapowiedziany w zeszycie 227.'
where id = 'mateusz-tukalski-nielubowicz';

-- Benedykt
update osoba set
  pewnosc = 'prawdopodobne',
  ur_rok = 1793, ur_okolo = true,
  zg_data = '1856-02-12', zg_rok = 1856, zg_okolo = false, zg_miejsce = 'nienkowicze',
  uwagi = uwagi
  || ' Czeppe: trzeci syn Mateusza i Bogumiły. Według RGIA (f. 1343-30-3274, s. 39v–40) ochrzczony w 1793 r. (w 1831 r. miał 38 lat); spis parafialny 1834 '
  || 'daje ok. 1794, ale Czeppe ma wątpliwości (tradycja mówi, że w 1798 r. przywiózł papiery ojca Tadeuszowi Czackiemu). 1812 członek pińskiej komisji '
  || 'dla wojennych potrzeb, od 1820 sędzia graniczny, od 1823 podsędek, od 1829 sędzia powiatu pińskiego. Zm. 12.02.1856 w Nienkowiczach, pochowany tam 15.02 '
  || '(Pińsk Zgony 1856/29, NGAB f. 592 op. 3 nr 6). Z żoną Pauliną O''Brien miał czworo dzieci, w tym Władysława.'
where id = 'benedykt-tukalski-nielubowicz';

-- Władysław
update osoba set
  pewnosc = 'prawdopodobne',
  ur_rok = 1834, ur_okolo = false, zg_rok = 1907, zg_okolo = false, zg_miejsce = 'nienkowicze',
  uwagi = uwagi
  || ' Czeppe, s. 305: Władysław (1834–1907), syn Benedykta i Pauliny O''Brien, powstaniec styczniowy, dziadek Hieronima Tukalskiego Nielubowicza. '
  || '„Jenkowicze” z drzewo.txt to Nienkowicze. W 1922 r. (wg maszynopisu Hieronima) dostał list od prof. Tenhavena z Düsseldorfu, który zwrócił do Nienkowicz '
  || 'teki dokumentów rodzinnych zabranych w I wojnie. Uwaga: 1922 jest po jego śmierci (1907) – jedna z dat jest błędna albo chodzi o innego członka rodziny.'
where id = 'wladyslaw-tukalski-nielubowicz';

update osoba set pewnosc = 'prawdopodobne', zg_miejsce = 'nienkowicze',
  uwagi = uwagi || ' Czeppe, s. 305 (za bazą rodro.pl „Polesie”): żona Benedykta, Paulina O''Brien – nazwisko z drzewo.txt potwierdzone.'
where id = 'paulina-obrien';

update osoba set uwagi = uwagi
  || ' Czeppe: Hieronim, wnuk Władysława, w 1972 r. przesłał do redakcji PSB maszynopis życiorysu Mateusza, a do Biblioteki Kórnickiej PAN '
  || 'maszynopis z materiałami i wspomnieniami (BK rkp. 13556). Pisze tam, że rodzina wróciła do Nienkowicz w 1919 r., i opisuje pamiątki rodzinne. '
  || 'Czeppe nazywa go „prapraprawnukiem” Mateusza, ale według linii Mateusz → Benedykt → Władysław → Stanisław → Hieronim to praprawnuk.'
where id = 'hieronim-tukalski-nielubowicz';

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_rok, ur_okolo, zg_rok, zg_miejsce, uwagi) values
  ('antoni-tukalski-nielubowicz', 'Antoni', 'Tukalski-Nielubowicz', null, 'M', false, '{tukalski}', 'prawdopodobne', 1704, false, 1784, 'nienkowicze',
   'Ojciec Mateusza (Czeppe, s. 303). 1743 porucznik regimentu dragonii wojska W.Ks.Lit., potem major, od 14.12.1774 pułkownik. '
   || 'Ślub 24.05.1744 w Pińsku z Joanną z Rychterskich (NGAB f. 592 op. 2 nr 15 s. 47). W 1761 r. kupił z żoną Nienkowicze; 1774 scedował Mateuszowi '
   || 'dzierżawę Ładoroża. Pochowany 3.05.1784 w Nienkowiczach (Pińsk Zgony 1784, NGAB f. 937 op. 4 nr 196 k. 336v). Bracia: Roch, Ignacy, '
   || 'Walenty (cześnik żytomierski, zm. przed 1761, ∞ Agata z Wysockich). Uruski wymienia Antoniego, kapitana, syna Stanisława cześnika pińskiego (1748) – '
   || 'możliwe, że to ten sam, ale niesprawdzone.'),
  ('joanna-rychterska', 'Joanna', 'Tukalska-Nielubowicz', 'Rychterska', 'K', false, '{tukalski}', 'prawdopodobne', 1728, false, 1818, null,
   'Matka Mateusza (Czeppe, s. 303). Ślub z Antonim 24.05.1744 w Pińsku. Zm. 1818 (Pińsk Zgony 1818, NGAB f. 937 op. 4 nr 198 s. 141v). '
   || 'Krewną była zapewne Klara Rychterska, brygidka w Brześciu (1782). Dzieci poza Mateuszem: Zuzanna (chrz. 1746), Anna Brygida (1748–1762), '
   || 'Gertruda Józefa (1749–1836, ∞ 1770 Samuel Rymontt), Marianna Fewronia (chrz. 1750), Seweryn Stanisław (chrz. 1752), Tomasz Jan Ignacy (ur. 1755).'),
  ('bogumila-rodziewicz', 'Bogumiła', 'Tukalska-Nielubowicz', 'Rodziewicz', 'K', false, '{tukalski}', 'prawdopodobne', null, false, 1831, 'nienkowicze',
   'Żona Mateusza (ślub 31.05.1772 w Pińsku, NGAB f. 592 op. 3 nr 24 s. 37). Ojciec Benedykt (RGIA f. 1343-30-3274 s. 8), brat Teodor – horodniczy, '
   || 'cześnik (1780) i pisarz ziemski piński (1790). Zm. 2.03.1831 w Nienkowiczach (Pińsk Zgony 1831/27, NGAB f. 592 op. 3 nr 2 s. 53v). Czeppe, s. 304, 306.');

update osoba set zg_data = '1831-03-02' where id = 'bogumila-rodziewicz';

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('mateusz-tukalski-nielubowicz', 'antoni-tukalski-nielubowicz', 'prawdopodobne', 'Czeppe, s. 303: księga wywodowa 1832 i księgi Pińska (chrzest 1745 na uszkodzonej stronie).'),
  ('mateusz-tukalski-nielubowicz', 'joanna-rychterska', 'prawdopodobne', 'Czeppe, s. 303.'),
  ('benedykt-tukalski-nielubowicz', 'bogumila-rodziewicz', 'prawdopodobne', 'Czeppe, s. 304–305.');

update rodzic set pewnosc = 'prawdopodobne', uzasadnienie = uzasadnienie || ' Potwierdza Czeppe (s. 305), za księgą wywodową 1832 i bazą rodro.pl.'
where (dziecko, rodzic) in (('benedykt-tukalski-nielubowicz','mateusz-tukalski-nielubowicz'),
                            ('wladyslaw-tukalski-nielubowicz','benedykt-tukalski-nielubowicz'),
                            ('wladyslaw-tukalski-nielubowicz','paulina-obrien'));

insert into malzenstwo (a, b, data, rok, miejsce, pewnosc, uwagi) values
  ('antoni-tukalski-nielubowicz', 'joanna-rychterska', '1744-05-24', 1744, 'pinsk', 'prawdopodobne', 'Pińsk Śluby 1744, NGAB f. 592 op. 2 nr 15 s. 47 (Czeppe).'),
  ('mateusz-tukalski-nielubowicz', 'bogumila-rodziewicz', '1772-05-31', 1772, 'pinsk', 'prawdopodobne', 'Pińsk Śluby 1772, NGAB f. 592 op. 3 nr 24 s. 37 (Czeppe).');

update malzenstwo set pewnosc = 'prawdopodobne', uwagi = uwagi || ' Potwierdza Czeppe, s. 305.'
where a = 'benedykt-tukalski-nielubowicz' and b = 'paulina-obrien';

insert into dokument (klucz, rodzaj, tytul, rok, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('rcin:263024:czeppe', 'opracowanie naukowe',
   'M. Czeppe, Żywot Mateusza Tukalskiego Nielubowicza dla PSB. Czy jest wyjście z tego labiryntu?, s. 285–323', null, null, 'polski',
   '{"autor":"Maria Czeppe, IH PAN","repozytorium":"RCIN, Content/263024","strony":"285-323",
     "mateusz":{"chrzest":"1745-10, Pińsk (Mateusz Rafał)","slub":"1772-05-31 Pińsk, Bogumiła z Rodziewiczów","zgon":"1797-06-05 Nienkowicze, major"},
     "rodzice":{"ojciec":"Antoni (1704-1784), pochowany 1784-05-03 Nienkowicze","matka":"Joanna z Rychterskich (1728-1818)","slub":"1744-05-24 Pińsk"},
     "benedykt":{"chrzest":"1793 (RGIA)","zgon":"1856-02-12 Nienkowicze","zona":"Paulina O''Brien","dzieci":"czworo, m.in. Władysław"},
     "wladyslaw":"1834-1907, powstaniec styczniowy, dziadek Hieronima",
     "hieronim":"autor maszynopisu biogramu Mateusza dla PSB (1972) i maszynopisu w BK rkp. 13556",
     "dobra":"Nienkowicze (kupione 1761) i Mutwica, pow. piński",
     "zrodla_pierwotne":["NGAB f. 592 i f. 937 (Pińsk RK)","NGAB f. 333 op. 9 nr 8","RGIA f. 1343-30-3274","księga wywodowa guberni mińskiej 1832","baza.rodro.pl/Polesie","BK rkp. 13556"]}',
   'https://rcin.org.pl/ihpan//Content/263024/WA303_299934_II16718_Czeppe.pdf', '2026-12-29 17:25+01', 'browser',
   'Czasopisma i roku wydania nie ma w PDF (dostęp do źródeł 21.09.2024, PDF z 07.2026). Tekst wyciągnięty pdftotext; notatki w badania/czeppe/README.md.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, 'prawdopodobne', v.uz from (values
  ('mateusz-tukalski-nielubowicz', 'główna postać', 'Chrzest 1745, ślub 1772, zgon 1797 w Nienkowiczach; rodzice, dzieci, kariera.'),
  ('antoni-tukalski-nielubowicz', 'ojciec Mateusza', 'Antoni (1704–1784), pułkownik, pochowany w Nienkowiczach.'),
  ('joanna-rychterska', 'matka Mateusza', 'Joanna z Rychterskich (1728–1818).'),
  ('bogumila-rodziewicz', 'żona Mateusza', 'Ślub 1772, zgon 1831 w Nienkowiczach.'),
  ('benedykt-tukalski-nielubowicz', 'syn Mateusza', 'Chrzest 1793 (RGIA), zgon 1856 w Nienkowiczach, żona Paulina O''Brien.'),
  ('paulina-obrien', 'żona Benedykta', 'Nazwisko O''Brien jak w drzewo.txt.'),
  ('wladyslaw-tukalski-nielubowicz', 'syn Benedykta', '1834–1907, powstaniec styczniowy, dziadek Hieronima.'),
  ('hieronim-tukalski-nielubowicz', 'autor biogramu', 'Wnuk Władysława, autor maszynopisu z 1972 r.; łączy linię z drzewo.txt z Mateuszem.')
) v(osoba, rola, uz) join dokument d on d.klucz = 'rcin:263024:czeppe';

-- Pytania
update pytanie set status = 'rozwiazane', wynik = 'Daty 1733–1796 to domysł z biogramu Hieronima (1972). Według ksiąg Pińska (Czeppe): chrzest X.1745, zgon 5.06.1797 w Nienkowiczach. '
  || 'Linia Mateusz → Benedykt → Władysław → Hieronim potwierdzona (Władysław był dziadkiem Hieronima), brakującego pokolenia nie ma.'
where osoba = 'mateusz-tukalski-nielubowicz' and tresc like 'Skąd daty Mateusza%';

update pytanie set status = 'rozwiazane', wynik = 'Czeppe: biogram w PSB zapowiedziany w zeszycie 227; artykuł RCIN 263024 zawiera całą kwerendę (zob. dokument rcin:263024:czeppe).'
where osoba = 'mateusz-tukalski-nielubowicz' and tresc like 'Biogram Mateusza%';

update pytanie set status = 'rozwiazane', wynik = 'Jenkowicze = Nienkowicze (Неньковичі, hromada Zarzeczne, rejon warasski), majątek rodu ok. 7 km od Mutwicy (Czeppe; Nominatim node/337504176).'
where osoba = 'wladyslaw-tukalski-nielubowicz' and tresc like 'Gdzie leżą Jenkowicze%';

update pytanie set status = 'rozwiazane', wynik = 'Tak: Czeppe (s. 305, za bazą rodro.pl „Polesie”) podaje żonę Benedykta jako Paulinę O''Brien. Pochodzenia irlandzkiego nie sprawdzono.'
where osoba = 'paulina-obrien';

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026: akty rodziny zapisywano w rzymskokatolickiej parafii Pińsk (NGAB f. 592, f. 937) – tam szukać chrztu Hieronima 1902 i Stanisława.'
where osoba = 'hieronim-tukalski-nielubowicz' and tresc like 'Akt urodzenia (chrztu) Hieronima%';

insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet) values
  ('stanislaw-tukalski-nielubowicz', 'Daty Stanisława, syna Władysława i Malwiny z Jurkowskich (ur. ok. 1860–1875), i ich ślub.',
   'Baza rodro.pl „Polesie” (Płotnicki), księgi Pińska RK w NGAB (f. 592/937), FamilySearch (Pińsk), Geneteka Białoruś.', 1),
  ('hieronim-tukalski-nielubowicz', 'Maszynopis Hieronima w Bibliotece Kórnickiej PAN (rkp. 13556) – wspomnienia rodzinne, opis Nienkowicz i Mutwicy.',
   'Katalog rękopisów BK PAN; ewentualnie zamówienie skanów (decyzja właściciela).', 2),
  ('mateusz-tukalski-nielubowicz', 'Zobaczyć skany aktów z ksiąg Pińska: ślub Antoniego 1744, chrzest Mateusza 1745, ślub 1772, zgon 1797.',
   'NGAB f. 592 op. 2 nr 15, f. 937 op. 4 nr 196; FamilySearch (logowanie właściciela) lub baza rodro.pl.', 3),
  ('wladyslaw-tukalski-nielubowicz', 'Udział Władysława w powstaniu styczniowym (1863) – represje, zesłanie, konfiskata?',
   'Baza powstańców styczniowych (Muzeum Historii Polski / Genealogia Polaków), akta Komisji Śledczej w NGAB.', 3);
