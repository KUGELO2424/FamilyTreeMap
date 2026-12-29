-- Porcja 24 (29.12.2026): szukanie aktu zgonu Stanisława Benedykta w Łukowie – wynik negatywny.
-- Notatka: badania/skany/1911-lukow-Z-brak-tukalski.md; dziennik: badania/geneteka/README.md.

update miejsce set uwagi = coalesce(uwagi || ' ', '') ||
  'Parafia rzymskokatolicka Przemienienia Pańskiego (AP Siedlce, zespół 601; skany 1829–1920 na metryki.genealodzy.pl). Geneteka: zgony tylko 1757–1830 i 1866–68.'
where id = 'lukow';

update osoba set uwagi = uwagi ||
  ' 29.12.2026: w księdze zgonów parafii Łuków 1911 (skorowidz Т/М/Н, akty 117–140 z 1–15 marca) aktu brak – zgon wpisano zapewne w parafii pochówku (Pińsk?).'
where id = 'stanislaw-tukalski-nielubowicz';

update pytanie set
  tresc = tresc || ' [29.12.2026: Łuków sprawdzony – brak aktu.]',
  jak_sprawdzic = 'Łuków 1911 wykluczony (metryki: skorowidz i akty 117–140; Geneteka nie ma Łukowa po 1868). Szukać w parafii pochówku: Pińsk (rzymskokat., 1911 – NIAB/Brześć, nie w sieci) albo Mutwica/Moroczna; ewentualnie spóźniony wpis w Łukowie po 15.03 lub skorowidz SkZ-01. Nekrolog w Kurjerze Warszawskim z marca 1911 może podać miejsce pogrzebu.'
where id = 49;
