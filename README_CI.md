# BitMoneta Windows Builder (No-coding steps)

Chcesz dostać **gotowy ZIP z bitcoind.exe / bitcoin-qt.exe / bitcoin-cli.exe**? Zrób dokładnie tak:

1. **Utwórz puste repozytorium na GitHubie** (np. `bitmoneta-builder`).
2. **Wgraj zawartość tego ZIP-a** do repo (strukturę z `.github/`, `scripts/`, `src_patch/`).
3. Wejdź w zakładkę **Actions** → workflow **Build BitMoneta for Windows (cross-compile)** → kliknij **Run workflow**.
4. Po zakończeniu joba wejdź w szczegóły runu i pobierz artefakt **bitmoneta-win64-portable**.
5. Rozpakuj ZIP na Windows — masz portable `bitcoin-qt.exe` (GUI wallet), `bitcoind.exe` (node), `bitcoin-cli.exe` (CLI).
6. Uruchom GUI: `bitcoin-qt.exe -regtest` (na początek). W `regtest` od razu możesz tworzyć portfel, adresy i generować bloki.

> Uwaga: workflow **sam** klonuje źródła Bitcoin Core i **sam** nakłada patch BitMoneta. Nie musisz nic kompilować lokalnie.

## Szybki start (regtest / testowe kopanie)
- Po uruchomieniu GUI (`bitcoin-qt.exe -regtest`) stwórz portfel, wygeneruj adres, a następnie w konsoli debug wpisz:
  - `generatetoaddress 101 "TWÓJ_ADRES"`
- Albo z CLI:
  - `bitcoin-cli -regtest createwallet "test"`
  - `bitcoin-cli -regtest getnewaddress`
  - `bitcoin-cli -regtest generatetoaddress 101 <ADRES>`

## Ważne
- To build testowy/dev: **niska trudność**, szybkie kopanie, idealne do nauki.
- Jeśli chcesz „mainnet”/publiczny łańcuch — to osobny projekt (parametry, prawo, bezpieczeństwo, seedy, ekonomia).
