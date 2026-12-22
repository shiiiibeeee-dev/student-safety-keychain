#include <Arduino.h>

// PLACEHOLDER ONLY: verify GPIO assignments against the exact board schematic.
#ifndef SOS_BUTTON_PIN
#define SOS_BUTTON_PIN 4
#endif
#ifndef STATUS_LED_PIN
#define STATUS_LED_PIN 5
#endif

volatile bool sosPressed = false;
unsigned long lastPressMs = 0;
const unsigned long debounceMs = 60;

void IRAM_ATTR onSosButton() {
  sosPressed = true;
}

void setup() {
  Serial.begin(115200);
  pinMode(SOS_BUTTON_PIN, INPUT_PULLUP);
  pinMode(STATUS_LED_PIN, OUTPUT);
  digitalWrite(STATUS_LED_PIN, LOW);
  attachInterrupt(digitalPinToInterrupt(SOS_BUTTON_PIN), onSosButton, FALLING);
  Serial.println("STU-GUARD booted. TEST MODE: no emergency calls or alerts.");
}

void loop() {
  if (sosPressed) {
    sosPressed = false;
    const unsigned long now = millis();
    if (now - lastPressMs > debounceMs) {
      lastPressMs = now;
      digitalWrite(STATUS_LED_PIN, HIGH);
      Serial.println("TEST SOS event detected; no external alert sent.");
      delay(250);
      digitalWrite(STATUS_LED_PIN, LOW);
    }
  }
  delay(10);
}
