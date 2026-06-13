# SapiensaLab

> Plataforma móvil para aprender cualquier disciplina, empezando por inglés, con un enfoque humano, emocional y validado por la ciencia.

Un espacio para curiosos que nunca dejan de crecer. Aquí el aprendizaje se siente como volver a ser niño: explorar, equivocarse, jugar, conectar con otros y celebrar cada pequeño avance.

---

## 🎯 Visión

SapiensaLab es una aplicación móvil (iOS y Android) donde cualquier persona puede aprender cualquier disciplina, acompañada por:

- **Contenido estructurado** (lecciones, ejercicios, podcasts, videos).
- **Un asistente de IA** que resuelve dudas, motiva y acompaña emocionalmente.
- **Seguimiento y monitoreo** del progreso personal.
- **Técnicas de estudio validadas** científicamente.
- **Bienestar y comunidad** para que el viaje sea sostenible y disfrutable.

**POC (1 mes):** solo inglés, 1 usuario, 5 secciones funcionales + 1 placeholder.

---

## 🧱 Stack técnico

| Capa | Tecnología | Por qué |
|------|------------|---------|
| App móvil | **Flutter (Dart)** | Un solo codebase para iOS + Android, UI rica, animaciones suaves |
| Backend | **NestJS (TypeScript)** | Arquitectura modular, type-safe, ecosistema maduro |
| Base de datos | **Supabase (PostgreSQL)** | Postgres gestionado + Auth + Storage + Realtime |
| IA | **MiniMax M3 API** | Asistente inteligente del AI Tutor |
| Diseño | **MindMarket** (ver `docs/design.md`) | Sistema editorial cálido, ilustrativo, no frío |

---

## 📁 Estructura del monorepo

```
SapiensaLab/
├── README.md
├── .gitignore
├── .env.example
├── docker-compose.yml          # Postgres local (opcional, ya usamos Supabase)
├── docs/
│   ├── design.md               # Sistema de diseño MindMarket
│   ├── setup.md                # Cómo arrancar el proyecto
│   └── architecture.md         # Arquitectura técnica
├── backend/                    # API NestJS
│   ├── src/
│   ├── package.json
│   ├── tsconfig.json
│   ├── nest-cli.json
│   └── .env.example
└── mobile/                     # App Flutter
    ├── lib/
    ├── pubspec.yaml
    └── analysis_options.yaml
```

---

## 🚀 Quick start

### 1. Clonar y configurar

```bash
git clone https://github.com/mescribanob/SapiensaLab.git
cd SapiensaLab
cp .env.example backend/.env
cp .env.example mobile/.env
# Rellenar las claves en los .env
```

### 2. Configurar Supabase (5 min)

Sigue [`docs/supabase-setup.md`](docs/supabase-setup.md) para crear el proyecto, las tablas y obtener la `DATABASE_URL`.

### 3. Levantar el backend

```bash
cd backend
npm install
npm run start:dev    # arranca en http://localhost:3000
npm run seed         # carga lecciones, ejercicios, mensajes motivacionales
```

API disponible en `http://localhost:3000`. Swagger: `http://localhost:3000/api/v1/docs`.

### 4. Levantar la app móvil

```bash
cd mobile
flutter pub get
flutter run
```

> En Android emulator, usa `http://10.0.2.2:3000` como `API_BASE_URL` en lugar de `localhost`.

---

## 🎨 Diseño

Todo el sistema visual sigue la guía **MindMarket** definida en [`docs/design.md`](docs/design.md). Resumen rápido:

- **Canvas principal:** cream paper (`#f5f1e4`), nunca blanco puro.
- **Acento de marca:** verde `fresh grass` (`#8ed462`).
- **Tipografía única:** Inter, 400 y 500, en escalas de 9 a 144px.
- **Cards y botones:** border-radius de 50px (estilo sticker).
- **Elevación:** sin sombras; la jerarquía se construye con la pila de superficies cream → white → sandstone.

---

## 📌 Roadmap del POC (4 semanas)

| Semana | Foco | Entregable |
|--------|------|------------|
| 1 | Setup + Auth | Monorepo funcionando, login/registro, BD conectada |
| 2 | Perfil + Home | Onboarding, perfil, dashboard |
| 3 | Learning + AI Tutor | 5 categorías con lecciones, chat con IA |
| 4 | Monitoring + Wellness + Polish | Heatmap, streaks, mensajes motivacionales, build iOS+Android |

---

## 📄 Licencia

MIT.
