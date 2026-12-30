-- Porcja 83 (30.12.2026): parafia Skaszewa (majątek Rafała Chrzanowskiego) – Szyszki, pow. pułtuski
-- (Słownik geograficzny: Skaszewo, gm. Kozłowo, par. Syski/Szyszki; dziś gm. Gzy).
-- Geneteka, parafia Szyszki (zindeksowane: U 1698–1915, M 1727–1935, Z 1819–1935):
--   U Chrzanowski 1850–1930 – 38 wpisów, same rodziny włościańskie (Piotr × Marianna Szumska, Konstanty × Marianna Skurczyk
--     w Skaszewie; Anastazy × Marianna Slaska, Antoni × Marianna Wróblewska, Feliks × Leokadia Bober we Włuskach); brak Rafała i Mieczysława.
--   M Chrzanowski 1850–1935 – 13 wpisów, brak ślubu 1911 i brak Rafała.
-- Polona „Skaszewie” – 28 trafień, żadne o Chrzanowskich (1918: „Chądzyński w Skaszewie”; 1934–1935: Czesław Waśniewski).
-- Wniosek: Chrzanowscy byli w Skaszewie właścicielami ziemskimi spoza miejscowych ksiąg (Rafał urodził się gdzie indziej),
-- a ślub 1911 nie został spisany w Szyszkach – zostaje parafia panny młodej (Leśna Podlaska).

update osoba set uwagi = uwagi || ' Parafia Skaszewa to Szyszki (pow. pułtuski): w zindeksowanych księgach Szyszek (Geneteka; urodzenia do 1915, śluby do 1935) nie ma ani Rafała, ani Mieczysława Chrzanowskiego – rodzina pochodziła skądinąd (sprawdzone 30.12.2026).'
where id = 'rafal-chrzanowski';

update malzenstwo set uwagi = uwagi || ' W parafii Szyszki (Skaszewo, majątek pana młodego) ślubu też nie ma (Geneteka, śluby zindeksowane do 1935).'
where a = 'rafal-chrzanowski' and b = 'marta-tukalska-nielubowicz';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' 30.12.2026 (porcja 83): Szyszki (parafia Skaszewa) – w Genetece brak ślubu i brak Chrzanowskich-ziemian; zostaje Leśna Podlaska (księgi do zamówienia) albo inna parafia warszawska.'
where id = 69;
