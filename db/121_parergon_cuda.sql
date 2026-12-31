-- Porcja 121 (31.12.2026)
-- „Parergon” (H. Denisowicz, Kupiatycze 1638), rozdz. IX „O Cudách, ktore się iuż przy Zakonnikách z łáski Bożey stáły”,
-- s. 28–44 (skany 26–42 z 42; ostatni skan urywa się w Paraenesis po cudzie 10.). Odczyt wzrokowy skanów IIIF Polony.
-- Wynik NEGATYWNY: w dziesięciu cudach z lat 1629–1634 nie występują Tukalscy, Olszewscy, Abramowicze, Wojnowie
-- ani Poczapów. Zapisane, żeby nie przeglądać tego rozdziału ponownie.

insert into dokument (klucz, rodzaj, tytul, rok, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
('polona:ca9128f3-e8ae-44d9-b6f7-d52a6b6702f9:cuda', 'druk',
 'H. Denisowicz, „Parergon cudow swiętych obraza [...] Bogarodzice w Monastyru Kupiatickim”, 1638 – rozdz. IX „O Cudách, ktore się iuż przy Zakonnikách z łáski Bożey stáły”, s. 28–44: dziesięć cudów 1629–1634 (bez wzmianki o Tukalskich i Olszewskich)',
 1638, 'Kupiatycze', 'pl',
 '{"zakres":"s. 28–44 (skany 26–42 z 42); egzemplarz BN urywa się na s. 44 w Paraenesis po cudzie 10.","cuda":[
   {"nr":1,"rok":"1629","tresc":"W pierwszym roku pobytu zakonników świeca przed obrazem zapaliła się sama w nocy."},
   {"nr":2,"rok":"(data obcięta – rozdarta karta)","tresc":"Maryna Michałowa, żona hajduka zamku pińskiego, po ciężkim porodzie ślubowała obrazowi; przyszła pieszo z Pińska z dzieckiem (Hanna), dała wotum woskowe."},
   {"nr":3,"rok":"1631, 24 marca","tresc":"Chłopiec Paweł spadł z rusztowania przy obiciu cerkwi kotarami na Zwiastowanie i zranił się w głowę gwoździem; wyzdrowiał po modlitwach zakonników."},
   {"nr":4,"rok":"1632, 9 maja","tresc":"Pan Płaksowicki (?), obywatel powiatu pińskiego, sługa pana Łukasza Jelskiego, złamał nogę przy wywróceniu sań; po ofiarowaniu się obrazowi przyszedł pieszo kilka mil do cerkwi, zostawił znak woskowy."},
   {"nr":5,"rok":"1632, 14 sierpnia","tresc":"Maryna Tokarzewska Piotrowska, chora umysłowo, przywieziona związana do monasteru; po trzech dniach nabożeństw wyzdrowiała."},
   {"nr":6,"rok":"1633, listopad","tresc":"Człowiek ze wsi Kupiatycze w nocy słyszał w zamkniętej cerkwi śpiew „Bogu sława na wysokości” (potwierdził przysięgą)."},
   {"nr":7,"rok":"1633, 21 listopada","tresc":"Pan Paweł Dziewałtowski, sługa i ekonom JMci pana (urzędnika) nowogródzkiego (odczyt niepewny), złamał rękę przy wywróceniu kocza; wyzdrowiał po ofiarowaniu się obrazowi; własnoręczne zeznanie „Paweł Dziewałtowski, ręka własna”, wotum – woskowa ręka z jego pieczęcią herbową."},
   {"nr":8,"rok":"1633, 21 listopada","tresc":"Mieszczka pińska pani Iwanowa Poczujkowa (?), długo chora; we śnie kazano jej ofiarować się do Kupiatycz; wyzdrowiała."},
   {"nr":9,"rok":"(bez daty na odczytanych stronach)","tresc":"Pelagia Truszkowa z nieletnim synem chorym umysłowo; syn wyzdrowiał przed obrazem."},
   {"nr":10,"rok":"1634","tresc":"Tymoteusz Melipowicz (?) ze wsi Horodyszcze, chory na głowę i nogi; po postach piątkowych we śnie wezwany do Kupiatycz na Zwiastowanie, przyszedł zdrów."}
 ],"wynik":"Brak nazwisk Tukalski / Nielubowicz, Olszewski, Abramowicz, Wojna; brak Poczapowa. Wymienione osoby (Michałowa, Płaksowicki, Jelski, Tokarzewska Piotrowska, Dziewałtowski, Poczujkowa, Truszkowa, Melipowicz) nie są związane z gałęzią."}',
 'https://polona.pl/item-view/ca9128f3-e8ae-44d9-b6f7-d52a6b6702f9?page=25',
 '{}', '2026-12-31', 'browser',
 'Odczyt wzrokowy skanów IIIF (brak OCR), pisownia uwspółcześniona; nazwiska oznaczone (?) niepewne. Druk w domenie publicznej. Skanów nie pobierano – brak treści dotyczącej rodziny.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz from dokument d join (values
  ('polona:ca9128f3-e8ae-44d9-b6f7-d52a6b6702f9:cuda', 'dymitr-nielubowicz-tukalski', 'brak wpisu', 'niepewne',
   'Rozdz. IX „Parergonu” (cuda 1629–1634) przeczytany w całości – Dymitr Tukalski występuje tylko na epitafium w rozdz. VIII (s. 26).'),
  ('polona:ca9128f3-e8ae-44d9-b6f7-d52a6b6702f9:cuda', 'eudoksja-olszewska', 'brak wpisu', 'niepewne',
   'Rozdz. IX „Parergonu” przeczytany w całości – brak Olszewskich i Abramowiczów; Olszewscy tylko w rozdz. VIII (s. 25–26).')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update dokument set uwagi = uwagi || ' Porcja 121: rozdz. IX (cuda, s. 28–44) przeczytany w całości – bez Tukalskich, Olszewskich i Abramowiczów; zob. dokument polona:ca9128f3…:cuda.'
where klucz = 'polona:ca9128f3-e8ae-44d9-b6f7-d52a6b6702f9:s26';
