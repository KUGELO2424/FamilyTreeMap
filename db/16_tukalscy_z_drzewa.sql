-- Porcja 16: linia Tukalskich-Nielubowiczów według drzewo.txt (aktualizacja właściciela 29.12.2026).
-- Wszystko z wiedzy rodzinnej (pewność 'rodzina'); dokumentów jeszcze brak.

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, uwagi) values
  ('mutwica', 'Mutwica', 'wieś', 'hromada Zarzeczne', 'rejon warasski', 'obwód rówieński (Ukraina)',
   'Мутвиця. W 1902 r. powiat piński, gubernia mińska; w II RP powiat piński, woj. poleskie. Ok. 30 km na południe od Pińska. Miejsce urodzenia Hieronima (drzewo.txt).'),
  ('pinsk', 'Pińsk', 'miasto', null, 'rejon piński', 'obwód brzeski (Białoruś)',
   'W II RP stolica woj. poleskiego. Tu pochowani Stanisław Tukalski-Nielubowicz i Malwina z Jurkowskich (drzewo.txt).');

update osoba set ur_data = '1902-12-10', ur_rok = 1902, ur_okolo = false, ur_miejsce = 'mutwica',
  uwagi = uwagi || ' Według drzewo.txt: ur. 10.12.1902 w Mutwicy; 1913–1914 szkoła Konopczyńskiej (w Kijowie?), 1917 Szkoła Macierzy (Polskiej) w Kijowie, '
       || '1926 ukończył szkołę wyższą w Cieszynie. Syn Stanisława i Anny z d. Skorsak.'
where id = 'hieronim-tukalski-nielubowicz';

update osoba set uwagi = uwagi || ' Według drzewo.txt: Milewscy herbu Ślepowron; Maria możliwe, że urodzona w Radomiu.'
where id = 'maria-tukalska-nielubowicz';

update osoba set uwagi = uwagi || ' Według drzewo.txt urodzony w okolicach Sosnowca.' where id = 'stefan-milewski';
update osoba set uwagi = uwagi || ' Według drzewo.txt urodzona w okolicach Sosnowca.' where id = 'jadwiga-milewska';

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_rok, ur_okolo, zg_rok, uwagi) values
  ('stanislaw-tukalski-nielubowicz', 'Stanisław', 'Tukalski-Nielubowicz', null, 'M', false, '{tukalski}', 'rodzina', null, false, null,
   'Ojciec Hieronima. Według drzewo.txt pochowany w Pińsku. Dat nie znamy; ur. raczej ok. 1860–1880.'),
  ('anna-skorsak', 'Anna', 'Tukalska-Nielubowicz', 'Skorsak', 'K', false, '{tukalski}', 'rodzina', null, false, null,
   'Matka Hieronima. Według drzewo.txt w 1940 r. wywieziona do Kazachstanu i tam zmarła (prawdopodobnie deportacja z 13.04.1940 z woj. poleskiego).'),
  ('wladyslaw-tukalski-nielubowicz', 'Władysław', 'Tukalski-Nielubowicz', null, 'M', false, '{tukalski}', 'rodzina', null, false, null,
   'Ojciec Stanisława. Według drzewo.txt pochowany w Jenkowiczach „na Ukrainie” (miejscowości jeszcze nie zlokalizowaliśmy).'),
  ('malwina-jurkowska', 'Malwina', 'Tukalska-Nielubowicz', 'Jurkowska', 'K', false, '{tukalski}', 'rodzina', null, false, null,
   'Matka Stanisława. Według drzewo.txt z Jurkowskich, pochowana w Pińsku.'),
  ('benedykt-tukalski-nielubowicz', 'Benedykt', 'Tukalski-Nielubowicz', null, 'M', false, '{tukalski}', 'rodzina', null, false, null,
   'Ojciec Władysława (drzewo.txt). Syn Mateusza, więc ur. najpóźniej ok. 1797.'),
  ('paulina-obrien', 'Paulina', 'Tukalska-Nielubowicz', 'O''Brien', 'K', false, '{tukalski}', 'rodzina', null, false, null,
   'Matka Władysława. W drzewo.txt „z domu Obrien(?) (Irlandka)”, pochowana w Jenkowiczach. Nazwisko rodowe niepewne.'),
  ('mateusz-tukalski-nielubowicz', 'Mateusz', 'Tukalski-Nielubowicz', null, 'M', false, '{tukalski}', 'rodzina', 1733, false, 1796,
   'Ojciec Benedykta. Według drzewo.txt żył 1733–1796. Daty pewnie z herbarza lub tradycji rodzinnej; między nim a Hieronimem (ur. 1902) są tylko trzy pokolenia, '
   || 'więc chronologia jest napięta (każde pokolenie po ok. 40 lat). Możliwe, że brakuje jednego pokolenia.');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('hieronim-tukalski-nielubowicz', 'stanislaw-tukalski-nielubowicz', 'rodzina', 'drzewo.txt, aktualizacja 29.12.2026.'),
  ('hieronim-tukalski-nielubowicz', 'anna-skorsak', 'rodzina', 'drzewo.txt, aktualizacja 29.12.2026.'),
  ('stanislaw-tukalski-nielubowicz', 'wladyslaw-tukalski-nielubowicz', 'rodzina', 'drzewo.txt, aktualizacja 29.12.2026.'),
  ('stanislaw-tukalski-nielubowicz', 'malwina-jurkowska', 'rodzina', 'drzewo.txt, aktualizacja 29.12.2026.'),
  ('wladyslaw-tukalski-nielubowicz', 'benedykt-tukalski-nielubowicz', 'rodzina', 'drzewo.txt, aktualizacja 29.12.2026.'),
  ('wladyslaw-tukalski-nielubowicz', 'paulina-obrien', 'rodzina', 'drzewo.txt, aktualizacja 29.12.2026.'),
  ('benedykt-tukalski-nielubowicz', 'mateusz-tukalski-nielubowicz', 'rodzina', 'drzewo.txt, aktualizacja 29.12.2026.');

