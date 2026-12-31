-- Porcja 120 (31.12.2026) – AWAK t. 1–39: Abramowicze, Olszewscy i Poczapów w aktach pińskich 1640–1670
-- Przeszukano warstwę OCR wszystkich 39 tomów (bez t. 13 – błąd pobierania) pod kątem „Абрамович”,
-- „Ольшевск”, „Почап” w pobliżu słowa Pińsk, z pominięciem Żydów pińskich (t. 28).
-- Wynik ujemny: brak aktu przejścia Poczapowa z rąk Anny Olszewskiej Abramowiczowej (1645) na Józefa
-- Nielubowicza Tukalskiego (1662). Dwa nowe konteksty:
--   t. 8 nr 228 (1648): Abramowicze – szlachta z dobrami w pow. pińskim (Nowy Dwór, fundusz monasterski).
--   t. 34 nr 173 (1661/1664): Jerzy Kazimierz Olszewski z żoną z Paplońskich i synem Aleksandrem w niewoli
--     w Swijażsku; atestację wpisano do ksiąg grodzkich pińskich.
-- Uwaga: Poczapów w pow. słonimskim / woj. nowogródzkim (AWAK t. 18 z 1608 r., t. 15 z 1673–1678 r.;
-- „panowie Poczapowscy”, Stanisław Poczapowski) to INNA wieś – nie mylić z Poczapowem pod Pińskiem.

insert into dokument (klucz, rodzaj, tytul, rok, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
('druk:avak-8:228', 'druk',
 'Akty Wileńskiej Komisji Archeograficznej t. 8 (1875), nr 228, s. 595–596: 1648 r., gród wileński – skarga ihumena monasteru nowodworskiego Hilarego Sawicza na Abramowiczów, strażników oszmiańskich, o fundusz Nowy Dwór w pow. pińskim',
 1648, 'Wilno', 'pl',
 '{"regest_wydawcy":"Bazylianie monasteru nowodworskiego skarżą się na Abramowiczów, strażników oszmiańskich: ojciec Abramowiczów zapisał bazylianom na wieczność fundusz – majętność Nowy Dwór w powiecie pińskim, a spadkobiercy wbrew woli ojca chcieli ją odebrać (zbrojny najazd, pozew do Trybunału Litewskiego).","strony":"Pozwani: pan Jan Abramowicz, strażnik oszmiański, i jego żona Antonina (nazwisko rodowe nieczytelne w OCR) Abramowiczowa, strażnikowa oszmiańska.","zwiazek":"Brak wzmianki o Piotrze Abramowiczu ani o Annie Olszewskiej; łączy ich tylko nazwisko i pow. piński."}',
 'https://archive.org/details/bel-arch-avak',
 '{}', '2026-12-31', 'browser',
 'Plik AVAK_08_djvu.txt. Tekst skargi po polsku, OCR zniekształcony (odczytany jako cyrylica); regest wydawcy po rosyjsku czytelny. Imię ojca Abramowiczów nieodczytane.'),
('druk:avak-34:173', 'druk',
 'Akty Wileńskiej Komisji Archeograficznej t. 34 (1909), nr 173, s. 195–196: atestacja jeńców w Swijażsku (II 1661) w sprawie spadku Jerzego Kazimierza Olszewskiego, wpisana do ksiąg grodzkich pińskich 6 IX 1664',
 1661, 'Pińsk', 'pl',
 '{"regest":"Jerzy Olszewski podał do ksiąg grodzkich pińskich (przed podstarościm Jakubem Kgintwidem Pańkiewiczem) atestację szlachty i żołnierzy przebywających w niewoli moskiewskiej w Swijażsku, z lutego 1661 r.: pan Jerzy Kazimierz Olszewski, wzięty w niewolę z żoną (z domu Paplońską; indeks tomu: Elżbieta) i synem Aleksandrem, uprowadzony do Swijażska, skarżył się wojewodzie swijażskiemu, że rzeczy ruchome jego żony (złoto, klejnoty, konie, srebra) – spadek po siostrze żony, Urszuli Paplońskiej, i jej mężu Marcinie Wojdakiewiczu (?) – zabrali inni jeńcy; wojewoda nie dał sprawiedliwości.","podpisani":"m.in. Józef Aleksander Ostrowski (?), Kazimierz Mołocz (?), Łukasz Kasprowicz, Jan Zacharjasz Sławiński (?) – odczyt z OCR niepewny."}',
 'https://archive.org/details/bel-arch-avak',
 '{}', '2026-12-31', 'browser',
 'Plik AVAK_34_djvu.txt. Tekst po polsku, OCR zniekształcony – imiona i nazwiska świadków niepewne. Olszewscy pińscy w latach 60. XVII w.; brak wzmianki o Poczapowie i Tukalskich.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz from dokument d join (values
  ('druk:avak-8:228', 'eudoksja-olszewska', 'brak wpisu', 'niepewne',
   'Kontekst: Abramowicze (rodzina męża Anny Olszewskiej?) mieli dobra w pow. pińskim; o Eudoksji brak wzmianki.'),
  ('druk:avak-34:173', 'eudoksja-olszewska', 'brak wpisu', 'niepewne',
   'Kontekst: Olszewscy związani z grodem pińskim w latach 60. XVII w. (Jerzy Kazimierz, Jerzy); o Eudoksji brak wzmianki.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 120: AWAK t. 1–39 przeszukane – aktu przejścia Poczapowa brak; trzeba sięgnąć do oryginalnych ksiąg grodzkich pińskich (NIAB w Mińsku, księgi z lat 1645–1662) lub ksiąg Trybunału Litewskiego.'
where id = 85;
