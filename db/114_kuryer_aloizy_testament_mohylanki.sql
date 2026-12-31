-- Porcja 114 (31.12.2026)
-- a) AVAK t. 12 nr 129: testament Marii Mohylanki Radziwiłłowej (29.11.1659) – 200 000 zł zwraca monasterowi
--    Św. Ducha w Wilnie „w ręce Leszczyńskiego archimandryty Józefa Nielubowicza-Tukalskiego”; wpisany na jego prośbę
--    do ksiąg ziemskich pińskich 18.01.1662 i do ksiąg Trybunału Litewskiego 26.08.1662. To nie testament rodzinny.
-- b) Kuryer Litewski (JBC w IA): Adam T.-N. jako exdywizor dóbr ks. Karola Druckiego-Lubeckiego (Podhacie, 1817–1818);
--    nowa osoba – Aloizy Tukalski Nielubowicz, regent ziemski mińskiego powiatu 1823–1829.

insert into dokument (klucz, rodzaj, tytul, rok, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
('druk:avak-12:129', 'druk',
 'AWAK t. 12, nr 129: testament Marii Mohylanki, hospodarówny mołdawskiej, Janusz. Radziwiłłowej (29 XI 1659), wpisany 1662 na prośbę archimandryty Józefa Nielubowicza-Tukalskiego',
 1659, 'Pińsk', 'ru',
 '{"regest":"200 000 zł zwraca monasterowi Św. Ducha w Wilnie w ręce archimandryty leszczyńskiego Józefa Nielubowicza-Tukalskiego; wpis do ksiąg ziemskich pińskich 18 I 1662 (przez Benedykta Rusanowicza Kaplińskiego w imieniu archimandryty), do ksiąg Trybunału 26 VIII 1662 (przez Stanisława Podoleca); wypis wydany „Józefowi Janowi Nielubowiczowi Tukalskiemu, archimandrycie leszczyńskiemu, starszemu monastyru wileńskiego”","strony":"585–590"}'::jsonb,
 'https://archive.org/details/bel-arch-avak', '{}', '2026-12-31', 'browser',
 'Акты, издаваемые Виленскою археографическою коммиссиею, t. 12 (1883); odczyt z warstwy OCR (AVAK_12_djvu.txt).'),
('druk:kuryer-litewski:1817:22', 'wzmianka prasowa',
 'Kuryer Litewski 1817, nr 22 (16 III), dodatek: Sąd Exdywizorski dóbr ks. Karola Druckiego-Lubeckiego w Podhaciu – Adam Tukalski Nielubowicz, podsędek ziemski piński, exdywizor',
 1817, 'Podhacie', 'pl',
 '{"fragment":"Dat na Sessyi w Podhaciu … 1817 roku. Wiktor Orda Sędzia Ziemski powiatu Pińskiego Prezydent Exdywizor. Adam Tukalski Nielubowicz Podsędek Ziemski powiatu Pińskiego Exdywizor. Hipolit Korsak Podsędek Ziem. powiatu Słuckiego"}'::jsonb,
 'https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS019494_68341046', '{}', '2026-12-31', 'browser', 'JBC w IA; odczyt z warstwy OCR.'),
('druk:kuryer-litewski:1818:75', 'wzmianka prasowa',
 'Kuryer Litewski 1818, nr 75 (17 IX), dodatek: oświadczenie Adama Tukalskiego Nielubowicza, podsędka ziemskiego pińskiego (Podhacie, 1 IX 1818)',
 1818, 'Podhacie', 'pl',
 '{"fragment":"będąc zajęty oczewistym sądzeniem exdywizyi JO Xiążęcia Karola Druckiego Lubeckiego byłego Marszałka Pińskiego, Podhackiey dopiero w nowembrze mającey się ukończyć … Datt w Podhaciu roku 1818 septembra 1 dnia. Adam Tukalski Nielubowicz Podsędek Sądu Ziemskiego P[owia]tu Pińskiego"}'::jsonb,
 'https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS019494_68343627', '{}', '2026-12-31', 'browser', 'JBC w IA; odczyt z warstwy OCR.'),
('druk:kuryer-litewski:1823:15', 'wzmianka prasowa',
 'Kuryer Litewski 1823, nr 15 (2 II), dodatek: Sąd Exdywizorski Ziemstwa Mińskiego – regent Aloizy Nielubowicz',
 1823, 'Mińsk', 'pl',
 '{"fragment":"Ignacy Bucewicz Podsędek Ziem. P[owia]tu Miń. Exdywizor … Regent Aloizy Nielubowicz"}'::jsonb,
 'https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS019494_68366948', '{}', '2026-12-31', 'browser', 'JBC w IA; odczyt z warstwy OCR.'),
('druk:kuryer-litewski:1825:63', 'wzmianka prasowa',
 'Kuryer Litewski 1825, nr 63 (1 VI), dodatek: Sąd Exdywizorski długów marszałka Obuchowicza – Aloizy Nielubowicz, Z. P. M. Exd. Regent',
 1825, 'Mińsk', 'pl',
 '{"fragment":"Jakub Estko Exdywizor i Kawaler, M. Pokroszyński Exdywizor, Jerzy Kuncewicz Exdywizor, Aloizy Nielubowicz Z. P. M. Exd. Regent"}'::jsonb,
 'https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS019494_68386436', '{}', '2026-12-31', 'browser', 'JBC w IA; odczyt z warstwy OCR.'),
('druk:kuryer-litewski:1829:57-58', 'wzmianka prasowa',
 'Kuryer Litewski 1829, nr 57 (13 V) i 58 (15 V), dodatki: Sąd Exdywizorski w Okołowie (29 IV 1829) – regent Aloizy Tukalski Nielubowicz',
 1829, 'Okołów', 'pl',
 '{"fragment":"Datt w Okołowie 1829 r. kwietnia 29 dnia. Konstanty Wierzbicki P. Z. M. Exdywizor. Tadeusz Dmóchowski Podsędek Ziemski Piński i Kawaler. Jan Budkarowski Pods. Z. P[owia]tu Rzeczyc. Regent Aloizy Tukalski Nielubowicz"}'::jsonb,
 'https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS019494_68351791', '{}', '2026-12-31', 'browser',
 'Dwa wydania tego samego ogłoszenia; drugie: jbc.bj.uj.edu.pl.NDIGCZAS019494_68351788. Odczyt z warstwy OCR.');

insert into osoba (id, imie, nazwisko, plec, zyje, rod, pewnosc, uwagi) values
('aloizy-tukalski-nielubowicz', 'Aloizy', 'Tukalski-Nielubowicz', 'M', false, '{tukalski}', 'prawdopodobne',
 'Regent Sądu Ziemskiego (i exdywizorskiego) powiatu mińskiego – w Kuryerze Litewskim 1823 i 1825 jako „Aloizy Nielubowicz”, w 1829 z pełnym nazwiskiem „Aloizy Tukalski Nielubowicz” (sąd w Okołowie, obok Tadeusza Dmochowskiego, podsędka pińskiego). Rodzice nieznani; czasowo mógłby być synem Mateusza (brat Adama, Benedykta i Juliana) albo z linii wołkowyskiej. Porcja 114.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz from dokument d join (values
 ('druk:avak-12:129', 'jozef-tukalski-nielubowicz-metropolita', 'wzmiankowany', 'pewne',
  'W 1659–1662 archimandryta leszczyński i starszy monastyru Św. Ducha w Wilnie; przyjmuje 200 000 zł z zapisu Marii Mohylanki Radziwiłłowej; imiona „Józef Jan”.'),
 ('druk:kuryer-litewski:1817:22', 'adam-tukalski-nielubowicz', 'wzmiankowany', 'prawdopodobne', 'Pełne nazwisko i urząd podsędka ziemskiego pińskiego.'),
 ('druk:kuryer-litewski:1818:75', 'adam-tukalski-nielubowicz', 'wzmiankowany', 'prawdopodobne', 'Pełne nazwisko i urząd podsędka ziemskiego pińskiego; Podhacie 1 IX 1818.'),
 ('druk:kuryer-litewski:1823:15', 'aloizy-tukalski-nielubowicz', 'wzmiankowany', 'prawdopodobne', 'Regent ziemski miński – ten sam urząd co w 1825 i 1829.'),
 ('druk:kuryer-litewski:1825:63', 'aloizy-tukalski-nielubowicz', 'wzmiankowany', 'prawdopodobne', 'Regent ziemski miński (Z. P. M.).'),
 ('druk:kuryer-litewski:1829:57-58', 'aloizy-tukalski-nielubowicz', 'wzmiankowany', 'pewne', 'Pełne nazwisko „Aloizy Tukalski Nielubowicz”, regent.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set uwagi = uwagi || ' Porcja 114: 1817–1818 exdywizor w sprawie długów ks. Karola Druckiego-Lubeckiego, b. marszałka pińskiego (sesje w Podhaciu; Kuryer Litewski 1817 nr 22, 1818 nr 75).'
  where id = 'adam-tukalski-nielubowicz';

update osoba set uwagi = uwagi || ' Porcja 114: AWAK t. 12 nr 129 – jako archimandryta leszczyński przyjął 200 000 zł z testamentu Marii Mohylanki Radziwiłłowej (1659) dla monasteru Św. Ducha; w 1662 wpisał ten testament do ksiąg pińskich i trybunalskich.'
  where id = 'jozef-tukalski-nielubowicz-metropolita';

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
(82, 'aloizy-tukalski-nielubowicz', 'Czyim synem był Aloizy Tukalski-Nielubowicz, regent ziemski miński 1823–1829?',
 'Kalendarzyki Wileńskie 1820–1830 (urzędnicy gub. mińskiej); NIAB – księgi Sądu Ziemskiego mińskiego; spisy szlachty mińskiej (legitymacje szlachectwa przed Heroldią). Sprawdzić, czy Czeppe wymienia syna Mateusza o tym imieniu.', 2, 'otwarte');
