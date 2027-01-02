-- Porcja 150 (2.01.2027): Lucien Caumeau, drugi mąż Marty z Tukalskich-Nielubowiczów (pytanie 69).
-- Gallica (API SRU + ContentSearch; strony tekstowe za weryfikacją Cloudflare – nie obchodzone, obraz IIIF dostępny):
-- Annuaire diplomatique et consulaire 1926 s. 209 i 1938 s. 240 – „Caumeau (Lucien-Gaston-Célestin), né le 7 juin 1888”,
-- drogman MSZ Francji; „en mission à Vilna, 8 août 1920” – tłumaczy, skąd znał Martę (ślub w Paryżu 26 VI 1922).
-- Ten sam konsul: imię Lucien + stanowisko konsularne + Wilno 1920 + lata zgodne → prawdopodobne.
-- Przebieg: Tanger 1911, Tebriz 1913, Konstantynopol 1914, Sofia 1914, Bukareszt 1915, Moskwa 1917, Warszawa (nie objął) 1917,
-- Samara 1918, Syberia 1919, Wilno 1920, Rescht 1921, Jerozolima i Zanzibar 1924, Asunción 1929, Légion d'honneur 23 II 1930,
-- Kair 1930, Jerozolima 1931, Bahia 1934; 1941 nadal w służbie.
-- Rodzina w Troyes (La Tribune de l'Aube 15 IX 1930: „Caumeau est Troyen, ancien élève du Lycée de Troyes”): ojciec Honoré-Nicolas
-- Caumeau, kierownik biura Compagnie des Chemins de fer de l'Est, nauczyciel rysunku (zm. III 1943), matka Laure-Berthe-Octavie
-- z d. Croisez (zm. 1944). W podziękowaniach po pogrzebach 1943–1944 wymieniony sam „M. Lucien Caumeau, consul de France” –
-- bez żony (tylko wskazówka: Marta mogła już nie żyć albo małżeństwo się rozpadło).
-- Nic o Marcie: SRU „Caumeau” + „Nielubowicz”/„Tukalska”/„Chrzanowska” – 0 (poza fałszywym trafieniem).

insert into dokument (klucz, rodzaj, tytul, rok, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('gallica:bd6t51006642f:f238', 'opracowanie',
   'Annuaire diplomatique et consulaire de la République française 1938, s. 240: przebieg służby Luciena-Gastona-Célestina Caumeau', 1938, 'Paryż', 'francuski',
   '{"tekst":"Caumeau (Lucien-Gaston-Célestin), né le 7 juin 1888; élève breveté de l''École des langues orientales vivantes (arabe oriental, persan, turc); licencié en droit; … détaché à Moscou, 27 avril 1917; chargé des fonctions d''attaché de chancellerie à Varsovie (non installé), 24 mars 1917; … drogman, 4 février 1919; en mission à Vilna, 8 août 1920; chargé du consulat de Recht, 30 décembre 1921; à la disposition, 20 avril 1923; … chargé du consulat de l''Assomption, 1er janvier 1929; chevalier de la Légion d''honneur, 23 février 1930; … chargé du Consulat de Bahia, 29 juillet 1934; secrétaire-interprète O. de 1re classe, 15 mai 1936."}',
   'https://gallica.bnf.fr/ark:/12148/bd6t51006642f/f238.item',
   '{/skany/gallica_annuaire_diplomatique_1938_s240_caumeau.jpg}', '2027-01-02 17:30+01', 'api',
   'Wydawnictwo urzędowe MSZ Francji (1938) – Gallica, domena publiczna. To samo w roczniku 1926 s. 209 (bd6t59911391, f184).'),
  ('gallica:bpt6k2807177c:s2', 'gazeta',
   'La Tribune de l''Aube, 15 IX 1930, s. 2: „Le ruban rouge” – Lucien Caumeau, konsul, kawalerem Legii Honorowej; „Caumeau est Troyen”', 1930, 'Troyes', 'francuski',
   '{"tekst":"…nous relevons la nomination au grade de chevalier de M. Lucien Caumeau, consul de France et chargé d''affaires… Caumeau est Troyen et ancien élève du Lycée de Troyes…"}',
   'https://gallica.bnf.fr/ark:/12148/bpt6k2807177c/f2.item', '{}', '2027-01-02 17:30+01', 'api',
   'Fragment z Gallica ContentSearch (OCR), skanu nie pobierano.'),
  ('gallica:bpt6k2695792h:s2', 'gazeta',
   'La Tribune de l''Est, 6 III 1943, s. 1–2: pogrzeb Honoré-Nicolasa Caumeau w Troyes; rodzina, w tym „M. Lucien Caumeau, consul de France”', 1943, 'Troyes', 'francuski',
   '{"tekst":"On est prié d''assister aux obsèques de M. Honoré-Nicolas Caumeau, chef de bureau en retraite de la Cie des Chemins de Fer de l''Est, ancien Professeur de Dessin, Officier de l''Instruction publique… [rodzina:] veuve Caumeau … M. Lucien Caumeau, consul de France, M. Auguste Launay…"}',
   'https://gallica.bnf.fr/ark:/12148/bpt6k2695792h/f2.item', '{}', '2027-01-02 17:30+01', 'api',
   'Fragment OCR z ContentSearch (też nr z 18 III 1943 i 2 III 1944 – podziękowania po pogrzebie ojca i matki). Marty brak.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz from dokument d join (values
  ('gallica:bd6t51006642f:f238', 'lucien-caumeau', 'wzmianka', 'prawdopodobne',
   'Francuski drogman i konsul Lucien Caumeau, ur. 7 VI 1888, w 1920 na misji w Wilnie – zgodne imię, zawód (konsul) i związek z Wilnem z notatką o ślubie z Martą 1922.'),
  ('gallica:bpt6k2807177c:s2', 'lucien-caumeau', 'wzmianka', 'prawdopodobne',
   'Pochodził z Troyes; Legia Honorowa 1930.'),
  ('gallica:bpt6k2695792h:s2', 'lucien-caumeau', 'wzmianka', 'prawdopodobne',
   'Syn Honoré-Nicolasa Caumeau (zm. 1943) i Laure-Berthe-Octavie z Croisezów (zm. 1944), Troyes.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set ur_data = '1888-06-07', ur_rok = 1888,
  uwagi = uwagi || ' Porcja 150 (Gallica): Lucien-Gaston-Célestin Caumeau, ur. 7 VI 1888 (Troyes – „Troyen”), absolwent École des langues orientales (arabski, perski, turecki) i prawa; drogman i konsul MSZ Francji: Tanger 1911, Tebriz 1913, Konstantynopol 1914, Sofia, Bukareszt, Moskwa 1917, Samara 1918, Syberia 1919, misja w Wilnie od 8 VIII 1920, Rescht (Persja) 1921–1923, Jerozolima i Zanzibar 1924–1928, Asunción 1929, Kair 1930, Jerozolima 1931, Bahia 1934, w służbie jeszcze 1941; Legia Honorowa 1930. Rodzice: Honoré-Nicolas Caumeau (zm. 1943) i Laure-Berthe-Octavie Croisez (zm. 1944). Identyfikacja z mężem Marty – prawdopodobna. Delegatem w Wilnie 1922–1926 (Kurjer Wileński) raczej nie był: w 1924–1928 był w Zanzibarze.'
  where id = 'lucien-caumeau';

insert into pobyt (osoba, miejsce, rok_od, rok_do, rodzaj, opis, pewnosc, zrodlo) values
  ('lucien-caumeau', 'wilno', 1920, 1921, 'praca', 'drogman MSZ Francji „en mission à Vilna”', 'prawdopodobne', 'porcja 150, Annuaire diplomatique 1926 i 1938');

update osoba set uwagi = uwagi || ' Porcja 150: drugi mąż to prawdopodobnie Lucien-Gaston-Célestin Caumeau (ur. 1888, Troyes), drogman i konsul francuski, w 1920 na misji w Wilnie – tam zapewne poznali się z Martą. Życie po ślubie szło jego placówkami (Rescht, Jerozolima, Zanzibar, Asunción, Kair, Bahia). W nekrologach jego rodziców (Troyes 1943–1944) Marty brak.'
  where id = 'marta-tukalska-nielubowicz';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 150: Gallica – Lucien Caumeau (ur. 7 VI 1888) w Annuaire diplomatique 1926/1938 (misja w Wilnie 1920, potem Persja, Palestyna, Zanzibar, Paragwaj, Egipt, Brazylia). O Marcie nic. Dalej: akt ślubu w Paryżu 26 VI 1922 (Archives de Paris, état civil – merostwo dzielnicy), dossier personnel Caumeau w Archives diplomatiques (La Courneuve) – żona, dzieci; akt zgonu Luciena (wzmianka marginalna na akcie urodzenia, Troyes 1888).'
  where id = 69;
