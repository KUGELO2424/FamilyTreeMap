# Jak wygląda nasz front

Opis stylu strony, żeby można było zrobić coś w podobnym duchu. To rodzinna strona z drzewem genealogicznym, ale zasady pasują do każdej strony, na której zwykli ludzie mają dużo do obejrzenia.

Można to też wkleić swojemu asystentowi AI z dopiskiem: „zrób moją stronę w tym stylu”.

## Pomysł w trzech zdaniach

Ma być jasno, ciepło i prosto, tak żeby poradziła sobie i babcia, i dziecko. Wszystko, co można kliknąć, wygląda na klikalne: duże, zaokrąglone, z podpisem słowami. Danych jest dużo, więc strona pokazuje najpierw trochę, a resztę rozwija się na życzenie.

## Wygląd

Od grudnia 2026 strona ma charakter rodzinnego archiwum: papier, atrament i odrobina złota. Zasady czytelności zostały te same.

**Tło i karty.** Tło jest ciepłe, papierowe (`#f6f1e7`), a treść leży na kremowych kartach z cienką ramką i bardzo lekkim cieniem.

**Akcent.** Jeden atramentowy granat na przyciski, linki i to, co wybrane. Złoto oszczędnie: podwójna ramka głównej karty, kropki dekad na osi czasu, obwódka przy chodzeniu klawiaturą.

**Kształty.** Przyciski mają łagodnie zaokrąglone rogi, filtry są pigułkami, inicjały osób siedzą w kółkach.

**Pismo.** Dwa kroje z Google Fonts: szeryfowy **Fraunces** na nagłówki, imiona i życiorys (jak w dawnych księgach) i bezszeryfowy **Source Sans 3** na resztę tekstu. Wiersz tekstu ma najwyżej około 66 znaków.

**Kolory gałęzi.** Cztery gałęzie mają cztery przygaszone kolory: granat, śliwkowy, butelkowa zieleń i rdza. Każdy w dwóch wersjach: mocnej (pasek z lewej strony kafelka, linia, kółko) i bladej (tło).

```css
:root {
  --tlo: #f6f1e7;     /* papier */
  --karta: #fffdf8;   /* karty */
  --tekst: #2b241c;   /* atrament zamiast czerni */
  --cichy: #5d5245;   /* tekst mniej ważny */
  --linia: #ddd1bc;   /* ramki */
  --akcent: #22507a;  /* przyciski, linki, wybrane */
  --slonce: #d3a13a;  /* złoto, oszczędnie */

  /* kolory gałęzi: mocny i blady */
  --r0: #23527f; --r0t: #e7eef6;
  --r1: #6e3b7f; --r1t: #f2e9f4;
  --r2: #2e6a45; --r2t: #e5f0e7;
  --r3: #9c4a16; --r3t: #f8eadd;
}
```

## Klocki, z których zbudowana jest strona

**Nagłówek.** Przyklejony do góry: tylko znak i nazwa strony oraz zakładki. W węższym oknie zakładki schodzą do drugiego rzędu, a na telefonie zawijają się w dwa rzędy, żeby żadna nie była ucięta. Szukajka osób stoi na stronie głównej. Nie ma ukrytego menu.

**Przycisk.** Granatowy prostokąt z zaokrąglonymi rogami, co najmniej 44 px wysokości. Mniej ważny przycisk jest kremowy z ramką.

**Kafelek osoby.** Kółko z inicjałami, obok imię i nazwisko grubo, pod spodem daty drobniej. Z lewej pasek w kolorze gałęzi. Cały kafelek jest linkiem. Gdy czegoś nie jesteśmy pewni, ramka jest przerywana, a przy datach stoi „? niepewne” albo „≈ możliwe”.

**Główna karta.** Na stronie osoby jest jedna duża karta z cienką złotą ramką i paskiem gałęzi u góry. Rodzice stoją nad nią, małżonkowie i dzieci pod nią, połączeni kreską, więc układ sam tłumaczy, kto jest kim. Niżej przyklejony spis treści strony: Życiorys, Skany, Skąd to wiemy, Czego nie wiemy.

**Znaczek pewności.** Mała kolorowa pigułka z ikoną i słowem: „✓ Potwierdzone”, „≈ Bardzo możliwe”, „? Nie wiemy na pewno”. Kolor nigdy nie jest jedyną wskazówką.

**Filtry.** Pigułki z liczbą w środku, na przykład „Śluby 22”. Od razu widać, ile się pokaże po kliknięciu. Nad każdym rzędem stoi zwykłe pytanie: „O czym?”, „O kim?”.

**Zwijana grupa.** Biała karta z kółkiem „+” albo „−”, tytułem i liczbą rzeczy w środku. Pierwsza jest otwarta, reszta zamknięta.

```css
.guzik {
  min-height: 3.1rem; padding: .85rem 1.4rem;
  border: 0; border-radius: 99px;
  background: var(--akcent); color: #fff;
  font-weight: 800; cursor: pointer;
}
.guzik.jasny { background: var(--karta); color: var(--tekst); box-shadow: inset 0 0 0 2px var(--linia); }

.karta { background: var(--karta); border: 2px solid var(--linia); border-radius: 1.2rem; padding: 1rem 1.3rem; }
.karta.glowna { border: 4px solid var(--slonce); border-radius: 1.6rem; }

:focus-visible { outline: 4px solid var(--slonce); outline-offset: 2px; }
```

