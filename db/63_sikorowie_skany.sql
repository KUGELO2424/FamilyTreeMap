-- Porcja 63 (30.12.2026): skany trzech aktów z gałęzi Sikorów i Kaimów, wcześniej znanych tylko z indeksów Geneteki.
-- * urodzenie Stanisława Sikory, Radom św. Jan 51/1913 (Szukajwarchiwach, AP Radom 58/156/0/1/115, skan 11)
-- * ślub Jana Sikorskiego i Marianny Kaim, Cerekiew 37/1910 (FamilySearch, księga parafialna „Marriages 1907–1922”, obraz 110)
-- * urodzenie Marianny Kaim, Cerekiew 143/1885 (Szukajwarchiwach, AP Radom 58/129/0/1/68, skan 52)
-- Notatka: badania/skany/1885-1913-sikorowie-kaimowie.md

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:radom-jan:1913:U:51', 'akt urodzenia', 'Akt urodzenia Stanisława Sikory, Radom św. Jan 1913', 1913, '51', 'Radom św. Jan Chrzciciel', 'Kaptur', 'rosyjski',
   '{"data_aktu":"1913-01-11 (29.12.1912 / 11.01.1913), godz. 13","data_urodzenia":"1913-01-07 (25.12.1912 / 7.01.1913), godz. 1 w nocy","miejsce":"Kaptur","dziecko":"Stanisław","ojciec":"Jan Sikora, robotnik z Kaptura, 24 l.","matka":"Marianna z Kaimów, 27 l.","swiadkowie":["Andrzej Sikora (zawód nieczytelny)","Jan Nowakowski, robotnik","obaj pełnoletni, z Kaptura"],"chrzestni":["Walenty (?) Jakubiak","Antonina Kaim"],"margines":"51 / Kaptur / Sikora Stanisław; brak adnotacji o ślubie","skan":"AP Radom 58/156/0/1/115 (j. 7019197), skan 11, prawa strona na dole"}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/7019197', '2026-12-30 14:16+01', 'browser',
   'Duplikat akt urodzonych parafii Radom (fara) za 1913. Język rosyjski, daty podwójne (juliańska / gregoriańska). Świadek Jan Nowakowski – nazwisko panieńskie matki Jana Sikory (Tekla Nowakowska), więc pewnie krewny. Chrzestna Antonina Kaim – najpewniej siostra Marianny (ur. 1891, Cerekiew 62/1891).'),
  ('familysearch:cerekiew:1910:M:37', 'akt ślubu', 'Akt ślubu Jana Sikorskiego i Marianny Kaim, Cerekiew 1910', 1910, '37', 'Cerekiew', 'Kierzków', 'rosyjski',
   '{"data_slubu":"1910-09-04 (22.08 / 4.09.1910), godz. 15","miejsce":"Cerekiew","pan_mlody":"Jan Sikorski (podpis na marginesie: Jan Sikorski), kawaler, ur. w Kierzkowie, 21 l., syn Mikołaja Sikorskiego i Tekli z Nowakowskich, robotników z Kaptura, mieszka przy rodzicach","panna_mloda":"Marianna Kaim, panna, ur. w Kierzkowie, 24 l., córka Szczepana Kaima i Zofii z Ługowskich, chłopów z Kierzkowa, mieszka przy rodzicach","zapowiedzi":"trzy, w kościołach parafialnych Cerekiew i Radom: 21 i 28 sierpnia oraz 4 września (n.s.)","swiadkowie":"dwaj chłopi, 50 i 40 l. (nazwiska słabo czytelne)","umowa_przedslubna":"nie zawarta","udzielil":"ks. administrator parafii (nazwisko nieczytelne)","margines":"37 / Kierzków / Jan Sikorski z Maryanną Kaim","skan":"FamilySearch, Poland, Radom, Roman Catholic Church Books, Kielce > Cerekiew > Marriages 1907–1922, obraz 110 z 506 (film 004301440)"}',
   'https://familysearch.org/pal:/MM9.3.1/TH-266-11134-10938-80?cc=1407440&wc=9R11-PTG:21713801,25387601,25680801', '2026-12-30 14:25+01', 'browser',
   'Link do obrazu z indeksu Geneteki (S, Sikorski Jan × Kaim, 1900–1920). Oglądany tylko w przeglądarce, nic nie pobrano. Duplikat z AP Radom za 1910 (58/129/0/1/93) nie ma skanów; w kopii w Metrykach PTG (0129d, 1910) skorowidz ślubów ma 43 pozycje bez Sikorskiego, a akt 27 tamtej księgi to Leszczyński × Kaczor – numeracja kopii różni się od księgi parafialnej albo kopia jest niepełna.'),
  ('skan:cerekiew:1885:U:143', 'akt urodzenia', 'Akt urodzenia Marianny Kaim, Cerekiew 1885', 1885, '143', 'Cerekiew', 'Kierzków', 'rosyjski',
   '{"data_aktu":"1885-10-18 (6 / 18.10.1885), godz. 13","data_urodzenia":"1885-10-14 (2 / 14.10.1885), godz. 15","miejsce":"Kierzków","dziecko":"Marianna (Maryanna)","ojciec":"Szczepan Kaim, chłop z Kierzkowa, 25 l.","matka":"Zofia z Ługowskich, 19 l.","swiadkowie":"Piotr Trzeciak (?), 58 l., i Walenty Grabczyk (?), 60 l., chłopi z Kierzkowa","chrzestni":["Józef Jakubiec (?)","Józefa Pęczek (?)"],"chrzcil":"ks. wikariusz (nazwisko nieczytelne)","podpis":"ks. Józef … (administrator parafii Cerekiew, urzędnik stanu cywilnego)","skan":"AP Radom 58/129/0/1/68 (j. 2926123), skan 52, akt środkowy"}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2926123', '2026-12-30 14:30+01', 'browser',
   'Duplikat akt parafii Cerekiew za 1885. Wiek rodziców daje Szczepanowi ur. ok. 1860, Zofii ok. 1866. Nazwiska świadków i chrzestnych odczytane niepewnie.');

