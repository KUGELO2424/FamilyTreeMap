import Link from 'next/link';
import { q } from '@/lib/db';

export const dynamic = 'force-dynamic';
export const metadata = { title: 'Zagadki – drzewo rodziny' };

const WAGA = { 1: 'Najważniejsze', 2: 'Ważne', 3: 'Kiedyś' };

export default async function Zagadki() {
  const pytania = await q(`select p.*, o.imie, o.nazwisko from pytanie p left join osoba o on o.id = p.osoba
                            where p.status = 'otwarte' order by p.priorytet, p.id`);
  return (
    <>
      <h1>Zagadki</h1>
      <p className="podpowiedz">Czego jeszcze nie wiemy i jak to sprawdzić. Jeśli coś pamiętasz, to może być odpowiedź.</p>
      {[1, 2, 3].map((w, i) => {
        const lista = pytania.filter((p) => p.priorytet === w);
        if (!lista.length) return null;
        return (
          <details key={w} className="karta" open={i === 0} style={{ marginTop: '1rem' }}>
            <summary>{WAGA[w]} ({lista.length})</summary>
            <div>
              <ul className="lista">
                {lista.map((p) => (
                  <li key={p.id} style={{ borderTop: '2px solid var(--linia)', paddingTop: '.6rem' }}>
                    <b>{p.tresc}</b>
                    {p.osoba && <div className="drobny">O kim: <Link href={`/osoba/${p.osoba}`}>{p.imie} {p.nazwisko}</Link></div>}
                    {p.jak_sprawdzic && <details className="notatki"><summary>Jak to sprawdzić</summary><p>{p.jak_sprawdzic}</p></details>}
                  </li>
                ))}
              </ul>
            </div>
          </details>
        );
      })}
    </>
  );
}
