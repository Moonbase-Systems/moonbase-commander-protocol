# Sesja szyfrowana

Każda droga poza kablem niesie kopertę z [envelope.md](./envelope.md) wewnątrz sesji szyfrowanej: WSS w LAN, WebRTC, przekaźnik, Bridge i Bluetooth decka. Sesja jest wszędzie ta sama i kończy się w urządzeniu. Koperta na tych drogach nigdy nie idzie jawnie.

Sesja ma dwie strony: aplikację (Studio albo aplikacja na telefon) i urządzenie. Zaczyna zawsze aplikacja. Transport przenosi komunikaty binarne w kolejności, jeden komunikat sesji na jedną wiadomość transportu.

## Prymitywy

- ECDH na krzywej P-256 z kluczami efemerycznymi, nowymi w każdej sesji.
- HKDF-SHA-256 (RFC 5869). Solą jest sekret uwierzytelniający.
- HMAC-SHA-256 jako potwierdzenie.
- AES-128-GCM z tagiem 128 bitów, osobny klucz na kierunek.

Biblioteki nie mają własnych prymitywów: C korzysta z PSA Crypto, TypeScript z WebCrypto, a Dart z paczki `webcrypto` (BoringSSL).

## Sekret uwierzytelniający

| `auth` | Sekret | Długość |
|---|---|---|
| 1 | token z taga NFC, jednorazowy, ważny 10 s | 16 bajtów |
| 2 | klucz długoterminowy z wcześniejszego parowania | 32 bajty |
| 3 | sekret z kodu QR, jednorazowy | 16 bajtów |

## Zestawienie

Cztery komunikaty, każdy o stałej długości. Pierwszy bajt jest typem. Żaden typ nie ma wartości 1, którą zaczyna się jawna koperta. Wielobajtowe liczby są little-endian, tak jak w kopercie. Klucz publiczny ma postać nieskompresowaną: `0x04`, X, Y, razem 65 bajtów (X i Y big-endian, jak w SEC 1).

**1. Powitanie aplikacji**, 76 bajtów

| Offset | Pole | Rozmiar |
|---|---|---|
| 0 | typ `0x20` | 1 |
| 1 | wersja sesji, teraz `1` | 1 |
| 2 | `auth` z tabeli wyżej | 1 |
| 3 | identyfikator klucza długoterminowego; dla `auth` 1 i 3 same zera | 8 |
| 11 | klucz publiczny aplikacji | 65 |

**2. Powitanie urządzenia**, 67 bajtów

| Offset | Pole | Rozmiar |
|---|---|---|
| 0 | typ `0x21` | 1 |
| 1 | wersja sesji, teraz `1` | 1 |
| 2 | klucz publiczny urządzenia | 65 |

**3. Potwierdzenie aplikacji** i **4. potwierdzenie urządzenia**, po 33 bajty

| Offset | Pole | Rozmiar |
|---|---|---|
| 0 | typ `0x22` (aplikacja) albo `0x23` (urządzenie) | 1 |
| 1 | HMAC | 32 |

### Klucze

`T` to transkrypt: oba powitania w całości, jedno za drugim, razem 143 bajty. `Z` to współrzędna X wspólnego punktu, 32 bajty. `||` oznacza sklejenie bajtów, a napisy są w ASCII, bez zera na końcu.

```
K = HKDF-SHA-256(sól = sekret, IKM = Z, info = "MBS1 KEYS" || T, 64 bajty)

K[0..15]   klucz AES ramek od urządzenia do aplikacji
K[16..31]  klucz AES ramek od aplikacji do urządzenia
K[32..63]  klucz potwierdzenia

potwierdzenie aplikacji  = HMAC-SHA-256(klucz potwierdzenia, "A" || T)
potwierdzenie urządzenia = HMAC-SHA-256(klucz potwierdzenia, "U" || T)
```

### Klucz długoterminowy

Sesja zaczęta tokenem albo sekretem QR jest parowaniem. Daje obu stronom klucz długoterminowy, którym uwierzytelniają się następne sesje:

```
K_LT = HKDF-SHA-256(sól = sekret, IKM = Z, info = "MBS1 LT" || T, 32 bajty)
identyfikator = pierwsze 8 bajtów SHA-256(K_LT)
```

Biblioteka wydaje go dopiero po zgodnym potwierdzeniu. Sesja z `auth` 2 nie tworzy nowego klucza. W przeglądarce klucz jest nieeksportowalnym `CryptoKey`.

### Parowanie po kablu

Kabel jest dowodem bliskości, więc nie ma tu sekretu ani sesji. Obie strony wymieniają klucze publiczne w wiadomościach `PairingOffer` z [messages.md](./messages.md) i wyprowadzają ten sam klucz długoterminowy:

