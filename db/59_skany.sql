-- Porcja 59 (30.12.2026): skany najważniejszych aktów przodków w linii prostej, trzymane w repo (public/skany/).
-- Pobrane za zgodą właściciela 30.12.2026, pojedynczo, z przerwą 60 s: 14 obrazów z Szukajwarchiwach (AP Radom)
-- i 7 z metryki.genealodzy.pl (Skanoteka PTG). FamilySearch i GenBaza – nie pobieramy.
update dokument d set obrazy = v.obrazy::text[]
from (values
  ('skan:bukowno:1810:U:12',   '{/skany/bukowno_1810_U_12.jpg}'),
  ('skan:bukowno:1810:Z:19',   '{/skany/bukowno_1810_Z_19.jpg}'),
  ('skan:bukowno:1811:U:5',    '{/skany/bukowno_1811_U_5a.jpg,/skany/bukowno_1811_U_5b.jpg}'),
  ('skan:bukowno:1822:M:3',    '{/skany/bukowno_1822_M_3.jpg}'),
  ('skan:bukowno:1823:Z:2',    '{/skany/bukowno_1823_Z_2.jpg}'),
  ('skan:bukowno:1824:Z:14',   '{/skany/bukowno_1824_Z_14.jpg}'),
  ('skan:bukowno:1826:M:11',   '{/skany/bukowno_1826_M_11.jpg}'),
  ('skan:bukowno:1830:M:3',    '{/skany/bukowno_1830_M_3.jpg}'),
  ('skan:bukowno:1843:U:2',    '{/skany/bukowno_1843_U_2.jpg}'),
  ('skan:bukowno:1849:Z:4',    '{/skany/bukowno_1849_Z_4.jpg}'),
  ('skan:bukowno:1869:U:22',   '{/skany/bukowno_1869_U_22.jpg}'),
  ('skan:goryn:1873:U:11',     '{/skany/goryn_1873_U_11.jpg}'),
  ('skan:radom-jan:1898:M:41', '{/skany/radom-jan_1898_M_41.jpg}'),
  ('skan:lewiczyn:1832:M:27',  '{/skany/lewiczyn_1832_M_27.jpg}'),
  ('skan:lewiczyn:1838:U:34',  '{/skany/lewiczyn_1838_U_34.jpg}'),
  ('skan:lewiczyn:1859:M:9',   '{/skany/lewiczyn_1859_M_9.jpg}'),
  ('skan:jasieniec:1861:U:16', '{/skany/jasieniec_1861_U_16.jpg}'),
  ('skan:odechow:1865:Z:23',   '{/skany/odechow_1865_Z_23.jpg}'),
  ('skan:kowala:1893:M:41',    '{/skany/kowala_1893_M_41.jpg}'),
  ('skan:wierzbica:1895:M:44', '{/skany/wierzbica_1895_M_44.jpg}')
) v(klucz, obrazy)
where d.klucz = v.klucz;

-- Literówka w kluczu zatrzyma budowę.
do $$ begin
  if (select count(*) from dokument where cardinality(obrazy) > 0) <> 20 then
    raise exception 'plik 59: skany podpięte do % dokumentów zamiast 20', (select count(*) from dokument where cardinality(obrazy) > 0);
  end if;
end $$;
