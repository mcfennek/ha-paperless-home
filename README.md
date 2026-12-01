# Paperless Home – Home-Assistant-App

Eigene Oberfläche für [Paperless-ngx](https://github.com/paperless-ngx/paperless-ngx), als App für Home Assistant:
Posteingang, Kachel- und Listenansicht, Filter, Mehrfachbearbeitung und eine Ablage für Papier-Originale.

## Installation

1. Einstellungen → Apps → App Store → ⋮ → Repositories → `https://github.com/mcfennek/ha-paperless-home`
2. „Paperless Home“ installieren und starten, „In Seitenleiste anzeigen“ einschalten.
3. In Paperless Home: Einstellungen (Symbol oben rechts) → „Mein Paperless“, Adresse leer lassen, eigenes API-Token eintragen (bleibt nur im Browser).

Die App leitet `/api/` intern an die Paperless-ngx-App weiter (Option `paperless_url`).
Welche Zusatzfelder, Dokumenttypen und Tags Paperless dafür braucht, steht in der App unter Einstellungen → „Einrichtung in Paperless“.

## Funktionen

- Farbschemata „Tinte & Papier“ (Standard), „Paperless“ und „Beere“, dazu drei Stile; die Auswahl wird im Paperless-Benutzerprofil gespeichert.
- Ablage für Papier-Originale: Position im Stapel, Blattzählung, aktive Ablage für neue Uploads.
- Ablage-Typen: „Ablage“ mit frei wählbarer Kapazität oder „fileee Box“ mit der Farbzonen-Skala für die physische fileee Box.

## Hinweise

Dieses Projekt ist nicht mit der fileee GmbH verbunden und wird von ihr weder unterstützt noch geprüft.
„fileee“ ist eine Marke ihres Inhabers und wird hier nur genannt, um die Verwendung mit der fileee Box zu beschreiben.

Die eingebetteten Schriften Inter, IBM Plex Sans, DM Sans und Figtree stehen unter der SIL Open Font License 1.1, siehe Ordner `LICENSES`.
