#INCLUDE "PROTHEUS.CH"
/*/

ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTPLPCL07  บ Autor ณ PRICILA PREMICI    บ Data ณ  05/05/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Execblock acionado a partir do campo LR_QUANT, para preen- บฑฑ
ฑฑบ          ณ chimento de campos do aColsDet automaticamente.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL PCL - Postos de Combustiveis e Lubrificantes           บฑฑ
ฑฑฬออออออออออุออออออออัออออออัออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data   ณBops  ณManutencao Efetuada                         บฑฑ
ฑฑฬออออออออออุออออออออุออออออุออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบThiago H. ณ12/07/07ณ126790ณCorrigido o problema encontrado no          บฑฑ
ฑฑบ          ณ        ณ      ณmomento de digitar uma quantidade na        บฑฑ
ฑฑบ          ณ        ณ      ณtela de Atendimento do Venda Assistida.     บฑฑ
ฑฑศออออออออออฯออออออออฯออออออฯออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Template Function TPLPCL07
Local nX		  := 0	
Local nPosPRODUTO := aScan(aHeader   ,{|x| UPPER(AllTrim(x[2]))=="LR_PRODUTO" })
Local nPosBICO    := aScan(aHeader   ,{|x| UPPER(AllTrim(x[2]))=="LR_BICO"    })
Local nPosVRUNIT  := aScan(aHeader   ,{|x| UPPER(AllTrim(x[2]))=="LR_VRUNIT"  })
Local nPosVALDESC := aScan(aHeader   ,{|x| UPPER(AllTrim(x[2]))=="LR_VALDESC" })
Local nPosLOCAL   := aScan(aHeaderDet,{|x| UPPER(AllTrim(x[2]))=="LR_LOCAL"   })
Local nPosTABELA  := aScan(aHeaderDet,{|x| UPPER(AllTrim(x[2]))=="LR_TABELA"  })
Local nPosPRCTAB  := aScan(aHeaderDet,{|x| UPPER(AllTrim(x[2]))=="LR_PRCTAB"  })
Local nPosDtDProp := aScan(aHeaderDet,{|x| UPPER(AllTrim(x[2]))=="LR_DESCPRO" })
Local nPosVlItem  := aScan(aHeader,   {|x| UPPER(AllTrim(x[2]))=="LR_VLRITEM" })

If !Empty(aCols[n,nPosBICO])
	aColsDet[n,nPosLOCAL]  := Posicione("LEI",1,xFilial("LEI")+aCols[n,nPosBICO],"LEI->LEI_TANQUE")
	aColsDet[n,nPosTABELA] := Posicione("LEI",1,xFilial("LEI")+aCols[n,nPosBICO],"LEI->LEI_TABELA")
	aCols[n,nPosVRUNIT]    := Posicione("SB0",1,xFilial("SB0")+aCols[n,nPosPRODUTO],"SB0->B0_PRV" + aColsDet[n,nPosTABELA])
	aColsDet[n,nPosPRCTAB] := Posicione("SB0",1,xFilial("SB0")+aCols[n,nPosPRODUTO],"SB0->B0_PRV" + aColsDet[n,nPosTABELA])
	aCols[n,nPosVlItem]    := Noround((aCols[n,nPosVRUNIT]*M->LR_QUANT)-aCols[n,nPosVALDESC])
Endif

Lj7T_Total( 2, 0 )
Lj7T_Subtotal( 2, 0	)

For nX := 1 To Len(aCols)
	If !aCols[nX][Len(aCols[nx])]
		aColsDet[nX][nPosDtDProp] := 0
		MaFisAlt("IT_PRCUNI",aCols[nX][nPosVRUNIT],nX)
		MaFisAlt("IT_VALMERC",aCols[nX][nPosVlItem],nX)
		Lj7Recalcula(nX,1)
	EndIf
Next nX

Return(M->LR_QUANT)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLj7Recalculaบ Autor ณ PRICILA PREMICI    บ Data ณ  05/05/05   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao que efetua o recalculo dos valores                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL PCL - Postos de Combustiveis e Lubrificantes             บฑฑ
ฑฑฬออออออออออุออออออออัออออออัออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data   ณBops  ณManutencao Efetuada                           บฑฑ
ฑฑฬออออออออออุออออออออุออออออุออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ          ณ        ณ      ณ                                              บฑฑ
ฑฑศออออออออออฯออออออออฯออออออฯออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Lj7Recalcula(nItem)
Local nAuxTotal := 0

If nItem == 1
	nAuxTotal := 0
EndIf

nAuxTotal += MaFisRet( nItem, "IT_TOTAL" )

Lj7T_Subtotal( 2, nAuxTotal )
Lj7T_Total( 2, Lj7T_Subtotal(2) - Lj7T_DescV(2) )
Lj7ZeraPgtos()
aDesconto := { 0, 0, 0 }

Return