-- Porcja 112 (31.12.2026): odczyt skanu herbarza z 1757 r. (s. 374–375, IA jbc.bj.uj.edu.pl.NDIGSTDR016171, karta n195).
-- Skan usuwa luki OCR: „synów czterech, Antoni Kapitan w Regimencie Dragonij Nayiaśnieyszego Królewicza Iego Mci Polskiego,
-- w Woysku Wielkiego Xięstwa Litewskiego, drugi syn Stanisława Walenty, trzeci Roch, czwarty Julian”.
-- Metropolita: syn wojskiego pińskiego „Ana[stazy]” (= Atanazy); „Króla y Rzeczpospolitą uraziwszy, mieszkał na Ukrainie,
-- gdzie umarł, a po śmierci jego sługa Krzywicki, zfabrykowawszy testament, dobra w Pińskim Lachowice y Poczopow … pozabierał”.
-- Adam i Wawrzyniec Nielubowiczowie z taryfy 1690: w drukach w Internet Archive nic więcej (wynik ujemny).

update dokument set
  tresc = tresc || '{"skan_s374":"synów czterech: Antoni, kapitan w regimencie dragonii Najjaśniejszego Królewicza JMci Polskiego w wojsku WXL; drugi Walenty, trzeci Roch, czwarty Julian; stryjowie: Kazimierz (jedyny syn Ludwik), Wacław, Piotr, Jan i Gabriel – zmarli bezpotomnie; sedes w pow. wołkowyskim","skan_s375":"metropolita (syn wojskiego pińskiego, imię chrzestne Ana[stazy]/Atanazy) po urażeniu króla i Rzeczypospolitej mieszkał na Ukrainie i tam zmarł; po jego śmierci sługa Krzywicki sfałszował testament i zabrał dobra w pow. pińskim Lachowicze i Poczapów (i jeszcze jedne – nazwa nieczytelna); w woj. nowogródzkim i smoleńskim Tukalscy Nielubowiczowie od dawna na wysokich urzędach"}'::jsonb,
  uwagi = uwagi || ' Porcja 112: odczyt ze skanu (s. 374–375, karta n195 w IA); drugi egzemplarz – Dolnośląska Biblioteka Cyfrowa (Ossolineum, XVIII-16151).'
  where klucz = 'druk:herbarz-wielu-domow-1757:tukalscy';

update dowod set pewnosc = 'pewne',
  uzasadnienie = 'Wymieniony z imienia: „Antoni, kapitan w regimencie dragonii Królewicza JMci” w wojsku WXL, najstarszy syn Stanisława; bracia Walenty, Roch i Julian (skan s. 374).'
  where osoba = 'antoni-tukalski-nielubowicz'
    and dokument = (select id from dokument where klucz = 'druk:herbarz-wielu-domow-1757:tukalscy');

update dowod set uzasadnienie = 'Syn wojskiego pińskiego; po jego śmierci sługa Krzywicki sfałszowanym testamentem zabrał Lachowicze i Poczapów w pow. pińskim (skan s. 375).'
  where osoba = 'jozef-tukalski-nielubowicz-metropolita'
    and dokument = (select id from dokument where klucz = 'druk:herbarz-wielu-domow-1757:tukalscy');

update rodzic set pewnosc = 'pewne',
  uzasadnienie = uzasadnienie || ' Porcja 112: herbarz z 1757 r. (za życia Antoniego) wprost: najstarszy syn Stanisława – Antoni, kapitan dragonii WXL; bracia Walenty, Roch, Julian – te same imiona co u Uruskiego i Czeppe.'
  where dziecko = 'antoni-tukalski-nielubowicz' and rodzic = 'stanislaw-tukalski-nielubowicz-czesnik';

update osoba set uwagi = uwagi || ' Porcja 112 (skan herbarza 1757): w 1757 r. kapitan w regimencie dragonii Królewicza JMci w wojsku WXL – najstarszy z czterech synów Stanisława.'
  where id = 'antoni-tukalski-nielubowicz';

update osoba set uwagi = uwagi || ' Porcja 112 (skan herbarza 1757): synowie Antoni, Walenty, Roch, Julian; bracia Kazimierz (syn Ludwik), Wacław, Piotr, Jan, Gabriel – ci czterej bezpotomni.'
  where id = 'stanislaw-tukalski-nielubowicz-czesnik';

update osoba set uwagi = uwagi || ' Porcja 112 (skan herbarza 1757, s. 375): po jego śmierci „sługa Krzywicki, zfabrykowawszy testament, dobra w Pińskim Lachowice y Poczopow … pozabierał”.'
  where id = 'jozef-tukalski-nielubowicz-metropolita';
