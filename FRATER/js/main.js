/**
 * FRATER – JavaScript Principal
 * Archivo: js/main.js
 */

// ---------- NAVBAR scroll + toggle ----------
const navbar = document.getElementById('navbar');
const navToggle = document.getElementById('navToggle');
const navLinks = document.getElementById('navLinks');

window.addEventListener('scroll', () => {
  if (window.scrollY > 60) navbar.classList.add('scrolled');
  else navbar.classList.remove('scrolled');
});

if (navToggle && navLinks) {
  navToggle.addEventListener('click', () => {
    navLinks.classList.toggle('open');
  });
  // Cerrar al hacer click en enlace
  navLinks.querySelectorAll('a').forEach(link => {
    link.addEventListener('click', () => navLinks.classList.remove('open'));
  });
}

// ---------- Animaciones scroll (fade-in) ----------
const observer = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      entry.target.classList.add('visible');
    }
  });
}, { threshold: 0.12 });

document.querySelectorAll('.fade-in, .mision-card, .valor-item, .act-card').forEach(el => {
  el.classList.add('fade-in');
  observer.observe(el);
});

// ---------- Formulario de contacto ----------
function enviarMensaje() {
  const nombre  = document.getElementById('formNombre')?.value.trim();
  const email   = document.getElementById('formEmail')?.value.trim();
  const mensaje = document.getElementById('formMensaje')?.value.trim();
  const msg     = document.getElementById('formMsg');

  if (!nombre || !email || !mensaje) {
    if (msg) { msg.style.color = '#e74c3c'; msg.textContent = 'Por favor completa todos los campos.'; }
    return;
  }
  if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
    if (msg) { msg.style.color = '#e74c3c'; msg.textContent = 'Ingresa un correo electrónico válido.'; }
    return;
  }

  // Simulación de envío (integra con EmailJS, Formspree, etc.)
  if (msg) {
    msg.style.color = '#D4A017';
    msg.textContent = '✓ ¡Mensaje enviado! Nos pondremos en contacto pronto.';
  }
  document.getElementById('formNombre').value = '';
  document.getElementById('formEmail').value  = '';
  document.getElementById('formMensaje').value = '';
}

// ---------- Newsletter ----------
function suscribirNewsletter() {
  const input = document.getElementById('newsletterEmail');
  const msg   = document.getElementById('newsletterMsg');
  if (!input || !msg) return;

  const email = input.value.trim();
  if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
    msg.style.color = '#e74c3c';
    msg.textContent = 'Ingresa un correo válido.';
    return;
  }
  msg.style.color = '#D4A017';
  msg.textContent = '✓ ¡Suscrito! Pronto recibirás noticias.';
  input.value = '';
}

// ---------- Año activo en footer ----------
const yearEl = document.querySelector('.footer-bottom p');
if (yearEl && yearEl.textContent.includes('2024')) {
  yearEl.textContent = yearEl.textContent.replace('2024', new Date().getFullYear());
}
