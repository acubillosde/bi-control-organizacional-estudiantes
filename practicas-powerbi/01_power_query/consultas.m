// =====================================================================================
// Práctica 01 · Power Query (M) · COAGUA (entidad ficticia, datos sintéticos)
// Punto de partida: la función de lectura y el calendario. Las demás consultas las escribe su equipo.
// Cómo usar: en Power BI Desktop > Transformar datos > Nueva consulta > Consulta en blanco >
//            Editor avanzado. Pegue CADA bloque en una consulta con el nombre indicado.
// Requisito: parámetro de texto RutaDatos = ruta de la carpeta datos\ terminada en "\"
//            Ej.: "C:\Cursos\bi-control-organizacional\datos\"
// La solución de referencia se publica después de la entrega del Avance 1.
// =====================================================================================


// ---- Consulta: fnLeerCsv  (función auxiliar) ----------------------------------------
(rutaRelativa as text) as table =>
let
    Origen = Csv.Document(
        File.Contents(RutaDatos & rutaRelativa),
        [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
    ),
    Encabezados = Table.PromoteHeaders(Origen, [PromoteAllScalars = true])
in
    Encabezados


// ---- Consulta: dFestivos ------------------------------------------------------------
let
    Origen = fnLeerCsv("integrador\festivos.csv"),
    Tipos = Table.TransformColumnTypes(Origen, {{"fecha", type date}, {"festivo", type text}})
in
    Tipos


// ---- Consulta: dCalendario ----------------------------------------------------------
// Cubre 2022-2026: la cartera tiene desembolsos desde 2022 y algunos pagos de diciembre se ejecutan en enero de 2026.
let
    Inicio = #date(2022, 1, 1),
    Fin = #date(2026, 12, 31),
    Fechas = List.Dates(Inicio, Duration.Days(Fin - Inicio) + 1, #duration(1, 0, 0, 0)),
    Tabla = Table.FromList(Fechas, Splitter.SplitByNothing(), {"fecha"}),
    Tipo = Table.TransformColumnTypes(Tabla, {{"fecha", type date}}),
    Anio = Table.AddColumn(Tipo, "anio", each Date.Year([fecha]), Int64.Type),
    Mes = Table.AddColumn(Anio, "mes", each Date.Month([fecha]), Int64.Type),
    NombreMes = Table.AddColumn(Mes, "nombre_mes",
        each Date.ToText([fecha], [Format = "MMM", Culture = "es-CO"]), type text),
    AnioMes = Table.AddColumn(NombreMes, "anio_mes", each Date.ToText([fecha], [Format = "yyyy-MM"]), type text),
    DiaSemana = Table.AddColumn(AnioMes, "dia_semana", each Date.DayOfWeek([fecha], Day.Monday) + 1, Int64.Type),
    Festivo = Table.AddColumn(DiaSemana, "es_festivo", each List.Contains(dFestivos[fecha], [fecha]), type logical),
    Habil = Table.AddColumn(Festivo, "es_habil", each [dia_semana] <= 5 and not [es_festivo], type logical)
in
    Habil


// ---- Sus consultas -------------------------------------------------------------------
// Una por cada archivo de datos\integrador\ que su modelo necesite. dFestivos muestra el patrón:
// leer con fnLeerCsv y asignar el tipo de cada columna (use la referencia cultural "en-US"
// para leer números con punto decimal). Las columnas de control que debe derivar están en la guía.
