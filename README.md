# moonbase-commander-protocol

Kontrakt łącza między Moonbase Commanderem a aplikacjami, przede wszystkim stroną w przeglądarce. Deck jest rolą `deck` w `Hello`, nie osobnym protokołem.

Firmware modułów bierze stąd bibliotekę C, Studio paczkę TypeScript, a aplikacja na telefon paczkę Dart. To repozytorium nie wgrywa niczego do mikrokontrolerów.

## Co jest na drucie

Protobuf opisuje zdarzenia i stan. Koperta USB jest osobno: wersja, flagi, numer, długość, CRC-16 i body. Profile, pliki klawiszy, obrazy z kamer i firmware idą transferem w ramkach surowych, nie polem `bytes`.

Dokumenty:

- [docs/envelope.md](docs/envelope.md) — układ koperty, strumień i transfery
- [docs/messages.md](docs/messages.md) — katalog wiadomości
- [docs/modes.md](docs/modes.md) — Serial, MIDI, Wi-Fi
- [docs/session.md](docs/session.md) — sesja szyfrowana na drogach Wi-Fi i po Bluetooth
- [docs/update.md](docs/update.md) — podpisane firmware i przebieg aktualizacji
- [docs/fader-buddy.md](docs/fader-buddy.md) — ramka I2C płytki FaderBuddy

MIDI Class-Compliant nie używa tego schematu. Tablica projekcji jest w dokumencie trybów.

Poza repozytorium zostają magistrala I2C na pogo i NDEF. Kod ramki FaderBuddy jest w repozytorium jej firmware, tu jest sam opis.

## Układ

- `proto/moonbase/commander/v1/protocol.proto` — źródło wiadomości
- `c/` — komponent ESP-IDF `mb_commander_protocol`, razem z nanopb 0.4.9.1
- `c-session/` — osobny komponent ESP-IDF z sesją szyfrowaną, potrzebuje PSA Crypto
- `ts/` — paczka `@moonbase/commander-protocol`: ramki, łącze z odpowiedziami i transferami (`Link`), limity, a w `@moonbase/commander-protocol/virtual` wirtualny Commander
- `dart/` — paczka `moonbase_commander_protocol`
- `sandbox/` — strona Vite: mały host połączony z wirtualnym Commanderem albo z płytką przez Web Serial
- `vectors/` — wspólne ramki, które C, TypeScript i Dart muszą odtworzyć

## Generowanie

Wymaga `protoc` 36.1, Pythona z pakietem `protobuf` i generatora Darta: `dart pub global activate protoc_plugin 25.1.0`, z `~/.pub-cache/bin` w `PATH`.

```bash
pnpm install
tools/gen.sh
```

Wygenerowane pliki są w repozytorium. Po zmianie `.proto` generuje się je ponownie i uruchamia testy.

Wektory:

```bash
pnpm vectors
```

## Testy

```bash
pnpm test
(cd dart && dart pub get && dart test)
pnpm e2e
```

Sandbox bez płytki: `pnpm dev`, potem http://127.0.0.1:4173.

`pnpm test` puszcza vitest (`ts/`) i testy C (gcc, nanopb, a dla sesji PSA Crypto pobierane przy pierwszym budowaniu), a `dart test` paczkę Dart, na tych samych plikach z `vectors/`. Wszystko naraz: `tools/check-vectors.sh`. Pierwszy `dart test` buduje BoringSSL i trwa około dwóch minut. Potrzebuje CMake i kompilatora C++. Nowa wiadomość bez wektora nie przechodzi testu. Playwright w `pnpm e2e` rozmawia z wirtualnym urządzeniem w przeglądarce, bez płytki.

## Wirtualny Commander

Pełny zestaw bez płytki: `core`, `bay` z deckiem i encoder-deckiem, `master` i cztery stripy `channel`. Trzyma profile, ustawienia i pliki klawiszy oraz odmawia tak jak urządzenie. Działa w przeglądarce i w Node.

```ts
import { VirtualCommander, VirtualWire } from "@moonbase/commander-protocol/virtual";

const device = new VirtualCommander();
const wire = new VirtualWire(device, { onMessage, onTransfer });
wire.host.send({ case: "helloAck", value: { protocolVersion: PROTOCOL_VERSION, accepted: true } }); // po Hello

device.pressKey(control);              // ręka użytkownika
device.detach(uid);                    // wyjęty moduł
device.setPower(PowerState.PD_TOO_WEAK);
wire.fail("toDevice", "damage", 3);    // trzy uszkodzone ramki
wire.unplug();                         // wyjęty kabel
```

Nie udaje sesji szyfrowanej, dróg Wi-Fi, bezprzewodowego decka ani obrazu na ekranach. Bateria, sieci Wi-Fi i diagnostyka mają stałe wartości.

## Paczka TypeScript w innym projekcie

Bez kopiowania, przypięta do wydania:

```bash
pnpm add "github:Moonbase-Systems/moonbase-commander-protocol#v0.11.1&path:/ts"
```

Paczka zawiera źródła `.ts`, więc projekt musi je sam kompilować: w Nuxt `build.transpile`, w Vitest `server.deps.inline`.

## Vendoring do firmware

Skopiować katalog `c/` jako komponent ESP-IDF albo dodać to repozytorium submodule i wskazać `c/` w `EXTRA_COMPONENT_DIRS`. Pinout S3 i P4 zostaje w repozytoriach firmware. Aplikacji do flashowania tu nie ma. Sesja szyfrowana jest osobno w `c-session/` i dodaje się ją tak samo, dopiero gdy jest potrzebna: sam `c/` nie zależy od PSA Crypto. `tests/idf` pokazuje oba komponenty w jednym projekcie i służy do sprawdzenia budowania.

Nanopb jest w `c/third_party/nanopb` (licencja zlib, `LICENSE.txt`). `CommanderMessage` zajmuje około 2,5 KB, a `Profile` około 32 KB. We firmware trzymać je statycznie albo w PSRAM, nie na stosie zadania.

## Świadomie bez licencji

To repozytorium nie ma licencji i jest to decyzja autorów, a nie przeoczenie. Wszelkie prawa zastrzeżone: kod można tu czytać, ale nie wolno go używać, kopiować, zmieniać ani rozpowszechniać bez pisemnej zgody autorów. [Regulamin GitHuba](https://docs.github.com/en/site-policy/github-terms/github-terms-of-service) nadal pozwala oglądać repozytorium i robić jego fork na GitHubie. Kod i paczki innych autorów zachowują swoje licencje.

Nie dodawać pliku `LICENSE` ani nie zmieniać `"license": "UNLICENSED"`. Kontrola `No licence` odrzuca jedno i drugie.
