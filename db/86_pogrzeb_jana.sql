-- Porcja 86 (30.12.2026): dalsze warianty OCR w Polonie („Tukalskl”, „Tukaiski”, „Tnkalski”, formy przypadków).
--  * Nowa Gazeta 448/1909 (1 X 1909), s. 4, „Zmarli”: „Jan Tukalski-Nielubowicz, obywatel ziemski, lat 82. Pogrzeb dnia 4 b. m.
--    w Nieńkowiczach” – „groby rodzinne” z Kurjera Warszawskiego 270/1909 to więc Nienkowicze (pow. piński), gdzie pochowany był
--    też jego ojciec Benedykt (1856). Zwłoki przewieziono z Warszawy.
--  * Dzień 32/1909 (1 II 1909), s. 3, „Przyjechali do Warszawy”, Hotel Rzymski: „Tukalski Nielubowicz Aleksander”.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:nowa-gazeta:1909:448', 'nekrolog prasowy',
   'Nowa Gazeta R. 4, nr 448 (1 X 1909), s. 4, „Zmarli”: Jan Tukalski-Nielubowicz, lat 82, pogrzeb 4 X w Nieńkowiczach', 1909, null, null, 'Warszawa', 'polski',
   '{"tekst":"Jan Tukalski-Nielubowicz, obywatel ziemski, lat 82. Pogrzeb dnia 4 b. m. w Nieńkowiczach."}',
   'https://polona.pl/item-view/8e4bc25e-79c5-4121-bc0d-815920cff3e5?page=3', '{polona_nowa_gazeta1909_448_s4_jan.jpg}', '2026-12-30 21:45+01', 'browser',
   'OCR w Polonie: „Tukaiski-Nielubcwicz”, „Nieńkowii-ach”; odczyt sprawdzony na skanie 4.'),
  ('polona:dzien:1909:32', 'wzmianka prasowa',
   'Dzień 1909, nr 32 (1 II 1909), s. 3, „Przyjechali do Warszawy”, Hotel Rzymski: „Tukalski Nielubowicz Aleksander”', 1909, null, null, 'Warszawa', 'polski',
   '{"tekst":"Hotel Rzymski. … Zaleski Mieczysław. — Tukalski Niełubowicz Aleksander. — Rajkowicz, — Wroczyński."}',
   'https://polona.pl/item-view/44fa6c7c-51fe-426f-8cd7-0db8d84266b5?page=2', '{}', '2026-12-30 21:47+01', 'browser',
   'Odczyt z warstwy OCR („Tukalskl Niełubowicz”). W 1909 r. Aleksander mieszkał więc jeszcze poza Warszawą.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('polona:nowa-gazeta:1909:448', 'jan-tukalski-nielubowicz', 'zmarły; miejsce pogrzebu', 'pewne', 'Imię, podwójne nazwisko, wiek 82 i data zgadzają się z aktem 575/1909 św. Aleksandra i nekrologiem KW 270/1909.'),
  ('polona:dzien:1909:32', 'aleksander-tukalski-nielubowicz', 'przyjezdny w Warszawie', 'prawdopodobne', 'Pełne imię i podwójne nazwisko; innego Aleksandra T.-N. nie znamy.')
) as x(klucz, osoba, rola, pewnosc, uz) on x.klucz = d.klucz;

update osoba set uwagi = uwagi || ' 30.12.2026 (porcja 86): pochowany 4 X 1909 w Nienkowiczach (Nowa Gazeta 448/1909) – tam były „groby rodzinne”.'
where id = 'jan-tukalski-nielubowicz';

update osoba set uwagi = uwagi || ' 30.12.2026 (porcja 86): w lutym 1909 przyjechał do Warszawy, Hotel Rzymski (Dzień 32/1909).'
where id = 'aleksander-tukalski-nielubowicz';
