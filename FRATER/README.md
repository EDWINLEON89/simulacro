# FRATER – Sitio Web Oficial
## Guía de desarrollo para Visual Studio Code

---

## 📁 Estructura del proyecto

```
frater/
│
├── index.html              ← Página principal
├── css/
│   ├── style.css           ← Estilos globales (colores, fuentes, navbar, footer)
│   └── actividades.css     ← Estilos exclusivos para la página de actividades
├── js/
│   ├── main.js             ← Navbar, animaciones, formulario de contacto, newsletter
│   └── actividades.js      ← Sistema de actividades (CRUD con localStorage)
├── images/                 ← Coloca aquí tus imágenes locales
└── pages/
    ├── nosotros.html       ← Sobre Nosotros
    ├── visitas.html        ← Visitas
    ├── reuniones.html      ← Reuniones Formativas
    ├── cursillos.html      ← Cursillos
    ├── retiro.html         ← Retiro Espiritual
    └── actividades.html    ← Gestión y visualización de actividades
```

---

## 🚀 Cómo abrir en VS Code

1. Abre VS Code
2. Ve a **Archivo → Abrir Carpeta** y selecciona la carpeta `frater`
3. Instala la extensión **Live Server** (busca "Live Server" en Extensiones)
4. Haz clic derecho en `index.html` → **"Open with Live Server"**

---

## ✏️ Personalizaciones frecuentes

### Cambiar colores del sitio
Abre `css/style.css` y edita las variables al inicio:

```css
:root {
  --gold:      #D4A017;   /* Color dorado principal */
  --red-acc:   #C0392B;   /* Rojo acento (misión, categorías) */
  --dark:      #1A1209;   /* Fondo oscuro (hero, footer) */
  --cream:     #FDF8F0;   /* Fondo claro */
}
```

### Cambiar fuentes
En `css/style.css` busca `--font-display` y `--font-body`. Puedes cambiar las fuentes de Google Fonts en el `<head>` de cada HTML.

### Cambiar el eslogan o textos principales
Abre `index.html` y edita el bloque `.hero-content`:
```html
<h1>Cada persona es<br><em>hijo amado de Dios</em></h1>
```

---

## 📲 Redes sociales

Para actualizar los links de redes sociales busca en `index.html` y en todos los `pages/`:

```html
<a href="https://facebook.com/FRATER" ...>
<a href="https://instagram.com/FRATER" ...>
<a href="https://youtube.com/@FRATER" ...>
```

Reemplaza `FRATER` con el nombre de usuario real de cada red.

---

## 📸 Publicar actividades

1. Abre `pages/actividades.html` en el navegador
2. Haz clic en **"Publicar nueva actividad"**
3. Completa: título, categoría, descripción, fecha e imagen (URL)
4. Las actividades se guardan en `localStorage` del navegador
5. Las últimas 3 aparecen automáticamente en el inicio

> **Para producción**: cambia `localStorage` por una llamada a tu API/base de datos en `js/actividades.js`

---

## 📧 Activar el formulario de contacto

El formulario actual simula el envío. Para activarlo usa:

### Opción 1 – Formspree (gratis, sin backend):
1. Regístrate en https://formspree.io
2. Crea un formulario y copia tu endpoint
3. En `js/main.js`, reemplaza la simulación:

```js
const res = await fetch('https://formspree.io/f/TU_ID', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({ nombre, email, mensaje })
});
```

### Opción 2 – EmailJS (sin backend):
1. Regístrate en https://emailjs.com
2. Sigue su documentación para integrar con `emailjs.send()`

---

## ➕ Agregar más páginas

1. Copia `pages/nosotros.html` como base
2. Cambia el contenido del `<main>` o secciones internas
3. Actualiza el menú en **todos** los archivos HTML (busca `nav-links`)

---

## 🎨 Sin Bootstrap

Este proyecto usa **CSS puro con variables** — no depende de Bootstrap. Esto lo hace más liviano y fácil de personalizar sin conflictos.

---

## 💡 Cosas que puedes pedir añadir

- ✅ Galería de fotos por actividad
- ✅ Mapa de ubicación de parroquias
- ✅ Sistema de registro de voluntarios con exportación a Excel
- ✅ Página de blog / noticias con editor
- ✅ WhatsApp flotante
- ✅ Modo oscuro
- ✅ Versión en otro idioma (inglés, quechua, etc.)
- ✅ Integración con Google Forms para inscripciones

---

© 2024 FRATER — Movimiento de inclusión y fe
