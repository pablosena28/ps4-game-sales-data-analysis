# Medidas DAX

```DAX
Vendas Globais =
SUM ( FatoVendasGlobais[Global] )

Jogos =
DISTINCTCOUNT ( DimJogo[GameKey] )

Gêneros =
DISTINCTCOUNT ( DimGenero[Genre] )

Publishers =
DISTINCTCOUNT ( DimPublisher[Publisher] )

Venda Média por Jogo =
DIVIDE ( [Vendas Globais], [Jogos] )

Vendas Regionais =
SUM ( FatoVendasRegionais[Sales] )

Participação Regional % =
DIVIDE (
    [Vendas Regionais],
    CALCULATE ( [Vendas Regionais], ALL ( DimRegiao ) )
)

Vendas Ano Anterior =
CALCULATE ( [Vendas Globais], DATEADD ( DimAno[Date], -1, YEAR ) )

Variação YoY % =
DIVIDE ( [Vendas Globais] - [Vendas Ano Anterior], [Vendas Ano Anterior] )

Jogos com Venda Zero =
CALCULATE (
    COUNTROWS ( FatoVendasGlobais ),
    FatoVendasGlobais[Global] = 0
)

% Jogos com Venda Zero =
DIVIDE ( [Jogos com Venda Zero], COUNTROWS ( FatoVendasGlobais ) )
```

A unidade monetária/comercial da base não é formalmente documentada; mantenha o rótulo **unidade do dataset** nos visuais.
