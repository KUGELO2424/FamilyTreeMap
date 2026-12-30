-- Porcja 74 (30.12.2026): Mateusz w literaturze XIX w. – przedmowa do „Historyi narodu polskiego” Naruszewicza (1824),
-- Pamiętnik Słuchaczy UJ (1887) i Bartoszewicz, „Historja literatury polskiej” t. II s. 123–124. Polona, domena publiczna.
-- Wynik ważny dla tożsamości: Bartoszewicz każe sekretarzowi skarbu litewskiego polemizować z pamiętnikami Ogińskiego (Paryż 1826–27),
-- a nasz Mateusz zmarł 5.06.1797 w Nienkowiczach. Albo Bartoszewicz się myli, albo sekretarz 1791–1794 to inny Mateusz
-- (np. ten z wywodu słonimskiego 1817). Dlatego wpisy z kalendarzyków 1791–1794 obniżam do „prawdopodobne”.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:naruszewicz:historya:1824:przedmowa', 'druk',
   'A. Naruszewicz, Historya narodu polskiego, t. 1 cz. 1, Warszawa 1824 – przedmowa wydawców: Mateusz Nielubowicz, metrykant litewski, pomocnik Naruszewicza',
   1824, null, null, 'Warszawa', 'polski',
   '{"polona":"2afbbc69-8df1-49d2-a2e6-7b28d2ce6fd0","skany_idx":[10,11],
     "tekst":"W tey liczbie niepoślednie trzymał mieysce Nielubowicz Mateusz przedtém Metrykant Litewski, ziomek, przyiaciel, biegły w Ruskim, Łacińskim i innych ięzykach, biegły w oyczystych dzieiach. Temu część znaczną swych zbiorów do pierwszego tomu historyi Polskiéy wręczył, drugą widać że przy sobie zostawił, ażeby iéy wolnieysze poświęcał chwile. Żyć przestał Nielubowicz wprzódy, nim włożonego na siebie obowiązku mógł dopełnić. Syn iego pomiędzy oycowskiemi zbiory, znayduiąc pierwiastkowych dzieiów naszych zabytki przez Naruszewicza zgromadzone, nie mógł ich oddać autorowi, ten bowiem równie w tymże niemal czasie przeniósł się do wieczności; uważaiąc pomienione pismo iako własność narodową, […] Czackiemu Tadeuszowi przyniosł ie w ofierze.",
     "dalej":"Czacki zamierzał z nich korzystać, ale zmarł; zbiory przeszły do XX. Czartoryskich w Puławach."}',
   'https://polona.pl/item-view/2afbbc69-8df1-49d2-a2e6-7b28d2ce6fd0',
   array['polona_naruszewicz1824_2afbbc69_przedmowa1.jpg','polona_naruszewicz1824_2afbbc69_przedmowa2.jpg'],
   '2026-12-30 18:58+01', 'browser',
   'Strony nienumerowane (paginacja „( o )”). Naruszewicz zmarł 8.07.1796; „w tymże niemal czasie” zgadza się ze zgonem Mateusza 5.06.1797. Syn nie z imienia.'),
  ('polona:pamietnik-sluchaczy-uj:1887:s511', 'druk',
   'Pamiętnik Słuchaczy Uniwersytetu Jagiellońskiego (Kraków 1887), s. 511–512 – Naruszewicz pracuje z pomocą Nielubowicza; przywilej na Pohost dla Mateusza i Bogumiły (1779)',
   1887, null, null, 'Kraków', 'polski',
   '{"polona":"cad3caaf-fe19-418e-a588-7faed18cc8b2","skany_idx":[523,524],
     "s511":"Dotąd bowiem pracował Naruszewicz sam z pomocą Nielubowicza [1777]. […] Do nich zalicza się Mateusz Nielubowicz Tukalski, który, posiadając język ruski i obznajomiony ze skarbami Metryki lit., był nie małą Naruszewiczowi pomocą w pracy dziejopisarskiej. Na prośbę Naruszewicza",
     "s512":"posyła król Chreptowiczowi w grudniu 79 do podpisania przywilej, posłany sobie przez biskupa. Pismo to, załączone do listu brzmi: „Przywilej reintegrationis miasteczka Pohosta w Powiecie Pińskim nad rzeczką Styrem leżącego, na Attynencie jego in Personam Urodzonych Mateusza i Bogumiły z Rodziewiczów Tukalskich Nielubowiczów Kapitanów wojsk W. X. Litt.”"}',
   'https://polona.pl/item-view/cad3caaf-fe19-418e-a588-7faed18cc8b2',
   array['polona_pamietnik_uj1887_cad3caaf_s511.jpg','polona_pamietnik_uj1887_cad3caaf_s512.jpg'],
   '2026-12-30 19:00+01', 'browser',
   'Autor rozdziału o Naruszewiczu (praca seminaryjna) cytuje listy Stanisława Augusta do Naruszewicza. Żona Bogumiła z Rodziewiczów zgadza się z aktem ślubu 1772 (porcja 20) – identyfikacja z naszym Mateuszem pewna.'),
  ('polona:bartoszewicz:historja-literatury:t2:s123', 'druk',
   'J. Bartoszewicz, Historja literatury polskiej potocznym sposobem opowiedziana, t. II, s. 123–124 – Mateusz Tukalski Nielubowicz, sekretarz wydziału skarbowego, sprostowania do pamiętników Ogińskiego',
   1877, null, null, null, 'polski',
   '{"polona":"e580675b-17a3-4451-b8d1-c9158ac1b6f3","skany_idx":[134,135],
     "tekst":"Michał Ogiński ostatni podskarbi wielki litewski, który umarł we Włoszech dopiero w 1831 r. senatorem rossyjskim, wydał w Paryżu 4 tomy swoich „pamiętników o Polsce i polakach”. […] Oginski tutaj skaził cokolwiek prawdę […], ale sekretarz wydziału skarbowego na Litwie przy nim Mateusz Tukalski Nielubowicz napisał sprostowania swoje do podań zawartych w pamiętnikach; zbogaciło to historję, ale nie wyszło na korzyść Ogińskiemu"}',
   'https://polona.pl/item-view/e580675b-17a3-4451-b8d1-c9158ac1b6f3',
   array['polona_bartoszewicz_t2_e580675b_s123.jpg'],
   '2026-12-30 19:02+01', 'browser',
   'Wydanie w serii „Dzieła Juljana Bartoszewicza” (pagina „Tom II”). S. 124 tylko przepisana – pobranie skanu przerwane (status 500, potem zerwane połączenie). Pamiętniki Ogińskiego ukazały się w Paryżu 1826–1827, a Mateusz z Pińska zmarł w 1797 – sprostowania mógł pisać tylko inny Mateusz albo Bartoszewicz pomylił osoby. Ogiński był podskarbim w. lit. 1793–1794, sekretarzem komisji był wtedy „Mat: Tukalski Nielubowicz” (kalendarzyk 1794).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('polona:naruszewicz:historya:1824:przedmowa','mateusz-tukalski-nielubowicz','wzmianka','prawdopodobne','Mateusz Nielubowicz, metrykant litewski, pomocnik Naruszewicza, zmarły ok. czasu śmierci Naruszewicza (1796) – zgadza się z Uruskim i ze zgonem 1797.'),
  ('polona:pamietnik-sluchaczy-uj:1887:s511','mateusz-tukalski-nielubowicz','wzmianka','pewne','Imię, oba człony nazwiska, żona Bogumiła z Rodziewiczów i powiat piński zgadzają się z aktami pińskimi.'),
  ('polona:pamietnik-sluchaczy-uj:1887:s511','bogumila-rodziewicz','wzmianka','pewne','„Bogumiły z Rodziewiczów Tukalskich Nielubowiczów” obok męża Mateusza, 1779.'),
  ('polona:bartoszewicz:historja-literatury:t2:s123','mateusz-tukalski-nielubowicz','wzmianka','niepewne','Imię, nazwisko i urząd sekretarza skarbu litewskiego zgadzają się, ale sprostowania do pamiętników Ogińskiego (1826–27) przeczą zgonowi naszego Mateusza w 1797.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update dowod set pewnosc = 'prawdopodobne'::pewnosc,
  uzasadnienie = uzasadnienie || ' [30.12.2026: obniżone – Bartoszewicz t. II s. 123 wiąże sekretarza skarbu z sprostowaniami do pamiętników Ogińskiego (po 1826), a nasz Mateusz zm. 1797; możliwy drugi Mateusz, por. wywód słonimski 1817 i pytanie 66.]'
where osoba = 'mateusz-tukalski-nielubowicz'
  and dokument in (select id from dokument where klucz in ('polona:kalendarzyk-polityczny:1788-1789','polona:kalendarzyk-polityczny:1790-1793','polona:kalendarzyk-polityczny:1794'));

insert into ciekawostka (osoba, temat, tytul, tresc, dokument, pewnosc)
select 'mateusz-tukalski-nielubowicz', 'Majątki i praca', 'Pomocnik królewskiego historyka',
  'Biskup Adam Naruszewicz, nadworny historyk Stanisława Augusta, w 1777 r. pracował nad „Historyą narodu polskiego” „sam z pomocą Nielubowicza”. Mateusz znał ruski i łacinę i orientował się w zbiorach Metryki Litewskiej, więc szukał dla biskupa dokumentów. '
  || 'Naruszewicz się odwdzięczył: w grudniu 1779 r. król posłał do podpisu przywilej dla miasteczka Pohost w powiecie pińskim, wystawiony na „Mateusza i Bogumiłę z Rodziewiczów Tukalskich Nielubowiczów, kapitanów wojsk W. X. Litt.”. '
  || 'Mateusz zmarł, zanim dokończył porządkowanie materiałów do pierwszego tomu. Jego syn znalazł je w papierach ojca i oddał Tadeuszowi Czackiemu, a po Czackim trafiły do Puław Czartoryskich.',
  d.id, 'prawdopodobne'::pewnosc
from dokument d where d.klucz = 'polona:pamietnik-sluchaczy-uj:1887:s511';

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (66, 'mateusz-tukalski-nielubowicz',
   'Czy sekretarz Komisji Skarbowej W. Ks. Lit. 1791–1794 to nasz Mateusz z Pińska (zm. 1797), czy inny Mateusz Tukalski Nielubowicz, który żył jeszcze po 1826 r.?',
   'Bartoszewicz (t. II s. 123) każe sekretarzowi pisać sprostowania do pamiętników Ogińskiego (Paryż 1826–27); wywód słonimski 1817 (AGAD) przypisuje sekretarza linii Wawrzyńca („nie zostawił potomstwa”); Dziennik Warszawski 1825–26 drukuje jego pracę. Sprawdzić: (1) życiorys w Orgelbrandzie t. XIX s. 361 (Sobieszczański), (2) czy sprostowania do Ogińskiego są znane (Estreicher, rękopisy Czartoryskich / Ossolineum akc. 86/68), (3) czy Mateusz z Pińska bywał w Wilnie/Grodnie 1791–94 (podpisy w aktach Komisji), (4) artykuł M. Czeppe – jak rozwiązuje tę sprzeczność.',
   1, 'otwarte');

update ciekawostka set pewnosc = 'prawdopodobne'::pewnosc,
  tresc = tresc || ' (Uwaga: Bartoszewicz każe temu sekretarzowi polemizować z pamiętnikami Ogińskiego wydanymi w 1826 r., a nasz Mateusz zmarł w 1797 – możliwe, że chodzi o innego Mateusza Tukalskiego Nielubowicza.)'
where tytul = 'Od celnika na Niemnie do sekretarza skarbu';
