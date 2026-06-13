# Sistema de Diseño — MindMarket (referencia para SapiensaLab)

> Esta es la guía de estilo que usaremos en toda la app móvil. La arquitectura de la información, la paleta de color, la tipografía y los componentes principales están definidos aquí.

---

## 🎨 Tema

**Light** — fondo cream paper cálido, nunca blanco nuclear.

---

## 🧱 Principios

1. **El canvas es warm, no blanco.** Toda la app vive sobre `#f5f1e4`. El blanco puro se reserva para cards elevadas y para la navegación flotante.
2. **El tipo Inter lo carga todo.** De 9px a 144px, sin segunda familia. El tracking apretado (-0.06em) a tamaño display es la firma visual.
3. **Sticker-soft.** Todos los radios son generosos (50px en cards, nav y botones; 63.75px en contenedores de ilustración; 10px solo en micro-chips).
4. **Color decorativo, no funcional.** Verde = acento estructural (nav, borders). Coral, azul, amarillo = atmósfera de ilustración, nunca estados de éxito/error.
5. **Sin sombras, sin gradientes.** La elevación se construye con la pila cream → white → sandstone.
6. **Ilustración manda.** Sin fotografía, sin screenshots, sin 3D. Personajes paper-cut con colores planos y contornos marcados.

---

## 🎨 Tokens de color

| Token | Valor | Uso |
|-------|-------|-----|
| `--color-fresh-grass` | `#8ed462` | Acento de marca — nav strokes, card borders, highlights |
| `--color-cream-paper` | `#f5f1e4` | Fondo principal de páginas |
| `--color-ink-black` | `#2c2e2a` | Texto principal, iconos, borders primarios |
| `--color-pure-white` | `#ffffff` | Cards elevadas, nav flotante, texto sobre ilustraciones oscuras |
| `--color-sandstone` | `#e0dbce` | Superficies recessed o secundarias |
| `--color-stone-gray` | `#80827f` | Texto muteado, borders de links |
| `--color-hairline-mist` | `#d5d5d4` | Divisores muy sutiles, borders low-contrast |
| `--color-pure-ink` | `#000000` | Iconos con máximo contraste, texto alto contraste |
| `--color-sky-pop` | `#2ba0ff` | Acento decorativo de ilustración, dot en CTA |
| `--color-coral-pop` | `#ff705d` | Acento decorativo rojo, CTA de servicio |
| `--color-sunshine-pop` | `#f5e211` | Highlight de footer, amarillo cálido |

### Superficies (jerarquía de elevación)

| Nivel | Token | Valor |
|-------|-------|-------|
| 0 | `--surface-cream-paper` | `#f5f1e4` (canvas) |
| 1 | `--surface-pure-white` | `#ffffff` (cards) |
| 2 | `--surface-sandstone` | `#e0dbce` (recessed) |

---

## ✍️ Tipografía

**Único tipo:** Inter (Google Fonts). Sin sustituciones.

| Peso | Uso |
|------|-----|
| 400 | Texto body, subheadings |
| 500 | Headings, display, botones, links |

### Escala

| Rol | Tamaño | Line-height | Letter-spacing |
|-----|--------|-------------|----------------|
| `body-sm` | 15px | 1.5 | — |
| `body-lg` | 18px | 1.5 | — |
| `subheading` | 20px | 1.25 | — |
| `heading-sm` | 30px | 1.2 | — |
| `heading` | 53px | 1.15 | -2.12px |
| `heading-lg` | 81px | 1.2 | -4.86px |
| `display` | 140px | 0.95 | -8.4px |
| `display-lg` | 144px | 0.95 | -8.64px |

> **Regla de oro:** los headings de página primaria nunca bajan de 53px. Si reduces el display, pierdes la autoridad editorial.

---

## 📐 Spacing y radios

**Unidad base:** 4px.

### Spacing scale

| Token | Valor |
|-------|-------|
| `--spacing-4` | 4px |
| `--spacing-20` | 20px |
| `--spacing-60` | 60px |
| `--spacing-136` | 136px |
| `--spacing-216` | 216px |

### Border radius

| Elemento | Valor |
|----------|-------|
| Nav flotante | 50px |
| Cards | 50–64px |
| Botones | 50px |
| Chips micro | 10px |
| Contenedores de ilustración | 63.75px |

