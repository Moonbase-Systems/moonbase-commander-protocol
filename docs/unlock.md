# Wyjście z trybu sklepowego i zdjęcie blokady bez kodu

Kod wyjścia, PIN i wzór wpisuje się tylko na urządzeniu. Host ma trzy inne drogi. W każdej to urządzenie sprawdza dowód, nigdy host.

1. Host wysyła `Request` z `REQUEST_KIND_UNLOCK_CHALLENGE`, a urządzenie odpowiada `UnlockChallenge`. Bez trybu sklepowego i bez blokady odpowiedzią jest `NOT_ALLOWED`.
2. Host wysyła `Unlock` z jednym dowodem.
3. Po `OK` tryb sklepowy jest wyłączony i przychodzi nowy `DemoState`. Bez trybu sklepowego dowód wyłącza blokadę urządzenia, a zmianę podaje `LockState`.

| Dowód | Kto go ma | Co wysyła host |
|---|---|---|
| `pairing` | sparowana aplikacja | `HMAC-SHA-256(K_LT, "MBS1 UNLOCK" \|\| UID \|\| nonce)` i identyfikator parowania |
| `recovery` | osoba z kodem odzyskiwania | `HMAC-SHA-256(H, "MBS1 UNLOCK" \|\| UID \|\| nonce)` |
| `service` | właściciel po kontakcie z Moonbase | podpis ECDSA P-256 z SHA-256 (r \|\| s, 64 bajty) pod `"MBS1 SERVICE" \|\| UID \|\| service_nonce` |

- `UID` to 8 bajtów z `Hello`. Napisy są w ASCII, bez zera na końcu.
- `K_LT` to klucz długoterminowy z [session.md](./session.md).
- `H = SHA-256(salt || 0x01 || kod)`, gdzie kod to liczba z ośmiu cyfr jako `u32` little-endian. Urządzenie przechowuje tylko `salt` i `H`.
- `nonce` ma 16 bajtów i jest ważny na jedną próbę, do następnego `UnlockChallenge` albo rozłączenia.
- `service_nonce` ma 5 bajtów. Urządzenie pamięta go także po wyłączeniu zasilania i losuje nowy po przyjęciu kodu serwisowego.

| Odpowiedź na `Unlock` | Kiedy |
|---|---|
| `OK` | dowód się zgadza |
| `BAD_VALUE` | dowód się nie zgadza |
| `NOT_FOUND` | urządzenie nie zna tego parowania |
| `BUSY` | trwa przerwa po błędnych kodach; `detail` podaje sekundy do końca |
| `NOT_ALLOWED` | nie ma trybu sklepowego ani blokady, nie było wyzwania, ten program nie zna klucza serwisowego albo `keep_lock` przyszło w trybie sklepowym |

Błędny kod odzyskiwania liczy się do tych samych prób i przerw co kod wpisany na ekranie. Po kodzie odzyskiwania i po kodzie serwisowym urządzenie prosi na swoim ekranie o nowy kod wyjścia. Blokada ma własny kod odzyskiwania i własną `salt`. Po jej zdjęciu ustawia się ją od nowa na urządzeniu.

## Praca przy blokadzie

Sparowana aplikacja może działać dalej, gdy urządzenie jest zablokowane. Dowodzi wtedy parowania, a blokada zostaje:

1. Po `HelloAck` przychodzi `LockState`. Jeśli `kind` nie jest zerem, a `trusted` jest fałszem, host prosi o wyzwanie.
2. Host wysyła `Unlock` z dowodem `pairing` i `keep_lock = true`. Dowód to `HMAC-SHA-256(K_LT, "MBS1 TRUST" || UID || nonce)`, więc dowód zaufania nie zdejmie blokady ani na odwrót. Inny dowód z `keep_lock` to `BAD_VALUE`.
3. Po `OK` przychodzi `LockState` z `trusted = true`. Zaufanie trwa do rozłączenia i do usunięcia tego parowania.

## Kod serwisowy

Urządzenie pokazuje wyzwanie jako kod QR z tekstem:

```
MOONBASE SERVICE
SN E661-38A4-07C2-91B3
KOD 7Q2M-K4XD
```

`SN` to UID szesnastkowo. `KOD` to `service_nonce` w alfabecie Crockford Base32 (`0-9A-HJKMNP-TV-Z`), od najstarszego bitu. Odpowiedź Moonbase to podpis w base64url bez dopełnienia, 86 znaków.

## Biblioteki

TypeScript (`unlock.ts`) i Dart (`unlock.dart`) liczą dowody i czytają odpowiedź serwisową. Wspólne przykłady są w `vectors/unlock/`. Klucze w nich służą tylko do testów.
