-- Porcja 67 (30.12.2026, 15:40–): skany i wycinki prasowe o Tukalskich-Nielubowiczach – w repo (public/skany/), widoczne na stronie.
-- Prośba właściciela (30.12.2026): „zapisuj w dokumentach skany, wycinki z gazet … pobrać je na dysk, żeby były widoczne też na stronie”.
-- Polona (Biblioteka Narodowa): tylko obiekty z licencją „Domena Publiczna” (sprawdzane przez skrypt przy każdym obiekcie),
--   po jednej stronie z obiektu, przez IIIF, z przerwą 60 s (badania/pobieranie/polona.mjs, lista polona-tukalscy.tsv, dziennik polona-tukalscy.log).
--   Polona wymaga podania autora i tytułu – są w tytule dokumentu, a podpis skanu na stronie podaje „Biblioteka Narodowa, polona.pl”.
-- Metryki PTG (Skanoteka): dwa akty zgonu z parafii św. Aleksandra w Warszawie (Jan 1909, Leokadia 1911), przyciskiem „Pobierz zdjęcie”,
--   z przerwą 60 s – jak 7 skanów z porcji 59.
-- FamilySearch: NIE pobieramy (regulamin: tylko osobisty użytek, zakaz publikowania na innej stronie) – przy aktach pińskich zostają linki i odczyty.
-- Przy okazji: podpis Mateusza pod Konstytucjami 1784 obejrzany na skanie (s. 35) – dotąd znany tylko z opisu katalogowego BN.

