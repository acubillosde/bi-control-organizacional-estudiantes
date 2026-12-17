# Módulo 05 · U4 · De detectar a prevenir

<div class="metadatos" markdown="1">
<p markdown="1"><strong>⏱️ Tiempo</strong> 30 minutos de la guía de la base de datos más 20 de la conexión desde Power BI (sin nota)</p>
<p markdown="1"><strong>📍 Dónde</strong>Power BI y un cliente de PostgreSQL (opcional)</p>
<p markdown="1"><strong>🧰 Herramientas</strong>Power BI Desktop, el usuario de solo lectura de su equipo</p>
<p markdown="1"><strong>📅 Agenda</strong>Sábado 3, bloque B3 (13:00 a 13:20): demostración del docente sobre la base de datos de Aurora. Opcional y sin nota</p>
</div>

<div class="ruta" markdown="1">
![Ruta del módulo 05: de los datos a la decisión, con las etapas de este módulo resaltadas](../assets/ruta_05.svg)
</div>

Hasta aquí Aurora era un conjunto de CSV: usted **detectaba** los problemas después de que ocurrían. En este módulo opcional, los mismos datos viven en una base con llaves, restricciones, vistas y permisos, y algunos problemas **ya no pueden ocurrir**.

## Al terminar usted va a…

- Conectar Power BI a la base de datos de Aurora con el usuario de su equipo.
- Comparar el «antes» (`aurora_crudo`) con el «después» (`aurora`) y encontrar la bitácora de calidad.
- Explicar qué reglas impone la base y cuáles hallazgos del módulo 04 deja de permitir para pagos nuevos.

## Conceptos de este módulo

| Concepto | Qué es, en una frase | Una analogía | Para leer más |
|---|---|---|---|
| **Llave y restricción** | Una regla que la base hace cumplir al guardar: valor único, valor permitido, fila que debe existir. | El cerrojo de la puerta, no el cartel que dice «prohibido pasar». | [Aurora en una base de datos](../casos/aurora_base_de_datos.md) |
| **Vista** | Una consulta guardada con nombre, como «el pago del mes», que todos reutilizan. | La definición oficial publicada en la cartelera. | [Aurora en una base de datos](../casos/aurora_base_de_datos.md) |
| **Mínimo privilegio** | Cada usuario ve solo lo que necesita; los datos personales van aparte. | La llave del archivo solo la tiene quien trabaja allí. | [Conexión desde Power BI](../casos/aurora_conexion_power_bi.md) |
| **Prevenir frente a detectar** | Un control preventivo impide el error; uno detectivo lo encuentra después. | El cinturón que evita la lesión frente a la radiografía que la descubre. | [Aurora en una base de datos](../casos/aurora_base_de_datos.md) |

## Teoría de este módulo

Si quiere entender el porqué antes o después de construir:

- [Prevenir y decidir](../teoria/08_prevenir_decidir.md): Pasar de encontrar el problema a impedir que se repita, y de la cifra a la decisión.

## Antes de empezar

- [ ] Terminó el [módulo 04](04_pruebas_forenses.md).
- [ ] Tiene los datos de conexión de su equipo (los entrega el docente) y Power BI Desktop en Windows.

## Pasos

### Paso 1 · Conecte Power BI a la base de datos

Siga la guía [Conecte Power BI a la base de datos de Aurora](../casos/aurora_conexion_power_bi.md) con el usuario de su equipo: conéctese, elija las tablas del esquema `aurora`, compruebe que cargó bien y arme el modelo.

<div class="checkpoint" markdown="1">
✅ **Checkpoint 1.** En el Navegador de Power BI ve las tablas del esquema `aurora` y la prueba rápida de la guía (los pagos de marzo) da el valor que ella indica.
</div>

### Paso 2 · Compare el «antes» con el «después»

En [Aurora en una base de datos](../casos/aurora_base_de_datos.md) siga los apartados A a C: qué limpió el proceso de carga, «el pago del mes» con una sola definición y los hallazgos de control. **Prediga antes de cada consulta**, como en las verificaciones.

<div class="checkpoint" markdown="1">
✅ **Checkpoint 2.** Las cifras de la base coinciden con las de Power BI y las del cuaderno de Python: las tres herramientas dan lo mismo.
</div>

??? success "Resultado esperado del paso 2"
    Las cifras son las de las verificaciones del módulo 04 y del módulo 02, tomadas de la [guía](../casos/verificacion_aurora.md#valores-esperados):

    | Qué | Verificación |
    |---|---|
    | Ciudades antes, después y NIT distintos | V02 |
    | Las tres cifras de marzo y «el pago del mes» | V07 |
    | Pagos duplicados, mismo usuario, día no hábil y cercanos al límite | V03, V14, V15, V16 |

    Los valores exactos están en la tabla «Valores esperados» de cada una; la guía de la base de datos trae además la cifra de «el pago del mes» con definición única.

### Paso 3 · Pregúntese qué reglas impone la base

Siga el apartado D de la misma guía: ¿qué pasaría si alguien intenta registrar un pago que quien lo registra también aprueba? Los pagos antiguos que ya incumplen **no se borraron**: quedan a la vista como hallazgo.

<div class="checkpoint" markdown="1">
✅ **Checkpoint 3.** Puede explicar con sus palabras qué controles preventivos impone la base y por qué no basta con ellos para estar tranquilo.
</div>

## Si algo sale mal

| Síntoma | Causa probable y qué hacer |
|---|---|
| No logra conectarse | Revise los datos de conexión de su equipo y la sección «Problemas frecuentes» de la [guía de conexión](../casos/aurora_conexion_power_bi.md) |
| No ve el nombre de los empleados | Es intencional: su usuario es de solo lectura y esos campos son datos personales |
| Una cifra no coincide con Power BI | Compare la definición de cada una: una vista de la base puede usar la fecha de pago y no la de aprobación |

## Lo que aprendió

- Un control preventivo hace que el error deje de depender de que alguien se acuerde.
- Una definición escrita una sola vez en la base evita las tres cifras de marzo.
- La base no arregla un proceso mal diseñado: deja el histórico a la vista y protege lo nuevo.
- Cruzar cuentas de nómina identifica a una persona: se entrega a quien debe investigar y no a un tablero general.

## Lo que viene

En el [módulo 06](06_cierre.md) reúne lo aprendido y pasa a COAGUA, donde ya no hay respuestas esperando.

## Ahora hágalo usted en COAGUA

Este módulo no tiene tarea sobre COAGUA. Si su equipo recibe acceso a una base, aplique el mismo orden: conectar, comparar el antes con el después y preguntarse qué reglas impone.

- Qué cambia entre un CSV y una base: [Aurora en una base de datos](../casos/aurora_base_de_datos.md#4-qué-cambió-frente-a-los-csv).

!!! note "Sin respuestas"
    COAGUA es el caso de su equipo: aquí no hay cifras ni soluciones suyas. Lo que aprendió con Aurora es el método, y sus hallazgos no se trasladan a COAGUA.
