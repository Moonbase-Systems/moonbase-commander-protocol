# Aktualizacja firmware

Obraz jest podpisany. Urządzenie przyjmuje tylko firmware z dobrym podpisem, niezależnie od drogi (kabel, Wi-Fi, przeglądarka, aplikacja na telefonie) i od tego, czy sesja jest szyfrowana.

## Plik

Plik `.mbfw` zawiera jeden albo więcej obrazów, jeden za drugim, każdy dla innego typu modułu. Jeden plik wystarcza na cały zestaw.

| Offset | Pole | Rozmiar |
|---|---|---|
| 0 | `MBFW` | 4 |
| 4 | wersja formatu, teraz `2` | u8 |
| 5 | typ modułu (`ModuleType`), zero to lista zmian | u8 |
| 6 | zero | u16 |
| 8 | `fw_version` | u32 |
| 12 | długość obrazu | u32 |
| 16 | najstarsza dozwolona wersja | u32 |
| 20 | podpis | 64 |
| 84 | obraz | długość |

Obraz `core` i decka to program spakowany jako strumień zlib (RFC 1950), pierwszy bajt `0x78`. Urządzenie rozpakowuje go w trakcie zapisu. Program bez kompresji (pierwszy bajt `0xE9`) też przyjmuje. Długość i podpis dotyczą bajtów spakowanych, więc host niczego nie rozpakowuje.

Obraz modułu z RP2040 (strip, encoder-deck, `bay`) ma w środku obie kopie programu. Host ich nie rozróżnia i wysyła całość.

Liczby są little-endian. Podpis to ECDSA P-256 z SHA-256, `r` i `s` po 32 bajty big-endian, liczony z pierwszych 20 bajtów i całego obrazu. Obrazu dla jednego typu nie da się więc wgrać do innego, podać za inną wersję ani zmienić mu najstarszej dozwolonej wersji.

Host czyta plik (`readUpdateFile` w TypeScript i w Darcie) i wysyła każdy obraz osobno. `TransferBegin` niesie typ, wersję, najstarszą dozwoloną wersję i podpis, a treścią transferu jest sam obraz. Urządzenie samo odtwarza podpisany nagłówek (`mb_update_header` w C). Klucz publiczny jest w firmware. Prywatnego nie ma w żadnym repozytorium.

## Lista zmian

Plik może mieć jedną część z typem zero. Jej treścią jest `ReleaseNotes`: wersja, data i do ośmiu pozycji, każda z tytułem i jednym zdaniem po polsku i po angielsku. Wersja i najstarsza dozwolona wersja są takie same jak w nagłówku. Część ma podpis jak obraz, więc urządzenie pokazuje tylko listę od nas.

Lista opisuje wersję, której urządzenie jeszcze nie ma. Zmiany swojej wersji i wszystkich poprzednich ma w sobie każdy program.

`ReleaseNote.show` wskazuje temat samouczka, który pokazuje nową funkcję na urządzeniu.

## Najstarsza dozwolona wersja

Każdy obraz mówi, do której wersji wolno z niego wrócić. Wydanie podnosi tę wartość, gdy starszy program nie odczyta ustawień, profili albo plików, gdy rośnie wymagany protokół albo gdy zamyka lukę, do której nie wolno wrócić.

Urządzenie pamięta najwyższą wartość z programów, które na nim wystartowały i zostały. Nowa wersja podnosi ją dopiero po próbie, więc powrót po nieudanym starcie działa zawsze. Obraz starszy od tej wartości urządzenie odrzuca na początku transferu: `TOO_OLD`. Host widzi ją w `Versions` i nie proponuje starszych wersji.

To ochrona w programie. Nie zastępuje blokady w sprzęcie.

## Wektory

`vectors/update/set.bin` (dwa obrazy i lista zmian) i `public_key.bin`. Klucz tych podpisów służy tylko do testów.

## Propozycja na ekranie

Aktualizację można też zacząć na urządzeniu:

1. Host wysyła listę zmian transferem z `FirmwareNotes`, potem `FirmwareOffer`: wersja, czas całej aktualizacji, liczba modułów i nazwa hosta. `fw_version` równe zero wycofuje propozycję.
2. Urządzenie pokazuje ją i wysyła wybór użytkownika: `FirmwareAnswer`.
3. Po `accepted` host zaczyna zwykły przebieg.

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

Starsza wersja z dobrym podpisem też jest przyjmowana, o ile nie jest starsza od najstarszej dozwolonej. O tym, że to starsza wersja, mówi host.

Każdy moduł ma dwie kopie programu. Nowa, która nie wystartuje albo nie porozumie się z `core`, ustępuje poprzedniej: `ROLLED_BACK`. `core` i deck zatwierdzają nową kopię po 10 s pracy, więc `DONE` przychodzi dopiero wtedy.

`FirmwareGoBack` (`FEATURE_GO_BACK`) uruchamia `core` z poprzednim programem, tym z `Versions.previous_fw_version`. Po `OK` urządzenie startuje od nowa.

| Odpowiedź na `FirmwareGoBack` | Kiedy |
|---|---|
| `ON_AIR` | trwa transmisja albo nagranie |
| `BUSY` | trwa aktualizacja albo restart |
| `TOO_OLD` | poprzedni program jest starszy od najstarszej dozwolonej wersji |
| `NOT_FOUND` | w drugiej kopii nie ma całego, podpisanego programu |

Strip niesie w swoim obrazie także firmware fadera i sam go aktualizuje.
