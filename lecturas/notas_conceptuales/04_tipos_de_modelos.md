# S2 · Lectura 4: tipos de modelos de datos (20 min)

Un modelo de datos describe qué tablas existen, qué contienen y cómo se conectan. Hay modelos para registrar operaciones y modelos para analizarlas; en BI se usa casi siempre el modelo dimensional, y dentro de él la estrella.

## Tres niveles de un mismo modelo

| Nivel | Qué describe | Quién lo usa | En Aurora |
| --- | --- | --- | --- |
| Conceptual | Las entidades del negocio y cómo se relacionan, sin detalle técnico | Negocio, control, auditoría | "Un proveedor recibe muchos pagos; cada pago lo aprueba un empleado" |
| Lógico | Tablas, columnas, claves y cardinalidades | Analistas de datos | `fPagos` con `id_proveedor` como clave foránea hacia `dProveedores` |
| Físico | Cómo se implementa en una herramienta concreta | TI, desarrolladores | Las tablas cargadas en Power BI con sus tipos de dato |

Para un profesional de control, el nivel conceptual es el que debe saber leer y validar: es donde se ve si el modelo refleja las reglas del negocio.

## Dos enfoques: relacional y dimensional

- **Relacional normalizado.** Divide los datos en muchas tablas pequeñas para que cada dato se guarde una sola vez (normalización). Evita inconsistencias al registrar, pero obliga a unir muchas tablas para responder una pregunta. Es el modelo de los ERP y sistemas transaccionales.
- **Dimensional.** Organiza los datos alrededor de los eventos que se miden (hechos) y su contexto (dimensiones). Acepta algo de repetición a cambio de consultas simples y rápidas. Es el modelo de BI, propuesto por Ralph Kimball.

## Cuatro formas de organizar un modelo analítico

```mermaid
flowchart TB
    subgraph plana["Tabla plana"]
        A["fPagos + proveedor + empleado + tienda"]
    end
    subgraph estrella["Estrella"]
        B1["dProveedores"] --- BF["fPagos"]
        B2["dEmpleados"] --- BF
        BF --- B3["dTiendas"]
        BF --- B4["dCalendario"]
    end
    subgraph copo["Copo de nieve"]
        CF["fPagos"] --- CT["dTiendas"]
        CT --- CC["dCiudades<br/>(hipotética)"]
    end
    subgraph constelacion["Constelación"]
        KP["fPagos"] --- KT["dTiendas"]
        KP --- KC["dCalendario"]
        KT --- KV["fVentas"]
        KC --- KV
    end
    plana ~~~ estrella
    copo ~~~ constelacion
    classDef hecho fill:#1f5f99,stroke:#123a5e,color:#ffffff
    classDef dim fill:#ffffff,stroke:#4a5568,color:#1a202c
    class A,BF,CF,KP,KV hecho
    class B1,B2,B3,B4,CT,CC,KT,KC dim
```

En azul, las tablas de hechos; en blanco, las dimensiones.

| Forma | Cómo es | Ventaja | Riesgo | Cuándo usarla |
| --- | --- | --- | --- | --- |
| Tabla plana | Todo en una sola tabla: el pago con los datos del proveedor y del empleado | Simple de entender | Repite datos; un error en el maestro se multiplica; totales inflados si hay duplicados | Exploraciones rápidas, nunca para un tablero de control |
| Estrella | Una tabla de hechos en el centro y dimensiones conectadas directamente a ella | Filtros predecibles, cifras que concilian, buen rendimiento en Power BI | Requiere diseñar antes de construir | La opción por defecto en Power BI |
| Copo de nieve | Como la estrella, pero las dimensiones se dividen en cadena (Proveedor → Ciudad → Departamento) | Menos repetición | Más relaciones, filtros difíciles de seguir | Se aplana en Power Query y se convierte en estrella |
| Constelación | Varias tablas de hechos que comparten dimensiones | Compara procesos distintos (ventas y pagos) | Tentación de relacionar los hechos entre sí | Cuando hay más de un proceso a analizar |

El modelo de Aurora es, en rigor, una constelación: dos estrellas (pagos y ventas diarias) que comparten las dimensiones Tienda y Calendario. En la práctica se le sigue llamando "modelo estrella" porque cada hecho se conecta a sus dimensiones en forma de estrella.

## Por qué importa para el control

El tipo de modelo determina si las cifras concilian con la fuente. En una tabla plana, un proveedor repetido en el maestro duplica todos sus pagos sin que nadie lo note; en una estrella, Power BI rechaza la relación 1 a muchos si la clave del proveedor se repite, y el error aparece antes de llegar al tablero.

## Autoevaluación

1. ¿En qué nivel del modelo (conceptual, lógico o físico) se valida la regla "quien registra no aprueba"?
2. ¿Por qué el ERP usa un modelo normalizado y Power BI uno dimensional?
3. Si Aurora tuviera una tabla `ciudades` conectada a `tiendas`, ¿qué forma tendría el modelo y qué haría usted en Power Query?
