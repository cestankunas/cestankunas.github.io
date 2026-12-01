# Grafo de conocimiento: de un vault de Obsidian a algo que el modelo puede recorrer

Fuente: "Graph Engineering: The 11-Step Roadmap From Obsidian Vault to Graph..." (@unicodef1wn, 24 jul), resumido con mis palabras. El artículo termina pidiendo seguir al autor en X y Telegram, y sus cifras de ahorro ("una fracción del costo", "menos de un segundo") no traen medición: **sin verificar**. La estructura sí es razonable y la aplico a este repo.

## Idea central

Una pila de notas sin estructura obliga al modelo a leerlas todas para responder una pregunta: lento, caro e impreciso. El valor de un "segundo cerebro" no está en la vista de grafo de Obsidian (eso es un póster), sino en el motor que hay debajo: un router, un índice, nodos y aristas, y lógica que los recorre.

Tres estados:
- **La pila:** notas sin mapa. El modelo lee todo.
- **El grafo:** las mismas notas con router, índice y aristas. Lee dos o tres archivos.
- **El sistema:** un grafo con memoria que mejora con cada sesión.

## Las cuatro piezas

1. **Router:** una nota que se lee al inicio de cada sesión. Un mapa, no un manual ("la facturación vive aquí, este cliente allá"). Menos de unos 500 tokens. Si crece, cada sesión arrastra ese peso antes de empezar.
2. **Índice:** una línea por nota (nombre, enlace, una frase). Permite saber dónde está una respuesta sin abrir nada. Cada nota nueva añade su línea desde el primer día. Si se desactualiza, el vault vuelve a ser una pila.
3. **Nodos:** una idea por archivo, con un título que diga qué contiene. El enemigo es la nota gigante: para usar una línea hay que leer diez temas.
4. **Aristas:** enlaces dentro de una nota hacia otra, con propósito. Enlaza solo de lo que el nodo realmente depende. Diez aristas buenas forman un grafo; cincuenta son ruido.

Estructura de carpeta sugerida: `ROUTER.md`, `index.md`, `nodes/`, `routines/` (cómo guardar y cómo buscar) y `state.md` (lo que sobrevive entre sesiones).

## Recuperar con lógica, no con llamadas al modelo

Encontrar es un problema de coincidencia, no de inteligencia. Orden:
1. Reducir la pregunta a palabras clave.
2. Puntuar los nodos solo con el índice, sin abrir nada.
3. Abrir únicamente la mejor coincidencia.
4. Leer solo la sección que responde.
5. Seguir una arista si esa sección apunta a otra.
6. Recién entonces el modelo corre, con la evidencia ya reunida.

Los pasos 1 a 5 no cuestan llamadas al modelo.

## Probarlo y dar memoria

- **Probar:** compara las mismas preguntas contra el vault crudo y contra el grafo. Mide tokens, tiempo y si las respuestas son correctas. Sin esta tabla, "creo que es más rápido" no es evidencia.
- **Memoria:** un `state.md` donde cada ejecución anota qué se intentó, qué funcionó y qué no, y que se lee al empezar. El valor está en los archivos markdown que posees, no en el modelo: puedes cambiar de modelo y no pierdes nada.

## Errores que lo mantienen lento

- Trabajar sobre el vault crudo, sin router ni índice.
- Un router inflado como un manual.
- No tener índice (el modelo abre notas a ciegas).
- Notas gigantes.
- Dejar que el modelo haga la búsqueda.
- No tener memoria entre sesiones.
- Construir la estructura antes de tener notas: primero escribe, luego organiza.

**Consejo del autor:** si haces una sola cosa, haz el índice. Es lo más barato y aquello contra lo que se puntúa todo lo demás.

## Cómo se conecta con lo anterior

- Es el mismo principio que el "mapa" de `harness-principios.md`: un archivo raíz corto con punteros.
- Es el "estado fuera del contexto" del harness hecho concreto (`state.md`).
- La búsqueda por lógica es el "nodo de código" de `loops-y-grafos.md`: lo que no necesita juicio no pasa por el modelo.

## Dónde aplicarlo

- **Este repo (el board):** ya tiene forma de grafo. Se añadió `conocimiento/index.md` como índice y `CLAUDE.md` hace de router. Regla: cada archivo nuevo añade su línea al índice.
- **Venta de conocimiento de soporte:** si vendes conocimiento, organizarlo como nodos de una idea con índice lo vuelve consultable por un agente y por clientes.
- **Software factory:** cada agente lee el índice primero y abre solo lo que necesita.
