---
slug: slep_idps
nombre_real: Motor de comparación interactivo de los Indicadores de Desarrollo Personal y Social (IDPS)
categoria: activo
semaforo: activo
sesion_actual: v36
ultima_actividad: 2026-12-30
maneja_sensibles: false
tipo_pendiente: deuda_tecnica
sesion_abierta: false
maquina: estacion_windows
commit_cierre: c138bc3
traspaso_vigente: traspaso_cierre_v36.md
cierre_incompleto: no
insumos_verificados: 2026-12-30
ventana_insumos: ./20_insumos
marco_estrategico: ENEP-1.4.4, ENEP-1.b, PEL-1.2
---
## En que vamos
La sesión 37 sacó de cuatro SLEP a las cinco comunas que postergaron su traspaso, con la misma regla y el mismo archivo que los otros dos productos SIMCE, y el sitio quedó publicado. Ninguna cifra de un establecimiento cambió. El pipeline corre desde una copia limpia, salvo el paso 31, que necesita un directorio con RUT que no está en el repositorio.
## Proximo paso
Leer el directorio de establecimientos desde el espacio común de bases, en reemplazo del paso 31, para que el pipeline completo corra en cualquier máquina del equipo.
## Bloqueantes
- ninguno
