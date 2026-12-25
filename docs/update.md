# Aktualizacja firmware

Obraz jest podpisany. Urządzenie przyjmuje tylko firmware z dobrym podpisem, niezależnie od drogi (kabel, Wi-Fi, przeglądarka, aplikacja na telefonie) i od tego, czy sesja jest szyfrowana.

## Plik

Plik `.mbfw` zawiera jeden albo więcej obrazów, jeden za drugim, każdy dla innego typu modułu. Jeden plik wystarcza na cały zestaw.

| Offset | Pole | Rozmiar |
|---|---|---|
| 0 | `MBFW` | 4 |
| 4 | wersja formatu, teraz `1` | u8 |
| 5 | typ modułu (`ModuleType`) | u8 |
| 6 | zero | u16 |
| 8 | `fw_version` | u32 |
| 12 | długość obrazu | u32 |
| 16 | podpis | 64 |
| 80 | obraz | długość |

Obraz `core` i decka to program spakowany jako strumień zlib (RFC 1950), pierwszy bajt `0x78`. Urządzenie rozpakowuje go w trakcie zapisu. Program bez kompresji (pierwszy bajt `0xE9`) też przyjmuje. Długość i podpis dotyczą bajtów spakowanych, więc host niczego nie rozpakowuje.

Obraz modułu z RP2040 (strip, encoder-deck, `bay`) ma w środku obie kopie programu. Host ich nie rozróżnia i wysyła całość.

Liczby są little-endian. Podpis to ECDSA P-256 z SHA-256, `r` i `s` po 32 bajty big-endian, liczony z pierwszych 16 bajtów i całego obrazu. Obrazu dla jednego typu nie da się więc wgrać do innego ani podać za inną wersję.

Host czyta plik (`readUpdateFile` w TypeScript i w Darcie) i wysyła każdy obraz osobno. `TransferBegin` niesie typ, wersję i podpis, a treścią transferu jest sam obraz. Urządzenie samo odtwarza podpisany nagłówek (`mb_update_header` w C). Klucz publiczny jest w firmware. Prywatnego nie ma w żadnym repozytorium.

Wektory: `vectors/update/set.bin` (dwa obrazy) i `public_key.bin`. Klucz tych podpisów służy tylko do testów.

## Przebieg

1. Host wysyła obrazy potrzebnych typów. `OK` na końcu transferu znaczy, że podpis jest dobry i obraz czeka w urządzeniu. Zły podpis to `BAD_VALUE`, a trwająca już aktualizacja `BUSY`. `BUSY` przychodzi też przez pierwsze 10 s po starcie urządzenia, gdy nowa wersja jest jeszcze na próbie. Host ponawia wtedy próbę.
2. Host wysyła `FirmwareInstall` dla każdego modułu. Cztery stripy `channel` korzystają z jednego obrazu.
3. Urządzenie odpowiada `OK` i ustawia moduł w kolejce: `FirmwareStatus` ze stanem `WAITING`. Moduły idą po jednym, a to, z czym host rozmawia, na końcu, bo jego restart zrywa łącze.
4. Każdy moduł przechodzi `WRITING` z procentem, `RESTARTING` i `DONE`, `ROLLED_BACK` albo `FAILED`. `core` i deck podłączony wprost do komputera wysyłają swój wynik po ponownym `Hello`.

Host może zniknąć po kroku 2. Kolejka idzie dalej. Błąd jednego modułu nie zatrzymuje pozostałych. Gdy w trakcie ruszy transmisja albo nagranie, moduł już zapisywany kończy, a następne i restart `core` czekają do końca. Po zakończeniu kolejki urządzenie usuwa obrazy, więc do ponowienia host wysyła je jeszcze raz.

| Odpowiedź na `FirmwareInstall` | Kiedy |
|---|---|
| `ON_AIR` | trwa transmisja albo nagranie. Obraz też nie jest wtedy przyjmowany. |
| `NOT_FOUND` | nie ma modułu albo obrazu tej wersji dla jego typu |
| `BUSY` | ten moduł jest już w kolejce |

Starsza wersja z dobrym podpisem też jest przyjmowana, bo powrót do niej jest czasem potrzebny. O tym, że to starsza wersja, mówi host.

Każdy moduł ma dwie kopie programu. Nowa, która nie wystartuje albo nie porozumie się z `core`, ustępuje poprzedniej: `ROLLED_BACK`. `core` i deck zatwierdzają nową kopię po 10 s pracy, więc `DONE` przychodzi dopiero wtedy.

Strip niesie w swoim obrazie także firmware fadera i sam go aktualizuje.
