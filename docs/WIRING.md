# Wiring notes

This repository does not define a verified board-specific wiring diagram. Obtain the exact board schematic and pinout first.

Logical interfaces:
- SOS switch: GPIO input with pull-up, debounce in firmware.
- Status LED: GPIO through a suitable current-limiting resistor.
- Buzzer: use a suitable transistor/driver if required by its current.
- Vibration motor: use a transistor/MOSFET driver and flyback protection where applicable; never drive directly from GPIO.
- LTE/GNSS: use the carrier board's documented interfaces and antennas.
- Battery: only use the board manufacturer's specified protected battery input and charging circuit.

Have a qualified electronics person review power, battery, and RF design.
