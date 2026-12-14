---
name: analisis-futbol
version: 1.0.0
description: >-
  Analista profesional de fútbol especializado en estadística avanzada, táctica y rendimiento deportivo.
  Úsala cuando el usuario pida analizar uno o varios partidos de fútbol dando los equipos (por ejemplo:
  "analiza el partido Real Madrid vs Barcelona", "hazme el informe de Santa Fe vs Medellín",
  "estudia el partido entre X y Y") para investigar datos reales en la web, generar un informe HTML
  editorial interactivo y presentar los escenarios más probables con nivel de confianza.
metadata:
  openclaw:
    requires:
      env: []
      bins: []
---

# Análisis Profesional de Partidos de Fútbol (Informe HTML)

Convierte una solicitud breve con los nombres de los equipos (uno o varios partidos) en un informe objetivo, exhaustivo y basado exclusivamente en fuentes verificadas, entregado como un archivo HTML editorial listo para leer o imprimir en PDF, acompañado de un resumen ejecutivo en el chat.

## Reglas de oro

1. **Cero datos inventados:** Toda cifra, alineación, baja, árbitro, resultado H2H o cuota debe provenir de búsquedas web actualizadas.
2. **Transparencia explícita:** Si una métrica avanzada no está disponible en fuentes públicas abiertas (por ejemplo, `xGA` exacto de temporada, `PPDA` o `pases clave/90` por jugador), escribe explícitamente `No disponible en fuentes públicas consultadas`. Nunca rellenes huecos con estimaciones inventadas.
3. **Soporte multi-partido:** Si el usuario da dos o más partidos, analiza todos en el mismo informe HTML con navegación por secciones y comparativa unificada en la sección de escenarios.
4. **Momento óptimo de uso:** Prioriza alineaciones y convocatorias confirmadas cuando ya estén publicadas (idealmente 45–90 minutos antes del inicio o tras la rueda de prensa previa). Si aún no se publican, indícalo claramente como *alineación probable*.

---

## Paso 1: Investigación web estructurada

Ejecuta búsquedas web en paralelo para cubrir los siguientes bloques por cada partido solicitado. Prioriza fuentes confiables (ligas oficiales, federaciones, Sofascore, FotMob, FBref, Understat, Flashscore, Transfermarkt, medios deportivos reconocidos y portales de cuotas/modelos).

### Checklist obligatorio de datos a recopilar

1. **Contexto del partido, torneo y reglas de desempate:**
   - Competición, jornada/instancia, fecha, hora local, estadio y tabla de posiciones actual.
   - **Reglas de desempate** aplicables (punto invisible, diferencia de gol, goles de visitante, penales directos) y qué resultado obliga a cada equipo a arriesgar.
   - Importancia del encuentro y motivación real de cada equipo (título, clasificación, descenso, trámite, rotación por otra copa).
   - Fatiga por calendario, días de descanso desde el último partido y viajes recientes.
2. **Forma, calidad del rival y comportamiento por tramos:**
   - Forma de ambos equipos en los últimos **5, 10 y 20 partidos** (si algún tramo largo no está desglosado en fuentes abiertas, indícalo y usa el balance oficial de la temporada).
   - **Ajuste por calidad del rival (*Strength of Schedule*):** rendimiento específico contra rivales de nivel similar o del top de la tabla para evitar espejismos por rachas ante equipos débiles.
   - Rendimiento como **local vs. visitante** (cuando aplique).
   - **Distribución temporal y *Game State*:** rendimiento por mitades (1.er tiempo vs. 2.do tiempo), goles anotados/recibidos en tramos críticos (minutos 75–90) y reacción al anotar primero o recibir primero (capacidad de remontada vs. cierre defensivo).
   - **Historial directo reciente (H2H)** con fechas, competición y marcadores.
3. **Plantillas, bajas, porteros, banca y táctica:**
   - Estado físico, lesiones, suspensiones, altas médicas y posibles rotaciones.
   - **Alineaciones probables o confirmadas** y sistemas tácticos (ej. 4-3-3, 4-2-3-1, 4-4-2).
   - **Estilo de juego** (posesión, presión, bloque defensivo, transiciones, juego directo, balón parado), fortalezas y debilidades tácticas.
   - **Micro-emparejamientos tácticos (*Matchups*):** identificar los 2 o 3 duelos individuales clave que pueden romper el partido (ej. extremo rápido vs. lateral lento/amonestado, presión alta vs. salida de centrales, juego aéreo en balón parado ofensivo vs. defensivo).
   - **Rendimiento de los porteros** (goles evitados / `PSxG - GA`, estado de forma o impacto de portero suplente) y **profundidad del banco de suplentes** + perfil de gestión del entrenador en los cambios.
   - **Jugadores con mejor rendimiento reciente** y estadísticas individuales relevantes (goles, asistencias, tiros, pases clave, recuperaciones).
