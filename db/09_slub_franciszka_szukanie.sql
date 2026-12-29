-- Porcja 09: poszukiwanie ślubu Franciszka Szlezyngiera i Cecylii Kowalskiej (29.12.2026), bez wyniku.

update pytanie set
  jak_sprawdzic = jak_sprawdzic || ' '
               || 'Sprawdzone 29.12.2026 bez wyniku: Geneteka, śluby w całym świętokrzyskim 1880–1895 (Szlezengier, wyszukiwanie niedokładne): 7 wpisów, żaden z Kowalską; '
               || 'Franciszek Szlezyngier z Wąchocka (syn Józefa i Józefy Sarzyńskiej, śluby 1882 z Józefą Maciąg i 1890 z Florentyną Wójcikowską) to raczej inna osoba. '
               || 'GenBaza, skorowidze ślubów: Staszów 1891 i 1892, Osiek 1891 i 1892, bez Szlezyngiera. Do sprawdzenia: Niekrasów 1888–1892, Staszów 1888–1890, Osiek 1888–1890, '
               || 'Rytwiany (osobna parafia), parafia rodzinna Cecylii; akt urodzenia Zygmunta 107/1893 (Staszów) poda wiek i zawód rodziców w 1893 r.'
where osoba = 'franciszek-szlezyngier' and tresc like 'Gdzie i kiedy pobrali się Franciszek%';
