#INCLUDE "CALX06D.ch"
#include "rwmake.ch"

/***
* CALX06D.PRW
*
* Inicializacao da Grade com Base no arquivo LAA - Grades padrao
*
***/

Template Function Calx06D()
Local i1

CHKTEMPLATE("CAL")

nLAC_Cor := 0
For i1 := 1 to Len(aHeader)
	If alltrim(aHeader[i1,2])     == "LAC_TQTD"
		nLAC_TQTD    := i1
	Elseif alltrim(aHeader[i1,2]) == "LAC_TCOD"
		nLAC_TCOD    := i1
	Elseif alltrim(aHeader[i1,2]) == "LAC_MODELO"
		nLAC_QUANT   := i1
	Elseif alltrim(aHeader[i1,2]) == "LAC_PRODUT"
		nLAC_Produto := i1
	Endif
Next

ccMasc  := GetMv("MV_MASCGRD")
ccn1    := AT(",",ccMasc)
ccTamP  := Val( Left(CCMasc,CCn1-1) )        //.. Tamanho da Referencia
ccn2    := AT(",",Substr(ccMasc,ccn1+1) )
ccTaml  := Val( Substr(ccMasc,ccn1+1,ccn2-1) ) //.. Tamanho das Linhas
ccTamC  := Val( Substr(ccMasc,ccn1+ccn2+1) )   //.. Tamanho das Colunas
ccCerto := .f.

If !Empty(aCols[n,nLAC_Produto])
	Sb4->( DbSetOrder(1) )
	If Sb4->( DbSeek( xFilial("SB4") + Left(aCols[n,nLAC_Produto],ccTamP)  ))
		LAA->( DbSetOrder(1) )
		If LAA->( DbSeek( xFilial("LAA") + m->LAC_Modelo + Sb4->B4_LinRef + Sb4->B4_Coluna) )
			aCols[n,nLAC_TCod] := LAA->LAA_CodTam
			aCols[n,nLAC_TQtd] := LAA->LAA_QtdTam
			ccCerto := .t.
		Else
			MsgBox( Substr(cUsuario,7,13) + STR0001) //", Nao localizei no LAA-Modelo de grade uma grade com o Modelo, Linha e Tabela de Tamanhos informados"
		EndIf
	Else
		MsgBox( Substr(cUsuario,7,13) + STR0002) //", Nao localizei a Referencia no SB4-Cadastro de Referencia"
	EndIf
Else
	MsgBox( Substr(cUsuario,7,13) + STR0003) //", Falta o Produto Impossivel localizar o Modelo"
EndIf
Return(ccCerto)
