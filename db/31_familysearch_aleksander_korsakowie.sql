-- Porcja 31 (29.12.2026, ok. 20:55–21:30): gałąź Aleksandra, rodzina Korsaków, Planta-Murowana.
-- Odczyty i tłumaczenia: badania/skany/1890-1897-familysearch-irena-korsakowie.md,
-- dziennik: badania/familysearch/README.md i badania/polona/README.md. Daty w aktach – stary styl; w polach bazy – nowy styl.
-- Wynik:
--  * Irena (akt 19/1891 Pińsk, skan): ur. 20 IX 1890 s. st. w majątku Planta-Murowana parafii pińskiej, ochrzczona 8 II 1891 s. st.;
--    rodzice – szlachta Aleksander i Helena z Młodzianowskich T.-N.; chrzestni – ziemianin Iwan Benedyktowicz T.-N. (Jan Antoni) z Leokadią Nielubowicz.
--    Aleksander mieszkał więc w Plancie-Murowanej – majątku, który Antoni T.-N. sprzedał Aleksandrze Korol (hipoteka 1925; posiadanie Korolowej już w 1914).
--  * Korsakowie: ślub Janiny Korsak (Prużana 1897, akt 10, skan) – córka Iwana i Cecylii-Aleksandry z Andrzejkowiczów (?), z tego samego
--    majątku co Anna. Ponowny odczyt aktu 12/1896: matka Anny to „Цецилiи изъ Андржейковичевъ” – poprawka wcześniejszego „An… z Gryszkiewiczów (?)”.
--  * Odrzucone: zgon „Malwiny Konstantinowny Jurkowskiej”, wdowy, Pińsk 1913 (inna osoba – Malwina T.-N. była Karolówną).
--  * Indeks FamilySearch nie zna urodzeń Aleksandra ani Antoniego T.-N.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('familysearch:007766801:644:19', 'akt urodzenia',
   'Akt chrztu nr 19/1891, parafia rzymskokatolicka w Pińsku: Irena Tukalska-Nielubowicz', 1891, '19', 'Pińsk rzymskokatolicka', 'Pińsk', 'rosyjski',
   '{"chrzest":"8 II 1891 s. st. (20 II n. st.), kościół rzymskokatolicki w Pińsku, ks. Klemens (?) Dobkiewicz, ze wszystkimi obrzędami","dziecko":"Irena","rodzice":"szlachta Aleksander i Helena z Młodzianowskich Tukalscy-Nielubowiczowie, prawowici małżonkowie","urodzona":"20 IX 1890 s. st. (2 X n. st.), majątek Planta-Murowana (Плянта-Мурована), parafia pińska","chrzestni":"ziemianin Iwan Benedyktowicz Tukalski-Nielubowicz z Leokadią Nielubowicz","obecni":"Władysław (?) Szytt (?) z Aleksandrą Mogilańską (?)","indeks_familysearch":"6VS2-DYX7: Ирена Тукальска-Келюбович, ur. 20 września 1890, rodzice Александр Тукальский, Елена Млоддановска","film":"007766801, zdjęcie 644, lewa strona, 3. akt"}',
   'https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSM4-8S9S-Y', '2026-12-29 21:00+01', 'browser',
   'Odczytane ze skanu. Chrzestny Iwan Benedyktowicz = Jan Antoni, syn Benedykta (zm. 1909 w Warszawie); chrzestna Leokadia = jego żona z Mogilnickich. Nazwiska obecnych niepewne.'),
  ('familysearch:007766645:465:10', 'akt ślubu',
   'Akt ślubu nr 10/1897, parafia rzymskokatolicka w Prużanie: Marian-Tadeusz Dziekoński i Janina Korsak', 1897, '10', 'Prużana rzymskokatolicka', 'Prużana', 'rosyjski',
   '{"slub":"5 VI 1897 s. st. (17 VI n. st.), kościół rzymskokatolicki w Prużanie, ks. dziekan prużański (?)","pan_mlody":"szlachcic Marian-Tadeusz Dziekoński, kawaler, 22 l., z majątku Czachec (?)","panna_mloda":"szlachcianka Janina Korsak, panna, 19 l., z majątku Kut… (?), parafia prużańska","rodzice_pana_mlodego":"szlachta Albin-Jan-Narcyz-Eliasz (?) i Maria-Anna z Kiernożyckich (?) Dziekońscy","rodzice_panny_mlodej":"szlachta Iwan i Cecylia-Aleksandra z Andrzejkowiczów (?) Korsakowie","swiadkowie":"nieodczytane (m.in. Władysław …)","indeks_familysearch":"6VSL-64M1: Янина Корсак, 19 l., ojciec Иван Корсак; Мариан-Тадеуш Дзеконский, 22 l., ojciec Альбин-Иван-Нарциз-Елиам","film":"007766645, zdjęcie 465, lewa strona, akt 10"}',
   'https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSM4-DSCL-9', '2026-12-29 21:10+01', 'browser',
   'Odczytane ze skanu (kolumny 1–3). Janina to siostra Anny Korsak (żony Stanisława Benedykta): ten sam ojciec Iwan, ta sama matka Cecylia z Andrzejkowiczów (?), ta sama parafia i majątek, ślub pół roku po ślubie Anny.'),
  ('polona:d5ae5cf9-161c-4300-9859-ebc9175b3b47:s2', 'wzmianka prasowa',
   'Słowo R. 9, nr 288 (27 XII 1890), s. 2: licytacja dóbr przez Bank Wileński', 1890, null, null, 'Wilno', 'polski',
   '{"tekst":"Bank wileński wystawił na sprzedaż, odbyć się mającą w Wilnie d. 19 (31) b. m., następujące dobra ziemskie w guberni mińskiej ... W powiecie pińskim: Planta-Murowana 2,546 dzies., szacunek 60 [tys.?] rs., dług 35,712 rs. ... Nieńkowicze 1,549 dzies., szacunek 36,667 rs., dług 21,794 rs.","uwaga":"bez nazwisk właścicieli; liczby z warstwy OCR, częściowo zniekształcone"}',
   'https://polona.pl/item-view/d5ae5cf9-161c-4300-9859-ebc9175b3b47?page=1', '2026-12-29 21:20+01', 'browser',
   'Planta-Murowana i Nieńkowicze – oba majątki rodziny – zadłużone w Banku Wileńskim i wystawione na licytację na I 1891 (nie wiadomo, czy się odbyła).'),
  ('polona:5c55fc64-07fa-42ab-bed5-54439c0a46df:s14', 'wzmianka prasowa',
   'Zbiór Orzeczeń Sądu Najwyższego, Izba Cywilna 1927, półrocze 2, s. 14–15, orzeczenie 88 (26 VII 1927, I C 1252/26): Cyrlin przeciw Korolowi o Plantę-Murowaną', 1927, null, null, 'Warszawa', 'polski',
   '{"tekst":"przeciwko akcji spadkobiercy Aleksandry Korolowej – Sergjusza Korola o przywrócenie zakłóconego posiadania majątku Planta Murowana pozwany Mejer-Berek Cyrlin bronił się twierdzeniem, iż posiadanie jego, zapoczątkowane w roku 1914, oparte jest na całym szeregu umów i aktów, sporządzonych w roku 1914 i następnych (umowa z dnia 24 lutego 1914 roku, z dnia 25 lutego 1914 r., z dnia 28 maja 1917 i inn.) poczęści bezpośrednio z Aleksandrą Korolową, a poczęści pośrednio z osobami, swoje prawa od Korolowej wywodzącemi","wynik":"SN uchylił wyrok SO w Pińsku z 29 IV 1926 i przekazał sprawę do ponownego rozpoznania"}',
   'https://polona.pl/item-view/5c55fc64-07fa-42ab-bed5-54439c0a46df?page=13', '2026-12-29 21:25+01', 'browser',
   'Tukalscy niewymienieni. Wynika, że Aleksandra Korolowa władała Plantą-Murowaną już w 1914 r. – sprzedaż przez Antoniego T.-N. nastąpiła więc przed 1914, a wpis hipoteczny z 1925 ją tylko porządkował. Korolowa zmarła przed 1926 (spadkobierca Sergjusz Korol).');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne, zg_data, zg_rok, zg_miejsce, uwagi) values
  ('iwan-korsak', 'Iwan (Jan)', 'Korsak', null, 'M', false, '{tukalski}', 'pewne', null, null, false, null, false, null, null, null,
   'Szlachcic, ojciec Anny (ur. ok. 1875, żony Stanisława Benedykta T.-N.) i Janiny (ur. ok. 1878, ∞ 1897 Mariana-Tadeusza Dziekońskiego). Rodzina z majątku Kut… (?) w parafii prużańskiej (gub. grodzieńska). Żona: Cecylia(-Aleksandra) z Andrzejkowiczów (?). W akcie zgonu zięcia (1911) Anna to „Анна Ивановна”.'),
  ('cecylia-andrzejkowicz', 'Cecylia Aleksandra', 'Korsak', 'Andrzejkowicz', 'K', false, '{tukalski}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Żona Iwana Korsaka, matka Anny i Janiny. Akt ślubu Anny 12/1896 Prużana: „Цецилiи изъ Андржейковичевъ”; akt ślubu Janiny 10/1897 Prużana: „Цецилiи-Александры изъ Андржейковичевъ (?)”. Nazwisko rodowe odczytane z rękopisu – niepewne (Andrzejkowicz / Andrzejewicz?).'),
  ('janina-korsak', 'Janina', 'Dziekońska', 'Korsak', 'K', false, '{tukalski}', 'prawdopodobne', null, 1878, true, null, false, null, null, null,
   'Siostra Anny Korsak (te same imiona obojga rodziców, ten sam majątek i parafia). Ślub 5 VI 1897 s. st. w Prużanie z Marianem-Tadeuszem Dziekońskim (akt 10/1897, skan); miała 19 lat.'),
  ('marian-tadeusz-dziekonski', 'Marian Tadeusz', 'Dziekoński', null, 'M', false, '{tukalski}', 'pewne', null, 1875, true, null, false, null, null, null,
   'Mąż Janiny Korsak (ślub Prużana 1897, akt 10). Syn Albina-Jana-Narcyza-Eliasza (?) i Marii-Anny z Kiernożyckich (?) Dziekońskich; w 1897 z majątku Czachec (?).');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('anna-skorsak', 'iwan-korsak', 'pewne', 'Akt ślubu 12/1896 Prużana (skan): córka Iwana Korsaka; akt zgonu męża 26/1911 Pińsk: „Анна Ивановна изъ Корсаковъ”.'),
  ('anna-skorsak', 'cecylia-andrzejkowicz', 'prawdopodobne', 'Akt ślubu 12/1896 Prużana (skan, ponowny odczyt 29.12.2026): „Ивана и Цецилiи изъ Андржейковичевъ Корсаковъ” – imię czytelne, nazwisko rodowe niepewne.'),
  ('janina-korsak', 'iwan-korsak', 'pewne', 'Akt ślubu 10/1897 Prużana (skan): córka Iwana Korsaka.'),
  ('janina-korsak', 'cecylia-andrzejkowicz', 'prawdopodobne', 'Akt ślubu 10/1897 Prużana (skan): córka Cecylii-Aleksandry z Andrzejkowiczów (?).');

