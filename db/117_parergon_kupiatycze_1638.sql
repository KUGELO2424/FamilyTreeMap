-- Porcja 117 (31.12.2026)
-- Oryginał „Parergonu” (Kupiatycze 1638) w Polonie (BN, domena publiczna, 42 skany, bez OCR).
-- Autor: Hilarion Denisowicz, pierwszy igumen kupiatycki (druk wydany razem z „Teraturgemą” A. Kalnofojskiego –
-- stąd w „Kijewskiej Starinie” 1904 przypisany Kalnofojskiemu).
-- Rozdz. VIII „O Nagrobkach Wielkich ludzi w tey Swiętey Cerkwi leżących” (s. 23–27). Na s. 26 (skan 26):
-- tablica wprawiona w ścianę cerkwi, epitafium dzieci zmarłych przed 1638 r., podpisane imionami rodziców:
-- „Dmitr Tukálski, Ewdociá Olszewska rodzice”. To pierwsze źródło z epoki, które łączy Dymitra z Eudoksją Olszewską –
-- zgodnie z PSB t. 55 (za sejm-wielki.pl). Imion dzieci tablica nie podaje.

insert into dokument (klucz, rodzaj, tytul, rok, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
('polona:ca9128f3-e8ae-44d9-b6f7-d52a6b6702f9:s26', 'druk',
 'H. Denisowicz, „Parergon cudow swiętych obraza [...] Bogarodzice w Monastyru Kupiatickim”, 1638 – rozdz. VIII „O Nagrobkach Wielkich ludzi”, s. 26: epitafium dzieci Dymitra Tukalskiego i Eudoksji Olszewskiej',
 1638, 'Kupiatycze', 'pl',
 '{"strona":"s. 26 (skan 26 z 42, Image00024)","rozdzial":"VIII. O Nagrobkach Wielkich ludzi w tey Swiętey Cerkwi leżących","wstep":"W tenże bok dáley wpráwiona deszczká w ściánę Cerkiewną, ktora ma ten napis:","epitafium":["Jákożkolwiek nas zwano wiedz ty ieno o tym,","Ktory grob nász tu będąc obaczysz nápotym.","TU nas złożyłá dźieci vśpiwszy, tá Cieni","Ktora ma w regimenćie swym niezbędna Xieni.","Dmitr Tukálski, Ewdociá Olszewska rodźice","Grzebąc nas swych pogrzebli tu dusz połowice."],"kontekst":"„Tenże bok” to lewa strona kaplicy św. Mikołaja, pod którą jest murowany sklep (krypta) z ciałem Hrehorego Wojny, jego żony i kilkorga dzieci (s. 23); na s. 24–26 kolejne nagrobki: Chochłowscy z pow. drohickiego, bracia Olszewscy pobici przez mieszczan pińskich, zakonnik Bessarion, Hrehory Lubelski. Na s. 27: wzmianka o pogrzebie w 1630 r. Polonii z Wołłowiczów Wojniny, fundatorki monasteru.","uwaga_olszewscy":"Na s. 25 nagrobek „Olszewscy Bráciá” z wierszem, że zginęli z rąk mieszczan pińskich – możliwi krewni Eudoksji (to samo nazwisko, ta sama cerkiew); imion nie podano."}',
 'https://polona.pl/item-view/ca9128f3-e8ae-44d9-b6f7-d52a6b6702f9?page=23',
 '{/skany/polona_1638_ca9128f3_s26.jpg}', '2026-12-31', 'browser',
 'Odczyt wzrokowy skanu IIIF (brak warstwy OCR); pisownia uproszczona (ſ→s, długie ś zachowane w miarę możliwości). Druk w domenie publicznej. Rozdz. IX („O Cudach…”, od s. 28) – cuda, bez wzmianki o Tukalskich na przejrzanych stronach.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz from dokument d join (values
  ('polona:ca9128f3-e8ae-44d9-b6f7-d52a6b6702f9:s26', 'dymitr-nielubowicz-tukalski', 'rodzic', 'pewne',
   'Druk z epoki (1638): „Dmitr Tukálski, Ewdociá Olszewska rodźice” na epitafium dzieci w cerkwi kupiatyckiej. Imię, nazwisko, imię i nazwisko żony oraz monaster (w którym ich syn Józef był potem igumenem) zgadzają się z PSB t. 55.'),
  ('polona:ca9128f3-e8ae-44d9-b6f7-d52a6b6702f9:s26', 'eudoksja-olszewska', 'rodzic', 'pewne',
   'Druk z epoki (1638): „Ewdociá Olszewska” jako matka dzieci pochowanych w Kupiatyczach, żona Dymitra Tukalskiego – zgodnie z PSB t. 55 (rodzice metropolity: Dymitr Nielubowicz i Eudoksja Olszewska).'),
  ('polona:ca9128f3-e8ae-44d9-b6f7-d52a6b6702f9:s26', 'jozef-tukalski-nielubowicz-metropolita', 'wzmianka', 'prawdopodobne',
   'Pośrednio: epitafium rodzeństwa zmarłego przed 1638 r. w monasterze, którego Józef był igumenem w latach 1645–1654 (porcja 116).')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set pewnosc = 'pewne',
  uwagi = uwagi || ' Porcja 117: oryginał „Parergonu” (H. Denisowicz, Kupiatycze 1638, s. 26, Polona) – epitafium dzieci na tablicy w ścianie cerkwi kupiatyckiej podpisane „Dmitr Tukálski, Ewdociá Olszewska rodźice”. Istnienie Dymitra i jego małżeństwo z Eudoksją Olszewską przed 1638 r. potwierdza więc źródło z epoki; zgadza się to z PSB t. 55. Dzieci zmarły przed 1638 r., imion nie podano.'
where id = 'dymitr-nielubowicz-tukalski';

update osoba set pewnosc = 'pewne',
  uwagi = uwagi || ' Porcja 117: „Parergon” (Kupiatycze 1638, s. 26) – „Ewdociá Olszewska” jako matka dzieci pochowanych w cerkwi kupiatyckiej, żona „Dmitra Tukálskiego”. Na s. 25 tego druku nagrobek braci Olszewskich zabitych przez mieszczan pińskich – możliwi krewni (niepewne).'
where id = 'eudoksja-olszewska';

update rodzic set uzasadnienie = uzasadnienie || ' Porcja 117: małżeństwo Dymitra Tukalskiego z Eudoksją Olszewską potwierdza druk z 1638 r. (Parergon, s. 26); że Józef był ich synem, wciąż mówi tylko PSB, ale związek z Kupiatyczami (pochówek dzieci 1638, igumeństwo Józefa 1645–1654) to wzmacnia.'
where dziecko = 'jozef-tukalski-nielubowicz-metropolita' and rodzic in ('dymitr-nielubowicz-tukalski', 'eudoksja-olszewska');

update dokument set uwagi = uwagi || ' Porcja 117: oryginał odczytany – fragment pochodzi z „Parergonu” Hilariona Denisowicza (wyd. razem z „Teraturgemą” Kalnofojskiego), rozdz. VIII, s. 26; zob. dokument polona:ca9128f3…:s26.'
where klucz = 'druk:kievskaja-starina:1904:84';
