-- Porcja 56: ciekawostki – krótkie historie z dokumentów, które już mamy.
-- Każda wskazuje dokument (po kluczu) i osobę; pewność nie wyższa niż pewność dowodu.

insert into ciekawostka (osoba, temat, tytul, tresc, dokument, pewnosc)
select v.osoba, v.temat, v.tytul, v.tresc, d.id, v.pewnosc::pewnosc
from (values
  ('stanislaw-tukalski-nielubowicz', 'Podróże', 'Śmierć w pociągu pod Łukowem',
   'W marcu 1911 r. Stanisław Benedykt Tukalski-Nielubowicz, 45-letni właściciel majątku Mutwica na Polesiu, jechał pociągiem pocztowym w wagonie drugiej klasy. '
   || 'Na stacji Łuków zmarł nagle, według księgi pińskiej na udar. Pisały o tym warszawskie gazety. '
   || 'Ciało przewieziono do Pińska dopiero za zgodą gubernatora siedleckiego, dlatego jego akt zgonu jest w Pińsku, a nie w Łukowie.',
   'familysearch:007766805:136:26', 'pewne'),

  ('sylwia-tukalska-nielubowicz', 'Podróże', 'Ojciec i córka pochowani jednego dnia',
   'Kilka tygodni po śmierci Stanisława w pociągu zmarła jego 13-letnia córka Sylwia Maria, może na gruźlicę (to słowo w akcie jest niepewne), w miejscowości pod Warszawą (nazwa w akcie słabo czytelna, może Milanówek). '
   || 'Oboje pochowano w Pińsku tego samego dnia, 2 kwietnia 1911 r. według kalendarza juliańskiego. Na przewiezienie ciała dziewczynki zgodę wydał gubernator warszawski.',
   'familysearch:007766805:136:27', 'pewne'),

  ('leokadia-mogilnicka', 'Podróże', 'Z ulicy Hożej do grobowca w Nienkowiczach',
   'Jan Tukalski-Nielubowicz, urodzony w Nienkowiczach pod Pińskiem, zmarł w 1909 r. w Warszawie przy ulicy Hożej, mając 82 lata. '
   || 'Jego żona Leokadia z Mogilnickich zmarła pod tym samym adresem dwa lata później. Jej śmierć zapisano dwa razy: w warszawskiej parafii św. Aleksandra '
   || 'i w Pińsku, bo pochowano ją w rodzinnym grobowcu przy majątku Nienkowicze, prawie 400 km od Warszawy.',
   'familysearch:007766806:506:44', 'pewne'),

  ('karolina-siwierska', 'Śluby', 'Panna młoda w wieku 16 i 63 lat',
   'Karolina Siewierska, córka młynarzy z Trupienia, wyszła za mąż w 1844 r., mając 16 lat. Jej mąż Roman Klimer też był młynarzem. '
   || 'Roman zmarł w 1865 r., mając 38 lat, i Karolina została sama z dziećmi. '
   || 'W 1893 r., jako 63-letnia wdowa mieszkająca u krewnych, wzięła drugi ślub z Konstantym Jabłońskim, wdowcem w wieku około 74 lat.',
   'skan:kowala:1893:M:41', 'pewne'),

  ('jan-wojtala-1843', 'Śluby', 'Ustna zgoda ojca panny młodej',
   'W lutym 1830 r. w Bukównie 19-letni Jan Wojtal, parobek z Młodyń, poślubił 20-letnią Petronelę Gajdziankę. '
   || 'Ojciec Jana już nie żył. Ksiądz zapisał, że ojciec panny młodej, Jan Gajda, dał zgodę na ślub ustnie. '
   || 'Świadkami byli Wawrzyniec Woytal i Franciszek Lipiec, a więc pewnie krewni obojga rodów.',
   'skan:bukowno:1830:M:3', 'pewne'),

  ('marta-lipiec', 'Codzienne życie', 'Osiemdziesięcioletnia wdowa u córki',
   'Marta Wojtalowa z domu Lipiec zmarła w styczniu 1849 r. w Młodyniach, mając około 80 lat. Mieszkała wtedy przy córce. '
   || 'Akt wymienia dwoje żyjących dzieci, Jana i Maryannę. Jej śmierć zgłosili Szczepan Lipiec i Michał Wojtal, pewnie krewni z obu rodzin.',
   'skan:bukowno:1849:Z:4', 'pewne'),

  ('kazimierz-tukalski-nielubowicz', 'Śluby', 'Ślub w kaplicy Maltańskiej w Petersburgu',
   'W czerwcu 1905 r. Kazimierz Tukalski-Nielubowicz, właściciel dóbr Nienkowicze w Pińskiem, poślubił Edytę Ratyńską w kaplicy Maltańskiej w Petersburgu. '
   || 'Ślubu udzielił ksiądz prałat Świderski, a wiadomość podały polskie gazety z Warszawy i Petersburga.',
   'polona:a3c9dca6-bead-4a1d-a8be-f877ae144e4c:s3', 'prawdopodobne'),

  ('anna-skorsak', 'Wojna', 'Wywieziona do Kazachstanu',
   'Anna Tukalska-Nielubowicz z Korsaków, urodzona w 1875 r., została w lutym 1940 r. deportowana przez władze sowieckie z Pińska do Kazachstanu. '
   || 'Zmarła tam 26 września 1940 r. Wiemy to z ankiety w archiwum IPN. Zgadzają się nazwisko, rok urodzenia i Pińsk.',
   'ipn:indeks-represjonowanych:6d1aea16-66da-4a22-956d-afc300dcd51b', 'prawdopodobne'),

  ('hieronim-tukalski-nielubowicz', 'Majątki i praca', 'Mutwica: 1209 hektarów',
   'W 1932 r. „Monitor Polski” wymienił Annę i Hieronima-Jana Tukalskich-Nielubowiczów jako właścicieli majątku Mutwica w powiecie pińskim, o powierzchni 1209 hektarów. '
   || 'To mniej więcej tyle, ile 1700 boisk piłkarskich. Osiem lat później Annę wywieziono z Pińska do Kazachstanu.',
   'polona:2ccdbb9f-8d28-4612-b330-3601028d968c:s25', 'pewne'),

  ('hieronim-tukalski-nielubowicz', 'Majątki i praca', 'Student rolnictwa w Cieszynie',
   'W 1925 r. pismo „Korporant” wymienia studenta Państwowej Szkoły Gospodarstwa Wiejskiego w Cieszynie „H. Nielubowicza”: '
   || 'był wiceprezesem korporacji Kujawia i prezesem miejscowego koła monarchistycznego związku młodzieży. '
   || 'Pasuje to do Hieronima, dziedzica Mutwicy, ale samo nazwisko i inicjał nie dają pewności.',
   'polona:64f2ca15-67e4-4ddf-b23e-90b7b5e1fcf0:s29', 'prawdopodobne'),

  ('stanislaw-tukalski-nielubowicz', 'Majątki i praca', 'Polski student w Dreźnie',
   'W latach 1884–1886 gazety poznańskie drukowały sprawozdania Towarzystwa Naukowego Polaków przy politechnice w Dreźnie. '
   || 'Stanisław Tukalski-Nielubowicz był w nim sekretarzem, a w 1885 r. przewodniczącym. '
   || 'Wiekiem pasuje do Stanisława Benedykta z Mutwicy, ale nie mamy dokumentu, który by to potwierdzał.',
   'polona:62e3aeff-2195-4506-9ff7-ed39f69eef3e:s3', 'niepewne'),

  ('mateusz-tukalski-nielubowicz', 'Dokumenty', 'Podpis pod konstytucjami sejmu 1784',
   'Według opisu w katalogu Biblioteki Narodowej druk konstytucji sejmu grodzieńskiego z 1784 r. podpisał Mateusz Tukalski Nielubowicz jako sekretarz sejmowy. '
   || 'To najstarszy dokument, w którym ktoś z tej rodziny występuje jako urzędnik. Samego podpisu na skanie jeszcze nie oglądaliśmy.',
   'polona:c0ca70a3-736e-42c2-b90c-4a7a218e9e5f', 'prawdopodobne'),

  ('antoni-tukalski-nielubowicz-planta', 'Dokumenty', 'Wielbłąd czy wielbłąd?',
   'W 1903 r. „Poradnik Językowy” wydrukował list czytelnika podpisanego „Antoni Tukalski-Nielubowicz”. '
   || 'Autor pisał, jak dawne książki zapisywały słowo „wielbłąd” i w jakim języku uczyły szkoły na Litwie. '
   || 'Prawdopodobnie to ten sam Antoni, ziemianin z Pińskiego, który sprzedał majątek Planta-Murowana.',
   'polona:7a1a3cbd-3176-4140-b835-50906026bc6d:s10', 'prawdopodobne'),

  ('grzegorz-cielniak', 'Codzienne życie', 'Z Radomia do Wierzbicy',
   'Grzegorz Cielniak urodził się we wsi Wierzchowiny. W 1898 r. brał ślub w Radomiu jako 24-letni robotnik. '
   || 'Jego żona Marianna Wojtal pochodziła z Młodyń, ale mieszkała już w Radomiu. '
   || 'Zmarł w grudniu 1939 r. w Wierzbicy, w pierwszych miesiącach okupacji. Akt zgonu podaje jako wdowę Eleonorę z Mierzwów, więc Marianna musiała umrzeć wcześniej.',
   'skan:wierzbica:1939:Z:120', 'pewne'),

  ('wladyslaw-tukalski-nielubowicz', 'Jak szukamy', 'Ten sam ojciec, ale inna rodzina',
   'W księgach Krzemieńczuka znaleźliśmy chrzest z 1879 r. córki Władysława Nielubowicza. Imię i nazwisko ojca się zgadzały, '
   || 'ale tamten Władysław był lekarzem w guberni połtawskiej i miał żonę Sabinę z Jagołkowskich, a nasz był ziemianinem z Mutwicy i żonaty z Malwiną Jurkowską. '
   || 'Dlatego ten dokument odrzuciliśmy. Samo nazwisko nie wystarcza: zgadzać się muszą jeszcze co najmniej dwie inne rzeczy.',
   'familysearch:007766509:4:1879-1', 'pewne')
) as v(osoba, temat, tytul, tresc, klucz, pewnosc)
join dokument d on d.klucz = v.klucz;
