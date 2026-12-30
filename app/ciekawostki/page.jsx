import Link from 'next/link';
import { q, tablica } from '@/lib/db';
import { FiltrRodow, Znaczek } from '@/components/Klocki';
import { RODY, kolorRodu } from '@/lib/slowa';

export const dynamic = 'force-dynamic';
export const metadata = { title: 'Ciekawostki – drzewo rodziny' };

export default async function Ciekawostki({ searchParams }) {
  const sp = await searchParams;
  const rod = RODY[sp.rod] ? sp.rod : null;
  // Gałęzie ciekawostki: osoba, której dotyczy, i wszyscy z dokumentu, z którego pochodzi.
  const wszystkie = await q(`
    select c.*, o.imie, o.nazwisko, o.rod as rod_osoby,
           coalesce((select array_agg(distinct r) from dowod dw join osoba x on x.id = dw.osoba, unnest(x.rod) r
                      where dw.dokument = c.dokument), '{}') as rody_dok
      from ciekawostka c left join osoba o on o.id = c.osoba order by c.id`);
  for (const c of wszystkie) {
    c.rod_osoby = tablica(c.rod_osoby);
    c.rody = [...new Set([...c.rod_osoby, ...tablica(c.rody_dok)])];
  }
  const lista = wszystkie.filter((c) => !rod || c.rody.includes(rod));
  const KOLEJNOSC = ['Podróże', 'Śluby', 'Codzienne życie', 'Majątki i praca', 'Wojna', 'Dokumenty', 'Jak szukamy'];
  const tematy = [...new Set(lista.map((c) => c.temat))].sort((a, b) => (KOLEJNOSC.indexOf(a) + 1 || 99) - (KOLEJNOSC.indexOf(b) + 1 || 99));
  return (
    <>
      <h1>Ciekawostki</h1>
      <p className="podpowiedz">Krótkie historie z dokumentów, które znaleźliśmy. Kliknij „Skąd to wiemy”, żeby zobaczyć sam dokument.</p>
      <div className="filtry">
        <FiltrRodow wybrany={rod} adres={(k) => (k ? `/ciekawostki?rod=${k}` : '/ciekawostki')}
          liczba={(k) => (k ? wszystkie.filter((c) => c.rody.includes(k)).length : wszystkie.length)} />
      </div>
      {lista.length === 0 && <div className="karta pusto">Jeszcze nic tu nie ma. <Link href="/ciekawostki">Pokaż wszystkie</Link></div>}
      {tematy.map((t) => (
        <section key={t}>
          <h2>{t}</h2>
          <div className="dwie-kolumny">
            {lista.filter((c) => c.temat === t).map((c) => {
              const k = kolorRodu({ rod: c.rod_osoby });
              return (
                <article key={c.id} className={`karta ${k !== null ? `rod-karta r${k}` : ''}`}>
                  <h3>{c.tytul}</h3>
                  <p>{c.tresc}</p>
                  <div className="rzad">
                    <Znaczek p={c.pewnosc} />
                    {c.osoba && <Link href={`/osoba/${c.osoba}`}>{k !== null && <i className={`kropka r${k}`} aria-hidden="true" style={{ marginRight: '.35rem' }} />}{c.imie} {c.nazwisko}</Link>}
                    {c.dokument && <Link href={`/dokumenty/${c.dokument}`}>Skąd to wiemy</Link>}
                  </div>
                </article>
              );
            })}
          </div>
        </section>
      ))}
    </>
  );
}
