-- Porcja 90: położenie miejsc na mapie (po wszystkich porcjach, które dodają miejsca).
-- WYGENEROWANE przez badania/nominatim.mjs z badania/nominatim/*.json — nie edytuj ręcznie.

update miejsce m set lat = v.lat, lon = v.lon, polozenie_zrodlo = v.zrodlo,
                     gmina = coalesce(m.gmina, v.gmina)
from (values
  ('boruty', 51.80304, 20.83722, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/6634797', 'gmina Belsk Duży'),
  ('lewiczyn', 51.80127, 20.86047, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/6634814', 'gmina Belsk Duży'),
  ('kociszew', 51.85545, 20.92725, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/6630213', 'gmina Grójec'),
  ('bierwce', 51.56622, 21.15932, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/3380546', 'gmina Jedlińsk'),
  ('kowalkow', 51.23756, 21.39949, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/3639467', 'gmina Kazanów'),
  ('mlodynie', 51.53591, 20.87977, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-30: relation/3581395 (Młodynie Górne)', 'gmina Radzanów'),
  ('bukowno', 51.54356, 20.84158, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-30: relation/3581402', 'gmina Radzanów'),
  ('wierzchowiny', 51.57755, 21.18695, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-30: relation/3380551', 'gmina Jedlińsk'),
  ('tymienica', 51.26909, 21.68187, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-30: node/14211669500 (Tymienica, Tymienica Stara)', 'gmina Chotcza'),
  ('kaptur', 51.41234, 21.13640, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-30: relation/2427812 (Kaptur, Radom)', null),
  ('radom-firlej', 51.45316, 21.15599, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-30: way/189611024 (Cmentarz Komunalny "Firlej" w Radomiu)', null),
  ('radom-limanowskiego', 51.39348, 21.13243, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-30: przystanki „Limanowskiego / Cmentarz” 07 i 08 (przybliżenie)', null),
  ('glinice', 51.38763, 21.17450, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-30: relation/2376078 (Glinice, Radom)', null),
  ('cerekiew', 51.40672, 21.05491, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-30: relation/3387101', 'gmina Zakrzew'),
  ('radom', 51.41673, 21.16074, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/1668045', null),
  ('kozienice', 51.58497, 21.54988, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/2649921', 'gmina Kozienice'),
  ('wierzbica', 51.24929, 21.07925, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/3425064', 'gmina Wierzbica'),
  ('garbatka', 51.49335, 21.63185, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/3200392', 'gmina Garbatka-Letnisko'),
  ('wroclaw', 51.10898, 17.03267, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/451516', null),
  ('koszalin', 54.19092, 16.17707, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/2106899', null),
  ('szczepanowka', 51.25528, 21.09182, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: node/2415891607', 'gmina Wierzbica'),
  ('polany', 51.22804, 21.11405, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/3424996', 'gmina Wierzbica'),
  ('regimin', 52.94148, 20.55454, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/16350663', 'gmina Regimin'),
  ('niechodzin', 52.85193, 20.58277, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: node/31603027', 'gmina Ciechanów'),
  ('ujazdowek', 52.85766, 20.52979, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: node/1873972497', 'gmina Ciechanów'),
  ('oblas', 51.45349, 20.91479, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/3426219', 'gmina Przytyk'),
  ('mutwica', 51.84482, 25.99777, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: node/337504473', null),
  ('pinsk', 52.11139, 26.10253, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/1749248', null),
  ('nienkowicze', 51.87607, 26.07845, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: node/337504176', null),
  ('lukow', 51.92517, 22.37278, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/3101313', null),
  ('warszawa', 52.23337, 21.07115, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/2907540', null),
  ('petersburg', 59.96067, 30.15866, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/337422', null),
  ('lubieszow', 51.76328, 25.50483, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/3303332', null),
  ('pruzany', 52.55819, 24.45671, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/6722278', null),
  ('klice', 52.96051, 20.51227, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/16411046', 'gmina Regimin'),
  ('rytwiany', 50.52887, 21.20582, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/6522405', 'gmina Rytwiany'),
  ('tursko-wielkie', 50.46847, 21.39161, 'Nominatim (© OpenStreetMap, ODbL), 2026-12-29: relation/6523055', 'gmina Osiek')
) v(id, lat, lon, zrodlo, gmina)
where m.id = v.id;

do $$ begin
  if exists (select 1 from miejsce where lat is null) then
    raise exception 'plik 90: są miejsca bez położenia: %',
      (select string_agg(id, ', ') from miejsce where lat is null);
  end if;
end $$;
