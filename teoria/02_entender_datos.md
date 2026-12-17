# Teoría 2 de 8 · Entender los datos: gobierno y calidad

*CRISP-DM, fase 2.* Conocer de dónde vienen los datos, quién responde por ellos y qué tan confiables son antes de usarlos.

## Ideas clave

| Idea | Qué es | Una analogía |
|---|---|---|
| **Perfilado** | Revisar tablas y columnas con el conjunto completo: filas, vacíos, repetidos, rangos. | El chequeo médico antes de recetar. |
| **Gobierno de datos** | Quién decide, quién custodia y quién vigila cada dato, con políticas y un diccionario. | El reglamento de una biblioteca: quién presta, quién guarda, quién reclama. |
| **Roles** | Dueño del dato (decide su uso), custodio (lo guarda, normalmente TI) y responsable de calidad (lo vigila). | Propietario, vigilante y administrador del edificio. |
| **Dimensiones de calidad** | Completitud, unicidad, validez, consistencia, oportunidad y exactitud. | Seis exámenes que un dato debe aprobar. |
| **Error de calidad o falla de control** | Un NIT repetido puede ser un descuido de digitación o una señal; la calidad lo detecta, el control lo interpreta. | Una firma corrida: ¿torpeza o falsificación? |

## Dónde se ve en Aurora

En el maestro de proveedores de Aurora hay ciudades mal escritas y NIT repetidos (V02 y V08). Nadie lo corrigió en el origen: por eso el gobierno importa.

Se construye en: V01, V02, V08. Siga el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html).

## Para leer más

- [Nota 1 · Del dato a la decisión](../lecturas/notas_conceptuales/01_del_dato_a_la_decision.md)
- [Glosario](../lecturas/notas_conceptuales/glosario.md)

## Pregúntese

¿Es lo mismo un error de calidad que una falla de control?

??? success "Una respuesta posible (ábrala después de pensar la suya)"
    No. El error de calidad es un dato mal registrado; la falla de control es que el proceso permitió o no detectó algo. Un mismo hallazgo puede ser ambos.

---

← [Entender el problema](01_entender_problema.md) · [Conectar y preparar los datos](03_conectar_preparar.md) →
