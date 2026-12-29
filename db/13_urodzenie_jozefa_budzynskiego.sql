-- Porcja 13: urodzenie Józefa Budzyńskiego, ojca Józefy (Geneteka, 29.12.2026 15:01), indeks bez skanu.
-- Źródło: badania/geneteka/wyniki/B-07mz-wszystkie-budzynski-pawlowska-1845-1866.json.
-- Dopasowanie: imię, nazwisko, oboje rodzice z nazwiskiem rodowym matki zgodni z aktem ślubu 65/1882; parafia Lekowo jak później Regimin.

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, uwagi) values
  ('klice', 'Klice', 'wieś', 'gmina Regimin', 'ciechanowski', 'mazowieckie',
   'W 1859 r. w parafii Lekowo. Tu urodził się Józef Budzyński, ojciec Józefy (akt 2/1859).');

update osoba set ur_rok = 1859, ur_okolo = true, ur_miejsce = 'klice',
  uwagi = 'Ojciec Józefy. Urodzony w Klicach, parafia Lekowo (akt urodzenia 2/1859, indeks: „pogrobowiec”, ojciec zmarł przed jego urodzeniem; niski numer, więc przełom 1858 i 1859 r.). '
       || 'Ślub w 1882 r. w parafii Ciechanów (Niechodzin, akt 65) z Feliksą Niewiadomską. Syn Józefa i Ludwiki z d. Pawłowska. '
       || 'Stolarz w Regiminie; żył w 1925 r. i był obecny przy ślubie córki (ustne zezwolenie, bo była niepełnoletnia). Wdowiec od 1920 r. '
       || 'Prawdopodobni starsi bracia (ci sami rodzice, indeks, parafia Sulerzyż, wieś Chotum): Julian ur. 15.02.1850 (akt 9) i Jan ur. 15.01.1852 (akt 4); niepotwierdzone.'
where id = 'jozef-budzynski';

update osoba set zg_rok = 1858, zg_okolo = true,
  uwagi = 'Ojciec Józefa Budzyńskiego, dziadek Józefy (indeks aktu ślubu syna 65/1882, Ciechanów). '
       || 'Zmarł przed urodzeniem syna Józefa (akt 2/1859, Lekowo: „pogrobowiec”), więc ok. 1858. '
       || 'Ok. 1850–1852 mieszkał prawdopodobnie w Chotumiu (parafia Sulerzyż), gdzie urodzili się Julian i Jan z matką Ludwiką Pawłowską. Ur. ok. 1810–1830.'
where id = 'jozef-budzynski-st';

update osoba set
  uwagi = 'Matka Józefa Budzyńskiego, babka Józefy (indeks aktu ślubu 65/1882, Ciechanów). W 1859 r. wdowa w Klicach (parafia Lekowo), gdzie urodził się syn pogrobowiec. '
       || 'Prawdopodobnie też matka Juliana (1850) i Jana (1852) z Chotumia, parafia Sulerzyż.'
where id = 'ludwika-pawlowska';

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('geneteka:lekowo:1859:U:2', 'indeks: akt urodzenia',
   'Urodzenie Józefa Budzyńskiego (Budzieńskiego), Lekowo 1859 (indeks Geneteki)', 1859, '2', 'lekowo-rk', 'Klice', 'polski',
   '{"imie":"Józef","nazwisko":"Budzieński","inne_nazwiska":["Budzyński"],"ojciec":"Józef","matka":"Ludwika Pawłowska","uwagi":"pogrobowiec","ksiegi":"AP Warszawa Oddział w Mławie"}',
   null, '2026-12-29 15:01+01', 'browser',
   'Indeks bez daty. Skan poda datę urodzenia i może datę zgonu ojca. Ten sam wynik: Julian (1850, akt 9) i Jan (1852, akt 4), Sulerzyż, Chotum, ci sami rodzice – nie dodani jako osoby.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, 'prawdopodobne', v.uz
from (values
  ('geneteka:lekowo:1859:U:2', 'jozef-budzynski', 'dziecko', 'Imię, nazwisko i oboje rodzice zgodni z aktem ślubu 65/1882; parafia Lekowo, gdzie potem mieszkał; wiek 23 lat przy ślubie wiarygodny.'),
  ('geneteka:lekowo:1859:U:2', 'jozef-budzynski-st', 'ojciec (zmarły)', 'Wymieniony w indeksie; „pogrobowiec”, więc zmarł przed urodzeniem syna.'),
  ('geneteka:lekowo:1859:U:2', 'ludwika-pawlowska', 'matka', 'Wymieniona w indeksie.')
) v(dok, osoba, rola, uz)
join dokument d on d.klucz = v.dok;

update pytanie set
  jak_sprawdzic = jak_sprawdzic || ' Urodzenie Józefa już znalezione: akt 2/1859 Lekowo (Klice), indeks.'
where osoba = 'jozef-budzynski' and tresc like 'Skan aktu ślubu 65/1882%';

insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet) values
  ('jozef-budzynski-st', 'Zgon Józefa Budzyńskiego (ok. 1858) i jego ślub z Ludwiką Pawłowską',
   'Geneteka (mazowieckie): zgony Budzyński/Budzieński 1857–1859 (Lekowo, Sulerzyż); śluby Budzyński + Pawłowska ok. 1835–1850. Akt zgonu poda wiek i rodziców Józefa.', 3);
