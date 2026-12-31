import Image from 'next/image';

// Skąd jest skan – podpis pod obrazem (warunek korzystania z obu serwisów: podać źródło).
export function zrodloSkanu(url) {
  if (!url) return null;
  if (url.includes('szukajwarchiwach')) return 'Archiwum Państwowe w Radomiu, szukajwarchiwach.gov.pl';
  if (url.includes('genealodzy')) return 'Skanoteka PTG, metryki.genealodzy.pl';
  if (url.includes('polona.pl')) return 'Biblioteka Narodowa, polona.pl (domena publiczna)';
  return null;
}

// W bazie część skanów ma pełną ścieżkę (/skany/x.jpg), a część samą nazwę pliku z public/skany.
export function sciezkaSkanu(src) {
  return /^(\/|https?:)/.test(src) ? src : `/skany/${src}`;
}

// Miniatura skanu: kadr od lewego górnego rogu, bo tam zaczyna się strona księgi.
export function Miniatura({ src, alt }) {
  return (
    <span className="miniatura">
      <Image src={sciezkaSkanu(src)} alt={alt} fill sizes="(max-width: 40rem) 100vw, 18rem" />
    </span>
  );
}