```
K_LT = HKDF-SHA-256(sól = pusta, IKM = Z, info = "MBS1 CABLE" || klucz aplikacji || klucz urządzenia, 32 bajty)
identyfikator = pierwsze 8 bajtów SHA-256(K_LT)
```

1. Aplikacja losuje parę kluczy i wysyła `PairingOffer` ze swoim kluczem i nazwą.
2. Urządzenie losuje swoją parę, zapisuje `K_LT` i odpowiada `OK`, potem `PairingOffer`, `PairingStatus` ze stanem `PAIRED` i `PairingList`.
3. Aplikacja wyprowadza `K_LT` i szuka swojego identyfikatora na liście. Jest tam tylko wtedy, gdy obie strony mają ten sam klucz.

Klucze prywatne giną po wyprowadzeniu. Każde parowanie daje nowy klucz. Aplikacja, która paruje się ponownie, usuwa swój poprzedni wpis przez `PairingRemove`.

#### Parowanie przy ustawionej blokadzie

Gdy na urządzeniu jest ustawiony PIN albo wzór, nowy host paruje się dopiero po wpisaniu obecnego kodu na ekranie urządzenia:

1. Na `PairingOffer` przychodzi od razu `LOCKED`, a po nim `PairingStatus` ze stanem `CONFIRMING`. Urządzenie pyta o kod. Samo `LOCKED`, bez `CONFIRMING`, znaczy, że urządzenie jest zablokowane.
2. Po dobrym kodzie przychodzi `OFFERED` i `seconds_left`. Aplikacja wysyła `PairingOffer` jeszcze raz i parowanie idzie zwykłą drogą. Jeden kod przepuszcza jedno `PairingOffer`.
3. `REJECTED` znaczy, że użytkownik wyszedł z pytania, a `EXPIRED`, że minął czas po dobrym kodzie. Rozłączenie kończy pytanie i zgodę.

Aplikacja, która w tym połączeniu udowodniła swoje parowanie przez `Unlock` z `keep_lock`, nie jest pytana. Po ponownym parowaniu warto to zrobić od razu nowym kluczem: usunięcie poprzedniego wpisu przez `PairingRemove` też wymaga wtedy kodu od niezaufanej aplikacji. W trakcie transmisji albo nagrania odpowiedzią jest `ON_AIR`, a gdy na urządzeniu otwarty jest inny ekran, `BUSY`.

### Kolejność i odmowy

| Strona | Czeka na | Robi |
|---|---|---|
| urządzenie | powitanie aplikacji | wybiera sekret, wysyła powitanie |
| aplikacja | powitanie urządzenia | wyprowadza klucze, wysyła potwierdzenie |
| urządzenie | potwierdzenie aplikacji | sprawdza je, wysyła własne, sesja otwarta |
| aplikacja | potwierdzenie urządzenia | sprawdza je, sesja otwarta |

Pierwsza ramka danych idzie dopiero z otwartej sesji.

- Zły typ, długość, wersja, pole zarezerwowane, klucz spoza krzywej albo niezgodne potwierdzenie kończy zestawianie. Strona kasuje klucze, nie wysyła komunikatu o błędzie i zamyka połączenie. Ponowna próba to nowe połączenie i nowe klucze efemeryczne.
- Aplikacja potwierdza pierwsza. Kto nie zna sekretu, nie dostaje od urządzenia niczego, co pozwala sprawdzać zgadnięte wartości poza połączeniem.
- Urządzenie unieważnia token i sekret QR po pierwszym potwierdzeniu, zgodnym i niezgodnym. W chwili potwierdzenia sekret musi być nadal ważny. Pilnuje tego program urządzenia: biblioteka pyta o ważność parametrem `still_valid` (`stillValid`).
- Gdy urządzenie nie zna identyfikatora albo nie ma ważnego tokenu, odpowiada tak samo, z losową solą, a odmawia przy potwierdzeniu. Odpowiedź nie zdradza, które parowania istnieją.
- Porównanie potwierdzeń i tagów robi biblioteka kryptograficzna, w stałym czasie.

## Ramka sesji

| Offset | Pole | Rozmiar |
|---|---|---|
| 0 | typ `0x40` | 1 |
| 1 | licznik | u64 |
| 9 | szyfrogram, `n` bajtów | `n` |
| 9 + `n` | tag | 16 |

Treścią jawną jest dokładnie jedna cała koperta, od 8 do 4104 bajtów. Ramka ma więc od 33 do 4129 bajtów, o 25 więcej niż koperta. Typ i licznik, czyli pierwsze 9 bajtów, są danymi uwierzytelnianymi.

