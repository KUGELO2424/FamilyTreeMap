import { Fraunces, Source_Sans_3 } from 'next/font/google';
import Menu from '@/components/Menu';
import './globals.css';

// Szeryfowy Fraunces na nagłówki i imiona (charakter dawnych ksiąg), Source Sans 3 na czytelny tekst.
const szeryf = Fraunces({ subsets: ['latin', 'latin-ext'], variable: '--font-szeryf', axes: ['opsz'] });
const tekst = Source_Sans_3({ subsets: ['latin', 'latin-ext'], variable: '--font-tekst' });

export const metadata = { title: 'Drzewo rodziny Kucharskich' };
export const viewport = { themeColor: '#f6f1e7' };

export default function Uklad({ children }) {
  return (
    <html lang="pl" className={`${szeryf.variable} ${tekst.variable}`}>
      <body>
        <a href="#tresc" className="przeskocz">Przejdź do treści</a>
        <Menu />
        <main id="tresc">{children}</main>
        <footer className="stopka">Drzewo rodziny Kucharskich i Tukalskich-Nielubowiczów · każdy fakt ma swoje źródło w zakładce „Dokumenty”.</footer>
      </body>
    </html>
  );
}
