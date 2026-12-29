-- Porcja 34 (29.12.2026, 21:40–21:46): czy Antoni T.-N. (Planta-Murowana) był synem Benedykta? – wynik negatywny, nowy trop: linia Adama.
-- FamilySearch (indeks 4158550): dzieci Benedykta i Pauliny – tylko Jan (Iwan) i Władysław; Антон Тукальский z ojcem Венедикт – 0;
--   rekord „Венедикт Тукальский, córka Мария 13 l., zm. 26 III 1911” = Stanisław-Benedykt i Sylwia Maria (już w bazie, akt 27/1911);
--   Нелюбович z ojcem Адам – m.in. Julian Nielubowicz, zm. 10 VIII 1882 w Szereszowie (film 007766648, obraz 444, akt 69/1882) –
--   skan: mieszczanin szereszowski, 53 l.; ODRZUCONY (inna rodzina). Inne kolekcje FS: Antoni Nielubowicz z Pensylwanii (1868–1923) – odrzucony.
-- Polona: „Antoni Nielubowicz” – Dziennik Warszawski 23, 90, 180/1874 (nabywca części nieruchomości w Królestwie na licytacji 8 (20) II 1874;
--   kopie BJ, warstwa OCR pusta, skan się nie wczytał) – nieprzypisane; „Planty-Murowanej” – tylko lata 30. XX w. (osadnicy).
-- Radzima.net (Planta Murowana): właściciele tylko dla kont płatnych – pominięte.
-- Nowy trop z notatek z Czeppe: Adam, syn Mateusza (brat Benedykta), zm. 1838 „w Plancie” – Planta mogła należeć do linii Adama,
--   a Antoni być jego potomkiem. Także: siostra Adama i Benedykta, Anna, wyszła w 1802 za Kurzenieckiego – w 1899 Antoni działał z Józefą Kurzeniecką z Pińska.

update osoba set uwagi = uwagi
  || ' 29.12.2026 (porcja 34): brak śladu, by był synem Benedykta – indeks FamilySearch zna z jego dzieci tylko Jana i Władysława, Antoniego nie (Czeppe: czworo dzieci Benedykta). '
  || 'Trop: Adam, syn Mateusza (brat Benedykta), zm. 1838 w Plancie (Czeppe) – Planta mogła być majątkiem linii Adama, a Antoni jego synem lub wnukiem. W 1899 współdziałał z Józefą Kurzeniecką; siostra Adama, Anna, wyszła w 1802 za Kurzenieckiego – możliwe pokrewieństwo.'
where id = 'antoni-tukalski-nielubowicz-planta';

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (porcja 34): Antoni – nie znaleziono go wśród dzieci Benedykta (FS). Nowa hipoteza: linia Adama (zm. 1838 w Plancie). Do sprawdzenia: wywód szlachectwa Adama z 1832 (księga wywodowa gub. mińskiej, NGAB f. 319) – powinien wymieniać jego synów; zgon Adama 1838 w księgach Pińska (FamilySearch, jeśli indeksowane); Dziennik Warszawski 1874 (Antoni Nielubowicz, Królestwo) – skan BJ się nie wczytał.'
where id = 48;
