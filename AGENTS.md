# AGENTS.md — Instrucciones Universales para Agentes de IA

Cuando el usuario solicite analizar uno o varios partidos de fútbol (por ejemplo: *"analiza el partido X vs Y"*, *"hazme un informe de fútbol"*, *"estudia el encuentro entre..."*):

1. Lee y sigue estrictamente el protocolo completo de la skill ubicada en:
   `skills/analisis-futbol/SKILL.md`
2. Antes de generar el informe HTML, lee también la especificación visual y de estructura en:
   `skills/analisis-futbol/references/html-template-guide.md`
3. Nunca inventes estadísticas, alineaciones, bajas, cuotas ni resultados. Si un dato no está disponible en fuentes públicas confiables, indícalo explícitamente como `No disponible en fuentes públicas consultadas`.
4. Respeta siempre el orden de pirámide invertida en el HTML: **Escenarios principales → Forma, H2H y Táctica → Métricas y Entorno**.
