-- Porcja 17: linia Tukalskich-Nielubowiczów w Genetece (29.12.2026 16:17–16:29), bez trafień.
-- Sprawdzone: B Białoruś Tukalski (niedokładne i dokładne 1830–1915), Nielubowicz, Tukalski + Jurkowska, Skorsak;
--   B Ukraina Tukalski; D Białoruś Tukalski 1850–1945 (dokładne). Wszystkie wpisy to rodziny z Zelwy, Słonimia,
--   Różany i Dereczyna (Grodzieńszczyzna), żadnego z Pińska ani z Mutwicy, choć parafia Pińsk jest w Genetece.

update pytanie set
  jak_sprawdzic = jak_sprawdzic || ' Sprawdzone 29.12.2026 bez wyniku: Geneteka B i D Białoruś (Tukalski, Nielubowicz, Skorsak, Tukalski + Jurkowska), '
               || 'B Ukraina (Tukalski). Tukalscy z Geneteki pochodzą z Zelwy i Słonimia, nie z Polesia. Zostają księgi Pińska (FamilySearch, NIAB) '
               || 'i akta Heroldii (legitymacja szlachectwa) – zgoda właściciela na nowe serwisy.'
where osoba = 'hieronim-tukalski-nielubowicz' and tresc like 'Akt urodzenia (chrztu) Hieronima%';

update pytanie set
  jak_sprawdzic = jak_sprawdzic || ' Uwaga: w Zelwie (Geneteka) Mateusz Tukalski z żoną Agatą chrzcił dzieci w latach 1797–1802, więc żył po 1796; '
               || 'to raczej inna rodzina (mieszczanie), ale imiona Mateusz i Benedykt warto sprawdzać w tym regionie.'
where osoba = 'mateusz-tukalski-nielubowicz';
