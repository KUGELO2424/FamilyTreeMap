-- Porcja 37 (29.12.2026, 22:03–22:21): linie najdalej od 1900 r. – Kucharski, Sikora, Milewski/Firniss. Geneteka, bez nowych osób.
-- Szczegóły: badania/geneteka/wyniki/S-07mz-kucharski-sikora-1920-1945-kandydaci.md

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (porcja 37, Geneteka, mazowieckie 1925–1945): śluby Józef Kucharski + Marianna tylko w Kozienicach (17/1929, Marjanna Ceglarz), Stromcu (36/1929, Marjanna Sielska) i Sannikach (5/1929, Marianna Kiełbasa) – żaden w Radomiu; bez aktu urodzenia Ryszarda nie da się wybrać (kandydaci, nie powiązani).'
where id = 10;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (porcja 37, Geneteka, mazowieckie 1920–1945): brak ślubu Stanisław Sikora + Stanisława. Zostaje odpis z USC albo pytanie do rodziny.'
where id = 11;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (porcja 37, Geneteka): Firniss w mazowieckim (z Radomiem ewang.) – 0; w śląskim rodzina w Królewskiej Hucie (Chorzów, ok. 10 km od Sosnowca): Johann Firniss ∞ 1901 Olga Murrmann, dzieci 1900–1907 (Serafina, Małgorzata, Gertruda, Herbert); siostra Martha ∞ 1903 Max Mück. Jadwigi Firniss brak (urodzenia Królewskiej Huty w Genetece kończą się ok. 1907–1911), para Milewski + Firniss – 0. Następny krok: Zagłębie (Sosnowiec, Będzin, Czeladź) śluby 1900–1930 – Milewski + Jadwiga; skany USC Królewska Huta po 1911 (FamilySearch / AP Katowice).'
where id = 9;
