#INCLUDE "Rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXF510  บAutor  ณRonaldo Ricardo     บ Data ณ  27/11/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ	Ponto de entrada utilizado na troca, para alterar o TES   บฑฑ
ฑฑบ			 ณ	se existir informacao no campo F4_TESDV.                  บฑฑ
ฑฑบ			 ณ	*****     SOMENTE ESTA ATIVO PARA O BRASIL    *****		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KRMS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXF510(cTesTroc,cProd,nX)

Local nPosTes	:= Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_TES"})	// Posicao da TES no aCols
Local aArea		:= GetArea()
Local cTesTroc
Local cProd
Local cTes

If cPaisLoc <> "BRA"		//Se for diferente de Brasil nao verifico varios TES para a troca.
	Return("")
EndIf

cTes		:= AllTrim(aCols[nX,nPosTes])
																			
dbSelectArea("SF4")
dbSetOrder(1)
If dbSeek(xFilial("SF4")+cTes)
	If !Empty(SF4->F4_TESDV)
		cTesTroc := SF4->F4_TESDV
	EndIf
EndIf

RestArea(aArea)

Return({cTesTroc,cProd})