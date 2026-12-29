-- Kontrole spójności. Wykonywane na końcu budowy, w tej samej transakcji:
-- każdy błąd cofa całą przebudowę, a stara baza zostaje bez zmian.

do $$
declare
  bledy text := '';
  r record;
begin
  -- 1. Rodzic starszy od dziecka o 14–60 lat (matka do 55), gdy znamy oba lata.
  for r in
    select d.id dz, p.id ro, p.plec, d.ur_rok - p.ur_rok roznica
    from rodzic x join osoba d on d.id = x.dziecko join osoba p on p.id = x.rodzic
    where d.ur_rok is not null and p.ur_rok is not null
      and (d.ur_rok - p.ur_rok < 14
           or d.ur_rok - p.ur_rok > case p.plec when 'K' then 55 else 75 end)
  loop
    bledy := bledy || format(E'\n- %s: rodzic %s starszy o %s lat', r.dz, r.ro, r.roznica);
  end loop;

  -- 2. Nikt nie umiera przed urodzeniem.
  for r in select id from osoba where zg_rok < ur_rok or zg_data < ur_data loop
    bledy := bledy || format(E'\n- %s: zgon przed urodzeniem', r.id);
  end loop;

  -- 3. Dziecko nie rodzi się po śmierci matki (ani dłużej niż rok po śmierci ojca).
  for r in
    select d.id dz, p.id ro
    from rodzic x join osoba d on d.id = x.dziecko join osoba p on p.id = x.rodzic
    where d.ur_rok is not null and p.zg_rok is not null
      and d.ur_rok > p.zg_rok + case p.plec when 'K' then 0 else 1 end
  loop
    bledy := bledy || format(E'\n- %s: urodzony po śmierci rodzica %s', r.dz, r.ro);
  end loop;

  -- 4. Najwyżej jedna matka i jeden ojciec.
  for r in
    select x.dziecko, p.plec, count(*) n
    from rodzic x join osoba p on p.id = x.rodzic
    group by 1, 2 having count(*) > 1
  loop
    bledy := bledy || format(E'\n- %s: %s rodziców płci %s', r.dziecko, r.n, r.plec);
  end loop;

  -- 5. Każda osoba ma co najmniej jeden dowód (skąd ją znamy).
  for r in select id from osoba o where not exists (select 1 from dowod d where d.osoba = o.id) loop
    bledy := bledy || format(E'\n- %s: brak dowodu', r.id);
  end loop;

  -- 6. Podejrzane duplikaty: to samo imię, nazwisko i rok urodzenia.
  for r in
    select string_agg(id, ', ') ids
    from osoba where ur_rok is not null and imie <> 'N.N.'
    group by imie, coalesce(nazwisko_rodowe, nazwisko), ur_rok having count(*) > 1
  loop
    bledy := bledy || format(E'\n- możliwy duplikat: %s', r.ids);
  end loop;

  -- 7. Małżeństwo: mąż to M, żona to K (gdy znamy płeć).
  for r in
    select m.id from malzenstwo m join osoba a on a.id = m.a join osoba b on b.id = m.b
    where a.plec = 'K' or b.plec = 'M'
  loop
    bledy := bledy || format(E'\n- małżeństwo %s: odwrócone strony', r.id);
  end loop;

  if bledy <> '' then
    raise exception 'Kontrole nie przeszły:%', bledy;
  end if;
end $$;
