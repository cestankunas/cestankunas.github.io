# Checklist de harness

Úsala antes de confiar en un agente con trabajo real, y al revisar cualquier agente que genere la software factory.

Marca cada punto. Los que no puedas marcar son la lista de pendientes. No es una mejora de modelo.

## Antes de ejecutar

- [ ] **Contrato:** "terminado" está escrito antes de empezar, con `goal`, `output`, `scope`, `never` y `done_when`.
- [ ] **`done_when` verificable:** cada condición se comprueba con un test, un comando o una revisión externa. Ninguna depende de la opinión del agente.
- [ ] **Mapa:** el agente encuentra las reglas del proyecto sin cargarlas todas (archivo raíz corto con punteros).

## Durante la ejecución

- [ ] **Herramientas:** cada una hace un trabajo, devuelve poca salida y falla en voz alta.
- [ ] **Estado:** el progreso vive fuera de la ventana de contexto (archivo de progreso y un commit por unidad).
- [ ] **Reanudable:** una sesión nueva puede continuar el trabajo solo con los archivos.
- [ ] **Evidencia:** cada prueba de "listo" podría haber salido en rojo.
- [ ] **Separación:** quien construye no es quien juzga.
- [ ] **Salidas:** cada bucle tiene tope de reintentos, presupuesto y ruta de escalado.

## Seguridad

- [ ] **Muros:** las acciones peligrosas están bloqueadas por permisos, no por frases del prompt.
- [ ] **Escritura acotada:** solo en las rutas del alcance.
- [ ] **Irreversible:** desplegar, borrar, migrar o enviar exige aprobación humana.

## Después de un fallo

- [ ] **Aprendizaje:** el último fallo cambió un contrato, una herramienta, un chequeo o un permiso. No solo se corrigió la salida.
- [ ] **Trazas:** se puede reconstruir qué vio y qué hizo el agente.

---

## Plantilla de contrato

```
CONTRACT  <nombre-de-la-tarea>
  goal        <qué debe lograrse>
  output      <qué entrega: un PR, un commit por unidad, un informe>
  scope       <rutas donde puede escribir>
  never       <rutas y cambios prohibidos>
  done_when   <condiciones verificables, p. ej. cada unidad tiene un test
               que falló antes y pasa después; suite completa en verde>
  retries     <máximo por unidad>
  budget      <tiempo o tokens>
  escalate_to <persona o canal>
```

## Plantilla de archivo de progreso

```
PROGRESS.md
  done        <unidades terminadas y sus commits>
  current     <unidad en curso>
  decisions   <reglas elegidas que deben mantenerse>
  dead ends   <enfoques descartados y por qué>
  blocked     <qué espera una decisión humana>
```

## Diagnóstico rápido ante un fallo

1. ¿Podía **verlo**? (contexto o archivos) → contrato, mapa, estado
2. ¿Podía **hacerlo**? (herramienta y permiso) → herramientas, muros
3. ¿Podía **comprobarlo**? (chequeo disponible) → sensores, salidas

Si alguna es "no", arregla el harness. Solo si las tres son "sí", sospecha del modelo.
