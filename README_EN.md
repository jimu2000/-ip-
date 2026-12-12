# 🌍 Sync Timezone & Region from IP

[中文](README.md) | English

A tool concept that automatically syncs timezone and region settings from your IP address: look up the geolocation of your current public IP, then match the timezone and region automatically — no manual lookup or setup.

> Note: this syncs the **timezone and region**, not the clock itself. Clock accuracy is handled by the operating system's time service (such as Windows Time / NTP); the displayed time is only right once the timezone is right.

## ✨ Concept

| Step | Description |
|------|-------------|
| **Get public IP** | Query the device's current public IP address |
| **IP geolocation** | Look up country, region, city, and IANA timezone from an IP database |
| **Sync timezone** | Set the system timezone from the lookup result |
| **Sync region** | Set the system region from the lookup result |

## 🏗️ How It Works

```mermaid
flowchart TD
    A[Get public IP] --> B[Look up IP geolocation]
    B --> C[Country / city / IANA timezone]
    C --> D[Set system timezone]
    D --> E[Set system region]
    E --> F[Done]
```

## ⚠️ Limitations & Privacy

- **Geolocation is an estimate**: IP databases are approximate and city-level results are often wrong; large multi-timezone countries (such as the US, Russia, or Australia) can match the wrong timezone.
- **VPN / proxy / remote desktop**: behind a proxy, the lookup sees the exit node's IP, so the result follows the exit, not necessarily where you actually are.
- **Privacy**: looking up your public IP and location sends requests to a third-party IP lookup service, which can see your public IP and request time. If that matters, check which service an implementation uses first.
- **Fail safe**: if the lookup fails, times out, or returns empty, keep the current settings and report the error — never set the timezone to an empty or default value.

## 🚀 Get the Full Tool

This repo currently holds the concept only. For a complete, ready-to-use Windows script, see:

👉 **[Automatic-Time](https://github.com/jimu2000/Automatic-Time)** — double-click to run, auto admin elevation, IP geolocation, bilingual display, automatic Windows timezone & region setup.

## 📄 License

[MIT License](LICENSE) — use it however you like.
