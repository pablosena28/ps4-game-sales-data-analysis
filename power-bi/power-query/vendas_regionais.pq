let
    Base = Jogos,
    Selecionadas = Table.SelectColumns(
        Base,
        {"GameKey","North America","Europe","Japan","Rest of World"}
    ),
    Longa = Table.UnpivotOtherColumns(
        Selecionadas,
        {"GameKey"},
        "Region",
        "Sales"
    ),
    Tipos = Table.TransformColumnTypes(Longa, {{"Sales", type number}})
in
    Tipos
