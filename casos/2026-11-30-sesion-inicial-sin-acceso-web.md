# Caso: la sesión en la nube no podía abrir los enlaces (2026-11-30)

- **Proyecto:** armado de la base de conocimiento.
- **Qué pasó:** pedí abrir enlaces de X, de un blog y de un curso. Los tres fallaron con `getaddrinfo ENOTFOUND`: el entorno en la nube no tenía salida a esos dominios.
- **Qué esperaba:** leer el contenido directamente.
- **Causa:** podía hacerlo, pero no podía verlo (sin red a esos dominios). Es un fallo de entorno, no del modelo.
- **Qué se arregló:** pegué el texto a mano en la conversación. Las fuentes que no se pudieron abrir quedaron marcadas "sin verificar".
- **Lección:** cuando una fuente no se pueda abrir, el agente debe decirlo y no inventar. Y pegar el texto es la solución más rápida. En tu PC con Claude Code este problema desaparece si tienes red.
- **Asesor que debe aprender esto:** asesor-harness.
- **Archivo de `conocimiento/` actualizado:** `conocimiento/README.md` (fuentes pendientes).
