import { Nunito } from 'next/font/google';
import Menu from '@/components/Menu';
import './globals.css';

const nunito = Nunito({ subsets: ['latin', 'latin-ext'], weight: ['500', '700', '800', '900'] });

export const metadata = { title: 'Drzewo rodziny Kucharskich' };

export default function Uklad({ children }) {
  return (
    <html lang="pl">
      <body className={nunito.className}>
        <Menu />
        <main>{children}</main>
      </body>
    </html>
  );
}
