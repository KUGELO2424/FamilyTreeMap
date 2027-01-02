-- Porcja 139 (2.01.2027): bracia Antoniego (1704–1784) i linia Walentego, cześnika żytomierskiego.
-- Czeppe 2024, s. 316 (przyp. 137–139): Antoni miał braci Rocha i Ignacego (potomstwo nieznane) oraz Walentego, cześnika
-- żytomierskiego, zmarłego przed 1761 r.; z małżeństwa Walentego z Agatą z Wysockich dwaj synowie – Tadeusz Tomasz
-- (zm. ok. 1800) i Kazimierz; ich liczni potomkowie („panowie Nielubowicze”) związani z pow. słonimskim, chrzczeni
-- w Nieświeżu (kościół św. Michała) – NGAB f. 319 op. 2 nr 2225 (akta Mińskiego Zgromadzenia Deputatów Szlacheckich)
-- i op. 1 nr 36. Niesiecki-Bobrowicz t. 9 s. 149 i Uruski t. 12 s. 91: synowie Stanisława, cześnika pińskiego –
-- Antoni, Walenty, Roch, Julian (Walenty w 1748 r.).
-- Andrzej, rotmistrz nowogródzki (porcja 138), kupujący w Mińsku w 1836 r., pasuje do tej linii (woj. nowogródzkie
-- obejmowało Nieśwież i Słonim; akta linii Walentego są w mińskim archiwum szlacheckim) – tylko hipoteza.

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, ur_rok, ur_okolo, zg_rok, zg_okolo, zyje, rod, pewnosc, uwagi) values
  ('walenty-tukalski-nielubowicz', 'Walenty', 'Tukalski-Nielubowicz', null, 'M', 1710, true, 1760, true, false, '{tukalski}', 'prawdopodobne',
   'Syn Stanisława, cześnika pińskiego, brat Antoniego (1704–1784). Cześnik żytomierski (Czeppe; w spisach urzędników nie występuje); wymieniony w 1748 r. (Uruski t. 12 s. 91), nie żył już w 1761 r. Żona Agata z Wysockich; synowie Tadeusz Tomasz (zm. ok. 1800) i Kazimierz. Jego liczni potomkowie – „panowie Nielubowicze” z pow. słonimskiego, chrzczeni w Nieświeżu – są w aktach mińskiego zgromadzenia szlacheckiego (NGAB f. 319 op. 2 nr 2225). Rok urodzenia i śmierci szacunkowe.'),
  ('agata-wysocka', 'Agata', 'Tukalska-Nielubowicz', 'Wysocka', 'K', 1715, true, null, false, false, '{tukalski}', 'prawdopodobne',
   'Żona Walentego, cześnika żytomierskiego; matka Tadeusza Tomasza i Kazimierza (Czeppe 2024, s. 316, za NGAB f. 319 op. 2 nr 2225). Rok urodzenia szacunkowy.'),
  ('tadeusz-tomasz-tukalski-nielubowicz', 'Tadeusz Tomasz', 'Tukalski-Nielubowicz', null, 'M', 1740, true, 1800, true, false, '{tukalski}', 'prawdopodobne',
   'Syn Walentego i Agaty z Wysockich, zm. ok. 1800 r. (Czeppe 2024, s. 316). Potomkowie w pow. słonimskim, chrzczeni w Nieświeżu. Może ojciec albo dziad Andrzeja, rotmistrza nowogródzkiego (1836) lub Aloizego, regenta mińskiego (1823–1829) – niesprawdzone (pytania 82 i 92). Rok urodzenia szacunkowy.'),
  ('kazimierz-tukalski-nielubowicz-xviii', 'Kazimierz', 'Tukalski-Nielubowicz', null, 'M', 1745, true, null, false, false, '{tukalski}', 'prawdopodobne',
   'Syn Walentego i Agaty z Wysockich (Czeppe 2024, s. 316). Nie mylić z Kazimierzem (ur. 1878), właścicielem Nieńkowicz. Rok urodzenia szacunkowy (ojciec nie żył w 1761 r.).'),
  ('roch-tukalski-nielubowicz', 'Roch', 'Tukalski-Nielubowicz', null, 'M', 1710, true, null, false, false, '{tukalski}', 'prawdopodobne',
   'Syn Stanisława, cześnika pińskiego, brat Antoniego (Niesiecki-Bobrowicz t. 9 s. 149; Czeppe 2024, s. 316). Potomstwo nieznane. Rok urodzenia szacunkowy.');

