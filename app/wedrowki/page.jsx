import Link from 'next/link';
import { q, rodzina, KORZEN } from '@/lib/db';
import { Pigulka } from '@/components/Klocki';
import { RODY } from '@/lib/slowa';
import { wedrowki } from '@/lib/wedrowki';
import MapaWedrowek from '@/components/MapaWedrowek';

export const dynamic = 'force-dynamic';
export const metadata = { title: 'Wędrówki – drzewo rodziny' };

const esc = (s) => String(s).replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' })[c]);
const kiedy = (a, b) => (a && b ? (a === b ? `${a}` : `${a}–${b}`) : a ? `po ${a}` : b ? `przed ${b}` : 'lata nieznane');

export default async function Wedrowki({ searchParams }) {
  const sp = await searchParams;
  const rod = RODY[sp.rod] ? sp.rod : null;
  const [r, miejsca] = await Promise.all([rodzina(), q(`select id, nazwa, lat, lon from miejsce`)]);
  const pm = new Map(miejsca.map((m) => [m.id, { nazwa: m.nazwa, lat: m.lat === null ? null : Number(m.lat), lon: m.lon === null ? null : Number(m.lon) }]));
  const nazwa = (id) => pm.get(id)?.nazwa ?? id;
  const { strzalki, drogi } = wedrowki(r, KORZEN);

  const wszystkie = strzalki
    .filter((s) => pm.get(s.skad)?.lat !== null && pm.get(s.dokad)?.lat !== null && pm.has(s.skad) && pm.has(s.dokad))
    .sort((a, b) => (a.rok ?? 1e4) - (b.rok ?? 1e4));
  const bezMapy = strzalki.length - wszystkie.length;
  const widoczne = wszystkie.filter((s) => !rod || s.rod === rod);
  const ileRodu = (k) => wszystkie.filter((s) => s.rod === k).length;

  const naMape = widoczne.map((s) => ({
    skad: pm.get(s.skad), dokad: pm.get(s.dokad),
    kolor: RODY[s.rod]?.nr ?? null, rok: s.rok, pewna: s.pewna,
    opis: `<b style="font-size:1.05rem">${esc(nazwa(s.skad))} → ${esc(nazwa(s.dokad))}</b>${s.pewna ? '' : '<br><small>Jeszcze nie na pewno.</small>'}`
      + `<ul style="margin:.4rem 0 0;padding-left:1.1rem">${s.kto.map((k) => `<li><a href="/osoba/${esc(k.id)}">${esc(k.imie)}</a>, ${esc(kiedy(k.od, k.do))}: ${esc(k.skad)} → ${esc(k.dokad)}</li>`).join('')}</ul>`,
  }));

  return (
    <>
      <h1>Wędrówki</h1>
      <p className="podpowiedz">Strzałki pokazują, skąd dokąd przenosili się nasi przodkowie w linii prostej. Rok przy strzałce to pierwszy ślad w nowym miejscu. Kropkowana strzałka znaczy „jeszcze nie na pewno”.</p>

      <div className="filtry">
        <p>Który ród?</p>
        <div className="rzad">
          <Pigulka href="/wedrowki" wybrana={!rod} liczba={wszystkie.length}>Wszystkie</Pigulka>
          {Object.entries(RODY).map(([k, v]) => (
            <Pigulka key={k} href={`/wedrowki?rod=${k}`} wybrana={rod === k} liczba={ileRodu(k)}>
              <i className={`kropka r${v.nr}`} aria-hidden="true" />{v.nazwa}
            </Pigulka>
          ))}
        </div>
      </div>

      {widoczne.length === 0 ? (
        <div className="karta pusto">Nic takiego nie mamy. <Link href="/wedrowki">Pokaż wszystkie</Link></div>
      ) : (
        <MapaWedrowek strzalki={naMape} />
      )}

      <h2>To samo słowami</h2>
      <div className="dwie-kolumny">
        {Object.entries(RODY).filter(([k]) => !rod || k === rod).map(([k, v]) => {
          const d = drogi[k];
          const ruchy = wszystkie.filter((s) => s.rod === k);
          return (
            <section key={k} className={`karta rod-karta r${v.nr}`}>
              <h3><i className={`kropka r${v.nr}`} aria-hidden="true" />{v.nazwa}</h3>
              {d ? (
                <p><b>Najdłuższa znana droga:</b> {d.miejsca.map((m, i) => (
                  <span key={i}>{i > 0 && ' → '}{nazwa(m.miejsce)}{m.rok ? ` (${m.rok})` : ''}</span>
                ))}. Zaczyna się od <Link href={`/osoba/${d.od}`}>{r.osoby.get(d.od) ? `${r.osoby.get(d.od).imie} ${r.osoby.get(d.od).nazwisko ?? ''}` : d.od}</Link>.</p>
              ) : <p>Tego rodu nie widać jeszcze w żadnym miejscu poza jednym.</p>}
              {ruchy.length > 0 && (
                <details className="wiecej">
                  <summary>Wszystkie przeprowadzki ({ruchy.length})</summary>
                  <ul>
                    {ruchy.map((s) => (
                      <li key={`${s.skad}>${s.dokad}`}>
                        <b>{s.rok ?? '?'}</b>: {nazwa(s.skad)} → {nazwa(s.dokad)}{!s.pewna && ' (jeszcze nie na pewno)'} – {s.kto.map((x, i) => (
                          <span key={x.id}>{i > 0 && ', '}<Link href={`/osoba/${x.id}`}>{x.imie}</Link></span>
                        ))}
                      </li>
                    ))}
                  </ul>
                </details>
              )}
            </section>
          );
        })}
      </div>
      {bezMapy > 0 && <p className="podpowiedz">{bezMapy} {bezMapy === 1 ? 'przeprowadzka prowadzi' : 'przeprowadzki prowadzą'} do miejsca bez znanego położenia, więc nie ma jej na mapie.</p>}
    </>
  );
}
