-- Porcja 145 (2.01.2027): Ignacy Nielubowicz, regent ziemski słonimski (Kuryer Litewski 1827 nr 4 i 6), a „rodem z Nowogrodzkiego”.
-- Bez nowych źródeł – zestawienie tego, co już mamy:
-- * Ignacy to syn Karola (ur. 1748) z linii słonimsko-wołkowyskiej według wywodu szlachectwa z 1817 r. (AGAD 1/399/0/-/468,
--   porcja 68), regent grodzki (1821–1822) i ziemski słonimski (1824–1828) (porcja 115). Ta linia nigdy nie używa „Tukalski”.
-- * Powiat słonimski należał do 1795 r. do województwa nowogródzkiego. Hasło Orgelbranda (porcja 143, Sobieszczański 1865)
--   „rodem z Litwy z Nowogrodzkiego” pasuje więc do tradycji tej linii, która w wywodzie 1817 dopisała sobie Mateusza
--   („niezostawił potomstwa”, chrz. 1747). Chrzest naszego Mateusza w Pińsku (1745, Czeppe) i jego synowie temu przeczą.
-- * Andrzej, rotmistrz województwa nowogródzkiego (pytanie 92), mógł pochodzić z linii słonimskiej (Kazimierz ur. 1755 był
--   rotmistrzem słonimskim) – hipoteza.

update osoba set uwagi = uwagi || ' Porcja 145: „rodem z Nowogrodzkiego” u Orgelbranda najpewniej pochodzi z tradycji Nielubowiczów słonimskich (powiat słonimski był do 1795 r. w województwie nowogródzkim), którzy w wywodzie 1817 dopisali sobie Mateusza. Regent słonimski Ignacy N. (1821–1828) to syn Karola z tej linii, nie krewny w linii prostej.'
  where id = 'mateusz-tukalski-nielubowicz';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 145: Ignacy z Kalendarzyków = regent grodzki i ziemski słonimski 1821–1828, syn Karola z linii słonimsko-wołkowyskiej (wywód 1817, AGAD 1/399/468) – osobna gałąź, bez „Tukalski”. Dalej do sprawdzenia: ks. Witold (Grodno), Jan i Julian.'
  where id = 70;

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 145: rotmistrz „województwa nowogródzkiego” może wskazywać na linię słonimską (powiat słonimski w woj. nowogródzkim; Kazimierz ur. 1755 był rotmistrzem słonimskim) – sprawdzić synów Kazimierza w wywodzie 1817 (s. 1–8 rękopisu).'
  where id = 92;
