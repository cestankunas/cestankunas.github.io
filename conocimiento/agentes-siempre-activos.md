# Agentes siempre activos (always-on)

Fuente: "Building always-on agents" (William Hu, Anthropic, 13 nov 2026, 14 min), https://claude.com/es/resources/articles/building-always-on-agents. Es un artículo gratuito, no un curso. Lo leí directamente de la página y lo resumo con mis palabras.

## Idea central

Un agente "siempre activo" no está realmente encendido: pasa la mayor parte del tiempo dormido y se despierta a trabajar. Cada tramo de trabajo es una **ejecución (run)**: recibe un evento, hace su tarea y guarda lo ocurrido. Una ejecución ocurre dentro de una **sesión** (la transcripción de mensajes y llamadas a herramientas). Debajo corre el mismo loop de cualquier agente; lo que cambia es la arquitectura que lo rodea.

Por qué resurge ahora, según el artículo: los modelos recientes tienen mejor juicio (entienden mejor la intención y cuándo consultar) y la inteligencia es más barata, sobre todo en tareas largas. (Cifra del artículo: en un benchmark de código de horizonte largo, Opus 5.5 costó 78% menos por tarea resuelta que Opus 5. No la verifiqué.)

## Las cinco primitivas

### 1. Bandeja de eventos (inbox)
Los eventos (webhooks, tareas programadas, trabajos en segundo plano, mensajes del usuario) no llaman al agente directamente. Fallos de hacerlo: dos eventos simultáneos inician ejecuciones que compiten, y un fallo puede perder un evento.

Versión mínima: una lista duradera de eventos (tabla de base de datos), un manejador que escribe en ella (endpoint HTTP) y un trabajador que lee de ella (servicio en segundo plano).

Buenas prácticas:
- Registrar el estado de cada evento y deduplicar con el identificador de la fuente.
- Un inbox por usuario para empezar.
- **El manejador responde rápido.** Las verificaciones profundas (p. ej. detectar inyección de prompts) se hacen durante la ejecución.
- **La bandeja es la fuente de verdad.** Si el trabajador muere a mitad, otro retoma el mismo evento.
- **Un solo trabajador activo por inbox**, para no duplicar trabajo ni pisarse. Un evento nuevo a mitad de ejecución puede pasar a la siguiente, integrarse en la actual o interrumpir y reiniciar.
- **Agrupar eventos pendientes**: varios mensajes seguidos del usuario se funden en una sola ejecución.
- Un evento que continúa trabajo previo (la respuesta del usuario) reanuda la sesión existente; el resto abre una sesión nueva.

### 2. Temporizadores (timers)
Dos tipos: **seguimientos** (un plazo que el agente se pone, como "revisar si responde") y **programaciones** (tarea recurrente con cadencia conocida, como un boletín diario).

- Viven en su propio almacén duradero, separado del inbox. El inbox solo tiene lo que está listo para trabajar.
- Un temporizador no inicia la ejecución por sí solo. Un planificador consulta el almacén cada cierto intervalo; por cada temporizador vencido: marca el seguimiento como hecho (o mueve la programación a su próxima fecha) y añade un evento al inbox.
- El planificador puede ser un servicio propio o un motor de ejecución duradera.

### 3. Memoria
Cada ejecución es inconexa, así que la continuidad vive en memoria con su propio almacén duradero (base de datos o almacenamiento de objetos), para que sobreviva al trabajador.

Regla práctica: **la memoria guarda solo lo que el agente no puede volver a consultar.** Si algo vive en otro sistema (un gestor de tareas), guarda un puntero.

Tipos de memoria:
- **Instrucciones del usuario:** en su propio archivo, cargado al inicio de cada ejecución, porque el usuario no siempre está para dirigir.
- **Notas sobre el usuario:** rol, preferencias, correcciones. Empezar con un archivo; con el tiempo, varios archivos pequeños con un índice que se carga al inicio.
- **Mensajes anteriores:** lo que ya se le dijo al usuario, para no repetir.
- **Progreso de tareas:** un archivo por tarea con lo hecho y lo pendiente, para que cualquier ejecución retome donde quedó (también con índice al inicio).

Extra: **"dreaming"**, una revisión de sesiones pasadas para curar la memoria: reemplaza entradas obsoletas y encuentra patrones que solo aparecen tras muchas ejecuciones.

**Ventana de contexto:** antes de trabajar se carga el prompt del sistema, las herramientas y los archivos de memoria. Ese costo inicial está en cada ejecución: mantenlo corto y usa caché de prompts. Una sesión demasiado larga se compacta o se reemplaza por otra; ambas pierden detalle, así que lo que deba persistir se guarda en memoria sobre la marcha.

