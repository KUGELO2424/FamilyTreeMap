-- Porcja 147 (2.01.2027): poszukiwania Andrzeja (rotmistrza woj. nowogródzkiego) i Scholastyki w drukach – bez nowych trafień.
-- Polona (pełny tekst): „Andrzeja Nielubowicza”, „Andrzey Nielubowicz”, „Andrzej Tukalski”, „Scholastyka Nielubowiczowa”,
-- „Nielubowicza Rotmistrza” – 0. „Borowszczyzna/-y/-ę” – 272 trafienia, żadne o Nielubowiczach; to w większości inne
-- miejscowości (pow. kalwaryjski – np. Korzon 1935, s. 17: Mustafa Achmatowicz dziedziczy Borowszczyznę 1789; Suwalszczyzna).
-- Słonimska Borowszczyzna: w 1923 „Młyn Wodny Borowszczyzna, wieś Prud, gm. Derewieńska, pow. słonimski” (Obwieszczenia Publiczne).
-- Internet Archive FTS: „Андрею Нелюбовичу” – tylko Andrzej Nielubowicz Sukolenow, XVII w. (AZR t. 4) – inna epoka;
-- „Андрей Тукальский”, „Scholastyka Nielubowicz”, „Nielubowicz Borowszczyzna” – 0; inne zapytania – błąd serwera 502.

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 147: druki (Polona, Internet Archive) nie znają Andrzeja ani Scholastyki poza wywodem 1817 i Ogłoszeniami Senatu 1836 – dalej tylko archiwa: księgi grodzkie słonimskie 1808 (NIAB Grodno), akta Deputacji Mińskiej (NGAB f. 319) i Grodzieńskiej, spisy szlachty pow. borysowskiego po 1836.'
  where id = 92;
