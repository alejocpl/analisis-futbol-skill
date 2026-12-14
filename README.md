# `analisis-futbol` — Skill Multi-Agente de Análisis Táctico y Estadístico de Fútbol

Convierte cualquier agente de IA compatible con **Agent Skills (`SKILL.md`)** en un analista profesional de fútbol especializado en estadística avanzada, táctica y rendimiento deportivo. Con solo indicar los equipos de uno o varios partidos, la skill investiga fuentes actualizadas en la web, evita inventar cifras y genera un **informe HTML editorial autocontenido** listo para leer o exportar a PDF, además de un resumen ejecutivo con los escenarios más probables.

> [!IMPORTANT]
> **Recomendación clave para mejores resultados:** Usa esta skill **cuando las plantillas, convocatorias o alineaciones titulares de los clubes ya estén publicadas** (idealmente entre **45 y 90 minutos antes del pitazo inicial**, o tras la lista oficial de convocados). Contar con las bajas confirmadas, el portero titular y las posibles rotaciones eleva drásticamente la precisión de los escenarios, el análisis de emparejamientos (*matchups*) y la lectura del movimiento de cuotas.

---

## ¿Qué hace esta skill?

A partir de una instrucción corta con los nombres de los equipos (uno o varios partidos a la vez), el agente recopila y cruza **más de 30 variables verificadas**:

- **Escenarios y modelos de probabilidad (prioridad en el informe):** cuotas 1X2, Over/Under 2.5, Ambos Anotan (BTTS), **movimiento de cuotas (*Line Movement* apertura vs. cierre)**, opinión de analistas y los **3 escenarios más probables** por partido con nivel de confianza (`Alto`, `Medio` o `Bajo`) e incertidumbres clave.
- **Forma, H2H y planteamiento táctico:** forma en los últimos 5, 10 y 20 partidos, **ajuste por calidad del rival (*Strength of Schedule*)**, rendimiento local vs. visitante, historial directo (H2H), **distribución temporal y *Game State*** (mitades, minutos 75–90, reacción al anotar/recibir primero), alineaciones, lesionados/suspendidos/rotaciones, estilo de juego, **micro-emparejamientos tácticos (*Matchups*)**, rendimiento de porteros (`PSxG - GA`) y profundidad de banca.
- **Métricas avanzadas, arbitraje y entorno:** goles anotados/recibidos, `xG`/`xGA` distinguiendo **jugada abierta (`npxG`/`npxGA`) vs. penales y balón parado**, **regresión a la media (`Goles vs. xG` y `xPTS`)**, tiros totales y al arco, posesión, precisión de pase, córners, faltas, tarjetas, **árbitro designado y VAR**, clima esperado, estado del terreno, altitud del estadio, **reglas de desempate** y fatiga por calendario/viajes.
- **Transparencia absoluta:** Si una métrica no está publicada en fuentes abiertas, el agente la marca explícitamente como `No disponible en fuentes públicas consultadas` en lugar de inventar números.

---

## ¿Cómo funciona?

```mermaid
flowchart LR
    A["1. Tu prompt<br/>(Ej: Equipo A vs Equipo B)"] --> B["2. Búsqueda web paralela<br/>(Datos reales y verificados)"]
    B --> C["3. Síntesis táctica y modelos<br/>(3 escenarios + nivel de confianza)"]
    C --> D["4. Informe HTML editorial<br/>(Escenarios → Táctica/H2H → Métricas)"]
```

1. **Disparo automático o explícito:** Al pedir un análisis de partido (o invocar `/analisis-futbol`, `$analisis-futbol` o `#analisis-futbol` según tu agente), el agente carga `SKILL.md` y la guía visual `references/html-template-guide.md`.
2. **Investigación en paralelo:** Ejecuta búsquedas web en medios deportivos, portales de estadísticas (Sofascore, FotMob, FBref, Flashscore, Transfermarkt) y fuentes oficiales de cada liga.
3. **Estructura de pirámide invertida en el HTML:**
   - **Bloque 1 (al principio):** Escenarios más probables, probabilidades implícitas, cuotas e incertidumbres.
   - **Bloque 2:** Forma reciente, H2H, alineaciones en cancha, bajas y planteamiento táctico.
   - **Bloque 3:** Métricas avanzadas, gráficos interactivos (`Chart.js`), árbitro, clima, altitud y fatiga.
4. **Entrega lista para leer:** Guarda un único archivo `.html` autocontenido (con soporte de impresión a PDF) y te muestra un resumen ejecutivo directo en el chat.

---

## Agentes compatibles

Este repositorio incluye la skill en el **estándar abierto `SKILL.md`** y los adaptadores específicos para que funcione en:

