-- Porcja 62 (30.12.2026): grób rodzinny Sikorów i Kucharskich (odczyt Grzegorza) oraz to, co z niego wynikło:
-- zgon Marianny Sikory z Kaimów (Radom św. Jan 769/1937, skan), jej ślub z Janem Sikorą/Sikorskim (Cerekiew 37/1910, Geneteka),
-- urodzenia Stanisława Sikory (Radom św. Jan 51/1913) i Marianny Kaim (Cerekiew 143/1885) w Genetece.
-- Notatka: badania/notatki/grob-sikorow.md

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, parafia, uwagi) values
  ('kaptur', 'Kaptur', 'wieś (dziś część Radomia)', null, 'radomski', 'mazowieckie', 'radom-jan-rk',
   'W 1913 i 1937 r. w parafii św. Jana (fara) w Radomiu. Dom Sikorów: Jan i Marianna z Kaimów, dzieci Kazimiera 1911, Stanisław 1913, Józefa 1915.'),
  ('cerekiew', 'Cerekiew', 'wieś, siedziba parafii', 'Zakrzew', 'radomski', 'mazowieckie', null,
   'Parafia rodzinna Kaimów (wieś Kierzków – położenia wsi nie ustalono w OpenStreetMap) i Kaimów z Kończyc.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('rodzina:grob-sikorow-kucharskich', 'nagrobek', 'Grób rodzinny Sikorów i Kucharskich (odczyt rodziny)', 2020, null, null, null, 'polski',
   '{"napisy":["Sikora Marianna †1.12.1937 (żyła 5x lat – ostatnia cyfra wieku nieczytelna)","Sikora Stanisława †1.02.1991","Sikora Stanisław †15.03.1996","Kucharski Ryszard Józef †08.09.2020"],"odczytal":"Grzegorz Kucharski","cmentarz":"nie podano"}',
   null, '2026-12-30 13:40+01', 'rodzina',
   'Odczyt przekazany 30.12.2026. Data zgonu Marianny z nagrobka (1.12.1937) różni się od aktu 769/1937 (zgłoszenie „trzydziestego pierwszego (?) grudnia”, zgon „wczoraj”) – do ponownego odczytu na kamieniu.'),
  ('skan:radom-jan:1937:Z:769', 'akt zgonu', 'Akt zgonu Marianny Sikory z Kaimów, Radom św. Jan 1937', 1937, '769', 'Radom św. Jan Chrzciciel', 'Kaptur', 'polski',
   '{"data_aktu":"1937-12 (koniec grudnia; odczyt: „trzydziestego pierw… grudnia”)","data_zgonu":"dzień przed spisaniem aktu, o 10. godzinie","miejsce":"Kaptur","zmarla":"Marianna Sikora z Kaimów, 54 l., ur. w parafii Cerekiew, córka Szczepana i Zofii z Ługowskich, wdowa po Janie Sikorze","zglaszajacy":["Franciszek Olszak (?), woźny, pełnoletni, z Kaptura","Stanisław Sikora, ślusarz, pełnoletni, z Kaptura"],"margines":"769 / Kaptur / Marianna Sikora z Kaimów / l. 54","skan":"AP Radom 58/156/0/1/167 (j. 29880461), skan 134, prawa strona u góry"}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/29880461', '2026-12-30 13:44+01', 'browser',
   'Trop z Geneteki (Z, Sikora Marianna 1936–1938: Radom św. Jan 769/1937, Kaptur, ojciec Szczepan, matka Zofia Ługowska). Akt prawie ostatni w roczniku (770 aktów), więc spisany pod koniec grudnia.'),
  ('geneteka:cerekiew:1910:M:37', 'indeks: akt ślubu', 'Ślub Jana Sikorskiego i Marianny Kaim, Cerekiew 1910 (indeks Geneteki)', 1910, '37', 'Cerekiew', null, null,
   '{"pan_mlody":{"imie":"Jan","nazwisko":"Sikorski","ojciec":"Mikołaj","matka":"Tekla Nowakowska"},"panna_mloda":{"imie":"Marianna","nazwisko":"Kaim","ojciec":"Szczepan","matka":"Zofia Ługowska"}}',
   'https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=S&w=07mz&rid=S&search_lastname=Sikora&search_name=Jan&search_lastname2=Kaim&search_name2=Marianna&from_date=1895&to_date=1930', '2026-12-30 13:44+01', 'browser',
   'Nazwisko pana młodego w indeksie „Sikorski”, w aktach dzieci i w zgonie żony „Sikora”. Rodzice panny młodej zgodni z aktem zgonu 769/1937. Skanu nie oglądałem.'),
  ('geneteka:radom-jan:1911-1915:U:sikora-kaim', 'indeks urodzeń', 'Urodzenia dzieci Jana Sikory i Marianny Kaim, Radom św. Jan 1911–1915 (indeks Geneteki)', 1913, '51', 'Radom św. Jan Chrzciciel', 'Kaptur', null,
   '{"wiersze":[{"rok":1911,"akt":1255,"imie":"Kazimiera"},{"rok":1913,"akt":51,"imie":"Stanisław"},{"rok":1915,"akt":419,"imie":"Józefa"}],"ojciec":"Jan","matka":"Marianna Kaim","miejscowosc":"Kaptur"}',
   'https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=B&w=07mz&rid=B&search_lastname=Sikora&search_name=&search_lastname2=Kaim&search_name2=&from_date=1910&to_date=1925', '2026-12-30 13:46+01', 'browser',
   'Dokładne daty urodzeń są w aktach (skany nieoglądane).'),
  ('geneteka:cerekiew:1870-1895:U:kaim-lugowska', 'indeks urodzeń', 'Urodzenia Kaimów z matkami Ługowskimi, Cerekiew 1870–1895 (indeks Geneteki)', 1885, '143', 'Cerekiew', 'Kierzków', null,
   '{"wiersze":[{"rok":1870,"akt":14,"imie":"Jan","ojciec":"Michał","matka":"Katarzyna Ługowska","wies":"Kończyce"},{"rok":1873,"akt":61,"imie":"Zofia","ojciec":"Michał","matka":"Katarzyna Ługowska","wies":"Kończyce"},{"rok":1885,"akt":143,"imie":"Marianna","ojciec":"Szczepan","matka":"Zofia Ługowska","wies":"Kierzków"},{"rok":1888,"akt":115,"imie":"Józefa","ojciec":"Szczepan","matka":"Zofia Ługowska","wies":"Kierzków"},{"rok":1891,"akt":62,"imie":"Antonina","ojciec":"Szczepan","matka":"Zofia Ługowska","wies":"Kierzków"},{"rok":1895,"akt":128,"imie":"Franciszek","ojciec":"Szczepan","matka":"Zofia Ługowska","wies":"Kierzków"}]}',
   'https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=B&w=07mz&rid=B&search_lastname=Kaim&search_name=&search_lastname2=%C5%81ugowska&search_name2=&from_date=1870&to_date=1900', '2026-12-30 13:48+01', 'browser',
   'Rodzina Michała Kaima i Katarzyny Ługowskiej z Kończyc to być może krewni (dwie pary Kaim × Ługowska) – niepowiązani.');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne, zg_data, zg_rok, zg_miejsce, uwagi) values
  ('marianna-sikora-kaim', 'Marianna', 'Sikora', 'Kaim', 'K', false, '{sikora}', 'prawdopodobne', null, 1885, false, 'cerekiew', true, null, 1937, 'kaptur',
   'Na grobie rodzinnym z Stanisławem, Stanisławą i Ryszardem: †1.12.1937, „5x lat”. Akt zgonu Radom św. Jan 769/1937 (skan): zm. w Kapturze pod koniec grudnia 1937, 54 l., z Kaimów, ur. w parafii Cerekiew, córka Szczepana i Zofii z Ługowskich, wdowa po Janie Sikorze; zgłasza m.in. Stanisław Sikora, ślusarz z Kaptura. Ur. 1885 w Kierzkowie (Cerekiew 143/1885, Geneteka). Ślub z Janem Sikorskim/Sikorą: Cerekiew 37/1910. Data zgonu: nagrobek 1.12, akt – koniec grudnia; do sprawdzenia na kamieniu.'),
  ('jan-sikora-1910', 'Jan', 'Sikora', null, 'M', false, '{sikora}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Mąż Marianny z Kaimów: ślub Cerekiew 37/1910 (w indeksie „Jan Sikorski”, syn Mikołaja i Tekli Nowakowskiej). Ojciec Kazimiery (1911), Stanisława (1913) i Józefy (1915), wszyscy ur. w Kapturze. Zmarł przed końcem 1937 (żona wdową w akcie 769/1937).'),
  ('szczepan-kaim', 'Szczepan', 'Kaim', null, 'M', false, '{sikora}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Ojciec Marianny: akt zgonu 769/1937 (skan) i indeksy Geneteki (Cerekiew 1885–1895, Kierzków; ślub córki 37/1910).'),
  ('zofia-kaim-lugowska', 'Zofia', 'Kaim', 'Ługowska', 'K', false, '{sikora}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Matka Marianny: akt zgonu 769/1937 (skan, „z Ługowskich”) i indeksy Geneteki (Cerekiew 1885–1895).'),
  ('mikolaj-sikorski', 'Mikołaj', 'Sikorski', null, 'M', false, '{sikora}', 'niepewne', null, null, false, null, false, null, null, null,
   'Ojciec Jana wg indeksu ślubu Cerekiew 37/1910 (tylko indeks).'),
  ('tekla-sikorska-nowakowska', 'Tekla', 'Sikorska', 'Nowakowska', 'K', false, '{sikora}', 'niepewne', null, null, false, null, false, null, null, null,
   'Matka Jana wg indeksu ślubu Cerekiew 37/1910 (tylko indeks).');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('stanislaw-sikora', 'marianna-sikora-kaim', 'prawdopodobne', 'Wspólny grób rodzinny; Stanisław Sikora, ślusarz z Kaptura, zgłasza jej zgon (769/1937); Stanisław, syn Jana i Marianny Kaim, ur. 1913 w Kapturze (Radom św. Jan 51/1913, Geneteka). Pokrewieństwa akt zgonu nie podaje.'),
  ('stanislaw-sikora', 'jan-sikora-1910', 'prawdopodobne', 'Jak wyżej: akt urodzenia 51/1913 (indeks) – ojciec Jan.'),
  ('marianna-sikora-kaim', 'szczepan-kaim', 'pewne', 'Akt zgonu 769/1937 (skan) i indeks ślubu 37/1910.'),
  ('marianna-sikora-kaim', 'zofia-kaim-lugowska', 'pewne', 'Akt zgonu 769/1937 (skan) i indeks ślubu 37/1910.'),
  ('jan-sikora-1910', 'mikolaj-sikorski', 'niepewne', 'Tylko indeks ślubu Cerekiew 37/1910.'),
  ('jan-sikora-1910', 'tekla-sikorska-nowakowska', 'niepewne', 'Tylko indeks ślubu Cerekiew 37/1910.');

