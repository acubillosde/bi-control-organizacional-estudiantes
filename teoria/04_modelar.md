# Teoría 4 de 8 · Modelar los datos

*CRISP-DM, fase 4.* Organizar las tablas para que una pregunta de negocio se responda con la menor ambigüedad posible.

## Ideas clave

| Idea | Qué es | Una analogía |
|---|---|---|
| **Transaccional y analítico** | Un sistema transaccional registra operaciones; uno analítico se organiza para responder preguntas. | La caja registradora frente al libro de ventas. |
| **Hechos y dimensiones** | El hecho es lo que se mide (un pago, una venta); la dimensión es por lo que se corta (tienda, proveedor, fecha). | La nota de la caja frente al cuaderno de clientes. |
| **Granularidad** | Qué representa exactamente una fila. Si no se define, las sumas engañan. | Una foto por tienda y por día, no por cliente. |
| **Modelo en estrella** | Un hecho al centro y dimensiones alrededor, con relaciones de uno a muchos. | Una rueda con el cubo en el centro. |
| **Claves y cardinalidad** | La clave identifica una fila; la cardinalidad dice cuántas filas se relacionan con cuántas. | El número de cédula frente al apellido. |
| **Relación inactiva** | Existe en el modelo pero solo se usa cuando una medida la pide. | Una puerta que solo se abre con llave. |

## Dónde se ve en Aurora

Se crea el calendario, se arma la estrella y se pide «ventas por cliente» para ver lo que el modelo no puede responder (V04 y V05).

Se construye en: V04, V05. Siga el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html).

## Para leer más

- [Nota 2 · Hechos, dimensiones y granularidad](../lecturas/notas_conceptuales/02_hechos_dimensiones_granularidad.md)
- [Nota 4 · Tipos de modelos](../lecturas/notas_conceptuales/04_tipos_de_modelos.md)
- [Nota 5 · Claves y relaciones](../lecturas/notas_conceptuales/05_claves_cardinalidad_relaciones.md)

## Pregúntese

¿Qué pasa si no se define la granularidad de una tabla de hechos?

??? success "Una respuesta posible (ábrala después de pensar la suya)"
    Los totales se duplican o se pierden sin que nadie lo note, porque cada persona asume que la fila significa algo distinto.

---

← [Conectar y preparar los datos](03_conectar_preparar.md) · [Medir: la capa semántica](05_medir_capa_semantica.md) →