insert into malzenstwo (a, b, data, rok, miejsce, pewnosc, uwagi) values
  ('iwan-korsak', 'cecylia-andrzejkowicz', null, null, null, 'prawdopodobne', 'Rodzice Anny (ślub 1896) i Janiny (ślub 1897) – akty ślubu córek w Prużanie. Data i miejsce ich ślubu nieznane.'),
  ('marian-tadeusz-dziekonski', 'janina-korsak', '1897-06-17', 1897, 'pruzany', 'pewne', 'Akt ślubu 10/1897 Prużana (skan): 5 VI 1897 s. st. (= 17 VI n. st.); on 22 l., ona 19 l.');

update osoba set pewnosc = 'pewne',
  uwagi = uwagi || ' 29.12.2026 (porcja 31, skan aktu 19/1891 Pińsk): ojciec Ireny, „дворянинъ”; w 1890 mieszkał w majątku Planta-Murowana parafii pińskiej (gm. Pohost Zahorodzki) – tym samym, który później sprzedał Antoni T.-N. (Antoni to może syn albo brat Aleksandra). Chrzestnymi Ireny byli Jan Antoni (Iwan Benedyktowicz) i Leokadia – Aleksander był więc bliskim krewnym; może syn Jana i Leokadii albo młodszy syn Benedykta. Indeks FamilySearch nie zna jego urodzenia.'
