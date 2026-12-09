<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UMBRAL — Estación de Monitoreo Ambiental</title>
    
    <!-- Tipografías de Ingeniería: Space Grotesk, Plus Jakarta Sans y JetBrains Mono -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=JetBrains+Mono:wght@500;700;800&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Space+Grotesk:wght@600;700&display=swap" rel="stylesheet">
    
    <!-- Iconos Lucide -->
    <script src="https://unpkg.com/lucide@latest"></script>
   <link rel="stylesheet" href="${pageContext.request.contextPath}/estilos/aire.css?v=29">
</head>
<body>

    <!-- NAVBAR CON ENLACES RÁPIDOS ARRIBA A LA DERECHA -->
    <header class="navbar">
        <div class="nav-container">
            <div class="brand-logo-group" onclick="resetView()">
                <img src="${pageContext.request.contextPath}/UNBRAL.PNG" 
                     onerror="if(!this.dataset.t){this.dataset.t=1;this.src='${pageContext.request.contextPath}/imagenes/UNBRAL.PNG';}else if(this.dataset.t==1){this.dataset.t=2;this.src='${pageContext.request.contextPath}/img/UNBRAL.PNG';}else if(this.dataset.t==2){this.dataset.t=3;this.src='${pageContext.request.contextPath}/unbral.png';}else{this.style.display='none';}"
                     alt="Logo UMBRAL" 
                     class="navbar-brand-img">
                <div class="brand-text-col">
                    <div class="brand-text">UMBRAL</div>
                    <span class="brand-sub">SYS // MONITOREO DE AIRE</span>
                </div>
            </div>

            <!-- Botón menú móvil -->
            <button type="button" class="mobile-nav-toggle" id="mobileNavToggle" aria-label="Abrir navegación" onclick="toggleMobileMenu()">
                <i data-lucide="menu"></i>
            </button>

            <!-- Enlaces directos de acceso rápido -->
            <nav class="nav-links" id="navLinks">
                <a href="#inicio" class="nav-item active" onclick="closeMobileMenu()">Detector</a>
                <a href="#historia" class="nav-item" onclick="closeMobileMenu()">Propósito</a>
                <a href="#mecanismo" class="nav-item" onclick="closeMobileMenu()">Comparación OMS</a>
                <a href="#funcionamiento-dispositivo" class="nav-item" onclick="closeMobileMenu()">Sensores</a>
                <a href="#ciclo" class="nav-item" onclick="closeMobileMenu()">Ciclo</a>
                <a href="#impacto-salud" class="nav-item nav-item-alert" onclick="closeMobileMenu()">Riesgo Salud</a>
            </nav>
        </div>
    </header>

    <!-- SECCIÓN 1: HERO CON LOGO VECTORIAL INTERACTIVO -->
    <section class="hero-section" id="inicio">
        <div class="hero-split-container">
            
            <div class="hero-text-col">
                <div class="telemetry-strip">
                    <span class="live-dot"></span> ESTÁNDAR OMS ACTIVO &nbsp;|&nbsp; LECTURA AMBIENTAL
                </div>
                <h1 class="hero-title">
                    Haz visible lo que <span class="highlight-cyan" id="titleHighlight">respiras cada minuto</span>
                </h1>
                <p class="hero-desc">
                    <strong>UMBRAL</strong> mide partículas ultrafinas y gases tóxicos en tiempo real antes de que afecten tu rendimiento o tu salud.
                    Pulsa cualquiera de los <span class="txt-yellow">triángulos</span> <span class="txt-red">de</span> <span class="txt-cyan">alerta</span> para inspeccionar sus parámetros, o el núcleo blanco para volver al estado base.
                </p>

                <div class="click-instruction" id="clickInstruction">
                    <i data-lucide="crosshair"></i>
                    <span>Selecciona un triángulo del núcleo para desplegar el protocolo.</span>
                </div>
            </div>

            <!-- Logo Vectorial Interactuable -->
            <div class="hero-product-col">
                <div class="logo-interactive-stage">
                    <div class="stage-reticle"></div>
                    <div class="glow-backdrop" id="glowBackdrop"></div>

                    <div class="umbral-logo-wrapper theme-default" id="umbralLogoContainer">
                        <svg viewBox="0 0 400 380" class="logo-svg-pure">
                            <ellipse cx="200" cy="180" rx="170" ry="50" class="svg-ring" />
                            <polygon points="200,350 30,50 370,50" class="outer-v-frame" />
                            <polygon points="200,320 55,68 345,68" class="inner-v-frame" />

                            <!-- Triángulo Amarillo -->
                            <polygon points="190,80 80,80 135,175" class="pure-tri tri-yellow" onclick="selectTriangle('yellow')" />
                            
                            <!-- Triángulo Rojo -->
                            <polygon points="210,80 320,80 265,175" class="pure-tri tri-red" onclick="selectTriangle('red')" />
                            
                            <!-- Triángulo Azul/Cian -->
                            <polygon points="145,190 255,190 200,285" class="pure-tri tri-cyan" onclick="selectTriangle('cyan')" />

                            <!-- Triángulo Central Blanco (Reset) -->
                            <polygon points="200,90 140,195 260,195" class="pure-center-white" onclick="resetView()" />
                        </svg>

                        <div class="center-wind-icon" onclick="resetView()">
                            <i data-lucide="wind"></i>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </section>

    <!-- SECCIÓN 2: PANEL DE TELEMETRÍA DINÁMICA DE LOS TRIÁNGULOS -->
    <section class="advantages-section">
        <div class="advantages-container">

            <div class="dynamic-display-card" id="dynamicCard">
                <span class="hud-corner corner-tl"></span>
                <span class="hud-corner corner-tr"></span>
                <span class="hud-corner corner-bl"></span>
                <span class="hud-corner corner-br"></span>
                
                <!-- PILAR AMARILLO: PRECAUCIÓN / MODERADO -->
                <div class="content-panel panel-yellow" id="panelYellow">
                    <div class="panel-header-flex">
                        <div class="pillar-badge badge-yellow">NIVEL 01 // ALERTA AMARILLA</div>
                        <span class="status-pill"><span class="dot-pulse yellow-dot"></span> PRECAUCIÓN (OMS)</span>
                    </div>
                    <h3>Rango Moderado: Elevar Ventilación y Filtros</h3>
                    
                    <div class="range-info-box">
                        <p class="range-subtitle"><strong>Porcentajes &amp; Rangos de Alerta:</strong></p>
                        <ul>
                            <li><strong>PM2.5:</strong> Entre 15.1 y 35.0 µg/m³ (Calidad de Aire: 50% - 79%)</li>
                            <li><strong>CO₂:</strong> Entre 701 y 999 ppm</li>
                        </ul>
                    </div>

                    <p class="panel-desc">
                        <strong>Diagnóstico del ciclo UMBRAL:</strong> El detector despierta de su modo de bajo consumo, evalúa el aire y detecta acumulación leve de <span class="txt-yellow">partículas o gases</span> antes de que afecten tu salud.
                    </p>

                    <div class="solution-box">
                        <h4><i data-lucide="shield-alert"></i> Protocolo para reducir este porcentaje:</h4>
                        <ol>
                            <li>Abre ventanas cruzadas para activar circulación de aire natural durante 10 minutos.</li>
                            <li>Enciende purificadores de aire con filtro HEPA si te encuentras en recintos cerrados.</li>
                            <li>Verifica que no haya polvo suspendido o humo de cocina cercano al sensor.</li>
                        </ol>
                    </div>
                </div>

                <!-- PILAR ROJO: PELIGRO / CRÍTICO -->
                <div class="content-panel panel-red" id="panelRed">
                    <div class="panel-header-flex">
                        <div class="pillar-badge badge-red">NIVEL 02 // ALERTA ROJA</div>
                        <span class="status-pill"><span class="dot-pulse red-dot"></span> PELIGRO CRÍTICO (OMS)</span>
                    </div>
                    <h3>Rango Peligroso: Acción Directa e Inmediata</h3>
                    
                    <div class="range-info-box border-red">
                        <p class="range-subtitle"><strong>Porcentajes &amp; Rangos de Alerta:</strong></p>
                        <ul>
                            <li><strong>PM2.5:</strong> Mayor a 35.0 µg/m³ (Calidad de Aire: Menor a 50%)</li>
                            <li><strong>CO₂:</strong> Igual o mayor a 1000 ppm (Riesgo de somnolencia y toxicidad)</li>
                            <li><strong>Gases Nocivos:</strong> Concentración superior a 50 ppm</li>
                        </ul>
                    </div>

                    <p class="panel-desc">
                        <strong>Respuesta inmediata UMBRAL:</strong> Ante un salto crítico de <span class="txt-red">CO₂ o gases tóxicos</span>, la alerta roja visual responde al instante para proteger las vías respiratorias y prevenir intoxicaciones.
                    </p>

                    <div class="solution-box solution-red">
                        <h4><i data-lucide="siren"></i> Protocolo de emergencia ante porcentaje crítico:</h4>
                        <ol>
                            <li>Evacúa la habitación o abre de inmediato puertas y ventanas por completo.</li>
                            <li>Apaga electrodomésticos, estufas o fuentes potenciales de emisión de monóxido/gas.</li>
                            <li>Utiliza ventilación mecánica forzada para expulsar el aire viciado al exterior.</li>
                        </ol>
                    </div>
                </div>

                <!-- PILAR AZUL: ÓPTIMO / SEGURO -->
                <div class="content-panel panel-cyan" id="panelCyan">
                    <div class="panel-header-flex">
                        <div class="pillar-badge badge-cyan">NIVEL 03 // ALERTA AZUL</div>
                        <span class="status-pill"><span class="dot-pulse cyan-dot"></span> ESTADO ÓPTIMO (OMS)</span>
                    </div>
                    <h3>Aire Limpio y Entorno Seguro</h3>
                    
                    <div class="range-info-box border-cyan">
                        <p class="range-subtitle"><strong>Porcentajes &amp; Rangos de Alerta:</strong></p>
                        <ul>
                            <li><strong>PM2.5:</strong> Menor o igual a 15.0 µg/m³ (Calidad de Aire: 80% - 100%)</li>
                            <li><strong>CO₂:</strong> Menor o igual a 700 ppm</li>
                        </ul>
                    </div>

                    <p class="panel-desc">
                        <strong>Eficiencia y Ahorro:</strong> UMBRAL mantiene la máquina en <span class="txt-cyan">reposo inteligente</span> para alargar la vida útil de sus componentes, realizando muestreos periódicos y confirmando que respiras aire seguro.
                    </p>

                    <div class="solution-box solution-cyan">
                        <h4><i data-lucide="check-circle-2"></i> Mantenimiento del aire limpio:</h4>
                        <ol>
                            <li>Mantén hábitos de ventilación matutinos de al menos 15 minutos.</li>
                            <li>Evita el uso de aerosoles químicos o combustión directa en espacios cerrados.</li>
                            <li>Supervisa periódicamente la app o sitio web UMBRAL para confirmar la estabilidad del sensor.</li>
                        </ol>
                    </div>
                </div>

            </div>
        </div>
    </section>

    <!-- SECCIÓN 3: NUESTRA HISTORIA EN FILAS LARGAS -->
    <section class="story-section" id="historia">
        <div class="story-container">
            <div class="section-kicker">01 // PROPÓSITO DEL PROYECTO</div>
            <h2 class="story-main-title">Por qué construimos <span class="highlight-cyan">UMBRAL</span></h2>
            <p class="story-main-subtitle">
                El aire interior puede deteriorarse <span class="txt-yellow">sin olor ni humo visible</span>. Este sistema nació para medirlo y darte margen de reacción.
            </p>

            <div class="story-cards-grid">

                <!-- FILA 1: AMARILLO -->
                <div class="story-card card-yellow">
                    <div class="story-card-header">
                        <span class="story-badge badge-yellow">01 / DIAGNÓSTICO INVISIBLE</span>
                        <span class="pulse-dot dot-yellow"></span>
                    </div>
                    <h3>Detectar lo imperceptible</h3>
                    <p class="story-text">
                        Vivimos rodeados de aire que parece limpio pero acumula contaminantes en espacios cerrados. Creamos UMBRAL porque la contaminación interior crece día a día y, si no actuamos hoy, para el <span class="txt-yellow">año 2050</span> respirar aire puro será un desafío crítico en las ciudades. Desarrollamos este sistema para monitorear esas variaciones en segundo plano y darte el diagnóstico necesario antes de que el ambiente empiece a deteriorarse.
                    </p>
                </div>

                <!-- FILA 2: ROJO -->
                <div class="story-card card-red">
                    <div class="story-card-header">
                        <span class="story-badge badge-red">02 / IMPACTO Y RESPUESTA</span>
                        <span class="pulse-dot dot-red"></span>
                    </div>
                    <h3>Proteger la salud a tiempo</h3>
                    <p class="story-text">
                        Ese deterioro silencioso afecta primero a quienes más nos importan: personas con asma, alergias crónicas, niños y adultos mayores, para quienes un aire viciado significa una crisis respiratoria en minutos. Diseñamos la <span class="txt-red">Alerta Roja</span> de UMBRAL no para asustar, sino para actuar como un escudo directo que avisa a tiempo cuando se cruzan los límites de la OMS, evitando complicaciones de salud graves.
                    </p>
                </div>

                <!-- FILA 3: CIAN -->
                <div class="story-card card-cyan">
                    <div class="story-card-header">
                        <span class="story-badge badge-cyan">03 / ACCIÓN Y CONTROL</span>
                        <span class="pulse-dot dot-cyan"></span>
                    </div>
                    <h3>Solución e instrucciones claras</h3>
                    <p class="story-text">
                        Una advertencia solo es útil si viene acompañada de una solución. La verdadera razón de ser de UMBRAL es darte <span class="txt-cyan">tranquilidad y control</span>: en lugar de mostrarte números difíciles de entender, traducimos las lecturas en indicaciones sencillas —como cuántos minutos ventilar o cuándo encender un purificador—. Queremos que recuperes el control del aire que respiras en tu espacio.
                    </p>
                </div>

            </div>
        </div>
    </section>

    <!-- SECCIÓN 4: MECANISMO DE COMPARACIÓN OMS -->
    <section class="comparison-section" id="mecanismo">
        <div class="comparison-container">
            <div class="section-kicker">02 // LÓGICA DE EVALUACIÓN</div>
            <h2 class="story-main-title">Mecanismo de <span class="highlight-cyan">comparación OMS</span></h2>
            <p class="story-main-subtitle">
                Así es como el algoritmo contrasta cada muestra de aire frente a los <span class="txt-cyan">límites internacionales de salud</span>.
            </p>

            <div class="comparison-grid">

                <!-- PASO 1: LECTURA DE SENSORES -->
                <div class="comp-card comp-step-1">
                    <div class="comp-top-row">
                        <span class="comp-step-tag">FASE 01 // CAPTURA</span>
                        <i data-lucide="cpu" class="comp-icon"></i>
                    </div>
                    <h3>Muestreo Ambiental Continuo</h3>
                    <p class="comp-desc">
                        Los sensores de UMBRAL analizan el aire en tiempo real recolectando tres variables críticas: densidad de partículas <span class="txt-cyan">PM2.5 (µg/m³)</span>, concentración de <span class="txt-cyan">CO₂ (ppm)</span> y presencia de gases nocivos.
                    </p>
                    <div class="comp-formula-box">
                        <span>IN:</span> <code>Lectura_Sensor(PM2.5, CO₂, Gases)</code>
                    </div>
                </div>

                <!-- PASO 2: CONTRASTE CON UMBRALES OMS -->
                <div class="comp-card comp-step-2">
                    <div class="comp-top-row">
                        <span class="comp-step-tag">FASE 02 // EVALUACIÓN</span>
                        <i data-lucide="git-compare" class="comp-icon"></i>
                    </div>
                    <h3>Contraste contra Límites OMS</h3>
                    <p class="comp-desc">
                        El algoritmo compara cada valor capturado contra las tablas de referencia de la <span class="txt-yellow">Organización Mundial de la Salud</span>, evaluando si los niveles permanecen en zona segura o superan el límite saludable.
                    </p>
                    <div class="comp-formula-box">
                        <span>CMP:</span> <code>Valor_Actual vs Umbral_OMS</code>
                    </div>
                </div>

                <!-- PASO 3: CLASIFICACIÓN Y ALERTA -->
                <div class="comp-card comp-step-3">
                    <div class="comp-top-row">
                        <span class="comp-step-tag">FASE 03 // RESOLUCIÓN</span>
                        <i data-lucide="sliders" class="comp-icon"></i>
                    </div>
                    <h3>Activación de Estado y Protocolo</h3>
                    <p class="comp-desc">
                        Si <strong>PM2.5 ≤ 15</strong> y <strong>CO₂ ≤ 700</strong> activa <span class="txt-cyan">Alerta Azul</span>; en rango intermedio dispara <span class="txt-yellow">Alerta Amarilla</span>; y si supera <strong>35 µg/m³</strong> o <strong>1000 ppm</strong> ejecuta <span class="txt-red">Alerta Roja</span>.
                    </p>
                    <div class="comp-formula-box">
                        <span>OUT:</span> <code>Estado_Visual + Guía_de_Acción</code>
                    </div>
                </div>

            </div>
        </div>
    </section>

    <!-- SECCIÓN 5: INGENIERÍA INTERNA Y COMPONENTES -->
    <section class="device-anatomy-section" id="funcionamiento-dispositivo">
        <div class="anatomy-container">
            <div class="section-kicker">03 // ARQUITECTURA DE HARDWARE</div>
            <h2 class="story-main-title">Sensores y componentes de <span class="highlight-cyan">UMBRAL</span></h2>
            <p class="story-main-subtitle">
                Los módulos físicos integrados dentro del equipo para <span class="txt-cyan">capturar, filtrar y señalizar</span> cada cambio en el ambiente.
            </p>

            <div class="anatomy-grid">

                <!-- TARJETA 1: MATRIZ DE SENSORES INTEGRADOS -->
                <div class="anatomy-card">
                    <div class="anatomy-visual-box">
                        <svg viewBox="0 0 320 180" class="anatomy-svg">
                            <rect x="75" y="25" width="170" height="130" rx="14" class="svg-casing" />
                            <line x1="65" y1="60" x2="85" y2="60" class="svg-vent" />
                            <line x1="65" y1="90" x2="85" y2="90" class="svg-vent" />
                            <line x1="65" y1="120" x2="85" y2="120" class="svg-vent" />
                            <line x1="235" y1="60" x2="255" y2="60" class="svg-vent" />
                            <line x1="235" y1="90" x2="255" y2="90" class="svg-vent" />
                            <line x1="235" y1="120" x2="255" y2="120" class="svg-vent" />
                            <path d="M 25 65 Q 120 65, 160 90 T 295 65" class="svg-airflow flow-1" />
                            <path d="M 25 115 Q 120 115, 160 90 T 295 115" class="svg-airflow flow-2" />
                            <circle cx="50" cy="65" r="4" class="svg-particle p-anim-1" />
                            <circle cx="40" cy="115" r="3.5" class="svg-particle p-anim-2" />
                            <circle cx="160" cy="90" r="24" class="svg-sensor-core" />
                            <circle cx="160" cy="90" r="8" class="svg-laser-dot" />
                        </svg>
                        <span class="visual-caption-tag">MOD 01 // MATRIZ MULTI-SENSOR</span>
                    </div>

                    <div class="anatomy-text-box">
                        <h3>1. Matriz Multi-Sensor de Calidad del Aire</h3>
                        <p>
                            Para detectar todas las partículas y gases perjudiciales que ingresan por las rejillas, UMBRAL integra sensores dedicados:
                        </p>
                        <ul class="sensor-hardware-list">
                            <li><strong>Sensor Láser de Partículas (PM2.5 / PM10):</strong> Detecta polvo fino, polen, hollín y humo en suspensión.</li>
                            <li><strong>Sensor NDIR Infrarrojo (CO₂):</strong> Mide la acumulación de dióxido de carbono y falta de ventilación.</li>
                            <li><strong>Sensor de Gases Tóxicos (CO / COV):</strong> Identifica monóxido de carbono, vapores químicos y gases nocivos.</li>
                            <li><strong>Sensor Ambiental (Temp / Humedad):</strong> Compensa variaciones climáticas para evitar lecturas falsas.</li>
                        </ul>
                    </div>
                </div>

                <!-- TARJETA 2: PROCESAMIENTO EN MICROCONTROLADOR -->
                <div class="anatomy-card">
                    <div class="anatomy-visual-box">
                        <svg viewBox="0 0 320 180" class="anatomy-svg">
                            <polyline points="40,55 105,55 125,75" class="svg-circuit-line" />
                            <polyline points="40,125 105,125 125,105" class="svg-circuit-line" />
                            <polyline points="280,55 215,55 195,75" class="svg-circuit-line" />
                            <polyline points="280,125 215,125 195,105" class="svg-circuit-line" />
                            <circle cx="70" cy="55" r="4" class="svg-data-pulse" />
                            <circle cx="250" cy="125" r="4" class="svg-data-pulse" />
                            <rect x="115" y="45" width="90" height="90" rx="12" class="svg-chip-body" />
                            <rect x="130" y="60" width="60" height="60" rx="6" class="svg-chip-inner" />
                            <text x="160" y="94" text-anchor="middle" class="svg-chip-text">UMBRAL</text>
                        </svg>
                        <span class="visual-caption-tag tag-yellow">MOD 02 // PROCESAMIENTO OMS</span>
                    </div>

                    <div class="anatomy-text-box">
                        <h3>2. Análisis y Filtrado Inteligente</h3>
                        <p>
                            Las señales eléctricas de los sensores viajan al microcontrolador central, que elimina lecturas falsas por humedad o cambios bruscos de temperatura y contrasta los datos reales contra los límites saludables de la <span class="txt-yellow">OMS</span> en milisegundos.
                        </p>
                    </div>
                </div>

                <!-- TARJETA 3: SEÑALIZACIÓN VISUAL Y AVISO -->
                <div class="anatomy-card">
                    <div class="anatomy-visual-box">
                        <svg viewBox="0 0 320 180" class="anatomy-svg">
                            <polygon points="160,150 85,35 235,35" class="svg-device-tri" />
                            <polygon points="154,48 106,48 130,88" class="svg-led-tri led-y" />
                            <polygon points="166,48 214,48 190,88" class="svg-led-tri led-r" />
                            <polygon points="136,96 184,96 160,136" class="svg-led-tri led-c" />
                            <path d="M 245 65 A 25 25 0 0 1 245 115" class="svg-signal-arc arc-1" />
                            <path d="M 260 52 A 42 42 0 0 1 260 128" class="svg-signal-arc arc-2" />
                        </svg>
                        <span class="visual-caption-tag tag-red">MOD 03 // ALERTA Y RESPUESTA</span>
                    </div>

                    <div class="anatomy-text-box">
                        <h3>3. Respuesta Lumínica Inmediata</h3>
                        <p>
                            Según el resultado del diagnóstico, el dispositivo ilumina su matriz triangular en <span class="txt-cyan">Azul</span> (aire seguro), <span class="txt-yellow">Amarillo</span> (ventilar el espacio) o <span class="txt-red">Rojo</span> (alerta crítica), brindando una señal clara que cualquiera puede entender al instante.
                        </p>
                    </div>
                </div>

            </div>
        </div>
    </section>

    <!-- SECCIÓN 6: RECORRIDO INTERACTIVO POR PASOS CON BOTÓN MANUAL -->
    <section class="step-wizard-section" id="ciclo">
        <div class="wizard-container">
            <div class="section-kicker">04 // SECUENCIA DE OPERACIÓN</div>
            <h2 class="story-main-title">Ciclo operativo de <span class="highlight-cyan">UMBRAL</span> por etapas</h2>
            <p class="story-main-subtitle">
                Avanza manualmente con los controles para inspeccionar cómo trabaja el dispositivo <span class="txt-cyan">desde el reposo hasta la estabilización</span>.
            </p>

            <div class="wizard-card">
                <div class="wizard-top-bar">
                    <span class="wizard-step-badge" id="wizBadge">PASO 01 DE 05 // AHORRO</span>
                    <div class="wizard-dots" id="wizDots">
                        <span class="w-dot active"></span>
                        <span class="w-dot"></span>
                        <span class="w-dot"></span>
                        <span class="w-dot"></span>
                        <span class="w-dot"></span>
                    </div>
                </div>

                <!-- ARRIBA: DIBUJO ANIMADO DEL PASO ACTUAL -->
                <div class="wizard-visual-stage" id="wizVisualStage"></div>

                <!-- ABAJO: TEXTO EXPLICATIVO DEL PASO ACTUAL -->
                <div class="wizard-text-stage">
                    <♣h3 id="wizTitle">01. Reposo Inteligente (Bajo Consumo)</h3>
                    <p id="wizDesc">
                        Cuando el aire de tu habitación está limpio y estable, UMBRAL entra en modo de suspensión inteligente. Así evita desgastar los sensores internos y ahorra energía mientras vigila en segundo plano.
                    </p>
                </div>

                <!-- BOTONES DE NAVEGACIÓN MANUAL -->
                <div class="wizard-controls">
                    <button type="button" class="wiz-btn wiz-btn-prev" id="btnWizPrev" onclick="cambiarPasoManual(-1)" disabled>
                        <i data-lucide="arrow-left"></i> Anterior
                    </button>

                    <button type="button" class="wiz-btn wiz-btn-next" id="btnWizNext" onclick="cambiarPasoManual(1)">
                        <span id="btnWizNextText">Siguiente Paso</span> <i data-lucide="arrow-right"></i>
                    </button>
                </div>
            </div>
        </div>
    </section>

    <!-- SECCIÓN 7: CAUSAS E IMPACTO EN LA SALUD POR MALA CALIDAD DEL AIRE -->
    <section class="health-impact-section" id="impacto-salud">
        <div class="health-impact-container">
            <div class="section-kicker badge-danger">05 // IMPACTO CLÍNICO Y PREVENCIÓN</div>
            <h2 class="story-main-title">Por qué la mala calidad del aire <span class="highlight-red">cobra vidas</span></h2>
            <p class="story-main-subtitle subtitle-danger">
                Según la Organización Mundial de la Salud, <span class="txt-red">millones de muertes prematuras al año</span> están vinculadas directamente a la exposición prolongada a contaminantes invisibles.
            </p>

            <div class="health-grid">

                <!-- CAUSA 1 -->
                <div class="health-card">
                    <div class="health-header">
                        <span class="health-tag">CAUSA 01 // MICROPARTÍCULAS</span>
                        <i data-lucide="wind" class="health-icon"></i>
                    </div>
                    <h3>Infiltración de PM2.5 en el torrente sanguíneo</h3>
                    <p>
                        Las partículas ultrafinas <span class="txt-red">PM2.5</span> son tan pequeñas que atraviesan los filtros naturales de la nariz y la garganta, llegan hasta los alvéolos pulmonares y pasan directo a la sangre, provocando inflamación crónica e insuficiencia respiratoria.
                    </p>
                </div>

                <!-- CAUSA 2 -->
                <div class="health-card">
                    <div class="health-header">
                        <span class="health-tag">CAUSA 02 // RIESGO CARDIOVASCULAR</span>
                        <i data-lucide="heart-pulse" class="health-icon"></i>
                    </div>
                    <h3>Infartos y accidentes cerebrovasculares</h3>
                    <p>
                        La exposición constante a aire viciado y gases tóxicos endurece las arterias, eleva la presión arterial y dispara el riesgo de <span class="txt-red">cardiopatías isquémicas y derrames cerebrales</span>, siendo una de las principales causas de mortalidad silenciosa en ciudades.
                    </p>
                </div>

                <!-- CAUSA 3 -->
                <div class="health-card">
                    <div class="health-header">
                        <span class="health-tag">CAUSA 03 // ENFERMEDADES CRÓNICAS</span>
                        <i data-lucide="alert-triangle" class="health-icon"></i>
                    </div>
                    <h3>EPOC, cáncer de pulmón y crisis agudas</h3>
                    <p>
                        Respirar contaminantes en espacios cerrados sin ventilación agrava el <span class="txt-red">asma severa</span>, desencadena enfermedad pulmonar obstructiva crónica (EPOC) y afecta de forma crítica a niños, embarazadas y adultos mayores.
                    </p>
                </div>

            </div>
        </div>
    </section>

    <!-- SECCIÓN 8: CIERRE Y LEMA -->
    <section class="closing-banner-section">
        <div class="closing-banner-container">
            <span class="thanks-pill">SISTEMA DE MONITOREO AMBIENTAL // UMBRAL</span>
            <p class="thanks-message">
                Gracias por recorrer nuestra arquitectura de detección y sumarte al cuidado activo del aire que respiramos cada día.
            </p>
            <h2 class="mega-motto">TU ENTORNO, EN ALERTA</h2>
        </div>
    </section>

    <!-- FOOTER CORPORATIVO -->
    <footer class="site-footer">
        <div class="footer-grid">
            
            <!-- COLUMNA 1: IDENTIDAD Y REDES -->
            <div class="footer-col">
                <div class="footer-logo-row" onclick="window.scrollTo({top: 0, behavior: 'smooth'})">
                    <span class="footer-brand-name">UMBRAL</span>
                    <span class="footer-sys-badge">TECHNOLOGY</span>
                </div>
                <p class="footer-about">
                    Soluciones inteligentes de monitoreo ambiental preventivo para hogares, oficinas y espacios educativos.
                </p>
                <div class="footer-socials">
                    <a href="#inicio" class="social-btn" aria-label="GitHub" title="GitHub">
                        <i data-lucide="github"></i>
                    </a>
                    <a href="#inicio" class="social-btn" aria-label="Instagram" title="Instagram">
                        <i data-lucide="instagram"></i>
                    </a>
                    <a href="#inicio" class="social-btn" aria-label="X" title="X">
                        <i data-lucide="twitter"></i>
                    </a>
                    <a href="#inicio" class="social-btn" aria-label="LinkedIn" title="LinkedIn">
                        <i data-lucide="linkedin"></i>
                    </a>
                </div>
            </div>

            <!-- COLUMNA 2: PLATAFORMA -->
            <div class="footer-col">
                <h4 class="footer-heading">PLATAFORMA</h4>
                <ul class="footer-links-list">
                    <li><a href="#inicio">Detector Interactivo</a></li>
                    <li><a href="#historia">Nuestro Propósito</a></li>
                    <li><a href="#mecanismo">Metodología OMS</a></li>
                    <li><a href="#funcionamiento-dispositivo">Arquitectura de Hardware</a></li>
                    <li><a href="#ciclo">Ciclo Operativo</a></li>
                    <li><a href="#impacto-salud">Prevención y Salud</a></li>
                </ul>
            </div>

            <!-- COLUMNA 3: LEGAL Y CUMPLIMIENTO -->
            <div class="footer-col">
                <h4 class="footer-heading">LEGAL Y SEGURIDAD</h4>
                <ul class="footer-links-list">
                    <li><a href="#aviso-legal" onclick="event.preventDefault();">Términos y Condiciones</a></li>
                    <li><a href="#privacidad" onclick="event.preventDefault();">Política de Privacidad</a></li>
                    <li><a href="#exencion" onclick="event.preventDefault();">Aviso de Uso Preventivo</a></li>
                    <li><a href="#normativa" onclick="event.preventDefault();">Referencia Guías OMS</a></li>
                </ul>
            </div>

            <!-- COLUMNA 4: CONTACTO Y SOPORTE -->
            <div class="footer-col">
                <h4 class="footer-heading">CONTACTO</h4>
                <p class="footer-contact-text">
                    Atención institucional, consultas de implementación y soporte técnico:
                </p>
                <a href="mailto:contacto@umbral-tech.org" class="footer-mail-link">
                    <i data-lucide="mail"></i> contacto@umbral-tech.org
                </a>
                <div class="footer-status-box">
                    <span class="live-dot"></span>
                    <span>SERVICIO OPERATIVO 24/7</span>
                </div>
            </div>

        </div>

        <!-- AVISO PREVENTIVO Y BARRA INFERIOR -->
        <div class="footer-legal-note">
            Aviso importante: UMBRAL es una herramienta de monitoreo ambiental y prevención preventiva. Sus alertas se basan en parámetros de referencia internacional y no sustituyen diagnóstico, equipamiento médico ni sistemas industriales certificados de emergencia.
        </div>

        <div class="footer-bottom-bar">
            <p>© 2026 <strong>UMBRAL Technology</strong>. Todos los derechos reservados.</p>
            <div class="footer-bottom-meta">
                <span>BUENOS AIRES, AR</span>
                <span class="meta-sep">//</span>
                <a href="#inicio" class="back-to-top-link">SUBIR ↑</a>
            </div>
      </footer>

    <script src="${pageContext.request.contextPath}/js/script.js?v=5"></script>
    <script>
        if (typeof lucide !== 'undefined') {
            lucide.createIcons();
        }
    </script>
</body>
</html>