### Layout

- Max-width de cards de contenido: 600–700px.
- Padding interno de card: 20–21px.
- Gap entre elementos: 17–21px.
- Section gap vertical: 80–120px.

---

## 🧩 Componentes clave

### 1. Floating Pill Navigation

Barra blanca flotante con `border-radius: 50px`. Contiene:

- Logo (cuadrado redondeado, 10–20px radius) + wordmark.
- Links (15px Inter 500, `#2c2e2a`).
- Botón menú circular (40px) con fill `#8ed462`.
- CTA pill (50px radius, white background).

En móvil se transforma en un **bottom nav** con 5 tabs.

### 2. Primary CTA Button

- White background, 50px radius.
- 11px vertical / 20px horizontal padding.
- 15px Inter 500, `#2c2e2a`.
- Icono circular pequeño (azul o coral) embebido al final como affordance de acción.
- Sin fill cromático para CTA primario global.

### 3. Service Action Button (CTA secundario)

- White background, 50px radius.
- Background fill coral (`#ff705d`).
- Texto blanco 15px Inter 500.
- Icono blanco embebido.

### 4. Content Card

- White surface, 50–64px border-radius.
- 21px padding interno.
- Heading 30px Inter 500 `#2c2e2a`.
- Body 17px Inter 400.
- Sin sombra, sin border (la diferencia con el cream basta).

### 5. Hero Display Block

- Full-bleed sobre cream canvas.
- Headline 140–144px Inter 500, `#2c2e2a`, letter-spacing -8.4px, line-height 0.95.
- Subheadline 17–20px Inter 400.
- Ilustración paper-cut sangrando desde abajo.

### 6. Illustration Hero Panel

- Personajes paper-cut con colores flat (green, blue, coral, yellow, purple, white).
- Sin frames, sin masks, sin clipping redondeado.
- Overlapping dinámico, limbs fuera del contenedor implícito.

### 7. Footer Accent Block

- Full-width band amarillo `#f5e211` al final de ciertas pantallas.
- Padding generoso (50px+).
- Cierre visual cálido.

---

## ✅ Do

- **Cream como canvas**, nunca blanco puro de fondo.
- **Border-radius 50px** en cards, botones y nav.
- **Display 140–144px** Inter 500 con tracking -0.06em.
- **Verde solo en nav, borders y toggles.** Nunca como texto ni como fill grande.
- **Ink black `#2c2e2a`** para texto principal, no pure black.
- **Un solo acento cromático** por componente (green-structural, coral-action, o ghost con dot).
- **Inter único** — sin segunda familia.

## ❌ Don't

- **No** introducir serif ni otra display font.
- **No** usar colores acento (azul, coral, amarillo) como estados semánticos.
- **No** corners sharp (0–4px).
- **No** white card sobre white background — siempre contrastar con cream o border.
- **No** shadows ni gradients para elevación.
- **No** mezclar varios acentos cromáticos en un mismo componente.
- **No** bajar de 53px en headings de página primaria.

---

## 🗺️ Aplicación a las pantallas de SapiensaLab

| Pantalla | Componentes MindMarket |
|----------|------------------------|
| Welcome | Hero Display Block + CTA ghost + ilustración paper-cut |
| Login / Signup | Content Card centrada (max 400px) + Service Action Button |
| Onboarding | Headline-sm + Content Cards en pila |
| Home | Múltiples Content Cards en grid vertical, tipografía grande |
| Learning | Content Cards por categoría + chips de nivel |
| AI Tutor | Content Card de chat con input pill |
| Monitoring | Content Cards de stats + heatmap (mismo lenguaje) |
| Wellness | Headline-sm + Content Card de mensaje diario |
| Profile | Content Card centrada con foto y stats |
| Innovation | Lista de Content Cards de técnicas |

---

## 📚 Referencias similares

- **Duolingo** — paper-cut illustrations + warm neutrals.
- **Headspace** — cream canvas + oversized friendly type.
- **Mailchimp** — editorial illustration-led.
- **Figma Config** — floating pill nav + cream surfaces.
- **Notion** — light, breathable, minimal chrome.
