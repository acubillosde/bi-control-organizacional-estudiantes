# Teoría 8 de 8 · Prevenir y decidir

*CRISP-DM, fase 6 (despliegue).* Pasar de encontrar el problema a impedir que se repita, y de la cifra a la decisión.

## Ideas clave

| Idea | Qué es | Una analogía |
|---|---|---|
| **Control preventivo, detectivo y correctivo** | Impide el error, lo descubre o lo repara. | El cinturón, la radiografía y la fisioterapia. |
| **Restricciones en la base de datos** | Llaves, valores permitidos y relaciones obligatorias que la base hace cumplir al guardar. | El cerrojo de la puerta, no el cartel que dice «prohibido». |
| **Vistas** | Una consulta guardada con nombre, como «el pago del mes», que todos reutilizan. | La definición oficial publicada en la cartelera. |
| **Mínimo privilegio** | Cada usuario ve solo lo que necesita; los datos personales van aparte. | La llave del archivo la tiene solo quien trabaja allí. |
| **Monitoreo continuo** | Las alertas se miran con regularidad y alguien responde por ellas. | El chequeo anual frente al monitor de signos vitales. |
| **Recomendación** | Una acción concreta, con responsable y fecha, apoyada en evidencia. | No «mejorar controles» sino «exigir segundo aprobador sobre un valor». |

## Dónde se ve en Aurora

La misma Aurora en una base con reglas y permisos impide parte de lo que se detectó (módulo 05), y el módulo 06 convierte lo aprendido en un plan.

Se construye en: módulos 05 y 06. Siga el [mapa de Aurora](../recursos/mapa_aurora_interactivo.html).

## Para leer más

- [Aurora en una base de datos](../casos/aurora_base_de_datos.md)

## Pregúntese

¿Basta con tener una base de datos con restricciones para estar tranquilo?

??? success "Una respuesta posible (ábrala después de pensar la suya)"
    No. Protege lo nuevo, pero el histórico sigue ahí y un proceso mal diseñado puede cumplir las reglas y seguir siendo riesgoso.

---

← [Detectar: analítica forense y control interno](07_detectar.md)
