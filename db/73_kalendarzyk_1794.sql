-- Porcja 73 (30.12.2026): Kalendarzyk polityczny na rok 1794 (Polona, domena publiczna) – ostatni rocznik ze spisem urzędników Rzeczypospolitej.
-- Rocznik na 1796 (Polona 90920820, 136 skanów) to już tylko teksty popularne, bez spisów; rocznika na 1795 w Polonie brak.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:kalendarzyk-polityczny:1794', 'druk',
   'Kalendarzyk polityczny na rok 1794 – Mateusz Tukalski Nielubowicz sekretarzem Komisji Skarbowej W. Ks. Lit. (po sejmie grodzieńskim)',
   1794, null, null, 'Warszawa', 'polski',
   '{"polona":"b5e25450-1641-4bda-b0b5-8f44e22bc46d","skan_idx":282,"naglowek_skan_idx":281,
     "wpis":"Sekretarz Komm. Mat: Tukalski Nielubowicz.",
     "kontekst":"Kommissya Skarbowa W. X. Lit. w składzie z sejmu grodzieńskiego 1793: komisarze z senatu Mich. Kossakowski wda witebski, Ant. Suchodolski kasztelan smoleński; skarbny W. X. Lit. Jan Suchodolski"}',
   'https://polona.pl/item-view/b5e25450-1641-4bda-b0b5-8f44e22bc46d',
   array['polona_kal1794_b5e25450_sekretarz.jpg'],
   '2026-12-30 18:47+01', 'browser',
   'Strona sprawdzona na skanie. Sejm grodzieński wymienił komisarzy, ale Mateusz pozostał sekretarzem. Kalendarzyk drukowano pod koniec 1793 r.; o jego losach w czasie insurekcji 1794 i po III rozbiorze kalendarzyki już nic nie mówią.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, 'mateusz-tukalski-nielubowicz', 'wzmianka', 'pewne'::pewnosc,
  'Ten sam wpis „Sekretarz Komm. Mat: Tukalski Nielubowicz” co w rocznikach 1791–1793, w tym samym dziale Komisji Skarbowej W. Ks. Lit.'
from dokument d where d.klucz = 'polona:kalendarzyk-polityczny:1794';

update ciekawostka set tresc = replace(tresc, 'W kalendarzykach na lata 1791, 1792 i 1793 jest już sekretarzem',
  'W kalendarzykach na lata 1791–1794 – także po sejmie grodzieńskim, który wymienił komisarzy – jest sekretarzem')
where tytul = 'Od celnika na Niemnie do sekretarza skarbu';
