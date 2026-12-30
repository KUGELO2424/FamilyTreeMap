# Jak wygląda nasz front

Opis stylu strony, żeby można było zrobić coś w podobnym duchu. To rodzinna strona z drzewem genealogicznym, ale zasady pasują do każdej strony, na której zwykli ludzie mają dużo do obejrzenia.

Można to też wkleić swojemu asystentowi AI z dopiskiem: „zrób moją stronę w tym stylu”.

## Pomysł w trzech zdaniach

Ma być jasno, ciepło i prosto, tak żeby poradziła sobie i babcia, i dziecko. Wszystko, co można kliknąć, wygląda na klikalne: duże, zaokrąglone, z podpisem słowami. Danych jest dużo, więc strona pokazuje najpierw trochę, a resztę rozwija się na życzenie.

## Wygląd

**Tło i karty.** Tło jest bardzo jasnoniebieskie, a treść leży na białych kartach z cienką niebieskoszarą ramką. Prawie nie ma cieni.

**Akcent.** Jeden mocny niebieski na przyciski, linki i to, co wybrane. Do tego słoneczny żółty, ale oszczędnie: pasek pod menu, ramka najważniejszej karty i obwódka przy chodzeniu klawiaturą.

**Kształty.** Przyciski i filtry to pełne „pigułki”. Karty mają duże zaokrąglenia, inicjały osób siedzą w kółkach.

**Pismo.** Jeden krój, Nunito (Google Fonts), bo jest okrągły i przyjazny. Hierarchię robi grubość: zwykły tekst 500, przyciski i nagłówki 800, logo 900. Wiersz tekstu ma najwyżej około 62 znaków.

**Kolory grup.** Cztery rody mają cztery kolory: niebieski, fioletowy, zielony i pomarańczowy. Każdy występuje w dwóch wersjach: mocnej (ramka, linia, kółko) i bladej (tło karty). Ten sam ród ma wszędzie ten sam kolor.

```css
:root {
  --tlo: #f3f8fd;     /* tło strony */
  --karta: #fff;      /* karty */
  --tekst: #1b2b44;   /* tekst, granat zamiast czerni */
  --cichy: #4c5d78;   /* tekst mniej ważny */
  --linia: #cfdceb;   /* ramki */
  --akcent: #1a5fb4;  /* przyciski, linki, wybrane */
  --slonce: #ffd45e;  /* żółty, oszczędnie */

  /* kolory grup: mocny i blady */
  --r0: #1a5fb4; --r0t: #e3effc;
  --r1: #7a3fa0; --r1t: #f3e8fa;
  --r2: #1d7a46; --r2t: #e2f5e9;
  --r3: #b4500b; --r3t: #fdeedd;
}
```

## Klocki, z których zbudowana jest strona

**Menu.** Biały pasek u góry, żółta kreska pod spodem. Po lewej nazwa strony, obok pigułki z zakładkami. Bieżąca zakładka jest niebieska z białym tekstem. Na telefonie zakładki zawijają się do drugiego rzędu, nie ma ukrytego menu.

**Przycisk.** Niebieska pigułka z grubym tekstem. Mniej ważny przycisk jest biały z ramką.

**Kafelek osoby.** Kółko z inicjałami, obok imię i nazwisko grubo, pod spodem daty drobniej. Cały kafelek jest linkiem. Gdy czegoś nie jesteśmy pewni, ramka jest przerywana.

**Główna karta.** Na stronie osoby jest jedna duża karta z żółtą ramką. Rodzice stoją nad nią, dzieci pod nią, więc układ sam tłumaczy, kto jest kim.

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
8. **Da się używać bez myszki.** Wszystko działa klawiaturą, a wybrany element ma grubą żółtą obwódkę.

## Czego unikamy

- cieni, gradientów i ozdób, które nic nie mówią
- szarego drobnego tekstu, którego nie da się przeczytać
- ukrytego menu z trzema kreskami
- wyskakujących okienek
- kilku krojów pisma i wielu kolorów akcentu naraz

## Technicznie

- Next.js i React, a style to jeden zwykły plik CSS, trochę ponad 100 linii. Bez Tailwinda i bez gotowej biblioteki komponentów.
- Kolory są zmiennymi CSS, więc cały wygląd zmienia się w jednym miejscu. Rozmiary są w `rem`, więc całą stronę powiększa się jedną linijką.
- Zwijanie robi zwykły znacznik HTML `<details>`, bez JavaScriptu.
- Wybrane filtry są w adresie strony, więc działa przycisk „wstecz” i można komuś wysłać link do tego, co się widzi.
- Mapa: Leaflet. Linie w drzewie: zwykłe elementy z ramką (`Kreska`), nie jeden duży SVG, bo Firefox gubił w nim kawałki linii.
- Jest tylko jasny wygląd, ciemnego nie robiliśmy.

## Od czego zacząć u siebie

1. Wkleić kolory z góry i podmienić `--akcent` i `--slonce` na swoje dwa.
2. Podłączyć jeden przyjazny krój pisma.
3. Zrobić trzy klocki: przycisk, kartę i pigułkę filtra. Z nich da się złożyć prawie całą stronę.
4. Pokazać komuś, kto nie zna projektu, i patrzeć w milczeniu, gdzie się zatrzyma.
