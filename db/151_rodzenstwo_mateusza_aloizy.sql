-- Porcja 151 (2.01.2027): pytanie 82 (Aloizy) i uzupełnienie do 93 – ponowna lektura Czeppe (PH 2024/25, s. 304–306).
-- 1) Spis mieszkańców Nienkowicz i Mutwicy 1795 (RGIA f. 1343-30-3274, s. 8 n., za Czeppe przyp. 95): przy Mateuszu
--    siedmioro dzieci – Marianna, Anna, Joanna, Antonina oraz synowie Julian, Adam, Benedykt. Wywód miński 1832: Adam
--    „w imieniu swoim i braci”. Aloizego wśród synów Mateusza nie ma (mógłby urodzić się najwyżej 1795–1797).
-- 2) Mateusz miał braci: Seweryna Stanisława (chrz. 12 II 1752 Pińsk) i Tomasza Jana Ignacego (ur. 13 II 1755) –
--    ich synowie są naturalnymi kandydatami na ojców Aloizego (regent miński 1823–1829, ur. ok. 1790–1800).
--    Dodaję rodzeństwo Mateusza za Czeppe (metryki Pińska w NGAB; część za bazą Płotnickiego).
-- 3) Pytanie 93: Czeppe (s. 305–306, przyp. 100) podaje tradycję, że Benedykt „w roku 1798 przywiózł ojcowskie papiery
--    Tadeuszowi Czackiemu”, ale wg kwerendy z RGIA Benedykt ur. ok. 1793 – i sama pyta: „Może więc jednak kto inny
--    przywiózł Czackiemu materiały po Mateuszu?” Starszy był Julian (ur. ok. 1777–1781, od 1797 deputat wywodowy).

insert into osoba (id, imie, nazwisko, plec, ur_data, ur_rok, ur_miejsce, zg_data, zg_rok, zg_miejsce, rod, pewnosc, uwagi) values
  ('zuzanna-tukalska-nielubowicz-1746', 'Zuzanna', 'Tukalska-Nielubowicz', 'K', '1746-08-11', 1746, 'pinsk', null, null, null, '{tukalski}', 'prawdopodobne',
   'Siostra Mateusza, córka Antoniego i Joanny z Rychterskich; chrzest 11 VIII 1746 (Pińsk) – za Czeppe s. 304.'),
  ('anna-brygida-tukalska-nielubowicz', 'Anna Brygida', 'Tukalska-Nielubowicz', 'K', '1748-01-07', 1748, 'pinsk', '1762-08-11', 1762, 'pinsk', '{tukalski}', 'prawdopodobne',
   'Siostra Mateusza; chrzest 7 I 1748, zm. 11 VIII 1762, pochowana 14 VIII w Pińsku przy klasztorze franciszkanów (Czeppe s. 304).'),
  ('gertruda-jozefa-tukalska-nielubowicz', 'Gertruda Józefa', 'Rymóntt', 'K', '1749-03-18', 1749, 'pinsk', '1836-02-25', 1836, 'wiesznia', '{tukalski}', 'prawdopodobne',
   'Z d. Tukalska-Nielubowicz, siostra Mateusza; chrzest 18 III 1749, ∞ 25 II 1770 Samuel Rymóntt (1702?–1800); zm. 25 II 1836 w Wesznej, tam pochowana 27 II (Czeppe s. 304).'),
  ('marianna-fewronia-tukalska-nielubowicz', 'Marianna Fewronia', 'Tukalska-Nielubowicz', 'K', '1750-06-25', 1750, 'pinsk', null, null, null, '{tukalski}', 'prawdopodobne',
   'Siostra Mateusza; chrzest 25 VI 1750 (Pińsk, NGAB f. 592 op. 2 nr 15 s. 57v) – Czeppe s. 304.'),
  ('seweryn-stanislaw-tukalski-nielubowicz', 'Seweryn Stanisław', 'Tukalski-Nielubowicz', 'M', '1752-02-12', 1752, 'pinsk', null, null, null, '{tukalski}', 'prawdopodobne',
   'Brat Mateusza; chrzest 12 II 1752 w Pińsku (NGAB f. 592 op. 3 nr 24 s. 3) – Czeppe s. 304. Dalsze losy nieznane; możliwy ojciec Aloizego (pytanie 82).'),
  ('tomasz-tukalski-nielubowicz-1755', 'Tomasz Jan Ignacy', 'Tukalski-Nielubowicz', 'M', '1755-02-13', 1755, null, null, null, null, '{tukalski}', 'prawdopodobne',
   'Brat Mateusza; ur. 13 II 1755 (baza Płotnickiego, za Czeppe s. 304). Dalsze losy nieznane; możliwy ojciec Aloizego (pytanie 82).');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie)
select x.d, p.r, 'prawdopodobne'::pewnosc, 'Czeppe 2024/25, s. 304: rodzeństwo Mateusza, dzieci Antoniego i Joanny z Rychterskich'
from (values ('zuzanna-tukalska-nielubowicz-1746'),('anna-brygida-tukalska-nielubowicz'),('gertruda-jozefa-tukalska-nielubowicz'),
             ('marianna-fewronia-tukalska-nielubowicz'),('seweryn-stanislaw-tukalski-nielubowicz'),('tomasz-tukalski-nielubowicz-1755')) as x(d)
cross join (values ('antoni-tukalski-nielubowicz'),('joanna-rychterska')) as p(r);

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.o, 'wymieniony', 'prawdopodobne'::pewnosc, 'Rodzeństwo Mateusza wg metryk Pińska (Czeppe s. 304, przyp. 83–91)'
from dokument d cross join (values ('zuzanna-tukalska-nielubowicz-1746'),('anna-brygida-tukalska-nielubowicz'),('gertruda-jozefa-tukalska-nielubowicz'),
             ('marianna-fewronia-tukalska-nielubowicz'),('seweryn-stanislaw-tukalski-nielubowicz'),('tomasz-tukalski-nielubowicz-1755')) as x(o)
where d.klucz = 'rcin:263024:czeppe';

update osoba set uwagi = uwagi || ' Porcja 151: w spisie Nienkowicz i Mutwicy 1795 (RGIA, za Czeppe) synami Mateusza są tylko Julian, Adam i Benedykt; w wywodzie mińskim 1832 Adam występuje „w imieniu swoim i braci”. Aloizy był więc raczej bratankiem Mateusza – synem Seweryna Stanisława (1752) albo Tomasza Jana Ignacego (1755) – hipoteza.'
  where id = 'aloizy-tukalski-nielubowicz';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 151: spis 1795 (RGIA f. 1343-30-3274 s. 8) – synowie Mateusza tylko Julian, Adam, Benedykt; Aloizy nie jest jego synem. Kandydaci na ojca: bracia Mateusza Seweryn Stanisław (1752) i Tomasz Jan Ignacy (1755) – dodani. Sprawdzić RGIA f. 1343 op. 30 d. 3274 (cała teczka wywodowa, może obejmuje linie braci) i wywód miński 1832 (NIAB).'
  where id = 82;

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 151: Czeppe s. 305–306 – tradycja: Benedykt przywiózł papiery ojca Czackiemu w 1798 r.; ale wg RGIA Benedykt ur. ok. 1793 (5 lat w 1798), więc Czeppe sama wątpi. Bardziej prawdopodobny Julian (najstarszy, ur. ok. 1777–1781, od 1797 deputat wywodowy) – wniosek z chronologii, nie z dokumentu.'
  where id = 93;
