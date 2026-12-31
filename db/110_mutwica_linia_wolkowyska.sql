-- Porcja 110 (31.12.2026): ciągłość Mutwicy i linia wołkowyska.
-- 1) Aftanazy, „Dzieje rezydencji na dawnych kresach” cz. 1 t. 2 (1992), hasło Mutwica (s. 90–91, informacje od Hieronima):
--    dobra Tukalskich-Nielubowiczów od początku XVII w.; do 1863 r. folwark majątku Nienkowicze; po powstaniu wydzielona Władysławowi;
--    archiwum rodzinne z nadaniami Stefana Batorego i Jana Kazimierza. Utwór chroniony – tylko fakty.
-- 2) Herbarz 1757 (Zamość; katalog JBC: J. K. Siarczyński) – ponowny odczyt: synowie Stanisława (s. Melchiora) to m.in. dragon,
--    Walenty i Roch – zgodne z Antonim (porucznik dragonii 1743) i jego braćmi. To przekaz współczesny Antoniemu, starszy o 85 lat
--    od dodatku Bobrowicza: ogniwa Bartłomiej → Lenart → Melchior → Stanisław z „niepewne” na „prawdopodobne”.
-- 3) AVAK t. 20: Jan Nielubowicz, marszałek JKM powiatu lidzkiego, ż. Zofia Ryłówna (Wilno 1598, 1607) – herbarz 1757 każe
--    marszałkowi lidzkiemu, starszemu bratu Stefana, mieć na imię „Mieczysław”; utożsamienie niepewne (pytanie 81).

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, ur_rok, ur_okolo, zg_rok, zyje, rod, pewnosc, uwagi) values
  ('jan-nielubowicz-marszalek-lidzki', 'Jan', 'Nielubowicz', null, 'M', 1560, true, null, false, '{tukalski}', 'niepewne',
   'Marszałek JKM powiatu lidzkiego. 3.12.1598 z żoną Zofią Ryłówną kupił od Krzysztofa Zalewskiego i jego dzieci kamienicę przy ul. Świętojańskiej w Wilnie (obok domu szpitalnego) za 1500 kop groszy litewskich; 8.01.1607 sprzedał ją kanonikowi wileńskiemu Stefanowi Stanisławowi Wilczopolskiemu za 700 kop (AVAK t. 20, nr 14 i 157). W aktach bez przydomka Tukalski. Herbarz z 1757 r. pisze, że w pow. wołkowyskim było dwóch braci Tukalskich Nielubowiczów: starszy – marszałek lidzki (imię odczytane „Mieczysław”), ojciec dwunastu córek, które wyniosły majątek z rodu; młodszy Stefan – przodek linii wołkowyskiej (Bartłomiej → Lenart → Melchior → Stanisław → Antoni). Jan to jedyny znany z akt marszałek lidzki Nielubowicz około 1600 r. – utożsamienie z bratem Stefana niepewne.'),
  ('zofia-rylowna', 'Zofia', 'Nielubowicz', 'Ryłówna', 'K', 1570, true, null, false, '{tukalski}', 'pewne',
   'Żona Jana Nielubowicza, marszałka lidzkiego; współkupująca kamienicę w Wilnie 3.12.1598 (AVAK t. 20 nr 14).');

