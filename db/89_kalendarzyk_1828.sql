-- Porcja 89 (30.12.2026): Kalendarzyk Wileński 1828 – powiat piński bez Nielubowiczów.
--  Po wyborach 1827 r. Sąd Ziemski piński: sędzia Karol Bylewski, podsędkowie Tadeusz Dmochowski i Jan Skirmunt,
--  pisarz Leon Kraszewski; Sąd Niższy: komisarz Karol Trzciński. Benedykt (podsędek 1823–1827) i Julian (komisarz 1818–1827)
--  byli więc w kadencji 1828–1829 poza urzędem; Benedykt wrócił jako sędzia ziemski od 1829/1830 (Czeppe).
--  W Polonie ta seria kończy się na 1828 r. (brak roczników 1826, 1827, 1829, 1830).
--  Przy okazji (Kuryer Litewski 58/1829): „Regent Aloizy Tukalski Nielubowicz” w sądzie słonimskim – gałąź grodzieńska
--  też używała podwójnego nazwiska (dopisane do pytania 70).

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:kalendarzyk-wilenski:1828:219', 'kalendarz informacyjny',
   'Kalendarzyk Wileński na rok 1828, s. 219: powiat piński – nowy skład sądów, bez Nielubowiczów', 1828, null, null, 'Wilno', 'polski',
   '{"tekst":"Piński. Marsz., Alexan. Skirmunt, Podkom., Mateusz Rydzewski, Chor., Kar. Massalski. … Sąd ziemski. Sędzia, Kar. Bylewski, Podsęd., Tad. Dmochowski, Jan Skirmunt, Pis., Leon Kraszewski. Sąd niższy ziemski. Kom., Karol Trzciński … Adam Terlecki …"}',
   'https://polona.pl/item-view/9ad72d8b-2938-4f9d-ac09-eec475798418?page=220', '{}', '2026-12-30 21:59+01', 'browser',
   'Wynik negatywny: w kadencji 1828 ani Benedykt, ani Julian nie piastują urzędów w powiecie pińskim.');

update osoba set uwagi = uwagi || ' 30.12.2026 (porcja 89): w Kalendarzyku 1828 nie ma go wśród urzędników pińskich (sędzia Bylewski, podsędkowie Dmochowski i Skirmunt) – przerwa między kadencjami.'
where id in ('benedykt-tukalski-nielubowicz', 'julian-tukalski-nielubowicz');

update pytanie set tresc = tresc || ' W 1829 r. regentem ziemskim słonimskim był „Aloizy Tukalski Nielubowicz” (Kuryer Litewski 58/1829) – grodzieńska gałąź też używała formy „Tukalski”.'
where id = 70;
