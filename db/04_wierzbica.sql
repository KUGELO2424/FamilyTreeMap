-- Porcja 04: faza 2, parafia Wierzbica: linia Cielniaków i Klimerów (przodkowie Stanisławy Szlezyngier z d. Cielniak).
-- Źródła: indeks Geneteki (badania/geneteka/wyniki/*.json, przeglądane w przeglądarce 29.12.2026)
-- i jeden skan odczytany na metryki.genealodzy.pl (badania/skany/1895-wierzbica-M-44-klimer-bieniek.md).
-- Pewność: sam indeks = 'prawdopodobne'; odczyt skanu = 'pewne' (tylko tam, gdzie tekst jest czytelny); hipotezy = 'niepewne'.

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, parafia, uwagi) values
  ('szczepanowka', 'Szczepanówka', 'wieś', 'gmina Wierzbica', 'radomski', 'mazowieckie', 'wierzbica-rk',
   'Wieś tuż obok Wierzbicy. Tu mieszkali Jan i Stanisława Cielniakowie (akt ślubu 1919, akt urodzenia 1925).'),
  ('polany', 'Polany', 'wieś', 'gmina Wierzbica', 'radomski', 'mazowieckie', 'wierzbica-rk',
   'Wieś na południowy wschód od Wierzbicy. Tu urodziła się i mieszkała Katarzyna Bieniek (akt ślubu 1895).');

-- Ojciec Stanisławy: rodzina nie znała imienia, akty podają Jana.
update osoba set imie = 'Jan', pewnosc = 'prawdopodobne',
  zg_data = '1938-04-08', zg_rok = 1938, zg_miejsce = 'wierzbica',
  uwagi = 'Syn Grzegorza i Maryanny z d. Wojtala. Ślub ze Stanisławą Klimer 23.02.1919 (akt 21/1919), mieszkał w Szczepanówce. '
       || 'Zmarł 08.04.1938 w parafii Wierzbica (akt 16/1938). Daty i miejsca urodzenia nie znamy: urodzenia Wierzbicy z lat 1841–1906 nie są zindeksowane w Genetece.'
where id = 'jan-cielniak';

update osoba set ur_miejsce = 'szczepanowka', pewnosc = 'prawdopodobne',
  uwagi = 'W akcie urodzenia 105/1925 (Wierzbica) zapisana jako Stanisława Zofia, ur. 15.05.1925 w Szczepanówce; '
       || 'rodzina podawała Wierzbicę (to parafia). Data zgadza się co do dnia z tym, co pamięta rodzina.'
where id = 'stanislawa-szlezyngier-1925';

update osoba set pewnosc = 'prawdopodobne',
  uwagi = 'Córka Feliksa Klimera i Katarzyny z d. Bieniek (akt ślubu 21/1919). Dwa małżeństwa: najpierw Jan Cielniak (zm. 1938), potem Duralski. '
       || 'Dzieci z Janem: Zygmunt (1920), Krystyna (1922, w indeksie matka „Klimek”), Stanisława Zofia (1925).'
where id = 'stanislawa-klimer';

update malzenstwo set data = '1919-02-23', rok = 1919, miejsce = 'wierzbica', pewnosc = 'prawdopodobne',
  uwagi = 'Akt 21/1919, parafia Wierzbica; w indeksie miejscowość Szczepanówka (zapewne zamieszkanie). Małżeństwo ustało śmiercią Jana w 1938 r.'
where a = 'jan-cielniak' and b = 'stanislawa-klimer';

update malzenstwo set uwagi = 'Ślub po śmierci Jana Cielniaka (08.04.1938). Brak w indeksie ślubów Wierzbicy i okolicy 1920–1944.'
where a = 'nn-duralski' and b = 'stanislawa-klimer';

insert into osoba
  (id, imie, nazwisko, nazwisko_rodowe, plec, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne, zyje, rod, pewnosc, uwagi)
values
  -- pokolenie 6
  ('grzegorz-cielniak', 'Grzegorz', 'Cielniak', null, 'M', null, false, null, true, false,
     '{szlezyngier}', 'prawdopodobne',
     'Ojciec Jana (akt ślubu 21/1919, akt zgonu 16/1938). Hipoteza do sprawdzenia: to ten sam Grzegorz, który miał córki z Eleonorą z d. Mierzwa '
     || '(1915, 1918) i zmarł 15.12.1939 w Wierzbicy jako syn Urbana i Józefy z d. Drożdż (akt 120/1939).'),
  ('maryanna-wojtala', 'Maryanna', 'Cielniak', 'Wojtala', 'K', null, false, null, true, false,
     '{szlezyngier}', 'prawdopodobne',
     'Matka Jana Cielniaka. Jeśli Grzegorz ożenił się ponownie z Eleonorą Mierzwą, Maryanna zmarła przed ok. 1914 r.'),
  ('feliks-klimer', 'Feliks', 'Klimer', null, 'M', 1861, true, 'wierzbica', true, false,
     '{szlezyngier}', 'pewne',
     'W akcie ślubu 44/1895 wdowiec, lat 34, urodzony i mieszkający w osadzie Wierzbica. Dzieci z Katarzyną: Stanisława (ślub 1919), Józef (ślub 1930). '
     || 'Prawdopodobnie z pierwszą żoną, Ludwiką z d. Jarząbek, miał córkę Maryannę (ślub 1902).'),
  ('katarzyna-bieniek', 'Katarzyna', 'Klimer', 'Bieniek', 'K', 1871, true, 'polany', true, false,
     '{szlezyngier}', 'pewne',
     'W akcie ślubu 44/1895 panna, lat 24 (odczyt niepewny), urodzona i mieszkająca we wsi Polany.'),
  -- pokolenie 7
  ('roman-klimer', 'Roman', 'Klimer', null, 'M', null, false, null, true, false,
     '{szlezyngier}', 'pewne',
     'Ojciec Feliksa. W 1895 r. już nie żył.'),
  ('karolina-siwierska', 'Karolina', 'Klimer', 'Siwierska', 'K', null, false, null, true, false,
     '{szlezyngier}', 'pewne',
     'Matka Feliksa („Karoliny z Siwierskich”, akt 44/1895). Hipoteza: to ta Karolina Klimer, wdowa z d. Siwirska, która 1893 r. w parafii Kowala-Stępocina '
     || 'wyszła za Konstantego Jabłońskiego; wtedy jej rodzicami byli Franciszek i Petronela z d. Dębska.'),
  ('dominik-bieniek', 'Dominik', 'Bieniek', null, 'M', null, false, null, true, false,
     '{szlezyngier}', 'pewne',
     'Ojciec Katarzyny. W 1895 r. już nie żył.'),
  ('magdalena-bieniek', 'Magdalena', 'Bieniek', null, 'K', null, false, null, true, false,
     '{szlezyngier}', 'pewne',
     'Matka Katarzyny. Nazwisko rodowe w akcie 44/1895 nieczytelne: zaczyna się na „L” (może Lis…/Lip…).');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('jan-cielniak', 'grzegorz-cielniak', 'prawdopodobne', 'Indeks aktu ślubu 21/1919 i aktu zgonu 16/1938: ojciec Grzegorz.'),
  ('jan-cielniak', 'maryanna-wojtala', 'prawdopodobne', 'Indeks aktu ślubu 21/1919 i aktu zgonu 16/1938: matka Maryanna z d. Wojtala.'),
  ('stanislawa-klimer', 'feliks-klimer', 'prawdopodobne', 'Indeks aktu ślubu 21/1919: ojciec Feliks.'),
  ('stanislawa-klimer', 'katarzyna-bieniek', 'prawdopodobne', 'Indeks aktu ślubu 21/1919: matka Katarzyna z d. Bieniek.'),
  ('feliks-klimer', 'roman-klimer', 'pewne', 'Skan aktu ślubu 44/1895: „syn zmarłego Romana”.'),
  ('feliks-klimer', 'karolina-siwierska', 'pewne', 'Skan aktu ślubu 44/1895: „i Karoliny z Siwierskich”.'),
  ('katarzyna-bieniek', 'dominik-bieniek', 'pewne', 'Skan aktu ślubu 44/1895: „córka zmarłego Dominika”.'),
  ('katarzyna-bieniek', 'magdalena-bieniek', 'pewne', 'Skan aktu ślubu 44/1895: „i Magdaleny z L…”.');

insert into malzenstwo (a, b, data, rok, miejsce, kolejnosc_b, pewnosc, uwagi) values
  ('feliks-klimer', 'katarzyna-bieniek', '1895-10-08', 1895, 'wierzbica', 1, 'pewne',
   'Akt 44/1895, Wierzbica, 26.09/08.10.1895 (kalendarz juliański/gregoriański). Dla Feliksa drugie małżeństwo (był wdowcem).'),
  ('grzegorz-cielniak', 'maryanna-wojtala', null, null, null, null, 'prawdopodobne',
   'Wiemy z aktów syna. Ślubu nie ma w indeksie Wierzbicy i okolicy 1878–1894 (wcześniejsze lata 1841–1877 niezindeksowane).'),
  ('roman-klimer', 'karolina-siwierska', null, null, null, null, 'pewne', 'Rodzice Feliksa (akt 44/1895).'),
  ('dominik-bieniek', 'magdalena-bieniek', null, null, null, null, 'pewne', 'Rodzice Katarzyny (akt 44/1895).');

-- Dokumenty. Klucz: <źródło>:<parafia>:<rok>:<U|M|Z>:<akt>.
insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:wierzbica:1895:M:44', 'akt ślubu',
   'Akt ślubu Feliksa Klimera i Katarzyny Bieniek, Wierzbica 1895', 1895, '44', 'wierzbica-rk', 'Wierzbica', 'rosyjski',
   '{"data":"1895-10-08","data_juliańska":"1895-09-26","godzina":"10 rano","swiadkowie":["Mateusz Kozak, 48 lat","Józef Duda (?), 70 lat"],
     "pan_mlody":{"imie":"Feliks","nazwisko":"Klimer","stan":"wdowiec","wiek":34,"urodzony":"osada Wierzbica","ojciec":"Roman (zm.)","matka":"Karolina z Siwierskich"},
     "panna_mloda":{"imie":"Katarzyna","nazwisko":"Bieniek","stan":"panna","wiek":"24 (?)","urodzona":"wieś Polany","ojciec":"Dominik (zm.)","matka":"Magdalena z L… (?)"},
     "zapowiedzi":3,"umowa_przedslubna":false,"udzielil":"ks. Wac. Skarżyński (?)","archiwum":"AP Radom, kod 0170d","plik":"41-45.jpg"}',
   'Działo się w osadzie Wierzbica 26 września / 8 października 1895 r. o 10 rano. W obecności świadków Mateusza Kozaka, lat 48, i Józefa Dudy (?), lat 70, '
   || 'mieszkańców Wierzbicy, zawarto religijny związek małżeński między Feliksem Klimerem, wdowcem, lat 34, synem zmarłego Romana i Karoliny z Siwierskich, '
   || 'urodzonym i mieszkającym w osadzie Wierzbica, a Katarzyną Bieniek, panną, lat 24 (?), córką zmarłego Dominika i Magdaleny z L… (?), urodzoną i mieszkającą we wsi Polany. '
   || 'Były trzy zapowiedzi, nowożeńcy nie zawarli umowy przedślubnej. Akt podpisał tylko ksiądz, bo stawający byli niepiśmienni.',
   'https://metryki.genealodzy.pl/index.php?op=pg&id=859&sy=1895&kt=2&plik=41-45.jpg',
   '2026-12-29 12:43+01', 'browser', 'Skan przeglądany online, nie pobrany. Pełny odczyt: badania/skany/1895-wierzbica-M-44-klimer-bieniek.md.'),
  ('geneteka:wierzbica:1919:M:21', 'indeks: akt ślubu',
   'Ślub Jana Cielniaka i Stanisławy Klimer, Wierzbica 1919 (indeks Geneteki)', 1919, '21', 'wierzbica-rk', 'Szczepanówka', 'polski',
   '{"data":"1919-02-23","pan_mlody":{"imie":"Jan","nazwisko":"Cielniak","ojciec":"Grzegorz","matka":"Maryanna Wojtala"},
     "panna_mloda":{"imie":"Stanisława","nazwisko":"Klimer","ojciec":"Feliks","matka":"Katarzyna Bieniek"},"ksiegi":"Archiwum Parafialne"}',
   null, 'https://familysearch.org/ark:/61903/3:1:939V-YJ9Y-B6',
   '2026-12-29 12:40+01', 'browser', 'Wynik: badania/geneteka/wyniki/S-07mz-3793-klimer-1860-1944-near.json. Skanu jeszcze nie oglądaliśmy.'),
  ('geneteka:wierzbica:1925:U:105', 'indeks: akt urodzenia',
   'Urodzenie Stanisławy Zofii Cielniak, Wierzbica 1925 (indeks Geneteki)', 1925, '105', 'wierzbica-rk', 'Szczepanówka', 'polski',
   '{"data_ur":"1925-05-15","imie":"Stanisława Zofia","ojciec":"Jan","matka":"Stanisława Klimer","ksiegi":"Archiwum Parafialne"}',
   null, null, '2026-12-29 12:05+01', 'browser', 'Wynik: badania/geneteka/wyniki/B-07mz-7936-cielniak-1907-1926.json. W indeksie brak linku do skanu.'),
  ('geneteka:wierzbica:1920:U:137', 'indeks: akt urodzenia',
   'Urodzenie Zygmunta Cielniaka, Wierzbica 1920 (indeks Geneteki)', 1920, '137', 'wierzbica-rk', 'Wierzbica', 'polski',
   '{"data_ur":"1920-09-01","imie":"Zygmunt","ojciec":"Jan","matka":"Stanisława Klimer"}',
   null, 'https://familysearch.org/ark:/61903/3:1:939V-YJSM-8R', '2026-12-29 12:05+01', 'browser', 'Brat Stanisławy (ur. 1925).'),
  ('geneteka:wierzbica:1922:U:193', 'indeks: akt urodzenia',
   'Urodzenie Krystyny Cielniak, Wierzbica 1922 (indeks Geneteki)', 1922, '193', 'wierzbica-rk', 'Wierzbica', 'polski',
   '{"data_ur":"1922-10-30","imie":"Krystyna","ojciec":"Jan","matka":"Stanisława Klimek (sic)"}',
   null, null, '2026-12-29 12:05+01', 'browser', 'Siostra Stanisławy. W 1943 r. wyszła za Stefana Pyzarę (akt 28/1943).'),
  ('geneteka:wierzbica:1938:Z:16', 'indeks: akt zgonu',
   'Zgon Jana Cielniaka, Wierzbica 1938 (indeks Geneteki)', 1938, '16', 'wierzbica-rk', 'Wierzbica', 'polski',
   '{"data_zgonu":"1938-04-08","imie":"Jan","ojciec":"Grzegorz","matka":"Marianna Wojtala","ksiegi":"Archiwum Parafialne"}',
   null, 'https://familysearch.org/ark:/61903/3:1:939V-YJS7-M7',
   '2026-12-29 12:44+01', 'browser', 'Wynik: badania/geneteka/wyniki/D-07mz-7935-cielniak-1900-1948-near.json. Skan poda wiek, czyli rok urodzenia.'),
  ('geneteka:wierzbica:1930:M:13', 'indeks: akt ślubu',
   'Ślub Józefa Klimera i Wiktorii Pluskwy, Wierzbica 1930 (indeks Geneteki)', 1930, '13', 'wierzbica-rk', 'Wierzbica', 'polski',
   '{"data":"1930-02-18","pan_mlody":{"imie":"Józef","nazwisko":"Klimer","ojciec":"Feliks","matka":"Katarzyna Bieniek"},
     "panna_mloda":{"imie":"Wiktorja","nazwisko":"Pluskwa","ojciec":"Jakób","matka":"Katarzyna Piskorz"}}',
   null, 'https://familysearch.org/ark:/61903/3:1:939V-YJSM-JL', '2026-12-29 12:40+01', 'browser', 'Brat Stanisławy z d. Klimer.'),
  ('geneteka:wierzbica:1902:M:8', 'indeks: akt ślubu',
   'Ślub Wincentego Balany i Maryanny Klimer, Wierzbica 1902 (indeks Geneteki)', 1902, '8', 'wierzbica-rk', 'Wierzbica', 'polski',
   '{"data":"1902-02-04","panna_mloda":{"imie":"Maryanna","nazwisko":"Klimer","ojciec":"Feliks","matka":"Ludwika Jarząbek"}}',
   null, 'https://metryki.genealodzy.pl/metryki.php?op=kt&ar=4&zs=0170d&sy=1902&kt=2', '2026-12-29 12:40+01', 'browser',
   'Prawdopodobnie córka Feliksa z pierwszego małżeństwa (był wdowcem w 1895 r.).'),
  ('geneteka:kowala:1893:M:41', 'indeks: akt ślubu',
   'Ślub Konstantego Jabłońskiego i Karoliny Klimer z d. Siwirska, Kowala-Stępocina 1893 (indeks Geneteki)', 1893, '41', 'kowala-rk', 'Parznice', 'polski',
   '{"pan_mlody":{"imie":"Konstanty","nazwisko":"Jabłoński","ojciec":"Wojciech","matka":"Joanna Chyłkowska","stan":"wdowiec"},
     "panna_mloda":{"imie":"Karolina","nazwisko":"Klimer","nazwisko_rodowe":"Siwirska","stan":"wdowa","ojciec":"Franciszek","matka":"Petronela Dębska"}}',
   null, 'https://metryki.genealodzy.pl/metryki.php?op=kt&ar=4&zs=0143d&sy=1893&kt=2', '2026-12-29 12:40+01', 'browser',
   'Hipoteza: panna młoda to matka Feliksa Klimera. Do potwierdzenia skanem.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.pewnosc::pewnosc, v.uz
from (values
  ('skan:wierzbica:1895:M:44', 'feliks-klimer', 'pan młody', 'pewne', 'Imię i nazwisko powtórzone po polsku w akcie.'),
  ('skan:wierzbica:1895:M:44', 'katarzyna-bieniek', 'panna młoda', 'pewne', 'Imię i nazwisko powtórzone po polsku w akcie.'),
  ('skan:wierzbica:1895:M:44', 'roman-klimer', 'ojciec pana młodego', 'pewne', '„Romana i Karoliny z Siwierskich”, zapisane po polsku.'),
  ('skan:wierzbica:1895:M:44', 'karolina-siwierska', 'matka pana młodego', 'pewne', '„Romana i Karoliny z Siwierskich”, zapisane po polsku.'),
  ('skan:wierzbica:1895:M:44', 'dominik-bieniek', 'ojciec panny młodej', 'pewne', '„Dominika i Magdaleny z L…”, zapisane po polsku.'),
  ('skan:wierzbica:1895:M:44', 'magdalena-bieniek', 'matka panny młodej', 'pewne', 'Imię czytelne, nazwisko rodowe nie.'),
  ('geneteka:wierzbica:1919:M:21', 'jan-cielniak', 'pan młody', 'prawdopodobne', 'Tylko indeks; skan na FamilySearch.'),
  ('geneteka:wierzbica:1919:M:21', 'stanislawa-klimer', 'panna młoda', 'prawdopodobne', 'Tylko indeks; zgadza się z pamięcią rodziny (Stanisława z d. Klimer, mąż Cielniak).'),
  ('geneteka:wierzbica:1919:M:21', 'grzegorz-cielniak', 'ojciec pana młodego', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:wierzbica:1919:M:21', 'maryanna-wojtala', 'matka pana młodego', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:wierzbica:1919:M:21', 'feliks-klimer', 'ojciec panny młodej', 'prawdopodobne', 'Tylko indeks; ta sama para co w akcie 44/1895.'),
  ('geneteka:wierzbica:1919:M:21', 'katarzyna-bieniek', 'matka panny młodej', 'prawdopodobne', 'Tylko indeks; ta sama para co w akcie 44/1895.'),
  ('geneteka:wierzbica:1925:U:105', 'stanislawa-szlezyngier-1925', 'dziecko', 'prawdopodobne', 'Data urodzenia zgodna co do dnia z pamięcią rodziny.'),
  ('geneteka:wierzbica:1925:U:105', 'jan-cielniak', 'ojciec', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:wierzbica:1925:U:105', 'stanislawa-klimer', 'matka', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:wierzbica:1920:U:137', 'jan-cielniak', 'ojciec', 'prawdopodobne', 'Akt urodzenia rodzeństwa Stanisławy.'),
  ('geneteka:wierzbica:1920:U:137', 'stanislawa-klimer', 'matka', 'prawdopodobne', 'Akt urodzenia rodzeństwa Stanisławy.'),
  ('geneteka:wierzbica:1922:U:193', 'jan-cielniak', 'ojciec', 'prawdopodobne', 'Akt urodzenia rodzeństwa Stanisławy.'),
  ('geneteka:wierzbica:1922:U:193', 'stanislawa-klimer', 'matka', 'niepewne', 'W indeksie nazwisko matki „Klimek”: zapewne błąd zapisu lub indeksu.'),
  ('geneteka:wierzbica:1938:Z:16', 'jan-cielniak', 'zmarły', 'prawdopodobne', 'Te same imiona rodziców co w akcie ślubu 1919.'),
  ('geneteka:wierzbica:1938:Z:16', 'grzegorz-cielniak', 'ojciec zmarłego', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:wierzbica:1938:Z:16', 'maryanna-wojtala', 'matka zmarłego', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:wierzbica:1930:M:13', 'feliks-klimer', 'ojciec pana młodego', 'prawdopodobne', 'Brat Stanisławy; te same imiona rodziców.'),
  ('geneteka:wierzbica:1930:M:13', 'katarzyna-bieniek', 'matka pana młodego', 'prawdopodobne', 'Brat Stanisławy; te same imiona rodziców.'),
  ('geneteka:wierzbica:1902:M:8', 'feliks-klimer', 'ojciec panny młodej', 'niepewne', 'Hipoteza: pierwsze małżeństwo Feliksa (z Ludwiką Jarząbek).'),
  ('geneteka:kowala:1893:M:41', 'karolina-siwierska', 'panna młoda', 'niepewne', 'Hipoteza: wdowa Klimer z d. Siwirska to matka Feliksa.')
) v(klucz, osoba, rola, pewnosc, uz)
join dokument d on d.klucz = v.klucz;

-- Zagadki: co rozwiązane, co nowe.
update pytanie set status = 'rozwiazane', wynik = 'Jan Cielniak: akt urodzenia 105/1925 i akt ślubu 21/1919 (Wierzbica, indeks Geneteki).'
where osoba = 'stanislawa-szlezyngier-1925' and tresc like 'Jak miał na imię ojciec%';
update pytanie set status = 'rozwiazane', wynik = '23.02.1919, parafia Wierzbica, akt 21/1919; para mieszkała w Szczepanówce.'
where osoba = 'stanislawa-klimer' and tresc like 'Kiedy i gdzie Cielniak%';
update pytanie set status = 'rozwiazane', wynik = 'Feliks Klimer i Katarzyna z d. Bieniek, pobrani w Wierzbicy 1895 (akt 44/1895, skan odczytany).'
where osoba = 'stanislawa-klimer' and tresc like 'Kim byli rodzice%';
update pytanie set
  jak_sprawdzic = 'Jan Cielniak zmarł 08.04.1938, więc drugi ślub był później. W Wierzbicy i okolicy do 1944 r. go nie ma: sprawdzić lata po 1944 (USC/parafia), Radom, zapytać Lidię.'
where osoba = 'nn-duralski';

insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet) values
  ('jan-cielniak', 'Kiedy i gdzie urodził się Jan Cielniak?',
   'Skan aktu zgonu 16/1938 (FamilySearch 939V-YJS7-M7) poda wiek i może miejsce urodzenia. Urodzenia Wierzbicy 1841–1906 nie są zindeksowane w Genetece: przejrzeć skany ksiąg (metryki, AP Radom 0170d) za lata ok. 1888–1898.', 1),
  ('grzegorz-cielniak', 'Czy Grzegorz, ojciec Jana, to ten sam Grzegorz Cielniak, który miał dzieci z Eleonorą Mierzwą i zmarł w 1939 r. (syn Urbana i Józefy Drożdż)?',
   'Skan aktu zgonu 120/1939 (wiek, żona), akt ślubu Grzegorza z Eleonorą Mierzwą, akt zgonu Maryanny z d. Wojtala.', 1),
  ('maryanna-wojtala', 'Skąd pochodziła Maryanna z d. Wojtala i kiedy zmarła?',
   'W indeksie ślubów Wierzbicy i okolicy (1878–1903) brak jej ślubu z Grzegorzem; w parafii Iłża jest rodzina Wojtal. Zgony Wierzbicy 1841–1914 niezindeksowane: skany.', 2),
  ('magdalena-bieniek', 'Jakie nazwisko rodowe miała Magdalena, matka Katarzyny Bieniek?',
   'Skany urodzeń Wierzbicy ok. 1860–1880 (niezindeksowane): rodzeństwo Katarzyny z Polan; jej własny akt ok. 1870–1872.', 2),
  ('karolina-siwierska', 'Czy Karolina Klimer z d. Siwirska, która w 1893 r. wyszła za Konstantego Jabłońskiego, to matka Feliksa?',
   'Skan aktu 41/1893 Kowala-Stępocina (metryki, zespół 0143d): wiek, miejsce urodzenia, wzmianka o pierwszym mężu Romanie.', 2),
  ('feliks-klimer', 'Kiedy zmarł Feliks Klimer? Kim była jego pierwsza żona?',
   'Zgony Wierzbica 1919–1948 (nazwisko Klimer); ślub Feliksa z Ludwiką Jarząbek ok. 1880–1890.', 2);

insert into ciekawostka (osoba, temat, tytul, tresc, dokument, pewnosc)
select 'feliks-klimer', 'Dokumenty', 'Ślub w dwóch kalendarzach',
  'Akt ślubu Feliksa Klimera i Katarzyny Bieniek z 1895 r. jest po rosyjsku i ma dwie daty: 26 września i 8 października. '
  || 'Pierwsza jest według kalendarza juliańskiego, którego używała Rosja, druga według gregoriańskiego, którym żyli parafianie. '
  || 'Imiona i nazwiska ksiądz powtórzył po polsku.',
  d.id, 'pewne'
from dokument d where d.klucz = 'skan:wierzbica:1895:M:44';
