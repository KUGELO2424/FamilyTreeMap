-- Porcja 107 (31.12.2026): najstarsze ślady Tukalskich-Nielubowiczów w drukach źródłowych (Internet Archive, pełny tekst):
-- Jakub Tukalski, mostowniczy piński (1562, 1577); metropolita Józef (Anastazy) Nielubowicz-Tukalski i jego rodzice
-- Dymitr i Eudoksja z Olszewskich (PSB t. 55); spis szlachty-właścicieli z 1808 r. (Mutwica, Nieńkowicze);
-- księga adresowa gorzelni 1910 (Nieńkowicze – K. Tukalski-Nielubowicz).
-- Lata urodzenia nowych osób są szacunkowe (ur_okolo) – tylko po to, by stały we właściwym pokoleniu na planszy.
-- Nikt z nowych osób nie jest połączony z linią Bartłomiej → Lenart → Melchior → Stanisław: brak dowodu ciągłości.

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, ur_rok, ur_okolo, zg_rok, zyje, rod, pewnosc, uwagi) values
  ('jakub-tukalski-1562', 'Jakub', 'Tukalski', null, 'M', 1530, true, null, false, '{tukalski}', 'pewne',
   'Najstarszy znany z imienia Tukalski. 12.07.1562 w Pińsku „mostowniczy piński pan Jakub Tukalski” – jego sługa Gawryło diak pobierał „posokierne” od mostowych horodni na Jasiołdzie (skarga ziemianina Semena Daniłowicza Połkotyckiego przed podstarościm Sewastianem Połichnowskim; Wileńskie Centralne Archiwum, księga 12996 s. 213; wyd. A. S. Hruszewski 1901, dod. s. 135–136). Łozicki („Pińsk XVI stulecia”) opisuje go jako „mostowniczego”, który wraz z horodniczym Iwanem Kgodebskim kierował naprawą umocnień Pińska. 18.07.1577 w grodzie brzeskim Jakub Tukalski pozwał Łukasza Krzywonosa Worotynickiego „o nierozdzielenie się” w majątku Worotynicze (Wortynicze) oraz Wasyla Marcinowicza Worotynickiego o szkody (Opis Wileńskiego Archiwum, wyp. 10, nr 442) – zapewne ta sama osoba (imię, nazwisko, czas, sąsiedni powiat). Związek z późniejszymi Tukalskimi-Nielubowiczami niepotwierdzony; nazwisko w XVI w. występuje jeszcze bez przydomka Nielubowicz.'),
  ('dymitr-nielubowicz-tukalski', 'Dymitr', 'Nielubowicz-Tukalski', null, 'M', 1575, true, null, false, '{tukalski}', 'prawdopodobne',
   'Ojciec metropolity Józefa (Anastazego). Imiona rodziców metropolity – „Dymitr Nielubowicz i Eudoksja Olszewska” – podaje sejm-wielki.pl (bezpłatna lista nazwiska) za PSB t. 55 s. 621 (biogram autorstwa A. Mironowicza); tamże małżeństwo datowane ok. 1624 (szczegóły płatne – nie otwierano). Polska Wikipedia (za Mironowiczem): ojciec metropolity był wojskim pińskim i posiadał majątek Mutwica w pow. pińskim – ten sam majątek, który w XIX–XX w. należał do naszych Tukalskich-Nielubowiczów (Julian zm. 1846, Władysław zm. 1907, Stanisław, Hieronim). Niesiecki-Bobrowicz t. 9 s. 149 również wspomina wojskiego pińskiego, ojca metropolity Józefa. Wspólny majątek to poważna przesłanka pokrewieństwa z linią Bartłomieja/Stanisława, ale ciągłość posiadania Mutwicy od XVII do XIX w. nie jest udowodniona – dlatego brak połączenia w drzewie (pytanie 78). Uruski t. 12 s. 91 wymienia w XVII w. jeszcze Jerzego, posła pińskiego (sejm-wielki: Jerzy Nielubowicz ∞ Katarzyna Wojna, ok. 1636) – możliwy krewny Dymitra.'),
  ('eudoksja-olszewska', 'Eudoksja', 'Nielubowicz-Tukalska', 'Olszewska', 'K', 1580, true, null, false, '{tukalski}', 'prawdopodobne',
   'Matka metropolity Józefa (Anastazego) Nielubowicza-Tukalskiego, żona Dymitra (sejm-wielki.pl za PSB t. 55 s. 621; małżeństwo ok. 1624). Nic więcej nie wiadomo.'),
  ('jozef-tukalski-nielubowicz-metropolita', 'Józef (Anastazy)', 'Nielubowicz-Tukalski', null, 'M', 1600, true, 1675, false, '{tukalski}', 'prawdopodobne',
   'Prawosławny metropolita kijowski, święty prawosławny. Imię chrzestne Anastazy; ur. na przełomie XVI/XVII w. w pow. pińskim, herb Kościesza. Wg Wikipedii (za A. Mironowiczem, „Metropolita Józef Nielubowicz-Tukalski”): w latach 20. XVII w. w monasterze Św. Ducha w Wilnie; 1629 Kupiatycze; archimandryta monasteru leszczyńskiego pod Pińskiem (AVAK: „Józef Nielubowicz Tukalski – archimandryta leszczyński, starszy monastyru brackiego” – Akty Wileńskiej Komisji Archeograficznej); 1661 biskup mścisławski (białoruski); 1663 metropolita kijowski; 1664–1667 więziony w Malborku; potem przy hetmanie Doroszence w Czehryniu; pochowany w monasterze Mgarskim pod Łubniami. PSB t. 55 s. 621 podaje zgon 1675 (Wikipedia: 1675/1676; Biblioteka literatury Dawnej Rusi: 16.07.1675). Duchowny – bez potomstwa. Ważny dla rodu jako najwcześniejsza dobrze udokumentowana postać o nazwisku Nielubowicz-Tukalski i jako syn właściciela Mutwicy.');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('jozef-tukalski-nielubowicz-metropolita', 'dymitr-nielubowicz-tukalski', 'prawdopodobne', 'PSB t. 55 s. 621 (za sejm-wielki.pl): rodzice Dymitr Nielubowicz i Eudoksja Olszewska; Wikipedia: ojciec – wojski piński, właściciel Mutwicy.'),
  ('jozef-tukalski-nielubowicz-metropolita', 'eudoksja-olszewska', 'prawdopodobne', 'PSB t. 55 s. 621 (za sejm-wielki.pl).');

