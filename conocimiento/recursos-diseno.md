# Recursos de diseño para agentes

Dos grupos: **repositorios de skills de diseño** (verificados parcialmente) y **sitios de inspiración** (sin verificar).

## 1. Repositorios de skills de diseño para agentes de código

Fuente: un post con "10 repositorios de GitHub para que tus webs dejen de parecer hechas con IA". Verifiqué que cada repositorio existe y su descripción con la búsqueda pública de GitHub (5 dic 2026). **No pude abrir los repos por dentro**, así que no sé su calidad real ni su licencia salvo donde se indica. Las estrellas son las de esa búsqueda y cambian.

| # | Repositorio | Estrellas | Qué es (descripción de GitHub) | Para qué usarlo |
|---|---|---|---|---|
| 1 | `Nutlope/hallmark` | ~67K | Skill "anti-AI-slop" para Claude Code, Cursor y Codex | Quitar la estética genérica de las webs hechas con IA |
| 2 | `nextlevelbuilder/ui-ux-pro-max-skill` | ~159K | Skill que aporta criterio de UI/UX profesional en varias plataformas. Licencia MIT | Paletas, tipografías, estilos y estructura de interfaces |
| 3 | `Leonxlnx/taste-skill` | ~126K | Skills que dan "gusto" a los agentes: dirección de arte, imágenes de referencia y revisión en el navegador | Composición y detalle visual |
| 4 | `oso95/scroll-world` | ~12K | Skill que convierte una marca en una landing 3D con scroll | Landing inmersiva. Ojo con el rendimiento en móvil |
| 5 | `jakubkrehel/skills` | ~14K | Colección de skills para construir buenas interfaces | Tipografía, espaciado, sombras y microinteracciones |
| 6 | `zarazhangrui/frontend-slides` | ~34K | Presentaciones web con las habilidades de frontend del agente | Presentaciones HTML |
| 7 | `cathrynlavery/diagram-design` | ~79K | Diagramas editoriales en HTML y SVG, 54 tipos | Diagramas para páginas y documentos |
| 8 | `tt-a1i/archify` | ~103K | Convierte ideas, planes o código en diagramas interactivos | Explicar arquitectura y procesos de negocio |
| 9 | `JCodesMore/ai-website-cloner-template` | ~41K | Clona un sitio web con agentes de código | **Úsalo con cuidado:** copiar el diseño de otro sitio puede violar derechos. Sirve para estudiar estructura, no para publicar una copia |
| 10 | `google-labs-code/stitch-skills` | ~17K | Skills de Google para usar con el servidor MCP de Stitch | Generar interfaces y extraer sistemas de diseño |

**Notas:**
- El post dice que suman casi 640.000 estrellas. Con las cifras que vi hoy suman unas 650.000, así que el número del post coincide a grandes rasgos y solo está algo desactualizado.
- Falta confirmar la licencia de nueve de los diez repositorios. Revísala antes de copiar código a un proyecto comercial.
- Muchos de estos repos instalan skills que el agente ejecuta o lee. **Lee el contenido de una skill antes de instalarla**, igual que cualquier código ajeno.
- El post y las estrellas son marketing. No hay medición de que mejoren los resultados. Pruébalos con una página real y compara.

### Cómo usarlos al armar páginas nuevas

1. Elige **uno o dos**, no los diez. Más skills compiten por el mismo contexto.
2. Empieza por `hallmark` y `ui-ux-pro-max-skill` para criterio general, y suma `taste-skill` si el resultado sigue pareciendo genérico.
3. Anota en un archivo de criterios propios (tipografía, espaciado, jerarquía, qué evitar) lo que te gustó, y dale ese archivo al agente de diseño.
4. Registra en `casos/` qué skill ayudó y cuál no.

## 2. Sitios de inspiración (sin verificar)

No pude abrir ninguno desde la sesión en la nube. La descripción viene de un post. **Verifica cada uno antes de confiar.**

| Sitio | Qué es (según el post) | Utilidad |
|---|---|---|
| scrolltide.co | +600 prompts y +200 componentes con código para webs 3D y de scroll | La más útil de este grupo. Revisar licencia y probar 3 o 4 antes de confiar |
| scrollshaders.com | 117 shaders animados | Para efectos puntuales. Pesan en móvil |
| footer.design | Galería de footers | Inspiración visual |
| cta.gallery | Galería de CTAs | Inspiración visual |
| styles.refero.design | Estilos de productos reales | Referencia para anclar el criterio visual |
| aitmpl.com | Probablemente plantillas de agentes, comandos y skills para Claude Code (no verificado) | Revisar cada skill antes de instalar |

Las galerías no mejoran al agente por estar enlazadas. Destila lo que te gusta en un archivo corto de criterios y copia solo los componentes que vayas a usar.
