let
    Fonte = Csv.Document(
        File.Contents(CsvPath),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    Cabecalhos = Table.PromoteHeaders(Fonte, [PromoteAllScalars=true]),
    Tipos = Table.TransformColumnTypes(
        Cabecalhos,
        {
            {"Game", type text},
            {"Year", Int64.Type},
            {"Genre", type text},
            {"Publisher", type text},
            {"North America", type number},
            {"Europe", type number},
            {"Japan", type number},
            {"Rest of World", type number},
            {"Global", type number}
        }
    ),
    PublisherTratado = Table.ReplaceValue(
        Tipos,
        null,
        "Não informado",
        Replacer.ReplaceValue,
        {"Publisher"}
    ),
    GameKey = Table.AddIndexColumn(PublisherTratado, "GameKey", 1, 1, Int64.Type)
in
    GameKey
