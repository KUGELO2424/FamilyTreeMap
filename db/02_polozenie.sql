-- Porcja 02: położenie miejsc na mapie.
-- WYGENEROWANE przez badania/nominatim.mjs z badania/nominatim/*.json — nie edytuj ręcznie.

update miejsce m set lat = v.lat, lon = v.lon, polozenie_zrodlo = v.zrodlo,
                     gmina = coalesce(m.gmina, v.gmina)
from (values
  ('radom', 51.41673, 21.16074, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/1668045', null),
  ('kozienice', 51.58497, 21.54988, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/2649921', 'gmina Kozienice'),
  ('wierzbica', 51.24929, 21.07925, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/3425064', 'gmina Wierzbica'),
  ('garbatka', 51.49335, 21.63185, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/3200392', 'gmina Garbatka-Letnisko'),
  ('wroclaw', 51.10898, 17.03267, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/451516', null),
  ('koszalin', 54.19092, 16.17707, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/2106899', null)
) v(id, lat, lon, zrodlo, gmina)
where m.id = v.id;

do $$ begin
  if exists (select 1 from miejsce where lat is null) then
    raise exception 'plik 02: są miejsca bez położenia: %',
      (select string_agg(id, ', ') from miejsce where lat is null);
  end if;
end $$;
