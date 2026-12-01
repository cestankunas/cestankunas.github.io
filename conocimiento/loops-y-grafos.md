# Loops y grafos: dejar de vigilar a los agentes

Fuente: "Loops and Graphs: how to stop babysitting agents and only approve the last step" (@hanakoxbt, 23 ago), resumido con mis palabras. El autor menciona un curso completo de 20 lecciones (agent-layers.vercel.app). No sé si es gratis o de pago ni lo he visto: **sin verificar**.

## Idea central

Para dejar de revisar cada paso hacen falta dos cosas, y casi todos construyen solo una:
- **Un loop** hace correcta una unidad de trabajo sin ti.
- **Un grafo** decide qué unidades existen, en qué orden y cuáles corren a la vez.

El loop vive dentro de un nodo. El grafo vive entre nodos.

## El loop: un chequeo que puede fallar

Cuatro partes: producir, comprobar, corregir, repetir hasta verde.

El chequeo lo es todo. Sin algo que pueda fallar el trabajo mientras no estás, no tienes un loop: tienes un programador de tareas.

- **Escribe la condición primero**, de forma que un programa pueda evaluarla.
- **Son chequeos:** la suite de tests sale con 0; cada afirmación lleva una línea de fuente; el diff solo toca archivos del plan.
- **No son chequeos:** "se ve bien", "el modelo dice estar seguro", "no hubo errores". La ausencia de error no es evidencia de corrección.
- **Error común:** construir el trabajo y luego añadir una revisión hecha por otro modelo. Son dos optimistas que se ponen de acuerdo.

## El techo del loop

Un loop mejora una unidad. No decide qué unidades existen, ni su orden, ni nota que dos pasos no necesitaban esperarse. El resultado: un agente excelente haciendo los pasos equivocados, en orden equivocado y uno a uno. Afinar el loop no lo arregla, porque el fallo no está dentro de ninguna unidad.

## El grafo: la forma del trabajo

- **Nodo:** una unidad de trabajo acotada, una entrada y una salida.
- **Arista:** una dependencia; la salida de un nodo alimenta la entrada de otro.
- **Error típico:** tratar el "y luego" como arista. Si no puedes nombrar la variable que cruza de un paso al siguiente, no hay arista y la espera es desperdicio. Encontrar esas flechas suele ser la mayor mejora de velocidad.

## Cuatro tipos de nodo

1. **Divisor (splitter):** corta el trabajo en unidades, al inicio. Decide más que cualquier otro nodo. Cortar por carpeta hace que cuatro auditores revisen los mismos archivos; cortar por radio de impacto hace que cada uno vea algo distinto.
2. **Trabajador (worker):** una unidad, una lente, **su propio contexto**. Si comparten ventana convergen: pagas cuatro veces una opinión con tres ecos.
3. **Nodo de código:** unir, ordenar, deduplicar, comparar antes y después. Si puedes describir la transformación sin las palabras juzgar, decidir, evaluar o resumir, es código, no modelo. Pasarlo por un modelo añade costo, latencia y variación a un paso que no los tenía.
4. **Puerta (gate):** decide si una unidad pasa.

Un grafo donde cada arista es un agente paga alquiler por su propio cableado.

## Las dos vías de retorno

Sin vía de retorno tienes una tubería que produce y olvida.

- **Arista de corrección (corta):** la puerta rechaza una unidad y la devuelve a quien la produjo. Arregla la ejecución actual.
- **Arista de aprendizaje (larga):** un resultado aceptado vuelve al divisor como **restricción**, no como salida. Arregla todas las ejecuciones siguientes. La mayoría solo construye la primera. Señal: un sistema rápido que nunca se vuelve más inteligente.

Ejemplo de restricción derivada: "los adaptadores preservan los argumentos con nombre exactamente". Va al brief del divisor, que moldea cómo se corta el trabajo, no a las instrucciones del trabajador.

## Devuelve la unidad, no el lote

Si falla una de cuatro piezas y devuelves las cuatro, reescribes tres correctas. La nueva versión es distinta, no mejor, y puede fallar por otras razones. Una falla se convierte en cuatro resultados inciertos.

Lo que viaja con una devolución:
- **Unidad:** cuál.
- **Veredicto:** rojo.
- **Motivo:** qué falló.
- **Evidencia:** valor esperado y obtenido, archivo y línea.
- **Alcance:** "arregla solo este archivo, no toques otras unidades". Sin esto la unidad devuelta crece y un cambio acotado se vuelve un diff de cuatro archivos sin revisar.

**Tope de tres intentos.** Si una unidad falla tres correcciones, el problema está en el plan que la produjo, y el loop no puede verlo.

## Abre la puerta según el radio de impacto, no según la confianza

La confianza es la variable más débil porque es la única que el modelo puede influir. La fuerte es qué pasa si el cambio está mal. Tres carriles:

1. **Reversible y contenido** (texto, un test, función aislada con cobertura): un mal merge cuesta un revert. Abre primero.
2. **Reversible pero amplio** (utilidad compartida, adición de esquema): puerta con chequeos deterministas y una trayectoria limpia.
3. **Difícil de revertir** (migraciones, borrados, datos de producción, dinero): **este carril no se abre**, sea cual sea el puntaje. No es un umbral alto; es un carril cerrado, porque los umbrales se ajustan y los carriles cerrados no.

Dentro de un carril abierto, la puerta lee evidencia en orden: resultados deterministas, la trayectoria de esta ejecución, el historial de reversiones del nodo, y la evaluación del modelo al final.

## Cómo empezar

Toma algo que haces repetidamente. Dibuja el divisor, los carriles, la unión, una puerta y una arista de retorno.

1. **Construye primero la puerta.** Todo mejora cuando algo puede fallar en voz alta.
2. Después los carriles.
3. La arista de aprendizaje al final, porque no puedes derivar restricciones hasta que algo acepte resultados.
4. **Pon al humano en un solo paso:** el de mayor consecuencia y menor reversibilidad. Aprobar el merge o elegir qué arreglos se envían. Un humano en medio del grafo es el nodo más lento y el grafo corre a su velocidad.

## Tres frases

1. Mide el camino, no solo la respuesta a la que llegó.
2. Un veredicto que no cambia lo que corre después es un informe.
3. Cada fallo que no conviertas en restricción permanente lo volverás a encontrar.

## Relación con los otros archivos

- Complementa `harness-principios.md`: sensores y salidas son el loop; contrato y estado son la forma del grafo.
- Los carriles de impacto refinan "muros y puertas humanas" de `harness-checklist.md`.
- La arista de aprendizaje es el mecanismo del board: los casos de `casos/` deben terminar como restricciones en `conocimiento/`.

## Dónde aplicarlo

- **Software factory:** cada agente trabajador necesita un chequeo que pueda fallar escrito antes del trabajo; el divisor decide por radio de impacto; devolver unidades, no lotes; tope de tres intentos.
- **Empresa de IA:** carril cerrado para cualquier cosa que toque producción, dinero o datos de clientes.
- **Venta de conocimiento de soporte:** si generas material con agentes, un nodo de código para unir y deduplicar, y revisión humana solo en la entrega final.
