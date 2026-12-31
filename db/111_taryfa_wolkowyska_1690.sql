-- Porcja 111 (31.12.2026): taryfa podymnego powiatu wołkowyskiego 1690 (wyd. 1938) – „P. Malcher Nielubowicz z imienia
-- wieczystego Cierechowicz” (parafia międzyrzecka), obok Adama i Wawrzyńca Nielubowiczów w parafii porozowskiej.
-- Pierwszy akt z epoki dla linii wołkowyskiej. Prawosławna encyklopedia (t. 25): rodowe dobra metropolity – Poczapowo,
-- Lachowicze, Mutwica, Nienkowicze. Marszałek lidzki: Bobrowicz też pisze „Mięcisław” – pytanie 81 bez zmian.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('druk:taryfa-wolkowyska-1690', 'druk',
   'Regestr podymnego powiatu wołkowyskiego z r. 1690 (z dodatkami z regestru 1710), wyd. w: Wiadomości Studium Historii Prawa Litewskiego, t. 1 (Wilno 1938), s. 206–261 – „Malcher Nielubowicz z imienia wieczystego Cierechowicz”', 1690, null, 'Międzyrzecz (pow. wołkowyski)', 'Cierechowicze', 'polski',
   '{"malcher":"Dn. 28 Iulii [1690], parafia Międzyrzecka: „P. Malcher Nielubowicz z imienia wieczystego Cierechowicz z swego – dymu 1” (s. 228; w rejestrze 1710 Czerechowicze)","adam":"parafia Porozowska: „P. Adam Nielubowicz z imienia … [nieczytelne]skow” – dymu 1 (s. 235)","wawrzyniec":"27 Iulii, parafia Porozowska: „P. Wawrzyniec Nielub[owicz] z imienia wieczystego Leskow z swego” – dymu 1 (s. 230/237; w R. II „Nielubowicz”)","kontekst":"juramenty od 3 VII do 3 VIII 1690 na sejmiku relacyjnym w Wołkowysku; podstarości Ordyniec, sędzia Siechień, pisarz Olendzki; oryginał w zbiorach Bychowców"}',
   null, 'https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS017134_1938_001', '{}', '2026-12-31 20:10+01', 'browser',
   'Źródło z 1690 r. (domena publiczna); tom z 1938 r. – zapisane tylko fakty z tekstu źródła. Melchior z herbarza 1757 (wnuk wnuka Stefana z pow. wołkowyskiego, dziadek Antoniego ur. 1704) – rzadkie imię, właściwy powiat i czas, więc utożsamienie prawdopodobne. Adam i Wawrzyniec – może bracia lub krewni; herbarz ich nie zna.'),
  ('opracowanie:pravenc-iosif', 'opracowanie',
   'Православная энциклопедия, t. 25 (Moskwa 2010), hasło „Иосиф (Нелюбович-Тукальский)”, s. 638–646 (pravenc.ru, 2015)', 2010, null, null, null, 'rosyjski',
   '{"pochodzenie":"z prawosławnej szlachty pow. pińskiego; syn wojskiego pińskiego, ochrzczony Atanazy (za Niesieckim t. 9 s. 149)","dobra":"rodowe dobra: Poczapowo, Lachowicze, Mutwica i Nienkowicze w pow. pińskim","nienkowicze":"w Nienkowiczach zachował się zrujnowany dwór Nielubowiczów-Tukalskich (za: P. Dubineć, Tajemnici majetku Tukalśkych, Riwnenśka gazeta 2008 nr 692)"}',
   null, 'https://www.pravenc.ru/text/578527.html', '{}', '2026-12-31 20:30+01', 'browser',
   'Utwór chroniony – tylko fakty. Dla dóbr nie podano źródła z epoki; Poczapowo to też tytuł części autobiograficznej powieści Hieronima („Droga do Poczapowa…”, BK 13554). D. Drozd, „Землевладельцы Минской губернии 1861–1900” (2. wyd. 2012) ma hasła Мутвица i Неньковичи z sygnaturami archiwalnymi – do sprawdzenia w książce (prodki.narod.ru).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('druk:taryfa-wolkowyska-1690', 'melchior-tukalski-nielubowicz', 'właściciel', 'prawdopodobne', 'Malcher Nielubowicz, imienie wieczyste Cierechowicze, parafia międzyrzecka, pow. wołkowyski, 1690.'),
  ('opracowanie:pravenc-iosif', 'jozef-tukalski-nielubowicz-metropolita', 'opisany', 'pewne', 'Syn wojskiego pińskiego; rodowe dobra Poczapowo, Lachowicze, Mutwica, Nienkowicze.'),
  ('opracowanie:pravenc-iosif', 'dymitr-nielubowicz-tukalski', 'wymieniony', 'prawdopodobne', 'Bez imienia: wojski piński, ojciec metropolity.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set ur_rok = 1640, ur_okolo = true,
  uwagi = uwagi || ' Porcja 111: w 1690 r. „P. Malcher Nielubowicz” płacił podymne z imienia wieczystego Cierechowicze (parafia Międzyrzecz, pow. wołkowyski) – pierwszy akt z epoki dla tej linii (Wiadomości Studium Historii Prawa Litewskiego t. 1, 1938). Rok urodzenia szacunkowy (wnuk Antoni ur. 1704).'
  where id = 'melchior-tukalski-nielubowicz' and ur_rok is null;

update osoba set uwagi = uwagi || ' Porcja 111: Prawosławna encyklopedia (t. 25) wymienia jako rodowe dobra Poczapowo, Lachowicze, Mutwica i Nienkowicze (pow. piński).'
  where id = 'jozef-tukalski-nielubowicz-metropolita';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 111: Niesiecki-Bobrowicz t. 9 s. 149 także pisze „Mięcisław”; w taryfie wołkowyskiej 1690 są Melchior, Adam i Wawrzyniec Nielubowiczowie (bez marszałka).'
  where id = 81;
