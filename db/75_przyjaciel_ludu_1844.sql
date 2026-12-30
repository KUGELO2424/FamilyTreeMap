-- Porcja 75 (30.12.2026): rozstrzygnięcie pytania 66. „Kilka uwag” nad pamiętnikami Ogińskiego („Przyjaciel Ludu” 1844),
-- które Święcki i Bartoszewicz przypisali Nielubowiczowi, napisał w Wilnie w 1830 r. ktoś, kto był prywatnym sekretarzem Ogińskiego
-- w latach 1788–1793 i dopiero „z końcem roku 1793” został sekretarzem Komisji Skarbowej W. Ks. Lit. To pasuje do Walentego
-- Przesmyckiego (sekretarz od 28.11.1793, zm. Wilno 1831), następcy Mateusza, który 23.11.1793 awansował na komisarza.
-- Maria Czeppe („Żywot Mateusza Tukalskiego Nielubowicza dla PSB”, s. 309–322) dochodzi do tego samego wniosku. Recesy z 1793 i 1795
-- wiążą sekretarza i komisarza z właścicielem Nienkowicz i Mutwicy. Wpisy obniżone w porcji 74 wracają do „pewne”.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:przyjaciel-ludu:1844:nr1:s7', 'wzmianka prasowa',
   '„Kilka uwag nad dziełem pod tytułem: Mémoires de Michel Ogiński…”, „Przyjaciel Ludu” R. 11, t. 1, nr 1 (6.07.1844), s. 7 – tekst anonimowy, później błędnie przypisany Nielubowiczowi',
   1844, null, null, 'Leszno', 'polski',
   '{"polona":"e3983d6a-5f85-4f8e-9e41-39909e9c72c9","skan_idx":6,
     "tytul":"Kilka uwag nad dziełem pod tytułem: Mémoires de Michel Ogiński sur la Pologne et les Polonais, czyli dopełnienie niektórych okoliczności niepomieszczonych przez autora, a niektórych sprostowanie, przez naocznego i nieodstępnego świadka, od roku 1788. do końca roku 1793. […] pisane w Wilnie.",
     "o_autorze":"W roku 1787. znajdując się w obowiązkach sekretarza partykularnego przy […] staruszce z Załuskich wdowie po Ogińskim, Wojewodzie trockim […] podobałem się temuż panu Ogińskiemu do tyla, iż w roku 1788. wezwał mię do siebie z Wilna do Warszawy, abym zajął miejsce sekretarza do jego partykularnych interessów. Warszawa podówczas nie była mi obcą, bo poprzednio brałem tam edukacyą. Równość i żywość wieku […] Przez cały ciąg znajdowania się za granicą, byłem nieodstępnie przy panu Ogińskim, równie i po powrocie ztamtąd do kraju, aż do końca roku 1793., w którym zostałem sekretarzem kommissyi skarbowej Wiel. księstwa litewskiego.",
     "ciag_dalszy":"nr 2 (13.07.1844, 748c4936) i nr 3 (20.07.1844, d488729d)"}',
   'https://polona.pl/item-view/e3983d6a-5f85-4f8e-9e41-39909e9c72c9',
   array['polona_przyjaciel_ludu1844_e3983d6a_s7.jpg'],
   '2026-12-30 19:21+01', 'browser',
   'Egzemplarz Biblioteki Jagiellońskiej, domena publiczna. Autor jest rówieśnikiem Ogińskiego (ur. 1765), od 1788 r. jego prywatnym sekretarzem, a sekretarzem Komisji Skarbowej zostaje dopiero pod koniec 1793 r. Mateusz (ur. 1745) był nim od 9.03.1790 (kalendarzyki 1791–1793). Autor to najpewniej Walenty Przesmycki (Czeppe, s. 316–320).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, 'mateusz-tukalski-nielubowicz', 'błędnie przypisany autor', 'niepewne'::pewnosc,
  'Tekst nie podaje nazwiska autora. Święcki (Adamowi) i Bartoszewicz (Mateuszowi) przypisali go Nielubowiczowi, ale autor sam pisze, że był rówieśnikiem Ogińskiego, jego prywatnym sekretarzem 1788–1793, a sekretarzem Komisji Skarbowej został dopiero pod koniec 1793 r. To nie Mateusz (ur. 1745, sekretarz od 1790, zm. 1797), tylko najpewniej jego następca Walenty Przesmycki.'
from dokument d where d.klucz = 'polona:przyjaciel-ludu:1844:nr1:s7';

update dowod set pewnosc = 'niepewne'::pewnosc,
  uzasadnienie = 'Bartoszewicz powtarza błędną atrybucję „Kilku uwag” („Przyjaciel Ludu” 1844) Mateuszowi. Autor uwag był sekretarzem Ogińskiego i został sekretarzem Komisji dopiero pod koniec 1793 r. (najpewniej Walenty Przesmycki). Wzmianka potwierdza tylko, że Mateusz był znany jako sekretarz skarbu litewskiego.'
where osoba = 'mateusz-tukalski-nielubowicz'
  and dokument = (select id from dokument where klucz = 'polona:bartoszewicz:historja-literatury:t2:s123');

update dowod set pewnosc = 'pewne'::pewnosc,
  uzasadnienie = regexp_replace(uzasadnienie, ' \[30\.12\.2026: obniżone.*\]$', '')
    || ' [Pytanie 66 rozstrzygnięte: sprzeczność z Bartoszewiczem wynikała z błędnej atrybucji „Kilku uwag” (1844); Czeppe – recesy 1793 i 1795 wiążą sekretarza z właścicielem Nienkowicz i Mutwicy.]'
where osoba = 'mateusz-tukalski-nielubowicz'
  and dokument in (select id from dokument where klucz in ('polona:kalendarzyk-polityczny:1788-1789','polona:kalendarzyk-polityczny:1790-1793','polona:kalendarzyk-polityczny:1794'));

update ciekawostka set pewnosc = 'pewne'::pewnosc,
  tresc = regexp_replace(tresc, ' \(Uwaga: Bartoszewicz.*\)$', '')
    || ' W XIX w. przypisywano mu też złośliwe „Kilka uwag” o pamiętnikach Ogińskiego (1844), ale ich autor był młodszy: prywatny sekretarz Ogińskiego, który po Mateuszu objął posadę w komisji pod koniec 1793 r. Najpewniej był to Walenty Przesmycki.'
where tytul = 'Od celnika na Niemnie do sekretarza skarbu';

update pytanie set status = 'rozwiazane',
  wynik = 'Jeden Mateusz. Sekretarz Komisji Skarbowej W. Ks. Lit. 1790–1793 (od 23.11.1793 komisarz) to nasz Mateusz z Pińska, zm. 1797. Czeppe cytuje akty z 1793 i 1795, w których sekretarz i komisarz jest właścicielem Nienkowicz i Mutwicy. Sprostowania do Ogińskiego („Kilka uwag”, Przyjaciel Ludu 1844, pisane w Wilnie 1830) napisał jego następca, były prywatny sekretarz Ogińskiego, najpewniej Walenty Przesmycki (zm. 1831). Atrybucję Nielubowiczowi wprowadzili Święcki i Bartoszewicz.'
where id = 66;
