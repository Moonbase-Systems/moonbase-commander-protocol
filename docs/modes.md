# Tryby łącza

Jeden katalog wiadomości z `protocol.proto`. Różni się to, która droga go niesie.

## Web Serial

Port Data modułu głównego jako USB CDC. Przeglądarka otwiera go przez Web Serial, proces na komputerze może otworzyć ten sam port bezpośrednio. Bajty są kopertą z [envelope.md](./envelope.md).

Ten tryb niesie cały katalog: zdarzenia, stan z hosta, spis zestawu, profile, pliki klawiszy, obrazy z kamer, zasilanie, ustawienia, parowanie i aktualizację firmware.

Kabel jest też jedną z trzech metod parowania Studio z urządzeniem. Studio nie czyta NFC, więc ustala klucz długoterminowy kablem, porównaniem kodu albo kodem QR przez telefon (overview w `moonbase-commander`, rozdział 2.4). Po kablu służą do tego `PairingOffer` i `PairingStatus`.

Sandbox w tym repo udowadnia ten tryb. Wirtualne urządzenie działa bez płytki. Przycisk Web Serial jest do ręcznego sprawdzenia, gdy w porcie jest CDC.

## Wi-Fi i aplikacja towarzysząca

Te same bajty koperty, w środku już zestawionej sesji. Transportem z przeglądarki jest jedna z dróg Wi-Fi: WSS w LAN, WebRTC DataChannel (niezawodny i uporządkowany), przekaźnik przez serwer Moonbase albo Bridge na `127.0.0.1`. Każda droga niesie ramki sesji jako wiadomości binarne, jedna ramka na wiadomość. Wewnątrz biegnie sesja zakończona w urządzeniu: ECDH P-256, HKDF z tokenem NFC, potwierdzenie HMAC i AES-GCM. Koperta i ramka sesji są takie same na każdej drodze. Cała koperta jest treścią jawną jednej ramki sesji. Ramka sesji niesie własny 64-bitowy licznik, z którego powstaje wektor inicjujący AES-GCM. `seq` z koperty tej roli nie pełni (patrz [envelope.md](./envelope.md)). Bajty zestawienia i ramki opisuje [session.md](./session.md). Bluetooth odpiętego decka też niesie tę kopertę w tej samej sesji, nie osobny schemat. Deck w `Hello` ma rolę `deck`, moduł główny rolę `core`.

## Web MIDI

Osobny interfejs USB Class-Compliant. Nie używa Protobufa i nie używa tej koperty.

Numer `n` liczy się w całym rzędzie od lewej do prawej, osobno dla enkoderów i faderów, w kolejności ze spisu zestawu. Klawisze decka to klawisze na bieżącej stronie. Klawisze modułu głównego idą kolejno: sześć nad ekranem od lewej, potem boczny lewy i boczny prawy.

Projekcja jest stratna i dotyczy tylko trzech zdarzeń. Kanał MIDI to 0 (kanał 1 w numeracji od jeden).

| Zdarzenie | Komunikat | Numer | Wartość |
|---|---|---|---|
| klawisz decka `n` w dół, `n` = 0..8 | Note On | 36 + `n` | 127 |
| klawisz decka `n` w górę | Note Off | 36 + `n` | 0 |
| klawisz modułu głównego `n` w dół, `n` = 0..7 | Note On | 45 + `n` | 127 |
| klawisz modułu głównego `n` w górę | Note Off | 45 + `n` | 0 |
| klawisz encoder-decka `n` w dół, `n` = 0..2 | Note On | 53 + `n` | 127 |
| klawisz encoder-decka `n` w górę | Note Off | 53 + `n` | 0 |
| enkoder `n`, `n` = 0..15 | CC | 16 + `n` | wartość 0..127, liczona z `delta` w urządzeniu |
| fader `n`, `n` = 0..7 | CC | 32 + `n` | `position >> 7` |

Pozycja fadera na łączu szeregowym ma zakres 0..16383. MIDI zostawia z niej siedem najstarszych bitów. Indeks poza zakresem nie dostaje komunikatu.

MIDI idzie zawsze, także przy otwartym Studio. Klawisz, który na wciśnięcie albo przytrzymanie ma akcję samego urządzenia (`PROFILE` i dalsze w `ActionKind`: profil, strona klawiszy, bank enkoderów, układ sesji, widok ekranu, jasność), nie wysyła MIDI. Note Off dostaje każdy klawisz, który wysłał Note On, także gdy profil zmienił się w trakcie wciśnięcia.

Projekcja działa w jedną stronę. Urządzenie nie czyta MIDI, więc inny program nie zmieni ekranów, diod ani fadera.

Ta droga świadomie nie niesie żadnej innej wiadomości z katalogu. Brak mapowania nie zamienia się w cichy CC.

## Poza tym repozytorium

- Magistrala I2C na pogo między ESP32-P4 a RP2040, razem z CRC tej magistrali (ten sam CRC-16/CCITT-FALSE co koperta, liczony też z adresu I2C).
- Kod lokalnego I2C płytki FaderBuddy. Ramkę opisuje [fader-buddy.md](./fader-buddy.md).
- Wiadomość NDEF i token parowania (128 bitów, ważny 10 s).
- Drogi Wi-Fi i wybór drogi: certyfikat WSS urządzenia, sygnalizacja WebRTC, przekaźnik, tryb Bridge.
- Parowanie Studio kodem na ekranie i kodem QR przez telefon.

Wynik polityki mocy wchodzi tu jako `PowerStatus`. Rachunek budżetu zostaje we firmware modułu głównego.
