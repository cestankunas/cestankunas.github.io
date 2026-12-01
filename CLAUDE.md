# Board de asesores de IA

Este repo es mi base de conocimiento y mi "board" de agentes asesores. Trabajo con Claude Code en mi PC. Los asesores me ayudan a revisar cómo uso la IA y cómo están armados mis proyectos, y aprenden de lo que me pasa.

## Mapa

- `conocimiento/`: resúmenes destilados de artículos y cursos. Es lo que leen los asesores.
- `proyectos/`: una ficha por proyecto (soporte, empresa de IA, emprendimientos).
- `casos/`: lo que me pasó (fallos, arreglos, lecciones). Aquí aprenden los asesores.
- `diario/`: pendientes y registro de sesiones.
- `.claude/agents/`: los asesores y el coordinador.

## Cómo trabajar

1. Para una revisión, usa el agente `coordinador-board`. Convoca a los asesores relevantes sobre un proyecto y devuelve sus ángulos, sin decidir por mí.
2. Cada asesor lee primero `conocimiento/index.md`, luego solo los archivos de `conocimiento/` que necesite y la ficha del proyecto, antes de opinar.
3. Cuando algo me pasa (un agente falla, algo funciona), se registra en `casos/` con la plantilla. Si el caso enseña algo, el asesor correspondiente actualiza su archivo de `conocimiento/`.

## Reglas

- No decidir por mí en asuntos de negocio, dinero o producto. Dar opciones, riesgos y una recomendación.
- Toda afirmación debe poder rastrearse a una fuente o a un caso. Si no se pudo verificar, decirlo.
- Las fuentes marcadas "sin verificar" no se tratan como hechos.
- Lo que el asesor pide para "listo" debe ser comprobable (test, captura, log), no una opinión.
- Todo archivo nuevo en `conocimiento/` añade su línea a `conocimiento/index.md`.
- Respuestas en español.
- Este repo puede ser público. No guardar claves, datos de clientes ni cifras privadas de negocio.
