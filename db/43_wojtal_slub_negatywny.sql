-- Porcja 43 (30.12.2026 rano): wynik negatywny – ślubu Józefa Wojtala i Agnieszki Piątek (Pentki) nie ma w Bukównie 1864–1868
-- (skorowidze ślubów, Szukajwarchiwach 58/128/0/1/46–50). Zapewne ślub w parafii panny młodej.
update malzenstwo set uwagi = coalesce(uwagi || ' ', '') || 'Ślubu nie ma w skorowidzach Bukówna 1864–1868 (skany, sprawdzone 30.12.2026) ani w Genetece; zapewne zawarty w parafii Agnieszki, ok. 1864–1868.'
where a = 'jozef-wojtal' and b = 'agnieszka-piatek';
