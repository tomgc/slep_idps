# Evaluación: avances_y_alertas

(fuente: 50_documentacion/encargos/202612/20261218_avances_y_alertas/50_log.md leído completo, 593 líneas; coincide con la última línea del reporte)

Meta cumplida: T1 y T2 completadas, FASE R «APROBADO CON ADVERTENCIAS» (0/0/2), 8 de 8 invariantes en PASA, sin push. Las dos advertencias no tocan lo medido: la tinta de la leyenda (dato, dentro de la tolerancia) y una edición del log en la tanda de un `medir.R`. EP-01 nació en el encargo: no fijaba el orden en que `50_f0_repo.sh` imprime sus claves, y el ejecutor tuvo que buscarlo; el encargo siguiente (`20261218_porcentaje_sin_espacio`) lo fijó y su H0 pasó sin lectura extra. DP-02 se adoptó en ese mismo encargo (pre-registro de FASE -1 en una edición) sin incidente; DP-01 se mantuvo con su razón.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| EP-01 | corrige | encargo | ambiguedad_interpretada | simulacion | otro | checklist | El encargo pedía el esperado de H0 «en el orden en que el .sh imprime» sin decir ese orden, y el anexo no se abre; el revisor de simulación busca justamente órdenes de claves desconocidos. |
| DE-01 | confirma | encargo | premisa_refutada | no_detectable | otro | ninguna | El rasterizado de Windows dio 15 px frente a 16 en el contenedor, dentro de la tolerancia que el encargo declaró como dato. |
| DP-01 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | La hora en su propia llamada costó 9 llamadas; queda para la próxima revisión del protocolo. |
| DP-02 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | El pre-registro en una sola edición funcionó en el encargo siguiente; conviene llevarlo al protocolo. |
