# Arquitectura de SapiensaLab

> Decisiones técnicas del POC y por qué.

---

## 🏛️ Vista general

```
┌─────────────────────────────────────────────┐
│  Flutter App (iOS + Android)                │
│  ┌─────────┐ ┌─────────┐ ┌──────────────┐  │
│  │ Features│ │  Core   │ │   Shared UI  │  │
│  └────┬────┘ └────┬────┘ └──────┬───────┘  │
│       └───────────┴─────────────┘          │
│                    │                         │
│              ┌─────▼──────┐                  │
│              │ API Client │                  │
│              └─────┬──────┘                  │
└────────────────────┼────────────────────────┘
                     │ HTTPS (REST + JWT)
              ┌──────▼──────┐
              │  NestJS API │
              │  (modular)  │
              └──────┬──────┘
                     │
        ┌────────────┼────────────┐
        │            │            │
   ┌────▼────┐  ┌────▼────┐  ┌────▼────┐
   │Postgres │  │  MiniMax│  │ Storage │
   │(Supabase)│ │   M3    │  │(Supabase)│
   └─────────┘  └─────────┘  └─────────┘
```

---

## 📱 Frontend (Flutter)

### Clean Architecture en 3 capas

```
lib/
├── main.dart
├── app.dart                          # App root + routing
├── core/
│   ├── theme/                        # MindMarket theme
│   │   ├── app_colors.dart
│   │   ├── app_typography.dart
│   │   └── app_theme.dart
│   ├── network/                      # HTTP client + interceptors
│   ├── storage/                      # Secure storage para JWT
│   ├── router/                       # GoRouter
│   └── di/                           # GetIt injection container
├── features/
│   ├── auth/
│   │   ├── data/                     # Repos, datasources, models
│   │   ├── domain/                   # Entities, repository interfaces
│   │   └── presentation/             # Pages, widgets, controllers
│   ├── home/
│   ├── learning/
│   ├── ai_tutor/
│   ├── monitoring/
│   ├── wellness/
│   ├── profile/
│   └── innovation/
└── shared/
    └── widgets/                      # Botones, cards, inputs
```

### Stack del frontend

| Paquete | Uso |
|---------|-----|
| `flutter_riverpod` | State management |
| `go_router` | Navegación declarativa |
| `dio` | HTTP client con interceptors |
| `flutter_secure_storage` | Almacenamiento seguro (JWT) |
| `freezed` + `json_serializable` | Modelos inmutables + JSON |
| `get_it` | Dependency injection |
| `google_fonts` | Inter |
| `fl_chart` | Gráficas en Monitoring |
| `table_calendar` | Calendario heatmap |

### Navegación

- **Bottom nav con 5 tabs:**
  1. **Home** — dashboard principal
  2. **Aprender** — learning
  3. **AI Tutor** — chat
  4. **Progreso** — monitoring
  5. **Perfil** — profile

- **Wellness** e **Innovación** se acceden desde Home como cards de acceso rápido.

---

## 🛠️ Backend (NestJS)

### Estructura modular

```
backend/src/
├── main.ts
├── app.module.ts
├── config/
│   ├── database.config.ts
│   ├── jwt.config.ts
│   └── minimax.config.ts
├── modules/
│   ├── auth/                         # Login, registro, JWT
│   │   ├── auth.controller.ts
│   │   ├── auth.service.ts
│   │   ├── strategies/jwt.strategy.ts
│   │   ├── guards/jwt-auth.guard.ts
│   │   └── dto/
│   ├── users/                        # Perfil, fortalezas/debilidades
│   ├── learning/                     # Categorías, lecciones, ejercicios
│   ├── ai-tutor/                     # Chat con MiniMax
│   ├── monitoring/                   # Sesiones de estudio, stats
│   ├── wellness/                     # Mensajes motivacionales
│   └── innovation/                   # Tips de estudio
├── common/
│   ├── decorators/
│   ├── filters/
│   ├── interceptors/
│   └── pipes/
└── database/
    ├── entities/                     # TypeORM entities
    ├── migrations/
    └── seeds/
```

### Stack del backend

