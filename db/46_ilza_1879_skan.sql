-- Porcja 46 (30.12.2026): skan aktu zgonu Iłża 250/1879 (FamilySearch) – Marianna Klimerowa, wdowa, 90 l., rodzice nieznani, mąż niewymieniony.
insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:ilza:1879:Z:250', 'akt zgonu', 'Akt zgonu Marianny Klimerowej, wdowy, Iłża 1879 (Młyn Wójtowski)', 1879, '250', 'Iłża rzymskokatolicka', 'Młyn Wójtowski', 'rosyjski',
   '{"data_zgonu":"1879-05-25","data_aktu":"1879-05-27","zmarla":"Marianna Klimerowa, wdowa, uboga, 90 l.","rodzice":"imiona nieznane","maz":"nie wymieniony","swiadkowie":["Antoni Ger… (?), 5… l.","Antoni Jastrzębski (?), 5… l."],"skan":"FamilySearch, Iłża Deaths 1874–1883, obraz 464 z 894"}',
   null, '2026-12-30 09:25+01', 'browser',
   'Odczytane ze skanu (badania/skany/1879-ilza-Z-250-marianna-klimer.md). Męża i nazwiska panieńskiego brak – nie rozstrzyga tożsamości.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, 'marianna-wietrzynska', 'zmarła (kandydatka)', 'niepewne',
  'Skan: wdowa, 90 l., Młyn Wójtowski, rodzice nieznani, mąż niewymieniony. Zgodne tylko miejsce i wiek.'
from dokument d where d.klucz = 'skan:ilza:1879:Z:250';

update osoba set uwagi = uwagi || ' Porcja 46: skan aktu 250/1879 (FamilySearch) – wdowa, uboga, 90 l., rodzice nieznani, mąż niewymieniony; tożsamości nie rozstrzyga.'
where id = 'marianna-wietrzynska';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' 30.12.2026 (porcja 46): skan Iłża 250/1879 obejrzany (FamilySearch, Iłża Deaths 1874–1883, obraz 464) – męża brak, rodzice nieznani; nic nowego. Zgonu Karola szukać w księgach zgonów Iłży 1844–1879 (FamilySearch, nieindeksowane? – Geneteka ma Iłżę Z do 1890, Karola brak) lub w Krzyżanowicach.'
where osoba = 'karol-klimer' and status = 'otwarte';