where id = 'aleksander-tukalski-nielubowicz';

update osoba set pewnosc = 'pewne',
  uwagi = uwagi || ' 29.12.2026 (porcja 31): akt 19/1891 Pińsk (skan) – „Елены изъ Млодзяновскихъ”; nazwisko rodowe potwierdzone.'
where id = 'helena-mlodzianowska';

update osoba set pewnosc = 'pewne', ur_miejsce_pewne = false,
  uwagi = 'Córka Aleksandra T.-N. i Heleny z Młodzianowskich. Ur. 20 IX 1890 s. st. (2 X n. st.) w majątku Planta-Murowana parafii pińskiej, ochrzczona 8 II 1891 s. st. w Pińsku (akt 19/1891, skan). Chrzestni: Iwan Benedyktowicz (Jan Antoni) T.-N. i Leokadia Nielubowicz. Planta-Murowana nie ma w bazie miejsc (brak położenia).'
where id = 'irena-tukalska-nielubowicz';

update rodzic set pewnosc = 'pewne', uzasadnienie = 'Akt chrztu 19/1891 Pińsk (skan): córka Aleksandra i Heleny z Młodzianowskich.'
where dziecko = 'irena-tukalska-nielubowicz';

update malzenstwo set pewnosc = 'pewne',
  uwagi = uwagi || ' Akt chrztu córki Ireny 19/1891 Pińsk (skan): „законн. супр.”.'