| Paquete | Uso |
|---------|-----|
| `@nestjs/core` + `@nestjs/common` | Framework |
| `@nestjs/typeorm` + `typeorm` + `pg` | ORM + driver Postgres |
| `@nestjs/jwt` + `@nestjs/passport` | Auth |
| `@nestjs/swagger` | API docs |
| `@nestjs/config` | Variables de entorno |
| `class-validator` + `class-transformer` | DTOs y validación |
| `bcrypt` | Hash de passwords |
| `axios` | Llamadas a MiniMax M3 |
| `helmet` | Headers de seguridad |
| `passport-jwt` | Estrategia JWT |

### API endpoints principales

```
POST   /api/v1/auth/register
POST   /api/v1/auth/login
POST   /api/v1/auth/refresh

GET    /api/v1/users/me
PATCH  /api/v1/users/me

GET    /api/v1/learning/categories
GET    /api/v1/learning/categories/:id/lessons
GET    /api/v1/learning/lessons/:id
POST   /api/v1/learning/lessons/:id/exercises/:exerciseId/submit

POST   /api/v1/ai-tutor/chat
GET    /api/v1/ai-tutor/conversations

GET    /api/v1/monitoring/heatmap?days=90
GET    /api/v1/monitoring/stats

GET    /api/v1/wellness/daily-message
GET    /api/v1/innovation/techniques
```

---

## 🗄️ Base de datos

### Entidades principales (resumen)

| Entidad | Descripción |
|---------|-------------|
| `User` | Usuario, perfil, nivel, intereses |
| `Lesson` | Lección de una categoría |
| `Exercise` | Ejercicio dentro de una lección |
| `UserProgress` | Estado del usuario sobre una lección |
| `StudySession` | Sesión de estudio (tracking) |
| `Conversation` | Conversación con AI Tutor |
| `ChatMessage` | Mensaje dentro de conversación |
| `DailyMotivation` | Mensaje motivacional diario |
| `StudyTechnique` | Técnica de INNOVACIÓN |

### Convenciones

- **IDs:** UUID v4.
- **Timestamps:** `createdAt`, `updatedAt` en todas las entidades.
- **Soft delete:** `deletedAt` nullable en entidades principales.
- **Migrations:** TypeORM CLI.
- **Seed:** TypeORM seeder para lecciones, ejercicios y mensajes motivacionales.

---

## 🤖 Integración con IA (MiniMax M3)

### Flujo del AI Tutor

```
[Flutter] → POST /api/v1/ai-tutor/chat { message, context }
    ↓
[NestJS] → construye prompt con system + historial + mensaje del user
    ↓
[MiniMax M3] → respuesta generada
    ↓
[NestJS] → guarda en conversation, devuelve al cliente
    ↓
[Flutter] → renderiza en chat
```

### System prompt base

El tutor se comporta como un profesor de inglés paciente, motivador y adaptativo. Conoce el nivel del usuario y ajusta su vocabulario y explicaciones en consecuencia. Celebra los pequeños logros. Si el usuario está frustrado, ofrece apoyo emocional.

---

## 🔐 Seguridad

- **Passwords** hasheados con bcrypt (coste 10).
- **JWT** con expiración 7 días, refresh token en endpoint `/auth/refresh`.
- **HTTPS** obligatorio en producción.
- **Rate limiting** en endpoints de auth (5 req/min por IP).
- **Validación** de inputs con class-validator en todos los DTOs.
- **CORS** restringido a orígenes configurados.

---

## 🚀 Despliegue (futuro, fuera del POC)

- **Backend:** Railway, Render o Fly.io.
- **Mobile:** App Store + Google Play Store.
- **CI/CD:** GitHub Actions (ya configurado en `.github/workflows/ci.yml`).
- **Monitoring:** Sentry para errores.

---

## 📌 Decisiones de diseño

- **¿Por qué Flutter y no React Native?** Mejor experiencia visual con animaciones nativas, importante para el alma MindMarket de la app.
- **¿Por qué NestJS y no Express puro?** Estructura modular out-of-the-box, perfecto para crecer de 5 a 50 módulos sin caos.
- **¿Por qué Supabase y no Postgres puro?** Auth, Storage y Realtime incluidos; nos ahorra semanas de desarrollo.
- **¿Por qué MiniMax M3 y no OpenAI?** Decisión del usuario. Configurable vía `.env`.

---

## 📚 Glosario

- **Streak** — días consecutivos estudiando.
- **Heatmap** — calendario visual con la intensidad de estudio.
- **Lesson** — agrupación de ejercicios sobre un tema.
- **Exercise** — pregunta individual (multiple choice, fill blank, etc.).
- **AI Tutor** — asistente IA para dudas, motivación, práctica.
