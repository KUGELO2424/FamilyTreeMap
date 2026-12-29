-- Porcja 35 (29.12.2026, ok. 21:47–21:49): Adam T.-N. (zm. 1838 w Plancie) w FamilySearch – wynik negatywny.
-- Indeks kolekcji 4158550 jest tylko cyrylicą i dla Nielubowiczów/Tukalskich zaczyna się od 1864 (ślub Władysława);
-- „Адам Нелюбович” zm. 1835–1841 – 0 trafień (13 luźnych, obcych); łacińskie „Nielubowicz” – 9 trafień, sama transliteracja-szum;
-- Нелюбович z datami 1800–1860 – filtr nie działa, najstarsze trafienia to 1864+. Katalog FS po miejscu „Pinsk” – 0 wyników.
-- Wiki FS (inwentarz kolekcji) zwróciło pobieraczowi stronę weryfikacji botów (Imperva) – przerwane, nie obchodzone.
-- Wniosek: księgi Pińska z lat 30. XIX w. nie są zindeksowane; zgon Adama i chrzty jego dzieci – tylko w NGAB (f. 937 op. 4 / f. 592)
-- lub w nieindeksowanych filmach, których bez inwentarza nie da się wskazać.

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (porcja 35): indeks FamilySearch nie obejmuje Nielubowiczów sprzed 1864 – zgonu Adama (1838) i chrztów jego dzieci tam nie ma. Potrzebny inwentarz kolekcji 4158550 (wiki FS – właściciel w przeglądarce) albo kwerenda NGAB (wywód 1832, księgi Pińska 1800–1840).'
where id = 48;
