# 🐘 Configurar Supabase en 5 minutos

> SapiensaLab usa Supabase como base de datos PostgreSQL gestionada. No necesitas instalar nada local.

---

## 1. Crear proyecto

1. Ve a [supabase.com](https://supabase.com) y crea una cuenta (gratis).
2. Click en **"New project"**.
3. Elige organización, nombre (`sapiensalab`) y una contraseña fuerte para la BD.
4. Espera ~1 minuto a que se aprovisione.

## 2. Obtener connection string

1. En tu proyecto, ve a **Project Settings → Database**.
2. Sección **Connection string → URI**.
3. Cambia el modo a **Transaction** (recomendado para backend NestJS).
4. Copia la URL. Se ve así:
   ```
   postgresql://postgres.xxxx:[YOUR-PASSWORD]@aws-0-eu-central-1.pooler.supabase.com:6543/postgres
   ```

## 3. Crear las tablas (opcional, recomendado)

Tienes 2 opciones:

### Opción A — Automática (rápido)
El backend tiene `synchronize: true` en desarrollo. Al arrancar creará todas las tablas por ti. Solo necesitas que la URL esté bien.

### Opción B — Manual (control fino)
1. Ve a **SQL Editor** en tu dashboard de Supabase.
2. Pega el contenido de [`supabase/schema.sql`](../supabase/schema.sql).
3. Click **Run**. Esto crea todas las tablas y triggers.

## 4. Sembrar contenido de ejemplo

Una vez la BD esté lista:

```bash
cd backend
cp .env.example .env
# Edita .env y rellena DATABASE_URL con la URL de Supabase
npm install
npm run seed
```

Esto crea:
- 7 lecciones de inglés (vocabulary, grammar, reading, listening, writing) con 24 ejercicios.
- 15 mensajes motivacionales.
- 8 técnicas de estudio validadas.

## 5. Configurar la API key de MiniMax M3

El AI Tutor usa MiniMax M3. Sin la API key, el chat funciona con respuestas mock (suficiente para desarrollo).

Cuando tengas la key, edita `backend/.env`:

```env
MINIMAX_API_KEY=sk-xxxxxxxxxxxxxxxx
MINIMAX_BASE_URL=https://api.minimax.chat/v1
MINIMAX_MODEL=MiniMax-M3
```

## 6. Arrancar todo

```bash
# Terminal 1 — backend
cd backend
npm run start:dev

# Terminal 2 — app móvil
cd mobile
flutter pub get
flutter run
```

---

## 🔧 Solución de problemas

### "password authentication failed"
La contraseña de la URL no coincide con la del proyecto. Vuelve a **Project Settings → Database** y "Reset database password" si es necesario.

### "connection refused" / timeout
- Supabase bloquea conexiones externas por defecto en algunos planes. Asegúrate de estar en plan gratuito o superior.
- Verifica que tu IP no está en una región restringida.

### "relation does not exist" al hacer seed
Las tablas no se han creado. Usa la opción B (SQL Editor) o espera a que el backend arranque con `synchronize: true`.

### El seed tarda mucho
Es normal. Inserta ~50 filas. Si tarda más de 30s, revisa la conexión a internet.

---

## 🔒 Seguridad (importante para producción)

1. Cambia `JWT_SECRET` en `.env` a un valor aleatorio de 64+ caracteres.
2. Habilita **Row Level Security (RLS)** en Supabase si quieres que el cliente acceda directamente.
3. No commitees `.env` al repositorio (ya está en `.gitignore`).
