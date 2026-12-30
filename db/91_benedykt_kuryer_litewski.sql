-- Porcja 91 (30.12.2026): Benedykt w obwieszczeniach Kuryera Litewskiego 1825–1832 (Polona, fraza „Benedykt Nielubowicz”, 12 trafień).
--  * 1825 (nr 111, 114, 115): Sąd Taksatorsko-Exdywizorski majętności Krotów (pow. piński, masa Radziwiłłowska?):
--    „Benedykt Nielubowicz P. Z. P. [podsędek ziemski piński] Prezydujący Exdywizor”, ze Stanisławem Świeżyńskim i Stefanem Terleckim.
--  * 1831 (nr 151–153, 1 XII 1831): Sąd Exdywizorski dóbr Stolin (Idalia z Pociejów Sołtanowa): „Benedykt Nielubowicz Piński …
--    Sędziowie, Urzędnicy Sądu Exdywizorskiego” – wycinek.
--  * 1832 (nr 18–20, dekret 20 I 1832): ta sama exdywizja Stolina – „Benedykt Nielubowicz Sędzia Exdywizor”.
--  Dotąd te wzmianki były tylko w uwagach Benedykta (porcja 23); teraz jako dokumenty z dowodami.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:kuryer-litewski:1825:111', 'wzmianka prasowa',
   'Kuryer Litewski 1825, nr 111 (21 IX), dodatek, s. 8: exdywizja majętności Krotów w pow. pińskim – Benedykt Nielubowicz, podsędek ziemski piński, prezydujący', 1825, null, null, 'Wilno', 'polski',
   '{"tekst":"… Sąd Taxatorsko-Exdywizorski na dniu 9 [wrze]śnia do majętności Krotowa w powiecie pińskim położoney zjechawszy … W protokule podpisy takowe: Benedykt Nielubowicz P. Z. P. Prezydujący Exdywizor. Stanisław Świeżyński P. Z. P. Exdywizor. Stefan Terlecki Pisarz Z. P. Exdywizor. Stanisław Odrowąż Wysocki Ziemski Piński i Exdywizorski Rejent.","inne_wzmianki":["Kuryer Litewski 114/1825 i 115/1825 – to samo obwieszczenie"]}',
   'https://polona.pl/item-view/17650c48-4f21-43cc-9b57-2a2cbcb90d7e?page=7', '{}', '2026-12-30 22:05+01', 'browser',
   'Odczyt warstwy OCR (skan 8). „P. Z. P.” = podsędek ziemski piński (Świeżyński jest podsędkiem w Kalendarzyku 1825).'),
  ('polona:kuryer-litewski:1831:151', 'wzmianka prasowa',
   'Kuryer Litewski 1831, nr 151 (14 XII), dodatek: Sąd Exdywizorski dóbr Stolin – Benedykt Nielubowicz, sędzia piński', 1831, null, null, 'Wilno', 'polski',
   '{"tekst":"Jan Budzanowski Sędzia Ziemski Rzeczycki, Leon Kraszewski Piński, Mikołay Klott Dzieśnieński, Tomasz Żołądź Miński, Pisarze Ziemscy, Benedykt Nielubowicz Piński, i Aurelian Wolski Ihumeński, Sędziowie, Urzędnicy Sądu Exdywizorskiego. Oznaymujemy … JW. Idalii z Hrabiów Pociejów Hrabinie Sołtanowey … do dóbr Stolina … w Pińskim powiecie … Dattum 1831 roku decembra 1 dnia.","inne_wzmianki":["Kuryer Litewski 152 i 153/1831 – to samo","Kuryer Litewski 18, 19 i 20/1832: dekret z 20 I 1832, podpis „Benedykt Nielubowicz Sędzia Exdywizor. Leon Kraszewski Sędzia Exdywizorski. Tomasz Żołądź Exdywizor.”"]}',
   'https://polona.pl/item-view/b66d70b5-23e9-4f85-93ac-b63e22acecb1?page=4', '{polona_kuryer_litewski1831_151_benedykt.jpg}', '2026-12-30 22:03+01', 'browser',
   'Odczyt sprawdzony na skanie 5. Wymienieni sędziowie (Benedykt – piński, Wolski – ihumeński) to sędziowie ziemscy lub podsędkowie powołani do exdywizji; zgodne z Czeppe („od 1829 sędzia powiatu pińskiego”).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('polona:kuryer-litewski:1825:111', 'benedykt-tukalski-nielubowicz', 'podsędek ziemski piński, prezydujący exdywizor', 'pewne', 'Imię, nazwisko, urząd i powiat zgodne z Kalendarzykiem 1825.'),
  ('polona:kuryer-litewski:1831:151', 'benedykt-tukalski-nielubowicz', 'sędzia piński w Sądzie Exdywizorskim dóbr Stolin', 'pewne', 'Imię, nazwisko i powiat piński; zgodne z Czeppe (sędzia od 1829).')
) as x(klucz, osoba, rola, pewnosc, uz) on x.klucz = d.klucz;

update osoba set uwagi = uwagi || ' 30.12.2026 (porcja 91): Kuryer Litewski – 1825 prezydujący exdywizor majętności Krotów jako podsędek ziemski piński; 1831–1832 sędzia piński w Sądzie Exdywizorskim dóbr Stolin (Sołtanowej) – wycinek 1831.'
where id = 'benedykt-tukalski-nielubowicz';
