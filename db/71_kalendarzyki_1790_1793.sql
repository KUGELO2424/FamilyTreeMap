-- Porcja 71 (30.12.2026): Kalendarzyki polityczne (Warszawa, Drukarnia XX. Pijarów) na lata 1790–1793, Polona, domena publiczna.
-- Dział „Kommissya Skarbowa W. X. Lit.”, officyaliści. Każdy rocznik przejrzany w przeglądarce, strony pobrane do serwisu
-- (lista badania/pobieranie/polona-tukalscy-5.tsv). Rocznik na rok N drukowano pod koniec roku N–1.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:kalendarzyk-polityczny:1790-1793', 'druk',
   'Kalendarzyki polityczne na lata 1790–1793 – Mateusz Tukalski Nielubowicz w Komisji Skarbowej Wielkiego Księstwa Litewskiego',
   1790, null, null, 'Warszawa', 'polski',
   '{"wydawca":"Drukarnia J. K. Mci i Rzplitey u XX. Scholarum Piarum",
     "1790":{"polona":"419a5566-17ac-49c2-8302-07c1d5a41e19","skan_idx":254,"wpis":"Superintendenci Ceł J. K. Mci i Rzplitey – Spławni: „Na Spławie Jurbor. Mat: Tukalski Nielubowicz.”","sekretarz":"Fr. Suchodolec Stolnik prz. Grodzieński"},
     "1791":{"polona":"a4b379cf-e410-4f81-baa6-a0b1d0fab9f5","skan_idx":268,"wpis":"Sekretarz Komm. Mat: Tukalski Nielubowicz."},
     "1792":{"polona":"eb9b022b-0244-43c2-8e49-ff7e35cbd2b4","skan_idx":277,"wpis":"Sekretarz Komm. Mat: Tukalski Nielubowicz.","naglowek_skan_idx":275},
     "1793":{"polona":"38c0b732-3dbf-41e5-b561-322fd16a8274","skan_idx":280,"wpis":"Sekretarz Komm. Mat: Tukalski Nielubowicz.","naglowek_skan_idx":278}}',
   'https://polona.pl/item-view/eb9b022b-0244-43c2-8e49-ff7e35cbd2b4',
   array['polona_kal1790_419a5566_jurbork.jpg','polona_kal1791_a4b379cf_sekretarz.jpg','polona_kal1792_eb9b022b_sekretarz.jpg','polona_kal1793_38c0b732_sekretarz.jpg'],
   '2026-12-30 18:10+01', 'browser',
   'Wszystkie cztery strony sprawdzone na skanach. Nagłówek „KOMMISSYA SKARBOWA W. X. LIT.” widziany na skanach poprzedzających (1790 idx 252, 1792 idx 275, 1793 idx 278); w 1791 strona z sekretarzem stoi w tym samym układzie (po komisarzach i officyalistach). Jurbork (lit. Jurbarkas) – komora celna na Niemnie przy granicy pruskiej. Rocznika 1789 i wcześniejszych nie przeglądano.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, 'mateusz-tukalski-nielubowicz', 'wzmianka', 'pewne'::pewnosc,
  'Pełne imię i oba człony nazwiska („Mat: Tukalski Nielubowicz”) w oficjalnym spisie urzędników; funkcja sekretarza Komisji Skarbowej W. Ks. Lit. zgadza się z biogramem i z jego podpisem pod dokumentem komisji z 31.03.1792 (AGAD 1/399/0/-/468). Inny Mateusz Tukalski-Nielubowicz w tym czasie nie jest znany.'
from dokument d where d.klucz = 'polona:kalendarzyk-polityczny:1790-1793';

insert into ciekawostka (osoba, temat, tytul, tresc, dokument, pewnosc)
select 'mateusz-tukalski-nielubowicz', 'Majątki i praca', 'Od celnika na Niemnie do sekretarza skarbu',
  'Kalendarzyk polityczny na rok 1790 wymienia Mateusza wśród superintendentów ceł królewskich, „na spławie jurborskim” – w Jurborku nad Niemnem, przy granicy z Prusami, pilnował ceł od towarów spławianych rzeką. '
  || 'Rok później, w kalendarzykach na lata 1791, 1792 i 1793, jest już sekretarzem Komisji Skarbowej Wielkiego Księstwa Litewskiego – urzędnikiem, przez którego ręce przechodziły sprawy całego skarbu Litwy.',
  d.id, 'pewne'::pewnosc
from dokument d where d.klucz = 'polona:kalendarzyk-polityczny:1790-1793';