update osoba set ur_data = '1885-10-14', ur_rok = 1885, ur_okolo = false,
  uwagi = uwagi || ' Porcja 63: ur. 14.10.1885 w Kierzkowie, ochrzczona 18.10.1885 (Cerekiew 143/1885, skan). Ślub 4.09.1910 w Cerekwi (skan aktu 37/1910): panna, 24 l., przy rodzicach w Kierzkowie.'
where id = 'marianna-sikora-kaim';

update osoba set ur_rok = 1889, ur_okolo = true, ur_miejsce = 'cerekiew', ur_miejsce_pewne = true,
  uwagi = uwagi || ' Porcja 63 (skany): przy ślubie 4.09.1910 Jan Sikorski, kawaler, 21 l., ur. w Kierzkowie (parafia Cerekiew), rodzice Mikołaj i Tekla z Nowakowskich, robotnicy z Kaptura. W 1913 Jan Sikora, robotnik z Kaptura, 24 l. – więc ur. ok. 1889. Nazwisko zapisywane raz Sikorski, raz Sikora.'
where id = 'jan-sikora-1910';

update osoba set ur_rok = 1860, ur_okolo = true,
  uwagi = uwagi || ' Porcja 63: w 1885 chłop z Kierzkowa, 25 l. (Cerekiew 143/1885, skan) – ur. ok. 1860.'
where id = 'szczepan-kaim';

update osoba set ur_rok = 1866, ur_okolo = true,
  uwagi = uwagi || ' Porcja 63: w 1885 19 l. (Cerekiew 143/1885, skan) – ur. ok. 1866.'
where id = 'zofia-kaim-lugowska';

update osoba set pewnosc = 'prawdopodobne',
  uwagi = uwagi || ' Porcja 63: w 1910 robotnik w Kapturze (akt ślubu syna 37/1910, skan).'
where id = 'mikolaj-sikorski';

update osoba set pewnosc = 'prawdopodobne',
  uwagi = uwagi || ' Porcja 63: „Tekla z Nowakowskich”, w 1910 w Kapturze (akt ślubu syna 37/1910, skan).'
where id = 'tekla-sikorska-nowakowska';

update osoba set ur_data = '1913-01-07',
  uwagi = uwagi || ' Porcja 63: akt 51/1913 (skan): Stanisław ur. 7.01.1913 (25.12.1912 st.st.) o 1 w nocy w Kapturze, syn Jana Sikory, robotnika, 24 l., i Marianny z Kaimów, 27 l.; chrzestni Walenty (?) Jakubiak i Antonina Kaim. Bez adnotacji na marginesie.'
where id = 'stanislaw-sikora';

update rodzic set uzasadnienie = uzasadnienie || ' Porcja 63: urodzenie 51/1913 odczytane ze skanu – rodzice Jan Sikora i Marianna z Kaimów, Kaptur.'
where dziecko = 'stanislaw-sikora' and rodzic in ('jan-sikora-1910', 'marianna-sikora-kaim');

update rodzic set pewnosc = 'pewne', uzasadnienie = uzasadnienie || ' Porcja 63: potwierdzone skanem aktu ślubu 37/1910.'
where dziecko = 'jan-sikora-1910';

