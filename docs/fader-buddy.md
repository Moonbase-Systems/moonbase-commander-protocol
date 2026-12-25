# Ramka I2C płytki FaderBuddy

Płytka FaderBuddy (ATtiny1616) jest urządzeniem I2C pod adresem `0x20`, ze zworkami do `0x27`. Od protokołu v6 (firmware 2.0) każdy dostęp do rejestru to ramka żądania i ramka odpowiedzi, obie z numerem i CRC-16. To inna ramka niż [koperta](./envelope.md) USB: liczby są tu big-endian, a CRC liczy się też z adresu.

Firmware jest w [Moonbase-Systems/FaderBuddy](https://github.com/Moonbase-Systems/FaderBuddy). Układ ramki i strona hosta w C są tam w `firmware/src/shared/i2c_frame.h`, a mapa rejestrów w `firmware/src/shared/i2c_data.h`.

## Układ

Żądanie zapisuje host, odpowiedź odczytuje host. Układ jest ten sam.

| Offset | Pole | Rozmiar |
|---|---|---|
| 0 | `type` | u8 |
| 1 | `seq` | u8 |
| 2 | `len` | u8, długość `data`, do 64 |
| 3 | `data` | `len` bajtów |
| 3 + `len` | `crc16` | u16, starszy bajt pierwszy |

Ramka ma od 5 do 69 bajtów. Za końcem odpowiedzi płytka oddaje `0xFF`, więc host może odczytać więcej bajtów, niż ma ramka.

CRC-16/CCITT-FALSE (wielomian `0x1021`, stan początkowy `0xFFFF`, bez odbicia i bez xor na końcu, `123456789` daje `0x29B1`) liczy się kolejno z:

1. bajtu adresu takiego jak na drucie: `adres << 1` w żądaniu, `adres << 1 | 1` w odpowiedzi,
2. `type`, `seq`, `len` i `data`.

Adres w rachunku odrzuca ramkę dla innej płytki, a bit R/W żądanie odczytane jako odpowiedź.

Przykład dla adresu `0x20`, odczyt pozycji docelowej warstwy 5 (wynik `0xC8`):

```
zapis   1e 0e 01 05 c1 0c
odczyt  9e 0e 01 c8 be 84
```

## Odpowiedź

- `type` odpowiedzi to `type` żądania z ustawionym bitem 7 (`0x80`), a `seq` jest przepisany.
- Odmowa ma `type` równy `0xFF` i jeden bajt `data` z powodem. Host, który czeka na pustą odpowiedź, odczytuje więc 6 bajtów, żeby zmieściła się odmowa.
- Na żądanie ze złą długością albo złym CRC nie ma odpowiedzi: odczyt daje same `0xFF`.

| Powód | Znaczenie |
|---|---|
| `1` | nieznane żądanie |
| `2` | zła długość `data` |
| `4` | teraz nie można: fader jest w ręce użytkownika albo ma błąd |
| `5` | wartość poza zakresem, na przykład warstwa większa niż 7 |

## Powtórzenia

1. Host daje każdemu nowemu żądaniu następny `seq`, modulo 256. Pierwszy po starcie jest losowy, bo płytka może jeszcze pamiętać odpowiedź sprzed restartu hosta.
2. Gdy brakuje ACK albo odpowiedź ma zły CRC, `seq`, `type` lub `len`, host wysyła te same bajty jeszcze raz. Razem najwyżej 3 próby.
3. Płytka pamięta `seq` i CRC ostatniego dobrego żądania oraz odpowiedź na nie. To samo żądanie odebrane drugi raz nie jest wykonywane, płytka oddaje zapamiętaną odpowiedź. Uszkodzone żądanie tej pamięci nie zmienia.

Dlatego powtórzenie jest bezpieczne także dla poleceń, które działają raz, jak samokalibracja. Po trzech nieudanych próbach host nie wie, czy polecenie się wykonało.

## Żądania

Typy `0x01`–`0x0F` są wspólne dla urządzeń z tą ramką:

| `type` | Nazwa | `data` | Odpowiedź |
|---|---|---|---|
| `0x01` | `STOP` | brak | pusta |
| `0x02` | `ECHO` | 0–64 bajty | te same bajty |

`STOP` wyłącza silnik do następnego ruchu albo samokalibracji, razem z haptyką, i kasuje ruch czekający w kolejce. Można go zapisać jako general call (adres `0x00`, CRC z bajtem adresu `0x00`). Zatrzymuje wtedy wszystkie płytki na magistrali naraz i nie ma odpowiedzi.

Pozostałe typy to rejestry: `type` = numer rejestru + `0x10`.

| `type` | Rejestr | `data` odczytu | Odpowiedź | `data` zapisu |
|---|---|---|---|---|
| `0x10` | `VERSION` | brak | u8 | |
| `0x11` | `STATE` | brak | u32 | |
| `0x13` | `UPTIME` | brak | u32, ms | |
| `0x14` | `CAL_TOUCH` | | | brak |
| `0x15` | `CLEAR_ERROR` | | | brak |
| `0x16` | `TOUCH_RAW` | brak | u16 | |
| `0x17` | `SELF_CAL` | | | brak |
| `0x18` | `SERIAL` | brak | 10 bajtów | |
| `0x19` | `TOUCH_DELTA` | brak | i16 | |
| `0x1A` | `TOUCH_REF` | brak | u16 | |
| `0x1B` | `TOUCH_RECAL` | brak | u16 | |
| `0x1D` | `ACTIVE_LAYER` | brak | u8 | warstwa |
| `0x1E` | `LAYER_TARGET` | warstwa | u8, pozycja | warstwa, pozycja, opcjonalnie prędkość |
| `0x1F` | `LAYER_HAPTIC_CONFIG` | warstwa | u16 | warstwa, u16 |
| `0x21` | `FW_VERSION` | brak | u16, `major << 8 \| minor` | |
| `0x22` | `MOTOR_CAL` | brak | 12 bajtów | |

Odpowiedź na zapis jest pusta. Potwierdza przyjęcie polecenia, a nie koniec ruchu, ten widać w `STATE`. Zapisy mogą iść jeden po drugim bez przerwy: każda warstwa ma własne miejsce na pozycję, prędkość i haptykę, a dla tej samej warstwy liczy się ostatni zapis.

Z powodem `4` płytka odmawia:

- zapisu `LAYER_TARGET` dla aktywnej warstwy, gdy użytkownik trzyma fader,
- zapisu `LAYER_TARGET` dla aktywnej warstwy, zmiany warstwy i `SELF_CAL`, gdy `STATE` pokazuje błąd, aż do `CLEAR_ERROR`.

Odmowa jest odpowiedzią na dany `seq`. Kolejna próba to nowe żądanie z następnym `seq`.

Typy `0x70`–`0x72` to rejestry pomiarowe, których firmware produkcyjny nie ma.

## Dostęp bez ramki

Trzy dostępy działają bez ramki, tak samo w każdym firmware. Dzięki nim host rozpoznaje płytkę i aktualizuje jej firmware bez względu na wersję protokołu.

Brak CRC jest tu celowy i ma zostać. Oryginalny firmware FaderBuddy ([scottbez1/FaderBuddy](https://github.com/scottbez1/FaderBuddy)) nie jest nasz i nie ma w tych dostępach CRC, a host musi umieć wgrać nasz firmware na fader z oryginalnym.

| Zapis | Odczyt | Znaczenie |
|---|---|---|
| `00` | 1 bajt | wersja protokołu: `5` bez ramek, `6` z ramkami, `0xB0` bootloader bez działającej aplikacji |
| `11` | 2 bajty | `FW_VERSION`, `0xFFFF` w firmware 1.0 |
| `10 B0 07 10 53` | | przejście do bootloadera |

Host zaczyna od odczytu wersji protokołu. Ten odczyt nie ma CRC, więc wersję 6 host może potwierdzić ramką `VERSION`. Każdy inny zapis bez ramki płytka z protokołem v6 pomija, a odczyt po nim daje `0xFF`. Bootloader ma własne polecenia i własny CRC-16, opisane w [ABOUT_I2C_BOOTLOADER.md](https://github.com/Moonbase-Systems/FaderBuddy/blob/moonbase/ABOUT_I2C_BOOTLOADER.md).

Protokół v5 miał te same rejestry bez ramek: zapis `[rejestr, dane]` i odczyt samej wartości, bez CRC. Host dla v5 nie odczyta stanu płytki z v6, dlatego najpierw aktualizuje się hosta.
