import Link from 'next/link';
import { q, tablica } from '@/lib/db';
import { FiltrRodow } from '@/components/Klocki';
import { RODY, pelneImie } from '@/lib/slowa';
import Mapa from '@/components/Mapa';

export const dynamic = 'force-dynamic';
export const metadata = { title: 'Gdzie żyli – drzewo rodziny' };

const CO = { ur: 'urodzenie', zg: 'śmierć', slub: 'ślub' };
const lata = (od, d) => (od && d && d !== od ? `${od}–${d}` : od ?? (d ? `do ${d}` : null));

export default async function GdzieZyli({ searchParams }) {
  const sp = await searchParams;
  const rod = RODY[sp.rod] ? sp.rod : null;

  // Każde zdarzenie z miejscem: urodzenie, śmierć, ślub, a do tego pobyty (praca, mieszkanie, nauka…).
  const [miejsca, zdarzenia] = await Promise.all([
    q(`select id, nazwa, rodzaj, gmina, powiat, kraj, lat, lon from miejsce where lat is not null`),
    q(`select o.ur_miejsce as miejsce, 'ur' as co, o.id, o.imie, o.nazwisko, o.nazwisko_rodowe, o.rod, o.ur_rok as rok, null::int as rok_do, null as opis from osoba o where o.ur_miejsce is not null
       union all
       select o.zg_miejsce, 'zg', o.id, o.imie, o.nazwisko, o.nazwisko_rodowe, o.rod, o.zg_rok, null, null from osoba o where o.zg_miejsce is not null
       union all
       select m.miejsce, 'slub', o.id, o.imie, o.nazwisko, o.nazwisko_rodowe, o.rod, m.rok, null, null
         from malzenstwo m join osoba o on o.id in (m.a, m.b) where m.miejsce is not null
       union all
       select p.miejsce, 'pobyt', o.id, o.imie, o.nazwisko, o.nazwisko_rodowe, o.rod, p.rok_od, p.rok_do, coalesce(p.opis, p.rodzaj)
         from pobyt p join osoba o on o.id = p.osoba`),
  ]);

  const punkty = miejsca.map((m) => {
    const tu = zdarzenia.filter((z) => z.miejsce === m.id).map((z) => ({ ...z, rod: tablica(z.rod) }));
    const liczba = {};
    for (const z of tu) for (const r of z.rod) if (RODY[r]) liczba[r] = (liczba[r] ?? 0) + 1;
    const rody = Object.keys(liczba).sort((a, b) => liczba[b] - liczba[a]);
    // Jedna osoba może być w miejscu kilka razy (urodzenie i ślub) – łączymy.
    const osoby = new Map();
    for (const z of tu) {
      const o = osoby.get(z.id) ?? { id: z.id, imie: pelneImie(z), co: [] };
      const kiedy = lata(z.rok, z.rok_do);
      const co = z.co === 'pobyt' ? z.opis : CO[z.co];
      // Opis pobytu czasem już ma rok („od ok. 1909”) – wtedy nie powtarzamy.
      o.co.push(kiedy && !(z.co === 'pobyt' && co?.includes(String(z.rok ?? z.rok_do))) ? `${co} ${kiedy}` : co);
      osoby.set(z.id, o);
    }
    return {
      id: m.id, nazwa: m.nazwa, lat: Number(m.lat), lon: Number(m.lon),
      gdzie: [m.gmina && `gm. ${m.gmina}`, m.powiat && `pow. ${m.powiat}`, m.kraj && m.kraj !== 'Polska' && m.kraj].filter(Boolean).join(', '),
      rody, kolor: rody.length ? RODY[rody[0]].nr : null,
      osoby: [...osoby.values()],
    };
  });

  const widoczne = punkty.filter((p) => !rod || p.rody.includes(rod)).map((p) => (rod ? { ...p, kolor: RODY[rod].nr } : p));
  const ileRodu = (r) => punkty.filter((p) => p.rody.includes(r)).length;

  return (
    <>
      <h1>Gdzie żyli</h1>
      <p className="podpowiedz">Każda kropka to miejsce, gdzie ktoś z rodziny się urodził, wziął ślub, zmarł, mieszkał, pracował albo się uczył. Kliknij kropkę, żeby zobaczyć kto.</p>

      <div className="filtry">
        <FiltrRodow wybrany={rod} adres={(k) => (k ? `/mapa?rod=${k}` : '/mapa')} liczba={(k) => (k ? ileRodu(k) : punkty.length)} wszystkie="Cała rodzina" />
      </div>

      {widoczne.length === 0 ? (
        <div className="karta pusto">Nic takiego nie mamy. <Link href="/mapa">Pokaż wszystko</Link></div>
      ) : (
        <>
          <Mapa punkty={widoczne} />
          <p className="podpowiedz">Kolor kropki to ród, który ma tam najwięcej zdarzeń. Szara kropka: miejsce bez przypisanego rodu. Większa kropka: więcej osób.</p>

          <details className="karta" style={{ marginTop: '1rem' }}>
            <summary>Te same miejsca jako lista ({widoczne.length})</summary>
            <div className="tabela">
              <table>
                <thead><tr><th>Miejsce</th><th>Kto i co</th></tr></thead>
                <tbody>
                  {[...widoczne].sort((a, b) => b.osoby.length - a.osoby.length || a.nazwa.localeCompare(b.nazwa, 'pl')).map((p) => (
                    <tr key={p.id}>
                      <td><b>{p.nazwa}</b><br /><small>{p.gdzie}</small></td>
                      <td>
                        {p.osoby.length === 0 ? '–' : p.osoby.map((o, i) => (
                          <span key={o.id}>{i > 0 && ', '}<Link href={`/osoba/${o.id}`}>{o.imie}</Link> ({o.co.join(', ')})</span>
                        ))}
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </details>
        </>
      )}
    </>
  );
}
