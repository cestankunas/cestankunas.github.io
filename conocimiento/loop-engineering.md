# Loop engineering: diseñar ciclos, no prompts

Fuente: "Cómo crear Loops en Fable 5" (@angeldot_, 11 jun), resumido con mis palabras.

**Sin verificar:** el autor dice que Anthropic publicó cómo trabaja internamente. No he visto esa publicación. Las cifras (6 veces más mejora, puntajes 0.839 / 0.700 / 0.364, 73% de diagnósticos verificados) y los nombres de funciones (`/goal` en Claude Code, "Outcomes" en Claude Managed Agents) vienen solo de este texto. Antes de apoyarte en ellos, compruébalos en la documentación oficial. Los principios de diseño sí se sostienen sin las cifras.

## Idea central

Un prompt le da instrucciones al agente. Un loop le da un trabajo. Si tú revisas, corriges y vuelves a escribir cada vez, el cuello de botella eres tú.

Un loop es un ciclo de retroalimentación que el agente repite solo hasta cumplir un objetivo **verificable**:

DESCUBRIR → PLANIFICAR → EJECUTAR → VERIFICAR → ITERAR

Si pasa la verificación, termina. Si falla, vuelve a empezar con el feedback del fallo.

## Reglas de diseño

1. **El objetivo debe ser verificable.**
   - Mal: "mejora el código de autenticación".
   - Bien: "todos los tests de `tests/auth` pasan y el lint está limpio".
   - Si no lo puedes comprobar con un comando, es un deseo.
2. **Pon siempre un límite** de turnos o de tiempo dentro de la condición. Es el freno de emergencia.
3. **Quien hace no es quien juzga.** Los modelos critican mal su propio trabajo. Usa un verificador independiente con su propio contexto. Sin juez independiente el agente deriva.
4. **Empieza con loops cerrados**, y abre el espacio cuando tus puertas de calidad funcionen.
5. **Revisa el resultado final, no los pasos intermedios.**
6. **Empieza pequeño.** Un loop que funciona en una tarea aburrida vale más que diez ambiciosos que nunca terminan.

## Loop abierto vs cerrado

- **Abierto:** objetivo amplio, el agente explora. Potente, pero gasta muchos tokens y sin estándares claros produce relleno de baja calidad.
- **Cerrado:** tú diseñas el camino (objetivo claro, pasos definidos, evaluación en cada paso, punto de parada). Fiable, mejora con cada pasada y cabe en un presupuesto normal.

## Los 6 bloques de un loop

1. **Automatizaciones:** el latido del loop. Un prompt, una cadencia y un objetivo.
2. **Worktrees:** agentes en paralelo sin pisarse, cada uno en su directorio y su rama de git.
3. **Skills / archivos de contexto:** conocimiento del proyecto escrito una vez (`VISION.md`, `ARCHITECTURE.md`, `RULES.md`). Sin esto el loop rederiva el proyecto en cada vuelta.
4. **Conectores (MCP):** un loop que solo ve el sistema de archivos es pequeño. Con conectores puede leer el gestor de tareas, consultar la base de datos, abrir la PR y avisar cuando el CI esté en verde.
5. **Subagentes:** el que verifica nunca es el que hizo el trabajo.
6. **Memoria:** un markdown fuera de la conversación con lo probado, lo que pasó y lo que queda abierto.

## Memoria: cinco niveles de uso

1. Fallar y documentarlo.
2. Investigar por qué falló.
3. Verificar la causa hasta convertirla en hecho.
4. Destilar el hecho en una regla general.
5. Consultar la regla en vez de rederivarla.

La mayoría se queda en el nivel 1 o 3. Lo valioso es completar el ciclo.

Estructura para un `MEMORY.md` de loops largos:
- **PROBADO:** qué se hizo y con qué resultado.
- **VERIFICADO:** hechos confirmados, no suposiciones.
- **ABIERTO:** qué queda por intentar.

Y una regla en `RULES.md`: "antes de empezar, lee `MEMORY.md`; antes de terminar, actualízalo".

## Dos formas de montarlo (según el artículo, sin verificar)

- **Opción A, `/goal` en Claude Code:** defines una condición medible con límite de turnos (por ejemplo "todos los tests de `tests/auth` pasan y el lint está limpio. Máximo 30 turnos"). Un modelo independiente decide si se cumplió; si no, arranca otro turno con su feedback. Se corta con `/goal clear`.
- **Opción B, rúbrica + "Outcomes" en Claude Managed Agents:** para tareas de horas. Escribes una rúbrica con criterios evaluables, uno por línea, y fijas `max_iterations`. Un subagente corrector la evalúa en cada vuelta.

## Cuatro loops con el mismo esqueleto

Objetivo → Acción → Verificación → Corrección → Repetir hasta terminar.

- **Código:** leer contexto, planificar, editar, correr tests, corregir con el error, resumir y parar.
- **Investigación:** definir la pregunta, buscar fuentes, resumir, verificar cada afirmación contra la fuente, comparar contradicciones, sintetizar, parar cuando la confianza supere el umbral.
- **Contenido:** tema, audiencia y objetivo, borrador, un agente crítico lo revisa, reescritura, puntuación contra criterios, publicar o repetir.
- **Ventas:** perfil de cliente ideal, encontrar leads, enriquecer, cualificar, personalizar el mensaje, revisión de calidad, enviar o escalar a una persona.

## El matiz final

Dos personas pueden montar el mismo loop con resultados opuestos: una para ir más rápido en lo que entiende, otra para no entender nada. El loop no distingue la diferencia, tú sí. Diseña loops como alguien que piensa seguir siendo el ingeniero.

## Cómo se conecta con lo anterior

- Es el mismo núcleo que `loops-y-grafos.md`: un chequeo que puede fallar y un juez distinto del que produce.
- La memoria de cinco niveles es el mecanismo del board: `casos/` es el nivel 1 a 3, y subir el hecho a `conocimiento/` es el nivel 4 y 5.
- Coincide con `criterio-humano.md`: definir "verificado" antes de empezar y no rendirse al verde.
- Una diferencia con `loops-y-grafos.md`: allí el humano aprueba solo el paso de mayor consecuencia. Aquí se revisa el resultado final. Para dinero, producción o datos de clientes, mantén el carril cerrado de ese archivo.

## Dónde aplicarlo

- **Software factory:** `/goal` o su equivalente con condición medible y tope de turnos; `VISION.md`, `ARCHITECTURE.md` y `RULES.md` por proyecto; `MEMORY.md` para ejecuciones largas.
- **Venta de conocimiento de soporte:** el loop de contenido (borrador, crítico, puntuación) y el de ventas, siempre con envío o cierre aprobado por ti.
- **Este board:** convertir cada caso de `casos/` en una regla verificada de `conocimiento/`.
