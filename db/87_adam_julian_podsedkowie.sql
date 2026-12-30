-- Porcja 87 (30.12.2026): Kalendarzyki Wileńskie 1818, 1822, 1825 (Polona), powiat piński.
--  * 1818 i 1822: Sąd Ziemski piński – podsędek Adam Nielubowicz; Sąd Niższy – komisarz Julian Nielubowicz.
--  * 1825: podsędek „Bened. Nielubowicz” (obok Stan. Świeżyńskiego), komisarz Sądu Niższego Julian Nielubowicz.
--  Wg Czeppe synowie Mateusza: Julian (ur. ok. 1777/1781, zm. 6.11.1846 w Mutwicy) i Adam (zm. 1.06.1838 w Plancie).
--  Benedykt przejął urząd podsędka po bracie Adamie (zgodne z „od 1823 podsędek” u Czeppe).

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne, zg_data, zg_rok, zg_miejsce, uwagi) values
  ('adam-tukalski-nielubowicz', 'Adam', 'Tukalski-Nielubowicz', null, 'M', false, '{tukalski}', 'prawdopodobne', null, null, false, null, false, '1838-06-01', 1838, null,
   'Syn Mateusza, brat Benedykta (Czeppe, s. 305: zm. 1.06.1838 w Plancie). Podsędek ziemski powiatu pińskiego w Kalendarzykach Wileńskich 1818 i 1822; w 1825 urząd ma już Benedykt. Trop: Planta mogła należeć do jego linii – Antoni z Planty-Murowanej (porcja 34) mógł być jego potomkiem.'),
  ('julian-tukalski-nielubowicz', 'Julian', 'Tukalski-Nielubowicz', null, 'M', false, '{tukalski}', 'prawdopodobne', null, 1779, true, null, false, '1846-11-06', 1846, null,
   'Syn Mateusza, brat Benedykta (Czeppe, s. 305: ur. ok. 1777/1781, zm. 6.11.1846 w Mutwicy). Komisarz Sądu Niższego powiatu pińskiego w Kalendarzykach Wileńskich 1818, 1822 i 1825 (utożsamienie prawdopodobne: to samo imię, ten sam powiat). Nie mylić z Julianem Nielubowiczem zm. 1882 w Szereszowie (syn Adama?).');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('adam-tukalski-nielubowicz', 'mateusz-tukalski-nielubowicz', 'prawdopodobne', 'Czeppe, s. 305 (wśród dzieci Mateusza).'),
  ('julian-tukalski-nielubowicz', 'mateusz-tukalski-nielubowicz', 'prawdopodobne', 'Czeppe, s. 305 (wśród dzieci Mateusza).');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:kalendarzyk-wilenski:1818:199', 'kalendarz informacyjny',
   'Kalendarzyk Polityczny na rok 1818 dla Wydziału Uniwersytetu Wileńskiego, s. 199: powiat piński – podsędek Adam, komisarz Julian Nielubowicz', 1818, null, null, 'Wilno', 'polski',
   '{"tekst":"Sąd Ziemski. Sędzia, Wiktor Orda; Podsędek, Adam Nielubowicz, Gabryel Olesza; Pisarz Stefan Terlecki. Sąd Niższy. Kommisarz, Iulian Nielubowicz; Asses., Iakób Neselchowski, Leon Kraszewski, Karol Terlecki."}',
   'https://polona.pl/item-view/cdde5a3e-3029-4b3a-a64a-ef76b810103c?page=216', '{}', '2026-12-30 21:44+01', 'browser', 'Odczyt warstwy OCR, skan 217.'),
  ('polona:kalendarzyk-wilenski:1822:270', 'kalendarz informacyjny',
   'Kalendarzyk Polityczny na rok 1822 dla Wydziału Uniwersytetu Wileńskiego, s. 270: powiat piński – podsędek Adam, komisarz Julian Nielubowicz', 1822, null, null, 'Wilno', 'polski',
   '{"tekst":"Podsęd., Adam Nielubowicz i Antoni Kraszewski. … Pis., Stefan Terlecki. Sąd Niższy. Kom., Iulian Nielubowicz."}',
   'https://polona.pl/item-view/cf344828-f3a3-40d5-b024-00813de50b38?page=267', '{}', '2026-12-30 21:45+01', 'browser', 'Fragment z wyszukiwania w obiekcie, skan 268.'),
  ('polona:kalendarzyk-wilenski:1825:274', 'kalendarz informacyjny',
   'Kalendarzyk Wileński na rok 1825, s. 274: powiat piński – podsędek Benedykt, komisarz Julian Nielubowicz', 1825, null, null, 'Wilno', 'polski',
   '{"tekst":"Piński. Marsz., Alexan. Skirmunt. Podkom., Jan Orda. … Sąd Ziemski. Sędz., Wiktor Orda … Podsęd., Bened. Nielubowicz, Stan. Swieżynski. Pis., Stef. Terlecki. Sąd Niższy. Kom., Julian Nielubowicz. Asses., Adam Terlecki, Alexan. Hornicz, Tobiasz Orda, Piotr Kałłaur."}',
   'https://polona.pl/item-view/e250c4db-bc69-4af3-a62c-bf86d4afcbe7?page=279', '{}', '2026-12-30 21:46+01', 'browser', 'Odczyt warstwy OCR, skan 280.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('polona:kalendarzyk-wilenski:1818:199', 'adam-tukalski-nielubowicz', 'podsędek ziemski piński', 'prawdopodobne', 'Imię, nazwisko i powiat piński; Czeppe zna Adama, syna Mateusza.'),
  ('polona:kalendarzyk-wilenski:1818:199', 'julian-tukalski-nielubowicz', 'komisarz Sądu Niższego pińskiego', 'prawdopodobne', 'Imię, nazwisko i powiat piński.'),
  ('polona:kalendarzyk-wilenski:1822:270', 'adam-tukalski-nielubowicz', 'podsędek ziemski piński', 'prawdopodobne', 'Jak 1818.'),
  ('polona:kalendarzyk-wilenski:1822:270', 'julian-tukalski-nielubowicz', 'komisarz Sądu Niższego pińskiego', 'prawdopodobne', 'Jak 1818.'),
  ('polona:kalendarzyk-wilenski:1825:274', 'benedykt-tukalski-nielubowicz', 'podsędek ziemski piński', 'pewne', 'Imię, nazwisko, urząd i powiat zgodne z Czeppe („od 1823 podsędek”).'),
  ('polona:kalendarzyk-wilenski:1825:274', 'julian-tukalski-nielubowicz', 'komisarz Sądu Niższego pińskiego', 'prawdopodobne', 'Jak 1818.')
) as x(klucz, osoba, rola, pewnosc, uz) on x.klucz = d.klucz;

update osoba set uwagi = uwagi || ' 30.12.2026 (porcja 87): Kalendarzyk Wileński 1825 – podsędek ziemski piński (w 1818 i 1822 urząd pełnił brat Adam); brat Julian komisarzem Sądu Niższego 1818–1825.'
where id = 'benedykt-tukalski-nielubowicz';
