# FreshHabits

App nativa de Apple para dejar la nicotina: registra tu progreso, mide el tiempo sin fumar y usa un botón **S.O.S.** que pide a una IA un reto corto de desvío cognitivo cuando aparece el *craving*.

![Plataformas](https://img.shields.io/badge/iOS%2026.5%2B%20%C2%B7%20macOS%2026.5%2B%20%C2%B7%20visionOS-informational)
![Swift](https://img.shields.io/badge/Swift-5.0-orange)
![SwiftData](https://img.shields.io/badge/Persistencia-SwiftData-blue)

## Características

- **Onboarding** con fecha de cese y hábitos saludables por defecto (agua, respiración, caminata).
- **Cronómetro en vivo** del tiempo sin nicotina, actualizado cada segundo.
- **Botón S.O.S.** con animación de pulso que solicita un reto de 3–5 minutos a Gemini a través del backend.
- **Catálogo de hábitos** por categoría (Físico, Mental, Nutrición) que alimenta el contexto del reto.
- **Historial** de victorias y recaídas, con reinicio del cronómetro al registrar una recaída.
- **Perfil** con la fecha de cese, endpoint de API configurable y reinicio total de datos.
- **Offline-first**: todo se guarda localmente en SwiftData.

## Stack

| Capa | Tecnología |
| --- | --- |
| UI | SwiftUI (iOS, macOS, visionOS), MVVM |
| Persistencia | SwiftData (`User`, `Habit`, `EventLog`) |
| Red | `URLSession` + `async/await` (`SOSService`) |
| Backend (externo) | FastAPI + Gemini, desplegado en GCP Cloud Run |

## Cómo ejecutar

```bash
git clone git@github.com:juanpquintero/FreshHabits.git
cd FreshHabits
open FreshHabits.xcodeproj
```

Selecciona el esquema `FreshHabits` y ejecuta en un simulador de iOS 26.5+ o macOS 26.5+ con Xcode 26+.

> El backend no vive en este repositorio. Sin él, la app funciona salvo el reto del botón S.O.S.

### Backend esperado

El endpoint se configura en la app (⚙️ en la pestaña S.O.S.) y por defecto apunta a `http://127.0.0.1:8000/api/sos-challenge`.

```http
POST /api/sos-challenge
Content-Type: application/json

{ "userId": "...", "habits": [{ "id": "...", "title": "...", "category": "..." }] }
```

```json
{
  "title": "Respiración 4-7-8",
  "description": "Tres minutos para bajar la ansiedad",
  "duration_minutes": 3,
  "category": "Mental",
  "instructions": ["Inhala 4 s", "Retén 7 s", "Exhala 8 s"]
}
```

## Estructura

```
FreshHabits/
├── Models/       # Entidades SwiftData + esquemas de red
├── ViewModels/   # Lógica de presentación y llamadas a la API
├── Views/        # Onboarding, S.O.S., Progreso, Hábitos, Historial, Perfil
├── Services/     # Cliente HTTP del reto S.O.S.
└── Utils/        # Helpers (Color+Hex)
```

## Documentación

- [`ARCHITECTURE.md`](ARCHITECTURE.md) — arquitectura y flujo de datos.
- [`DESIGN.md`](DESIGN.md) — identidad visual y sistema de diseño.
- [`docs/`](docs/) — arquitectura técnica y material de referencia sobre el cese del tabaquismo.

## Estado

Prototipo funcional centrado en el cliente. Pendiente: autenticación (Sign in with Apple), sincronización con backend y tests reales (`FreshHabitsTests` es la plantilla de Xcode).