insert into malzenstwo (a, b, pewnosc, uwagi) values
  ('stanislaw-tukalski-nielubowicz', 'anna-skorsak', 'rodzina', 'Rodzice Hieronima (ur. 1902).'),
  ('wladyslaw-tukalski-nielubowicz', 'malwina-jurkowska', 'rodzina', 'Rodzice Stanisława.'),
  ('benedykt-tukalski-nielubowicz', 'paulina-obrien', 'rodzina', 'Rodzice Władysława.');

insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet) values
  ('hieronim-tukalski-nielubowicz', 'Akt urodzenia (chrztu) Hieronima, 10.12.1902, Mutwica. Do jakiej parafii należała Mutwica?',
   'Geneteka: teren Białoruś i Ukraina (Tukalski, Nielubowicz). Parafia rzymskokatolicka: Pińsk lub najbliższa na południe od Pińska; księgi w NIAB Mińsk lub archiwum w Równem/Brześciu, część na FamilySearch.', 1),
  ('anna-skorsak', 'Deportacja Anny Tukalskiej-Nielubowicz do Kazachstanu w 1940 r.: data, miejsce zesłania, data zgonu.',
   'Indeks Represjonowanych (Ośrodek KARTA/IPN), listy deportowanych z 13.04.1940 z woj. poleskiego, Memoriał. Wymaga zgody właściciela na nowy serwis.', 2),
  ('wladyslaw-tukalski-nielubowicz', 'Gdzie leżą Jenkowicze („na Ukrainie”), w których pochowano Władysława i Paulinę?',
   'Słownik geograficzny Królestwa Polskiego (wersja cyfrowa), mapy WIG 1:100 000 okolic Pińska; możliwe inne brzmienie nazwy.', 2),
  ('mateusz-tukalski-nielubowicz', 'Skąd daty Mateusza (1733–1796) i czy linia Mateusz → Benedykt → Władysław jest kompletna?',
   'Herbarze w domenie publicznej (Uruski, Boniecki, Niesiecki) i akta legitymacji szlachectwa w Heroldii (guberni mińskiej); zapytać rodzinę o źródło dat.', 2),
  ('paulina-obrien', 'Czy Paulina była z domu O''Brien (Irlandka)?',
   'Akt ślubu Benedykta lub akt urodzenia Władysława; herbarze.', 3);

insert into dokument (klucz, rodzaj, tytul, rok, jezyk, tresc, pobrano, tryb_pozyskania, uwagi) values
  ('rodzina:drzewo.txt:2026-12-29:tukalscy', 'relacja rodzinna',
   'Uzupełnienie drzewo.txt: przodkowie Hieronima Tukalskiego-Nielubowicza', 2026, 'polski',
   '{"plik":"drzewo.txt","zmiany":["Hieronim ur. 10.12.1902 Mutwica; szkoły: Konopczyńska 1913-14, Macierz w Kijowie 1917, szkoła wyższa w Cieszynie 1926","Maria z Milewskich herbu Ślepowron, możliwe że Radom","Stefan Milewski i Jadwiga Firniss urodzeni w okolicach Sosnowca","Stanisław, pochowany w Pińsku; Anna z d. Skorsak, wywieziona do Kazachstanu 1940, tam zmarła","Władysław, pochowany w Jenkowiczach na Ukrainie; Malwina z Jurkowskich, pochowana w Pińsku","Benedykt; Paulina z d. Obrien(?) (Irlandka), pochowana w Jenkowiczach","Mateusz, ojciec Benedykta, 1733-1796"]}',
   '2026-12-29 16:15+01', 'rodzina', 'Dopisane przez Grzegorza po zakończeniu gałęzi Szlezyngierów.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, 'rodzina', v.uz
from (values
  ('hieronim-tukalski-nielubowicz', 'wymieniony', 'Data i miejsce urodzenia, szkoły, rodzice.'),
  ('maria-tukalska-nielubowicz', 'wymieniony', 'Herb Ślepowron, możliwe pochodzenie z Radomia.'),
  ('stefan-milewski', 'wymieniony', 'Urodzony w okolicach Sosnowca.'),
  ('jadwiga-milewska', 'wymieniony', 'Urodzona w okolicach Sosnowca.'),
  ('stanislaw-tukalski-nielubowicz', 'wymieniony', 'Ojciec Hieronima, pochowany w Pińsku.'),
  ('anna-skorsak', 'wymieniony', 'Matka Hieronima, deportowana 1940.'),
  ('wladyslaw-tukalski-nielubowicz', 'wymieniony', 'Ojciec Stanisława, pochowany w Jenkowiczach.'),
  ('malwina-jurkowska', 'wymieniony', 'Matka Stanisława, pochowana w Pińsku.'),
  ('benedykt-tukalski-nielubowicz', 'wymieniony', 'Ojciec Władysława.'),
  ('paulina-obrien', 'wymieniony', 'Matka Władysława, „Obrien(?)”.'),
  ('mateusz-tukalski-nielubowicz', 'wymieniony', 'Ojciec Benedykta, 1733–1796.')
) v(osoba, rola, uz)
join dokument d on d.klucz = 'rodzina:drzewo.txt:2026-12-29:tukalscy';