### 4. Permisos
Es donde estos agentes tienen más riesgo: una ejecución tiene los accesos del usuario y opera sin supervisión. Por cada llamada a una herramienta, el agente decide si sigue, bloquea o espera aprobación.

- **Almacén de credenciales:** un proxy fuera del entorno del agente añade las credenciales a las peticiones salientes. El agente envía la petición sin credenciales y el proxy las inyecta.
- **Modo automático:** clasificadores revisan las acciones de mayor riesgo y bloquean las peligrosas. Las decisiones más importantes siguen requiriendo revisión del usuario.
- **Llamadas diferidas:** el agente puede diferir una llamada y esperar al usuario. La ejecución termina, la sesión se guarda a mitad de la llamada, la solicitud se muestra al usuario, y su respuesta vuelve como un evento al inbox que reanuda la sesión. Mientras tanto el trabajador atiende otros eventos y no se bloquea.

### 5. Bandeja de salida (outbox)
El agente trabaja en segundo plano: el usuario recibe el resultado y algunos detalles, no cada paso. Una ejecución termina de una de tres formas: envía un mensaje, decide que no hay nada que enviar, o difiere una llamada para pedir permiso o información.

- Basta con una herramienta "enviar" directa. Un outbox formal (tabla de mensajes salientes y un despachador) solo hace falta para dosificar mensajes o recuperarse de errores.
- **Afina cuántos mensajes envía.** Demasiados lo vuelven ruidoso; muy pocos hace que se pierdan cosas importantes. Construye evaluaciones (evals) para encontrar el equilibrio. Mejor empezar callado y **ganarse la atención del usuario poco a poco**.

## Cómo encaja todo

Cada ejecución empieza con un evento del inbox. El trabajador la inicia, el agente lee su memoria, actúa dentro de sus permisos y actualiza la memoria. Al terminar deja una fila en el outbox y el despachador la entrega. Una ejecución puede fijar un temporizador que la despierte después, y la respuesta del usuario vuelve como evento. Cada ejecución es breve, pero el ciclo continúa indefinidamente.

## Opción gestionada (Claude Managed Agents, beta)

Resuelve memoria, fiabilidad y seguridad:
- **Memoria:** el almacén lo aloja Anthropic (o tu propio entorno si lo autoalojas). Se sincroniza entre ejecuciones, versiona los cambios y puede ser de solo lectura (importante con contenido externo). "Dreaming" en vista previa de investigación.
- **Con estado:** el harness, el sandbox y el registro de sesión están separados. Si falla el sandbox se crea otro; si falla el harness, uno nuevo reanuda desde el último evento.
- **Seguridad:** una bóveda para credenciales y políticas de permisos que pueden bloquear acciones peligrosas y diferir llamadas.
- **Temporizadores:** las "implementaciones programadas" cubren las programaciones. Los seguimientos, el inbox y el outbox siguen siendo tuyos.

## Artículos relacionados que menciona la página (por leer)

- "How the Claude Code team thinks about verification" (16 nov 2026): pruebas de extremo a extremo, de propiedades y diferenciales para que los agentes verifiquen con evidencia. Muy relevante para el board.
- "Using a 'chaos loop' to harden the Claude Docs launch" (17 nov 2026).
- "The enterprise guide to securing coding agents" (23 nov 2026).

## Cómo se conecta con lo anterior

- **Estado y memoria:** coincide con `harness-principios.md` (estado en archivos) y con la memoria de `loop-engineering.md`. Aquí se concreta: instrucciones, notas, mensajes anteriores y progreso por tarea, con un índice cargado al inicio, como en `grafo-de-conocimiento.md`.
- **Permisos y llamadas diferidas:** son los "muros y puertas humanas" y los carriles cerrados de `loops-y-grafos.md`. Una acción irreversible se difiere y espera tu aprobación.
- **Salida silenciosa al inicio** encaja con `criterio-humano.md`: la atención humana es escasa.

## Dónde aplicarlo

- **Software factory:** si un agente va a correr sin ti, necesita inbox (un trabajador por vez), memoria de progreso por tarea, permisos con llamadas diferidas para lo irreversible y un tope de mensajes.
- **Venta de conocimiento de soporte:** un agente que haga seguimiento a prospectos o clientes (temporizador de seguimiento) y te avise solo cuando haya algo que decidir. El envío de mensajes a clientes, como llamada diferida que tú apruebas.
- **Empresa de IA:** credenciales en un proxy fuera del agente, nunca dentro de su contexto.
