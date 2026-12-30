# Marcador de la ordenación del repositorio

Este archivo apaga el gatillo de SETTINGS §1.2.2 punto 4bis: la ordenación del repositorio (SETTINGS §4.7) ya se ejecutó en este proyecto. El mantenimiento posterior lo hace el cierre de sesión.

- **Fecha:** 2026-09-25 (sesión 33, encargo s33o, T5).
- **Rama:** `ordenacion/20260925`.
- **PR:** [#4](https://github.com/tomgc/slep_idps/pull/4), con base `main`. El merge lo decide el titular.
- **Propuesta ejecutada:** `50_documentacion/andamios/20260924_propuesta_ordenacion_repositorio.md` (s33m T3), con la lectura literal (L) del grep de referencias vivas de SETTINGS §4.7.2.

## Archivos movidos por bloque

| Bloque | Movidos | Nota |
|---|---:|---|
| 1. Traspasos | 0 | Ya había un solo traspaso en `traspasos/`. |
| 2. Obsoletos y duplicados | 0 | O-1 y O-2 cancelados por la lectura (L); O-3 y O-4 eran de grado bajo (dudas). |
| 3. Nomenclatura | 0 | N-1 a N-4 cancelados por la lectura (L); N-5 a N-7 no proceden. |
| 4. Escáner | 0 | Sin movimientos; cambio del script (abajo). |

## Cambio del escáner (bloque 4)

`00_escanear_proyecto.R` excluye además `node_modules`, `packrat`, `venv` (E-1) y `.quarto` (E-2), por POLITICA §7.2. Ninguna de esas carpetas existe: la foto da 32 carpetas y 350 archivos antes y después del cambio. `.claude/` y `.DS_Store` no se excluyen (ni POLITICA §7.2 ni SETTINGS §4.7.2 los nombran). `activa/encargos/` queda como está.

## Bloque 5, desvíos de estructura (sesión 37, 2026-12-30)

El censo del kit daba 14 desvíos, 5 de ellos estructurales. Se resolvieron así:

| Desvío | Qué se hizo |
|---|---|
| `00_build.R`, `docs/`, `50_documentacion/decisiones/50_equivalencia_firma.txt` | Se quedan, con su fila en `50_excepciones_estructura.md`. |
| `activa/prototipos/idps_radar_prototipo.jsx` | Pasó a `andamios/diseno/radar/`: sigue conservado como referencia de diseño (decisión B del traspaso v02), junto a los demás diseños. Ningún código lo usa. |
| `traspasos/.gitkeep` | Retirado: la carpeta ya tiene archivos. |
| Cinco nombres heredados (React, logos y tipografía) | Se quedan, con su fila en `50_excepciones_estructura.md`. |

Quedan cuatro desvíos menores: documentos de `activa/` sin el prefijo `50_`. No se renombran: el paso 36 cita el contrato por su nombre, y los otros tres se citan en documentos ya cerrados.

**Nombres de insumos.** Seis planillas estaban versionadas con mayúscula (`idps2M2024_*`, `idps6B2024_*`) y el paso 34 solo acepta minúsculas: en un clon limpio, el pipeline se detenía. Se renombraron, sin cambiar su contenido. Con eso corren los pasos 32 a 36, y los datos del motor salen idénticos. En `idps_largo.parquet` cambian 4.017 puntajes de 2017 a 2019, en 1,1 × 10⁻¹³ como máximo: es ruido numérico, y se conserva el archivo ya versionado.

**El bloque 6 sigue pendiente.** Solo se resolvió una línea: la de `20261126_directorio_slep_total_comuna.xlsx` en el bloque local del `.gitignore`. El inventario de versionado del kit todavía marca archivos versionados que una regla ignora (los insumos y los intermedios), el motor de `40_salidas/` y las reglas heredadas por revisar. Va en un encargo propio, igual que el fin de línea (`.gitattributes`).
