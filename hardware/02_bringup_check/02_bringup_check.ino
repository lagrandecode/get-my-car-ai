/*
 * Get My Car AI — Milestone 2
 * Automated network + GNSS check for Waveshare ESP32-S3 SIM7670G
 *
 * Needs: SIM (data), LTE antenna, GNSS antenna, outdoor / sky view
 * Power: USB-C is fine (no battery yet)
 *
 * Optional: set APN below if network attaches but data fails.
 */

// ---- Board pins (edit if AT never responds) ----
#define MODEM_RX 17
#define MODEM_TX 18
#define MODEM_BAUD 115200
#define USB_BAUD 115200

// Leave empty "" unless your carrier needs a custom APN.
static const char APN[] = "";

#define SerialMon Serial
#define SerialAT Serial2

static const unsigned long CMD_TIMEOUT_MS = 8000;
static const unsigned long GPS_TIMEOUT_MS = 120000;

String sendAT(const String &cmd, unsigned long timeoutMs = CMD_TIMEOUT_MS) {
  while (SerialAT.available()) {
    SerialAT.read();
  }

  SerialMon.print(F(">> "));
  SerialMon.println(cmd);
  SerialAT.println(cmd);

  String response;
  unsigned long start = millis();
  while (millis() - start < timeoutMs) {
    while (SerialAT.available()) {
      char c = (char)SerialAT.read();
      response += c;
      SerialMon.write(c);
    }
    if (response.indexOf(F("OK")) >= 0 || response.indexOf(F("ERROR")) >= 0 ||
        response.indexOf(F("READY")) >= 0) {
      break;
    }
    delay(10);
  }
  SerialMon.println();
  return response;
}

bool responseOk(const String &response) {
  return response.indexOf(F("OK")) >= 0 || response.indexOf(F("READY")) >= 0;
}

bool waitForNetwork(unsigned long timeoutMs = 90000) {
  SerialMon.println(F("--- Waiting for network registration ---"));
  unsigned long start = millis();
  while (millis() - start < timeoutMs) {
    String r = sendAT(F("AT+CREG?"), 3000);
    // +CREG: <n>,1 or ,5 = registered (home / roaming)
    if (r.indexOf(F(",1")) >= 0 || r.indexOf(F(",5")) >= 0) {
      SerialMon.println(F("Network: REGISTERED"));
      return true;
    }
    delay(2000);
  }
  SerialMon.println(F("Network: NOT registered (SIM/antenna/carrier?)"));
  return false;
}

bool enableGnss() {
  SerialMon.println(F("--- Enabling GNSS ---"));
  // Some firmware builds need antenna power on modem GPIO1
  sendAT(F("AT+CGDRT=1,1"));
  sendAT(F("AT+CGSETV=1,1"));

  String r = sendAT(F("AT+CGNSSPWR=1"), 15000);
  if (!responseOk(r) && r.indexOf(F("READY")) < 0) {
    SerialMon.println(F("GNSS power failed (retry outdoors / check antenna)"));
  }
  sendAT(F("AT+CGNSSPORTSWITCH=0,1"));  // NMEA/info on UART
  return true;
}

bool waitForGpsFix(unsigned long timeoutMs = GPS_TIMEOUT_MS) {
  SerialMon.println(F("--- Waiting for GPS fix (go outdoors) ---"));
  unsigned long start = millis();
  while (millis() - start < timeoutMs) {
    String r = sendAT(F("AT+CGPSINFO"), 5000);
    // Empty fields look like: +CGPSINFO: ,,,, ...
    // Valid fix has numbers after +CGPSINFO:
    int idx = r.indexOf(F("+CGPSINFO:"));
    if (idx >= 0) {
      String payload = r.substring(idx + 10);
      payload.trim();
      if (payload.length() > 5 && payload.charAt(0) != ',') {
        SerialMon.println(F("GPS: FIX OK"));
        SerialMon.print(F("Raw: "));
        SerialMon.println(payload);
        return true;
      }
    }
    SerialMon.println(F("GPS: no fix yet..."));
    delay(3000);
  }
  SerialMon.println(F("GPS: TIMEOUT — need sky view + GNSS antenna"));
  return false;
}

void setup() {
  SerialMon.begin(USB_BAUD);
  delay(2000);

  SerialAT.begin(MODEM_BAUD, SERIAL_8N1, MODEM_RX, MODEM_TX);
  delay(500);

  SerialMon.println();
  SerialMon.println(F("=== Get My Car AI / Bring-up Check ==="));

  sendAT(F("ATE0"));  // echo off
  if (!responseOk(sendAT(F("AT")))) {
    SerialMon.println(F("FAIL: Modem not answering. Check pins / DIP / 4G power."));
    return;
  }

  sendAT(F("ATI"));
  sendAT(F("AT+CSQ"));
  sendAT(F("AT+CPIN?"));

  if (APN[0] != '\0') {
    String cmd = String(F("AT+CGDCONT=1,\"IP\",\"")) + APN + F("\"");
    sendAT(cmd);
  }

  bool netOk = waitForNetwork();
  enableGnss();
  bool gpsOk = waitForGpsFix();

  SerialMon.println(F("========== RESULT =========="));
  SerialMon.print(F("Network: "));
  SerialMon.println(netOk ? F("PASS") : F("FAIL"));
  SerialMon.print(F("GPS:     "));
  SerialMon.println(gpsOk ? F("PASS") : F("FAIL"));
  SerialMon.println(F("============================"));

  if (netOk && gpsOk) {
    SerialMon.println(F("NEXT: POST location to Firebase (Milestone 3)."));
  }
}

void loop() {
  // Idle — re-run by pressing RESET on the board.
  delay(1000);
}