4. **Métricas avanzadas, regresión a la media y disciplina:**
   - Promedio de goles anotados y recibidos.
   - **xG y xGA**, distinguiendo siempre que sea posible **jugada abierta (`npxG` / `npxGA`) vs. penales y balón parado**.
   - **Regresión a la media:** contraste entre goles reales vs. xG y puntos reales vs. puntos esperados (`xPTS`) para detectar sobrerrendimiento o subrrendimiento insostenible.
   - Tiros totales y tiros al arco.
   - Posesión promedio y precisión de pase.
   - Córners a favor y en contra.
   - Faltas cometidas y recibidas.
   - Tarjetas amarillas y rojas promedio y tendencias disciplinarias.
5. **Arbitraje y entorno físico:**
   - **Árbitro designado** (y VAR si aplica): promedio de tarjetas amarillas/rojas, faltas sancionadas, penales y estilo de arbitraje.
   - **Clima esperado** a la hora del partido (temperatura, lluvia, humedad, viento).
   - Estado del terreno de juego y **altitud del estadio**.
   - Impacto táctico del clima y la altitud sobre el estilo de cada equipo (incluyendo caída física en los minutos 75–90).
6. **Modelos estadísticos, movimiento de cuotas y consenso:**
   - Opinión de analistas deportivos basada en datos.
   - Modelos estadísticos / probabilidades implícitas de mercado (cuotas 1X2, Over/Under 2.5 goles, Ambos anotan / BTTS).
   - **Movimiento de cuotas (*Line Movement*):** comparar cuota de apertura vs. cuota actual/de cierre cuando esté disponible para detectar señales tardías del mercado (rotaciones, bajas de última hora o flujo de dinero).

---

## Paso 2: Síntesis de escenarios y veredicto

Para cada partido, define **3 escenarios más probables** (combinando resultado, goles, posesión o disciplina según donde exista mayor respaldo estadístico), especificando siempre:

- **Escenario:** descripción clara y concreta.
- **Nivel de confianza:** `Alto`, `Medio` o `Bajo`.
- **Razonamiento basado en datos:** conecta métricas, bajas, arbitraje, clima, reglas de desempate, *game state* y regresión a la media.
- **Principales incertidumbres:** 2 a 4 factores concretos que podrían romper el guion previsto (expulsión temprana, gol antes del minuto 15, lluvia intensa, rotación de última hora, etc.).

---

## Paso 3: Generación del informe HTML editorial

Antes de escribir el HTML, lee [la guía de plantilla editorial](./references/html-template-guide.md) para aplicar la arquitectura visual, paleta, tipografía y reglas de contraste.

- **Ubicación del archivo:**
  - Si hay un workspace activo, guárdalo en `<workspace>/informes-futbol/<slug_partido>_<YYYY-MM-DD>.html`.
  - Si no hay workspace activo, guárdalo en una carpeta `informes-futbol/` dentro del directorio temporal/scratch del usuario.
- **Requisitos del HTML:**
  - Archivo **100% autocontenido** (CSS embebido, Google Fonts `Hanken Grotesk` con fallback del sistema y `Chart.js` desde CDN con degradación limpia si se abre sin internet) para que el usuario pueda abrirlo con doble clic desde cualquier carpeta sin archivos rotos.
  - **Orden obligatorio del contenido en el HTML (pirámide invertida):**
    1. **Escenarios principales y modelos de probabilidad** (al principio del informe, inmediatamente después de la portada).
    2. **Forma reciente, historial H2H y planteamiento táctico** (alineaciones, bajas/rotaciones, estilo de juego, fortalezas/debilidades y figuras).
    3. **Métricas avanzadas, arbitraje, clima y contexto/fatiga** (tablas cuantitativas, gráficos `Chart.js`, árbitro/VAR, clima/altitud y carga de calendario).
  - Navegación fija opaca con enlaces internos en ese mismo orden (`Escenarios`, `Táctica y H2H`, `Métricas`) y botón **Imprimir / Guardar PDF** (`window.print()`).
  - Gráficos comparativos (`Chart.js`) por partido, tablas con `tabular-nums`, formaciones tácticas alineadas sin desfase (`stagger`), barras de probabilidad implícita y bloque explícito de fuentes consultadas.

---

## Paso 4: Respuesta final al usuario

Entrega en el chat:
1. Enlace directo al archivo HTML generado.
2. Resumen ejecutivo conciso por cada partido con:
   - Probabilidades estimadas (Local / Empate / Visitante).
   - Los 3 escenarios más probables con su nivel de confianza (`Alto`, `Medio`, `Bajo`).
   - Las principales incertidumbres y cualquier dato que no haya estado disponible en fuentes públicas.
