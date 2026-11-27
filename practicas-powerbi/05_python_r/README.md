# Práctica 05 · Modelos de Python y R consumidos desde Power BI

**Unidad:** U4 · **RA:** RA3 · **Se usa en:** L3 (S3), profundización C

Hay tres formas de llevar un modelo de aprendizaje automático (ML) a Power BI. El curso usa las dos primeras.

| Opción | Cómo | Cuándo usarla |
|---|---|---|
| A. Precalcular fuera de Power BI | Cargar los CSV que se reciben con el T4 (`datos/resultados/`) o generados con los scripts, una vez publicados | Recomendada. Es reproducible y no depende de la configuración de Python en Power BI |
| B. Script en Power Query | *Transformar → Ejecutar script de Python/R* sobre una consulta | Para demostrar la integración. Requiere Python o R instalado y configurado |
| C. Visual de Python/R | Visual que ejecuta código con los campos seleccionados | Solo para gráficos especializados. No sirve para alimentar medidas |

**Cuándo se publican los scripts.** `scripts/deteccion_anomalias.py` y `scripts/modelo_credito.py`, al cerrar el T4; `isolation_forest_powerquery.py` y `regresion_logistica_powerquery.R`, después del S3. Se entregan por el aula virtual o un *release* del repositorio.

## Opción A (todos)
```bash
pip install -r scripts/requirements.txt
python scripts/deteccion_anomalias.py      # genera alertas_pagos.csv, puntaje_pagos.csv, benford_resumen.csv
python scripts/modelo_credito.py           # genera creditos_puntaje.csv
```
Los CSV se reciben con el enunciado del [T4](../../unidad-4/actividades.md#t4), sin necesidad de ejecutar nada. Luego, en Power Query, cargue las tablas de alertas y puntajes (ver `01_power_query/consultas.m`) y haga una consulta análoga para `creditos_puntaje.csv`; relaciónelas en su modelo.

## Opción B · Python (profundización C)
1. *Archivo → Opciones y configuración → Opciones → Scripts de Python*: seleccione su instalación de Python, que debe tener pandas y scikit-learn.
2. Duplique la consulta `fPagos` y llámela `fPagosIF`.
3. *Transformar → Ejecutar script de Python* y pegue `isolation_forest_powerquery.py`.
4. En la tabla resultante, expanda `resultado`.
5. Relacione `fPagosIF[id_pago]` con `fPagos[id_pago]` (1:1).

## Opción B · R (alternativa)
Igual que la anterior, sobre la tabla de créditos y con `regresion_logistica_powerquery.R`. Solo requiere R base.

## Limitaciones que debe conocer el estudiante
- Los scripts de Python y R en Power Query se ejecutan **en el equipo local**. Para actualizar en Power BI Service se requiere una puerta de enlace personal (*gateway*), y sus condiciones dependen de la licencia (**pendiente de verificación** con la documentación vigente de Microsoft).
- Power BI aplica límites de tiempo y de tamaño a la ejecución de scripts. Por eso la opción A es la recomendada para datasets grandes.
- **Mac:** las opciones B y C solo funcionan dentro de Power BI Desktop (Windows o máquina virtual). La opción A funciona en cualquier sistema.

## Profundización C · Enunciado
Ver [`unidad-4/actividades.md#pc`](../../unidad-4/actividades.md#pc).
