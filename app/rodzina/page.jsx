import { rodzina } from '@/lib/db';
import { Kafelek } from '@/components/Klocki';
import { RODY } from '@/lib/slowa';

export const dynamic = 'force-dynamic';
export const metadata = { title: 'Cała rodzina – drzewo rodziny' };

export default async function CalaRodzina() {
  const r = await rodzina();
  const osoby = [...r.osoby.values()].sort((a, b) => (a.ur_rok ?? 9999) - (b.ur_rok ?? 9999));
  const grupy = [...Object.entries(RODY).map(([k, v]) => [v.nazwa, osoby.filter((o) => o.rod[0] === k)]),
    ['Bez przypisanego rodu', osoby.filter((o) => !o.rod.length)]].filter(([, l]) => l.length);
  return (
    <>
      <h1>Cała rodzina</h1>
      <p className="podpowiedz">
        Wszyscy, których znamy: {osoby.length} osób. Plansza do przesuwania i powiększania jest w przygotowaniu, na razie lista według rodów, od najstarszych.
      </p>
      {grupy.map(([nazwa, lista], i) => (
        <details key={nazwa} className="karta" open={i === 0} style={{ marginTop: '1rem' }}>
          <summary>{nazwa} ({lista.length})</summary>
          <div className="siatka">{lista.map((o) => <Kafelek key={o.id} o={o} />)}</div>
        </details>
      ))}
    </>
  );
}
