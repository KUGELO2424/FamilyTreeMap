-- Porcja 152 (2.01.2027): poszukiwania braci Mateusza (Seweryna Stanisława 1752, Tomasza Jana Ignacego 1755) i ich dzieci w drukach.
-- IA pełny tekst: "Seweryn/Seweryna Nielubowicz(a)", "Seweryn Tukalski", "Tomasz Tukalski", formy rosyjskie – 0 trafień.
-- Polona: "Seweryn Nielubowicz" – 0; "Tomasz Nielubowicz" – 4 obiekty: Dyaryusz sejmu 1830–31 t. 6 (1912),
--   Katalog rękopisów BN t. 3 (1933, zbiory batignolskie: emigrant, 1854), „Czas” 1933 (inna osoba, XX w.).
-- IA: R. Koropeckyj, Adam Mickiewicz: the life of a romantic (2008), przyp.: list Iwanowskiego do Tomasza Nielubowicza (obaj towiańczycy), 2 VII 1842.
-- Tomasz Nielubowicz z 1831 r. głosował na sejmiku województwa grodzieńskiego (8 VIII 1831) – czyli szlachcic
-- osiadły w Grodzieńskiem, potem emigrant. Imię Tomasz jak brat Mateusza (ur. 1755) – może jego syn, ale poza
-- nazwiskiem i imieniem nic się nie zgadza, więc NIE łączę z drzewem; zapisuję jako trop (pytanie 94).

insert into dokument (klucz, rodzaj, tytul, rok, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('ia:dyaryuszsejmuzr06pola:s385', 'opracowanie',
   'Dyaryusz sejmu z r. 1830–1831, t. 6 (Kraków 1912), s. 385–386: lista głosujących na sejmiku województwa grodzieńskiego 8 VIII 1831', 1912, 'Kraków', 'polski',
   '{"tekst":"Lista imienna głosujących na sejmiku Województwa Grodzieńskiego z d. 8 sierpnia 1831 r.: … 57. Józef Biiołt. 58. Tomasz Nielubowicz. 59. Wacław Krzyżanowski …"}',
   'https://archive.org/details/dyaryuszsejmuzr06pola', '{}', '2027-01-02', 'api',
   'Tomasz Nielubowicz – szlachcic grodzieński 1831; związek z Tukalskimi-Nielubowiczami niepotwierdzony.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, 'tomasz-tukalski-nielubowicz-1755', 'wzmianka', 'niepewne'::pewnosc,
  'Tomasz Nielubowicz, wyborca na sejmiku grodzieńskim 1831 – zbieżność imienia z bratem Mateusza (ur. 1755, miałby 76 lat) albo z jego synem; bez dalszych zgodnych szczegółów'
from dokument d where d.klucz = 'ia:dyaryuszsejmuzr06pola:s385';

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet) values
  (94, 'tomasz-tukalski-nielubowicz-1755',
   'Czy Tomasz Nielubowicz – wyborca na sejmiku grodzieńskim 1831, potem emigrant i towiańczyk (list Iwanowskiego 1842, Paryż 1854) – to brat Mateusza (ur. 1755) albo syn jednego z braci Mateusza?',
   'Sprawdzone (porcja 152): IA i Polona – Seweryn Nielubowicz 0 trafień; Tomasz Nielubowicz: Dyaryusz sejmu 1830–31 t. 6 s. 385 (sejmik grodzieński 8 VIII 1831), Katalog rękopisów BN t. 3 (1933) – zbiory batignolskie, emigrant Tomasz Nielubowicz (1854), Koropeckyj (list Iwanowskiego 2 VII 1842). Dalej: Biblioteka Polska w Paryżu (archiwum Towarzystwa Demokratycznego / spisy emigrantów, Bielecki „Słownik biograficzny Wielkiej Emigracji”), listy Towiańskiego i Mickiewicza (Korespondencja, wyd. paryskie), spisy uczestników powstania 1831 z guberni grodzieńskiej i mińskiej, wywód miński 1832 (NIAB) i teczka RGIA f. 1343 op. 30 d. 3274.', 3);