insert into malzenstwo (a, b, data, rok, miejsce, kolejnosc_b, pewnosc, uwagi) values
  ('jan-sikora-1910', 'marianna-sikora-kaim', null, 1910, 'cerekiew', null, 'prawdopodobne', 'Cerekiew 37/1910 (indeks Geneteki; pan młody jako „Sikorski”).'),
  ('szczepan-kaim', 'zofia-kaim-lugowska', null, null, null, null, 'pewne', 'Rodzice Marianny (akt 769/1937; indeksy Cerekwi 1885–1895).'),
  ('mikolaj-sikorski', 'tekla-sikorska-nowakowska', null, null, null, null, 'niepewne', 'Rodzice Jana wg indeksu 37/1910.');

update osoba set ur_rok = 1913, ur_okolo = false, ur_miejsce = 'kaptur', ur_miejsce_pewne = false,
  zg_data = '1996-03-15', zg_rok = 1996,
  uwagi = coalesce(uwagi || ' ', '') || 'Porcja 62: zm. 15.03.1996 (nagrobek rodzinny). Najpewniej Stanisław, syn Jana i Marianny Kaim, ur. 1913 w Kapturze (Radom św. Jan 51/1913, Geneteka) – w 1937 ślusarz w Kapturze, zgłaszał zgon matki (769/1937). Rodzeństwo wg Geneteki: Kazimiera 1911, Józefa 1915.'