update malzenstwo set data = '1910-09-04', pewnosc = 'pewne',
  uwagi = 'Cerekiew 37/1910, skan aktu (FamilySearch): 22.08 / 4.09.1910, pan młody jako Jan Sikorski, potem w aktach jako Sikora.'
where a = 'jan-sikora-1910' and b = 'marianna-sikora-kaim';

update malzenstwo set pewnosc = 'prawdopodobne', uwagi = uwagi || ' Porcja 63: skan aktu 37/1910 – „Mikołaj Sikorski i Tekla z Nowakowskich”.'
where a = 'mikolaj-sikorski' and b = 'tekla-sikorska-nowakowska';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('skan:radom-jan:1913:U:51', 'stanislaw-sikora', 'urodzony', 'prawdopodobne', 'Stanisław, ur. 7.01.1913 w Kapturze; tożsamość z mężem Stanisławy – pytanie 57.'),
  ('skan:radom-jan:1913:U:51', 'jan-sikora-1910', 'ojciec', 'pewne', 'Jan Sikora, robotnik z Kaptura, 24 l.'),
  ('skan:radom-jan:1913:U:51', 'marianna-sikora-kaim', 'matka', 'pewne', 'Marianna z Kaimów, 27 l.'),
  ('familysearch:cerekiew:1910:M:37', 'jan-sikora-1910', 'pan młody', 'pewne', 'Jan Sikorski, 21 l., ur. Kierzków, syn Mikołaja i Tekli z Nowakowskich z Kaptura.'),
  ('familysearch:cerekiew:1910:M:37', 'marianna-sikora-kaim', 'panna młoda', 'pewne', 'Marianna Kaim, 24 l., ur. Kierzków, córka Szczepana i Zofii z Ługowskich.'),
  ('familysearch:cerekiew:1910:M:37', 'mikolaj-sikorski', 'ojciec pana młodego', 'pewne', 'Mikołaj Sikorski, robotnik z Kaptura.'),
  ('familysearch:cerekiew:1910:M:37', 'tekla-sikorska-nowakowska', 'matka pana młodego', 'pewne', 'Tekla z Nowakowskich.'),
  ('familysearch:cerekiew:1910:M:37', 'szczepan-kaim', 'ojciec panny młodej', 'pewne', 'Szczepan Kaim, chłop z Kierzkowa.'),
  ('familysearch:cerekiew:1910:M:37', 'zofia-kaim-lugowska', 'matka panny młodej', 'pewne', 'Zofia z Ługowskich.'),
  ('skan:cerekiew:1885:U:143', 'marianna-sikora-kaim', 'urodzona', 'pewne', 'Marianna, ur. 14.10.1885 w Kierzkowie, córka Szczepana i Zofii z Ługowskich – zgodnie z aktami 1910 i 1937.'),
  ('skan:cerekiew:1885:U:143', 'szczepan-kaim', 'ojciec', 'pewne', 'Szczepan Kaim, 25 l., chłop z Kierzkowa.'),
  ('skan:cerekiew:1885:U:143', 'zofia-kaim-lugowska', 'matka', 'pewne', 'Zofia z Ługowskich, 19 l.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 63: skan 51/1913 przeczytany – Stanisław ur. 7.01.1913 w Kapturze, na marginesie brak adnotacji o ślubie. Rozstrzygnie data urodzenia z nagrobka lub od Haliny (czy 7 stycznia 1913).'
where id = 57;

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (58, 'szczepan-kaim', 'Skąd pochodzili Szczepan Kaim (ur. ok. 1860) i Zofia z Ługowskich (ur. ok. 1866) – gdzie i kiedy wzięli ślub?',
   'Geneteka S: Kaim × Ługowska, Cerekiew i okolice, 1878–1885 (ślub przed narodzinami Marianny w 1885); potem urodzenia Szczepana ok. 1860 i Zofii ok. 1866 w Cerekwi. Duplikaty Cerekwi 1881–1886 mają skany w Szukajwarchiwach (58/129/0/1/65–69).', 2, 'otwarte'),
  (59, 'mikolaj-sikorski', 'Kim byli Mikołaj Sikorski i Tekla z Nowakowskich, robotnicy z Kaptura (1910), i gdzie urodził się ich syn Jan ok. 1889 w Kierzkowie?',
   'Geneteka U: Sikorski Jan, Cerekiew 1887–1891 (matka Nowakowska); S: Sikorski × Nowakowska, Cerekiew i Radom 1870–1890.', 2, 'otwarte');
