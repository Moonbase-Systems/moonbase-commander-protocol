# Koperta strumienia

Protobuf nie jest ramką USB. Na drucie leży koperta, a w niej albo zakodowany `CommanderMessage`, albo surowy kawałek treści transferu.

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

`seq` jest numerem ramki nadawcy. Każda strona liczy własny ciąg. Odbiorca nie sortuje po nim w tej wersji. Pole nie jest licznikiem sesji szyfrowanej. 16 bitów zawinęłoby się po 65 536 ramkach i powtórzyło wektor inicjujący AES-GCM. Sesja po Wi-Fi i Bluetooth niesie więc własny 64-bitowy licznik w nagłówku ramki sesji, a koperta, razem z `seq` i CRC, jest jej zaszyfrowaną treścią ([session.md](./session.md)).

CRC-16/CCITT-FALSE (wielomian `0x1021`, stan początkowy `0xFFFF`, bez odbicia i bez xor na końcu) liczy się z `version`, `flags`, `seq`, `length` i `body`. Pole `crc16` do rachunku nie wchodzi. Sprawdzian dla ASCII `123456789` to `0x29B1`.

`length` nie może przekroczyć 4096. To limit jednej ramki, nie całej treści.

## Strumień

USB CDC jest strumieniem bajtów bez granic ramek. Odbiorca składa z niego koperty. Po złym nagłówku albo złym CRC odrzuca jeden bajt i szuka następnej ramki, więc uszkodzona ramka nie blokuje łącza.

Szum może wyglądać jak nagłówek długiej ramki i zasłonić dobre ramki za nim. Dlatego po 200 ms ciszy odbiorca uznaje niedokończoną ramkę za szum i szuka dalej za jej pierwszym bajtem. Nadawca wysyła ramkę w jednym kawałku, bez przerw.

Gotowe klasy: `mb_stream_t` w C, `FrameStream` w TypeScript i w Darcie.

## Body surowe

Duża treść nie wchodzi do pola `bytes` w nanopb. Idzie transferem: `TransferBegin`, ramki `RAW`, `TransferEnd`.

Body ramki `RAW`:

| Offset | Pole |
|---|---|
| 0 | `transfer_id` u16, ten sam co w `TransferBegin` |
| 2 | u16, zawsze zero |
| 4 | `offset` u32, miejsce tego kawałka w całej treści |
| 8 | treść, reszta body, do 4088 bajtów |

Numer transferu pozwala przeplatać kilka treści: obraz z kamery nie czeka na koniec GIF-a.

1. Nadawca wysyła `TransferBegin` z długością, CRC-32 (ISO-HDLC, jak w zlib) i opisem treści. Odbiorca odpowiada `TransferProgress` z oknem albo `Result` z odmową.
2. Nadawca wysyła kawałki po kolei. Bez potwierdzenia może być w drodze najwyżej jedno okno.
3. Odbiorca wysyła `TransferProgress` z liczbą bajtów odebranych bez luki. Po luce nadawca wraca do tego miejsca. Powtórzony kawałek odbiorca pomija, ale gdy sięga on do końca odebranych bajtów, wysyła `TransferProgress` jeszcze raz: poprzedni zginął.
4. Po ostatnim bajcie odbiorca sprawdza CRC-32, zapisuje treść i wysyła `TransferEnd` z wynikiem. Każda strona może przerwać transfer przez `TransferEnd` z `ABORTED`.

Długość, kolejność i CRC-32 sprawdza `mb_transfer_t` w C i `TransferReceiver` w TypeScript i w Darcie.

W TypeScript cały przebieg, z oknem, powtórzeniem i limitem czasu, prowadzi `Link`. Numery transferów hosta są nieparzyste, a urządzenia parzyste, więc obie strony nadają naraz bez kolizji. Gdy zginie `TransferEnd`, nadawca powtarza `TransferBegin` albo ostatni kawałek, a odbiorca odsyła zapamiętany wynik.
