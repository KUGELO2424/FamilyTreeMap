-- Porcja 157: Lucien Caumeau w prasie polskiej (Kurjer Wileński 1926, Nowy Dziennik 1934);
-- Mateusz Tukalski-Nielubowicz jako sekretarz sejmu 1784 w prasie francuskiej (Gazette de France, Courier de l'Europe).

insert into dokument (klucz, rodzaj, tytul, rok, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:f0e7175f-b505-4b5e-89d7-e34c7c75a1ad:s1', 'gazeta',
   'Kurjer Wileński R. 3, nr 202 (2 IX 1926), s. 1 – ogłoszenie Francuskiego Liceum C. Szydłowskiej „ist. od r. 1922 przy współdziałaniu Delegata rządu francuskiego p. Caumeau”', 1926, 'Wilno', 'polski',
   '{"tekst":"Francuskie Liceum C. Szydłowskiej ist. od r. 1922 przy współdziałaniu Delegata rządu francuskiego p. CAUMEAU, w Wilnie ul. Mickiewicza 11—11. W roku szkolnym 1926—27 zostały otwarte 2 oddziały klasy wstępnej: polski i francuski."}',
   'https://polona.pl/item-view/f0e7175f-b505-4b5e-89d7-e34c7c75a1ad',
   '{/skany/polona_kurjer_wilenski_1926_nr202_s1_caumeau_liceum.jpg}', '2027-01-02 18:44+01', 'browser',
   'Polona, domena publiczna. Adres ul. Mickiewicza 11 to zapewne adres liceum, nie Caumeau.'),
  ('polona:ad58ed60-7cec-4af4-9d8f-1f18af23708d:s4', 'gazeta',
   'Nowy Dziennik R. 17, nr 254 (15 IX 1934), s. 4 – „Jeszcze o pogromie w Constantine”: oświadczenie p.o. generalnego konsula Francji w Jerozolimie M. Caumeau', 1934, 'Kraków', 'polski',
   '{"tekst":"Jerozolima (ŻAT). Pełniący zastępczo funkcje generalnego konsula Francji w Jerozolimie M. Caumeau ogłosił oświadczenie, w którem protestuje przeciwko arabskim pismom, które przedstawiały w fałszywem oświetleniu antyżydowskie wydarzenia w Constantine"}',
   'https://polona.pl/item-view/ad58ed60-7cec-4af4-9d8f-1f18af23708d',
   '{/skany/polona_nowy_dziennik_1934_nr254_s4_caumeau_konsul_jerozolima.jpg}', '2027-01-02 18:46+01', 'browser',
   'Polona, domena publiczna. To samo w „Chwili” nr 5561 (14 IX 1934), s. 1.'),
  ('gallica:bpt6k62690234:f1', 'gazeta',
   'Gazette de France nr 90 (9 XI 1784), s. 1 – „De Pologne, le 12 Octobre 1784”: marszałek sejmu grodzieńskiego Chomiński „désigna le sieur Nielubowicz pour remplir les fonctions de Secrétaire de la Diète”', 1784, 'Paryż', 'francuski',
   '{"tekst":"Les trois premières séances de la Diète assemblée à Grodno … le 4, jour de l''ouverture, on élut le Maréchal; le choix tomba sur le sieur Chominski, Staroste & Nonce de Pinsk; il prêta serment le même jour, & désigna le sieur Nielubowicz pour remplir les fonctions de Secrétaire de la Diète."}',
   'https://gallica.bnf.fr/ark:/12148/bpt6k62690234',
   '{/skany/gallica_gazette_de_france_1784_11_09_nielubowicz_sekretarz_sejmu.jpg}', '2027-01-02 18:40+01', 'api',
   'Gallica, domena publiczna (obraz z IIIF). Ten sam fakt co Dyaryusz sejmu grodzieńskiego 1784.'),
  ('gallica:bpt6k1516526g:f1', 'gazeta',
   'Courier de l''Europe t. 16 nr 37 (5 XI 1784), s. 289 – „Journal de la Diète … à Grodno”: marszałek Chomiński „désigna M. Nielubowicz pour secrétaire de la diète”', 1784, 'Londyn', 'francuski',
   '{"tekst":"M. Chominski, Staroste & Nonce du district de Pinsk, fut nommé à cette fonction; &, après avoir prêté le serment usité, il désigna M. Nielubowicz pour secrétaire de la diète"}',
   'https://gallica.bnf.fr/ark:/12148/bpt6k1516526g',
   '{/skany/gallica_courier_de_l_europe_1784_11_05_nielubowicz_sekretarz_sejmu.jpg}', '2027-01-02 18:40+01', 'api',
   'Gallica, domena publiczna (obraz z IIIF).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.o, x.r, x.p::pewnosc, x.u from dokument d join (values
  ('polona:f0e7175f-b505-4b5e-89d7-e34c7c75a1ad:s1', 'lucien-caumeau', 'wymieniony', 'prawdopodobne', 'Delegat rządu francuskiego w Wilnie, współzałożyciel liceum (1922); Lucien był w misji wileńskiej od 1920 r. – imienia w notce brak'),
  ('polona:ad58ed60-7cec-4af4-9d8f-1f18af23708d:s4', 'lucien-caumeau', 'wymieniony', 'prawdopodobne', 'P.o. konsula generalnego Francji w Jerozolimie IX 1934 – zgodne z karierą z Annuaire diplomatique (Jerozolima 1924–28 i 1931)'),
  ('gallica:bpt6k62690234:f1', 'mateusz-tukalski-nielubowicz', 'sekretarz sejmowy', 'pewne', 'Sekretarz sejmu grodzieńskiego 1784 – zgodne z Dyaryuszem'),
  ('gallica:bpt6k1516526g:f1', 'mateusz-tukalski-nielubowicz', 'sekretarz sejmowy', 'pewne', 'Sekretarz sejmu grodzieńskiego 1784 – zgodne z Dyaryuszem')
) as x(k, o, r, p, u) on d.klucz = x.k;

update osoba set uwagi = uwagi || ' Porcja 157: „Kurjer Wileński” 2 IX 1926 – Francuskie Liceum C. Szydłowskiej w Wilnie założone 1922 „przy współdziałaniu Delegata rządu francuskiego p. Caumeau” (wg Annuaire był wtedy formalnie w Reszcie – możliwe, że działał w Wilnie dłużej albo notka opisuje stan z 1922 r.). „Nowy Dziennik” 15 IX 1934 – p.o. konsula generalnego Francji w Jerozolimie, oświadczenie w sprawie pogromu w Constantine.'
  where id = 'lucien-caumeau';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 157: Gallica (SRU, frazy „Tukalska”, „Nielubowicz”, „Caumeau” + „Tukalska”) – o Marcie nic. Polona „Caumeau”: Kurjer Wileński 1926 (Caumeau jako delegat rządu francuskiego przy liceum w Wilnie, od 1922) i Nowy Dziennik 1934 (Jerozolima) – Marta niewymieniona. Możliwe, że małżonkowie mieszkali w Wilnie ok. 1922 – szukać „Caumeau” w Słowie i Dzienniku Wileńskim (kronika towarzyska), księgi adresowe Wilna 1922–1926.'
  where id = 69;
