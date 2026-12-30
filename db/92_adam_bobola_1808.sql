-- Porcja 92 (30.12.2026): linia Adama (syna Mateusza, zm. 1838 w Plancie) i Antoni z Planty – szukanie potomków.
--  * FamilySearch (indeks 4158550): Тукальский z ojcem Адам – 130 luźnych, żadnego dziecka Adama; Антон Нелюбович – 100 luźnych, Antoniego T.-N. brak.
--  * Polona, fraza „Adam Nielubowicz” – 17 trafień:
--    - Czermiński, „Bł. Andrzej Bobola” (1922), s. 200–201: zaświadczenie szlachty pińskiej o ciele Boboli, Pińsk 17 I 1808 (st. st.):
--      podpisani m.in. „Juljan Nielubowicz, Deputat wywodowy gubernji mińskiej” i „Adam Nielubowicz Tukolski, asesor sądu niższego ziems. piń.” – wycinek;
--    - Kuryer Litewski 90/1820: Adam, podsędek piński, wyznaczony do exdywizji dóbr Podłuże (pow. bobrujski) 4 X 1820; 104 i 106/1820 – podpis
--      „Adam Nielubowicz Podsędek Ziem. Ptu Piń. Exdywizor”; 50/1822 – „Adam Nielubowicz Podsędek Ziem.”;
--    - INNY Adam: „Adam Nielubowicz Ziem. ptu Słonim. Regent” (KL 111, 113, 115/1820; 61–63/1829) – urząd w Słonimiu w tym samym 1820 r., gdy nasz Adam
--      był podsędkiem w Pińsku, więc to druga osoba, zapewne z linii słonimskiej (wywód 1817: Adam, syn Kazimierza rotmistrza słonimskiego).
--  O dzieciach Adama nic nowego – pytanie 48 nadal otwarte.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:czerminski-bobola:1922:201', 'druk',
   'M. Czermiński, Bł. Andrzej Bobola: jego życie, męczeństwo i kult (1922), s. 200–201: zaświadczenie szlachty pińskiej z 17 I 1808', 1808, null, null, 'Pińsk', 'polski',
   '{"tekst":"… W Pińsku Dat. dnia siedemnastego Januarii veteris styli, Roku tysiąc ośmset ósmego. Karol Książę Drucki Lubecki, Marszałek powiatu pińskiego … Jan Skirmunt, Szambelan dworu polskiego m. p. Juljan Nielubowicz, Deputat wywodowy gubernji mińskiej m. p. Adam Nielubowicz Tukolski, asesor sądu niższego ziems. piń. m. p. Ivan Orda, asesor sądu niższego ziemi piń. m. p. …","zrodlo_oryginalu":"Rps. Tom. VI. n. 44. Acta beat. B. Andreae Bobola. Arch. Postul. Gener. S. I. w Rzymie"}',
   'https://polona.pl/item-view/98d338b8-b229-41ec-8764-2f67c95d4334?page=218', '{polona_czerminski_bobola1922_s201_adam_julian.jpg}', '2026-12-30 22:12+01', 'browser',
   'Druk z 1922 r. przytacza odpis z archiwum postulacji jezuitów w Rzymie. „Tukolski” = Tukalski. Odczyt sprawdzony na skanie 219.'),
  ('polona:kuryer-litewski:1820:90', 'wzmianka prasowa',
   'Kuryer Litewski 1820, nr 90 (28 VII), dodatek: Adam Nielubowicz, podsędek piński, wyznaczony do exdywizji dóbr Podłuże', 1820, null, null, 'Wilno', 'polski',
   '{"tekst":"Sąd Główny Departamentu 2go Gubernii Mińskiej … zalecił, aby urzędnicy, którzy w dobrach zeszłego Joachima Szałuchy, Podłuże zwanych w Powiecie Bobruyskim … dzieło taxy i exdywizyi … rozpoczęli … oraz w miejscu zmarłego podsędka ihumeńskiego Powiatu przydani, Adam Nielubowicz piński, Wiktor Jabłoński Słucki i … Franciszek Kopernacki Rzeczycki podsędkowie powiatowi Ziemscy … na dzień 4 oktobra 1820 roku do fundum majętności Podłuża zjechawszy …","inne_wzmianki":["KL 104 i 106/1820: podpis „Adam Nielubowicz Podsędek Ziem. Ptu Piń. Exdywizor”","KL 50/1822: „Adam Nielubowicz Podsędek Ziem.”","Inna osoba: „Adam Nielubowicz Ziem. ptu Słonim. Regent” – KL 111, 113, 115/1820 i 61–63/1829"]}',
   'https://polona.pl/item-view/bc643c57-32ea-4b18-addc-67287af602d5?page=6', '{}', '2026-12-30 22:14+01', 'browser',
   'Odczyt warstwy OCR (skan 7).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('polona:czerminski-bobola:1922:201', 'adam-tukalski-nielubowicz', 'asesor sądu niższego ziemskiego pińskiego (1808)', 'prawdopodobne', 'Imię, nazwisko złożone i powiat piński; ten sam Adam jest 10 lat później podsędkiem pińskim. Istniał też Adam z linii słonimskiej, stąd nie „pewne”.'),
  ('polona:czerminski-bobola:1922:201', 'julian-tukalski-nielubowicz', 'deputat wywodowy guberni mińskiej (1808)', 'prawdopodobne', 'Imię, nazwisko i Pińsk; podpisuje obok Adama, później komisarz sądu pińskiego.'),
  ('polona:kuryer-litewski:1820:90', 'adam-tukalski-nielubowicz', 'podsędek ziemski piński, exdywizor dóbr Podłuże', 'pewne', 'Imię, nazwisko, urząd i powiat zgodne z Kalendarzykami 1818 i 1822.')
) as x(klucz, osoba, rola, pewnosc, uz) on x.klucz = d.klucz;

update osoba set uwagi = uwagi || ' 30.12.2026 (porcja 92): w 1808 r. asesor sądu niższego ziemskiego pińskiego („Adam Nielubowicz Tukolski”, zaświadczenie o ciele Boboli – wycinek); 1820 exdywizor dóbr Podłuże jako podsędek piński. Nie mylić z Adamem, regentem ziemskim słonimskim (1820, 1829). Dzieci nieznane – FamilySearch nie zna dzieci z ojcem Adamem.'
where id = 'adam-tukalski-nielubowicz';
update osoba set uwagi = uwagi || ' 30.12.2026 (porcja 92): w 1808 r. deputat wywodowy guberni mińskiej (zaświadczenie szlachty pińskiej o ciele Boboli, obok Adama).'
where id = 'julian-tukalski-nielubowicz';
update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 30.12.2026 (porcja 92): indeks FS – brak dzieci z ojcem Adamem i brak Antoniego; Polona „Adam Nielubowicz” – tylko urzędy (1808, 1820–1822), o rodzinie nic. Zostaje księga wywodowa gub. mińskiej (NGAB f. 319) i metryki Pohosta Zahorodzkiego (parafia Planty).'
where id = 48;
