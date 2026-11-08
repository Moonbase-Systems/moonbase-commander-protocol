# moonbase-commander-protocol

Kontrakt łącza między Moonbase Commanderem a aplikacjami, przede wszystkim stroną w przeglądarce. Deck jest rolą `deck` w `Hello`, nie osobnym protokołem.

To jest zakres CMD-8. Firmware trzech klawiszy (CMD-10) i firmware ekranu 7 cali (CMD-11) biorą stąd bibliotekę C. Strona hosta bierze paczkę TypeScript. To repozytorium nie flashuje MCU i nie zawiera mostka Rust.

## Co jest na drucie

Protobuf opisuje zdarzenia i stan. Koperta USB jest osobno: wersja, flagi, numer, długość, CRC-16 i body. Duży asset i kawałek firmware idą ramką surową, nie polem `bytes`.

Dokumenty:

- [docs/envelope.md](docs/envelope.md) — układ koperty i body surowe
- [docs/messages.md](docs/messages.md) — katalog v1
- [docs/modes.md](docs/modes.md) — Serial, MIDI, Wi-Fi

MIDI Class-Compliant nie używa tego schematu. Tablica projekcji jest w dokumencie trybów.

Poza repozytorium zostają magistrala I2C na pogo, protokół FaderBuddy i NDEF.

## Układ

- `proto/moonbase/commander/v1/protocol.proto` — źródło wiadomości
- `c/` — komponent ESP-IDF `mb_commander_protocol`, razem z nanopb 0.4.9.1
- `ts/` — paczka `@moonbase/commander-protocol`
- `sandbox/` — strona Vite do Web Serial i urządzenia wirtualnego
- `vectors/` — wspólne ramki, które C i TypeScript muszą odtworzyć

## Generowanie

Wymaga `protoc` i Pythona z pakietem `protobuf`.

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
pnpm e2e
```

Sandbox bez płytki: `pnpm --filter sandbox dev`, potem http://127.0.0.1:4173.

`pnpm test` puszcza vitest i test C (gcc, nanopb) na tych samych plikach z `vectors/`. Playwright w `pnpm e2e` rozmawia z wirtualnym urządzeniem w przeglądarce, bez płytki.

## Vendoring do firmware

Skopiować katalog `c/` jako komponent ESP-IDF albo dodać to repozytorium submodule i wskazać `c/` w `EXTRA_COMPONENT_DIRS`. Pinout S3 i P4 zostaje w repozytoriach firmware. Aplikacji do flashowania tu nie ma.

Nanopb jest w `c/third_party/nanopb` (licencja zlib, `LICENSE.txt`). `CommanderMessage` z pełną listą profili zajmuje kilka kilobajtów. We firmware trzymać ją statycznie, nie na małym stosie zadania.
