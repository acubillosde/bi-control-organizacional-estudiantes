# S1 · Lectura 1: del dato a la decisión (20 min)

Inteligencia de negocios (BI) es el conjunto de procesos, datos y herramientas que convierte registros de operaciones en información confiable para decidir. Para el control organizacional, su valor está en que la misma cifra sea verificable por quien decide, quien registra y quien audita.

## La escalera dato, información, conocimiento, decisión

| Nivel | Qué es | En Aurora |
| --- | --- | --- |
| Dato | Un hecho registrado, sin contexto | Una fila de `pagos.csv`: fecha, valor, usuario que aprueba |
| Información | Datos organizados con contexto | Total pagado por tienda en marzo |
| Conocimiento | Información interpretada con experiencia | "Las tres cifras de marzo no coinciden porque cada área define distinto qué es un pago del mes" |
| Decisión | Una acción con responsable y plazo | "Contabilidad define la regla única de 'pago del mes' antes del cierre de abril" |

La escalera también muestra dónde se pierde el control: en Aurora, tres áreas convirtieron los mismos datos en tres cifras distintas de "pagos de marzo" ($958 M, $957 M y $910 M) porque cada una usó una regla diferente para pasar de dato a información.

## Sistemas que registran y sistemas que responden

Las organizaciones tienen dos tipos de sistemas de datos con propósitos opuestos:

|  | Transaccional (OLTP) | Analítico (OLAP) |
| --- | --- | --- |
| Propósito | Registrar cada operación rápido y sin error | Responder preguntas sobre muchas operaciones |
| Ejemplo | El sistema de compras donde se registra un pago | El modelo de Power BI con todos los pagos de 2025 |
| Usuarios | Cajeros, auxiliares, tesorería | Gerencia, contraloría, auditoría |
| Historia | Guarda el estado actual | Guarda la historia completa |
| Operación típica | Insertar o actualizar una fila | Sumar, contar, comparar millones de filas |

Por eso no se audita directamente sobre el sistema transaccional: las consultas pesadas lo hacen lento, las cifras cambian mientras se consultan y existe el riesgo de modificar datos de producción. Los ERP (SAP, Siigo, Oracle) son sistemas transaccionales.

## Los componentes de una solución de BI

1. **Fuentes**: sistemas transaccionales, hojas de cálculo, archivos externos. En Aurora, seis archivos CSV.
2. **ETL** (extraer, transformar, cargar): copia los datos, los limpia y aplica reglas. En Power BI se hace con Power Query. Aquí nacen las columnas de control, como `mismo_usuario`.
3. **Almacén de datos** (data warehouse): repositorio integrado de toda la organización, con historia. Lo administra TI.
4. **Data mart**: subconjunto del almacén para un área o proceso (pagos, cartera).
5. **Modelo analítico**: tablas de hechos y dimensiones con sus relaciones (lectura 2).
6. **Informes y tableros**: el informe responde "¿qué pasó?" con detalle; el tablero monitorea "¿estamos bien? ¿dónde mirar?".

En organizaciones pequeñas, el almacén y el data mart pueden no existir: Power Query y el modelo de Power BI cumplen esa función. Eso no elimina el control; lo traslada a quién mantiene las transformaciones.

## Autoevaluación

1. ¿En qué escalón se separaron las tres cifras de marzo de Aurora?
2. ¿Por qué un auditor no debería lanzar consultas sobre el ERP en horario laboral?
3. ¿Qué componente de BI existe en su organización y cuál falta?
