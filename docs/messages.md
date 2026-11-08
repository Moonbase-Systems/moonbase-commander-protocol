# Katalog wiadomości v1

Pakiet `moonbase.commander.v1`, wiadomość `CommanderMessage`, dokładnie jedna gałąź `body`.

`fw_version` to `(major << 16) | minor`. `protocol_version` w `Hello` dla tego katalogu wynosi 1. `key_count` mówi, ile klawiszy obsługuje ten firmware (referencja na stole ma 3). Indeks klawisza w wiadomościach ma zakres 0..8, żeby późniejsza matryca 3×3 nie zmieniła schematu.

Identyfikator kontrolki w profilu:

| Zakres | Kontrolka |
|---|---|
| `0x0000` + indeks | klawisz 0..8 |
| `0x0100` + indeks | enkoder |
| `0x0200` + indeks | fader |
| `0x0300` + indeks | przycisk mechaniczny modułu głównego |

Nowe pole opcjonalne i nowa gałąź `oneof` nie podbijają wersji koperty. Stary odbiorca je pomija. Zmiana znaczenia istniejącego pola podbija `protocol_version` w `Hello`.

## Urządzenie → host

`Hello`. Rola `core` albo `deck`, `device_id` do 16 bajtów, `key_count`, `fw_version`, aktywny tryb łącza, `protocol_version`.

`KeyEvent`. Indeks i `down`.

`EncoderEvent`. Indeks, opcjonalne kliknięcie osi, oraz albo `value` 0..127, albo `delta`.

`FaderEvent`. Indeks, `position` 0..16383, dotyk, utyk.

`PowerVerdict`. Cztery stany: pełna moc, moc z ograniczeniem, wymagany PD, za słaby kontrakt PD. Do tego rodzaj portu (`data` albo `pd`), przyjęty kontrakt w miliwoltach i miliamperach oraz, przy za słabym PD, `min_supply_watts`.

`BatteryStatus`. Procent, stan (rozładowanie, ładowanie, naładowane), `eta_minutes` jako szacunek (zero znaczy brak szacunku), klasa szybkości (wolno, normalnie, szybko). Chwilowego prądu tu nie ma.

`Error`. Kod: zła długość, złe CRC, nieznana wiadomość, zła wersja, niedozwolone w tym trybie. `detail` jest liczbą pomocniczą nadawcy.

## Host → urządzenie

`HelloAck`. `protocol_version` i `accepted`.

`KeyFace`. Indeks, stan graficzny (spoczynek, wciśnięty, aktywny, wyłączony, ostrzeżenie), `icon_id`, podpis do 16 znaków. Pikseli tu nie ma. Firmware rysuje ikonę z flasha.

`ScreenWidgets`. Nazwy aktywnej i następnej sceny, transport (cisza, na żywo, pauza), do ośmiu poziomów 0..127, tryb realizatora, nazwa profilu, skrót werdyktu mocy, skrót baterii, czy bateria jest, aktywne łącze.

`ProfileList`, `ProfileActivate`, `ProfileStore`. Profil ma identyfikator, nazwę do 24 znaków i do 32 mapowań. Mapowanie to identyfikator kontrolki, akcja i parametr (na przykład numer sceny). Akcje: wywołanie sceny, głośność, wyciszenie, start strumienia, stop strumienia, układ ekranu 7 cali, ręczne przejęcie realizatora. Lista niesie do ośmiu profili.

`AssetBegin`. `asset_id`, całkowita długość, CRC-32 treści, nazwa. Kawałki idą ramkami RAW z [envelope.md](./envelope.md). `AssetAbort` przerywa.

`FirmwareUpdateBegin`. Całkowita długość, CRC-32 i `fw_version` obrazu. Kawałki idą tak samo jak asset. `FirmwareUpdateCommit` powtarza CRC-32, gdy host skończył nadawanie.
