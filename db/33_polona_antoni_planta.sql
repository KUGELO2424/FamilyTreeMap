-- Porcja 33 (29.12.2026, 21:31–21:39): Antoni T.-N. z Planty-Murowanej – czy to syn Aleksandra?
-- FamilySearch (indeks 4158550): brak urodzeń dzieci Aleksandra i Heleny poza Ireną, brak Antoniego T.-N. (zapytania: ojciec Александр
-- + matka Елена; matka Млодзяновская – odrzucone bez nazwiska; Антоний Нелюбович – 100 trafień, żadne o Tukalskich; dzieci Władysława
-- i Malwiny – tylko Stanisław).
-- Polona: dwie nowe wzmianki o dorosłym Antonim przed 1904 r. => urodził się raczej przed ok. 1875, więc NIE jest synem Aleksandra
-- (matka Aleksandra, Leokadia, ur. ok. 1838; Aleksander ur. najwcześniej ok. 1856). Pokrewieństwo dalej nieznane.
-- Dziennik: badania/polona/README.md („Antoni z Planty-Murowanej”).

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('polona:7a1a3cbd-3176-4140-b835-50906026bc6d:s10', 'wzmianka prasowa',
   'Poradnik Językowy R. 3, nr 8 (1 X 1903), s. 130: „Wielbłąd czy wielbłąd?” – list Antoniego Tukalskiego-Nielubowicza', 1903, null, null, null, 'polski',
   '{"tresc":"Krótki list czytelnika o formie „wielbłąd” w dawnych drukach (Jundziłł, Szacfajer, Gawłowicki) i o języku wykładowym w szkołach na Litwie do śmierci Aleksandra I; podpis: Antoni Tukalski-Nielubowicz (OCR: „-Nielubowics”). Miejsca nie podano."}',
   'https://polona.pl/item-view/7a1a3cbd-3176-4140-b835-50906026bc6d?page=9', '2026-12-29 21:32+01', 'browser',
   'Odczyt z warstwy OCR (skan 10). Autor dorosły w 1903 r., z Litwy/Polesia (pisze o szkołach na Litwie).'),
  ('polona:b1057e8a-13f9-4b0c-9287-82824dc14a6b:s251', 'opracowanie',
   'Kościoły i klasztory rzymskokatolickie dawnego województwa brzeskolitewskiego, t. 3 (Kraków 2016), s. 247–248: dawny kościół benedyktynów w Horodyszczu pod Pińskiem', 2016, null, null, 'Horodyszcze', 'polski',
   '{"tresc":"W 1899 r. kościół w Horodyszczu (dawni benedyktyni) sprzedano na rozbiórkę; w ratowanie go zaangażowani byli ziemianin Antoni Nielubowicz i Józefa Kurzeniecka z Pińska – pismo do Mikołaja II i carycy Marii Fiodorowny. 22 X 1899 sprawnik piński Junockiewicz oddał klucze miejscowym katolikom.","przypis":"brak przypisu wskazującego źródło wzmianki o Nielubowiczu na s. 247–248 (cytowane m.in. Skirmuntt 1923)"}',
   'https://polona.pl/item-view/b1057e8a-13f9-4b0c-9287-82824dc14a6b?page=250', '2026-12-29 21:37+01', 'browser',
   'Odczyt z warstwy OCR (skany 251–252). Opracowanie współczesne (licencja otwarta), nie źródło z epoki. „Antoni Nielubowicz” bez członu Tukalski – utożsamienie z Antonim T.-N. prawdopodobne (imię, ziemianin, okolice Pińska, ten czas).');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne, zg_data, zg_rok, zg_miejsce, uwagi) values
  ('antoni-tukalski-nielubowicz-planta', 'Antoni', 'Tukalski-Nielubowicz', null, 'M', false, '{tukalski}', 'pewne',
   null, null, false, null, false, null, null, null,
   'Ziemianin z Pińskiego, XIX/XX w. (nie mylić z Antonim, pułkownikiem, ur. 1704). Sprzedał Aleksandrze Korol majątek Planta-Murowana (gm. Pohost Zahorodzki, ok. 2240 dzies.) – przed 1914 (hipoteka Pińsk 1925; orzeczenie SN 1927). '
   || 'Prawdopodobnie ten sam „ziemianin Antoni Nielubowicz”, który w 1899 r. ratował kościół w Horodyszczu pod Pińskiem (opracowanie 2016) i Antoni T.-N., autor listu do Poradnika Językowego 8/1903. '
   || 'Dorosły już ok. 1899, więc ur. raczej przed ok. 1875 – nie syn Aleksandra (ojca Ireny ur. 1890, który sam mieszkał w Plancie-Murowanej w 1890). '
   || 'Nie syn Jana Antoniego i Leokadii (w 1911 Leokadia zostawiła tylko Aleksandra i Kazimierza) ani – wg indeksu FamilySearch – Władysława i Malwiny. Może brat Jana i Władysława (syn Benedykta) albo z innej gałęzi. Daty życia nieznane.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('polona:51a85f36-a94d-40c5-bc67-68ab08e21d0a:s16', 'antoni-tukalski-nielubowicz-planta', 'zbywca majątku', 'pewne', '„nabyty przez Aleksandrę Korol od Antoniego Tukalskiego-Nielubowicza” – Planta-Murowana.'),
  ('polona:7a1a3cbd-3176-4140-b835-50906026bc6d:s10', 'antoni-tukalski-nielubowicz-planta', 'autor listu', 'prawdopodobne', 'Pełne imię i nazwisko zgodne; brak miejsca – utożsamienie z właścicielem Planty nie jest pewne.'),
  ('polona:b1057e8a-13f9-4b0c-9287-82824dc14a6b:s251', 'antoni-tukalski-nielubowicz-planta', 'wzmianka', 'prawdopodobne', '„ziemianin Antoni Nielubowicz” w Pińsku 1899 – imię, stan i okolica zgodne.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update osoba set uwagi = uwagi
  || ' 29.12.2026 (porcja 33): Antoni T.-N., który sprzedał Plantę-Murowaną, był dorosły już ok. 1899 – raczej nie syn Aleksandra; FamilySearch nie zna innych dzieci Aleksandra i Heleny poza Ireną.'
where id = 'aleksander-tukalski-nielubowicz';

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (porcja 33): Antoni T.-N. (Planta-Murowana) dodany jako osoba bez rodziców: „ziemianin Antoni Nielubowicz” ratował kościół w Horodyszczu 1899 (opracowanie 2016), list do Poradnika Językowego 8/1903 – dorosły przed 1904, więc nie syn Aleksandra. Hipoteza do sprawdzenia: syn Benedykta (brat Jana i Władysława). Do sprawdzenia: Skirmuntt 1923 (Horodyszcze), Obwieszczenia 18A/1924 i Głos Poleski 1922 (Planta-Murowana), wpisy przyjezdnych „A. Tukalski-Nielubowicz ob. z Mińska” (Kurjer Warszawski 183/1888) i „…z gub. kaliskiej” (Czas 130/1896) – inicjał może oznaczać Aleksandra.'
where id = 48;
