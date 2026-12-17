# Teoría 3 de 8 · Conectar y preparar los datos

*CRISP-DM, fase 3.* Traer los datos desde su fuente y dejarlos listos sin alterar el original.

## Ideas clave

| Idea | Qué es | Una analogía |
|---|---|---|
| **Fuente y conexión** | Archivos, bases de datos o interfaces (API). Cada una se conecta distinto y tiene su propia seguridad. | Los distintos grifos de una misma casa. |
| **ETL** | Extraer, transformar y cargar. Las transformaciones quedan escritas como pasos que se pueden repetir. | Lavar y pelar las verduras antes de cocinar. |
| **No tocar el original** | Se transforma una copia; la fuente se conserva para poder auditar. | Se anota en la copia, no en el documento firmado. |
| **Tipo de dato** | Fecha, número o texto. Un identificador es texto aunque parezca número. | Etiquetar el frasco: sal y azúcar se parecen hasta que se prueban. |
| **Columna de control** | Una columna que marca si un registro cumple una regla, para poder contar y filtrar los casos. | El sello de «revisado». |
| **Credenciales** | Nunca van escritas dentro de las consultas ni de los archivos que se entregan. | La llave no se deja pegada a la puerta. |

## Dónde se ve en Aurora

Se cargan seis CSV, se limpia una copia del maestro y se crean columnas de control (V01 a V03).

Se construye en: V03. Siga el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html).

## Para leer más

- [Nota 1 · Del dato a la decisión](../lecturas/notas_conceptuales/01_del_dato_a_la_decision.md)

## Pregúntese

¿Por qué se limpia una copia del maestro y no el original?

??? success "Una respuesta posible (ábrala después de pensar la suya)"
    Porque el original es la evidencia: sin él no se puede explicar qué se cambió ni reproducir el resultado.

---

← [Entender los datos: gobierno y calidad](02_entender_datos.md) · [Modelar los datos](04_modelar.md) →
