-- Porcja 32 (29.12.2026, ok. 21:30–21:40): skan wpisu o zgonie Leokadii w księdze zgonów parafii rzymskokatolickiej w Pińsku
-- (FamilySearch, kolekcja 4158550, film 007766806, obraz 506, akt 44/1911). Odczyt: badania/skany/1911-familysearch-zgon-leokadii.md.
-- Wynik: Leokadia Iwanówna z Mogilnickich (?), wdowa, 73 l., zm. 5 (18) V 1911 w Warszawie, pochowana w grobowcu rodzinnym
-- na cmentarzu przy majątku Nienkowicze; „zostawiła synów: Aleksandra i Kazimierza”.
-- => Aleksander (ojciec Ireny, Planta-Murowana) to syn Jana Antoniego i Leokadii, brat Kazimierza z Nienkowicz.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('familysearch:007766806:506:44', 'akt zgonu',
   'Akt zgonu (pochówku) nr 44/1911, parafia rzymskokatolicka w Pińsku: Leokadia Tukalska-Nielubowicz z Mogilnickich', 1911, '44', 'Pińsk rzymskokatolicka', 'Pińsk', 'rosyjski',
   '{"zgon":"5 (18) V 1911, Warszawa, ze starczego wyczerpania; opatrzona sakramentami (?)","zmarla":"Leokadia Iwanówna Tukalska-Nielubowicz z Mogilnickich (?) („урожденная Могилинская (?)”)","stan":"szlachcianka powiatu pińskiego gub. mińskiej, wdowa","wiek":73,"pozostawila":"synów: Aleksandra i Kazimierza","pochowek":"ks. St. Wojtik (?), w grobowcu rodzinnym na cmentarzu przy majątku Nienkowicze, pow. piński, gub. mińska (data pochówku nieodczytana)","indeks_familysearch":"6VS2-ZX5V: Леокадия Ивановна Тукальская-Нелюбович, 73 l., zm. 18 мая 1911","film":"007766806, zdjęcie 506, lewa strona, akt 44"}',
   'https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSM4-89GB-Y', '2026-12-29 21:33+01', 'browser',
   'Odczytane ze skanu. Wpis pińskiej parafii o pochówku zmarłej w Warszawie (akt warszawski 187/1911 św. Aleksandra). Wymienia synów Aleksandra i Kazimierza – rozstrzyga pochodzenie Aleksandra.');

update dokument set uwagi = uwagi || ' 29.12.2026 (porcja 32): skan odczytany – zob. familysearch:007766806:506:44.'
where klucz = 'familysearch-indeks:6VS2-ZX5V';

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('aleksander-tukalski-nielubowicz', 'leokadia-mogilnicka', 'pewne',
   'Akt 44/1911 Pińsk (skan): Leokadia, wdowa, „оставила сыновей: Александра и Казимира”. Zgodne z chrztem Ireny 1891 (chrzestni Jan Antoni i Leokadia).'),
  ('aleksander-tukalski-nielubowicz', 'jan-tukalski-nielubowicz', 'prawdopodobne',
   'Syn Leokadii (akt 44/1911 Pińsk), noszący nazwisko Tukalski-Nielubowicz; jedynym znanym mężem Leokadii jest Jan Antoni. Akt urodzenia Aleksandra nieznany.');

update osoba set zg_data = '1911-05-18', zg_rok = 1911,
  uwagi = uwagi || ' 29.12.2026 (porcja 32, skan aktu 44/1911 Pińsk): zm. 5 (18) V 1911 w Warszawie ze starczego wyczerpania, 73 l. (czyli ur. ok. 1838), wdowa; pochowana w grobowcu rodzinnym na cmentarzu przy majątku Nienkowicze; zostawiła synów Aleksandra i Kazimierza.'
where id = 'leokadia-mogilnicka';

update osoba set
  uwagi = uwagi || ' 29.12.2026 (porcja 32): syn Leokadii z Mogilnickich (i Jana Antoniego), brat Kazimierza z Nienkowicz – akt 44/1911 Pińsk („оставила сыновей: Александра и Казимира”); żył w V 1911.'
where id = 'aleksander-tukalski-nielubowicz';

update osoba set
  uwagi = uwagi || ' 29.12.2026 (porcja 32): brat Aleksandra (akt zgonu matki 44/1911 Pińsk).'
where id = 'kazimierz-tukalski-nielubowicz';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('familysearch:007766806:506:44', 'leokadia-mogilnicka', 'zmarła', 'pewne', 'Akt zgonu, odczytany ze skanu.'),
  ('familysearch:007766806:506:44', 'aleksander-tukalski-nielubowicz', 'syn zmarłej', 'pewne', '„сыновей: Александра…”.'),
  ('familysearch:007766806:506:44', 'kazimierz-tukalski-nielubowicz', 'syn zmarłej', 'pewne', '„…и Казимира”.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (porcja 32): ROZSTRZYGNIĘTE dla Aleksandra – syn Jana Antoniego i Leokadii (akt 44/1911 Pińsk), brat Kazimierza. Zostają: Antoni (Planta-Murowana – może syn Aleksandra), Władysław z Wieszni (1927) i Anna z Wieszni (1914).'
where id = 48;
