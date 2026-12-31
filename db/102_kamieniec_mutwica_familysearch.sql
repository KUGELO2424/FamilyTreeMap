-- Porcja 102 (31.12.2026): FamilySearch – ślub Jana Antoniego z Leokadią Mogilnicką (Kamieniec Litewski 1858),
-- chrzest ich syna Aleksandra (Kamieniec Litewski 1859) i zgon Malwiny z Jurkowskich (Mutwica 1913, akt w Pińsku).
-- Wszystkie trzy akty przeczytane w przeglądarce FamilySearch (zalogowany użytkownik); skanów nie pobierano.
-- Daty w aktach są w starym stylu (juliańskim); w polach daty zapisujemy nowy styl (+12 dni w XIX w., +13 w XX w.).

insert into miejsce (id, nazwa, rodzaj, powiat, wojewodztwo, kraj, lat, lon, polozenie_zrodlo, uwagi) values
  ('kamieniec-litewski', 'Kamieniec Litewski', 'miasteczko', 'rejon kamieniecki', 'obwód brzeski', 'Białoruś',
   52.40186, 23.82183, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-31: relation/5603384',
   'W XIX w. gubernia grodzieńska, powiat brzeski (Каменец-Литовский). Parafia rzymskokatolicka – ślub Jana Antoniego T.-N. z Leokadią Mogilnicką 1858 i chrzest Aleksandra 1859.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('familysearch:007766176:51:4', 'akt ślubu',
   'Akt ślubu nr 4/1858, parafia rzymskokatolicka w Kamieńcu Litewskim: Jan (Iwan) Nielubowicz-Tukalski i Leokadia Mogilnicka', 1858, '4', 'Kamieniec Litewski rzymskokatolicka', 'Kamieniec Litewski', 'rosyjski',
   '{"slub":"4 II 1858 s. st. (16 II n. st.), kościół parafialny w Kamieńcu Litewskim, po trzech zapowiedziach","pan_mlody":"szlachcic Iwan Nielubowicz-Tukalski (Нелюбовичъ Тукальскій), kawaler, 29 l., z parafii pińskiej, gub. mińska","rodzice_pana_mlodego":"szlachta Benedykt i Paulina z O''Brienów (?) (Обрейновой?) Nielubowiczowie-Tukalscy","panna_mloda":"szlachcianka Leokadia Mogilnicka, panna, 21 l. (?), z parafii kamienieckiej","rodzice_panny_mlodej":"szlachta Iwan i Julia z Wereszczaków (?) (Ворощаковой?) Mogilniccy","swiadkowie":"szlachta Franciszek Korsak (?), Władysław Nielubowicz, Adam Matusewicz (?) i inni","indeks_familysearch":"6VPP-6GGZ: Леокадия Могильницка, 21 l., ojciec Иван Могилницкий; Иван Нелюбович, 29 l., ojciec Бенедикт Нелюбовичов; 4 февраля 1858, gub. grodzieńska","film":"007766176, poz. 3, zdjęcie 51, prawa strona, akt 4"}',
   'https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSMW-D4MG-1', '2026-12-31 10:10+01', 'browser',
   'Odczytane ze skanu w przeglądarce FamilySearch (zbiór „Беларусь, Гродно Метрические Книги”). Zgadza się z aktem zgonu Leokadii 1911 (córka Iwana) i z dotychczasowym ustaleniem, że jej matką była Julia z Wereszczaków. Świadek Władysław to zapewne brat pana młodego. Pismo trudne – nazwiska świadków i panieńskie matek z (?).'),
  ('familysearch:007766176:22:6', 'akt urodzenia',
   'Akt chrztu nr 6/1859, parafia rzymskokatolicka w Kamieńcu Litewskim: Aleksander Nielubowicz-Tukalski', 1859, '6', 'Kamieniec Litewski rzymskokatolicka', 'Kamieniec Litewski', 'rosyjski',
   '{"chrzest":"24 III 1859 s. st. (5 IV n. st.), kościół parafialny w Kamieńcu Litewskim, ks. Gabriel … (?), z zachowaniem wszystkich obrzędów","dziecko":"Aleksander","rodzice":"szlachta Iwan i Leokadia z Mogilnickich Nielubowiczowie-Tukalscy, prawowici małżonkowie","urodzony":"6 III 1859 s. st. (18 III n. st.), w miasteczku Kamieniec (?), w tej parafii","chrzestni":"szlachcic Władysław Tukalski-Nielubowicz ze szlachcianką Amalią, żoną Franciszka Korsaka (?)","obecni":"szlachcic Michał Mogilnicki z Lubowią (?) Korsakówną (?), panną","indeks_familysearch":"6VPG-BQH5: Александр Нелюбовичов, ur. 6 марта 1859, gub. grodzieńska, ojciec Иван, matka Леокадия Могильницка","film":"007766176, poz. 4, zdjęcie 22, akt 6"}',
   'https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSMW-D43C-Y', '2026-12-31 10:20+01', 'browser',
   'Odczytane ze skanu w przeglądarce FamilySearch. Pierwszy akt, w którym Władysław (ur. 1834) i Jan Antoni występują razem jako rodzina. Korsakowie w roli chrzestnych i świadków – ta sama rodzina, z której pochodziła Anna, żona Stanisława (ślub 1896 z dyspensą od pokrewieństwa).'),
  ('familysearch:007766806:91:31', 'akt zgonu',
   'Akt zgonu (pochówku) nr 31/1913, parafia rzymskokatolicka w Pińsku: Malwina Tukalska-Nielubowicz z Jurkowskich', 1913, '31', 'Pińsk rzymskokatolicka', 'Pińsk', 'rosyjski',
   '{"zgon":"21 IV 1913 s. st. (4 V n. st.), majątek Mutwica (им. Мутвица), na paraliż serca; opatrzona sakramentami","zmarla":"Malwina Konstantynówna (?) z Jurkowskich Tukalska-Nielubowicz („Мальвина Констановна урожд. Юрковская Тукальская-Нелюбович”)","stan":"szlachcianka, wdowa, parafianka kościoła pińskiego","wiek":69,"pochowek":"25 IV 1913 s. st. (8 V n. st.), cmentarz parafialny rzymskokatolicki w Pińsku, wikariusz ks. … Wolfkil (?), przy udziale ks. N. Bukraby (?)","film":"007766806, poz. 7, zdjęcie 91 z 113"}',
   'https://www.familysearch.org/ark:/61903/1:1:6VSL-RPSJ', '2026-12-31 09:40+01', 'browser',
   'Odczytane ze skanu w przeglądarce FamilySearch (obraz 3:1:3Q9M-CSM4-895D-9, zbiór „Belarus, Minsk Church Books”). Rozbieżność: patronimik w akcie Konstantynówna, a w akcie ślubu 1864 i indeksie 1907 ojciec Karol. Pozostałe dane zgodne: Mutwica (tam zmarł mąż Władysław w 1907), wdowa, wiek (19 l. w 1864), pochówek w Pińsku jak w drzewo.txt.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz from dokument d join (values
  ('familysearch:007766176:51:4', 'jan-tukalski-nielubowicz', 'pan młody', 'pewne', 'Iwan Nielubowicz-Tukalski, syn Benedykta i Pauliny – zgodne z Czeppe i aktem zgonu 575/1909.'),
  ('familysearch:007766176:51:4', 'leokadia-mogilnicka', 'panna młoda', 'pewne', 'Leokadia Mogilnicka, córka Iwana i Julii – zgodne z aktem zgonu 44/1911 (Iwanówna).'),
  ('familysearch:007766176:51:4', 'benedykt-tukalski-nielubowicz', 'ojciec pana młodego', 'pewne', 'Benedykt.'),
  ('familysearch:007766176:51:4', 'paulina-obrien', 'matka pana młodego', 'prawdopodobne', 'Imię Paulina pewne, nazwisko rodowe w akcie nieczytelne.'),
  ('familysearch:007766176:51:4', 'wladyslaw-tukalski-nielubowicz', 'świadek', 'prawdopodobne', '„Władysław Nielubowicz” – w akcie bez pokrewieństwa; rok później chrzestny syna pary.'),
  ('familysearch:007766176:22:6', 'aleksander-tukalski-nielubowicz', 'ochrzczony', 'pewne', 'Aleksander, syn Iwana i Leokadii z Mogilnickich; Leokadia w 1911 zostawiła synów Aleksandra i Kazimierza.'),
  ('familysearch:007766176:22:6', 'jan-tukalski-nielubowicz', 'ojciec', 'pewne', 'Iwan Nielubowicz-Tukalski.'),
  ('familysearch:007766176:22:6', 'leokadia-mogilnicka', 'matka', 'pewne', 'Leokadia z Mogilnickich.'),
  ('familysearch:007766176:22:6', 'wladyslaw-tukalski-nielubowicz', 'chrzestny', 'pewne', '„Владиславъ Тукальскій Нелюбовичъ”.'),
  ('familysearch:007766806:91:31', 'malwina-jurkowska', 'zmarła', 'pewne', 'Z domu Jurkowska, wdowa Tukalska-Nielubowicz, Mutwica, 69 l.; patronimik rozbieżny (Konstantynówna).')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update malzenstwo set data = '1858-02-16', rok = 1858, miejsce = 'kamieniec-litewski', pewnosc = 'pewne',
  uwagi = 'Akt zgonu Jana 575/1909: „zostawił wdowę Leokadię z Mogilnickich”. Akt ślubu 4/1858 Kamieniec Litewski (FamilySearch, skan): 4 II 1858 s. st. (= 16 II n. st.); Iwan 29 l., syn Benedykta i Pauliny; Leokadia 21 l., córka Iwana i Julii Mogilnickich.'
where id = 30;

update osoba set ur_rok = 1837, ur_okolo = true,
  uwagi = uwagi || ' 31.12.2026 (porcja 102, akt ślubu 4/1858 Kamieniec Litewski): przy ślubie 16 II 1858 miała 21 lat (czyli ur. ok. 1837; akt zgonu 1911 daje ok. 1838); ślub w jej parafii kamienieckiej, gub. grodzieńska.'
where id = 'leokadia-mogilnicka';

update osoba set
  uwagi = uwagi || ' 31.12.2026 (porcja 102, akt ślubu 4/1858 Kamieniec Litewski): ślub z Leokadią Mogilnicką 16 II 1858, wtedy 29 l. (czyli ur. ok. 1829 – inaczej niż dotychczasowe 1827); z parafii pińskiej.'
where id = 'jan-tukalski-nielubowicz';

update osoba set ur_data = '1859-03-18', ur_rok = 1859, ur_okolo = false, ur_miejsce = 'kamieniec-litewski', ur_miejsce_pewne = false,
  uwagi = uwagi || ' 31.12.2026 (porcja 102, akt chrztu 6/1859 Kamieniec Litewski): ur. 6 III 1859 s. st. (18 III n. st.), syn Iwana (Jana Antoniego) i Leokadii z Mogilnickich; chrzestny – stryj Władysław. Miejsce urodzenia z aktu odczytane niepewnie (miasteczko Kamieniec?).'
where id = 'aleksander-tukalski-nielubowicz';

update rodzic set pewnosc = 'pewne',
  uzasadnienie = 'Akt chrztu 6/1859 Kamieniec Litewski (FamilySearch, skan): Aleksander, syn Iwana i Leokadii z Mogilnickich Nielubowiczów-Tukalskich; wcześniej wnioskowane z aktu zgonu Leokadii 44/1911.'
where dziecko = 'aleksander-tukalski-nielubowicz' and rodzic = 'jan-tukalski-nielubowicz';

update osoba set zg_data = '1913-05-04', zg_rok = 1913, zg_miejsce = 'mutwica',
  uwagi = uwagi || ' 31.12.2026 (porcja 102, akt zgonu 31/1913 Pińsk, FamilySearch): zm. 21 IV 1913 s. st. (4 V n. st.) w majątku Mutwica na paraliż serca, wdowa, 69 l.; pochowana 25 IV (8 V) 1913 na cmentarzu rzymskokatolickim w Pińsku. W akcie „Констановна” (Konstantynówna?) zamiast Karolówny – rozbieżność do wyjaśnienia.'
where id = 'malwina-jurkowska';
