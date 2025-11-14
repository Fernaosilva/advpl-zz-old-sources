// Busca a descricao do produto que esta no PC e grava no D1_CYDESCR
// Chamado na validacao de usuario do campo D1_COD
User Function AtuNota()
Local aArea := GetArea(), _i, nPos, nPos2, nPos3

nPos  := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "D1_CYDESCR"})
nPos2 := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "D1_PEDIDO"})
nPos3 := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "D1_ITEMPC"})

For _i := 1 to Len(aCols)
	DbSelectArea("SC7")
	DBSetOrder(1)
	If DbSeek( xFilial("SC7") + aCols[_i,nPos2] + aCols[_i,nPos3] )
		aCols[_i, nPos] := SC7->C7_DESCRI
	Endif
Next

RestArea(aArea)
Return .T.
