# Modelo dimensional

## DimJogo
- GameKey
- Game
- Genre
- Publisher
- Year

## FatoVendasGlobais
Granularidade: um registro por linha da fonte.
- GameKey
- Global
- Year

## FatoVendasRegionais
Granularidade: jogo × região.
- GameKey
- Region
- Sales

## Dimensões auxiliares
- DimAno
- DimGenero
- DimPublisher
- DimRegiao

## Relacionamentos

```text
DimJogo 1:* FatoVendasGlobais
DimJogo 1:* FatoVendasRegionais
DimRegiao 1:* FatoVendasRegionais
DimAno 1:* FatoVendasGlobais
```

## Qualidade

- 209 registros sem ano;
- 209 sem publisher;
- 322 com venda global zero;
- 2019–2020 preservados, mas não usados para tendência principal.

Não substitua missing por valores inventados.
