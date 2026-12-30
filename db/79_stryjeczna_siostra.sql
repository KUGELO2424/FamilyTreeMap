-- Porcja 79 (30.12.2026): kim jest „stryjeczna siostra” z powieści „Malwa” Hieronima (pytanie 68)?
--  * Analiza bazy: Władysław (1834–1907) zostawił według aktu zgonu 110/1907 tylko syna Stanisława-Benedykta.
--    Hieronim nie miał więc stryja w ścisłym sensie. Najbliższe „stryjeczne siostry” to córki stryjecznych braci
--    jego ojca, czyli synów Jana Antoniego: Aleksandra (córka Irena, ur. 1890 w Plancie-Murowanej) i Kazimierza
--    z Nienkowicz (ślub 1905, dzieci nieznane). Irena pasuje do akcji powieści (od początku XX w. do czasów po II wojnie).
--    To tylko hipoteza („niepewne”).
--  * Polona (treść): Zbiór Orzeczeń Sądu Najwyższego 1927, nr 112 – sprawa opieki nad umysłowo chorym
--    Hipolitem-Marianem Młodzianowskim. Helena Tukalska-Nielubowicz (matka Ireny) była stroną pozwaną
--    (opiekunowie lub członkowie rady familijnej). Opiekunką była Maria Leszczyńska, „jej brata” – kolejna siostra Hipolita.
--    Sprawa szła przed Sądem Okręgowym w Równem (1924), Apelacyjnym w Lublinie (1925) i SN (5 X 1927).
--  * Bez wyników: „Irena Tukalska”, „Ireny Tukalskiej”, „Irena Nielubowicz”, formy „z Tukalskich…”.
--    „Mery Nielubowiczówna” (Polesie i turysta, Pińsk 1936) to uczennica gimnazjum w Pińsku, a nie Irena.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:zbior-orzeczen-sn:1927-2:nr112', 'druk urzędowy',
   'Zbiór Orzeczeń Sądu Najwyższego. Orzeczenia Izby Cywilnej 1927, półrocze 2, nr 112: sprawa Marii Leszczyńskiej z Heleną Tukalską-Nielubowicz i innymi o opiekę nad Hipolitem-Marianem Młodzianowskim',
   1927, '112', null, 'Równe', 'polski',
   '{"orzeczenie":"5 X 1927, Sąd Najwyższy, Izba Cywilna; przewodniczący Prezes B. Pohorecki; akta S. N. I. C. 1731/25",
     "strony":"skarżący: Maria Leszczyńska (opiekunka majątku i osoby umysłowo chorego brata Hipolita Młodzianowskiego), Helena Woźniakowa (członkini rady familijnej), Piotr Młodzianowski (były członek rady familijnej, wycofał skargę); pozwani: Helena Tukalska-Nielubowicz i inni (opiekunowie i członkowie rady familijnej)",
     "przebieg":"rada familijna 2 X 1924 złożyła Marię Leszczyńską z opieki; Sąd Okręgowy w Równem 18/25 XI 1924 uchylił uchwałę; Sąd Apelacyjny w Lublinie 11 V 1925 przywrócił radę familijną; SN oddalił kasację",
     "strony_druku":"s. 48 (nagłówek), skany 49–51; spis treści s. 197 i indeks s. 205 (\"Tukalska-Nielubowicz He[lena]\")"}',
   'https://polona.pl/item-view/5c55fc64-07fa-42ab-bed5-54439c0a46df?page=49', '{}', '2026-12-30 20:30+01', 'browser',
   'Odczyt z warstwy OCR Polony (obiekt 5c55fc64-07fa-42ab-bed5-54439c0a46df). Ta sama sprawa co Gazeta Sądowa Warszawska 9/1933 s. 137 (Sąd Okręgowy w Równem, SN 28 X 1932) – osoba Heleny pewna.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, 'helena-mlodzianowska', 'strona postępowania opiekuńczego', 'pewne',
       'Imię i nazwisko, brat Hipolit-Marian Młodzianowski i sąd w Równem zgadzają się z Gazetą Sądową 9/1933.'
from dokument d where d.klucz = 'polona:zbior-orzeczen-sn:1927-2:nr112';

update osoba set uwagi = uwagi || ' 30.12.2026 (porcja 79): Zbiór Orzeczeń SN 1927 nr 112 – już w 1924–1927 strona sprawy opieki nad bratem Hipolitem-Marianem (Sąd Okręgowy w Równem, Apelacyjny w Lublinie, SN 5 X 1927). Siostrami Hipolita były też Maria Leszczyńska (opiekunka) i może Helena Woźniakowa (członkini rady familijnej). Rodzina Młodzianowskich żyła więc na Wołyniu.'
where id = 'helena-mlodzianowska';

update osoba set uwagi = uwagi || ' 30.12.2026 (porcja 79): najpewniejsza kandydatka na „stryjeczną siostrę” Hieronima z powieści „Malwa” (BK 13552). Ściśle była jego siostrą stryjeczną w drugim stopniu: ojciec Aleksander był stryjecznym bratem Stanisława-Benedykta. Hipoteza niepewna. Dalszych losów (ślub, zgon) nie znaleziono: Polona – „Irena Tukalska”, „Ireny Tukalskiej”, „Irena Nielubowicz” bez wyników.'
where id = 'irena-tukalska-nielubowicz';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' 30.12.2026 (porcja 79): Władysław (1834–1907) zostawił tylko syna Stanisława-Benedykta (akt 110/1907), więc Hieronim nie miał stryja w ścisłym sensie. „Stryjeczna siostra” to najpewniej córka stryjecznego brata ojca. Kandydatki: Irena, córka Aleksandra i Heleny z Młodzianowskich (ur. 20 IX 1890 w Plancie-Murowanej – akcja powieści od początku XX w. pasuje), albo nieznana córka Kazimierza z Nienkowicz (ślub 1905; „p. N. Nielubowiczowa w Nienkowiczach” 1939). Polona: brak losów Ireny; „Mery Nielubowiczówna” (Pińsk 1936) to uczennica, inna osoba. Tytuł „Malwa” może nawiązywać do babki Malwiny z Jurkowskich. Rozstrzygnie tylko lektura rękopisu w Kórniku.'
where id = 68;
