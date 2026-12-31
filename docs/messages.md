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

`Hello` wysyła urządzenie: rola, UID, nazwa, wersja, łącze, wersja protokołu i `features`: co urządzenie umie ponad pierwsze wiadomości. Starszy program po cichu pomija pole, którego nie zna, więc host pokazuje taką funkcję dopiero, gdy jest na liście. Host odpowiada `HelloAck` z czasem. Potem urządzenie wysyła `Inventory`, `ProfileList`, `PowerStatus` i `KeyPage`, a host pełny stan.

Urządzenie powtarza `Hello` co sekundę, aż host odpowie. Host wysyła `Ping` co 2 s. Po 5 s bez żadnej ramki urządzenie uznaje, że hosta nie ma, i zaczyna od `Hello`.

`Ping` mierzy opóźnienie łącza. Odbiorca odsyła ten sam numer z `reply = true`.

## Spis zestawu

`Inventory` podaje wszystkie moduły: typ, stan, krawędź, pozycję od ekranu, wersję i liczbę elementów. Moduł we wnęce ma też UID modułu `bay` i numer wnęki. `chain_broken` oznacza urwany łańcuch.

`Versions` podaje dla każdego modułu wersję programu, commit i czas buildu, wersję w drugiej kopii, najstarszą dozwoloną i tę, której potrzebuje `core`. Moduł starszy od `needed_fw_version` jest do aktualizacji. Strip dodaje wersję i protokół FaderBuddy, `core` wersję radia. Wiadomość przychodzi po `HelloAck`, po każdej zmianie zestawu i na `Request`. Pola równe zero urządzenie jeszcze nie zna.

`ModuleEvent` zgłasza jeden moduł po wpięciu, wypięciu, zmianie stanu albo awarii. `Identify` każe modułowi mrugać.

## Zdarzenia elementów

- `KeyEvent`: wciśnięcie i puszczenie, z numerem strony. `held` przychodzi raz, gdy minie czas przytrzymania z mapowania.
- `EncoderEvent`: `delta` ze znakiem i stan przycisku osi.
- `FaderEvent`: pozycja 0..16383 i dotyk. Utyk jest awarią modułu, nie zdarzeniem fadera.

`KeyPage` mówi, która strona klawiszy jest widoczna. Host wysyła obrazy tylko z kamer tej strony, a przy `visible = false` żadnych.

## Stan z hosta

- `StateUpdate`: do 32 elementów naraz. Klawisz ma stan i znak „kamera na Programie”, enkoder wartość 0..127 i styl pierścienia, fader pozycję i wyciszenie. `text` trafia na nakładkę wartości. Brak `color` oznacza kolor z mapowania.
- `SessionState`: scena na Programie i następna, transmisja i nagranie z czasem, realizator z powodem i odliczaniem, do ośmiu kanałów. `stream` i `recording` mówią zawsze o prawdziwym wyjściu. `rehearsal` to próba z samouczka: nic nie wychodzi, a urządzenie pokazuje ją jako próbę i niczego przez nią nie zamyka. Host wysyła to pole tylko w krokach, które uczą wyjścia. Starsze urządzenie widzi wtedy spoczynek.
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

`BRIGHTNESS` ustawia wartość `number` (0–100): jasność, a przy włączonym automacie czułość. Klawisz bez własnego podpisu nazywa się wtedy tak, jak to, co zmienia. `BRIGHTNESS_AUTO_TOGGLE` włącza i wyłącza automat. Po obu urządzenie wysyła `Settings`.

`KeyFace` opisuje klawisz decka: ikona, animowana ikona, GIF, obraz z kamery albo tekst. `file_off` i `file_on` wskazują pliki dla stanu spoczynku i aktywnego.

Pauzy transmisji nie ma w akcjach, bo Studio jej nie wysyła.

## Transfery

Przebieg opisuje [envelope.md](./envelope.md). `TransferBegin` mówi, co jedzie:

