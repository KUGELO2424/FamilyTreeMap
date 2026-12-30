import Link from 'next/link';
import { q } from '@/lib/db';

export const dynamic = 'force-dynamic';
export const metadata = { title: 'Gdzie żyli – drzewo rodziny' };

export default async function GdzieZyli() {
  const miejsca = await q(`
    select m.id, m.nazwa, m.rodzaj, m.gmina, m.powiat, m.kraj, m.lat, m.lon,
           count(distinct o.id)::int as osob
      from miejsce m
      left join osoba o on o.ur_miejsce = m.id or o.zg_miejsce = m.id
     group by m.id order by osob desc, m.nazwa`);
  return (
    <>
      <h1>Gdzie żyli</h1>
      <p className="podpowiedz">Mapa jest w przygotowaniu. Na razie lista miejsc, w których rodzina się rodziła i umierała. Kliknij nazwę, żeby zobaczyć je na mapie OpenStreetMap.</p>
      <div className="karta tabela">
        <table>
          <thead><tr><th>Miejsce</th><th>Gdzie leży</th><th>Ile osób</th></tr></thead>
          <tbody>
            {miejsca.map((m) => (
              <tr key={m.id}>
                <td>{m.lat ? <a href={`https://www.openstreetmap.org/?mlat=${m.lat}&mlon=${m.lon}#map=12/${m.lat}/${m.lon}`} target="_blank" rel="noreferrer">{m.nazwa}</a> : m.nazwa}</td>
                <td>{[m.gmina && `gm. ${m.gmina}`, m.powiat && `pow. ${m.powiat}`, m.kraj !== 'Polska' && m.kraj].filter(Boolean).join(', ')}</td>
                <td>{m.osob || '–'}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
      <p className="podpowiedz"><Link href="/">Wróć do drzewa</Link></p>
    </>
  );
}