insert into malzenstwo (a, b, rok, kolejnosc_b, pewnosc, uwagi) values
  ('jan-nielubowicz-marszalek-lidzki', 'zofia-rylowna', null, null, 'pewne', 'Małżeństwem w 1598 r. (AVAK t. 20 nr 14).');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('druk:avak-20:14-157', 'druk',
   'Akty Wileńskiej Komisji Archeograficznej, t. 20 (Wilno 1893), nr 14 (3 XII 1598) i nr 157 (8 I 1607) – Jan Nielubowicz, marszałek JKM powiatu lidzkiego, kupuje i sprzedaje kamienicę przy ul. Świętojańskiej w Wilnie', 1598, '14, 157', null, 'Wilno', 'ruski (starobiałoruski)',
   '{"nr_14":"3 XII 1598: Krzysztof Zalewski z dziećmi (Anna Janowa Nierowska, Jadwiga, Mikołaj, Krzysztof) sprzedaje kamienicę przy ul. Świętojańskiej „panu Janowi Nielubowiczowi, marszałkowi JKM, i małżonce jego pani Zofii Ryłownie” za 1500 kop groszy litewskich","nr_157":"8 I 1607: „Jan Nielubowicz, marszałek JKM powiatu lidzkiego” sprzedaje tę kamienicę ks. Stefanowi Stanisławowi Wilczopolskiemu, kanonikowi wileńskiemu, za 700 kop groszy"}',
   null, 'https://archive.org/details/bel-arch-avak', '{}', '2026-12-31 19:30+01', 'browser',
   'Druk z 1893 r. (domena publiczna), plik AVAK_20. Indeks t. 21 zna też Stanisława i Dorotę Nielubowiczów (Grodzieńszczyzna, XVI w.) – bez związku z Tukalskimi.'),
  ('opracowanie:aftanazy-1992:mutwica', 'opracowanie',
   'R. Aftanazy, Dzieje rezydencji na dawnych kresach Rzeczypospolitej, cz. 1, t. 2: Województwa brzesko-litewskie i nowogródzkie (Wrocław 1992), hasło „Mutwica”, s. 90–91 (fot. 115: front dworu)', 1992, null, null, 'Mutwica', 'polski',
   '{"wlasnosc":"dobra Tukalskich-Nielubowiczów h. Kościesza od początku XVII w.","do_1863":"Mutwica była folwarkiem majątku Nienkowicze (5 km)","po_1863":"rodzice wydzielili Mutwicę Władysławowi (uczestnikowi powstania) po zakończeniu śledztwa; przebudował dawny dom","archiwum":"w dworze kufer z archiwum: nadania Stefana Batorego i Jana Kazimierza z podpisami i pieczęciami, dokumenty cyrylicą, papiery XVIII–XIX w.","pamiatki":"obrazy olejne pędzla Mateusza (2. poł. XVIII w.), m.in. „Kuszenie Zuzanny”; biblioteka historyczna; porcelana korecka; herb w tympanonie ganku","zrodlo":"wszystkie dane od ostatniego właściciela, Hieronima Tukalskiego-Nielubowicza; w haśle Hruszowa (s. 57) Hieronim jako krewny Marii Rodziewiczówny"}',
   null, 'https://archive.org/details/aftanazy-dzieje-rezydencji-cz.-1-t.-2-1992_202606', '{}', '2026-12-31 19:10+01', 'browser',
   'Utwór chroniony prawem autorskim (1992) – zapisane tylko fakty, bez cytatów. Przekaz rodzinny Hieronima, nie dokument: „od początku XVII w.” i nadania Batorego (1576–1586) to tradycja rodzinna, dotąd niepotwierdzona aktami.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('druk:avak-20:14-157', 'jan-nielubowicz-marszalek-lidzki', 'kupujący, sprzedający', 'pewne', 'Marszałek JKM powiatu lidzkiego 1598–1607.'),
  ('druk:avak-20:14-157', 'zofia-rylowna', 'żona', 'pewne', 'Współkupująca kamienicę w 1598 r.'),
  ('druk:herbarz-wielu-domow-1757:tukalscy', 'jan-nielubowicz-marszalek-lidzki', 'wymieniony', 'niepewne', 'Starszy brat Stefana, marszałek lidzki, 12 córek – herbarz podaje imię „Mieczysław”.'),
  ('druk:herbarz-wielu-domow-1757:tukalscy', 'lenart-tukalski-nielubowicz', 'wymieniony', 'prawdopodobne', 'Syn Bartłomieja, ojciec Melchiora (z Siewkowiczówny).'),
  ('druk:herbarz-wielu-domow-1757:tukalscy', 'melchior-tukalski-nielubowicz', 'wymieniony', 'prawdopodobne', 'Syn Lenarta, mąż Rodziewiczówny, ojciec Stanisława.'),
  ('druk:herbarz-wielu-domow-1757:tukalscy', 'stanislaw-tukalski-nielubowicz-czesnik', 'wymieniony', 'prawdopodobne', 'Syn Melchiora; czterech synów: pierwszy w regimencie dragonii, Walenty, Roch i czwarty; bracia Stanisława Ludwik(?), Wacław, Piotr, Jan, Gabriel w pow. wołkowyskim.'),
  ('druk:herbarz-wielu-domow-1757:tukalscy', 'antoni-tukalski-nielubowicz', 'wymieniony', 'prawdopodobne', 'Najstarszy syn Stanisława „w regimencie dragonii” (imię nieczytelne w OCR) – Antoni był porucznikiem dragonii od 1743 r.; bracia Walenty i Roch zgodni.'),
  ('opracowanie:aftanazy-1992:mutwica', 'hieronim-tukalski-nielubowicz', 'informator', 'pewne', 'Ostatni właściciel Mutwicy; źródło wszystkich danych w haśle.'),
  ('opracowanie:aftanazy-1992:mutwica', 'wladyslaw-tukalski-nielubowicz', 'wymieniony', 'pewne', 'Po powstaniu 1863 dostał od rodziców Mutwicę wydzieloną z Nienkowicz i przebudował dwór.'),
  ('opracowanie:aftanazy-1992:mutwica', 'mateusz-tukalski-nielubowicz', 'wymieniony', 'pewne', 'Autor obrazów olejnych przechowywanych w Mutwicy; sekretarz 1784, współpracownik Naruszewicza.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update rodzic set pewnosc = 'prawdopodobne',
  uzasadnienie = uzasadnienie || ' Porcja 110: to samo ogniwo podaje herbarz z 1757 r. („Procedencyja Tukalskich Nielubowiczów”), pisany za życia Antoniego i jego braci – źródło Bobrowicza.'
  where (dziecko, rodzic) in (('stanislaw-tukalski-nielubowicz-czesnik','melchior-tukalski-nielubowicz'),
                              ('melchior-tukalski-nielubowicz','lenart-tukalski-nielubowicz'),
                              ('lenart-tukalski-nielubowicz','bartlomiej-tukalski-nielubowicz'));

update osoba set uwagi = uwagi || ' Porcja 110: herbarz z 1757 r. (Zamość) potwierdza tę linię i pochodzenie od Stefana z pow. wołkowyskiego.'
  where id in ('bartlomiej-tukalski-nielubowicz','lenart-tukalski-nielubowicz','melchior-tukalski-nielubowicz');

update osoba set uwagi = uwagi || ' Porcja 110: herbarz z 1757 r. – czterech synów Stanisława: pierwszy w regimencie dragonii (= Antoni), Walenty, Roch i czwarty (nieczytelny; Julian lub Ignacy).'
  where id = 'stanislaw-tukalski-nielubowicz-czesnik';

update osoba set uwagi = uwagi || ' Porcja 110 (Aftanazy 1992, za Hieronimem): do 1863 r. Mutwica była folwarkiem Nienkowicz; po powstaniu rodzice wydzielili ją Władysławowi, który przebudował dwór (ganek na sześciu kolumnach, herb Kościesza w tympanonie).'
  where id = 'wladyslaw-tukalski-nielubowicz';

update osoba set uwagi = uwagi || ' Porcja 110: informator Aftanazego (hasła Mutwica i Hruszowa, „Dzieje rezydencji” cz. 1 t. 2, 1992) – opisał dwór, archiwum rodzinne z nadaniami Batorego i Jana Kazimierza, obrazy Mateusza; nazwany tam krewnym Marii Rodziewiczówny.'
  where id = 'hieronim-tukalski-nielubowicz';

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (81, 'jan-nielubowicz-marszalek-lidzki',
   'Czy Jan Nielubowicz, marszałek lidzki 1598–1607 (ż. Zofia Ryłówna), to „Mieczysław”, starszy brat Stefana z herbarza 1757 – i jak nazywał się ojciec Bartłomieja?',
   'Niesiecki (wyd. lipskie t. 7 s. 31–32 i t. 9 s. 149) dla marszałków lidzkich; Urzędnicy Wielkiego Księstwa Litewskiego. Spisy, t. 2 (województwo trockie, w tym pow. lidzki) – lista marszałków lidzkich ok. 1590–1610; metryki/księgi grodzkie wołkowyskie (AVAK nie ma tomu wołkowyskiego). Rody Ryłów.',
   2, 'otwarte');