| Treść | Kierunek | Uwagi |
|---|---|---|
| `KeyFile` | host → urządzenie | JPEG albo GIF 128×128, do 1 MB. `id` to pierwsze 8 bajtów SHA-256 treści, więc ten sam plik idzie raz. Animowana ikona to jednobarwny GIF, kolor nadaje firmware. |
| `ProfileWrite` | oba | Treścią jest `Profile`. Z `temporary` profil działa od razu, nie jest zapisywany i znika razem z projektem demo albo samouczka. |
| `CameraStill` | host → urządzenie | JPEG 128×128, tylko w RAM. |
| `FirmwareImage` | host → urządzenie | Obraz dla typu modułu, z podpisem. |
| `FirmwareNotes` | host → urządzenie | Treścią jest `ReleaseNotes`, z podpisem. |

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
- `Settings.start_style`, `deck_start`, `fader_sweep`, `start_sound`, `reduce_motion`: wygląd i dźwięk startu. Zapisany `start_sound` urządzenie od razu odtwarza, jeśli dźwięki są włączone.
- `Settings.key_captions`: pasek z podpisami sześciu klawiszy przy górnej krawędzi ekranu 7". Zawsze (domyślnie), na chwilę po zmianie podpisów i po pociągnięciu palcem w dół od górnej krawędzi, albo nigdy. Bez paska reszta ekranu ma więcej miejsca.
- `Settings.brightness_auto`, `brightness_sensitivity`, `brightness_percent`: automat dobiera jasność czujnikiem światła, a czułość (0–100, fabrycznie 50) przesuwa jego krzywą: 0 to połowa jasności, 100 dwa razy więcej. `brightness_percent` to jasność przy wyłączonym automacie i nie zmienia się razem z nim.
- `Settings.hints`: samouczek przy pierwszym uruchomieniu i karty nowych modułów. `demo_content` i `demo_sound`: co włącza skrót na klawiszach.
- `FaderCalibrate`: `OK` znaczy, że fader czeka na swoją kolej, a nie że skończył. Można wysłać wszystkie naraz: rusza ich tyle, na ile pozwala zasilanie. `ON_AIR` na antenie, `BUSY` w czasie aktualizacji, `NOT_ALLOWED` bez zasilania dla silników, `NOT_FOUND` bez faderu.
- `FactoryReset`: trzy zakresy do wyboru, ustawienia, profile (poza fabrycznym, razem z plikami klawiszy) i parowania razem z trybem sklepowym i jego kodami. Blokada zostaje, bo zdejmuje ją tylko jej kod albo dowód z [unlock.md](./unlock.md). Bez żadnego zakresu `BAD_VALUE`. Potem urządzenie startuje od nowa. Program i UID zostają. Na antenie `ON_AIR`, w czasie aktualizacji `BUSY`.
- `FactoryReset.decks` (`FEATURE_RESET_DECKS`): te same zakresy znikają też z każdego decka, który siedzi w bayu. Decki idą pierwsze, a `core` kasuje swoje dopiero po ich odpowiedzi, więc `Result` przychodzi po najwyżej 10 s i host musi na niego dłużej czekać (`RESET_DECKS_TIMEOUT_MS`). Każdy kod inny niż `OK` znaczy, że `core` zostaje bez zmian. `detail` mówi, ile decków jest już skasowanych.

| Odpowiedź na `FactoryReset` z `decks` | Kiedy |
|---|---|
| `NOT_FOUND` | w bayu nie ma decka, który odpowiada; nic nie jest skasowane |
| `FAILED` | deck odmówił, wyjęto go albo milczał 10 s |
| `ON_AIR`, `BUSY` z `detail` 0 | odmowa od razu |
| `ON_AIR`, `BUSY` z `detail` > 0 | transmisja, nagranie albo aktualizacja zaczęły się w czasie czekania; skasowane są tylko decki |

- `WifiScan`, `WifiJoin`, `WifiForget`, `WifiStatus`, `RouteSettings`. `WifiJoin` niesie hasło, więc jest dozwolone tylko po kablu i w sesji szyfrowanej. Urządzenie nigdy nie odsyła hasła.
- `PairingOffer`: klucz publiczny P-256 i nazwa, tylko po kablu, w obu kierunkach. Przebieg i klucz opisuje [session.md](./session.md). Urządzenie odmawia przez `BAD_VALUE` (zły klucz), `NO_SPACE` (jest już 8 parowań) albo `NOT_ALLOWED` (łącze inne niż kabel). Urządzenie z blokadą pyta najpierw o jej kod (session.md, „Parowanie przy ustawionej blokadzie”). `PairingStatus` podaje stan i czas do końca. `PairingList` i `PairingRemove` służą do przeglądania i usuwania parowań.

**Kod przed krytycznymi poleceniami** (`FEATURE_LOCK_CODE`): gdy na urządzeniu jest ustawiona blokada, także otwarta, `FactoryReset`, `FirmwareGoBack` i `PairingRemove` wymagają obecnego PIN-u albo wzoru, wpisanego na ekranie urządzenia. Zaufany host (`trusted` w `LockState`) nie jest pytany.

