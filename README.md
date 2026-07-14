# OrnithAI-iOS

En produktionsklar iOS-app med AI-assistent som integreras med iOS-ekosystemet.

## Funktioner

- **Proaktiv AI-assistent** - Ger förslag innan du behöver be om dem
- **Kalenderintegration** - Visar och hanterar dina möten
- **Personligt minne** - Kommer ihåg dina preferenser och vanor
- **Offline-funktion** - Använder CoreML för lokal bearbetning
- **Modern UI** - Byggd med SwiftUI med mörkt läge

## Teknologier

- **Swift/SwiftUI** - Modern Apple-utveckling
- **CoreML** - Maskininlärning på enheten
- **EventKit** - Kalenderintegration
- **UserDefaults** - Lokal datahantering

## Krav

- iOS 16.0+
- Xcode 15.0+
- Swift 5.9+

## Installation

1. Klona repositoryt:
```bash
git clone https://github.com/[ditt-användarnamn]/OrnithAI-iOS.git
cd OrnithAI-iOS/OrnithAI
```

2. Öppna projektet i Xcode:
```bash
open OrnithAI.xcodeproj
```

3. Bygg och kör appen (⌘+R)

## Arkitektur

```
OrnithAI/
├── Models/          # Datastrukturer
├── Services/        # Affärslogik och API-integrationer
├── Views/           # SwiftUI-gränssnitt
├── ViewModels/      # Koppling mellan data och UI
├── Extensions/      # Utility-funktioner
└── Assets.xcassets  # Bilder och ikoner
```

## Utveckling

### Proaktiv AI

Appen analyserar kontextuellt:
- Tid på dygnet
- Kalendern
- Användarens preferenser
- Väder (kommande)

### Minneshantering

Systemet kategoriserar minnen i:
- Preferenser
- Vanor
- Mål
- Kontakter
- Hälsa
- Jobb
- Personligt

## Licens

MIT License

## Bidrag

Bidrag välkomnas! Forka och skapa en PR.

## Kontakt

För frågor eller feedback, öppna ett issue i repositoryt.
