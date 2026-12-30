import Link from 'next/link';
import { data, pelneImie, wiekZmarlego } from '@/lib/slowa';
import { poSmierci } from '@/lib/zdarzenia';

// Życiorys złożony z danych: kilka zdań o pochodzeniu, ślubach, dzieciach, urzędach i śmierci,
// z przypisami do dokumentów. Nic nie dopisujemy od siebie – tylko to, co jest w bazie.

const ROLE_UR = /^(dziecko|urodzon|ochrzczon)/i;
const ROLE_ZG = /^(zmarł|pochowan)/i;
const ROLE_SLUB = /^(pan młody|panna młoda)/i;

export default function Zyciorys({ o, rodzice, malzenstwa, dzieci, dowody, wzmianki }) {
  const K = o.plec === 'K';
  const przypisy = [];
  const przypis = (d) => {
    if (!d) return null;
    let i = przypisy.findIndex((p) => p.id === d.id);
    if (i < 0) { przypisy.push(d); i = przypisy.length - 1; }
    return <sup><a href={`#p${i + 1}`} title={d.tytul}>[{i + 1}]</a></sup>;
  };
  const dowodRoli = (re, rok) => dowody.find((d) => re.test(d.rola) && (!rok || !d.rok || Math.abs(d.rok - rok) <= 1));
  const osoba = (x) => <Link href={`/osoba/${x.id}`}>{pelneImie(x)}</Link>;
  const miejsce = (m) => (m ? ` (${m})` : '');
  // „1704” → „w 1704 r.”, „ok. 1793” → „około 1793 r.”, „31 maja 1772” → „31 maja 1772 r.”
  const kiedy = (t) => (/^\d{4}$/.test(t) ? `w ${t} r.` : t.startsWith('ok. ') ? `około ${t.slice(4)} r.` : `${t} r.`);
  const duza = (t) => t.charAt(0).toUpperCase() + t.slice(1);

  const zdania = [];

  const ur = data(o.ur_data, o.ur_rok, o.ur_okolo);
  if (ur) {
    zdania.push(<>{o.imie} {K ? 'urodziła' : 'urodził'} się {kiedy(ur)}{miejsce(o.ur_miejsce_nazwa)}{przypis(dowodRoli(ROLE_UR, o.ur_rok))}{o.ur_miejsce_nazwa ? '.' : ''}</>);
  } else {
    zdania.push(<>Nie wiemy jeszcze, kiedy {o.imie} {K ? 'przyszła' : 'przyszedł'} na świat.</>);
  }

  const ojciec = rodzice.find((x) => x.o?.plec === 'M')?.o;
  const matka = rodzice.find((x) => x.o?.plec === 'K')?.o;
  if (ojciec || matka) {
    zdania.push(ojciec && matka
      ? <>{K ? 'Jej' : 'Jego'} rodzice to {osoba(ojciec)} i {osoba(matka)}.</>
      : <>{K ? 'Jej' : 'Jego'} {ojciec ? 'ojciec' : 'matka'} to {osoba(ojciec ?? matka)}.</>);
  }

  for (const m of malzenstwa) {
    const dataSlubu = data(m.data, m.rok);
    const czasownik = K ? 'wyszła za mąż' : 'ożenił się';
    const dowod = dowody.find((d) => ROLE_SLUB.test(d.rola) && (!m.rok || d.rok === m.rok));
    zdania.push(dataSlubu
      ? <>{duza(kiedy(dataSlubu))} {czasownik}{miejsce(m.miejsce_nazwa)} – {K ? 'mąż' : 'żona'}: {osoba(m.o)}{przypis(dowod)}.</>
      : <>{K ? 'Jej mężem był' : 'Jego żoną była'} {osoba(m.o)}{przypis(dowod)}.</>);
  }

  if (dzieci.length) {
    const lista = dzieci.map((x, i) => (
      <span key={x.o.id}>{i > 0 && (i === dzieci.length - 1 ? ' i ' : ', ')}{osoba(x.o)}{x.o.ur_rok ? ` (ur. ${x.o.ur_okolo ? 'ok. ' : ''}${x.o.ur_rok})` : ''}</span>
    ));
    zdania.push(dzieci.length === 1
      ? <>Znamy {K ? 'jej' : 'jego'} dziecko: {lista}.</>
      : <>Znamy {K ? 'jej' : 'jego'} dzieci: {lista}.</>);
  }

  if (wzmianki.length) {
    zdania.push(<>Dawne gazety, kalendarze i druki pokazują {K ? 'ją' : 'go'} tak: {wzmianki.map((w, i) => (
      <span key={i}>{i > 0 && '; '}{w.rok} – {w.rola}{poSmierci(w, o)}{przypis({ id: w.dokument, tytul: w.tytul })}</span>
    ))}.</>);
  }

  if (!o.zyje) {
    const zg = data(o.zg_data, o.zg_rok, o.zg_okolo);
    if (zg) {
      const w = wiekZmarlego(o);
      const wiek = w ? `, w wieku ${w.okolo ? 'około ' : ''}${w.lat} ${w.lat === 1 ? 'roku' : 'lat'}` : '';
      zdania.push(<>{K ? 'Zmarła' : 'Zmarł'} {kiedy(zg)}{miejsce(o.zg_miejsce_nazwa)}{wiek}{przypis(dowodRoli(ROLE_ZG, o.zg_rok))}{o.zg_miejsce_nazwa || wiek ? '.' : ''}</>);
    } else {
      zdania.push(<>Nie wiemy jeszcze, kiedy {K ? 'zmarła' : 'zmarł'}.</>);
    }
  }

  return (
    <section className="karta zyciorys" style={{ marginTop: '1.5rem' }}>
      <h2 style={{ marginTop: 0 }}>Życiorys</h2>
      <p>{zdania.map((z, i) => <span key={i}>{i > 0 && ' '}{z}</span>)}</p>
      {przypisy.length > 0 && (
        <ol className="drobny" style={{ paddingLeft: '1.4rem' }}>
          {przypisy.map((p, i) => <li key={i} id={`p${i + 1}`}><Link href={`/dokumenty/${p.id}`}>{p.tytul}</Link></li>)}
        </ol>
      )}
      <p className="drobny">Ten tekst składa się sam z danych w drzewie. Gdy znajdziemy nowe dokumenty, życiorys się wydłuży.</p>
    </section>
  );
}
