// Wydarzenia historyczne na osi czasu – tło dla życia rodziny.
// gdzie: 'polska' (cały kraj), 'polesie' (Pińsk, ziemie Tukalskich), 'radom' (Radom i okolice Kucharskich, Sikorów).

export const GDZIE = {
  polska: 'Polska',
  polesie: 'Polesie i Pińsk',
  radom: 'Radom i okolice',
};

export const HISTORIA = [
  { rok: 1764, gdzie: 'polska', tytul: 'Stanisław August królem', opis: 'Ostatni król Rzeczypospolitej zostaje wybrany na sejmie elekcyjnym.' },
  { rok: 1772, gdzie: 'polska', tytul: 'Pierwszy rozbiór Polski', opis: 'Rosja, Prusy i Austria zabierają część ziem Rzeczypospolitej.' },
  { rok: 1788, gdzie: 'polska', tytul: 'Sejm Czteroletni', opis: 'Sejm obraduje do 1792 r. i próbuje naprawić państwo.' },
  { rok: 1791, gdzie: 'polska', tytul: 'Konstytucja 3 maja', opis: 'Pierwsza nowoczesna konstytucja w Europie.' },
  { rok: 1793, gdzie: 'polesie', tytul: 'Drugi rozbiór – Pińsk w Rosji', opis: 'Pińszczyzna trafia do Rosji, do nowej guberni mińskiej. Polesie zostanie pod władzą carów przez ponad 120 lat.' },
  { rok: 1794, gdzie: 'polska', tytul: 'Insurekcja kościuszkowska', opis: 'Powstanie pod wodzą Tadeusza Kościuszki kończy się klęską.' },
  { rok: 1795, gdzie: 'radom', tytul: 'Trzeci rozbiór – Radom w Austrii', opis: 'Rzeczpospolita znika z mapy. Okolice Radomia trafiają pod władzę Austrii.' },
  { rok: 1807, gdzie: 'polska', tytul: 'Księstwo Warszawskie', opis: 'Napoleon tworzy małe państwo polskie. Dwa lata później należy do niego także Radom.' },
  { rok: 1812, gdzie: 'polesie', tytul: 'Wyprawa Napoleona na Moskwę', opis: 'Wielka Armia przechodzi przez Litwę i Białoruś, a potem wycofuje się w wielkiej klęsce.' },
  { rok: 1815, gdzie: 'radom', tytul: 'Królestwo Polskie', opis: 'Kongres wiedeński tworzy Królestwo Polskie z carem jako królem. Należy do niego Radom.' },
  { rok: 1830, gdzie: 'polska', tytul: 'Powstanie listopadowe', opis: 'Wybucha 29 listopada 1830 r. i upada jesienią 1831 r. Potem przychodzą represje i konfiskaty majątków.' },
  { rok: 1832, gdzie: 'polesie', tytul: 'Zamknięcie Uniwersytetu Wileńskiego', opis: 'Kara za powstanie. Znika uczelnia, która wydawała kalendarzyki z nazwiskami urzędników.' },
  { rok: 1840, gdzie: 'polesie', tytul: 'Koniec Statutu Litewskiego', opis: 'W guberniach zachodnich wprowadzono prawo rosyjskie. Dawne sądy szlacheckie, w których zasiadali Tukalscy, tracą znaczenie.' },
  { rok: 1861, gdzie: 'polesie', tytul: 'Zniesienie pańszczyzny w Rosji', opis: 'Chłopi przestają być poddanymi. Majątki ziemiańskie muszą nauczyć się żyć bez darmowej pracy.' },
  { rok: 1863, gdzie: 'polska', tytul: 'Powstanie styczniowe', opis: 'Wybucha 22 stycznia 1863 r. i trwa do 1864 r. Po nim przychodzą zsyłki, konfiskaty i zakaz kupowania ziemi przez Polaków na Litwie i Białorusi.' },
  { rok: 1864, gdzie: 'radom', tytul: 'Uwłaszczenie w Królestwie', opis: 'Chłopi dostają na własność ziemię, którą uprawiali.' },
  { rok: 1867, gdzie: 'radom', tytul: 'Gubernia radomska', opis: 'Radom zostaje stolicą guberni.' },
  { rok: 1897, gdzie: 'polska', tytul: 'Spis ludności Rosji', opis: 'Pierwszy powszechny spis ludności w całym imperium.' },
  { rok: 1905, gdzie: 'polska', tytul: 'Rewolucja 1905 roku', opis: 'Strajki i manifestacje w całym imperium rosyjskim.' },
  { rok: 1914, gdzie: 'polska', tytul: 'Wybuch I wojny światowej', opis: 'Polacy walczą w trzech armiach zaborców.' },
  { rok: 1915, gdzie: 'polesie', tytul: 'Front na Polesiu, wielkie uchodźstwo', opis: 'Niemcy zajmują Pińsk we wrześniu 1915 r. Setki tysięcy ludzi uciekają na wschód w głąb Rosji.' },
  { rok: 1918, gdzie: 'polska', tytul: 'Niepodległość', opis: '11 listopada 1918 r. Polska wraca na mapę.' },
  { rok: 1920, gdzie: 'polska', tytul: 'Wojna polsko-bolszewicka', opis: 'Bitwa Warszawska w sierpniu 1920 r.' },
  { rok: 1921, gdzie: 'polesie', tytul: 'Pokój ryski – Pińsk w Polsce', opis: 'Polesie należy do Polski. Powstaje województwo poleskie.' },
  { rok: 1938, gdzie: 'polesie', tytul: 'Andrzej Bobola świętym', opis: 'Kanonizacja jezuity, męczennika z Polesia, którego ciało w Pińsku oglądali i opisali w 1808 r. m.in. Adam i Julian Nielubowiczowie.' },
  { rok: 1939, gdzie: 'polska', tytul: 'Wybuch II wojny światowej', opis: '1 września atakują Niemcy, 17 września Związek Radziecki. Pińsk zajmuje Armia Czerwona.' },
  { rok: 1940, gdzie: 'polesie', tytul: 'Wywózki na Wschód', opis: 'Władze radzieckie wywożą rodziny ziemian, urzędników i wojskowych do Kazachstanu i na Syberię.' },
  { rok: 1944, gdzie: 'polska', tytul: 'Powstanie Warszawskie', opis: 'Od 1 sierpnia do 2 października 1944 r.' },
  { rok: 1945, gdzie: 'radom', tytul: 'Koniec wojny i nowe granice', opis: 'Armia Czerwona wkracza do Radomia 16 stycznia 1945 r. Polesie z Pińskiem zostaje w ZSRR, a Polacy stamtąd wyjeżdżają na zachód.' },
  { rok: 1976, gdzie: 'radom', tytul: 'Radomski Czerwiec', opis: '25 czerwca 1976 r. robotnicy Radomia protestują przeciw podwyżkom cen.' },
  { rok: 1980, gdzie: 'polska', tytul: 'Solidarność', opis: 'Strajki w sierpniu 1980 r. i powstanie wolnego związku zawodowego.' },
  { rok: 1989, gdzie: 'polska', tytul: 'Wybory 4 czerwca', opis: 'Koniec PRL i początek wolnej Polski.' },
  { rok: 2004, gdzie: 'polska', tytul: 'Polska w Unii Europejskiej', opis: '1 maja 2004 r.' },
];