where a = 'aleksander-tukalski-nielubowicz' and b = 'helena-mlodzianowska';

update osoba set
  uwagi = uwagi || ' 29.12.2026 (porcja 31): ponowny odczyt aktu 12/1896 – matka to Cecylia z Andrzejkowiczów (?), nie „An… z Gryszkiewiczów”. Siostra Janina, ∞ 1897 Marian-Tadeusz Dziekoński.'
where id = 'anna-skorsak';

update dokument set
  tresc = jsonb_set(tresc, '{rodzice_panny_mlodej}', '"szlachta Iwan (Jan) i Cecylia z Andrzejkowiczów (?) Korsakowie"'),
  uwagi = uwagi || ' Poprawka 29.12.2026 (porcja 31): matka panny młodej to „Цецилiи изъ Андржейковичевъ” (wcześniej błędnie „An… z Gryszkiewiczów”) – zgodnie z aktem ślubu siostry Janiny 10/1897.'
where klucz = 'familysearch:007766645:459:12';

update malzenstwo set
  uwagi = replace(uwagi, 'córka Iwana i An… (?) z Gryszkiewiczów (?)', 'córka Iwana i Cecylii z Andrzejkowiczów (?)')
where a = 'stanislaw-tukalski-nielubowicz' and b = 'anna-skorsak';

update osoba set
  uwagi = uwagi || ' 29.12.2026: chrzestny Ireny, córki Aleksandra T.-N. (Pińsk 1891, „помѣщикъ Иванъ Венедиктовичъ Тукальскiй-Нелюбовичъ”), z żoną Leokadią.'
where id = 'jan-tukalski-nielubowicz';

