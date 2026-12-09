/* ==========================================================================
   NAVEGACIÓN RÁPIDA EN CABECERA + MENÚ MÓVIL — UMBRAL
   ========================================================================== */

function toggleMobileMenu() {
    const navLinks = document.getElementById('navLinks');
    if (navLinks) {
        navLinks.classList.toggle('open');
    }
}

function closeMobileMenu() {
    const navLinks = document.getElementById('navLinks');
    if (navLinks) {
        navLinks.classList.remove('open');
    }
}

function actualizarEnlaceActivo() {
    const secciones = document.querySelectorAll('section[id]');
    const enlaces = document.querySelectorAll('.nav-links .nav-item');
    const scrollPos = window.scrollY + 150;

    secciones.forEach(sec => {
        const top = sec.offsetTop;
        const height = sec.offsetHeight;
        const id = sec.getAttribute('id');

        if (scrollPos >= top && scrollPos < top + height) {
            enlaces.forEach(link => {
                link.classList.toggle('active', link.getAttribute('href') === `#${id}`);
            });
        }
    });
}

window.addEventListener('scroll', actualizarEnlaceActivo);

/* ==========================================================================
   LÓGICA INTERACTIVA DEL LOGO Y PANELES HUD — UMBRAL
   ========================================================================== */

let rotacionActual = 0;

function selectTriangle(color) {
    const logoContainer = document.getElementById('umbralLogoContainer');
    const logoSvg = logoContainer.querySelector('.logo-svg-pure');
    const glowBackdrop = document.getElementById('glowBackdrop');
    const titleHighlight = document.getElementById('titleHighlight');
    const dynamicCard = document.getElementById('dynamicCard');

    logoContainer.classList.remove('theme-default', 'theme-yellow', 'theme-red', 'theme-cyan');

    document.querySelectorAll('.content-panel').forEach(panel => {
        panel.classList.remove('active-panel');
    });

    dynamicCard.style.display = 'block';

    rotacionActual += 360;
    logoSvg.style.transform = `rotate(${rotacionActual}deg)`;
    logoContainer.style.transform = 'scale(1.03)';

    if (color === 'yellow') {
        logoContainer.classList.add('theme-yellow');
        glowBackdrop.style.background = '#ffcc00';
        titleHighlight.style.color = '#ffcc00';
        dynamicCard.style.borderColor = 'rgba(255, 204, 0, 0.5)';
        actualizarEsquinasHUD('#ffcc00');
        document.getElementById('panelYellow').classList.add('active-panel');

    } else if (color === 'red') {
        logoContainer.classList.add('theme-red');
        glowBackdrop.style.background = '#ff2a4b';
        titleHighlight.style.color = '#ff2a4b';
        dynamicCard.style.borderColor = 'rgba(255, 42, 75, 0.5)';
        actualizarEsquinasHUD('#ff2a4b');
        document.getElementById('panelRed').classList.add('active-panel');

    } else if (color === 'cyan') {
        logoContainer.classList.add('theme-cyan');
        glowBackdrop.style.background = '#00d2ff';
        titleHighlight.style.color = '#00d2ff';
        dynamicCard.style.borderColor = 'rgba(0, 210, 255, 0.5)';
        actualizarEsquinasHUD('#00d2ff');
        document.getElementById('panelCyan').classList.add('active-panel');
    }

    dynamicCard.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
}

function actualizarEsquinasHUD(colorHex) {
    document.querySelectorAll('.hud-corner').forEach(corner => {
        corner.style.borderColor = colorHex;
    });
}

function resetView() {
    const logoContainer = document.getElementById('umbralLogoContainer');
    const logoSvg = logoContainer.querySelector('.logo-svg-pure');
    const glowBackdrop = document.getElementById('glowBackdrop');
    const titleHighlight = document.getElementById('titleHighlight');
    const dynamicCard = document.getElementById('dynamicCard');

    logoContainer.classList.remove('theme-yellow', 'theme-red', 'theme-cyan');
    logoContainer.classList.add('theme-default');
    logoContainer.style.transform = 'scale(1)';

    rotacionActual = 0;
    logoSvg.style.transform = 'rotate(0deg)';

    glowBackdrop.style.background = '#00d2ff';
    titleHighlight.style.color = '#00d2ff';

    dynamicCard.style.display = 'none';
    document.querySelectorAll('.content-panel').forEach(panel => {
        panel.classList.remove('active-panel');
    });
}