insert into malzenstwo (a, b, rok, kolejnosc_b, pewnosc, uwagi) values
  ('walenty-tukalski-nielubowicz', 'agata-wysocka', null, null, 'prawdopodobne', 'Czeppe 2024, s. 316 (NGAB f. 319 op. 2 nr 2225).');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('walenty-tukalski-nielubowicz', 'stanislaw-tukalski-nielubowicz-czesnik', 'prawdopodobne', 'Niesiecki-Bobrowicz t. 9 s. 149 i Uruski t. 12 s. 91 – synowie Stanisława: Antoni, Walenty, Roch, Julian; Czeppe: Walenty bratem Antoniego.'),
  ('roch-tukalski-nielubowicz', 'stanislaw-tukalski-nielubowicz-czesnik', 'prawdopodobne', 'Niesiecki-Bobrowicz t. 9 s. 149; Czeppe: Roch bratem Antoniego.'),
  ('tadeusz-tomasz-tukalski-nielubowicz', 'walenty-tukalski-nielubowicz', 'prawdopodobne', 'Czeppe 2024, s. 316.'),
  ('tadeusz-tomasz-tukalski-nielubowicz', 'agata-wysocka', 'prawdopodobne', 'Czeppe 2024, s. 316.'),
  ('kazimierz-tukalski-nielubowicz-xviii', 'walenty-tukalski-nielubowicz', 'prawdopodobne', 'Czeppe 2024, s. 316.'),
  ('kazimierz-tukalski-nielubowicz-xviii', 'agata-wysocka', 'prawdopodobne', 'Czeppe 2024, s. 316.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('rcin:263024:czeppe', 'walenty-tukalski-nielubowicz', 'wymieniony', 'prawdopodobne', 's. 316: brat Antoniego, cześnik żytomierski, nie żył w 1761 r.; żona Agata z Wysockich, synowie Tadeusz Tomasz i Kazimierz.'),
  ('rcin:263024:czeppe', 'agata-wysocka', 'żona', 'prawdopodobne', 's. 316.'),
  ('rcin:263024:czeppe', 'tadeusz-tomasz-tukalski-nielubowicz', 'syn', 'prawdopodobne', 's. 316: zm. ok. 1800.'),
  ('rcin:263024:czeppe', 'kazimierz-tukalski-nielubowicz-xviii', 'syn', 'prawdopodobne', 's. 316.'),
  ('rcin:263024:czeppe', 'roch-tukalski-nielubowicz', 'wymieniony', 'prawdopodobne', 's. 316: brat Antoniego, potomstwo nieznane.'),
  ('polona:9f52151b-c248-4937-8411-dc1953428c12:s149', 'walenty-tukalski-nielubowicz', 'syn', 'prawdopodobne', 'Synowie Stanisława: Antoni, Walenty, Roch, Julian.'),
  ('polona:9f52151b-c248-4937-8411-dc1953428c12:s149', 'roch-tukalski-nielubowicz', 'syn', 'prawdopodobne', 'Synowie Stanisława: Antoni, Walenty, Roch, Julian.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set
  uwagi = uwagi || ' Porcja 139: według Czeppe potomkowie Walentego, brata Antoniego (1704–1784), żyli w pow. słonimskim (woj. nowogródzkie), chrzczeni w Nieświeżu, a ich akta są w mińskim archiwum szlacheckim (NGAB f. 319 op. 2 nr 2225) – Andrzej pasuje do tej linii (wnuk Walentego, syn Tadeusza Tomasza lub Kazimierza?), ale to tylko hipoteza.'
  where id = 'andrzej-tukalski-nielubowicz-rotmistrz';

update pytanie set
  jak_sprawdzic = jak_sprawdzic || ' Porcja 139: najbardziej obiecujące – NGAB f. 319 op. 2 nr 2225, s. 6, 42–43v (potomkowie Walentego, za Czeppe).'
  where id = 92;
