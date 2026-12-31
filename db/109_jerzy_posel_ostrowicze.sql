-- Porcja 109 (31.12.2026): Jerzy Nielubowicz-Tukalski – poseł powiatu pińskiego 1648 (Volumina legum, Elektorów poczet);
-- „Procedencyja Tukalskich Nielubowiczów” z herbarza 1757 (najstarsze opracowanie genealogii rodu);
-- położenie Ostrowicz (Астравічы, sielsowiet Porochońsk, rejon piński).

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, kraj, lat, lon, polozenie_zrodlo, uwagi) values
  ('ostrowicze', 'Ostrowicze', 'wieś (dawniej majątek)', 'sielsowiet Porochońsk', 'rejon piński', 'obwód brzeski', 'Białoruś', 52.16375, 26.37144,
   'Nominatim (© OpenStreetMap, ODbL), 2026-12-31: relation/7467278 (Астравічы / Островичи)',
   'Majątek Jerzego Nielubowicza-Tukalskiego w 1648 r. (AVAK t. 18 nr 308: kłusownictwo bobrów „w gruncie ostrowickim”). Utożsamienie pewne z położenia: wsie z aktu – Wyłazy (ok. 4 km na płn.), Sosna (ok. 9 km), cerkiew w Porochońsku (ok. 8 km) – leżą tuż obok. Ok. 20 km na wschód od Pińska; Mutwica leży ok. 40 km na południe.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('druk:elektorow-poczet-1845:nielubowicz', 'druk',
   'O. Pietruski, Elektorów poczet którzy niegdyś głosowali na elektów Jana Kazimierza roku 1648, Jana III roku 1674, Augusta II roku 1697 i Stanisława Augusta roku 1764 (Lwów 1845): „Nielubowicz Tukalski Jerzy, poseł powiatu Pińskiego”', 1648, null, null, 'Pińsk', 'polski',
   '{"wpis":"Nielubowicz Tukalski Jerzy, poseł powiatu Pińskiego","obok":"Nielubowicz Jan Kazimierz (woj. nowogródzkie)","volumina_legum":"w Volumina legum (przedruk 1859) dwukrotnie wśród posłów 1648: „Ierzy Nielubowicz Tukalski, Poseł Powiatu Pińskiego” – obok Adama Brzeskiego, stolnika i podstarościego pińskiego, i Jana Krzywieckiego"}',
   null, 'https://archive.org/details/elektorow-poczet-ktorzy-niegdys-glos', '{}', '2026-12-31 18:45+01', 'browser',
   'Druk z 1845 r. (domena publiczna). Volumina legum – archive.org/details/volumina-legum (pełny tekst). Herbarz z 1757 r. przypisuje udział w konwokacji 1648 „Grzegorzowi” Nielubowiczowi Tukalskiemu, powołując się na Volumina legum, gdzie stoi „Ierzy” – „Grzegorz” to zapewne błąd herbarza.'),
  ('druk:herbarz-wielu-domow-1757:tukalscy', 'druk',
   'Herbarz wielu domów Korony Polskiej y W. X. Litewskiego… (1757), „Procedencyja Tukalskich Nielubowiczów herbu Kościesza, w Lidzkim, Pińskim, Wołkowyskim Powiecie y Nowogrodzkim Województwie”', 1757, null, null, null, 'polski',
   '{"poczatek":"Niesiecki t. 3 i t. 4 fol. 402: Grzegorz [=Jerzy] Nielubowicz Tukalski, pow. piński, 1648 na konwokacji (Volumina legum)","linia_wolkowyska":"dwóch braci Tukalskich Nielubowiczów h. Kościesza: starszy Mieczysław (?) – marszałek lidzki, 12 córek; młodszy Stefan – fortuna w pow. wołkowyskim; syn Stefana – Bartłomiej, dalej Lenart, Melchior × Rodziewiczówna (pow. oszmiański), Stanisław i synowie w regimencie dragonii","linia_pinska":"„W Pińskim Powiecie byli Nielubowiczowie, z których był jeden Woyskim Pińskim, miał syna … Metropolitę Kijowskiego” (za Niesieckim t. ? fol. 91 – Tukalski metropolita kijowski 1664)"}',
   null, 'https://archive.org/details/jbc.bj.uj.edu.pl.NDIGSTDR016171', '{}', '2026-12-31 18:40+01', 'browser',
   'Druk z 1757 r. (domena publiczna; skan Jagiellońskiej Biblioteki Cyfrowej w Internet Archive). OCR słaby (długie s, łamania) – imiona odczytane w przybliżeniu. To najstarsze znane opracowanie, z którego czerpał Niesiecki-Bobrowicz (t. 9, 1842) dla linii Stefan → Bartłomiej → Lenart → Melchior → Stanisław. Herbarz wyraźnie oddziela linię wołkowyską od pińskiej (wojski piński, ojciec metropolity) i nie podaje, jak się łączą.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('druk:elektorow-poczet-1845:nielubowicz', 'jerzy-nielubowicz-tukalski', 'wymieniony', 'pewne', 'Poseł powiatu pińskiego 1648 (konwokacja i elekcja Jana Kazimierza).'),
  ('druk:herbarz-wielu-domow-1757:tukalscy', 'jerzy-nielubowicz-tukalski', 'wymieniony', 'prawdopodobne', '„Grzegorz Nielubowicz Tukalski” z pow. pińskiego na konwokacji 1648 – w Volumina legum, na które herbarz się powołuje, stoi Jerzy.'),
  ('druk:herbarz-wielu-domow-1757:tukalscy', 'bartlomiej-tukalski-nielubowicz', 'wymieniony', 'pewne', 'Syn Stefana z linii wołkowyskiej – najstarsze opracowanie tej linii.'),
  ('druk:herbarz-wielu-domow-1757:tukalscy', 'dymitr-nielubowicz-tukalski', 'wymieniony', 'prawdopodobne', 'Bez imienia: Nielubowicz, wojski piński, ojciec metropolity kijowskiego.'),
  ('druk:herbarz-wielu-domow-1757:tukalscy', 'jozef-tukalski-nielubowicz-metropolita', 'wymieniony', 'pewne', 'Syn wojskiego pińskiego, metropolita kijowski 1664.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set uwagi = uwagi || ' Porcja 109: poseł powiatu pińskiego w 1648 r. – konwokacja i elekcja Jana Kazimierza (Volumina legum; O. Pietruski, Elektorów poczet 1845). Ostrowicze to dzisiejsze Астравічы w sielsowiecie Porochońsk, ok. 20 km na wschód od Pińska.'
  where id = 'jerzy-nielubowicz-tukalski';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 109: herbarz z 1757 r. („Procedencyja Tukalskich Nielubowiczów”) oddziela linię pińską (wojski piński → metropolita) od wołkowyskiej (Stefan → Bartłomiej) i nie łączy ich; Jerzy był posłem pińskim 1648.'
  where id in (78, 80);
