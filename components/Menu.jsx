'use client';
import Link from 'next/link';
import { usePathname } from 'next/navigation';
import Szukajka from '@/components/Szukajka';

const ZAKLADKI = [
  ['/', 'Drzewo'],
  ['/rodzina', 'Cała rodzina'],
  ['/mapa', 'Gdzie żyli'],
  ['/wedrowki', 'Wędrówki'],
  ['/os-czasu', 'Oś czasu'],
  ['/ciekawostki', 'Ciekawostki'],
  ['/dokumenty', 'Dokumenty'],
  ['/zagadki', 'Zagadki'],
];

export default function Menu() {
  const sciezka = usePathname();
  const biezaca = (h) => (h === '/' ? sciezka === '/' || sciezka.startsWith('/osoba') : sciezka.startsWith(h));
  return (
    <header className="naglowek">
      <nav className="menu" aria-label="Zakładki">
        <Link href="/" className="logo">
          <Godlo />
          <span>Nasza rodzina<small>Kucharscy · Tukalscy</small></span>
        </Link>
        <ul className="zakladki">
          {ZAKLADKI.map(([h, n]) => (
            <li key={h}><Link href={h} aria-current={biezaca(h) ? 'page' : undefined}>{n}</Link></li>
          ))}
        </ul>
        <Szukajka skrot />
      </nav>
    </header>
  );
}

// Proste drzewko w kole – znak strony.
function Godlo() {
  return (
    <svg viewBox="0 0 32 32" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round" aria-hidden="true">
      <circle cx="16" cy="16" r="14.5" />
      <path d="M16 27V14M16 19l-5-4M16 17l5-4M11 15l-3-3M21 13l3-2.5M16 14v-4" />
      <circle cx="16" cy="9" r="1.6" fill="currentColor" stroke="none" />
      <circle cx="8" cy="11.5" r="1.4" fill="currentColor" stroke="none" />
      <circle cx="24" cy="10" r="1.4" fill="currentColor" stroke="none" />
      <path d="M10 27h12" />
    </svg>
  );
}
