-- Porcja 108 (31.12.2026): Akty Wileńskiej Komisji Archeograficznej (AVAK, 39 tomów, pełny tekst w Internet Archive)
-- i pińskie księgi pisarskie. Nowa osoba: Jerzy (Jurij) Nielubowicz-Tukalski – pisarz grodzki piński 1645,
-- wojski i podstarości piński 1649–1652, właściciel Ostrowicz (1648); żona Katarzyna z Wojnów (sejm-wielki, ok. 1636).
-- Metropolita Józef nosi w aktach z 1662 r. imiona „Józef Jan”.
-- Wynik ujemny: pińskie księgi pisarskie 1552–1555 (wyd. 1884) i 1561–1566 (wyd. 1874) nie znają Tukalskich;
-- „Mutwica” występuje tam tylko jako nazwa uroczysk i rzeczek.
-- Lata urodzenia szacunkowe (ur_okolo) – tylko dla właściwego pokolenia na planszy.

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, ur_rok, ur_okolo, zg_rok, zyje, rod, pewnosc, uwagi) values
  ('jerzy-nielubowicz-tukalski', 'Jerzy', 'Nielubowicz-Tukalski', null, 'M', 1600, true, null, false, '{tukalski}', 'pewne',
   'Ziemianin pow. pińskiego, urzędnik grodu pińskiego za starosty ks. Albrychta Stanisława Radziwiłła. 12.06.1645: „Jurij Nielubowicz Tukalski – pisarz” grodzki piński (obok podstarościego Andrzeja Terleckiego i sędziego Jana Protasowicza; AVAK t. 28 nr 173); jako pisarz grodzki podpisywał też wypisy z ksiąg grodzkich. 2.03.1648: sąd kopny w sprawie skargi „ziemianina pow. pińskiego Jurija Nielubowicza Tukalskiego” o kłusownictwo bobrów w jego majątku Ostrowicze (nad jeziorem Uzkim, koło Ladzinia), w imieniu pana występował jego urzędnik Iwan Drozdowicz; podejrzani bracia Wyłazcy z Soszna przysięgali w cerkwi porochońskiej (AVAK t. 18 nr 308). Od 19.04.1649 do co najmniej 13.08.1652 „wojski i podstarości piński” – przed nim zeznawano dziesiątki spraw kopnych i żydowskich z czasu powstania Chmielnickiego (AVAK t. 18, 28, 29, 33). Uruski (t. 12 s. 91) wymienia Jerzego Nielubowicza, posła pińskiego; sejm-wielki.pl – Jerzy Nielubowicz × Katarzyna Wojna, ok. 1636. Ten sam urząd wojskiego pińskiego, który wg Wikipedii (za Mironowiczem) piastował Dymitr, ojciec metropolity Józefa, oraz to samo pokolenie co metropolita, każą widzieć w Jerzym bliskiego krewnego (brata metropolity?) – niepotwierdzone (pytanie 80).'),
  ('katarzyna-wojna', 'Katarzyna', 'Nielubowicz-Tukalska', 'Wojna', 'K', 1610, true, null, false, '{tukalski}', 'prawdopodobne',
   'Żona Jerzego Nielubowicza (sejm-wielki.pl, bezpłatna lista nazwiska Nielubowicz: małżeństwo ok. 1636; szczegóły za abonamentem – nieotwierane). Wojnowie byli rodem urzędniczym pow. pińskiego (np. Kazimierz Wojna, pisarz ziemski piński 1662 – AVAK t. 12). Identyczność męża z Jerzym Nielubowiczem-Tukalskim z akt grodu pińskiego prawdopodobna: imię, nazwisko, czas, powiat.');