## Strony

| Strona | Co na niej jest |
|---|---|
| Drzewo | Osoby w kolumnach, od lewej do prawej coraz dawniej. Na start widać trzy pokolenia, dalsze otwiera „Pokaż rodziców” |
| Cała rodzina | Wszyscy na jednej szerokiej planszy. Każda gałąź ma stały pas i kolor (od lewej: Kucharscy, Sikorowie, Tukalscy-Nielubowiczowie, Szlezyngierowie). Osoby z dwóch gałęzi stoją między pasami. Po najechaniu myszą na osobę świecą jej kreski. Filtr pokazuje jedną gałąź. Można przesuwać, powiększać i wyszukać osobę |
| Gdzie żyli | Mapa o przygaszonych kolorach, żeby było widać nasze miejsca, a nie drogi. Kółko myszy powiększa |
| Wędrówki | Strzałki przeprowadzek z suwakiem osi czasu i guzikiem „Odtwórz”: przeprowadzki z ostatnich 30 lat jaskrawo, starsze blado |
| Ciekawostki | Krótkie historie w dwóch kolumnach, pogrupowane tematami, z filtrem gałęzi |
| Dokumenty | Galeria skanów z filtrami i wyszukiwarką. Kolorowe paski na kafelku mówią, których gałęzi dotyczy dokument |
| Zagadki | Lista tego, czego jeszcze nie wiemy, i jak to sprawdzić, z filtrem gałęzi |

**Kolory gałęzi są stałe na wszystkich stronach:** Kucharscy niebieski (`--r0`), Sikorowie fioletowy (`--r1`), Szlezyngierowie zielony (`--r2`), Tukalscy-Nielubowiczowie pomarańczowy (`--r3`). Kolejność w filtrach i na planszy ustala `RODY` w `lib/slowa.js`. Osoba z kilku gałęzi ma kółko podzielone na ich kolory. Wspólny filtr to `FiltrRodow` w `components/Klocki.jsx`.

## Zasady, których się trzymamy

1. **Najpierw trochę, reszta na życzenie.** Każda nowa porcja danych od razu dostaje filtr, zwijanie albo „Pokaż jeszcze 12”.
2. **Zwykłe słowa.** „Gdzie żyli” zamiast „Lokalizacje”, „Skąd to wiemy” zamiast „Źródło”. Krótkie zdania, bez żargonu.
3. **Podpis zamiast samej ikony.** „+ Większe” zamiast samego plusa.
4. **Mówimy, co kliknąć.** Pod tytułem strony jest jedno zdanie, na przykład „Kliknij dokument, żeby zobaczyć skan i tłumaczenie”.
5. **Pusty wynik ma wyjście.** „Nic takiego nie mamy” i obok link „Pokaż wszystko”.
6. **Telefon tak samo ważny jak komputer.** Nic nie wystaje w bok. Szerokie rzeczy, jak drzewo czy tabela, przesuwają się we własnej ramce.
7. **Mało ruchu.** Nowe elementy delikatnie się pojawiają i tyle. Kto wyłączył animacje w systemie, nie widzi ich wcale.
8. **Da się używać bez myszki.** Wszystko działa klawiaturą, a wybrany element ma wyraźną złotą obwódkę.
9. **Do każdej osoby dwa kliknięcia.** Szukajka na stronie głównej, a na stronie osoby rodzice nad kartą, małżonkowie i dzieci pod nią.
10. **Skan ogląda się na miejscu.** Kliknięcie otwiera go na cały ekran z powiększaniem; plik w nowej karcie to tylko dodatkowa opcja.

## Czego unikamy

- cieni, gradientów i ozdób, które nic nie mówią
- szarego drobnego tekstu, którego nie da się przeczytać
- ukrytego menu z trzema kreskami
- wyskakujących okienek (wyjątek: podgląd skanu na cały ekran, zamykany Esc)
- więcej niż dwóch krojów pisma i wielu kolorów akcentu naraz

## Technicznie

- Next.js i React, a style to jeden zwykły plik CSS, ok. 300 linii. Bez Tailwinda i bez gotowej biblioteki komponentów.
- Kolory są zmiennymi CSS, więc cały wygląd zmienia się w jednym miejscu. Rozmiary są w `rem`, więc całą stronę powiększa się jedną linijką.
- Zwijanie robi zwykły znacznik HTML `<details>`, bez JavaScriptu.
- Wybrane filtry są w adresie strony, więc działa przycisk „wstecz” i można komuś wysłać link do tego, co się widzi.
- Mapa: Leaflet. Linie w drzewie: zwykłe elementy z ramką (`Kreska`), nie jeden duży SVG, bo Firefox gubił w nim kawałki linii.
- Jest tylko jasny wygląd, ciemnego nie robiliśmy.

## Od czego zacząć u siebie

1. Wkleić kolory z góry i podmienić `--akcent` i `--slonce` na swoje dwa.
2. Podłączyć dwa kroje: szeryfowy na nagłówki i czytelny bezszeryfowy na tekst.
3. Zrobić trzy klocki: przycisk, kartę i pigułkę filtra. Z nich da się złożyć prawie całą stronę.
4. Pokazać komuś, kto nie zna projektu, i patrzeć w milczeniu, gdzie się zatrzyma.
