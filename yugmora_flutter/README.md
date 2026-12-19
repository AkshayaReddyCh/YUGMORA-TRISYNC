# yugmora

A new Flutter project with Serverpod.

## Getting Started

This project is a starting point for a Flutter application that is using
Serverpod.

A great starting point for learning Serverpod is our documentation site at:
[https://docs.serverpod.dev](https://docs.serverpod.dev).

To run the project, first make sure that the server is running, then do:

    flutter run

## Location-aware demo

Run the local demo with `flutter run --dart-define=JAGATHI_MODE=demo`. Live mode is the default and uses the generated client. Set `SERVER_URL` for a live API when localhost is insufficient. The demo requires no database records. Choosing a browsing area sets an explicit map centre without changing your device location.

**Use my location** asks for a foreground position. With your consent, Jagathi uses [BigDataCloud client-side reverse geocoding](https://www.bigdatacloud.com/docs/free-api/free-reverse-geocode-to-city-api) to name the locality, city, and state. Manual selections stay on the device in demo mode. Browser geolocation requires HTTPS or a trusted localhost origin. The list is available without Google Maps.

To enable the optional map, configure the platform-restricted Google Maps client key first, then run with `--dart-define=JAGATHI_MAPS_ENABLED=true`. Android uses the `JAGATHI_MAPS_API_KEY` environment variable at build time. On iOS, set `JAGATHI_MAPS_API_KEY` in the Runner build settings. On web, load the [Maps JavaScript SDK](https://pub.dev/packages/google_maps_flutter_web) with a browser-restricted key before Flutter boots. Keep the flag off on installations without the SDK or key.

### Demo image credits

The files were resized for distribution and can be cropped by the card layout. Attribution is also shown in the app.

| Asset | Author and license | Original |
| --- | --- | --- |
| `shamirpet.jpg` | J.M.Garg, [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) | [Shamirpet Lake](https://commons.wikimedia.org/wiki/File:Shamirpet_Lake_near_Hyderabad_W_IMG_7626.jpg) |
| `keesaragutta.jpg` | J.M.Garg, [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) | [Temple at Keesaragutta](https://commons.wikimedia.org/wiki/File:Temple_at_Keesaragutta,_AP_W_IMG_9127.jpg) |
| `bansilalpet.jpg` | Kasyap, [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) | [Bansilalpet Stepwell](https://commons.wikimedia.org/wiki/File:Stepwell_in_Bansilalpet.jpg) |
| `golconda.jpg` | Apar Singh Bataan, [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) | [Golconda Fort](https://commons.wikimedia.org/wiki/File:Golconda_Fort,_Hyderabad.jpg) |
| `tombs.jpg` | Donvikro, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) | [Qutb Shahi Tombs](https://commons.wikimedia.org/wiki/File:Qutb_Shahi_Tombs_Hyderabad.jpg) |
| `charminar.jpg` | Gopikrishna Narla, [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) | [Charminar](https://commons.wikimedia.org/wiki/File:Charminar-Pride_of_Hyderabad.jpg) |