insert into malzenstwo (a, b, rok, kolejnosc_b, pewnosc, uwagi) values
  ('jerzy-nielubowicz-tukalski', 'katarzyna-wojna', null, null, 'prawdopodobne', 'sejm-wielki.pl datuje małżeństwo Jerzego Nielubowicza z Katarzyną Wojną na ok. 1636.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('druk:avak-18:308', 'druk',
   'Akty Wileńskiej Komisji Archeograficznej, t. 18: Akty o sądach kopnych (Wilno 1891), nr 308 (2 III 1648) – skarga Jurija Nielubowicza Tukalskiego o bobry w Ostrowiczach; akta 1649–1650 przed nim jako wojskim i podstarościm pińskim', 1648, '308', null, 'Ostrowicze', 'ruski (starobiałoruski) i polski',
   '{"nr_308":"2 III 1648, pow. piński: trzecia kopa w sprawie pobicia bobrów nad jeziorem Uzkim „za jeziorem od Ladinia” w gruncie ostrowickim; skarżący – ziemianin Jurij Nielubowicz Tukalski, w jego imieniu urzędnik Iwan Drozdowicz; podejrzani bracia Michajło Jakowowicz i Iwan Antonowicz Horehlady Wyłazcy z Soszna – przysięga w cerkwi porochońskiej (s. 358–360; wstęp tomu s. CXXIV omawia tę przysięgę)","podstarosci":"19 IV 1649, 14 V 1649, 21 IX 1649, 20 X 1649, 25 X 1649, 10 XII 1649, 31 XII 1649, 8 VI 1650, 9 VII 1650, 21 VI 1652 – „przede mną Jurjem Nielubowiczem Tukalskim, wojskim i podstarościm pińskim”","indeks":"Нелюбовичъ-Тукальскій Юрій, подстароста пинскій 359, 370–384, 390–391","zrodlo_rekopis":"księgi grodzkie pińskie (Wileńskie Centralne Archiwum)"}',
   'Streszczenie nr 308: urzędnik pana Tukalskiego trzeci raz skarżył przed kopą o kłusownicze pobicie bobrów żelazami w gruncie ostrowickim, do którego nikt poza właścicielem nie ma prawa „od Ostrowicz aż do mostu jeziora”. Kopa, nie mając dowodów, nakazała podejrzanym przysięgę oczyszczającą, którą złożyli w cerkwi.',
   'https://archive.org/details/bel-arch-avak', '{}', '2026-12-31 18:10+01', 'browser',
   'Druk z 1891 r. (domena publiczna). Pełny tekst: plik AVAK_18 w zbiorze „bel-arch-avak” oraz osobne kopie (archive.org/details/akty08aktogoog, archive.org/details/Volume18ActsOnCoppers).'),
  ('druk:avak-28:173', 'druk',
   'Akty Wileńskiej Komisji Archeograficznej, t. 28: Akty o Żydach (Wilno 1901), nr 173 (12 VI 1645) – Jurij Nielubowicz Tukalski pisarzem grodzkim pińskim; akta 1650–1652 przed nim jako wojskim i podstarościm', 1645, '173', null, 'Pińsk', 'ruski (starobiałoruski)',
   '{"nr_173":"12 VI 1645, roczki grodzkie pińskie „przed Andrzejem Terleckim, stolnikiem i podstarościm, Janem Protasowiczem sędzią a Jurjem Nielubowiczem Tukalskim pisarzem – urzędnikami sądowymi grodzkimi powiatu pińskiego” (s. ok. 210–212); sprawa Zelmana Jakubowicza, Żyda pińskiego","wypis":"wypis z ksiąg grodzkich pińskich (przywilej bpa Pachomiusza Oranskiego dla Żydów z 1640 r.) podpisany „Jurej Nielubowicz Tukalski, pisarz grodzki piński”","podstarosci":"13 IV 1650, 26 VIII 1650, 13 VIII 1652 (dwa akta) – wojski i podstarości piński","indeks":"Нелюбовичъ-Тукальскій Юрій, писарь 210, 212, 269; подстароста пинскій 343, 344, 346"}',
   null, 'https://archive.org/details/bel-arch-avak', '{}', '2026-12-31 18:20+01', 'browser',
   'Druk z 1901 r. (domena publiczna), plik AVAK_28. Także t. 29 (indeks: „Тукальскій Юрій Нелюбовичъ, пин. войскій и подстаростій”, akt z 5 VIII 1650) i t. 33 (dwa akta z 22 X 1650) – ten sam urząd.'),
  ('druk:avak-12:1662', 'druk',
   'Akty Wileńskiej Komisji Archeograficznej, t. 12 (Wilno 1883): akta Trybunału Litewskiego 1662 – fundacja Marii Radziwiłłowej dla monasteru Św. Ducha; „Józef Jan Nielubowicz Tukalski, archimandryta leszczyński, starszy monastyru wileńskiego”', 1662, null, null, 'Wilno', 'ruski (starobiałoruski)',
   '{"tresc":"oblata przez Stanisława Podolca, a w sądzie ziemskim pińskim przez Benedykta Rusanowicza Kaplińskiego, w imieniu „przewielebnego ojca Józefa Jana Nielubowicza Tukalskiego, archimandryty leszczyńskiego, starszego monastyru wileńskiego cerkwi Św. Ducha” – zapis Marii z hospodarów mołdawskich Januszowej Radziwiłłowej (folwark Żukowszczyzna, 200 000 zł dla monasteru Św. Ducha)","pisarz_ziemski_pinski":"Kazimierz Wojna (1662)"}',
   null, 'https://archive.org/details/bel-arch-avak', '{}', '2026-12-31 18:00+01', 'browser',
   'Druk z 1883 r. (domena publiczna), plik AVAK_12 (s. ok. 586–600); te same sprawy streszcza t. 11 (plik AVAK_11). Drugie imię „Jan” metropolity znane tylko z tego wypisu.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('druk:avak-18:308', 'jerzy-nielubowicz-tukalski', 'wymieniony', 'pewne', 'Ziemianin pow. pińskiego, właściciel Ostrowicz (1648); wojski i podstarości piński 1649–1652.'),
  ('druk:avak-28:173', 'jerzy-nielubowicz-tukalski', 'wymieniony', 'pewne', 'Pisarz grodzki piński 1645; wojski i podstarości piński 1650–1652.'),
  ('opracowanie:sejm-wielki:nielubowicz', 'jerzy-nielubowicz-tukalski', 'mąż', 'prawdopodobne', 'Jerzy Nielubowicz × Katarzyna Wojna, ok. 1636 – ta sama osoba co pisarz i podstarości piński? Imię, nazwisko, czas, powiat zgodne.'),
  ('opracowanie:sejm-wielki:nielubowicz', 'katarzyna-wojna', 'żona', 'prawdopodobne', 'Katarzyna Wojna, żona Jerzego Nielubowicza, ok. 1636.'),
  ('druk:avak-12:1662', 'jozef-tukalski-nielubowicz-metropolita', 'wymieniony', 'pewne', 'Józef Jan Nielubowicz Tukalski, archimandryta leszczyński, 1662.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set uwagi = uwagi || ' Porcja 108: w aktach Trybunału z 1662 r. (AVAK t. 12) występuje jako „Józef Jan Nielubowicz Tukalski”. Współczesny mu Jerzy Nielubowicz-Tukalski był pisarzem grodzkim (1645), a potem wojskim i podstarościm pińskim (1649–1652) – może brat (pytanie 80).'
  where id = 'jozef-tukalski-nielubowicz-metropolita';

update osoba set uwagi = uwagi || ' Porcja 108: urząd wojskiego pińskiego piastował w latach 1649–1652 Jerzy Nielubowicz-Tukalski (AVAK t. 18, 28) – może syn albo brat Dymitra (pytanie 80).'
  where id = 'dymitr-nielubowicz-tukalski';

update osoba set uwagi = uwagi || ' Porcja 108: pińskie księgi pisarskie 1552–1555 i 1561–1566 (wyd. 1884 i 1874) Tukalskich nie wymieniają; 39 tomów AVAK zna tylko Jakuba (1562/1577 – nie w AVAK), Jerzego (1645–1652) i metropolitę Józefa.'
  where id = 'jakub-tukalski-1562';

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (80, 'jerzy-nielubowicz-tukalski', 'Kim był Jerzy Nielubowicz-Tukalski (pisarz grodzki piński 1645, wojski i podstarości piński 1649–1652, właściciel Ostrowicz) dla Dymitra, wojskiego pińskiego i ojca metropolity Józefa? Syn (brat metropolity)? Czy Ostrowicze i Mutwica to jedne dobra rodzinne?', 'Biogram PSB t. 55 s. 621 i monografia A. Mironowicza (rodzeństwo metropolity); Urzędnicy Wielkiego Księstwa Litewskiego. Spisy, t. 7? (ziemia brzeska/pińska – wojscy i podstarościowie pińscy); położenie Ostrowicz nad jeziorem Uzkim (pow. piński, okolice Lahiszyna/Porochońska); księgi grodzkie pińskie 1640–1660 (LVIA F. 1781?).', 2, 'otwarte');
