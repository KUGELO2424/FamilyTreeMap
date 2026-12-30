-- Porcja 60: przegląd zgonów Bukówna 1815–1821 pod kątem Agnieszki Lipiec (wynik negatywny)
-- oraz odczyt ślubu Dominika Lipca 7/1814 (syn Kaspra, nie Sebastiana).
-- Notatka: badania/skany/1815-1821-bukowno-Z-przeglad-agnieszka-lipiec.md

update osoba set
  uwagi = uwagi || ' Porcja 60: przejrzane skany zgonów Bukówna 1815, 1816, 1817, 1818 i rejestr „1820” sprzed ślubów 1821 (AP Radom 58/128, jedn. 2925922) – Agnieszki brak. Indeks Geneteki 1811–1813 i 1819–1820 też bez niej. Nieprzejrzany 1814 (brak duplikatu zgonów); możliwy też zgon poza parafią.'
where id = 'agnieszka-lipiec';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 60: zgon Agnieszki nieodnaleziony w Bukównie 1815–1818 i 1820/21 (skany) ani 1811–1813, 1819–1820 (Geneteka). Zostaje 1814 i parafie sąsiednie. Dominik Lipiec (ślub 7/1814) to syn Kaspra i Jadwigi – inna rodzina Lipców w Młodyniach.'
where id = 55;
