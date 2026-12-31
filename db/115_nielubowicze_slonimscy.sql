-- Porcja 115 (31.12.2026): wyniki szukania Aloizego i Nielubowiczów słonimskich (Internet Archive, pełny tekst).
-- Aloizy: poza Kuryerem Litewskim 1823–1829 brak wzmianek (wynik ujemny).
-- Słonim: Ignacy Nielubowicz – regent grodzki (1821–1822), potem ziemski słonimski (1824–1828); Adam Nielubowicz – regent
-- ziemski słonimski (1820–1829). Nigdy z przydomkiem „Tukalski”. Pamiątkowe książki gub. grodzieńskiej (1860–1900) mają
-- Osipa (Józefa) Adamowicza i Bolesława Adamowicza Nielubowiczów (urzędnicy w Grodnie, rz.-kat.) oraz Wiktora Osipowicza
-- (adwokat w Grodnie, w 1930 r. adwokat Wiktor Nielubowicz) – prawdopodobnie osobna rodzina; nie dodano do drzewa.

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 115: w drukach w IA (pełny tekst) poza Kuryerem Litewskim brak wzmianek o Aloizym – zostają Kalendarzyki 1826–1830 (brak w Polonie) i NIAB.'
  where id = 82;

update osoba set uwagi = uwagi || ' Porcja 115: nie mylić z Nielubowiczami słonimskimi (regenci Ignacy i Adam, 1820–1829) – ci nigdy nie piszą się „Tukalski”.'
  where id = 'aloizy-tukalski-nielubowicz';