update dokument d set obrazy = v.obrazy::text[]
from (values
  ('polona:c0ca70a3-736e-42c2-b90c-4a7a218e9e5f',        '{/skany/polona_1784_c0ca70a3_s35.jpg}'),
  ('polona:9f52151b-c248-4937-8411-dc1953428c12:s149',   '{/skany/polona_1842_9f52151b_s149.jpg}'),
  ('polona:84d2b646-1e9c-44d0-9f9b-c2f90c47d68f:s820',   '{/skany/polona_1885_84d2b646_s820.jpg}'),
  ('polona:62e3aeff-2195-4506-9ff7-ed39f69eef3e:s3',     '{/skany/polona_1885_62e3aeff_s3.jpg}'),
  ('polona:be2508ad-f5ad-4c6b-befa-6b86d4375e14:s6',     '{/skany/polona_1888_be2508ad_s6.jpg}'),
  ('polona:33d70377-42ec-46e0-ae8b-1d7184ff2003:s129',   '{/skany/polona_1890_33d70377_s129.jpg}'),
  ('polona:d5ae5cf9-161c-4300-9859-ebc9175b3b47:s2',     '{/skany/polona_1890_d5ae5cf9_s2.jpg}'),
  ('polona:7a1a3cbd-3176-4140-b835-50906026bc6d:s10',    '{/skany/polona_1903_7a1a3cbd_s10.jpg}'),
  ('polona:a3c9dca6-bead-4a1d-a8be-f877ae144e4c:s3',     '{/skany/polona_1905_a3c9dca6_s3.jpg}'),
  ('polona:7688d658-0691-496d-872a-d5753c68c59f:s24',    '{/skany/polona_1905_7688d658_s24.jpg}'),
  ('polona:ea603603-4a56-4368-b827-71ca39566023:s9',     '{/skany/polona_1909_ea603603_s9.jpg}'),
  ('polona:4f154285-77e0-4d0d-859f-f01b0b03ee09:s2',     '{/skany/polona_1911_4f154285_s2.jpg}'),
  ('polona:5f0e2c73-7571-402a-b7e5-7b1d71454c75:s5',     '{/skany/polona_1911_5f0e2c73_s5.jpg}'),
  ('polona:3e76e633-64be-4617-acd4-3f04d756c5db:s5',     '{/skany/polona_1911_3e76e633_s5.jpg}'),
  ('polona:f2a6669f-c208-41f0-a262-d48acb2e63e3:s105',   '{/skany/polona_1914_f2a6669f_s105.jpg}'),
  ('polona:ea059128-d4e2-409c-93ae-af348c78e2b2:s91',    '{/skany/polona_1915_ea059128_s91.jpg}'),
  ('polona:01753003-9db0-4ceb-95ac-599bb7d4beac:s5',     '{/skany/polona_1925_01753003_s5.jpg}'),
  ('polona:64f2ca15-67e4-4ddf-b23e-90b7b5e1fcf0:s29',    '{/skany/polona_1925_64f2ca15_s29.jpg}'),
  ('polona:51a85f36-a94d-40c5-bc67-68ab08e21d0a:s16',    '{/skany/polona_1925_51a85f36_s16.jpg}'),
  ('polona:a4cbe7cb-5916-42ff-a603-f131493b4c3c:s11',    '{/skany/polona_1926_a4cbe7cb_s11.jpg}'),
  ('polona:83ecaffe-7121-40bb-b16e-ebf49ba32162:s3',     '{/skany/polona_1927_83ecaffe_s3.jpg}'),
  ('polona:5c55fc64-07fa-42ab-bed5-54439c0a46df:s14',    '{/skany/polona_1927_5c55fc64_s14.jpg}'),
  ('polona:0b3b1763-b3e3-40a0-ba89-939b0140a645:s12',    '{/skany/polona_1927_0b3b1763_s12.jpg}'),
  ('polona:614f6f51-5c86-4ff5-9721-aed510cdba66:s31',    '{/skany/polona_1928_614f6f51_s31.jpg}'),
  ('polona:2ccdbb9f-8d28-4612-b330-3601028d968c:s25',    '{/skany/polona_1932_2ccdbb9f_s25.jpg}'),
  ('polona:c50123e5-dd6d-4040-992c-44ddd0d07467:s9',     '{/skany/polona_1933_c50123e5_s9.jpg}'),
  ('polona:cb6dd13c-956a-4cc7-8927-08abce4fc4f5:s13',    '{/skany/polona_1937_cb6dd13c_s13.jpg}'),
  ('polona:679b16c4-6e59-4e45-bfdd-97b06e177ac9:s10',    '{/skany/polona_1939_679b16c4_s10.jpg}'),
  ('polona:1c1382b9-33ae-42a7-b140-7833bf49843f:s3',     '{/skany/polona_1942_1c1382b9_s3.jpg}'),
  ('metryki:9214d:531:575',                              '{/skany/warszawa-aleksander_1909_Z_575.jpg}'),
  ('metryki:9214d:533:187',                              '{/skany/warszawa-aleksander_1911_Z_187.jpg}')
) v(klucz, obrazy)
where d.klucz = v.klucz;

-- Konstytucje 1784: podpis obejrzany na skanie.
update dokument set
  url = 'https://polona.pl/item-view/c0ca70a3-736e-42c2-b90c-4a7a218e9e5f?page=21',
  tresc = tresc || '{"podpis_na_skanie": "s. 35, pod listą deputacji: „MATEUSZ TUKALSKI NIELUBOWICZ, Sekr. Seymowy.” (pod nim odręczny podpis marszałka i pieczęć)", "marszalek": "Xawery Chomiński, starosta i poseł piński, marszałek sejmowy"}'::jsonb,
  uwagi = 'Podpis odczytany ze skanu 30.12.2026 (skan 22, s. 34–35; strona 36 to rejestr konstytucji). Wcześniej znany tylko z opisu katalogowego BN.'
where klucz = 'polona:c0ca70a3-736e-42c2-b90c-4a7a218e9e5f';

update dowod set uzasadnienie = 'Na s. 35 drukowany podpis „Mateusz Tukalski Nielubowicz, Sekr. Seymowy” (obejrzany na skanie). Imię, podwójne nazwisko i urząd zgadzają się z Uruskim i Czeppe.'
where osoba = 'mateusz-tukalski-nielubowicz'
  and dokument = (select id from dokument where klucz = 'polona:c0ca70a3-736e-42c2-b90c-4a7a218e9e5f');
