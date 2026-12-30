-- Porcja 82 (30.12.2026): Droblin – majątek Aleksandra i Heleny T.-N. w 1911 („w ziemi siedleckiej”, Kurjer Warszawski 293/1911).
-- Identyfikacja (Polona, 30.12.2026): wieś Droblin w parafii Leśna (Podlaska) – Gazeta Świąteczna 2074/1920 („we wsi Droblinie,
-- w parafji Leśnej”); poczta „przez Białą Siedlecką w Droblinie” (Kraj 1901–1902, Słowo 1904); gmina Witulin, powiat konstantynowski
-- (Lubelski Dziennik Wojewódzki 1930). Dziś: gmina Leśna Podlaska, powiat bialski, woj. lubelskie.
-- W 1901–1902 w Droblinie ogłaszała się „W-na Przesmycka” – Tukalscy nabyli (albo dzierżawili) majątek najpewniej po 1902 r.
-- Księgi parafii Leśna z 1911 r. nie są dostępne online: Metryki PTG (powiat bialski) – tylko Janów Podlaski 1664–1774;
-- Geneteka (lubelskie) nie ma parafii Leśna; Geneteka S lubelskie: Chrzanowski × Tukalska 1905–1915 – 0, Tukalska 1900–1925 – 0.
-- FamilySearch (Pińsk, 4158550): Марта Нелюбович, ojciec Александр – 0 (Marta urodziła się zapewne w Pińsku jak Irena 1890, ale indeks jej nie zna).

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, parafia, lat, lon, polozenie_zrodlo, uwagi) values
  ('droblin', 'Droblin', 'wieś i majątek', 'Leśna Podlaska', 'bialski', 'lubelskie', null, 52.13893, 22.97606, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-30: node/2110402383 (zapytanie „Droblin, gmina Leśna Podlaska”, odpowiedź w badania/nominatim/droblin.json)',
   'Ok. 5 km na zachód od Leśnej Podlaskiej. W 1911 r. majątek Aleksandra i Heleny z Młodzianowskich Tukalskich-Nielubowiczów („właścicieli Droblina w ziemi siedleckiej”, Kurjer Warszawski 293/1911). Parafia rzymskokatolicka Leśna (Gazeta Świąteczna 2074/1920); w okresie międzywojennym gmina Witulin, powiat konstantynowski; poczta Biała Siedlecka. W 1901–1902 ogłaszała się tu „W-na Przesmycka”.');

update malzenstwo set uwagi = uwagi || ' Droblin (dom panny młodej) leżał w parafii Leśna Podlaska – jej księgi z 1911 r. nie są online (Metryki, Geneteka – brak), więc akt trzeba zamówić w archiwum parafialnym lub AP Lublin.'
where a = 'rafal-chrzanowski' and b = 'marta-tukalska-nielubowicz';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' 30.12.2026 (porcja 82): Droblin = wieś w parafii Leśna (Podlaska), pow. bialski. Księgi Leśnej z 1911 r. – nie ma ich na Metrykach ani w Genetece; zapytać AP Lublin / archiwum parafii Leśna Podlaska (decyzja użytkownika). Zostaje parafia Skaszewa (pow. pułtuski).'
where id = 69;
