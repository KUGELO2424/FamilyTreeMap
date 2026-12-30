import Link from 'next/link';
import { q } from '@/lib/db';
import { Znaczek } from '@/components/Klocki';

export const dynamic = 'force-dynamic';
export const metadata = { title: 'Ciekawostki – drzewo rodziny' };

export default async function Ciekawostki() {
  const lista = await q(`select c.*, o.imie, o.nazwisko from ciekawostka c left join osoba o on o.id = c.osoba order by c.temat, c.id`);
  const tematy = [...new Set(lista.map((c) => c.temat))];
  return (
    <>
      <h1>Ciekawostki</h1>
      <p className="podpowiedz">Krótkie historie z dokumentów. Ta zakładka dopiero się zapełnia.</p>
      {lista.length === 0 && <div className="karta pusto">Jeszcze nic tu nie ma. <Link href="/dokumenty">Zobacz dokumenty</Link></div>}
      {tematy.map((t) => (
        <section key={t}>
          <h2>{t}</h2>
          <div className="siatka">
            {lista.filter((c) => c.temat === t).map((c) => (
              <article key={c.id} className="karta">
                <h3>{c.tytul}</h3>
                <p>{c.tresc}</p>
                <div className="rzad">
                  <Znaczek p={c.pewnosc} />
                  {c.osoba && <Link href={`/osoba/${c.osoba}`}>{c.imie} {c.nazwisko}</Link>}
                  {c.dokument && <Link href={`/dokumenty/${c.dokument}`}>Skąd to wiemy</Link>}
                </div>
              </article>
            ))}
          </div>
        </section>
      ))}
    </>
  );
}
