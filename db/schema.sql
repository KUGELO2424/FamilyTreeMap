-- Schemat bazy drzewa rodziny.
-- Źródłem prawdy są pliki db/NN_*.sql; bazę odbudowuje `npm run db:build`.

create type pewnosc as enum ('pewne','prawdopodobne','niepewne','rodzina','legenda');

-- Ród = linia jednego z czworga dziadków; każdy ród ma swój kolor na stronie.
-- Nowotarscy: rodzina Jacka Nowotarskiego, drugiego męża Moniki (nie przodkowie Grzegorza).
create type rod as enum ('kucharski','sikora','szlezyngier','tukalski','nowotarski');

create table miejsce (
  id text primary key,
  nazwa text not null,
  rodzaj text,                    -- miasto, wieś, parafia...
  gmina text,
  powiat text,
  wojewodztwo text,
  kraj text not null default 'Polska',
  parafia text,                   -- parafia, do której należało w interesującym nas czasie
  lat numeric(8,5),
  lon numeric(8,5),
  polozenie_zrodlo text,          -- skąd wiemy, gdzie leży (np. Nominatim, szacunek)
  uwagi text
);

-- Parafie i okręgi metrykalne: gdzie są księgi, za jakie lata, co jest w indeksach.
create table parafia (
  id text primary key,            -- np. wierzbica-rk, radom-ewang
  nazwa text not null,
  wyznanie text not null,
  miejscowosc text not null,
  od_roku int,
  macierzysta text references parafia,
  archiwum text,
  zespol text,                    -- np. 58/170/0 (AP Radom)
  zespol_url text,
  akta_lata text,
  skany_online boolean,
  geneteka jsonb,                 -- {"U": "lata", "M": "lata", "Z": "lata"}
  pewnosc pewnosc not null,
  uwagi text,
  sprawdzono date not null
);

create table osoba (
  id text primary key,
  imie text not null,             -- 'N.N.' gdy nie znamy imienia
  nazwisko text,
  nazwisko_rodowe text,
  plec char(1) check (plec in ('K','M')),
  ur_data date,
  ur_rok int,
  ur_okolo boolean not null default false,
  ur_miejsce text references miejsce,
  ur_miejsce_pewne boolean not null default true,
  zg_data date,
  zg_rok int,
  zg_okolo boolean not null default false,
  zg_miejsce text references miejsce,
  zyje boolean not null default false,
  rod rod[] not null default '{}', -- osoby z linii ojca i matki należą do kilku rodów
  pewnosc pewnosc not null,
  uwagi text,
  check (ur_data is null or ur_rok = extract(year from ur_data)),
  check (zg_data is null or zg_rok = extract(year from zg_data)),
  check (not (zyje and (zg_rok is not null or zg_data is not null)))
);

create table rodzic (
  dziecko text not null references osoba on delete cascade,
  rodzic text not null references osoba on delete cascade,
  pewnosc pewnosc not null,
  uzasadnienie text,
  primary key (dziecko, rodzic),
  check (dziecko <> rodzic)
);

create table malzenstwo (
  id serial primary key,
  a text not null references osoba on delete cascade,  -- mąż
  b text not null references osoba on delete cascade,  -- żona
  data date,
  rok int,
  miejsce text references miejsce,
  kolejnosc_b int,                -- które to małżeństwo żony (1, 2...), gdy wiemy
  pewnosc pewnosc not null,
  uwagi text,
  unique (a, b),
  check (a <> b)
);

-- Gdzie ktoś był poza urodzeniem, ślubem i śmiercią: mieszkał, pracował, uczył się, służył, siedział.
-- Z tego korzystają mapy „Gdzie żyli” i „Wędrówki”.
create table pobyt (
  id serial primary key,
  osoba text not null references osoba on delete cascade,
  miejsce text not null references miejsce,
  rok_od int,
  rok_do int,
  rodzaj text not null check (rodzaj in ('mieszkanie','praca','nauka','sluzba','wiezienie','pochowek','inne')),
  opis text,                      -- krótko, do pokazania: „nauczyciel szkoły ludowej”
  pewnosc pewnosc not null,
  zrodlo text,                    -- skąd wiemy (dokument, porcja)
  check (rok_do is null or rok_od is null or rok_do >= rok_od)
);

create table dokument (
  id serial primary key,
  klucz text unique not null,     -- np. skan:wierzbica:1925:U:123, rodzina:drzewo.txt:2026-12-29
  rodzaj text not null,           -- akt urodzenia, akt ślubu, akt zgonu, indeks, relacja rodzinna, nagrobek...
  tytul text not null,
  rok int,
  nr_aktu text,
  parafia text,
  miejscowosc text,
  jezyk text,                     -- polski, łacina, rosyjski, niemiecki
  tresc jsonb not null default '{}',
  tlumaczenie text,
  url text,
  obrazy text[] not null default '{}',
  pobrano timestamptz,
  tryb_pozyskania text check (tryb_pozyskania in ('browser','api','manual','rodzina')),
  uwagi text
);

create table dowod (
  dokument int not null references dokument on delete cascade,
  osoba text not null references osoba on delete cascade,
  rola text not null,             -- dziecko, ojciec, matka, pan młody, świadek, zmarły, wymieniony...
  pewnosc pewnosc not null,
  uzasadnienie text not null,
  primary key (dokument, osoba, rola)
);

create table pytanie (
  id serial primary key,
  osoba text references osoba on delete set null,
  tresc text not null,
  jak_sprawdzic text,
  priorytet int not null default 2 check (priorytet between 1 and 3), -- 1 = najważniejsze
  status text not null default 'otwarte'
    check (status in ('otwarte','rozwiazane','odrzucone')),
  wynik text
);

create table ciekawostka (
  id serial primary key,
  osoba text references osoba on delete set null,
  temat text not null,            -- grupowanie na stronie „Ciekawostki”
  tytul text not null,
  tresc text not null,
  dokument int references dokument on delete set null,
  pewnosc pewnosc not null
);

-- Wygodny widok: osoba z rodzicami i liczbą dowodów.
create view osoba_widok as
select o.*,
       (select array_agg(r.rodzic order by p.plec desc) from rodzic r join osoba p on p.id = r.rodzic
         where r.dziecko = o.id) as rodzice,
       (select count(*) from dowod d where d.osoba = o.id) as dowody
from osoba o;
