import Link from 'next/link';
import { q, tablica } from '@/lib/db';
import { FiltrRodow } from '@/components/Klocki';
import { RODY, kolorRodu } from '@/lib/slowa';

export const dynamic = 'force-dynamic';
export const metadata = { title: 'Zagadki – drzewo rodziny' };

const WAGA = { 1: 'Najważniejsze', 2: 'Ważne', 3: 'Kiedyś' };

export default async function Zagadki({ searchParams }) {
  const sp = await searchParams;
  const rod = RODY[sp.rod] ? sp.rod : null;
  const wszystkie = await q(`select p.*, o.imie, o.nazwisko, o.rod from pytanie p left join osoba o on o.id = p.osoba
                              where p.status = 'otwarte' order by p.priorytet, p.id`);
  for (const p of wszystkie) p.rod = tablica(p.rod);
  const pytania = wszystkie.filter((p) => !rod || p.rod.includes(rod));
  return (
    <>
      <h1>Zagadki</h1>
      <p className="podpowiedz">Czego jeszcze nie wiemy i jak to sprawdzić. Jeśli coś pamiętasz, to może być odpowiedź.</p>
      <div className="filtry">
        <FiltrRodow wybrany={rod} adres={(k) => (k ? `/zagadki?rod=${k}` : '/zagadki')}
          liczba={(k) => (k ? wszystkie.filter((p) => p.rod.includes(k)).length : wszystkie.length)} />
      </div>
      {pytania.length === 0 && <div className="karta pusto">W tej gałęzi nie ma otwartych zagadek. <Link href="/zagadki">Pokaż wszystkie</Link></div>}
      {[1, 2, 3].map((w) => {
        const lista = pytania.filter((p) => p.priorytet === w);
        if (!lista.length) return null;
        const pierwsza = [1, 2, 3].find((x) => pytania.some((p) => p.priorytet === x)) === w;
        return (
          <details key={w} className="karta" open={pierwsza || !!rod} style={{ marginTop: '1rem' }}>
            <summary>{WAGA[w]} ({lista.length})</summary>
            <div>
              <ul className="lista">
                {lista.map((p) => {
                  const k = kolorRodu(p);
                  return (
                    <li key={p.id} className={k !== null ? `zagadka r${k}` : 'zagadka'}>
                      <b>{p.tresc}</b>
                      {p.osoba && <div className="drobny">O kim: {k !== null && <i className={`kropka r${k}`} aria-hidden="true" style={{ marginRight: '.35rem' }} />}<Link href={`/osoba/${p.osoba}`}>{p.imie} {p.nazwisko}</Link></div>}
                      {p.jak_sprawdzic && <details className="notatki"><summary>Jak to sprawdzić</summary><p>{p.jak_sprawdzic}</p></details>}
                    </li>
                  );
                })}
              </ul>
            </div>
          </details>
        );
      })}
    </>
  );
}
