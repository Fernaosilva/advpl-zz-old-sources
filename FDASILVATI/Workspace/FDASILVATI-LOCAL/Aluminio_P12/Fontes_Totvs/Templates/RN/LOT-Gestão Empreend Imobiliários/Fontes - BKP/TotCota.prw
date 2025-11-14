// Forca a atualizacao do campo total e impostos (rodape) - C8_TOTAL
// Validacao do campo C8_PRECO
User Function TotCota(nValor)
Local aArea := GetArea()

A150Total(nValor)
MaFisRef("IT_VALMERC","MT150",nValor)

RestArea(aArea)
Return nValor
