# S1 · Lectura 3: CRISP-DM en seis fases (20 min)

CRISP-DM (Cross-Industry Standard Process for Data Mining) es la metodología más usada para organizar un proyecto analítico. Su idea central: el trabajo empieza y termina en el negocio, no en los datos, y las fases se repiten cuando lo que se aprende obliga a volver atrás.

```mermaid
flowchart LR
    N["1 · Comprensión del negocio"] <--> D["2 · Comprensión de los datos"]
    D --> P["3 · Preparación de los datos"]
    P <--> M["4 · Modelado"]
    M --> E["5 · Evaluación"]
    E --> I["6 · Despliegue"]
    E -. "nueva pregunta" .-> N
```

Las flechas dobles marcan los retornos más frecuentes; la punteada indica que una evaluación puede abrir una nueva pregunta de negocio.

| Fase | Pregunta que responde | Entregable | En Aurora: "detectar pagos irregulares" |
| --- | --- | --- | --- |
| 1 · Comprensión del negocio | ¿Qué decisión se va a tomar y qué es un éxito? | Objetivo, criterio de éxito, definición de "anomalía" | La junta quiere saber qué pagos revisar; anomalía = pago que incumple una política escrita |
| 2 · Comprensión de los datos | ¿Qué datos hay y qué tan confiables son? | Inventario y perfil de calidad | Seis CSV; el maestro de proveedores tiene NIT con formatos distintos |
| 3 · Preparación de los datos | ¿Qué hay que limpiar, unir o derivar? | Datos listos y reglas documentadas | NIT normalizado; columnas `mismo_usuario` y `aprobacion_dia_no_habil` |
| 4 · Modelado | ¿Qué técnica responde la pregunta? | Reglas, pruebas estadísticas o modelos | Reglas de negocio, duplicados, Benford por usuario |
| 5 · Evaluación | ¿El resultado responde la pregunta del negocio? | Hallazgos con evidencia y falsos positivos | Cada alerta tiene su explicación posible y el soporte que se pide |
| 6 · Despliegue | ¿Cómo se usa en el día a día? | Tablero, responsables, frecuencia | Tablero mensual para la junta con indicadores y umbrales |

## Tres ideas que se suelen olvidar

1. **La fase 1 es la más importante y la más corta en la práctica.** Sin una definición escrita de "anomalía", el equipo encuentra cosas raras pero no puede decir si son irregulares.
2. **El ciclo no es lineal.** En la fase 3 de Aurora se descubrió que el NIT venía con formatos distintos; eso obligó a volver a la fase 2 para revisar el maestro completo.
3. **La evaluación es de negocio, no técnica.** Una prueba que marca 300 pagos como sospechosos puede ser estadísticamente correcta e inútil para un auditor con dos días de trabajo.

## Autoevaluación

1. ¿En qué fase se define qué es una anomalía y por qué debe hacerse antes de mirar los datos?
2. Dé un ejemplo de retorno de la fase 4 a la fase 3.
3. ¿Qué entregable de la fase 6 necesita un responsable con nombre propio?