insert into malzenstwo (a, b, rok, kolejnosc_b, pewnosc, uwagi) values
  ('dymitr-nielubowicz-tukalski', 'eudoksja-olszewska', null, null, 'prawdopodobne', 'sejm-wielki.pl (lista bezpłatna) datuje małżeństwo na ok. 1624 – szczegóły za abonamentem, nieotwierane.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('druk:hruszewski-1901:pinsk-1562', 'druk',
   'A. S. Hruszewski, Pinskoje Polesje, cz. 2 (Kijów 1901), dodatek dokumentów, s. 135–136: skarga Semena Daniłowicza Połkotyckiego na sługę mostowniczego pińskiego Jakuba Tukalskiego, Pińsk 12 VII 1562', 1562, null, null, 'Pińsk', 'ruski (starobiałoruski)',
   '{"data":"12 lipca 1562, Pińsk","sad":"przed podstarościm pińskim Sewastianem Josifowiczem Połichnowskim, urzędnikiem drużyłowskim","skarzacy":"ziemianin Semen Daniłowicz Połkotycki","osoba":"mostowniczy piński pan Jakub Tukalski","sluga":"Gawryło diak","sprawa":"sługa zabrał kobyłę poddanemu Waśkowi Jackowiczowi zamiast pobrać posokierne za horodnie mostowe na Jasiołdzie","zrodlo_rekopis":"Wileńskie Centralne Archiwum, księga 12996, s. 213"}',
   'Streszczenie: ziemianin Semen Połkotycki skarżył się, że choć jego horodnie mostowe na Jasiołdzie były dobrze wykonane i dawał posokierne słudze mostowniczego pińskiego pana Jakuba Tukalskiego, Gawryle diakowi, ten nie przyjął opłaty, lecz 19 czerwca 1562 zabrał kobyłę jego poddanego i zastawił ją u złotnika pińskiego Jakuba za pół kopy groszy. W indeksie tomu: „Тукальскій Якубъ п. мостовничій П. 135”.',
   'https://archive.org/details/Grushevskij_A_Pinskoe_Polesje_Ocherk_istorii_Turovo_Pinskogo_kn_X_XVI_1901.pdf', '{}', '2026-12-31 16:30+01', 'browser',
   'Druk z 1901 r. (domena publiczna), pełny tekst w Internet Archive. Ten sam fakt streszcza A. Łozicki, „Pińsk XVI stulecia” (archive.org/details/kamunikat-9320-1.pdf): „мостовничий пан Якуб Тукальский” kierował z horodniczym Iwanem Kgodebskim pracami przy umocnieniach Pińska.'),
  ('druk:opis-vcad-10:442', 'druk',
   'Opis dokumentów Wileńskiego Centralnego Archiwum dawnych ksiąg aktowych, wyp. 10 (Wilno 1913): akta grodu brzeskiego, nr 442 – 18 VII 1577, Jakub Tukalski przeciw Worotynickim', 1577, '442', null, 'Brześć Litewski', 'rosyjski',
   '{"data":"18 lipca 1577","sad":"gród brzeski","tresc":"zeznanie woźnego o doręczeniu listu upominalnego od sądu ziemskiego i pozwów Łukaszowi Krzywonosowi Worotynickiemu ze skargi Jakuba Tukalskiego o nierozdzielenie się w majątku Worotynicze (Wortynicze) oraz Wasylowi Marcinowiczowi Worotynickiemu ze skargi tegoż Tukalskiego o niezadośćuczynienie za szkody","strona_ksiegi":"1557"}',
   null, 'https://archive.org/details/opis-dokumentov-vilenskogo-arhiva-vyp-1-10', '{}', '2026-12-31 16:20+01', 'browser',
   'Druk z 1913 r. (domena publiczna), plik T10 w zbiorze Internet Archive. W indeksie: „Тукальскій Якубъ 116”. Identyczność z mostowniczym z 1562 r. – prawdopodobna (imię, nazwisko, 15 lat różnicy, sąsiedni powiat). W tomach 6–9 tej samej serii (Upita, XVI–XVII w.) są też Nielubowiczowie/Nielubowie – inna, żmudzko-litewska rodzina.'),
  ('opracowanie:sejm-wielki:nielubowicz', 'opracowanie',
   'Sejm-Wielki.pl, bezpłatna lista osób o nazwisku Nielubowicz (za PSB t. 55 s. 621): Józef Tukalski-Nielubowicz (zm. 1675), rodzice Dymitr Nielubowicz i Eudoksja Olszewska', null, null, null, null, 'polski',
   '{"wpis":"TUKALSKI-NIELUBOWICZ Józef (zm. 1675) święty prawosławny metropolita kijowski (rodzice: Dymitr Nielubowicz i Eudoksja Olszewska)","zrodlo":"PSB t. 55 s. 621","malzenstwa":"Dymitr Nielubowicz × Eudoksja Olszewska (ok. 1624); Jerzy Nielubowicz × Katarzyna Wojna (ok. 1636)"}',
   null, 'https://www.sejm-wielki.pl/s/i.php?qt=Nielubowicz', '{}', '2026-12-31 15:40+01', 'browser',
   'Strony szczegółowe osób wymagają abonamentu – nie otwierano. Fakty przepisane z bezpłatnej listy wyników.'),
  ('opracowanie:wikipedia:jozef-nielubowicz-tukalski', 'opracowanie',
   'Wikipedia (pl), hasło „Józef Nielubowicz-Tukalski” (za A. Mironowiczem): życiorys metropolity; ojciec – wojski piński, właściciel Mutwicy', null, null, null, 'Mutwica', 'polski',
   '{"ojciec":"wojski piński, właściciel majątku Mutwica w pow. pińskim","herb":"Kościesza","imie_chrzestne":"Anastazy","urodzony":"przełom XVI/XVII w., pow. piński","kariera":"Wilno (monaster Św. Ducha, lata 20. XVII w.), Kupiatycze 1629, archimandryta leszczyński, 1661 biskup mścisławski, 1663 metropolita kijowski, 1664–1667 więziony w Malborku","pochowany":"monaster Mgarski pod Łubniami"}',
   null, 'https://pl.wikipedia.org/wiki/J%C3%B3zef_Nielubowicz-Tukalski', '{}', '2026-12-31 15:30+01', 'browser',
   'Główne źródło hasła: A. Mironowicz, „Metropolita Józef Nielubowicz-Tukalski” (praca współczesna – cytowane tylko fakty). Kluczowa dla rodu informacja: Mutwica w posiadaniu rodziny już w 1. poł. XVII w.'),
  ('opracowanie:kalik-2018:pinsk-1808', 'opracowanie',
   'J. Kalik, Movable Inn. The Rural Jewish Population of Minsk Guberniya 1793–1914 (De Gruyter 2018, CC BY-NC-ND): tab. 3.17 i 4.2 – wsie pow. pińskiego w 1808 r., właściciel Nielubowicz (Mutwica, Nieńkowicze, Mulczyce)', 1808, null, null, 'Mutwica', 'angielski',
   '{"zrodlo_archiwalne":"NIAB F. 138, op. 1, d. 7, s. 20–59 (1808)","tab_3_17":"pow. piński, gmina żydowska Pińsk: Mutwica (Mutvitsa) – właściciel Nielubowicz; Nieńkowicze (Nian''kovichi) – właściciel Nielubowicz; gmina Pohost Zarzeczny: Mulczyce (Mul''chitsy) i sąsiednia wieś – właściciel Nielubowicz","tab_4_2":"„Local szlachta (1808)”: Nielubowicz, pow. piński – 5 wsi (3 w gminie Pohost, 2 w gminie Pińsk), 5 karczmarzy","s_59":"Pohost Zarzeczny (ob. Zarzeczne) należał do rodziny Nielubowiczów"}',
   null, 'https://archive.org/details/oapen-20.500.12657-59530', '{}', '2026-12-31 16:10+01', 'browser',
   'Książka w otwartym dostępie (CC BY-NC-ND 3.0). Imię właściciela w tabelach nie podane. W 1808 r. Mateusz już nie żył (zm. 1797); dobra trzymali zapewne jego synowie: Julian (Mutwica) i/lub Benedykt (Nieńkowicze).'),
  ('druk:adresnaja-kniga-winokurennych-1910', 'druk',
   'Adresnaja kniga wsiech winokurennych zawodow w Rossijskoj imperii (Jurjew 1910), gubernia mińska: gorzelnia Nieńkowicka nr 124 – K. Tukalski-Nielubowicz', 1910, null, null, 'Nieńkowicze', 'rosyjski',
   '{"wpis":"Неньковичскій № 124 – К. Тукальскій-Нелюбовичъ","gubernia":"mińska"}',
   null, 'https://archive.org/details/ii-ii-1911', '{}', '2026-12-31 16:35+01', 'browser',
   'Pełny tekst w Internet Archive (zbiór „Winokurienije w Rossii”, plik datowany w metadanych błędnie na 1850 – strona tytułowa: Jurjew 1910). OCR tabeli jest pomieszany, ale nazwa zakładu i właściciel stoją obok siebie.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('druk:hruszewski-1901:pinsk-1562', 'jakub-tukalski-1562', 'wymieniony', 'pewne', 'Mostowniczy piński pan Jakub Tukalski, 1562.'),
  ('druk:opis-vcad-10:442', 'jakub-tukalski-1562', 'wymieniony', 'prawdopodobne', 'Jakub Tukalski, gród brzeski 1577 – ta sama osoba co mostowniczy z 1562 r.? Imię, nazwisko, czas i region zgodne.'),
  ('opracowanie:sejm-wielki:nielubowicz', 'jozef-tukalski-nielubowicz-metropolita', 'wymieniony', 'pewne', 'Biogram PSB t. 55 s. 621.'),
  ('opracowanie:sejm-wielki:nielubowicz', 'dymitr-nielubowicz-tukalski', 'ojciec', 'prawdopodobne', 'Rodzice metropolity wg PSB: Dymitr Nielubowicz i Eudoksja Olszewska.'),
  ('opracowanie:sejm-wielki:nielubowicz', 'eudoksja-olszewska', 'matka', 'prawdopodobne', 'Rodzice metropolity wg PSB.'),
  ('opracowanie:wikipedia:jozef-nielubowicz-tukalski', 'jozef-tukalski-nielubowicz-metropolita', 'wymieniony', 'pewne', 'Hasło o metropolicie.'),
  ('opracowanie:wikipedia:jozef-nielubowicz-tukalski', 'dymitr-nielubowicz-tukalski', 'ojciec', 'prawdopodobne', 'Ojciec metropolity – wojski piński, właściciel Mutwicy (bez imienia w haśle; imię z PSB).'),
  ('opracowanie:kalik-2018:pinsk-1808', 'julian-tukalski-nielubowicz', 'wymieniony', 'niepewne', 'W 1808 r. właściciel Mutwicy i Nieńkowicz to „Nielubowicz” bez imienia; Julian (1779–1846) związany z Mutwicą – najbardziej prawdopodobny właściciel albo współwłaściciel z braćmi.'),
  ('opracowanie:kalik-2018:pinsk-1808', 'benedykt-tukalski-nielubowicz', 'wymieniony', 'niepewne', 'Benedykt (1793–1856, zm. w Nieńkowiczach) – możliwy współwłaściciel Nieńkowicz w 1808 r. (miał wtedy 15 lat).'),
  ('druk:adresnaja-kniga-winokurennych-1910', 'kazimierz-tukalski-nielubowicz', 'wymieniony', 'prawdopodobne', 'Inicjał K. i majątek Nieńkowicze – Kazimierz (ur. 1878 w Nieńkowiczach) był właścicielem Nieńkowicz w latach 1905–1927.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set uwagi = uwagi || ' Porcja 107: w 1808 r. właścicielem Mutwicy, Nieńkowicz i Mulczyc był „Nielubowicz” (NIAB F.138 op.1 d.7, za J. Kalik 2018) – zapewne Julian lub bracia wspólnie.'
  where id = 'julian-tukalski-nielubowicz';

update osoba set uwagi = uwagi || ' Porcja 107: 1910 – gorzelnia nieńkowicka nr 124, właściciel „K. Tukalski-Nielubowicz” (Adresnaja kniga winokurennych zawodow, Jurjew 1910).'
  where id = 'kazimierz-tukalski-nielubowicz';

update osoba set uwagi = uwagi || ' Porcja 107: Niesiecki-Bobrowicz i Wikipedia (za Mironowiczem) łączą z Mutwicą już XVII-wiecznego wojskiego pińskiego Dymitra, ojca metropolity Józefa – możliwy krewny tej linii (pytanie 78). Najstarszy znany Tukalski to Jakub, mostowniczy piński 1562.'
  where id = 'bartlomiej-tukalski-nielubowicz';

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (78, 'dymitr-nielubowicz-tukalski', 'Czy Dymitr Nielubowicz, wojski piński i właściciel Mutwicy (ojciec metropolity Józefa, 1. poł. XVII w.), jest przodkiem lub bliskim krewnym linii Bartłomiej → Lenart → Melchior → Stanisław → Antoni?', 'Przeczytać biogram PSB t. 55 s. 621 i monografię A. Mironowicza (rodzeństwo metropolity, losy Mutwicy); księgi grodzkie i ziemskie pińskie (LVIA Wilno / NIAB Mińsk, F. 1781?) – działy Mutwicy w XVII–XVIII w.; Akty Wileńskiej Komisji Archeograficznej (tomy z aktami pińskimi). Szukać wzmianek o Mutwicy przed 1750 r.', 2, 'otwarte'),
  (79, 'jakub-tukalski-1562', 'Kim był Jakub Tukalski, mostowniczy piński (1562) i strona sporu o Worotynicze w grodzie brzeskim (1577)? Czy od niego pochodzą późniejsi Tukalscy-Nielubowiczowie?', 'Pisarska księga starostwa pińskiego 1561–1566 (wyd. Wilno 1874), Opis Wileńskiego Archiwum (wyp. 10 – inne wpisy z 1577 r.), Metryka Litewska; położenie Worotynicz (pow. brzeski? piński?).', 3, 'otwarte');
