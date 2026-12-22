# Architecture

ESP32-S3 + LTE/GNSS development board → authenticated backend → parent app.

The device must operate independently of the student's phone for cellular connectivity. Bluetooth is optional for provisioning and diagnostics. Use authenticated HTTPS, unique device credentials, least-privilege parent access, and data minimization.
