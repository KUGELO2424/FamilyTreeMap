-- Porcja 142 (2.01.2027): Polona.
-- 1) Biblioteka Warszawska 1886, t. 2, s. 215 (artykuł „Z ekonomiki”), przypis o Komitecie Gubernialnym Mińskim
--    (otwarty 11 IX 1858, zakończył 23 V 1859): delegaci pow. pińskiego – 9) Aleksander Skirmunt, 10) Mateusz Tukalski-Nielubowicz,
--    zastępca Adam Statkowski. Polskie potwierdzenie rosyjskiego Sbornika (porcja 140) – Mateusz Julian, syn Adama.
-- 2) Biuletyn Polskiej Misji Historycznej nr 8 (2013), s. 110–111 i przyp. 38 (utwór chroniony – tylko fakty): Mateusz
--    Nielubowicz-Tukalski, „prawnik i historyk”, był w orszaku księcia Stanisława Poniatowskiego w podróży po Niemczech
--    w 1784 r. (Berlin); przypis wskazuje jego list do Benedykta Morykoniego z 26 VIII 1790 (rękopis w Bibliotece Narodowej Litwy, Wilno).

insert into miejsce (id, nazwa, rodzaj, kraj, lat, lon, polozenie_zrodlo) values
  ('berlin', 'Berlin', 'miasto', 'Niemcy', 52.51739, 13.39513, 'Nominatim (© OpenStreetMap, ODbL), 2027-01-02: relation/62422 (Berlin)');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:d4976506-7c32-44b8-8b7c-79ccb3e744d1:s215', 'opracowanie',
   'Biblioteka Warszawska 1886, t. 2, s. 215 („Z ekonomiki”): skład Komitetu Gubernialnego Mińskiego 1858–1859 – z pow. pińskiego Mateusz Tukalski-Nielubowicz', 1858, null, null, 'Mińsk', 'polski',
   '{"s215":"Komitet gubernialny miński, pod prezydencyą Ludwika Słotwińskiego i vice-prezesostwem Ottona Horwatta, składali delegaci powiatów: … pińskiego 9) Aleksander Skirmunt, 10) Mateusz Tukalski-Nielubowicz, zast. Adam Statkowski; … Gubernatorem mińskim był hr. Edward Keller.","daty":"komitet gubernialny miński otworzony w d. 11 września 1858 r., ukończył czynności 23 maja 1859 r."}',
   null, 'https://polona.pl/item-view/d4976506-7c32-44b8-8b7c-79ccb3e744d1?page=216',
   '{/skany/polona_bibl_warszawska_1886_t2_s215_komitet_minski.jpg}', '2027-01-02 15:11+01', 'browser',
   'Domena publiczna (BN). Skan 217 w Polonie = s. 215 druku.'),
  ('polona:2030cb90-402f-4bf4-89e9-1bb61060678e:s111', 'opracowanie',
   'Biuletyn Polskiej Misji Historycznej nr 8 (2013), s. 110–111, przyp. 38: Mateusz Nielubowicz-Tukalski w orszaku ks. Stanisława Poniatowskiego (podróż do Niemiec 1784)', 1784, null, null, 'Berlin', 'niemiecki',
   '{"fakty":"W orszaku księcia Stanisława Poniatowskiego (podróż z Warszawy do Niemiec w 1784 r., pobyt w Berlinie) znane są z imienia cztery osoby, wśród nich prawnik i historyk Mateusz Nielubowicz-Tukalski.","przyp38":"litewski historyk i prawnik, daty życia nieznane autorowi; sekretarz Skarbu Litewskiego, współpracownik A. Naruszewicza; list M. Nielubowicza-Tukalskiego do Benedykta Morykoniego z 26 VIII 1790 – rękopis w Bibliotece Narodowej Litwy w Wilnie (zbiór Apolinarego Korotkiewicza)"}',
   null, 'https://polona.pl/item-view/2030cb90-402f-4bf4-89e9-1bb61060678e?page=112',
   '{}', '2027-01-02 15:13+01', 'browser',
   'Utwór współczesny (licencja otwarta w Polonie) – zapisane tylko fakty, bez skanu.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('polona:d4976506-7c32-44b8-8b7c-79ccb3e744d1:s215', 'mateusz-julian-tukalski-nielubowicz', 'członek komitetu', 'pewne', 'Ten sam komitet (Miński Gubernialny 1858), ten sam powiat (piński) i to samo imię co „Матвѣй Адамовичъ Тукальскій-Нелюбовичъ” w rosyjskim zbiorze rozporządzeń (porcja 140).'),
  ('polona:2030cb90-402f-4bf4-89e9-1bb61060678e:s111', 'mateusz-tukalski-nielubowicz', 'członek orszaku', 'pewne', 'Mateusz Nielubowicz-Tukalski, prawnik i historyk, sekretarz Skarbu Litewskiego, współpracownik Naruszewicza – zgodne z Uruskim i Czeppe.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set uwagi = uwagi || ' Porcja 142: polskie potwierdzenie – Biblioteka Warszawska 1886 (t. 2, s. 215) wymienia „Mateusza Tukalskiego-Nielubowicza” jako delegata pow. pińskiego w Komitecie Gubernialnym Mińskim (11 IX 1858 – 23 V 1859), obok Aleksandra Skirmunta; jego zastępcą był Adam Statkowski.'
  where id = 'mateusz-julian-tukalski-nielubowicz';

update osoba set uwagi = uwagi || ' Porcja 142: w 1784 r. jako „prawnik i historyk” towarzyszył księciu Stanisławowi Poniatowskiemu w podróży po Niemczech (Berlin); w Bibliotece Narodowej Litwy zachował się jego list do Benedykta Morykoniego z 26 VIII 1790 (Biuletyn Polskiej Misji Historycznej nr 8, 2013, s. 111, przyp. 38).'
  where id = 'mateusz-tukalski-nielubowicz';

update pobyt set rok_do = 1859, zrodlo = zrodlo || '; Biblioteka Warszawska 1886 t. 2 s. 215'
  where osoba = 'mateusz-julian-tukalski-nielubowicz' and miejsce = 'minsk' and rok_od = 1858;

insert into pobyt (osoba, miejsce, rok_od, rok_do, rodzaj, opis, pewnosc, zrodlo) values
  ('mateusz-tukalski-nielubowicz', 'berlin', 1784, 1784, 'inne', 'w orszaku ks. Stanisława Poniatowskiego w podróży po Niemczech', 'pewne', 'Biuletyn Polskiej Misji Historycznej nr 8 (2013), s. 110–111');
