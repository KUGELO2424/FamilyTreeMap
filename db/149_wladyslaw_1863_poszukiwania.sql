-- Porcja 149 (2.01.2027): Władysław Tukalski-Nielubowicz (1834–1907) a powstanie styczniowe (pytanie 46).
-- Wyniki negatywne:
--  * IA FTS: "Władysław Nielubowicz" (5 – XX w., mecenas smoleński / dr chirurg – inni), "Нелюбовичъ Владиславъ" (lekarz
--    Władysław Adamowicz, 1868 – inny), "Nielubowicz" AND "1863" – bez Władysława; "Mutwica"/"Mutwicy" – Mutwica włodawska
--    (Budziszewski 1909) i wołkowyska (Naprzód 1913) – nie nasze.
--  * O. W. Karpowicz, „События восстания 1863 г. в Пинском уезде”, Веснік Брэсцкага ўніверсітэта, Сер. 2, 2020 nr 1
--    (journal.brsu.by): imienne listy zesłanych (Skirmuntowie, Kieniewicz, Onichimowski, Lemieszewski, Hornicz, Głębowicz…)
--    i obłożonych 10-procentowym podatkiem karnym (Jundziłł, Stachowska, Korsakowie) – Nielubowicza/Tukalskiego BRAK.
--    Karpowicz liczy 41 szlachciców z pow. pińskiego zamieszanych w powstanie (19 ziemian), nie wymienia wszystkich.
--  * Władysław nie traci majątku: 1864 ślub w Lubieszowie, potem Mutwica (Aftanazy: od 1863 dla Władysława) – konfiskaty brak.
-- Wniosek: udział Władysława (wg Czeppe „powstaniec styczniowy”) w drukach niepotwierdzony; jeśli był – bez represji
-- majątkowych i zesłania. Archiwa (NIAB Mińsk): f. 296 op. 1 d. 83 (statiejnyje spiski), f. 3 op. 3 d. 10 (Ałfawit
-- Wileńskiego Okręgu Wojskowego 1864), f. 299 op. 2 d. 6062 (sekwestry gub. mińskiej), f. 1521 op. 1 d. 4 (gimnazjaliści pińscy).
-- Artykuł chroniony prawem autorskim (2020) – tylko fakty, bez skanu.

insert into dokument (klucz, rodzaj, tytul, rok, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('opracowanie:karpowicz-2020:pinsk-1863', 'opracowanie',
   'O. W. Karpowicz, „Sobytija wosstanija 1863 g. w Pinskom ujezdie”, Wiesnik Bresckaha uniwiersiteta, ser. 2, 2020 nr 1, s. 46–56', 2020, 'Brześć', 'rosyjski',
   '{"streszczenie":"Przebieg powstania w pow. pińskim (oddział Rogińskiego II 1863, Narbutt VI 1863, Jundziłł VIII 1863); 41 szlachciców zamieszanych, 19 ziemian z 175. Imienna lista zesłanych i obłożonych podatkiem karnym – bez Nielubowiczów/Tukalskich."}',
   'https://journal.brsu.by/index.php/history/article/download/2117/2015/2228', '2027-01-02 17:00+01', 'browser',
   'Wynik negatywny dla Władysława Tukalskiego-Nielubowicza. Utwór chroniony – tylko fakty.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, 'wladyslaw-tukalski-nielubowicz', 'wzmianka', 'niepewne'::pewnosc,
  'Brak Władysława na imiennych listach zesłanych i ukaranych z pow. pińskiego (wynik negatywny – nie wyklucza udziału bez represji).'
from dokument d where d.klucz = 'opracowanie:karpowicz-2020:pinsk-1863';

update osoba set uwagi = uwagi || ' Porcja 149: udziału w powstaniu 1863 nie potwierdza żaden druk – brak go na listach zesłanych i ukaranych z pow. pińskiego (Karpowicz 2020); majątku nie stracił (ślub 1864, Mutwica). Jeśli walczył, uniknął represji.'
  where id = 'wladyslaw-tukalski-nielubowicz';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 149: druki (IA FTS polskie i rosyjskie formy, Karpowicz 2020 o pow. pińskim) – Władysława brak wśród zesłanych, skonfiskowanych i obłożonych podatkiem karnym. Zostają: NIAB f. 296 op. 1 d. 83, f. 3 op. 3 d. 10, f. 299 op. 2 d. 6062, f. 1521 op. 1 d. 4; ewentualnie wspomnienia Hieronima (Ossolineum 15444/II) – skąd Czeppe wie o „powstańcu”.'
  where id = 46;