where id = 'stanislaw-sikora';

update osoba set zg_data = '1991-02-01', zg_rok = 1991,
  uwagi = uwagi || ' Porcja 62: zm. 1.02.1991 (nagrobek rodzinny).'
where id = 'stanislawa-sikora';

update osoba set imie = 'Ryszard Józef', zg_data = '2020-09-08', zg_rok = 2020,
  uwagi = uwagi || ' Porcja 62: zm. 8.09.2020 (nagrobek rodzinny z Sikorami: „Kucharski Ryszard Józef”). Drugie imię po ojcu Józefie.'
where id = 'ryszard-kucharski-1942';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('rodzina:grob-sikorow-kucharskich', 'marianna-sikora-kaim', 'pochowana', 'rodzina', 'Sikora Marianna †1.12.1937, 5x lat.'),
  ('rodzina:grob-sikorow-kucharskich', 'stanislaw-sikora', 'pochowany', 'rodzina', 'Sikora Stanisław †15.03.1996.'),
  ('rodzina:grob-sikorow-kucharskich', 'stanislawa-sikora', 'pochowana', 'rodzina', 'Sikora Stanisława †1.02.1991.'),
  ('rodzina:grob-sikorow-kucharskich', 'ryszard-kucharski-1942', 'pochowany', 'rodzina', 'Kucharski Ryszard Józef †08.09.2020.'),
  ('skan:radom-jan:1937:Z:769', 'marianna-sikora-kaim', 'zmarła', 'pewne', 'Marianna Sikora z Kaimów, 54 l., Kaptur.'),
  ('skan:radom-jan:1937:Z:769', 'jan-sikora-1910', 'zmarły mąż', 'pewne', 'Wdowa po Janie Sikorze.'),
  ('skan:radom-jan:1937:Z:769', 'szczepan-kaim', 'ojciec zmarłej', 'pewne', 'Córka Szczepana.'),
  ('skan:radom-jan:1937:Z:769', 'zofia-kaim-lugowska', 'matka zmarłej', 'pewne', 'I Zofii z Ługowskich.'),
  ('skan:radom-jan:1937:Z:769', 'stanislaw-sikora', 'zgłaszający', 'prawdopodobne', 'Stanisław Sikora, ślusarz, pełnoletni, z Kaptura – pokrewieństwa nie podano.'),
  ('geneteka:cerekiew:1910:M:37', 'jan-sikora-1910', 'pan młody', 'prawdopodobne', 'Jan Sikorski, syn Mikołaja i Tekli Nowakowskiej.'),
  ('geneteka:cerekiew:1910:M:37', 'marianna-sikora-kaim', 'panna młoda', 'pewne', 'Marianna Kaim, córka Szczepana i Zofii Ługowskiej – zgodnie z aktem zgonu.'),
  ('geneteka:cerekiew:1910:M:37', 'szczepan-kaim', 'ojciec panny młodej', 'pewne', 'Indeks.'),
  ('geneteka:cerekiew:1910:M:37', 'zofia-kaim-lugowska', 'matka panny młodej', 'pewne', 'Indeks.'),
  ('geneteka:cerekiew:1910:M:37', 'mikolaj-sikorski', 'ojciec pana młodego', 'niepewne', 'Indeks.'),
  ('geneteka:cerekiew:1910:M:37', 'tekla-sikorska-nowakowska', 'matka pana młodego', 'niepewne', 'Indeks.'),
  ('geneteka:radom-jan:1911-1915:U:sikora-kaim', 'stanislaw-sikora', 'urodzony (1913/51)', 'prawdopodobne', 'Stanisław Sikora, Kaptur, ojciec Jan, matka Marianna Kaim.'),
  ('geneteka:radom-jan:1911-1915:U:sikora-kaim', 'jan-sikora-1910', 'ojciec', 'pewne', 'Ojciec trojga dzieci w Kapturze.'),
  ('geneteka:radom-jan:1911-1915:U:sikora-kaim', 'marianna-sikora-kaim', 'matka', 'pewne', 'Marianna Kaim.'),
  ('geneteka:cerekiew:1870-1895:U:kaim-lugowska', 'marianna-sikora-kaim', 'urodzona (1885/143)', 'prawdopodobne', 'Marianna Kaim, Kierzków, rodzice Szczepan i Zofia Ługowska; wiek z aktu zgonu (54 l.) wskazuje ok. 1883.'),
  ('geneteka:cerekiew:1870-1895:U:kaim-lugowska', 'szczepan-kaim', 'ojciec', 'pewne', 'Ojciec czworga dzieci w Kierzkowie 1885–1895.'),
  ('geneteka:cerekiew:1870-1895:U:kaim-lugowska', 'zofia-kaim-lugowska', 'matka', 'pewne', 'Zofia Ługowska.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (56, 'marianna-sikora-kaim', 'Którego dnia zmarła Marianna Sikora: 1.12.1937 (nagrobek) czy pod koniec grudnia 1937 (akt 769/1937)?',
   'Przeczytać jeszcze raz datę na kamieniu (może 31.12 albo 30.12); w akcie odczytać dzień spisania i godzinę zgonu z większym powiększeniem (AP Radom 58/156/0/1/167, skan 134).', 2, 'otwarte'),
  (57, 'stanislaw-sikora', 'Czy Stanisław Sikora, ojciec Haliny, to Stanisław ur. 1913 w Kapturze (Radom św. Jan 51/1913)?',
   'Skan aktu urodzenia 51/1913 (data, ewentualne adnotacje o ślubie); zapytać Halinę o datę urodzenia ojca i o babcię Mariannę z Kaimów z Kaptura.', 1, 'otwarte');

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 62: grób rodzinny – Stanisława zm. 1.02.1991, Stanisław zm. 15.03.1996. Stanisław najpewniej ur. 1913 w Kapturze (Radom św. Jan 51/1913), syn Jana i Marianny z Kaimów; rodzina z Kaptura (fara radomska). Ślubu z Wójcikówną szukać w farze ok. 1935–1943 (skorowidze 1936–1937, 1939–1940 przejrzane pod kątem K, nie S/W).'
where id = 11;
update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 62: zm. 8.09.2020 (nagrobek z Sikorami: „Ryszard Józef”). Nie wiemy jeszcze, na którym cmentarzu jest grób.'
where id = 12;

