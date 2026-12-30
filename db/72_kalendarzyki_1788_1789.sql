-- Porcja 72 (30.12.2026): Kalendarzyki polityczne na lata 1788 i 1789 (Polona, domena publiczna) – kiedy Mateusz objął spław jurborski.
-- Rocznik na rok N drukowano pod koniec roku N–1, więc stan w kalendarzyku na 1789 to stan z końca 1788.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:kalendarzyk-polityczny:1788-1789', 'druk',
   'Kalendarzyki polityczne na lata 1788 i 1789 – spław jurborski: Klikowicz (1788), Mateusz Tukalski Nielubowicz (1789)',
   1789, null, null, 'Warszawa', 'polski',
   '{"1788":{"polona":"946118ae-aaee-49c2-a841-b687032e0ca1","skan_idx":481,"wpis":"Spławni: „Na Spła. Jurbor. Joach. Klikowicz.”","uwaga":"nagłówek Kommissya Skarbowa W. X. Lit. na idx 480; dalej idx 484 Komisja Edukacji – Tukalskiego w dziale brak"},
     "1789":{"polona":"7232f1d7-6fa6-4045-9270-fafaf1db45e1","skan_idx":252,"wpis":"Spławni: „Na Spławie Jurbor. Mat: Tukalski Nielubowicz.”","uwaga":"nagłówek Kommissya Skarbowa W. X. Lit. na idx 250; sekretarz komisji Fr. Suchodolec"}}',
   'https://polona.pl/item-view/7232f1d7-6fa6-4045-9270-fafaf1db45e1',
   array['polona_kal1789_7232f1d7_jurbork.jpg','polona_kal1788_946118ae_jurbork_klikowicz.jpg'],
   '2026-12-30 18:34+01', 'browser',
   'Obie strony sprawdzone na skanach. Wniosek: Mateusz objął urząd superintendenta ceł na spławie jurborskim w 1788 r. (po wydaniu kalendarzyka na 1788, przed wydaniem kalendarzyka na 1789), sprawował go także w 1790, a od 1791 był sekretarzem Komisji Skarbowej W. Ks. Lit. (porcja 71). Roczników na 1786 i 1787 nie przeglądano – w 1788 na Jurborku był już kto inny.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, 'mateusz-tukalski-nielubowicz', 'wzmianka', 'pewne'::pewnosc,
  'Ten sam wpis „Mat: Tukalski Nielubowicz” na spławie jurborskim co w kalendarzyku na 1790; w kalendarzyku na 1788 na tym samym miejscu Joachim Klikowicz – daje datę objęcia urzędu (1788).'
from dokument d where d.klucz = 'polona:kalendarzyk-polityczny:1788-1789';

update ciekawostka set tresc =
  'W kalendarzyku politycznym na rok 1788 spławem jurborskim zarządza jeszcze Joachim Klikowicz, ale w kalendarzykach na lata 1789 i 1790 jest tam już Mateusz – wśród superintendentów ceł królewskich, „na spławie jurborskim”. W Jurborku nad Niemnem, przy granicy z Prusami, pilnował ceł od towarów spławianych rzeką. '
  || 'W kalendarzykach na lata 1791, 1792 i 1793 jest już sekretarzem Komisji Skarbowej Wielkiego Księstwa Litewskiego – urzędnikiem, przez którego ręce przechodziły sprawy całego skarbu Litwy.'
where tytul = 'Od celnika na Niemnie do sekretarza skarbu';
