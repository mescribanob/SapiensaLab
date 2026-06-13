# Setup del proyecto

> Cómo arrancar SapiensaLab en local.

---

## Prerrequisitos

- **Node.js** ≥ 20
- **Flutter** ≥ 3.24 (Dart 3.5+)
- **Supabase** — proyecto creado en [supabase.com](https://supabase.com)
- **Cuenta MiniMax** — API key de M3
- **Git**

---

## 1. Clonar el repositorio

```bash
git clone https://github.com/mescribanob/SapiensaLab.git
cd SapiensaLab
```

---

## 2. Configurar variables de entorno

```bash
cp .env.example backend/.env
cp .env.example mobile/.env
```

Edita `backend/.env` y rellena:

```env
DATABASE_URL=postgresql://postgres:[PASSWORD]@db.[REF].supabase.co:5432/postgres
JWT_SECRET=un-secreto-muy-largo-y-aleatorio
MINIMAX_API_KEY=sk-...
```

Y en `mobile/.env`:

```env
API_BASE_URL=http://localhost:3000/api/v1
```

> **Nota para emuladores:**
> - iOS Simulator: `http://localhost:3000` funciona.
> - Android Emulator: usa `http://10.0.2.2:3000` (loopback hacia el host).

---

## 3. Levantar el backend

```bash
cd backend
npm install
npm run start:dev
```

La API arranca en `http://localhost:3000`. Health check: `GET /api/v1/health`.

Swagger docs: `http://localhost:3000/api/docs`.

### Migraciones y seed

```bash
npm run migration:run    # crea las tablas en Supabase
npm run seed             # carga lecciones y ejercicios de ejemplo
```

---

## 4. Levantar la app móvil

```bash
cd mobile
flutter pub get
flutter run
```

### Compilar para producción

```bash
# Android (APK)
flutter build apk --release

# Android (App Bundle para Play Store)
flutter build appbundle --release

# iOS
flutter build ios --release
```

---

## 5. (Opcional) Base de datos local con Docker

Si quieres trabajar sin depender de Supabase, puedes arrancar un Postgres local:

```bash
docker-compose up -d
```

Y luego cambia `DATABASE_URL` en `backend/.env`:

```env
DATABASE_URL=postgresql://sapiensalab:sapiensalab@localhost:5432/sapiensalab
```

---

## 🆘 Troubleshooting

- **`flutter pub get` falla**: comprueba la versión de Dart con `flutter --version`.
- **Backend no conecta a Supabase**: revisa que la URL y la contraseña son correctas, y que tu IP está permitida en el dashboard.
- **Pantallas blancas en Android**: asegúrate de que `API_BASE_URL` usa `10.0.2.2` en lugar de `localhost`.
- **Error de CORS**: añade el origen (ej. `http://localhost:8080`) a `CORS_ORIGINS` en `backend/.env`.

---

## 📞 Contacto

¿Problemas? Abre un issue en GitHub: [github.com/mescribanob/SapiensaLab/issues](https://github.com/mescribanob/SapiensaLab/issues)
