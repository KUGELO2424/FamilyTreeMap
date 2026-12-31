-- Porcja 130: Kazimierz Nowotarski ur. 1867 w Strzeliskach, syn Ludwika – uczeń szkoły realnej (Gimnazjum im. Franciszka Józefa) we Lwowie 1880–1884

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, kraj, parafia, uwagi) values
  ('strzeliska', 'Strzeliska', 'miasteczko', null, 'bóbrecki (hist.)', 'obw. lwowski', 'Ukraina', 'Nowe Strzeliska', 'Ok. 20 km od Chodorowa. W spisie uczniów lwowskiego gimnazjum „Strzeliska” bez rozróżnienia Nowe/Stare – parafia rzymskokatolicka była w Nowych Strzeliskach. Tu ur. się 1867 Kazimierz Nowotarski.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, pobrano, tryb_pozyskania, uwagi, obrazy) values
  ('polona:ksiega-gimn-fj-lwow-1909:s308', 'książka: spis uczniów',
   'Białynia Chołodecki J., Księga pamiątkowa półwiekowego jubileuszu Gimnazyum im. Franciszka Józefa I. we Lwowie 1858–1908, Lwów 1909, s. 308 (spis uczniów)',
   1909, null, null, 'Lwów', 'polski',
   '{"wpis":"Nowotarski Kazimierz 67 Strzeliska, Ludwik r. 80—84","odczyt":"Kazimierz Nowotarski, ur. (18)67 w Strzeliskach, ojciec Ludwik, uczeń w latach 1880–1884 (r. = szkoła realna)","obok":"Nowotarski Ludwik 44 Romanów, Szymon r. 60—66 – inny Ludwik (ur. 1844 w Romanowie, syn Szymona)"}',
   null,
   'https://polona.pl/item-view/0d79a31f-5a25-4c70-be5f-16bfca96a10f?page=335', '2026-12-31 19:20+01', 'browser',
   'Polona, egzemplarz BN (domena publiczna), skan 336. Układ spisu: nazwisko i imię, rok urodzenia, miejsce urodzenia, imię ojca, typ szkoły i lata nauki; objaśnienia skrótów nie odczytałem (zakładam r. = szkoła realna, którą była ta szkoła do przekształcenia w gimnazjum). Znaleziony wyszukiwaniem pełnotekstowym „Nowotarski Ludwik”.',
   '{/skany/polona_ksiega_gimn_fj_lwow_s308.jpg}');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d join (values
  ('polona:ksiega-gimn-fj-lwow-1909:s308', 'kazimierz-nowotarski', 'uczeń', 'prawdopodobne', 'Kazimierz Nowotarski, ojciec Ludwik, ur. 1867 w Strzeliskach (ok. 20 km od Chodorowa, gdzie Ludwik mieszkał 1855–1862). Zgadza się imię, imię ojca, region i pokolenie; mieści się w luce indeksu chrztów Chodorowa 1865–1873.'),
  ('polona:ksiega-gimn-fj-lwow-1909:s308', 'ludwik-nowotarski', 'ojciec ucznia', 'prawdopodobne', 'Ludwik jako ojciec Kazimierza ur. 1867 w Strzeliskach – rodzina w 1867 r. w Strzeliskach (zapewne Ludwik pracował w tamtejszych dobrach).')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set ur_rok = 1867, ur_okolo = false, ur_miejsce = 'strzeliska',
  uwagi = uwagi || ' Porcja 130: wg spisu uczniów lwowskiej szkoły realnej / Gimnazjum im. Franciszka Józefa (Księga pamiątkowa 1909, s. 308) ur. 1867 w Strzeliskach, syn Ludwika, uczeń 1880–1884 (prawdopodobne – dokładnej daty brak).'
where id = 'kazimierz-nowotarski';

update osoba set uwagi = uwagi || ' Porcja 130: w 1867 r. rodzina w Strzeliskach (tam ur. syn Kazimierz); syn uczył się we Lwowie 1880–1884. W tym samym spisie inny Ludwik Nowotarski, ur. 1844 w Romanowie, syn Szymona – nie nasz (nasz ożenił się w 1855).'
where id = 'ludwik-nowotarski';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 130: ROK I MIEJSCE ZNALEZIONE (prawdopodobne): ur. 1867 w Strzeliskach (Księga pamiątkowa Gimn. im. Franciszka Józefa we Lwowie, 1909, s. 308: „Nowotarski Kazimierz 67 Strzeliska, Ludwik r. 80—84”). Dokładna data: chrzty parafii rzymskokatolickiej Nowe Strzeliska 1867 (CPAHU Lwów, fond 618).'
where id = 90;

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 130: rodzina w 1867 r. w Strzeliskach – Ludwik mógł być urzędnikiem dóbr Strzeliska; w spisie gimnazjum jest też Ludwik ur. 1844 w Romanowie, syn Szymona (inny człowiek, ale może ta sama rodzina z okolic Bóbrki).'
where id = 91;
