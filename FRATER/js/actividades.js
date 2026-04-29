/**
 * FRATER – Sistema de Actividades
 * Archivo: js/actividades.js
 *
 * Aquí se gestiona el almacenamiento local de actividades.
 * Para agregar una actividad ve a pages/admin.html
 */

const STORAGE_KEY = 'frater_actividades';

// Actividades de ejemplo (se reemplazarán por las reales)
const actividadesDefault = [
  {
    id: 1,
    titulo: "Visita de acompañamiento – Parroquia San Pedro",
    descripcion: "Compartimos un tarde llena de alegría con nuestros amigos de la parroquia, acompañando su camino de fe.",
    categoria: "Visita",
    fecha: "2024-11-10",
    imagen: "../img/imagenes/visitajo.jfif"
  },
  {
    id: 2,
    titulo: "Cursillo de formación espiritual",
    descripcion: "Tres días de reflexión y encuentro donde cada participante vivió una experiencia transformadora de fe e inclusión.",
    categoria: "Cursillo",
    fecha: "2024-10-25",
    imagen: ""
  },
  {
    id: 3,
    titulo: "Retiro espiritual anual",
    descripcion: "Nuestro retiro anual reunió a más de 50 personas en un espacio de oración, comunidad y crecimiento personal.",
    categoria: "Retiro",
    fecha: "2024-09-15",
    imagen: ""
  }
];

// ---------- API de actividades ----------

function getActividades() {
  try {
    const data = localStorage.getItem(STORAGE_KEY);
    if (!data) {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(actividadesDefault));
      return actividadesDefault;
    }
    return JSON.parse(data);
  } catch (e) {
    return actividadesDefault;
  }
}

function saveActividad(actividad) {
  const lista = getActividades();
  actividad.id = Date.now();
  lista.unshift(actividad);
  localStorage.setItem(STORAGE_KEY, JSON.stringify(lista));
  return actividad;
}

function deleteActividad(id) {
  const lista = getActividades().filter(a => a.id !== id);
  localStorage.setItem(STORAGE_KEY, JSON.stringify(lista));
}

function updateActividad(id, datos) {
  const lista = getActividades().map(a => a.id === id ? { ...a, ...datos } : a);
  localStorage.setItem(STORAGE_KEY, JSON.stringify(lista));
}

// ---------- Render en inicio (últimas 3) ----------

function renderActividadesHome() {
  const grid = document.getElementById('actividadesHome');
  if (!grid) return;

  const lista = getActividades().slice(0, 3);

  if (lista.length === 0) {
    grid.innerHTML = '<p class="cargando">Aún no hay actividades publicadas.</p>';
    return;
  }

  grid.innerHTML = lista.map(a => actividadCardHTML(a)).join('');
}

function actividadCardHTML(a) {
  const fecha = a.fecha ? new Date(a.fecha + 'T12:00:00').toLocaleDateString('es-ES', { day: 'numeric', month: 'long', year: 'numeric' }) : '';
  const imgHTML = a.imagen
    ? `<img src="${a.imagen}" alt="${a.titulo}" />`
    : `<span>♥</span>`;

  return `
    <div class="act-card fade-in">
      <div class="act-card-img">${imgHTML}</div>
      <div class="act-card-body">
        <span class="act-tag">${a.categoria || 'Actividad'}</span>
        <h4>${a.titulo}</h4>
        <p>${a.descripcion}</p>
        ${fecha ? `<p class="act-date">📅 ${fecha}</p>` : ''}
      </div>
    </div>
  `;
}

// Ejecutar al cargar la página
document.addEventListener('DOMContentLoaded', renderActividadesHome);
