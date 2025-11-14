#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT150GRV  ºAutor  ³Carlos A. Gomes Jr. º Data ³  06/21/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verificar se o valor da cotacao nao ultrapassa o percentual º±±
±±º          ³de tolerância entre SOLICITACAO DE COMPRAS x Cotacao do     º±±
±±º          ³Grupo de Produtos e tambem se nao ultrapassou o valor maximoº±±
±±º          ³de tolerancia.                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Projeto FS_44783 - PLT 07                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±  
±±³PROGRAMADOR³  DATA  ³ ALTERACAO OCORRIDA 				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane ³04/09/12³ Salvar a formula no campo C8_MSG-Chamado( 250129)³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT150GRV()
// Declaracao das variaveis
Local lAprova  := .F.
Local nDiffVal := 0
Local nDiffPer := 0

// Salva areas dos alias que serao reposicionados
Local aAreaSC1 := SC1->(GetArea())
Local aAreaSB1 := SB1->(GetArea())
Local aAreaSBM := SBM->(GetArea())

// Posiciona a Solicitacao de Compra
If SC1->(MsSeek(xFilial('SC1')+SC8->C8_NUMSC+SC8->C8_ITEMSC))

	//Se existe diferenca a maior entre a cotacao e solicitacao prossegue
	nDiffVal := SC8->C8_TOTAL - SC1->C1_VLTOT
	If nDiffVal > 0

		// Calcula em percentual
		nDiffPer := (nDiffVal * 100) / SC1->C1_VLTOT
		// Posiciona o Produto
		If SB1->(MsSeek(xFilial('SB1')+SC8->C8_PRODUTO))

			// Se preenchido, posiciona grupo do produto
			If !Empty(SB1->B1_GRUPO) .And. SBM->(MsSeek(xFilial("SBM")+SB1->B1_GRUPO))

				// Verifica limites do grupo         
				If (SBM->BM_PTOCTSC > 0 .And. SBM->BM_PTOCTSC < nDiffPer) .Or. ;
				   (SBM->BM_VALTOR  > 0 .And. SBM->BM_VALTOR  < nDiffVal)
					lAprova := .F.
				EndIf
			EndIf
		EndIf

	ElseIf nDiffVal == 0
		lAprova := .T.
	EndIf
EndIf
     
//produto generico nao precisa da aprovacao da cotacao 
//quando valor maior que a SC
SB1->(MsSeek(xFilial('SB1')+SC8->C8_PRODUTO))
If SB1->B1_GENERIC <> "S" .And. !lAprova
	lAprova := .T.
EndIf	
          
// Grava Status da Cotacao
RecLock("SC8",.F.)
SC8->C8_APROV := Iif( lAprova , "L" , "B" ) 
//--------------------------------
// Cristiane 04/09/12
//--------------------------------
SC8->C8_MSG   := "CPC"
//--------------------------------
MsUnLock()

// Restaura as areas
SBM->(RestArea(aAreaSBM))
SB1->(RestArea(aAreaSB1))
SC1->(RestArea(aAreaSC1))

Return
