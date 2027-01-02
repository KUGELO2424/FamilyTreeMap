-- Porcja 137 (2.01.2027): Antoni Tukalski-Nielubowicz z Planty-Murowanej był SYNEM ADAMA.
-- 1) Wileńskie Wiadomości Gubernialne 1890 nr 37, s. 26–27 – lista majątków Wileńskiego Banku Ziemskiego
--    wystawionych na licytację: nr 7812 „Тукальскаго-Нелюбовича, Антона Адамова”, pow. piński, 1 stan, „Плянта-Мурованая”,
--    2546 dzies., szacunek 60 000 rb, dług 35 763,48 rb; nr 3974 – ten sam Antoni Adamowicz, „Мостище”, 1365 dzies.;
--    nr 6424 – „Тукальскаго-Нелюбовича, Ивана Венедиктовича”, pow. piński, 3 stan, Nieńkowicze, 3208 dzies.
--    (Jan Antoni, syn Benedykta – zgodnie z drzewem). Te same pozycje w rocznikach 1885, 1888 i 1891.
-- 2) Mohylewskie Wiadomości Gubernialne 1893 nr 32, s. 114 – komornik Sądu Okręgowego w Mińsku: 2 VII 1893 licytacja
--    nieruchomości „помещику Антону Адамовичу Тукальскому-Нелюбовичу”: majątek Planta-Murowana (albo Eleonorowo)
--    z folwarkiem Mostyszcze i gorzelnią, 2646 + 1398 dzies., długi w Wileńskim Banku Ziemskim, las sprzedany na wyrąb
--    w 1881 r. na 36 lat Władysławowi Mańkowskiemu; wierzyciele m.in. Edmund Serafimowicz Korsak.
-- Patronimik „Adamowicz” + majątek Planta-Murowana, gdzie 1 VI 1838 zmarł Adam, syn Mateusza (Czeppe, s. 305),
-- + parafia Horodyszcze (tam pochowano Adama, a Antoni ratował kościół w 1899) – Antoni to syn Adama.
-- Przy okazji: żony i dzieci Adama według Czeppe (s. 305) oraz majątki rodziny w 1939 r. (wykaz Centrum J. Rokickiego).

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('ia:wilenskie-wg:1890:37', 'obwieszczenie prasowe',
   'Виленскія губернскія вѣдомости 1890 nr 37, s. 26–27: lista majątków gub. mińskiej zastawionych w Wileńskim Banku Ziemskim, wyznaczonych do sprzedaży', 1890, '7812, 3974, 6424', null, 'Wilno', 'rosyjski',
   '{"7812":"Тукальскаго-Нелюбовича, Антона Адамова | Минская губ., Пинскаго уѣзда, 1 станъ | имѣніе Плянта-Мурованая | 2546,08 дес. | оцѣнено 60000 р. | долгъ 35763 р. 48 к.",
     "3974":"Тукальскаго-Нелюбовича, Антона Адамовича | Пинскаго уѣзда, 1 станъ | Мостыще | 1365 дес. | 14839 р. | долгъ 7658 р. 27 к.",
     "6424":"Тукальскаго-Нелюбовича, Ивана Венедиктовича | Пинскаго уѣзда, 3 станъ | Неньковичи | 3208 дес. | 64091 р. | долгъ 37641 р. 51 к.",
     "inne_roczniki":"Antoni Adamowicz (Mostyszcze, nr 3974) także w WGW 1885 (pełny tekst IA, strony n119, n128, n304, n320, n330, n341), 1888 i 1891"}',
   'Nr 7812: Tukalski-Nielubowicz Antoni, syn Adama – pow. piński, 1. okrąg policyjny (stan), majątek Planta-Murowana, 2546 dziesięcin przyjętych w zastaw, wycena banku 60 000 rubli, pozostały dług 35 763 rb 48 kop. Nr 3974: ten sam – Mostyszcze, 1365 dzies. Nr 6424: Tukalski-Nielubowicz Iwan (Jan), syn Benedykta – pow. piński, 3. stan, Nieńkowicze, 3208 dzies.',
   'https://archive.org/details/VilnaProvincialGazette', '{/skany/ia_wilenskie_wg_1890_37_s26-27_tukalscy.jpg}', '2027-01-02 14:00+01', 'browser',
   'Internet Archive, kolekcja Vilna Provincial Gazette, plik „Виленские_губернские_ведомости_1890,_№_1_(3_янв.)_-_102_(29_дек.)”, skan n145. Domena publiczna (1890).'),
  ('ia:mohylewskie-wg:1893:32', 'obwieszczenie prasowe',
   'Могилевскія губернскія вѣдомости 1893 nr 32, s. 114: komornik Sądu Okręgowego w Mińsku – licytacja majątku Planta-Murowana (Eleonorowo) z folwarkiem Mostyszcze, własności Antoniego Adamowicza Tukalskiego-Nielubowicza', 1893, null, null, 'Mińsk', 'rosyjski',
   '{"tresc":"Судебный приставъ Минскаго окружнаго суда … объявляетъ, что 2 Іюля 1893 г. … будетъ продаваться съ публичнаго торга недвижимое имущество, принадлежащее помѣщику Антону Адамовичу Тукальскому-Нелюбовичу, состоящее въ Минской губ., въ Пинскомъ уѣздѣ и заключающееся въ имѣніи Плянта-Мурована съ фольваркомъ Мостыще, съ жилыми и холодными строеніями и въ б. винокуренномъ заводѣ, всей вообще земли въ им. Плянта 2646 дес. а въ Мостыще 1398 десят. Имѣніе это заложено въ Виленскомъ земельномъ банкѣ, которому числится долга на им. Плянта-Муровано или Елеонорово 85.598 руб., а на Мостыще 8183 р. 98 коп. Кромѣ сего, по контракту 5 Января 1881 г. лѣсъ въ имѣніяхъ проданъ на срубъ Владиславу Фердинандовичу Маньковскому срокомъ на 36 лѣтъ; назначено въ продажу на удовлетвореніе претензій: Эдуарда Цезаревича Олеши 1550 руб., Эдмунда Серафимовича Корсака 2000 руб., Стефаніи Бортновской 2600 руб. … оцѣнено Плянта-Муровано въ суммѣ 80000 р., а Мостыще въ суммѣ 25000 рублей, а все имѣніе въ 105,000 руб."}',
   'Komornik Sądu Okręgowego w Mińsku ogłasza, że 2 lipca 1893 r. w gmachu sądu sprzedana zostanie z licytacji nieruchomość należąca do ziemianina Antoniego Adamowicza Tukalskiego-Nielubowicza w pow. pińskim gub. mińskiej: majątek Planta-Murowana z folwarkiem Mostyszcze, budynkami i dawną gorzelnią, razem 2646 dzies. (Planta) i 1398 dzies. (Mostyszcze). Majątek zastawiony w Wileńskim Banku Ziemskim – dług na Plancie-Murowanej, czyli Eleonorowie, 85 598 rb, na Mostyszczu 8183,98 rb. Las sprzedany na wyrąb kontraktem z 5 I 1881 r. Władysławowi Mańkowskiemu na 36 lat. Sprzedaż na zaspokojenie roszczeń Edwarda Oleszy (1550 rb), Edmunda Korsaka (2000 rb) i Stefanii Bortnowskiej (2600 rb). Wycena: Planta-Murowana 80 000 rb, Mostyszcze 25 000 rb, razem 105 000 rb.',
   'https://archive.org/details/bel-arch-mogved', '{/skany/ia_mogilewskie_wg_1893_32_s114_antoni_adamowicz.jpg}', '2027-01-02 14:10+01', 'browser',
   'Internet Archive, kolekcja bel-arch-mogved, plik 1893/1893_032, skan n1 (s. 114). Domena publiczna (1893).'),
  ('druk:wykaz-majatkow-kresy:1939', 'spis adresowy',
   'Wykaz z nazwami majątków oraz z imionami i nazwiskami ich właścicieli z województw nowogródzkiego, białostockiego, poleskiego, wileńskiego i wołyńskiego (stan na 1 IX 1939), Centrum Dokumentacji J. Rokickiego, udost. kresy.genealodzy.pl', 1939, null, null, 'Pińsk', 'polski',
   '{"630":"LICHINICZE vel LECHINICZE – gm. Piaski, pow. wołkowyski – Helena Tukalska-Nielubowicz, Maria Leszczyńska i in.",
     "838":"NOWA ZIEMIA – gm. Moroczna, pow. piński – Anna i Hieronim-Jan Tukalscy-Nielubowicz",
     "862":"STAROSIELE – gm. Pohost Zahorodzki, pow. piński – Anna i Hieronim Tukalscy-Nielubowicz",
     "879":"NIEŃKOWICZE – gm. Moroczna, pow. piński – Kazimierz Tukalski-Nielubowicz"}',
   null, 'https://kresy.genealodzy.pl/programy/wykaz_z_kresow2.pdf', '{}', '2027-01-02 13:35+01', 'browser',
   'Wykaz sporządzony współcześnie na podstawie archiwów (Brześć, Grodno i in.); to nie dokument z epoki – traktujemy jako opracowanie.');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, ur_rok, ur_okolo, zg_rok, zyje, rod, pewnosc, uwagi) values
  ('gertruda-plaskowicka', 'Gertruda', 'Tukalska-Nielubowicz', 'Płaskowicka', 'K', null, false, null, false, '{tukalski}', 'prawdopodobne',
   'Pierwsza żona Adama, syna Mateusza – ślub ok. 1818; w 1820 urodziła się im córka Anna (Czeppe 2024, s. 305, za genealogią J. Płotnickiego i metrykami pińskimi – „Adam prawdopodobnie był żonaty dwukrotnie”).'),
  ('felicjanna-wagner', 'Felicjanna', 'Tukalska-Nielubowicz', 'Wagner', 'K', null, false, null, false, '{tukalski}', 'prawdopodobne',
   'Druga żona Adama, syna Mateusza – „parę lat” po ok. 1818; córka aptekarza z Pińska. Miała z Adamem trzech synów, w tym Mateusza Juliana (ur. 1823) (Czeppe 2024, s. 305). Zapewne matka Antoniego z Planty-Murowanej – nie potwierdzone.'),
  ('anna-tukalska-nielubowicz-1820', 'Anna', 'Tukalska-Nielubowicz', null, 'K', 1820, false, null, false, '{tukalski}', 'prawdopodobne',
   'Córka Adama i Gertrudy z Płaskowickich, ur. 1820 (Czeppe 2024, s. 305). Dalsze losy nieznane.'),
  ('mateusz-julian-tukalski-nielubowicz', 'Mateusz Julian', 'Tukalski-Nielubowicz', null, 'M', 1823, false, null, false, '{tukalski}', 'prawdopodobne',
   'Syn Adama i Felicjanny z Wagnerów, ur. 1823 – jeden z trzech synów z tego małżeństwa (Czeppe 2024, s. 305). Dalsze losy nieznane.');

