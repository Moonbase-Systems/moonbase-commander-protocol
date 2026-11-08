# Tryby łącza

Jeden katalog wiadomości z `protocol.proto`. Różni się to, która droga go niesie.

## Web Serial

Port Data modułu głównego jako USB CDC. Przeglądarka otwiera go przez Web Serial, proces na komputerze może otworzyć ten sam port bezpośrednio. Bajty są kopertą z [envelope.md](./envelope.md).

Ten tryb niesie cały katalog: zdarzenia, twarze klawiszy, widżety ekranu 7 cali, profile, werdykt zasilania, baterię, assety i aktualizację firmware.

Sandbox w tym repo udowadnia ten tryb. Wirtualne urządzenie działa bez płytki. Przycisk Web Serial jest do ręcznego sprawdzenia, gdy w porcie jest CDC.

## Wi-Fi i aplikacja towarzysząca

Te same bajty koperty, w środku już zestawionej sesji. Negocjacja mTLS i ECDH nie jest częścią tego repozytorium. Bluetooth odpiętego decka też niesie tę kopertę, nie osobny schemat. Deck w `Hello` ma rolę `deck`, moduł główny rolę `core`.

## Web MIDI

Osobny interfejs USB Class-Compliant. Nie używa Protobufa i nie używa tej koperty.

Projekcja jest stratna i dotyczy tylko trzech zdarzeń. Kanał MIDI to 0 (kanał 1 w numeracji od jeden).

| Zdarzenie | Komunikat | Numer | Wartość |
|---|---|---|---|
| klawisz `n` w dół, `n` = 0..8 | Note On | 36 + `n` | 127 |
| klawisz `n` w górę | Note Off | 36 + `n` | 0 |
| enkoder `n`, `n` = 0..15 | CC | 16 + `n` | wartość 0..127 |
| fader `n`, `n` = 0..7 | CC | 32 + `n` | `position >> 7` |

Pozycja faderea na łączu szeregowym ma zakres 0..16383. MIDI zostawia z niej siedem najstarszych bitów. Indeks poza zakresem nie dostaje komunikatu.

Ta droga świadomie nie niesie: `KeyFace`, `ScreenWidgets`, profili, `AssetBegin`, aktualizacji firmware, `PowerVerdict`, `BatteryStatus`, `Hello`. Brak mapowania nie zamienia się w cichy CC.

## Poza tym repozytorium

- Magistrala I2C na pogo między ESP32-P4 a RP2040, razem z CRC tej magistrali.
- Lokalny I2C płytki FaderBuddy, protokół v5, adres `0x20`.
- Wiadomość NDEF i token parowania Bluetooth.

Wynik polityki mocy wchodzi tu jako `PowerVerdict`. Rachunek budżetu zostaje we firmware modułu głównego.
