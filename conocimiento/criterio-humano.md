# Criterio humano cuando los agentes hacen el trabajo

Fuente: "Critical thinking when agents do the work" (Addy Osmani, 3 nov 2026), resumido con mis palabras. El texto que recibí venía con enlaces y nombres cortados, así que no cito esas referencias.

## Idea central

Cuanto mejores son los modelos, menos errores obvios hay, y por eso cuesta más mantener la vigilancia. Nada te obliga a pensar: hay que construirlo en tu día. Puedes delegar el trabajo y gran parte de la auditoría, pero no la responsabilidad.

## El espectro

1. **Delegar (offloading):** el agente hace la tarea y tú sigues siendo dueño del resultado. Está bien y es lo deseable.
2. **Diferir (deferral):** lo que dice el agente pasa a ser tu punto de partida, ya no una hipótesis.
3. **Rendirse (cognitive surrender):** el resultado del agente se vuelve tuyo sin que sientas necesidad de revisarlo.

La deriva es gradual: lees bien una respuesta, hojeas la siguiente, miras solo el esqueleto de la tercera. Señal de alarma: no puedes explicar un resultado, ni siquiera con ayuda del agente.

**Cuándo delegar sin más:** cuando equivocarse sale barato (elegir un hotel). **Cuándo conservar el razonamiento:** cuando otros sufrirán las consecuencias (qué construir, qué enviar, cómo invertir).

No hace falta tener todo el modelo mental de un sistema grande. Basta saber qué no sabes y poder reconstruirlo cuando haga falta.

## Las 6 preguntas para uno mismo

1. **¿Formulé una hipótesis antes de preguntar?** Aunque sea mala. Si no sabes por dónde empezar, pide al modelo que encuentre tus incógnitas desconocidas.
2. **¿Le pido que me ayude a pensar o que piense por mí?** Ambas valen, pero hay que saber cuál es.
3. **¿Qué tendría que ser cierto para que esto esté mal?** Y luego buscarlo con una prueba real, no con la confianza que declara el modelo.
4. **¿Escuché el argumento contrario desde otro ángulo?** Pide a más de un modelo que defienda lo opuesto y forma tu opinión.
5. **¿Apostaría por esto delante de quien lo va a mantener?** Es el listón de responsabilidad.
6. **¿Qué dejé de practicar?** Puede estar bien, pero que sea a propósito.

## Verificación

- **Define "verificado" antes de empezar.** Después racionalizarás cualquier resultado.
- **La meta debe ser tangible:** un test que pasa, una captura, un log o una traza. No "parece terminado".
- **Un verde prueba una sola cosa.** Pregunta qué demostró y qué no. Un test escrito con el mismo error que la función pasa igual.
- **Al recibir "terminé":** mira primero el comando que se ejecutó y su salida, y después el resumen.
- **Revisor en contexto limpio:** un subagente que critique el trabajo, integrado en el ciclo para que corra siempre.
- **Pregunta final:** "¿Se me escapó algo?" Suele devolver dos o tres cosas más.
- **Regla práctica:** si no puedes decir qué se le escaparía a los chequeos, pide una revisión real en lugar de una aprobación rápida.
- **Fuera del código:** si el agente resumió 50 llamadas de clientes, comprueba un par de las fuentes y revisa un número del que dependa la recomendación.

## Revisar de verdad lo generado

- **Lee el diff como si no lo hubiera escrito una IA.** Escribir y revisar son habilidades distintas.
- **Mira más allá del diff:** qué decidió el agente por ti (valores por defecto, qué quedó fuera, qué requisito reinterpretó).
- **Pide la lista de decisiones y supuestos** de la sesión.
- **Autoexamen:** elige líneas al azar y pregúntate por qué están así. Con un documento, ciérralo y escribe el argumento principal de memoria.
- **Informe con quiz:** en sesiones largas, que el agente escriba un informe del cambio con preguntas al final.
- **Entiende lo que entregas lo bastante para defenderlo.**
- **Usa agentes para guiar tu atención**, p. ej. clasificar los PR entrantes, pero no para decidir por ti.
- **Brecha de volumen:** la diferencia entre lo que generan tus agentes y lo que estarías dispuesto a firmar. Si el trabajo se acumula más rápido de lo que revisas, otra sesión no ayuda: ajusta los chequeos o baja el ritmo. Si produces más de lo que puedes respaldar, ya no revisas, esperas.

## Calidad de entrada

- La energía humana va al principio (descripción y contexto) y al final (revisión).
- **Escribe tu propio brief:** audiencia, lo que queda fuera y la definición de terminado.
- Si dos rondas de correcciones no bastan, **reescribe el prompt** en vez de retocarlo.
- Pide al agente que **te entreviste** sobre lo que no entiende. Si al cerrar la sesión tu modelo mental mejoró, funcionó.
- **Cuidado con el telefonito entre agentes:** el tercero no debe trabajar solo con el resumen del segundo sin haber leído el original.
- **Fija tu estándar de salida:** lo pulido y seguro de sí ya no indica calidad. Si no lo firmarías, no sale.
- Cuando algo no cumple, **anota por qué en config compartida, un hook o un test**.

## "El modelo será mejor que yo"

Quizá detecte más, y conviene empujar la detección hacia los agentes. Pero alguien responde por lo que se envía, y calibrar cuánto confiar es un juicio humano que cambia, porque cambian los errores de los modelos. Lo que un modelo mejor no resuelve: qué construyes, por qué vale la pena, a quién afecta y qué estás dispuesto a sacrificar.

## Prácticas cotidianas

- Una vez por semana, escribe algo de código sin agente o haz una cosa real que sería grave olvidar.
- Una vez al mes, anota qué dejaste de hacer y decide qué te parece bien no hacer.
- Si algo te supera, aprende lo suficiente para ubicar dónde encaja.
- La verificación cuesta: agéndala como una tarea más.
- Las habilidades que no ejercitas se pierden, probablemente más rápido de lo que crees.

## Qué llevarse

1. Sé intencional: configura que el agente te haga preguntas y te muestre evidencia.
2. Sé honesto sobre dónde estás en el espectro.
3. Ten una hipótesis antes de preguntar.
4. Un verde significa una cosa: ¿qué comprobó y qué no?
5. Mira la evidencia antes que el resumen.
6. Lee qué decisiones tomó por ti.
7. Cuida tu prompt: refleja cuánto entiendes el problema.
8. Fija un listón y respétalo.
9. Mantén en práctica las habilidades que importan.

**Ejercicio sugerido:** antes de preguntar, escribe qué crees que pasará. Al terminar el agente, escribe una cosa que no comprobó.

## Dónde aplicarlo (mis proyectos)

- **Software factory:** `done_when` tangible, revisor en contexto limpio, lista de decisiones y supuestos por agente, nunca pasar solo resúmenes entre agentes.
- **Agente de diseño:** estándar de salida propio y registro del porqué de cada rechazo en un archivo de criterios.
- **Mi aprendizaje:** hipótesis antes de preguntar, explicar resultados sin ayuda y practicar a mano lo que quiero conservar.