-- Uzupełnienie (30.12.2026, po potwierdzeniu przez Grzegorza: na kamieniu na pewno 1.12.1937)
-- Ponowny odczyt aktu 769/1937 w większym powiększeniu: spisany „trzydziestego pierwszego grudnia” 1937
-- (tak samo akty 767 i 768 na tym skanie), zgon „wczoraj o godzinie dziesiątej” → 30.12.1937.
update dokument set
  tresc = tresc || '{"data_aktu":"1937-12-31","data_zgonu":"1937-12-30, o godzinie 10 („wczoraj o godzinie dziesiątej”)"}'::jsonb,
  uwagi = uwagi || ' Data aktu przeczytana ponownie 30.12.2026: „trzydziestego pierwszego grudnia” (sąsiednie akty 767–768 z tego samego dnia).'
where klucz = 'skan:radom-jan:1937:Z:769';

update dokument set uwagi = 'Odczyt przekazany 30.12.2026; Grzegorz potwierdził, że na kamieniu jest 1.12.1937. Akt zgonu 769/1937 podaje 30.12.1937 – nagrobek prawdopodobnie błędny (pomyłka przy wykuwaniu albo z pamięci rodziny), za datę przyjmujemy akt.'
where klucz = 'rodzina:grob-sikorow-kucharskich';

