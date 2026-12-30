'use client';
import Link from 'next/link';
import { usePathname } from 'next/navigation';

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
    <nav className="menu" aria-label="Zakładki">
      <Link href="/" className="logo">Nasza rodzina</Link>
      <ul className="zakladki">
        {ZAKLADKI.map(([h, n]) => (
          <li key={h}><Link href={h} aria-current={biezaca(h) ? 'page' : undefined}>{n}</Link></li>
        ))}
      </ul>
    </nav>
  );
}
