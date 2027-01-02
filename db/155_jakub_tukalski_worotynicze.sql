-- Porcja 155: Jakub Tukalski (1562/1577) – Worotynicze nad Muchawcem (pow. brzeski, później kobryński),
-- spór „o nierozdzielenie gruntu” z Krzywonosami-Worotynickimi; skan Opisu Wileńskiego Archiwum t. 10 s. 116.

update dokument set
  obrazy = '{/skany/ia_opis_wilenskiego_archiwum_t10_1913_s116_nr442_tukalski_1577.jpg}',
  tresc = tresc || '{"dokladnie":"позвы земскіе Лукашу Крывоносу Воротыницкому по жалобѣ на него Якуба Тукальскаго „о неразделенье кгрунту“ въ им. Вортыничахъ, урочищемъ – на Нетеши и въ Песочной; Василю Март. Воротыницкому – „о неучиненье досыть за шкоды его, Тукальского, которые дей правуючися наложилъ водле опису своего“","strona_druku":"116","strona_ksiegi":"1557"}'::jsonb,
  uwagi = uwagi || ' Porcja 155: skan s. 115–116 (nr 437–443). Sprawa dotyczy niepodzielonego gruntu w uroczyskach Nietesz i Piesoczna – Tukalski występuje jako współwłaściciel (współdziedzic) Worotynicz.'
  where klucz = 'druk:opis-vcad-10:442';

insert into dokument (klucz, rodzaj, tytul, rok, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('ia:opis-vcad-10:krzywonos-1577', 'druk',
   'Opis dokumentów Wileńskiego Centralnego Archiwum, wyp. 10 (Wilno 1913), gród brzeski 1577: inne wpisy o Łukaszu Iwanowiczu Krzywonosie-Worotynickim (nr 140, 246, 343) i indeks Worotynickich', 1577, 'Brześć Litewski', 'rosyjski',
   '{"nr_140":"9 III 1577 – pozew Łukaszowi Iw. Krzywonosowi i jego żonie Owdotii Iw. Wereszczaczance w ich majątku Worotynicze, ze skargi Szczęsnego Wereszczaki o dług 100 kop","nr_246":"2 V 1577 – ugoda Szczęsnego Wereszczaki z Łukaszem Krzywonosem Worotynickim o dług 160 kop gr. lit. zabezpieczony na majątku Worotynicze","nr_343":"4 VI 1577 – skarga Sebastiana Zadzierniewskiego na Łukasza Iw. Krzywonosa Worotynickiego o pobicie w Kobryniu","indeks":"Воротыницкій-Крывоногъ Лукашъ; Василь (s. 116); Лавринъ; Марина Вислоухова; Воротыничи, им. 71, Вортыничи 116"}',
   'https://archive.org/details/opis-dokumentov-vilenskogo-arhiva-vyp-1-10', '{}', '2027-01-02 18:20+01', 'api',
   'Druk z 1913 r. (domena publiczna), plik T10 w Internet Archive. Kontekst sporu Jakuba Tukalskiego z 18 VII 1577 (nr 442). W XVII w. (1631–32) w Worotyniczach siedzi Ławryn/Ławrenty Worotynicki, sąsiad Grzegorza Hruszewskiego.'),
  ('ia:slownik-13:worotynicze', 'opracowanie',
   'Słownik geograficzny Królestwa Polskiego t. 13 (Warszawa 1893): hasło „Worotynicze, wś i dobra, pow. kobryński”', 1893, 'Warszawa', 'polski',
   '{"tekst":"Worotynicze, wś i dobra, pow. kobryński, w 3 okr. pol., gm. Horodziec, o 20 w. od Kobrynia. … Pod Worotyniczami kanał Muchawiecki wchodzi do rz. Muchawca."}',
   'https://archive.org/details/slownik-13', '{}', '2027-01-02 18:15+01', 'api',
   'Domena publiczna. Identyfikacja miejscowości ze sporu z 1577 r. (gród brzeski) – te same Worotynicze występują w AVAK t. 18 (na granicy z Kamieniem Szlacheckim) i u Bonieckiego t. 4 s. 260 (Dernałowiczowie: Bosiacz i Worotynicze, 1656). W II RP wieś w gm. Horodec, pow. kobryński.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, 'jakub-tukalski-1562', x.r, x.p::pewnosc, x.u from dokument d join (values
  ('ia:opis-vcad-10:krzywonos-1577', 'wzmianka', 'prawdopodobne', 'Kontekst: właściciele Worotynicz w 1577 r. (Krzywonos-Worotyniccy), z którymi Tukalski dzielił grunt'),
  ('ia:slownik-13:worotynicze', 'wzmianka', 'prawdopodobne', 'Położenie Worotynicz: nad Muchawcem, ok. 20 wiorst od Kobrynia (dawny pow. brzeski)')
) as x(k, r, p, u) on d.klucz = x.k;

update osoba set uwagi = uwagi || ' Porcja 155: Worotynicze to wieś nad Muchawcem (gm. Horodec, ok. 20 w. od Kobrynia; w XVI w. pow. brzeski), w 1577 r. majątek Łukasza Iwanowicza Krzywonosa-Worotynickiego (żona Owdotia Iw. Wereszczaczanka). Jakub Tukalski pozywał go „o nierozdzielenie gruntu” w uroczyskach Nietesz i Piesoczna – był więc współwłaścicielem, zapewne przez spadek lub wiano (hipoteza: żona lub matka z Worotynickich; niepotwierdzone).'
  where id = 'jakub-tukalski-1562';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 155: położenie ustalone (Worotynicze pod Kobryniem, SGKP t. 13); pińskie księgi pisarskie bez Tukalskich (ponownie sprawdzone). Tukalski współwłaścicielem Worotynicz obok Krzywonosów-Worotynickich – szukać w Opisie wyp. 10–12 innych wpisów Worotynickich z lat 1570–1590 i w Metryce Litewskiej (działy Worotynicz); ew. małżeństwo Tukalskiego z Worotynicką.'
  where id = 79;