update osoba set
  uwagi = uwagi || ' 29.12.2026: chrzestna Ireny, córki Aleksandra T.-N. (Pińsk 1891, „Леокадiя Нелюбовичъ”).'
where id = 'leokadia-mogilnicka';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('familysearch:007766801:644:19', 'irena-tukalska-nielubowicz', 'ochrzczona', 'pewne', 'Akt chrztu, odczytany ze skanu.'),
  ('familysearch:007766801:644:19', 'aleksander-tukalski-nielubowicz', 'ojciec', 'pewne', 'Aleksander T.-N., szlachcic.'),
  ('familysearch:007766801:644:19', 'helena-mlodzianowska', 'matka', 'pewne', 'Helena z Młodzianowskich.'),
  ('familysearch:007766801:644:19', 'jan-tukalski-nielubowicz', 'chrzestny', 'pewne', '„Иванъ Венедиктовичъ Тукальскiй-Нелюбовичъ”, ziemianin – imię, patronimik i nazwisko się zgadzają.'),
  ('familysearch:007766801:644:19', 'leokadia-mogilnicka', 'chrzestna', 'prawdopodobne', '„Леокадiя Нелюбовичъ” – imię i nazwisko żony Jana; w akcie bez nazwiska rodowego.'),
  ('familysearch:007766645:465:10', 'janina-korsak', 'panna młoda', 'pewne', 'Akt ślubu, odczytany ze skanu.'),
  ('familysearch:007766645:465:10', 'marian-tadeusz-dziekonski', 'pan młody', 'pewne', 'Akt ślubu, odczytany ze skanu.'),
  ('familysearch:007766645:465:10', 'iwan-korsak', 'ojciec panny młodej', 'pewne', 'Iwan Korsak.'),
  ('familysearch:007766645:465:10', 'cecylia-andrzejkowicz', 'matka panny młodej', 'prawdopodobne', 'Cecylia-Aleksandra z Andrzejkowiczów (?).'),
  ('familysearch:007766645:459:12', 'iwan-korsak', 'ojciec panny młodej', 'pewne', 'Iwan Korsak (skan).'),
  ('familysearch:007766645:459:12', 'cecylia-andrzejkowicz', 'matka panny młodej', 'prawdopodobne', 'Cecylia z Andrzejkowiczów (?) – ponowny odczyt skanu 29.12.2026.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update pytanie set status = 'rozwiazane',
  wynik = '29.12.2026 (porcje 29–30): Stanisław Benedykt ur. 28 III 1865 s. st. (9 IV n. st.) w majątku Newel (?) parafii pińskiej (akt chrztu 32/1865), ślub 30 XI 1896 s. st. w Prużanie z Anną Korsak (akt 12/1896), zm. 22 II 1911 s. st. na stacji Łuków (akt 26/1911 Pińsk).'
where id = 43;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (porcja 31): Irena (ur. 1890) urodziła się w majątku Planta-Murowana, chrzestni Jan Antoni (Iwan Benedyktowicz) i Leokadia – Aleksander to bliski krewny, Planta-Murowana łączy go z Antonim (sprzedaż Korolowej przed 1914, hipoteka 1925). Indeks FamilySearch (kolekcja 4158550) nie ma urodzeń Aleksandra ani Antoniego – szukać w księgach Pińska ok. 1850–1870 bez indeksu albo w Geneteka/Metryki (Warszawa?). Słowo 288/1890: Planta-Murowana i Nieńkowicze na licytacji Banku Wileńskiego (I 1891).'
where id = 48;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (porcja 31): matka Anny to Cecylia(-Aleksandra) z Andrzejkowiczów (?), nie z Gryszkiewiczów; siostra Janina ∞ 1897 Dziekoński. Indeks FamilySearch nie daje urodzeń dzieci Iwana i Cecylii (Prużana może nie być zindeksowana). Pokrewieństwo II/III stopnia: szukać Andrzejkowiczów lub Korsaków wśród przodków Jurkowskich/O''Brienów.'
where id = 50;
