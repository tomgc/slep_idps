# Excepciones de estructura de slep_idps

> Las lee `95_censar_estructura.R` del kit (perfil `proyecto`). Una fila exceptúa
> los desvíos de su regla en esa ruta (exacta, o prefijo terminado en `/`);
> el motivo es obligatorio. Una fila que ya no calza con ningún desvío sale en
> el censo como `excepcion_sin_uso`, y se retira (SETTINGS §4.7.2, bloque 5).

| ruta | regla | motivo |
|---|---|---|
| `00_build.R` | raiz | orquestador del proyecto; POLITICA §2 admite varios `00_*` en la raíz, pero la lista del perfil `proyecto` del censo solo nombra `00_run_all.R` y `00_escanear_proyecto.R` (sesión 37, 2026-12-30) |
| `docs/` | raiz | carpeta de publicación: GitHub Pages sirve el sitio desde la rama `main`, carpeta `/docs` |
| `50_documentacion/decisiones/50_equivalencia_firma.txt` | doc50 | tabla de equivalencia de commits del 2026-12-27; el kit la dejó en la misma ruta en los repositorios cuyo historial cambió |
| `10_utils/react-dom.production.min.js` | nomenclatura | nombre que impone la distribución de React; lo lee el paso 35 por ese nombre |
| `50_documentacion/suite/assets/` | nomenclatura | logos con el nombre heredado del paquete de diseño (POLITICA §2, archivos heredados) |
| `50_documentacion/suite/fonts/` | nomenclatura | tipografía con el nombre heredado del paquete de diseño (POLITICA §2, archivos heredados) |
