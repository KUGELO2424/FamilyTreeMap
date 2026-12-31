import Link from 'next/link';
import { rodzina, KORZEN } from '@/lib/db';
import { Kafelek } from '@/components/Klocki';
import { pelneImie } from '@/lib/slowa';
import Szukajka from '@/components/Szukajka';

export const dynamic = 'force-dynamic';

export default async function Drzewo({ searchParams }) {
  const sp = await searchParams;
  const r = await rodzina();
  const od = r.osoby.has(sp.od) ? sp.od : KORZEN;
  const pokolenia = Math.min(Math.max(parseInt(sp.pokolenia) || 3, 2), 30);
  const najglebiej = glebokosc(r, od);
  const adres = (p) => `/?${new URLSearchParams({ ...(od !== KORZEN ? { od } : {}), pokolenia: String(p) })}`;

  return (
    <>
      <header className="naglowek-strony">
        <span className="metka">{r.osoby.size} osób · {najglebiej} pokoleń</span>
        <h1>{od === KORZEN ? 'Drzewo rodziny' : `Przodkowie: ${pelneImie(r.osoby.get(od))}`}</h1>
        <p className="podpowiedz">
          Od lewej {pelneImie(r.osoby.get(od))}, w prawo coraz dawniejsi przodkowie. Kliknij osobę, żeby zobaczyć jej rodzinę, życiorys i dokumenty.
        </p>
        {od === KORZEN && <Szukajka duza />}
      </header>
      <div className="rzad">
        {pokolenia < najglebiej && <Link className="guzik" href={adres(pokolenia + 2)} scroll={false}>+ Pokaż rodziców (dalsze pokolenia)</Link>}
        {pokolenia < najglebiej && <Link className="guzik jasny" href={adres(najglebiej)} scroll={false}>Pokaż wszystkich przodków</Link>}
        {pokolenia > 3 && <Link className="guzik jasny" href={adres(3)} scroll={false}>− Mniej pokoleń</Link>}
        {od !== KORZEN && <Link className="guzik jasny" href="/">Wróć do początku drzewa</Link>}
      </div>
      <p className="podpowiedz">Widać {Math.min(pokolenia, najglebiej)} z {najglebiej} pokoleń. Drzewo przesuwa się w bok.</p>
      <div className="ramka-przewijana">
        <Galaz r={r} id={od} zostalo={pokolenia - 1} />
      </div>
    </>
  );
}

function Galaz({ r, id, zostalo }) {
  const o = r.osoby.get(id);
  const rodzice = r.rodziceOsoby.get(id) ?? [];
  return (
    <div className="galaz">
      <div className="osoba-z-kreska"><Kafelek o={o} /></div>
      {rodzice.length > 0 && zostalo > 0 && (
        <div className="rodzice">
          {rodzice.map((x) => <Galaz key={x.rodzic} r={r} id={x.rodzic} zostalo={zostalo - 1} />)}
        </div>
      )}
      {rodzice.length > 0 && zostalo <= 0 && (
        <Link className="guzik jasny wiecej-rodzicow" href={`/?od=${id}&pokolenia=3`} style={{ marginLeft: '.6rem' }}>
          Rodzice →
        </Link>
      )}
    </div>
  );
}

function glebokosc(r, id, widziane = new Set()) {
  if (widziane.has(id)) return 0;
  widziane.add(id);
  const rodzice = r.rodziceOsoby.get(id) ?? [];
  return 1 + Math.max(0, ...rodzice.map((x) => glebokosc(r, x.rodzic, new Set(widziane))));
}