1. Na polecenie przychodzi od razu `LOCKED`, a po nim `LockCodeStatus` ze stanem `ASKED`. Ekran urządzenia mówi, co chce zrobić host. Samo `LOCKED`, bez `ASKED`, znaczy, że urządzenie jest zablokowane albo w trybie sklepowym.
2. Po dobrym kodzie przychodzi `RIGHT` i `seconds_left`. Host wysyła to samo polecenie jeszcze raz, z tymi samymi polami, i dostaje zwykłą odpowiedź. Jeden kod przepuszcza jedno polecenie, a inne pyta od nowa.
3. `CANCELLED` znaczy, że użytkownik wyszedł z pytania albo nikt nie dotknął ekranu przez 30 s, a `EXPIRED`, że minął czas po dobrym kodzie. Zły kod i przerwa po kilku złych kodach nie zmieniają stanu: pytanie zostaje na ekranie. Rozłączenie kończy pytanie i zgodę.

Polecenie, które i tak byłoby odrzucone, dostaje swoją zwykłą odmowę bez pytania. W trakcie transmisji albo nagrania odpowiedzią jest `ON_AIR`, a gdy na urządzeniu otwarty jest inny ekran albo inne pytanie, `BUSY`.

## Demo i samouczek

`DemoStart` i `DemoStop` działają tak samo jak wybór na ekranie. `DemoState` mówi, co gra: treść, scena pokazu, krok przewodnika, dźwięk i blokada. Przychodzi po `HelloAck` i po każdej zmianie.

| Odpowiedź na `DemoStart` | Kiedy |
|---|---|
| `ON_AIR` | trwa transmisja albo nagranie |
| `NOT_FOUND` | pokaz albo plac zabaw, a przy `core` nie ma modułów |
| `NOT_ALLOWED` | tryb sklepowy bez ustawionego kodu wyjścia |
| `LOCKED` | tryb sklepowy już działa |
| `BUSY` | urządzenie jest w trakcie startu, konfiguracji albo aktualizacji |

`DemoControl` (`FEATURE_DEMO_CONTROL`) prowadzi demo, które trwa: `scene` wybiera scenę pokazu, `play` przechodzi z pokazu do placu zabaw, `faders` mówi, co na placu zabaw robią pozostałe fadery (za ręką, lustro, osobno), a `next` to następny krok przewodnika, od razu, bez czekania na ruch ręki. Bez demo albo przy innej treści odpowiedź to `NOT_ALLOWED`. `DemoState.faders` podaje bieżące zachowanie faderów, tylko na placu zabaw.

W czasie demo urządzenie nie wysyła zdarzeń swoich elementów, więc nic nie zmienia sesji hosta. Wysyła za to `StateUpdate` z tym, co pokazują fadery, pierścienie i klawisze modułu Enkodery, do 10 razy na sekundę, żeby obraz zestawu u hosta ruszał się razem z nim. Klawiszy modułu głównego i decka w nim nie ma: o nich mówi `DemoState`, więc sam moduł główny nie wysyła w demo żadnego `StateUpdate`. Gdy rusza transmisja albo nagranie, demo kończy się samo. Po każdym końcu demo host wysyła pełny stan jeszcze raz.

**Projekt hosta.** Treść `DEMO_CONTENT_SESSION` i trzy kroki samouczka (`LIVE_SCENE`, `LIVE_MIX`, `LIVE_OUTPUT`) potrzebują projektu w Studio:

1. Urządzenie wysyła `ProjectRequest` z `open = true`.
2. Host odkłada projekt użytkownika, otwiera swój i odpowiada `ProjectStatus`: `OPENING`, `READY` albo `REFUSED`. Prawdziwe wyjście w tym projekcie jest wyłączone. Projekt dobiera do modułów z `Inventory`.
3. Host wysyła profil transferem z `temporary`. Bez otwartego projektu dostaje `NOT_ALLOWED`. Od tej chwili zdarzenia elementów idą do hosta jak zwykle.
4. Na końcu urządzenie wysyła `open = false`, a host przywraca projekt i odpowiada `CLOSED`. Profil użytkownika wraca w urządzeniu sam.

`TourState` podaje temat, numer kroku i ich liczbę. Zależą od podłączonych modułów i hosta. `TourStop` od hosta kończy samouczek tak samo jak start transmisji: projekt hosta się zamyka, a `TourState` podaje temat 0. Bez samouczka odpowiedź to też `OK`.

`TourStart` (`FEATURE_TOUR_START`) zaczyna samouczek na ekranie urządzenia: z `whole` całość, bez niego tylko klawisze `core` i rozdziały podłączonych modułów. `ON_AIR` na antenie, `BUSY` w czasie demo, aktualizacji i poza zwykłym ekranem.