insert into malzenstwo (a, b, rok, kolejnosc_b, pewnosc, uwagi) values
  ('adam-tukalski-nielubowicz', 'gertruda-plaskowicka', 1818, null, 'prawdopodobne', 'Ok. 1818 (Czeppe 2024, s. 305). Pierwsze małżeństwo Adama.'),
  ('adam-tukalski-nielubowicz', 'felicjanna-wagner', null, null, 'prawdopodobne', 'Po pierwszym małżeństwie, przed 1823 (Czeppe 2024, s. 305). Drugie małżeństwo Adama.');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('anna-tukalska-nielubowicz-1820', 'adam-tukalski-nielubowicz', 'prawdopodobne', 'Czeppe 2024, s. 305.'),
  ('anna-tukalska-nielubowicz-1820', 'gertruda-plaskowicka', 'prawdopodobne', 'Czeppe 2024, s. 305.'),
  ('mateusz-julian-tukalski-nielubowicz', 'adam-tukalski-nielubowicz', 'prawdopodobne', 'Czeppe 2024, s. 305.'),
  ('mateusz-julian-tukalski-nielubowicz', 'felicjanna-wagner', 'prawdopodobne', 'Czeppe 2024, s. 305.'),
  ('antoni-tukalski-nielubowicz-planta', 'adam-tukalski-nielubowicz', 'prawdopodobne',
   'Patronimik: „Антонъ Адамовичъ Тукальскій-Нелюбовичъ”, właściciel Planty-Murowanej i Mostyszcza (Wileńskie Wiadomości Gubernialne 1890 nr 37, Mohylewskie WG 1893 nr 32). Adam, syn Mateusza, zmarł 1 VI 1838 w Plancie i został pochowany w Horodyszczu (Czeppe, s. 305); Antoni w 1899 ratował kościół w Horodyszczu. Innego Adama Tukalskiego-Nielubowicza w pow. pińskim w tym czasie nie znamy (Adam z Słonimia pisał się tylko Nielubowicz).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('ia:wilenskie-wg:1890:37', 'antoni-tukalski-nielubowicz-planta', 'właściciel', 'pewne', 'Nr 7812 i 3974: „Антона Адамова/Адамовича” – Planta-Murowana (2546 dzies.) i Mostyszcze (1365 dzies.), pow. piński.'),
  ('ia:wilenskie-wg:1890:37', 'adam-tukalski-nielubowicz', 'ojciec Antoniego', 'prawdopodobne', 'Patronimik Antoniego „Adamowicz”.'),
  ('ia:wilenskie-wg:1890:37', 'jan-tukalski-nielubowicz', 'właściciel', 'pewne', 'Nr 6424: „Ивана Венедиктовича” – Nieńkowicze, 3208 dzies.'),
  ('ia:mohylewskie-wg:1893:32', 'antoni-tukalski-nielubowicz-planta', 'właściciel', 'pewne', 'Licytacja 2 VII 1893 majątku Planta-Murowana (Eleonorowo) z folwarkiem Mostyszcze „помѣщика Антона Адамовича Тукальскаго-Нелюбовича”.'),
  ('ia:mohylewskie-wg:1893:32', 'adam-tukalski-nielubowicz', 'ojciec Antoniego', 'prawdopodobne', 'Patronimik „Адамовичъ”.'),
  ('rcin:263024:czeppe', 'gertruda-plaskowicka', 'żona', 'prawdopodobne', 's. 305: pierwsza żona Adama, ok. 1818.'),
  ('rcin:263024:czeppe', 'felicjanna-wagner', 'żona', 'prawdopodobne', 's. 305: druga żona Adama, córka aptekarza z Pińska.'),
  ('rcin:263024:czeppe', 'anna-tukalska-nielubowicz-1820', 'córka', 'prawdopodobne', 's. 305: córka Adama i Gertrudy, 1820.'),
  ('rcin:263024:czeppe', 'mateusz-julian-tukalski-nielubowicz', 'syn', 'prawdopodobne', 's. 305: syn Adama i Felicjanny, ur. 1823.'),
  ('druk:wykaz-majatkow-kresy:1939', 'anna-skorsak', 'właścicielka', 'prawdopodobne', 'Nowa Ziemia (gm. Moroczna) i Starosiele (gm. Pohost Zahorodzki), z Hieronimem – stan na 1939.'),
  ('druk:wykaz-majatkow-kresy:1939', 'hieronim-tukalski-nielubowicz', 'właściciel', 'prawdopodobne', 'Nowa Ziemia i Starosiele, z matką Anną – stan na 1939.'),
  ('druk:wykaz-majatkow-kresy:1939', 'kazimierz-tukalski-nielubowicz', 'właściciel', 'prawdopodobne', 'Nieńkowicze, gm. Moroczna – stan na 1939.'),
  ('druk:wykaz-majatkow-kresy:1939', 'helena-mlodzianowska', 'wzmianka', 'niepewne', 'Lichinicze, gm. Piaski, pow. wołkowyski: „Helena Tukalska-Nielubowicz” – czy to żona Aleksandra, nie wiadomo.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set ur_rok = 1830, ur_okolo = true, pewnosc = 'pewne',
  uwagi = uwagi || ' Porcja 137 (2.01.2027): ROZSTRZYGNIĘTE – „Антонъ Адамовичъ Тукальскій-Нелюбовичъ”, czyli syn Adama (zm. 1838 w Plancie). Właściciel Planty-Murowanej (czyli Eleonorowa, 2546–2646 dzies.) i folwarku Mostyszcze (1365–1398 dzies.) z gorzelnią w pow. pińskim; oba majątki zastawione w Wileńskim Banku Ziemskim i od 1885 r. na listach zaległych (Wileńskie Wiadomości Gubernialne 1885, 1888, 1890 nr 37, 1891). W 1881 r. sprzedał las na wyrąb na 36 lat Władysławowi Mańkowskiemu; 2 VII 1893 licytacja całości przez Sąd Okręgowy w Mińsku (wycena 105 000 rb; wierzyciele E. Olesza, Edmund Korsak, Stefania Bortnowska) – Mohylewskie WG 1893 nr 32. Majątek jednak utrzymał co najmniej do ok. 1910 (sprzedaż Korolowej przed 1914). Urodzony najpóźniej w 1839 r. (ojciec zm. VI 1838) – rok 1830 to szacunek; zapewne jeden z trzech synów Adama i Felicjanny z Wagnerów (Czeppe). Żył jeszcze w 1903 r. (list do Poradnika Językowego).'
  where id = 'antoni-tukalski-nielubowicz-planta';

update osoba set
  uwagi = uwagi || ' Porcja 137: żony i dzieci wg Czeppe (s. 305) – ok. 1818 Gertruda Płaskowicka (córka Anna 1820), potem Felicjanna Wagner, córka aptekarza z Pińska (trzech synów, w tym Mateusz Julian ur. 1823); pochowany w Horodyszczu. Syn Antoni („Антонъ Адамовичъ”) – właściciel Planty-Murowanej 1885–1893 (Wileńskie i Mohylewskie Wiadomości Gubernialne).'
  where id = 'adam-tukalski-nielubowicz';

update osoba set
  uwagi = uwagi || ' Porcja 137: wykaz majątków z 1939 r. (Centrum J. Rokickiego) – „Helena Tukalska-Nielubowicz” współwłaścicielką Lichinicz (Lechinicz) w gm. Piaski, pow. wołkowyski; czy to ta Helena, nie wiadomo.'
  where id = 'helena-mlodzianowska';

insert into pobyt (osoba, miejsce, rok_od, rok_do, rodzaj, opis, pewnosc, zrodlo) values
  ('antoni-tukalski-nielubowicz-planta', 'planta-murowana', 1885, 1893, 'mieszkanie', 'ziemianin, właściciel Planty-Murowanej (Eleonorowa) z folwarkiem Mostyszcze i gorzelnią', 'pewne', 'Wileńskie WG 1885–1891 (Wileński Bank Ziemski); Mohylewskie WG 1893 nr 32'),
  ('adam-tukalski-nielubowicz', 'planta-murowana', 1838, 1838, 'mieszkanie', 'zmarł 1 VI 1838 „w Plancie”', 'prawdopodobne', 'Czeppe 2024, s. 305 (Horodyszcze, zgony 1838/33)'),
  ('adam-tukalski-nielubowicz', 'horodyszcze', 1838, 1838, 'pochowek', 'pochowany w Horodyszczu', 'prawdopodobne', 'Czeppe 2024, s. 305');

update pytanie set status = 'rozwiazane',
  wynik = '2.01.2027 (porcja 137): ostatnia niewiadoma – Antoni z Planty-Murowanej – rozstrzygnięta: „Антонъ Адамовичъ Тукальскій-Нелюбовичъ” (Wileńskie Wiadomości Gubernialne 1890 nr 37; Mohylewskie WG 1893 nr 32), syn Adama, brata Benedykta. Antoni jest więc stryjecznym bratem Jana Antoniego i Władysława.'
  where id = 48;

update pytanie set
  jak_sprawdzic = jak_sprawdzic || ' Porcja 137: Adam miał synów z Felicjanną Wagner (Czeppe) – synem Adama Aloizy być nie mógł (regent już 1823, synowie Adama ur. od ok. 1820). Internet Archive, pełny tekst 2.01.2027: „Aloizy Nielubowicz” – tylko Kuryer Litewski 1823–1829 (9 trafień, znane); formy rosyjskie (Алоизій Тукальскій, Алоизія Нелюбовича) – 0.'
  where id = 82;
