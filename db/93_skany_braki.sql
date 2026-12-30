-- Porcja 93 (30.12.2026, 22:30–): brakujące skany dokumentów – w repo (public/skany/), widoczne na stronie.
-- Prośba właściciela (30.12.2026): „zbieraj kolejne skany, jeżeli gdzieś brakuje”.
-- Polona: 10 stron z obiektów w domenie publicznej (licencja sprawdzana przez skrypt), przez IIIF, przerwa 60 s
--   (badania/pobieranie/polona.mjs, lista polona-braki-1.tsv, dziennik polona-tukalscy.log).
-- Szukajwarchiwach (AP Radom, AGAD): adresy skanów odczytane w przeglądarce z listy skanów jednostki,
--   każdy skan sprawdzony na podglądzie (numer aktu na marginesie), pobrany skryptem pobierz.mjs z przerwą 60 s
--   (lista szukajwarchiwach.tsv). Akty radomskie 1910–1937 były dotąd „tylko oglądane”.
-- Pominięte: opracowanie z 2016 r. (prawa autorskie), drzewo i odpis z 1992 r. w aktach AGAD (j.w.),
--   Gazeta Kaliska 1906 (w bazie tylko adres wyszukiwania), FamilySearch (regulamin), indeksy Geneteki (to nie skany),
--   Metryki PTG – te akty mają już osobne dokumenty ze skanem albo indeks bez obrazu.

update dokument d set obrazy = v.obrazy::text[]
from (values
  ('polona:kuryer-litewski:1825:111',          '{/skany/polona_kuryer_litewski1825_111_s8.jpg}'),
  ('polona:kuryer-litewski:1820:90',           '{/skany/polona_kuryer_litewski1820_90_s7.jpg}'),
  ('polona:kalendarzyk-wilenski:1818:199',     '{/skany/polona_kalendarzyk1818_cdde5a3e_s199.jpg}'),
  ('polona:kalendarzyk-wilenski:1822:270',     '{/skany/polona_kalendarzyk1822_cf344828_s270.jpg}'),
  ('polona:kalendarzyk-wilenski:1825:274',     '{/skany/polona_kalendarzyk1825_e250c4db_s274.jpg}'),
  ('polona:kalendarzyk-wilenski:1828:219',     '{/skany/polona_kalendarzyk1828_9ad72d8b_s219.jpg}'),
  ('polona:dzien:1909:32',                     '{/skany/polona_dzien1909_32_s3.jpg}'),
  ('polona:zychlinski:zlota-ksiega:26:151',    '{/skany/polona_zychlinski1904_r26_s151.jpg}'),
  ('polona:zbior-orzeczen-sn:1927-2:nr112',    '{/skany/polona_orzeczenia_sn1927_5c55fc64_p49.jpg}'),
  ('polona:kurjer-wilenski:1926:202',          '{/skany/polona_kurjer_wilenski1926_202_s1.jpg}'),
  ('skan:radom-jan:1910:U:1422',               '{/skany/radom-jan_1910_U_1422.jpg}'),
  ('skan:radom-jan:1912:U:634',                '{/skany/radom-jan_1912_U_634.jpg}'),
  ('skan:radom-jan:1913:U:51',                 '{/skany/radom-jan_1913_U_51.jpg}'),
  ('skan:radom-jan:1913:M:115',                '{/skany/radom-jan_1913_M_115.jpg}'),
  ('skan:radom-jan:1936:Z:584',                '{/skany/radom-jan_1936_Z_584.jpg}'),
  ('skan:radom-jan:1937:Z:769',                '{/skany/radom-jan_1937_Z_769.jpg}'),
  ('skan:cerekiew:1885:U:143',                 '{/skany/cerekiew_1885_U_143.jpg}'),
  ('geneteka:goryn:1841:U:22',                 '{/skany/goryn_1841_U_22.jpg}'),
  ('geneteka:goryn:1866:M:1',                  '{/skany/goryn_1866_M_1.jpg}'),
  ('agad:1-399-0-468',                         '{/skany/agad_1-399-468_s1.jpg}')
) as v(klucz, obrazy)
where d.klucz = v.klucz;

-- Akty z Gorynia: dotąd tylko indeks Geneteki, teraz skan obejrzany (AP Radom 58/132/0/1/17, skan 7; 58/132/0/1/42, skan 15).
update dokument set uwagi = uwagi || ' Skan obejrzany 30.12.2026: AP Radom 58/132/0/1/17, skan 7, prawa strona – „№ 22 Bierwce, Cielniak Urban”.'
where klucz = 'geneteka:goryn:1841:U:22';
update dokument set uwagi = replace(uwagi, 'Skan w Szukajwarchiwach – nieprzeglądany.', '')
  || ' Skan obejrzany 30.12.2026: AP Radom 58/132/0/1/42, skan 15 – pierwszy akt w „Akta Małżeństw Roku 1866” (Cielniak, Józefa Drożdżówna).'
where klucz = 'geneteka:goryn:1866:M:1';
update dokument set uwagi = replace(uwagi, 'Skan tylko oglądany.', 'Skan zapisany 30.12.2026.')
where klucz in ('skan:radom-jan:1910:U:1422', 'skan:radom-jan:1913:M:115', 'skan:radom-jan:1936:Z:584');
update dokument set uwagi = uwagi || ' Na stronie: pierwsza karta rękopisu z 1817 r. (skan 1); drzewo i odpis maszynowy z 1992 r. bez skanu (prawa autorskie).'
where klucz = 'agad:1-399-0-468';
