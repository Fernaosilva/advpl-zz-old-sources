#include "Rwmake.ch"
/*
 ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
 ±±³ Cliente     ³ KODAK               ³ Responsavel ³ Leandro Degaspari     ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³ Coordenador ³      	            ³ Analista    ³ Ronaldo Ricardo       ³±±
 ±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
 ±±³ Programa ³ KEXF230             ³ Data Inicio ³ 23-Fevereiro-2001        ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³ Objetivo ³ Ponto de entrada para incluir as NCC's que podem ser sele-   ³±±
 ±±³	        ³ cionadas na venda rapida e balcao, conforme o numero do 	  ³±±
 ±±³	        ³ Envelope, Codigo do Cliente e Loja do Cliente					  ³±±
 ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF230()

Local lRet := .F.
Local nY, nX
Local aArea := GetArea()
Local nSldMoedCor := 0

If cPaisLoc != "BRA"
   If Type("NMOEDACOR")=="U"
      Private nMoedaCor  := 1
   EndIf   
   If Type("NDECIMAIS")=="U"
      Private nDecimais  := MsDecimais(nMoedaCor)
   EndIf      
EndIf

SE1->(DbSetOrder(8))
SE1->(DbSeek(xFilial("SE1")+SA1->A1_COD+SA1->A1_LOJA+"A",.T.))
While ! SE1->(Eof()) .And. SE1->E1_CLIENTE == SA1->A1_COD .And.;
		  SE1->E1_LOJA == SA1->A1_LOJA .And. SE1->E1_STATUS == "A"
	
	If SE1->E1_TIPO $ MV_CRNEG
		
		If AllTrim(Upper(FunName())) == "LOJA220"	//Venda Rapida
			
			For nY := 1 to Len(aItensPA2)
				//Verifica se existem NCC's que podem ser utilizadas nesta venda
				//So podem ser utilizados os creditos de Envelopes que estejam na venda.
				If aItensPA2[nY,1]+aItensPA2[nY,2]+aItensPA2[nY,3] == SE1->E1_ENVELO+SE1->E1_CLIENTE+SE1->E1_LOJA ;
					.And. !aItensPA2[nY,8] == "S"
					lRet := .T.	//A NCC pode ser utilizada
				EndIf
			Next
			
			//Verifica se existem NCC's que foram utilizadas parcialmente , ou que nao sejam de Envelopes
			If SE1->E1_SALDO <> 0 .And. Empty(SE1->E1_ENVELO)
				lRet := .T.		//A NCC pode ser utilizada	
			EndIf
			
			If lRet
				//Adiciona na matriz as NCC's que serao utilizadas ja trazendo todas marcadas
				aadd(aNccItens,{.T.,SE1->E1_SALDO,SE1->E1_NUM,SE1->E1_EMISSAO,SE1->(Recno())})
				//Zera o valor das NCC's
				nNccUsada := 0
				//Recalcula o valor das NCC's
				aEval(aNccItens,{|x| nNccUsada += if(x[1],x[2],0)})
				lRet := .F.
			EndIf
			
		ElseIf AllTrim(Upper(FunName())) == "LOJA010"		//Venda Balcao
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Executa atualizacao da matriz aItensGeral. Este ponto de entrada e padrao do SigaLoja ³
			//³ chamado no programa LOJA010B. So que esta sendo chamado aqui porque no LOJA010B, ele  ³
			//³ e chamado antes da montagem das NCC's																	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nModulo == 72
				KEXF200(0,2,NIL)
			EndIf

			For nX := 1 to Len(aItensGeral)
				//Verifica se existem NCC's que podem ser utilizadas nesta venda
				//So podem ser utilizados os creditos de Envelopes que estejam na venda.
				If SubStr(aItensGeral[nX],2,10)+SubStr(aItensGeral[nX],15,8) == SE1->E1_ENVELO+SE1->E1_CLIENTE+SE1->E1_LOJA
					lRet := .T.		//A NCC pode ser utilizada
				EndIf
			Next nX

			//Verifica se existem NCC's que foram utilizadas parcialmente , ou que nao sejam de Envelopes
			If SE1->E1_SALDO <> 0 .And. Empty(SE1->E1_ENVELO)
				lRet := .T.		//A NCC pode ser utilizada	
			EndIf
			
			If lRet
				//Adiciona na matriz as NCC's que serao utilizadas ja trazendo todas marcadas
				If cPaisLoc == "BRA"
	   			   aadd(aNccItens,{.T.,SE1->E1_SALDO,SE1->E1_NUM,SE1->E1_EMISSAO,SE1->(Recno())})
	   			Else
				   nSldMoedCor := Round(xMoeda(SE1->E1_SALDO,SE1->E1_MOEDA,nMoedaCor,dDataBase,nDecimais+1,SE1->E1_TXMOEDA,nTaxaMoeda),nDecimais) 
				   aAdd(aNccItens, {.T.,nSldMoedCor,SE1->E1_NUM,SE1->E1_EMISSAO,SE1->(Recno()),SE1->E1_SALDO,SuperGetMV("MV_MOEDA"+Str(SE1->E1_MOEDA,1))})	   			
	   			EndIf   
				//Zera o valor das NCC's
				nNccUsada := 0
				//Recalcula o valor das NCC's
				aEval(aNccItens,{|x| nNccUsada += if(x[1],x[2],0)})
				lRet := .F.
			EndIf
			
		EndIf
		
	EndIf
	
	SE1->(DbSkip())
	
Enddo

SE1->(DbSetOrder(1))

RestArea(aArea)

Return