Wektor inicjujący ma 12 bajtów i nie jest przesyłany:

| Offset | Pole | Rozmiar |
|---|---|---|
| 0 | kierunek: 1 do urządzenia, 2 do aplikacji | u32 |
| 4 | licznik z nagłówka ramki | u64 |

- Licznik każdego kierunku zaczyna się od 0 i rośnie o 1. Ostatnią używaną wartością jest 2⁶⁴ − 2. Potem sesja się zamyka. Licznik nigdy się nie zawija ani nie powtarza.
- Odbiorca przyjmuje tylko licznik większy od ostatnio przyjętego i tylko z poprawnym tagiem. Licznik przesuwa dopiero po poprawnym tagu. Luka jest dozwolona.
- Ramkę powtórzoną, spóźnioną, zmienioną, uciętą albo z innej sesji odbiorca odrzuca bez odpowiedzi. Sesja trwa dalej.
- Zamknięcie połączenia kończy sesję i kasuje jej klucze. Nowe połączenie i zmiana drogi to nowe zestawienie.
- `seq` i CRC koperty zostają bez zmian w środku i nie mają roli w ochronie.

## Biblioteki

| Język | Gdzie | Początek |
|---|---|---|
| C | `c-session/`, osobny komponent ESP-IDF od 6.0 | `mb_commander_session/session.h` |
| TypeScript | `@moonbase/commander-protocol` | `startAppHandshake`, `receiveAppHello`, `startCablePairing` |
| Dart | `moonbase_commander_protocol` | `AppHandshake.start`, `DeviceHandshake.receive`, `CablePairing.start` |

Komponent `c/` nie zależy od `c-session/` ani od PSA Crypto. Kto nie dodaje `c-session/`, nie linkuje sesji.

```ts
const app = await startAppHandshake({ auth: "token", secret });
send(app.hello);
send(await app.answer(await receive()));
const { channel, longTerm } = await app.finish(await receive());

send(await channel.seal(envelope));
const opened = await channel.open(await receive());
if (opened.ok) link.receive(opened.envelope);
```

Żadna funkcja nie zapisuje logów, a błędy podają tylko powód. W C klucze ramek zostają w PSA Crypto, a bufory z sekretami są zerowane. W TypeScript i w Darcie zerowane są własne tablice bajtów. Kopie w środku silnika JavaScript i maszyny Dart zwalnia odśmiecanie pamięci.

## Wektory

`vectors/session/` powstaje razem z resztą przez `pnpm vectors`. Klucze są stałe, publiczne i służą tylko do testów. Para z wektora `token` pochodzi z RFC 5903, rozdział 8.1.

- `token_*`, `long_term_*`, `qr_*`: klucze prywatne, sekret i cztery komunikaty trzech zestawień. Klucz długoterminowy z `token` jest sekretem w `long_term`.
- `cable_*`: klucze prywatne i publiczne obu stron, klucz długoterminowy i jego identyfikator z parowania po kablu.
- `frame_*`: ramki sesji `token`. `frames.txt` podaje kolejność: odbiorca, ramka, wynik (`ok`, `replay`, `tag`, `format`) i koperta, która ma wyjść.

C, TypeScript i Dart odtwarzają te same komunikaty i ramki co do bajtu i odrzucają te same ramki.

## Decyzje

Projekt sesji ustala prymitywy, sól, potwierdzenie i licznik. Te szczegóły nie były w nim zapisane i zostały wybrane tutaj:

1. AES z kluczem 128 bitów. Odpowiada to sile krzywej P-256.
2. Transkrypt to oba powitania w całości, więc obejmuje też wersję, `auth` i identyfikator klucza. Zmiana któregokolwiek bajtu psuje potwierdzenie.
3. Wersja i sposób uwierzytelnienia są jawne w pierwszym komunikacie. Inną wersję strona odrzuca, bez negocjacji.
4. Identyfikator klucza długoterminowego jest jawny i stały. Podsłuchujący rozpozna po nim tę samą parę aplikacji i urządzenia, ale nie pozna klucza.
5. Kolejność bajtów licznika i kierunku jest little-endian, jak w kopercie.
6. Odmowa nie ma komunikatu na łączu. Aplikacja poznaje ją po zamknięciu połączenia.
7. Wartość licznika 2⁶⁴ − 1 jest niedozwolona.
8. Treścią ramki jest tylko cała koperta. Dzielenie ramki na pakiety Bluetooth należy do transportu.

Poza tym dokumentem zostają: transporty, zapis i usuwanie parowań, wydanie tokenu i parowanie kodem na ekranie. Typy od `0x10` do `0x1F` są wolne dla parowania kodem.
