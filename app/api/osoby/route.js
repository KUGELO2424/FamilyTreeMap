import { q, tablica } from '@/lib/db';

// Krótka lista wszystkich osób dla szukajki w nagłówku (ok. 150 wierszy, kilka KB).
export async function GET() {
  const osoby = await q(`select id, imie, nazwisko, nazwisko_rodowe, ur_rok, ur_okolo, zg_rok, zg_okolo, zyje, rod, pewnosc
                           from osoba order by nazwisko nulls last, imie`);
  for (const o of osoby) o.rod = tablica(o.rod);
  return Response.json(osoby, { headers: { 'Cache-Control': 'private, max-age=60' } });
}
