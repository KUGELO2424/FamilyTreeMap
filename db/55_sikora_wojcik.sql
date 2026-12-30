-- Porcja 55 (30.12.2026): rodzice Haliny – Stanisław Sikora i Stanisława z d. Wójcik; Geneteka bez wyniku.
update osoba set uwagi = 'Z domu Wójcik – relacja rodzinna (Grzegorz, 30.12.2026). Ślubu Sikora × Wójcik brak w Genetece (mazowieckie, świętokrzyskie 1920–1950) – notatka badania/notatki/sikora-wojcik.md.'
where id = 'stanislawa-sikora';
update pytanie set tresc = 'Skąd pochodzili Stanisław Sikora i Stanisława z d. Wójcik? Kiedy i gdzie wzięli ślub, kiedy się urodzili i zmarli?',
  jak_sprawdzic = 'Nazwisko rodowe Wójcik ustalone z relacji rodzinnej (30.12.2026). Geneteka S Sikora × Wójcik 1920–1950 (mazowieckie, świętokrzyskie) – brak pary (Cisów 5/1928 to Stanisław Wójcik × Stanisława Sikora, odwrotnie – niepowiązane). Potrzebne od Haliny: lata i miejsca urodzenia, ślubu i zgonu rodziców, imiona dziadków; potem Geneteka/skany parafii.'
where id = 11;