/* ==========================================================================
   RECORRIDO INTERACTIVO POR PASOS CON BOTÓN MANUAL — UMBRAL
   ========================================================================== */

let pasoManualActual = 0;

const pasosDispositivoUMBRAL = [
    {
        badge: 'PASO 01 DE 05 // AHORRO',
        color: '#00d2ff',
        titulo: '01. Reposo Inteligente (Bajo Consumo)',
        descripcion: 'Cuando el aire de tu habitación está limpio y estable, UMBRAL entra en modo de suspensión inteligente. Así evita desgastar los sensores internos y ahorra energía mientras vigila en segundo plano.',
        svg: `
            <svg viewBox="0 0 320 180">
                <rect x="95" y="35" width="130" height="110" rx="16" fill="#0e1624" stroke="#00d2ff" stroke-width="2.5"/>
                <circle cx="160" cy="90" r="14" fill="#00d2ff" opacity="0.85">
                    <animate attributeName="r" values="10;16;10" dur="3s" repeatCount="indefinite"/>
                    <animate attributeName="opacity" values="0.4;1;0.4" dur="3s" repeatCount="indefinite"/>
                </circle>
                <text x="160" y="130" text-anchor="middle" fill="#8b9bb4" font-family="JetBrains Mono" font-size="11">MODO REPOSO</text>
            </svg>`
    },
    {
        badge: 'PASO 02 DE 05 // MULTI-SENSOR',
        color: '#00d2ff',
        titulo: '02. Despertar y Captura Multi-Sensor de Partículas Malas',
        descripcion: 'El núcleo despierta y activa su matriz de sensores para analizar todas las partículas y gases dañinos del ambiente: sensor óptico láser para micropartículas (PM2.5 y PM10), sensor NDIR infrarrojo para dióxido de carbono (CO₂) y sensor electroquímico/MOX para monóxido de carbono (CO), humo y gases tóxicos (COV).',
        svg: `
            <svg viewBox="0 0 320 180">
                <rect x="75" y="25" width="170" height="130" rx="14" fill="#0e1624" stroke="#00d2ff" stroke-width="2.5"/>
                <path d="M 15 65 Q 105 65, 160 90 T 305 65" fill="none" stroke="#00d2ff" stroke-width="2" stroke-dasharray="6 5">
                    <animate attributeName="stroke-dashoffset" from="22" to="0" dur="1.3s" repeatCount="indefinite"/>
                </path>
                <path d="M 15 115 Q 105 115, 160 90 T 305 115" fill="none" stroke="#ffcc00" stroke-width="2" stroke-dasharray="6 5">
                    <animate attributeName="stroke-dashoffset" from="22" to="0" dur="1.3s" repeatCount="indefinite"/>
                </path>
                <circle cx="118" cy="65" r="14" fill="rgba(0,210,255,0.18)" stroke="#00d2ff" stroke-width="2"/>
                <text x="118" y="68" text-anchor="middle" fill="#00d2ff" font-family="JetBrains Mono" font-size="8" font-weight="bold">PM2.5</text>

                <circle cx="202" cy="65" r="14" fill="rgba(255,204,0,0.18)" stroke="#ffcc00" stroke-width="2"/>
                <text x="202" y="68" text-anchor="middle" fill="#ffcc00" font-family="JetBrains Mono" font-size="8" font-weight="bold">CO₂</text>

                <circle cx="160" cy="120" r="15" fill="rgba(255,42,75,0.18)" stroke="#ff2a4b" stroke-width="2"/>
                <text x="160" y="123" text-anchor="middle" fill="#ff2a4b" font-family="JetBrains Mono" font-size="8" font-weight="bold">CO/COV</text>
            </svg>`
    },
    {
        badge: 'PASO 03 DE 05 // COMPARACIÓN OMS',
        color: '#ffcc00',
        titulo: '03. Contraste contra los Límites de la OMS',
        descripcion: 'El microcontrolador filtra los datos obtenidos y los compara en milisegundos contra los valores oficiales de la Organización Mundial de la Salud (PM2.5 ≤ 15 µg/m³ y CO₂ ≤ 700 ppm) para evaluar si hay riesgo.',
        svg: `
            <svg viewBox="0 0 320 180">
                <rect x="45" y="45" width="85" height="90" rx="10" fill="#0e1624" stroke="#00d2ff" stroke-width="2"/>
                <text x="87" y="94" text-anchor="middle" fill="#00d2ff" font-family="JetBrains Mono" font-size="11" font-weight="bold">SENSOR</text>
                <line x1="135" y1="90" x2="185" y2="90" stroke="#ffcc00" stroke-width="3" stroke-dasharray="5 5">
                    <animate attributeName="stroke-dashoffset" from="20" to="0" dur="1s" repeatCount="indefinite"/>
                </line>
                <rect x="190" y="45" width="85" height="90" rx="10" fill="#0e1624" stroke="#ffcc00" stroke-width="2.5"/>
                <text x="232" y="94" text-anchor="middle" fill="#ffcc00" font-family="JetBrains Mono" font-size="11" font-weight="bold">OMS</text>
            </svg>`
    },
    {
        badge: 'PASO 04 DE 05 // ALERTA VISUAL',
        color: '#ff2a4b',
        titulo: '04. Encendido de la Matriz Triangular de Alerta',
        descripcion: 'Según el diagnóstico, UMBRAL ilumina su triángulo correspondiente: Azul si el aire está óptimo, Amarillo si conviene ventilar 10 minutos, o Rojo si se detecta un nivel peligroso.',
        svg: `
            <svg viewBox="0 0 320 180">
                <polygon points="160,152 85,32 235,32" fill="#0e1624" stroke="#ffffff" stroke-width="3"/>
                <polygon points="154,46 106,46 130,86" fill="#ffcc00"/>
                <polygon points="166,46 214,46 190,86" fill="#ff2a4b">
                    <animate attributeName="opacity" values="1;0.35;1" dur="1.1s" repeatCount="indefinite"/>
                </polygon>
                <polygon points="136,94 184,94 160,134" fill="#00d2ff"/>
            </svg>`
    },
    {
        badge: 'PASO 05 DE 05 // SOLUCIÓN Y RETORNO',
        color: '#00d2ff',
        titulo: '05. Guía de Acción y Estabilización del Aire',
        descripcion: 'Una vez que ventilas la habitación o enciendes un purificador, UMBRAL verifica que los niveles regresen a la zona segura y vuelve automáticamente a su ciclo autónomo de protección.',
        svg: `
            <svg viewBox="0 0 320 180">
                <circle cx="160" cy="90" r="52" fill="rgba(0,210,255,0.1)" stroke="#00d2ff" stroke-width="3"/>
                <polyline points="138,92 154,108 186,74" fill="none" stroke="#00d2ff" stroke-width="5" stroke-linecap="round" stroke-linejoin="round"/>
                <text x="160" y="162" text-anchor="middle" fill="#00d2ff" font-family="JetBrains Mono" font-size="11" font-weight="bold">ENTORNO ESTABILIZADO</text>
            </svg>`
    }
];

