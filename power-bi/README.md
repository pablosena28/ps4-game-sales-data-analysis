# Power BI — PS4 Game Sales

Camada de Business Intelligence do projeto de vendas de jogos para PlayStation 4.

A fonte é `data/raw/ps4_games_sales.csv`, com 1.034 registros.

## Páginas

1. **Visão de Mercado** — vendas globais, jogos, gêneros, publishers e evolução anual.
2. **Produtos** — ranking de jogos, concentração de vendas e distribuição.
3. **Gêneros e Publishers** — participação, volume e média por título.
4. **Regiões** — América do Norte, Europa, Japão e restante do mundo.
5. **Qualidade dos Dados** — missing de ano/publisher e vendas iguais a zero.

## Diferencial de BI

A consulta Power Query `vendas_regionais.pq` transforma as colunas regionais em formato longo, criando uma fato adequada para análises por região sem duplicar regras DAX.
