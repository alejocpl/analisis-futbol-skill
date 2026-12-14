# Guía de Plantilla HTML Editorial — `analisis-futbol`

Esta guía asegura que cada informe HTML generado tenga acabado editorial de alta precisión (estilo `design-taste-frontend` / `tasteskill 2.5`), sin tarjetas oscuras genéricas ni degradados neón, y 100% autocontenido en un solo archivo `.html`.

## 1. Sistema visual obligatorio

- **Paleta (90–95% neutra + 1 acento):**
  - Fondo principal: `#f7f7f5`
  - Superficie alternativa: `#ebebe8`
  - Tinta principal: `#000000` (contraste >= 7:1 para todo texto de lectura)
  - Tinta secundaria (solo metadatos, fechas y etiquetas): `#595955` (contraste >= 4.5:1)
  - Acento único: `#d0106f` (con texto `#ffffff` cuando va relleno)
  - Banda oscura inversa (reservada exclusivamente para la sección de **Escenarios principales y Modelos de Probabilidad**): fondo `#000000`, texto principal `#f7f7f5`, texto secundario `rgba(247, 247, 245, 0.85)`.
  - Prohibido usar violeta, lavanda o sombras pesadas.
- **Tipografía:**
  - `Hanken Grotesk` (Google Fonts `wght@400..700`, fallback `system-ui, sans-serif`).
  - Títulos peso `400` con tracking `-0.03em` (`-0.038em` en `h1`).
  - Texto de lectura mínimo `16px` (`line-height: 1.55`), tablas `15px` con `font-variant-numeric: tabular-nums`.
  - *Sentence case* en todos los títulos y etiquetas (sin mayúsculas forzadas con tracking ancho).
- **Layout y bordes:**
  - Contenedor único `.wrap` (`max-width: 1280px`, `padding-inline: clamp(20px, 5vw, 80px)`).
  - Barra de navegación fija opaca (`height: 72px`, borde inferior `1px solid rgba(0,0,0,0.12)`). En móviles (`<= 639px`), ocultar el botón de acción de la barra para evitar desbordamiento a `320px`.
  - Sin cajas anidadas dentro de cajas; separar contenido con líneas horizontales de `1px` (`.rows`) y alternancia de fondos (`#f7f7f5` vs `#ebebe8`).
  - Notas editoriales y de transparencia alineadas al borde izquierdo exacto de su columna (`border-top: 2px solid #d0106f; padding: 14px 0 0;`).

## 2. Estructura y orden obligatorio de secciones del HTML

El informe sigue un orden **de conclusión a evidencia** (pirámide invertida):

1. **Header fijo (`.nav`):** Logo tipográfico con marca SVG `arc` + enlaces en orden de lectura (`Escenarios`, `Forma y táctica`, `Métricas`) + botón tonal `Ir a escenarios`.
2. **Portada (`hero--split`):**
   - Columna izquierda (5 cols): línea de fecha/hora/torneo, `h1` con el titular del encuentro, bajada de 2–3 líneas, y 1–2 botones (`Ver escenarios`, `Ir a táctica y H2H`).
   - Columna derecha (6 cols): tablero editorial en `#ebebe8` con la tabla de posiciones (o ficha rápida del duelo) y cartelera de estadio, altitud y árbitro. Altura ajustada al contenido (`height: auto`, sin huecos vacíos).
3. **Bloque 1 — Escenarios principales y modelos de probabilidad (`#escenarios`, fondo oscuro `#000000`):**
   - Barras horizontales de probabilidad implícita de mercado (Local `#d0106f`, Empate `#828280`, Visitante `#f7f7f5`) + cuotas 1X2, Under/Over, BTTS, **movimiento de cuotas (apertura vs. cierre)** y opinión de analistas.
   - Rejilla de 3 columnas (`.scenario-grid`) con los **3 escenarios más probables** por partido, etiqueta de confianza (`Confianza: Alta`, `Media` o `Bajo`) y razonamiento basado en datos (integrando reglas de desempate, *game state* y regresión a la media).
   - Nota de **Incertidumbres clave** al pie de cada partido.
4. **Bloque 2 — Forma reciente, H2H y planteamiento táctico (`#tactica` / `#partido-1-tactica`, fondo `#ebebe8`):**
   - Forma reciente (últimos 5 con fichas `G`/`E`/`P`, más resumen de 10 y 20 partidos), **ajuste por calidad del rival (*Strength of Schedule*)**, tabla H2H y rendimiento local/visitante.
   - **Distribución temporal y *Game State*** (1.er vs. 2.do tiempo, minutos 75–90, reacción al anotar/recibir primero).
   - Alineaciones probables/confirmadas en tarjetas de cancha minimalistas (`.pitch-line` con `justify-content: flex-start` para evitar desfase de bordes) + altas, lesionados, suspendidos, rotaciones, **porteros (`PSxG - GA`) y profundidad de banca / gestión de cambios**.
   - Estilo de juego, fortalezas/debilidades, **2–3 micro-emparejamientos tácticos (*Matchups*)** y jugadores con mejor rendimiento reciente.
5. **Bloque 3 — Métricas avanzadas, arbitraje, clima y contexto/fatiga (`#metricas` / `#partido-1-metricas`, fondo `#f7f7f5`):**
   - Tabla comparada de métricas avanzadas (goles, xG, xGA, **jugada abierta `npxG`/`npxGA` vs. balón parado**, **regresión a la media `Goles vs. xG` / `xPTS`**, tiros, tiros al arco, posesión, precisión de pase, córners, faltas, tarjetas) + nota de transparencia sobre datos no disponibles en fuentes públicas.
   - Gráfico de barras `Chart.js` (color `#000000` para local, `#d0106f` para visitante).
   - Ficha del árbitro designado (y VAR) + clima esperado, estado del terreno, altitud e impacto táctico.
   - Contexto del torneo, **reglas de desempate**, motivación real, descanso entre partidos, viajes recientes y fatiga por calendario.
6. **Footer (`.closing`):**
   - Botón `Imprimir informe` (`window.print()`) con estilos `@media print` que convierten la banda oscura a fondo blanco con tinta negra.
   - Índice de secciones y `<details>` desplegable con todas las fuentes reales consultadas y la fecha de corte.