update osoba set zg_data = '1937-12-30', zg_okolo = false,
  uwagi = uwagi || ' Rozstrzygnięcie: akt spisany 31.12.1937, zgon „wczoraj” = 30.12.1937 o 10. Na kamieniu (potwierdzone) 1.12.1937 – przyjmujemy datę z aktu, różnicę zostawiamy w notatce.'
where id = 'marianna-sikora-kaim';

update pytanie set status = 'rozwiazane',
  wynik = 'Kamień: 1.12.1937 (potwierdził Grzegorz). Akt 769/1937 (skan, odczyt ponowny): spisany 31.12.1937, zgon „wczoraj o godzinie dziesiątej”, czyli 30.12.1937. Przyjęto datę z aktu, bo spisano go dzień po zgonie; na nagrobku najpewniej błąd (np. pominięta cyfra „3” w 31 albo 30).'
where id = 56;

-- Zdjęcie tablicy od Grzegorza (30.12.2026): „SIKORA / MARIANNA / ŻYŁA LAT 5? / ZM. 1. XII. 1937”, z owalnym zdjęciem zmarłej.
-- Miesiąc zapisany cyframi rzymskimi; druga cyfra wieku na zdjęciu nieczytelna (0, 6 albo 8?).
update dokument set
  tresc = tresc || '{"napis_marianny":"SIKORA / MARIANNA / ŻYŁA LAT 5? / ZM. 1. XII. 1937","zdjecie":"zdjęcie tablicy od Grzegorza, 30.12.2026 (nie w repo); owalny portret zmarłej"}'::jsonb
where klucz = 'rodzina:grob-sikorow-kucharskich';
