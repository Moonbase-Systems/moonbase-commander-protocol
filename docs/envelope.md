# Koperta strumienia

Protobuf nie jest ramką USB. Na drucie leży koperta, a w niej albo zakodowany `CommanderMessage`, albo surowy kawałek assetu albo firmware.

Wielobajtowe liczby są little-endian. Długość ramki to dokładnie 8 + `length`. Nadmiarowe bajty za ramką są błędem długości. Bufor krótszy niż nagłówek albo krótszy niż zapowiedziany `length` jest ramką uciętą.

| Offset | Pole | Rozmiar |
|---|---|---|
| 0 | `version` | u8, teraz `1` |
| 1 | `flags` | u8 |
| 2 | `seq` | u16 |
| 4 | `length` | u16, długość `body` |
| 6 | `crc16` | u16 |
| 8 | `body` | `length` bajtów |

`flags` bit 0 (`0x01`) oznacza body surowe (`RAW`). Bit wyzerowany oznacza body Protobuf (`PROTO`). Pozostałe bity są zarezerwowane i w wersji 1 muszą być zerem. Ustawiony bit zarezerwowany jest odrzucany jak zła wersja, żeby stary odbiorca nie połknął ramki, której nie rozumie.

`seq` jest numerem ramki nadawcy. Każda strona liczy własny ciąg. Odbiorca nie sortuje po nim w tej wersji. Pole nie jest licznikiem sesji szyfrowanej. 16 bitów zawinęłoby się po 65 536 ramkach i powtórzyło wektor inicjujący AES-GCM. Sesja po Wi-Fi i Bluetooth niesie więc własny 64-bitowy licznik w nagłówku ramki sesji, a koperta, razem z `seq` i CRC, jest jej zaszyfrowaną treścią ([modes.md](./modes.md)).

CRC-16/CCITT-FALSE (wielomian `0x1021`, stan początkowy `0xFFFF`, bez odbicia i bez xor na końcu) liczy się z `version`, `flags`, `seq`, `length` i `body`. Pole `crc16` do rachunku nie wchodzi. Sprawdzian dla ASCII `123456789` to `0x29B1`.

`length` nie może przekroczyć 4096. To limit jednej ramki, nie całego assetu.

## Body surowe

Duży GIF i obraz firmware nie wchodzą do pola `bytes` w nanopb. Najpierw idzie mała wiadomość Protobuf (`AssetBegin` albo `FirmwareUpdateBegin`) z identyfikatorem, całkowitą długością i CRC-32 treści. Potem ramki `RAW`, w kolejności.

Body ramki `RAW`:

| Offset | Pole |
|---|---|
| 0 | `offset` u32, miejsce tego kawałka w całym pliku |
| 4 | treść, reszta body |

`AssetAbort` przerywa transfer. `FirmwareUpdateCommit` zamyka wgrywanie, gdy odbiorca złożył plik i CRC-32 się zgadza. CRC-32 jest polem wiadomości. Ta biblioteka go nie liczy.

Ikona w zwykłej pracy to `icon_id` w `KeyFace`. Asset schodzi na urządzenie tylko wtedy, gdy tej ikony jeszcze nie ma we flashu.
