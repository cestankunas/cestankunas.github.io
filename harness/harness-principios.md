# Principios de harness engineering

Fuente: "Harness Engineering: How to Fix Your Agent Without Changing the Model" (@0xTrackmind, 21 nov 2026), resumido con mis palabras.

## Idea central

Si un agente falla, casi nunca es el modelo. Falta algo en el entorno que lo rodea (el harness): lo que ve, lo que puede tocar, lo que recuerda, qué cuenta como terminado y cuándo debe parar.

- Un prompt es una petición. Un harness es un hecho.
- "Siempre corre los tests" lo puede olvidar el modelo. Un merge imposible sin tests en verde no lo puede olvidar.
- Prueba mental: si cambias de modelo mañana, lo que se queda es tu harness (herramientas, archivos, tests, permisos, logs).

## Antes de culpar al modelo: 3 preguntas

Hazlas sobre la ejecución que falló.

1. **¿Podía verlo?** ¿La información existía en su contexto o en archivos? Si no, falta contrato, mapa o estado.
2. **¿Podía hacerlo?** ¿Tenía una herramienta para la acción y permiso para usarla? Si no, faltan herramientas o muros.
3. **¿Podía comprobarlo?** ¿Había un chequeo que mostrara que estaba mal? Si no, faltan sensores o salidas.

Si alguna respuesta es "no", es un fallo del harness. Solo si las tres son "sí" y sigue fallando igual, sospecha del modelo.

Prueba extra: dale a un ingeniero competente exactamente lo mismo que tuvo el agente. Si también fallaría, nunca fue problema del modelo.

## Los 7 fallos y su arreglo

| # | Síntoma | Falta | Arreglo |
|---|---|---|---|
| 1 | Resuelve otra tarea distinta | **Contrato** | Convertir el pedido en un objeto con objetivo, salida, alcance, prohibiciones y `done_when` |
| 2 | Ignora las reglas del proyecto | **Mapa** | Un archivo raíz corto con punteros a los detalles, que viven junto al código que gobiernan |
| 3 | Elige mal la herramienta | **Interfaz de herramientas** | Una tarea por herramienta, salida pequeña, fallo ruidoso, límites claros |
| 4 | Olvida lo que decidió | **Estado fuera del contexto** | Archivo de progreso + un commit por unidad terminada |
| 5 | Dice "listo" sin estarlo | **Sensores** | Tests, tipos, lint, build, capturas, revisión por otro agente |
| 6 | Reintenta lo mismo sin parar | **Salidas** | Tope de reintentos, presupuesto, escalar a un humano |
| 7 | Toca lo que no debe | **Muros** | Permisos reales, no frases en el prompt |

### Detalles útiles

**Contrato.** La línea más importante es `done_when`. Si no se puede escribir, el agente no puede terminar: solo puede detenerse.

**Mapa.** Una regla leída al inicio compite con todo lo demás. Una regla encontrada en el momento en que se necesita gana.

**Herramientas.** El fallo silencioso es el peor: le enseña al modelo que nada salió mal.

**Estado.** Regla simple: si no está en un archivo, no pasó. La compactación del contexto conserva la trama y pierde los detalles ("usamos snake_case").

**Sensores.** Toda evidencia debe pasar esta prueba: **¿podría haber salido en rojo?**
- Código de salida de los tests: sí.
- Captura comparada con la especificación: sí.
- Revisión por un agente aparte: a veces, si se le pidió buscar problemas.
- "Debería pasar ahora": nunca.

Separa al agente que construye del que juzga. El constructor no se autoevalúa.

**Salidas.** Tres salidas, todas del harness:
- Verde: pasa a la siguiente unidad.
- Mismo error dos veces: parar, anotarlo en el progreso y escalar.
- Presupuesto agotado (tiempo o tokens): parar y escalar.

Si el mismo error vuelve dos veces, al agente le falta un dato, no un intento más.

**Muros.**
- Espacio de trabajo aislado (worktree o sandbox).
- Escritura solo en las rutas del alcance. Lectura en el resto.
- Lista de comandos permitidos.
- Red solo a staging.
- Acciones irreversibles (desplegar, borrar, migrar, enviar) las aprueba una persona.
- Quien escribe el plan no firma el riesgo.

## De instrucción a infraestructura

| En prosa | Como infraestructura |
|---|---|
| "Mantente en el alcance" | Contrato con campo `scope` |
| "Sigue las reglas de la API" | Lint que falla con el formato viejo |
| "Recuerda lo que decidiste" | Archivo de progreso + commits |
| "Asegúrate de que funcione" | Test que pasa de rojo a verde |
| "No entres en bucle" | Tope de reintentos + presupuesto |
| "No toques la config" | Sin permiso de escritura |

La frase puede quedarse para explicar el porqué. El chequeo es lo que la hace cierta cuando nadie mira.

## Orden para construirlo

Cada parte debe estar pagada por un fallo real.

- **H0 Prompt:** una pregunta suelta.
- **H1 Contrato + mapa:** el agente conoce la tarea pero no sabe actuar.
- **H2 Herramientas:** actúa pero olvida.
- **H3 Estado:** recuerda pero no puede verificar.
- **H4 Sensores + salidas:** acierta hasta que toca producción.
- **H5 Muros + puertas humanas:** es seguro pero no puede explicarse.
- **H6 Trazas:** cada fallo se convierte en un arreglo.

Guía rápida: una pregunta suelta necesita H0. Una tarea de 20 minutos en tu repo necesita H1 a H3. Una ejecución nocturna con permisos de escritura necesita todo.

## Arreglar la ejecución vs arreglar el harness

| Fallo | Parche de la ejecución | Arreglo del harness |
|---|---|---|
| Hizo otra tarea | Reescribir el pedido | Añadir contrato |
| Rompió una regla | Corregir la línea | Entrada en el mapa + regla de lint |
| Herramienta equivocada | Decirle cuál usar | Acotar o renombrar herramientas |
| Olvidó una decisión | Recordársela | Escribirla en el estado |
| "Listo" pero roto | Probarlo a mano | Volver el test una puerta obligatoria |
| Mismo error 6 veces | Matar la ejecución | Tope + escalar |
| Tocó algo peligroso | Revertir | Quitar el permiso |
| No se sabe qué pasó | Adivinar | Añadir trazas |

Parchear la ejecución arregla esta noche. Arreglar el harness arregla todas las siguientes.

## Pendiente de verificar

El artículo cita dos textos de Anthropic ("Effective harnesses for long-running agents" y "Harness design for long-running application development"). No pude verificar las citas. Antes de repetirlas como hechos, léelas en su fuente.
