import { rodzina, KORZEN } from '@/lib/db';
import { rozloz, tylkoRod, W, H } from '@/lib/plansza';
import { RODY } from '@/lib/slowa';
import { FiltrRodow } from '@/components/Klocki';
import Plansza from '@/components/Plansza';

export const dynamic = 'force-dynamic';
export const metadata = { title: 'Cała rodzina – drzewo rodziny' };

const POLA = ['id', 'imie', 'nazwisko', 'nazwisko_rodowe', 'ur_rok', 'ur_okolo', 'zg_rok', 'zg_okolo', 'zyje', 'rod', 'pewnosc'];

export default async function CalaRodzina({ searchParams }) {
  const sp = await searchParams;
  const rod = RODY[sp.rod] ? sp.rod : null;
  const pelna = await rodzina();
  const r = rod ? tylkoRod(pelna, rod) : pelna;
  const uklad = rozloz(r, KORZEN, { pasy: !rod });
  const osoby = uklad.pola.map((p) => {
    const o = r.osoby.get(p.id);
    return { ...Object.fromEntries(POLA.map((k) => [k, o[k]])), x: p.x, y: p.y };
  });
  // Start: wybrana osoba, a gdy jej nie ma na planszy – najmłodszy z widocznych.
  const najmlodszy = osoby.reduce((a, b) => ((b.ur_rok ?? 0) > (a?.ur_rok ?? 0) ? b : a), null)?.id;
  const start = r.osoby.has(sp.kto) ? sp.kto : r.osoby.has(KORZEN) ? KORZEN : najmlodszy;
  const ile = (k) => [...pelna.osoby.values()].filter((o) => o.rod.includes(k)).length;
  return (
    <>
      <h1>Cała rodzina</h1>
      <p className="podpowiedz">
        Wszyscy, których znamy ({osoby.length} osób), na jednej planszy. Najstarsi u góry, każda gałąź w swoim pasie i w swoim kolorze. Przeciągnij planszę, żeby ją przesunąć, albo wpisz imię, żeby kogoś znaleźć.
      </p>
      <div className="filtry">
        <FiltrRodow wybrany={rod} adres={(k) => (k ? `/rodzina?rod=${k}` : '/rodzina')} liczba={(k) => (k ? ile(k) : pelna.osoby.size)} />
      </div>
      <div className="szeroko">
        <Plansza key={rod ?? 'wszyscy'} osoby={osoby} kreski={uklad.kreski} pasy={rod ? [] : uklad.pasy} szer={uklad.szer} wys={uklad.wys} w={W} h={H} start={start} wybrany={sp.kto ?? null} />
      </div>
    </>
  );
}