function renderizarPasoManual() {
    const paso = pasosDispositivoUMBRAL[pasoManualActual];
    const visualStage = document.getElementById('wizVisualStage');
    if (!visualStage) return;

    document.getElementById('wizBadge').textContent = paso.badge;
    document.getElementById('wizBadge').style.color = paso.color;
    document.getElementById('wizBadge').style.borderColor = paso.color;

    visualStage.innerHTML = paso.svg;
    document.getElementById('wizTitle').textContent = paso.titulo;
    document.getElementById('wizDesc').textContent = paso.descripcion;
    document.querySelector('.wizard-text-stage').style.borderLeftColor = paso.color;

    document.querySelectorAll('.w-dot').forEach((dot, idx) => {
        dot.classList.toggle('active', idx === pasoManualActual);
        dot.style.background = idx === pasoManualActual ? paso.color : 'rgba(255, 255, 255, 0.14)';
    });

    const btnPrev = document.getElementById('btnWizPrev');
    const btnNextText = document.getElementById('btnWizNextText');

    btnPrev.disabled = (pasoManualActual === 0);
    btnNextText.textContent = (pasoManualActual === pasosDispositivoUMBRAL.length - 1)
        ? 'Volver al Paso 1'
        : 'Siguiente Paso';
}

function cambiarPasoManual(direccion) {
    if (direccion === 1 && pasoManualActual === pasosDispositivoUMBRAL.length - 1) {
        pasoManualActual = 0;
    } else {
        pasoManualActual = Math.max(0, Math.min(pasosDispositivoUMBRAL.length - 1, pasoManualActual + direccion));
    }
    renderizarPasoManual();
}

document.addEventListener('DOMContentLoaded', () => {
    renderizarPasoManual();
    actualizarEnlaceActivo();
});