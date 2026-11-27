# Glosario y fuentes

| Término | Definición breve | Lectura |
| --- | --- | --- |
| Almacén de datos | Repositorio integrado y con historia de toda la organización | 1 |
| Cardinalidad | Cuántas filas de una tabla corresponden a una fila de otra (1:1, 1:\*, \*:\*) | 5 |
| Clave primaria / foránea | Columna que identifica cada fila sin repetirse / la misma columna en otra tabla, donde se repite | 5 |
| Columna calculada | Columna DAX evaluada fila por fila y guardada en el modelo | 6 |
| Constelación | Modelo con varias tablas de hechos que comparten dimensiones | 4 |
| Contexto de filtro | Conjunto de filas que dejan pasar los filtros activos cuando se evalúa una medida | 6 |
| Contexto de fila | La fila que se está evaluando en una columna calculada o un iterador | 6 |
| Copo de nieve | Modelo con dimensiones divididas en cadena | 4 |
| Data mart | Subconjunto del almacén para un área o proceso | 1 |
| DAX | Lenguaje de fórmulas de Power BI | 6 |
| Dimensión | Tabla que describe el contexto de los hechos; se usa para filtrar y agrupar | 2 |
| Dimensión de rol | Dimensión que se relaciona con un hecho por dos columnas distintas (fecha de pago y de aprobación) | 5 |
| ETL | Extraer, transformar y cargar datos; en Power BI, Power Query | 1 |
| Estrella | Modelo con una tabla de hechos en el centro y dimensiones conectadas directamente | 4 |
| Granularidad | Lo que representa una fila de una tabla de hechos | 2 |
| Hecho | Tabla que registra eventos medibles | 2 |
| MAD | Desviación absoluta media frente a la distribución de Benford | 7 |
| Medida | Cálculo DAX que resume filas según el contexto de filtro | 6 |
| OLTP / OLAP | Sistemas que registran operaciones / sistemas que las analizan | 1 |
| Relación inactiva | Relación que solo se usa en una medida con `USERELATIONSHIP` | 5 |

**Fuentes**

- Microsoft Learn. [Understand star schema and the importance for Power BI](https://learn.microsoft.com/power-bi/guidance/star-schema). Base de las lecturas 2, 4 y 5.
- Microsoft Learn. [Describe Power BI model fundamentals](https://learn.microsoft.com/en-us/training/modules/choose-power-bi-model-framework/2-describe-power-bi-model-fundamentals).
- Nigrini, M. J. (2012). *Benford's Law: Applications for Forensic Accounting, Auditing, and Fraud Detection*. Wiley. Rangos de MAD citados en [Benford's Law: Textbook Exercises and Multiple-choice Testbanks](https://arxiv.org/pdf/1311.4787) y en la documentación del paquete [benford.analysis](https://search.r-project.org/CRAN/refmans/benford.analysis/html/MAD.conformity.html).
- Kimball, R. y Ross, M. (2013). *The Data Warehouse Toolkit* (3.ª ed.). Wiley. Referencia del modelado dimensional.
- Chapman, P. et al. (2000). *CRISP-DM 1.0: Step-by-step data mining guide*. SPSS. Referencia de la lectura 3.
- Cifras de Aurora calculadas sobre `datos/demo_aurora/` del repositorio del curso; las de MAD provienen de la lámina de Benford del deck de Aurora.
