#INCLUDE "PROTHEUS.CH"
#INCLUDE "JURA201F.CH"

Static __xFilNX6 := xFilial("NX6")
Static __xFilNXQ := xFilial("NXQ")
Static __xFilCTP := xFilial("CTP")
Static __xFilNXR := xFilial("NXR")
Static __xFilNXF := xFilial("NXF")

//-------------------------------------------------------------------
/*/{Protheus.doc} JA201FConv()
Rotina obter as taxas e o valor de conversão utilizadas no faturamento

@Param cMoeda1    Moeda do Faturamento
@Param cMoeda2    Moeda da Condição (Ex: moeda do lançamento a ser convertido)
@Param nVlOrig    Valor na Moeda de condição (valor à ser convertido)
@Param cTpExec    Tipo de Execução da Rotina de Faturamento:
                    1 - Pré-Fatura
                    2 - Regerar Pré
                    3 - Minuta de Pré
                    4 - Minuta da Fatura
                    5 - Fatura
                    6 - Reemitir Pré Fatura de fatura cancelada
                    7 - Conferência / Fatura
                    8 - Gerar Tittulo
                    9 - Fatura SISCOSERV
@Param dCotacao   Data da Cotação diária ou para cotação mensal
@Param cCodFImpr  Código da Fila de Impressão de Fatura (Conversão feita pelas cotações da Fila)
@Param cPreFt     Código da Pré-Fatura (Conversão feita pelas cotações da Pré-Fatura)
@Param cXFilial   Código da Filial usada para conversão
@Param cEscr      Código do Escritório da Fatura
@Param cFatura    Código da Fatura (Conversão feita pelas cotações da Fatura)

@Return    aRet    [1] Valor Convertido
                    [2] Taxa 1 (Taxa do faturamento)
                    [3] Taxa 2 (Taxa da condição)
                    [4] Texto com o erro ao obter cotação
                    [5] fator de conversão com precisão de decimal de ponto fixo

@author David G. Fernandes
@since 21/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA201FConv(cMoeda1, cMoeda2, nVlOrig, cTpExec, dCotacao, cCodFImpr, cPreFt, cXFilial, cEscr, cFatura, cTipoConf, nDecimal )
Local aRet        := {0, 0, 0, ""}
Local cMoedaNac   := SuperGetMv('MV_JMOENAC',,'01')
Local cTipoConv   := SuperGetMv('MV_JTPCONV',,'1' )  // Cotação '1' = Diária / '2' = Mensal
Local nValorConv  := 0
Local nTaxa1      := 1.0
Local nTaxa2      := 1.0
Local aArea       := GetArea()
Local lCotac      := .F.  // Busca a cotação do período
Local lMensal     := .F.
Local cErro       := ""
Local cMoeErro    := ""
Local lMoeBloq    := .F.
Local cCotacao    := ""
Local pFatorConv  := DEC_CREATE('1',64,18) //Decimal de ponto fixo para aumentar a precisão da conversão
Local pValorConv  := DEC_CREATE('0',64,18) //Decimal de ponto fixo para aumentar a precisão da conversão

Default cXFilial  := __xFilCTP
Default cTipoConf := SuperGetMv('MV_JTPCONF',,'1' )  // Cotação usada nos titulos '1' = Mesma da Fatura / '2' = Cotação Diária
Default nVlOrig   := 0
Default dCotacao  := Date()
Default nDecimal  := 18

If Empty(__xFilCTP) //Verifica se a tabela é compartilhada
	cXFilial  := __xFilCTP
EndIf

If ((cMoeda1 == cMoeda2) .And. (cMoeda1 == cMoedaNac)) .Or. (nVlOrig == 0)
	
	aRet := {nVlOrig, nTaxa2, nTaxa1, cErro, pFatorConv}
	
Else

	If (cTipoConv == "2") .AND. (cTpExec <> "9")
		lMensal := .T.
	EndIf
	
	If (cTipoConf == "2") .AND. (cTpExec == "8")
		lCotac := .T.
		lMensal := .F.
	ElseIf (cTpExec == "8")
	
		NXF->(DbSetOrder(2)) ///NXF_FILIAL+NXF_CFATUR+NXF_CESCR+NXF_CMOEDA
		If (cMoeda1 <> cMoedaNac)
			If NXF->(DbSeek( __xFilNXF + cFatura + cEscr + cMoeda1))
				nTaxa1 := NXF->NXF_COTAC1
			Else
				lCotac := .T.
			EndIf
		EndIf
		
		If (cMoeda2 <> cMoedaNac)
			If NXF->(DbSeek( __xFilNXF + cFatura + cEscr + cMoeda2))
				nTaxa2 := NXF->NXF_COTAC1
			Else
				lCotac := .T.
			EndIf
		EndIf

	ElseIf !Empty(cCodFImpr)

		NX6->(DbSetOrder(1)) //NX6_FILIAL+NX6_CFILA+NX6_CMOEDA
		If (cMoeda1 <> cMoedaNac)
			If NX6->(DbSeek( __xFilNX6 + cCodFImpr + cMoeda1))
				nTaxa1 := NX6->NX6_COTAC1
			Else
				lCotac := .T.
			EndIf
		EndIf
		
		If (cMoeda2 <> cMoedaNac)
			If NX6->(DbSeek( __xFilNX6 + cCodFImpr + cMoeda2))
				nTaxa2 := NX6->NX6_COTAC1
			Else
				lCotac := .T.
			EndIf
		EndIf
		
	ElseIf cTpExec $ "2|6" // Refazer  pré-fatura | Refazer  pré-fatura de Fatura cancelada 
		
		NXR->(DbSetOrder(1)) //NXR_FILIAL+NXR_CPREFT+NXR_CMOEDA
		If NXR->(DbSeek( __xFilNXR + cPreFt + cMoeda1 )) //Moeda da Fatura
			nTaxa1 := NXR->NXR_COTAC
		Else
			If (cMoeda1 <> cMoedaNac)
				lCotac := .T.
			EndIf
		EndIf
		
		If NXR->(DbSeek( __xFilNXR + cPreFt + cMoeda2 )) //Moeda da Condição
			nTaxa2 := NXR->NXR_COTAC
		Else
			If (cMoeda2 <> cMoedaNac)
				lCotac := .T.
			EndIf
		EndIf
		
	Else
		
		lCotac := .T.
		
	EndIf
	
	If lCotac
		cCotacao := DtoS(dCotacao)
		If !lMensal
			
			CTP->(DbSetOrder(1)) //CTP_FILIAL+DTOS(CTP_DATA)+CTP_MOEDA
			If CTP->(DbSeek( cXFilial + cCotacao + cMoeda1))    //Moeda da Fatura
				If CTP->CTP_BLOQ == "2"
					nTaxa1 := CTP->CTP_TAXA
				Else
					nTaxa1 	 := 0
					cMoeErro := cMoeda1
					lMoeBloq := .T.
				EndIf
			Else
				If (cMoeda1 == cMoedaNac)
					nTaxa1 := 1.0
				Else
					nTaxa1 := 0
					cMoeErro := cMoeda1
				EndIf
			EndIf
			
			If CTP->(DbSeek( cXFilial + cCotacao + cMoeda2))    //Moeda da Condição
				If CTP->CTP_BLOQ == "2"
					nTaxa2 := CTP->CTP_TAXA
				Else
					nTaxa2   := 0
					cMoeErro := Iif(Empty(cMoeErro), cMoeda2, cMoeErro+','+cMoeda2 )
					lMoeBloq := .T.
				EndIf
				
			Else
				If (cMoeda2 == cMoedaNac)
					nTaxa1 := 1.0
				Else
					nTaxa2 := 0
					cMoeErro := Iif(Empty(cMoeErro), cMoeda2, cMoeErro+','+cMoeda2 )
				EndIf
			EndIf
			
		Else
	
			NXQ->(DbSetOrder(1)) //CTP_FILIAL+DTOS(CTP_DATA)+CTP_MOEDA
			If NXQ->(DbSeek( __xFilNXQ + SubStr(DtoS(dCotacao),1,6) + cMoeda1))    //Moeda da Fatura
				nTaxa1 := NXQ->NXQ_COTAC
			Else
				If (cMoeda1 == cMoedaNac)
					nTaxa1 := 1.0
				Else
					nTaxa1 := 0
					cMoeErro := cMoeda1
				EndIF
			EndIf

			If NXQ->(DbSeek( __xFilNXQ + SubStr(DtoS(dCotacao),1,6) + cMoeda2))    //Moeda da Condição
				nTaxa2 := NXQ->NXQ_COTAC
			Else
				If (cMoeda2 == cMoedaNac)
					nTaxa2 := 1.0
				Else
					nTaxa2 := 0
					cMoeErro := Iif(Empty(cMoeErro), cMoeda2, cMoeErro+','+cMoeda2 )
				EndIF
			EndIf
		EndIf
		
	EndIf
	
	If 	(alltrim(cTpExec) $ '1|2|3|4|5|6|7|8|9|MS') .and. !lMoeBloq
		If (cMoeda1 == cMoeda2)
			nValorConv := nVlOrig
			
			If (cMoeda1 == cMoedaNac)
				nTaxa1 := 1.0
				nTaxa2 := 1.0
			Else
				nTaxa1 := IIf(nTaxa1 == 0, 1.0, nTaxa1)
				nTaxa2 := IIf(nTaxa2 == 0, 1.0, nTaxa2)
			EndIf
		Else
			IF (nTaxa1 > 0) .AND. (nTaxa2 > 0)
				pFatorConv := DEC_DIV(DEC_CREATE(cValToChar(nTaxa2),64,nDecimal), DEC_CREATE(cValToChar(nTaxa1),64,nDecimal))
				pValorConv := DEC_CREATE(cValToChar(nVlOrig),64,nDecimal)
				nValorConv := Val(cValToChar(DEC_RESCALE(DEC_MUL(pFatorConv,pValorConv),nDecimal,0)))
			Else
				//Sem Taxa
				nValorConv := nVlOrig
				nTaxa1 := 1.0
				nTaxa2 := 1.0
				cErro  := IIf(lMensal,STR0002,STR0001+DtoC(dCotacao)) + STR0003 + cMoeErro + "!"
			EndIf
		EndIf
		
	ElseIf lMoeBloq
		nValorConv := nVlOrig
		nTaxa1 := 1.0
		nTaxa2 := 1.0
		cErro  := STR0004 + cMoeErro + STR0005
	EndIf
	
	aRet := {nValorConv, nTaxa2, nTaxa1, cErro, pFatorConv}
	
EndIf

RestArea( aArea )

Return aRet
