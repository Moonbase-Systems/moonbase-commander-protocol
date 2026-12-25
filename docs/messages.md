# Katalog wiadomości, protokół 2

Pakiet `moonbase.commander.v1`, wiadomość `CommanderMessage`, dokładnie jedna gałąź `body`. Źródłem nazw i pól jest `proto/moonbase/commander/v1/protocol.proto`, limity długości są w `protocol.options`.

`protocol_version` w `Hello` wynosi 2. Protokół 1 (v0.1.x) nie jest z nim zgodny. Host z inną wersją dostaje połączenie, ale odpowiada `HelloAck` z `accepted = false` i proponuje aktualizację.

Nowe pole i nowa gałąź `oneof` nie zmieniają wersji, stary odbiorca je pomija. Zmiana znaczenia istniejącego pola podbija `protocol_version`.

## Zasady wspólne

- **UID:** 8 bajtów. RP2040 bierze go z pamięci flash, ESP32 z adresu MAC dopełnionego zerami.
- **Element:** `ControlRef` to UID modułu, typ (klawisz, enkoder, fader) i numer od zera. Miejsce modułu w rzędzie nie zmienia mapowania.
- **`fw_version`:** `(major << 16) | (minor << 8) | patch`.
- **Kolor:** `0xRRGGBB`.
- **Tekst:** limity liczą bajty UTF-8, polska litera zajmuje dwa. Nadawca przycina tekst na granicy znaku. Dłuższy tekst nanopb odrzuca razem z całą wiadomością.
- **Wynik:** na polecenie druga strona odpowiada `Result` z `request_seq` równym `seq` z koperty polecenia. Zdarzenia, stan i poziomy nie dostają odpowiedzi.
- **Odczyt:** `Request` prosi urządzenie o wiadomość danego rodzaju.

## Połączenie

`Hello` wysyła urządzenie: rola, UID, nazwa, wersja, łącze, wersja protokołu. Host odpowiada `HelloAck` z czasem. Potem urządzenie wysyła `Inventory`, `ProfileList`, `PowerStatus` i `KeyPage`, a host pełny stan.

Urządzenie powtarza `Hello` co sekundę, aż host odpowie. Host wysyła `Ping` co 2 s. Po 5 s bez żadnej ramki urządzenie uznaje, że hosta nie ma, i zaczyna od `Hello`.

`Ping` mierzy opóźnienie łącza. Odbiorca odsyła ten sam numer z `reply = true`.

## Spis zestawu

`Inventory` podaje wszystkie moduły: typ, stan, krawędź, pozycję od ekranu, wersję i liczbę elementów. Moduł we wnęce ma też UID modułu `bay` i numer wnęki. `chain_broken` oznacza urwany łańcuch.

`ModuleEvent` zgłasza jeden moduł po wpięciu, wypięciu, zmianie stanu albo awarii. `Identify` każe modułowi mrugać.

## Zdarzenia elementów

- `KeyEvent`: wciśnięcie i puszczenie, z numerem strony. `held` przychodzi raz, gdy minie czas przytrzymania z mapowania.
- `EncoderEvent`: `delta` ze znakiem i stan przycisku osi.
- `FaderEvent`: pozycja 0..16383 i dotyk. Utyk jest awarią modułu, nie zdarzeniem fadera.

`KeyPage` mówi, która strona klawiszy jest widoczna. Host wysyła obrazy tylko z kamer tej strony, a przy `visible = false` żadnych.

## Stan z hosta

- `StateUpdate`: do 32 elementów naraz. Klawisz ma stan i znak „kamera na Programie”, enkoder wartość 0..127 i styl pierścienia, fader pozycję i wyciszenie. `text` trafia na nakładkę wartości. Brak `color` oznacza kolor z mapowania.
- `SessionState`: scena na Programie i następna, transmisja i nagranie z czasem, realizator z powodem i odliczaniem, do ośmiu kanałów.
- `Levels`: poziomy 0..127 dla kanałów z `SessionState`, do 30 razy na sekundę. Zgubiona wiadomość nie jest powtarzana.

Urządzenie pokazuje stan potwierdzony przez hosta, nie samo wciśnięcie. Fader, którego ktoś dotyka, nie jedzie do pozycji z hosta.

## Profile

Pełny profil ma do 128 mapowań i 72 twarze klawiszy (dwa decki po 4 strony i 9 klawiszy). Nie mieści się w ramce, więc `Profile` jest treścią transferu.

