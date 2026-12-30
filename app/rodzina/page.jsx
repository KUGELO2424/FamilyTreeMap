import { rodzina, KORZEN } from '@/lib/db';
import { rozloz, W, H } from '@/lib/plansza';
import Plansza from '@/components/Plansza';

export const dynamic = 'force-dynamic';
export const metadata = { title: 'Cała rodzina – drzewo rodziny' };

const POLA = ['id', 'imie', 'nazwisko', 'nazwisko_rodowe', 'ur_rok', 'ur_okolo', 'zg_rok', 'zg_okolo', 'zyje', 'rod', 'pewnosc'];

export default async function CalaRodzina({ searchParams }) {
  const sp = await searchParams;
  const r = await rodzina();
  const uklad = rozloz(r, KORZEN);
  const osoby = uklad.pola.map((p) => {
    const o = r.osoby.get(p.id);
    return { ...Object.fromEntries(POLA.map((k) => [k, o[k]])), x: p.x, y: p.y };
  });
  const start = r.osoby.has(sp.kto) ? sp.kto : KORZEN;
  return (
    <>
      <h1>Cała rodzina</h1>
      <p className="podpowiedz">
        Wszyscy, których znamy ({osoby.length} osób), na jednej planszy. Najstarsi u góry. Przeciągnij planszę, żeby ją przesunąć, albo wpisz imię, żeby kogoś znaleźć.
      </p>
      <Plansza osoby={osoby} kreski={uklad.kreski} szer={uklad.szer} wys={uklad.wys} w={W} h={H} start={start} wybrany={sp.kto ?? null} />
    </>
  );
}
