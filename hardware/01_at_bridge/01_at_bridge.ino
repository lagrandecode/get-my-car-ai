/*
 * Get My Car AI — Milestone 1
 * Waveshare ESP32-S3 + SIM7670G AT command bridge
 *
 * USB Serial Monitor (115200) <-> modem UART
 * Type AT commands; modem replies appear here.
 *
 * Board: Tools → ESP32S3 Dev Module, USB CDC On Boot = Enabled
 */

// ---- Board pins (edit if AT never responds) ----
#define MODEM_RX 17  // ESP32 RX  <- modem TX
#define MODEM_TX 18  // ESP32 TX  -> modem RX
#define MODEM_BAUD 115200
#define USB_BAUD 115200

#define SerialMon Serial
#define SerialAT Serial2

void setup() {
  SerialMon.begin(USB_BAUD);
  delay(1500);

  SerialAT.begin(MODEM_BAUD, SERIAL_8N1, MODEM_RX, MODEM_TX);
  delay(300);

  SerialMon.println();
  SerialMon.println(F("=== Get My Car AI / AT Bridge ==="));
  SerialMon.println(F("Serial Monitor: 115200, Both NL & CR"));
  SerialMon.println(F("Try: AT"));
  SerialMon.println(F("Then: AT+CSQ  AT+CPIN?  AT+CREG?  AT+CGREG?"));
  SerialMon.println(F("================================="));

  // Wake / probe modem
  SerialAT.println(F("AT"));
}

void loop() {
  while (SerialAT.available()) {
    SerialMon.write(SerialAT.read());
  }
  while (SerialMon.available()) {
    SerialAT.write(SerialMon.read());
  }
}