- `ProfileList`: identyfikatory, nazwy i numery wersji oraz profil aktywny. Do ośmiu profili.
- `ProfileRead`: urządzenie odpowiada transferem z treścią `Profile`.
- Zapis: transfer z `ProfileWrite`. `base_revision` to wersja, którą host odczytał. Inna wersja na urządzeniu kończy się wynikiem `CONFLICT`, bez zapisu.
- Numer wersji nadaje urządzenie: po zapisie to `base_revision` + 1. Nowy profil ma `base_revision` 0 i identyfikator, którego jeszcze nie ma w `ProfileList`. Po zapisie urządzenie wysyła `ProfileList`.
- `ProfileDelete`, `ProfileActivate`. Aktywnego profilu nie można usunąć (`NOT_ALLOWED`).

`Mapping` łączy element, stronę i gest z akcją. `target_id` jest identyfikatorem z projektu Studio: urządzenie go przechowuje i nie interpretuje. Akcje od 110 wykonuje samo urządzenie, także bez hosta. Resztę wykonuje host.

`KeyFace` opisuje klawisz decka: ikona, animowana ikona, GIF, obraz z kamery albo tekst. `file_off` i `file_on` wskazują pliki dla stanu spoczynku i aktywnego.

Pauzy transmisji nie ma w akcjach, bo Studio jej nie wysyła.

## Transfery

Przebieg opisuje [envelope.md](./envelope.md). `TransferBegin` mówi, co jedzie:

| Treść | Kierunek | Uwagi |
|---|---|---|
| `KeyFile` | host → urządzenie | JPEG albo GIF 128×128, do 1 MB. `id` to pierwsze 8 bajtów SHA-256 treści, więc ten sam plik idzie raz. Animowana ikona to jednobarwny GIF, kolor nadaje firmware. |
| `ProfileWrite` | oba | Treścią jest `Profile`. |
| `CameraStill` | host → urządzenie | JPEG 128×128, tylko w RAM. |
| `FirmwareImage` | host → urządzenie | Obraz dla typu modułu, z podpisem. |

Obraz z kamery jest stratny. Nowszy `number` z tego samego `source_id` zastępuje starszy, także w trakcie wysyłania. Zdarzenia i stan elementów mają pierwszeństwo przed każdym transferem.

`KeyFileList` podaje pliki w pamięci decka i wolne miejsce, po 32 na wiadomość. `KeyFileDelete` usuwa plik.

## Aktualizacja firmware

Obraz idzie transferem z `FirmwareImage`. `FirmwareInstall` wgrywa go do wskazanego modułu, a `FirmwareStatus` podaje postęp, wynik albo powrót do poprzedniej wersji. Podczas transmisji i nagrania urządzenie odpowiada `ON_AIR`. Plik, podpis i kolejność opisuje [update.md](./update.md).

## Zasilanie

`PowerStatus`: jeden z czterech stanów (pełna moc, moc z ograniczeniem, wymagany PD, za słaby PD), port, przyjęty kontrakt, potrzebna moc zasilacza i udział budżetu obu krawędzi. `BatteryStatus`: procent, stan, szacowany czas i klasa szybkości ładowania decka.

## Ustawienia, Wi-Fi i parowanie

- `Settings`: zapisywane są tylko pola obecne w wiadomości. Urządzenie odpowiada wszystkimi.
- `Settings.theme`: motyw ekranu 7" i twarzy klawiszy. Ciemny (domyślny), jasny albo `THEME_HOST`, czyli jak w Studio. Studio podaje swój motyw w `SessionState.host_theme`, w pierwszym stanie po połączeniu i po każdej zmianie. Bez łącza zostaje ostatnio użyty.
- `Settings.deck_idle`: co robią klawisze decka, który nie ma hosta i nikt go nie używa przez `deck_idle_minutes` minut: gasną (domyślnie, po 2 minutach), przygasają albo świecą dalej. Klawisz, zmiana zasilania i host przywracają jasność. `deck_shows_percent`, `deck_shows_time` i `deck_shows_speed` wybierają, co taki deck pokazuje obok stanu ogniwa: procent, szacowany czas i klasę szybkości ładowania.
- `FaderCalibrate`, `FactoryReset`.
- `WifiScan`, `WifiJoin`, `WifiForget`, `WifiStatus`, `RouteSettings`. `WifiJoin` niesie hasło, więc jest dozwolone tylko po kablu i w sesji szyfrowanej. Urządzenie nigdy nie odsyła hasła.
- `PairingOffer`: klucz publiczny P-256 i nazwa, tylko po kablu, w obu kierunkach. Przebieg i klucz opisuje [session.md](./session.md). Urządzenie odmawia przez `BAD_VALUE` (zły klucz), `NO_SPACE` (jest już 8 parowań) albo `NOT_ALLOWED` (łącze inne niż kabel). `PairingStatus` podaje stan i czas do końca. `PairingList` i `PairingRemove` służą do przeglądania i usuwania parowań.

## Diagnostyka

`Diagnostics`: czas pracy, wolna pamięć, liczniki ramek i błędów CRC, także dla magistrali każdego modułu.