W `LIVE_OUTPUT` użytkownik zaczyna i kończy transmisję na próbę. Tymczasowy profil ma do tego klawisz na module głównym. Krok jest zaliczony, gdy `rehearsal.stream` przejdzie w `LIVE`, a potem w `IDLE`. Gdy pole zniknie wcześniej, krok jest przerwany. Numer tematu nie mówi o kolejności, podaje ją `step`.

**Samouczek hosta.** Gdy samouczek prowadzi Studio, a uczy w nim klawiszy, wysyła `ProjectOffer` z `PROJECT_KIND_TOUR` i `open = true`. Po `OK` wolno mu wysłać tymczasowy profil. `open = false` albo rozłączenie oddaje profil użytkownika.

| Odpowiedź na `ProjectOffer` z `open = true` | Kiedy |
|---|---|
| `ON_AIR` | trwa transmisja albo nagranie |
| `BUSY` | urządzenie ma własne demo albo samouczek, jest w trakcie startu, konfiguracji albo aktualizacji |
| `LOCKED` | tryb sklepowy albo blokada, także dla zaufanego hosta |
| `BAD_VALUE` | inny rodzaj projektu |

Gdy kończy urządzenie (prawdziwa transmisja albo nagranie, własne demo lub samouczek, wybór profilu), wysyła `ProjectRequest` z `open = false`, a host odpowiada `ProjectStatus` z `CLOSED`. Host, któremu starsze urządzenie odmówi, prowadzi samouczek bez klawiszy.

**Tryb sklepowy** to demo z blokadą. Zaczyna się tylko wtedy, gdy na urządzeniu ustawiono kod wyjścia (`shop_code_set`). Samego kodu nie niesie żadna wiadomość. W tym trybie zmiany ustawień, profili, plików, parowań, sieci i firmware oraz `DemoStop`, `DemoControl`, `TourStart` i `LockChange` dostają `LOCKED`, a odczyt działa dalej. Transmisja i nagranie wstrzymują treść, ale nie zdejmują blokady, bo o nich mówi host. Blokada trwa do wyjścia kodem, także po zaniku zasilania i restarcie: urządzenie startuje wtedy z tą samą treścią i od pierwszego `DemoState` podaje `shop_mode`. `UnlockChallenge` i `Unlock` zdejmują blokadę bez kodu wyjścia: sparowaną aplikacją, kodem odzyskiwania albo kodem serwisowym. Opisuje to [unlock.md](./unlock.md).

## Blokada urządzenia

`LockState` podaje rodzaj blokady (PIN albo wzór), czas bez użycia do zablokowania i to, czy urządzenie czeka teraz na kod. Przychodzi po `HelloAck`, po każdej zmianie i na `REQUEST_KIND_LOCK`. Blokadę ustawia się tylko na urządzeniu i żadna wiadomość nie niesie jej kodu.

`LockChange` (`FEATURE_LOCK_CHANGE`) zmienia ustawioną blokadę: `now` zamyka urządzenie od razu, a `minutes` zmienia czas bez użycia (1, 5, 15, 60 albo 0, czyli tylko ręcznie). Czas przyjmuje się tylko od zaufanego hosta (`trusted`), bo dłuższy osłabia blokadę; inny host dostaje `NOT_ALLOWED`. Bez blokady odpowiedź to `NOT_FOUND`, a `now` na antenie dostaje `ON_AIR`, w czasie demo `BUSY`. Blokady nie można tak ustawić ani zdjąć.

Zablokowane urządzenie nie wysyła zdarzeń swoich elementów, a ruszony fader wraca na miejsce. Host bez zaufania (`trusted`) dostaje `LOCKED` na zmiany ustawień, profili, plików, parowań, sieci, firmware, demo i blokady oraz na `TourStart`. Odczyt, `StateUpdate`, `SessionState` i `Levels` działają dalej, bo mówią urządzeniu tylko, co ma pokazać. Tryb sklepowy ma pierwszeństwo: w nim urządzenie nie jest zablokowane, a `Unlock` dotyczy trybu sklepowego.

## Diagnostyka

`DeviceLog`: przyczyna ostatniego startu, liczba startów po awarii i powrotów do poprzedniej wersji, ostatni nieudany test startowy i ostatni test sprzętu. Bez danych sesji, haseł i nazw sieci.

`Diagnostics`: czas pracy, wolna pamięć, liczniki ramek i błędów CRC, także dla magistrali każdego modułu.