| Agente | Ruta de proyecto (incluida en el repo) | Ruta global (usuario) | Invocación típica |
| :--- | :--- | :--- | :--- |
| **Claude Code** | `.claude/skills/analisis-futbol/` | `~/.claude/skills/analisis-futbol/` | Lenguaje natural o `/analisis-futbol` |
| **OpenAI Codex / Codex CLI** | `.codex/skills/analisis-futbol/` y `.agents/skills/` | `~/.codex/skills/analisis-futbol/` | Lenguaje natural o `$analisis-futbol` |
| **Cursor** | `.cursor/skills/analisis-futbol/` y `.cursor/rules/analisis-futbol.mdc` | `~/.cursor/skills/analisis-futbol/` | Lenguaje natural o `@analisis-futbol` |
| **Gemini CLI** | `.gemini/skills/analisis-futbol/` | `~/.gemini/skills/analisis-futbol/` | Lenguaje natural |
| **Google Antigravity** | `.agents/skills/analisis-futbol/` | `~/.gemini/config/skills/analisis-futbol/` | Lenguaje natural o `/analisis-futbol` |
| **OpenClaw (ClawHub)** | `skills/analisis-futbol/` y `.agents/skills/` | `~/.openclaw/skills/analisis-futbol/` | Lenguaje natural o skill registrada |
| **Kiro (IDE & CLI)** | `.kiro/skills/analisis-futbol/` y `.kiro/steering/analisis-futbol.md` | `~/.kiro/skills/analisis-futbol/` | Lenguaje natural o `#analisis-futbol` |
| **Snowflake Cortex Code (CoCo)** | `.snowflake/cortex/skills/analisis-futbol/` y `.agents/skills/` | `~/.snowflake/cortex/skills/analisis-futbol/` | `$analisis-futbol` |
| **Estándar universal** | `.agents/skills/analisis-futbol/` + `AGENTS.md` | `~/.agents/skills/analisis-futbol/` | Compatible con múltiples agentes |

---

## Cómo descargar e instalar

### 1. Descarga el repositorio

```bash
git clone https://github.com/alejocpl/analisis-futbol-skill.git
cd analisis-futbol-skill
```

*(También puedes descargarlo como ZIP desde GitHub en **Code → Download ZIP** y descomprimirlo).*

### 2. Instalación global rápida (recomendada)

Usa el instalador incluido para dejar la skill disponible en **todos tus proyectos**:

#### Windows (PowerShell)

```powershell
# Instalar en TODOS los agentes soportados
.\install.ps1 -Agent all

# O instalar solo en un agente específico:
.\install.ps1 -Agent claude      # Claude Code
.\install.ps1 -Agent codex       # OpenAI Codex
.\install.ps1 -Agent cursor      # Cursor
.\install.ps1 -Agent gemini      # Gemini CLI
.\install.ps1 -Agent antigravity # Google Antigravity
.\install.ps1 -Agent openclaw    # OpenClaw
.\install.ps1 -Agent kiro        # Kiro (Skills + Steering)
.\install.ps1 -Agent snowflake   # Snowflake Cortex Code (CoCo)
```

#### macOS / Linux (Bash)

```bash
chmod +x install.sh

# Instalar en TODOS los agentes soportados
./install.sh all

# O en un agente específico:
./install.sh claude
./install.sh codex
./install.sh cursor
./install.sh gemini
./install.sh antigravity
./install.sh openclaw
./install.sh kiro
./install.sh snowflake
```

### 3. Uso sin instalar (a nivel de proyecto)

Si prefieres no instalar nada de forma global, simplemente abre la carpeta clonada `analisis-futbol-skill` directamente en **Claude Code, Codex, Cursor, Gemini CLI, Antigravity, Kiro, OpenClaw o Snowflake CoCo**: el repositorio ya trae preconfiguradas las carpetas de proyecto (`.claude/`, `.codex/`, `.cursor/`, `.gemini/`, `.kiro/`, `.snowflake/`, `.agents/` y `AGENTS.md`).

> **Nota sobre requisitos:** Tu agente debe tener habilitada la **búsqueda web** (o acceso a internet) para consultar estadísticas, bajas, árbitros y cuotas actualizadas. No se requiere ninguna API key externa.

---

## Cómo se utiliza (ejemplos de prompts)

Una vez instalada, abre tu agente (idealmente cuando las alineaciones o convocatorias ya estén publicadas) y escribe:

- **Un partido:**
  > `Analiza el partido Santa Fe vs Independiente Medellín`
- **Varios partidos en un solo informe:**
  > `Analiza los partidos Real Madrid vs Barcelona y Arsenal vs Liverpool`
- **Con invocación directa (según tu agente):**
  - Claude Code / Antigravity: `/analisis-futbol Atlético Nacional vs Millonarios`
  - Snowflake CoCo / Codex: `$analisis-futbol Boca Juniors vs River Plate`
  - Kiro: `#analisis-futbol Inter vs Milan`

El agente buscará los datos, generará el archivo `.html` en `informes-futbol/` y te entregará el enlace para abrirlo en el navegador junto con el resumen de escenarios.

---

## Estructura del repositorio

```text
analisis-futbol-skill/
├── README.md                                  # Esta guía
├── LICENSE                                    # Licencia MIT
├── AGENTS.md                                  # Instrucciones universales para agentes
├── install.ps1                                # Instalador global (Windows)
├── install.sh                                 # Instalador global (macOS / Linux)
├── skills/
│   └── analisis-futbol/                       # Fuente canónica (estándar Agent Skills + OpenClaw)
│       ├── SKILL.md
│       └── references/
│           └── html-template-guide.md
├── .agents/skills/analisis-futbol/            # Estándar universal a nivel de proyecto
├── .claude/skills/analisis-futbol/            # Adaptador Claude Code
├── .codex/skills/analisis-futbol/             # Adaptador OpenAI Codex
├── .cursor/
│   ├── skills/analisis-futbol/                # Adaptador Cursor Skills
│   └── rules/analisis-futbol.mdc              # Regla Cursor (.mdc)
├── .gemini/skills/analisis-futbol/            # Adaptador Gemini CLI / Antigravity
├── .kiro/
│   ├── skills/analisis-futbol/                # Adaptador Kiro Skills
│   └── steering/analisis-futbol.md            # Regla Kiro Steering (#analisis-futbol)
└── .snowflake/cortex/skills/analisis-futbol/  # Adaptador Snowflake Cortex Code (CoCo)
```

---

## Licencia

Distribuido bajo licencia **MIT**. Consulta [LICENSE](./LICENSE) para más detalles.
