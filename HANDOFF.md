# HANDOFF: gdzie jesteśmy

Plik dla kolejnej rozmowy z Claude: co zrobione, co dalej, jakie są tropy. Plan całości w `PLAN.md`.

## Stan na 29.12.2026

**Faza 0 (fundament) zrobiona.** Faza 1 jeszcze nie zaczęta: czeka na sygnał właściciela.

- Repozytorium git (gałąź `main`), na razie bez commitów.
- Postgres 17 w Dockerze: kontener `drzewo-db`, port `127.0.0.1:5434`, hasło w `.env` (poza Gitem).
- Baza: 24 osoby (8 żyjących), 11 małżeństw, 2 dokumenty (relacje rodzinne), 13 otwartych zagadek. Najstarszy znany rok urodzenia: 1925.

## Jak pracować z bazą

```powershell
npm run db:up      # uruchamia kontener
npm run db:build   # kopia do kopie/, potem odbudowa z plików + kontrole
npm run db:psql    # konsola SQL
```

- Źródłem prawdy są pliki `db/schema.sql`, `db/NN_*.sql` i `db/kontrole.sql`. Nowe odkrycia trafiają do kolejnego pliku (`02_...sql`), a starych się nie przepisuje.
- Budowa idzie w jednej transakcji: jeśli kontrole nie przejdą (np. rodzic młodszy od dziecka), baza zostaje bez zmian, a skrypt wypisuje, co jest nie tak.
- Pythona na tym komputerze nie ma: skrypty piszemy w Node (`.mjs` lub TypeScript przez `tsx`).

## Ustalenia z właścicielem

- Spośród dziadków i pradziadków żyją: **Halina, Lidia, Seweryn**. Ryszard i starsi nie żyją.
- Osób żyjących nie wyszukujemy w zewnętrznych serwisach.
- Domowe dokumenty i groby: pytanie odłożone na później.
- Odpisy z USC: na razie nie.
- Logowanie i CAPTCHA w serwisach robi właściciel sam.

## Tropy według siły

1. **Cielniak / Klimer**: Stanisława ur. 15.05.1925 w Wierzbicy; jej matka Stanisława z d. Klimer (2. mąż Duralski). Szukać: urodzenie 1925 Wierzbica, ślub Cielniak + Klimer ok. 1910–1925.
2. **Szlezyngier / Budzyńska**: Jerzy (Garbatka?), syn Karola i Józefy z d. Budzyńskiej. Rzadkie nazwisko, warianty Schlesinger/Szlezynger. Sprawdzić też parafie ewangelickie.
3. **Tukalski-Nielubowicz**: Hieronim + Maria (córka Stefana i Jadwigi) → Seweryn ur. 1946 w Koszalinie. Prawdopodobnie przesiedleńcy z Kresów; ród szlachecki, więc warto sprawdzić herbarze.
4. **Kucharski**: Józef + Marianna (nazwisko rodowe nieznane). Bez USC lub rozmowy z Haliną słaby trop.
5. **Sikora**: Stanisław + Stanisława. Halina żyje i jest najlepszym źródłem.

## Następny krok (Faza 1)

1. Przeczytać regulaminy i `robots.txt` serwisów (Geneteka, Metryki, szukajwarchiwach, FamilySearch, epaveldas) i zapisać ustalenia w `badania/zasady.md`.
2. Spisać parafie (Wierzbica, Garbatka i parafie macierzyste, Radom, Kozienice, ewangelickie), lata indeksów w Genetece i miejsca przechowywania ksiąg.
3. Uzupełnić położenie miejsc (`miejsce.lat/lon`) przez Nominatim: pojedyncze zapytania.
