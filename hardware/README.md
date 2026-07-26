# Get My Car AI — Hardware

Waveshare **ESP32-S3 SIM7670G 4G** tracker bring-up.

Power with **USB-C** for now (no 18650 needed yet).

## Docs

- [Waveshare Arduino guide](https://docs.waveshare.com/ESP32-S3-SIM7670G-4G/Arduino)
- [AT / Windows guide (GNSS commands)](https://docs.waveshare.com/ESP32-S3-SIM7670G-4G/Windows)
- [Arduino IDE download](https://www.arduino.cc/en/software)

## One-time Arduino setup

1. Install [Arduino IDE 2](https://www.arduino.cc/en/software).
2. **File → Preferences → Additional boards manager URLs**, add:

   ```text
   https://espressif.github.io/arduino-esp32/package_esp32_index.json
   ```

3. **Tools → Board → Boards Manager** → search `esp32` → install **esp32 by Espressif Systems**.
4. Connect the board with USB-C.
5. Board settings (typical):

   | Setting | Value |
   |---------|--------|
   | Board | **ESP32S3 Dev Module** |
   | USB CDC On Boot | **Enabled** |
   | Flash Size | **16MB** (if available) |
   | PSRAM | **OPI PSRAM** / **Enabled** |
   | Port | your `/dev/cu.usbmodem*` or similar |

6. DIP switches on the back (for flashing ESP32 over USB):

   - **USB** path to ESP32 UART (not only 4G USB) — see Waveshare sticker/wiki if upload fails.
   - **4G ON** when testing the modem.

## Sketches (do in order)

| # | Folder | What it proves |
|---|--------|----------------|
| 1 | `01_at_bridge` | You can type AT commands to the SIM7670G |
| 2 | `02_bringup_check` | Network + GPS fix automated |

### Milestone 1 — AT bridge

1. Open `01_at_bridge/01_at_bridge.ino` in Arduino IDE.
2. Upload.
3. Open **Serial Monitor** at **115200** baud, line ending **Both NL & CR**.
4. Type:

   ```text
   AT
   AT+CSQ
   AT+CPIN?
   AT+CREG?
   AT+CGREG?
   ```

**Pass when:** `AT` returns `OK`, and signal / SIM look healthy.

### Milestone 2 — Network + GPS

1. Insert SIM, attach **LTE** + **GNSS** antennas.
2. Upload `02_bringup_check`.
3. Keep the board **outdoors** (or clear sky view) for GPS.
4. Watch Serial Monitor.

**Pass when:** network registered **and** lat/lng printed.

## Pin map (Waveshare ESP32-S3 ↔ SIM7670G)

Default used in our sketches (common Waveshare wiring):

| Signal | ESP32-S3 GPIO |
|--------|----------------|
| Modem RX (ESP receives) | **17** |
| Modem TX (ESP transmits) | **18** |
| UART | `Serial2` @ 115200 |

If `AT` never answers, your board revision may differ — check Waveshare schematic / demo and edit the pin defines at the top of the sketch.

## SIM tip

Your half-registered SIM is fine if data works. Set APN later in `02_bringup_check` if the network attaches but HTTP fails.

## What’s next after both pass

Firmware that POSTs `{ deviceId, lat, lng, speed, ts }` to Firebase — then the Flutter map.
