#Include 'Protheus.ch'
#include "sdic.ch"
#Include 'ISAMQry.ch'
#INCLUDE "sm4m030.ch"
#INCLUDE "FWMVCDEF.CH"
 

//Para testar a importacao PDV
MAIN Function SmIPDV53X()
	
	SmIPDV530('01','01')
	
	Alert("Processo finalizado...")
	
Return .T.


/*/{Protheus.doc} SmIPDV530
Rotina de recebimento dos dados de importacao no processo de integração PDV.

@author Antonio C Ferreira (acferreira)
@since 06/10/2014
@version 1.0
/*/

Function SmIPDV530(cSMEmpresa, cSMFilial, lShowLog)
	Local oLogger    := Logger():New()
	Local nA         := 0
	Local oWS        := WSINTEGRACAOPDV():New()
	Local cUrl       := Alltrim(GetMV("MV_URLSAAS"))
	Local cEntidade  := ""
	Local cToken     := ""
	Local cMensagem  := ""   //Mensagem de erro de execução
	Local cMsg       := ""   //Mensagem pontual
	Local aDados     := {}
	Local nTamDados  := 0
	Local lPendente  := .F.
	Local cIntermediaria := ""
	
	Local cStatus        := ""
	Local cCodigo        := ""
	Local cTabela        := ""
	Local nIndice        := 0
	
	Default lShowLog := .T.
	
	Begin Sequence
		If !SmPDV()
			Break
		EndIf

		If  (ValType(cSMEmpresa) != "U")
			SmEnvIni(cSMEmpresa, cSMFilial, "IPDV" /*cFunName*/, "Administrador  " /*cUser*/)
		EndIf
		
		DbSelectArea("SZS")  //Configuracao de importacao
		DbSetOrder(3)  //ZS_FILIAL+ZS_STATUS+ZS_CLASSE
		
		DbSelectArea("SZV")  //Log de erro de importacao
		DbSetOrder(1)  //ZV_FILIAL+ZV_STATUS+ZV_CODIGO
		
		DbSelectArea("SZU")  //Intermediaria de importacao
		DbSetOrder(3)  //ZU_FILIAL+ZU_TABELA+ZU_IMPCHV
	
	
		
		If  !( Sm520IToken(@cEntidade, @cToken, @cMensagem) )
			oLogger:Put("Erro token", "Problema na obtencao da Entidade e do Token no arquivo de criptografia: " + cMensagem)
			Break
		EndIf
		If !Empty(cUrl)
			If Right(cUrl, 1) != "/"
				cUrl += "/"
			EndIf
			oWS:_URL := cURL + "wspdv/INTEGRACAOPDV.apw"
		EndIf
		//---------------------- Obter importacoes pendentes no Servidor SaaS ---------------------------
		
		oWS:cCODIGO  := cEntidade
		oWS:cTOKEN   := cToken
		
		If  !( oWS:ObterDados() )
			cMensagem := "Problema na obtenção dos dados! " + CRLF
			cMensagem += SmWSCError()
			oLogger:Put("Erro WebService", cMensagem)
			Break
		EndIf
		
		aDados    := oWS:oWSOBTERDADOSRESULT:oWSSTRLISTADADOS
		nTamDados := Len(aDados)		
		
		For nA := 1 to nTamDados
			
			cMsg := ""
			
			If  !( SZS->(DbSeek(xFilial("SZS")+"1"+Upper(aDados[nA]:cCLASSE))) )
				
				cStatus   := "9" //Erro
				cCodigo   := ""
				cTabela   := ""
				nIndice   := 0
				
				cMsg      := "Classe não encontrada no arquivo de configuração da importação no FIRST! Intermediaria local: xxxxx "
			Else
				cStatus   := "1" //Pendente
				cCodigo   := SZS->ZS_CODIGO
				cTabela   := SZS->ZS_TABELA
				nIndice   := SZS->ZS_INDICE
			EndIf
			
			cImpChave := Alltrim(aDados[nA]:cVCHAVE)
			
			lPendente := .F.
			
			If  SZU->( DbSeek(xFilial("SZU")+cTabela+cImpChave) )
				
				Do  While SZU->( !Eof() .And. (ZU_FILIAL+ZU_TABELA == xFilial("SZU")+cTabela) .And. (Alltrim(ZU_IMPCHV) == cImpChave) )
				
				If  (SZU->ZU_STATUS $ "19")
					lPendente := .T.
					Exit
				EndIf
				
				SZU->( DbSkip() )
			EndDo
			
			If  lPendente
				Loop
			EndIf
			
		EndIf
		
		cIntermediaria := GetSX8Num("SZU","ZU_CODIGO")
		ConfirmSX8()
		
		SZU->( RecLock("SZU",.T.) )
		SZU->ZU_FILIAL  := xFilial("SZU")
		SZU->ZU_CODIGO  := cIntermediaria
		SZU->ZU_STATUS  := cStatus             //1=Pendente;2=Importado;3=Cancelado;9=Erro
		SZU->ZU_DATA    := Date()
		SZU->ZU_HORA    := Time()
		SZU->ZU_ENTIDAD := cCodigo             //Entidade do arquivo de configuracao
		SZU->ZU_TABELA  := cTabela
		SZU->ZU_INDICE  := nIndice
		SZU->ZU_CLASSE  := Upper(aDados[nA]:cCLASSE)
		SZU->ZU_ORIGEM  := aDados[nA]:cORIGEM
		SZU->ZU_MANUTEN := aDados[nA]:cMANUTENCAO
		SZU->ZU_IMPID   := aDados[nA]:cINTERMEDIARIA
		SZU->ZU_IMPCHV  := cImpChave
		SZU->ZU_XML     := aDados[nA]:cXML
		SZU->( MsUnLock() )
		
		If  (cStatus == "9")  //Confirma o erro
			
			cMsg      := StrTran(cMsg, "xxxxx", cIntermediaria)
			
			Sm530Confirma(cEntidade, cToken, oWS, cIntermediaria, aDados[nA]:cINTERMEDIARIA, "9", cMsg)
			
		EndIf
		
	Next nA

	SmIPDV532(oLogger)
	
End Sequence

If lShowLog
	oLogger:Show()
EndIf
cMensagem := oLogger:ToString({"Erro token", "Erro WebService", "Erro registro", "Sucesso", "Cupom Cancelado"})

oLogger:Finalize()

//Caso a importação tenha gerado necessidade de envio de estoque, enviar após o seu término
If SmLaterStock()
	//Envia em segundo plano para não atrasar o retorno do usuário
	SmIntegEst(,, .T.)
	SmLaterStock(, .T.)
EndIf

Return Empty(cMensagem)



/*/{Protheus.doc} SmIPDV532
Rotina processar os dados da intermediaria de importacao pendentes no processo de integração PDV.

@author Antonio C Ferreira (acferreira)
@since 14/10/2014
@version 1.0
/*/

Function SmIPDV532(oLogger)
	//Local oActions   := SmActions():New()
	Local cEntidade  := ""
	Local cToken     := ""
	Local cMensagem  := ""   //Mensagem de erro de execução
	Local cMsg       := ""   //Mensagem pontual
	Local cVChave    := ""   //Chave para acessar o registro incluido pela importacao.
	Local cSucesso   := ""
	Local bRotina    := nil
	Local cAlias     := ""
	Local nIndice    := 0
	Local lOk        := .T.
	Local oWS        := WSINTEGRACAOPDV():New()
	Local cUrl       := Alltrim(GetMV("MV_URLSAAS"))
	
	DbSelectArea("SZS")  //Configuracao de importacao
	DbSetOrder(2)  //ZS_FILIAL+ZS_CODIGO
	
	DbSelectArea("SZV")  //Log de erro de importacao
	DbSetOrder(1)  //ZV_FILIAL+ZV_STATUS+ZV_CODIGO
	
	DbSelectArea("SZU")  //Intermediaria de importacao
	DbSetOrder(2)  //ZU_FILIAL+ZU_STATUS+ZU_CODIGO
	
	Begin Sequence
	
		If !Empty(cUrl)
			If Right(cUrl, 1) != "/"
				cUrl += "/"
			EndIf
			oWS:_URL := cURL + "wspdv/INTEGRACAOPDV.apw"
		EndIf
		
		If  !( Sm520IToken(@cEntidade, @cToken, @cMensagem) )
			cMensagem := "Problema na obtencao da Entidade e do Token no arquivo de criptografia!"
			oLogger:Put("Erro token", cMensagem)
			lOk:= .F.
			Break
		EndIf
		
		//---------------------- Executar os XMLs pendentes na intermediaria ---------------------------
		
		DbSeek(xFilial("SZU")+"1")
		
	 	While !( Eof() ) .And. (ZU_FILIAL+ZU_STATUS == xFilial("SZU")+"1")
			
			lOk := .T.
			
			
			If  !( SoftLock("SZU") )
				DbSkip()  //Se nao conseguir travar o registro, passa para o proximo
				Loop
			EndIf


			If  !( SZS->( DbSeek(xFilial("SZS")+SZU->ZU_ENTIDAD) ) )
				cMensagem := "Entidade nao encontrada na tabela de configuração! Entidade: " + SZU->ZU_ENTIDAD
				lOk := .F.
			EndIf
		


			If lOk			
				cMensagem  := "" 
				
				cAlias  := ZU_TABELA
				nIndice := ZU_INDICE
				
				SmSetImporting(.T.)
				bRotina := &( "{|cVChave, cMsg, cSucesso| " + Alltrim(SZS->ZS_ROTINA) + "(@cVChave, @cMsg, @cSucesso) } " )
				lOk := ( Eval(bRotina, @cVChave, @cMensagem, @cSucesso) )
				If lOk
					SmLaterStock(cAlias)
				EndIf
				SmSetImporting(.F.)
			EndIf
			
			If  !lOk
				Sm530Log(ZU_CODIGO, ZU_ENTIDAD, cAlias, nIndice, cMensagem)
				
				Sm530Confirma(cEntidade, cToken, oWS, ZU_CODIGO, ZU_IMPID, "9", cMensagem)
				oLogger:Put("Erro registro", "Registro " + ZU_IMPCHV + CRLF + "-------------------------------------" + CRLF + cMensagem)
				DbSeek(xFilial("SZU")+"1")  //Se gerou log ira para o fim do arquivo do indice, reposiciona no primeiro pendente.
				Loop
			EndIf
			
			//Se importou, retrava os registros para garantir a gravacao do encerramento.
			If  SoftLock("SZU")
				lOk:= .F.
				
				SZU->ZU_DPROCES := Date()
				SZU->ZU_HPROCES := Time()
				SZU->ZU_STATUS  := "2"  //Importado
				SZU->ZU_VCHAVE  := (cAlias)->( &( IndexKey(nIndice) ) )  //Valores da chave de indice
				MsUnLock()
				
				Sm530Confirma(cEntidade, cToken, oWS, ZU_CODIGO, ZU_IMPID, "1", "")
				oLogger:Put(@cSucesso, "Registro: " + ZU_VCHAVE + CRLF + cSucesso + CRLF + "-------------------------------------")
				DbSeek(xFilial("SZU")+"1")  //Primeiro registro pendente ja que o registro atual foi para o fim do arquivo com a mudanca de Status.
			Else
				
				MsUnLock()  //Libera a trava do inicio do begin sequence
				
				DbSkip()  //Proxima intermediaria.
			EndIf
			
		EndDo
	
	End Sequence

Return lOk



/*/{Protheus.doc} SmIPDV534
Rotina para geracao do faturamento no processo de integração PDV.

@author Antonio C Ferreira (acferreira)
@since 15/10/2014
@version 1.0
/*/

Function SmIPDV534(cVChave, cMensagem, cSucesso)
	
	Local aArea      := GetArea()
	
	Local nA         := 0
	Local nB         := 0
	Local nTam       := 0
	
	Local aGrvSF2    := {}
	Local aGrvSD2    := {}
	Local aGrvSC9    := {}
	Local aGrvCalc   := {}
	Local aGrvSDE    := {}
	Local aGrvParc   := {}
	Local aErrorMsg  := {}
	Local aNotas     := {}
	Local aItem      := {}
	Local aParcela   := {}
	Local aItemXml
	
	Local cEnt       := ""
	Local cCupom     := ""
	Local cNumECF    := ""
	Local cData      := ""
	Local cItem      := ""
	Local cSerie     := GetMV("MV_IPDVSER")
	Local cNumero    := ""
	Local cErro      := ""
	Local cAviso     := ""
	Local lRecVenc   := .F.
	Local lInterface := .F.
	Local lCan       := .F.
	Local oObjClass  := nil
	Local oItem
	Local aParcelas
	Local bOldError  := ErrorBlock( {|x| SM530VErro(x, @cMensagem) } ) // controla o erro de execucao.

	Local bTag1 := NIl
	Local bTag2	:= NIL
	Local bTag3 := NIL
	Local bTag4 := NIL
	
	Local dData      := CtoD(Space(8))
	Local uValTag
	Local nPosTot    := 0
	
	Static xEntidade  := "xxx"
	Static xCabec     := {}
	Static xItem      := {}
	Static xParcela   := {}
	Static nPosCupom  := 0 //Posicao do cupom no array
	Static nPosNFCe   := 0
	Static nPosSAT    := 0
	Static nPosCanc   := 0 //Posicao do cupom em cancelado
	Static nPosECF    := 0
	
	Private oXML       := nil
	Private aRelImp    := MaFisRelImp("MT100",{"SC5","SC6"})
	Private aNfvRetIr  := {}//Variável  usada no SmallXFis para calcular o acumulado de IR. Rafael Almeida 05/01/2010
	Private aNFBasRet  := {}//Variável  usada no SmallXFis para calcular o acumulado de PIS/COFINS/CSLL. Rafael Almeida 05/01/2010
	Private oBrowse    := nil
	Private bDoRefresh := {|| }
	Private bGDRefresh := {|| (oView:Refresh()) }		// Efetua o Refresh da GetDados
	Private bRefresh   := {|| (A010Refresh()),Eval(bDoRefresh)}	//Efetua o Refresh da NF
	Private aHeadSDE   := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
	Private aColsSDE   := {} 
	Private INCLUI := .T.
	Private ALTERA := .F.
	
	Pergunte("IMP_NF",.F.)
	
	DbSelectArea("SZT")  //Campos De/Para da Configuracao de importacao
	DbSetOrder(1)  //ZT_FILIAL+ZT_ENTIDAD+ZT_SUBENTI+ZT_ORDEM
	
	DbSelectArea("SZS")  //Configuracao de importacao
	DbSetOrder(2)  //ZS_FILIAL+ZS_CODIGO
	
	cSucesso := ""
	
	Begin Sequence
		cMensagem := ""
		
		If  !( SZT->( DbSeek(xFilial("SZT")+SZU->ZU_ENTIDAD) ) )
			cMensagem := "Entidade nao encontrada na tabela de configuração! Entidade: " + SZU->ZU_ENTIDAD
			Break
		EndIf
		
		If  (xEntidade != SZU->ZU_ENTIDAD)
			
			DbSelectArea("SZT")
			
			xCabec   := {}
			xItem    := {}
			xParcela := {}
			
			Do  While !( Eof() ) .And. (ZT_FILIAL+ZT_ENTIDAD == xFilial("SZT")+SZU->ZU_ENTIDAD)
			
			If  (ZT_SUBENTI == "CAB") //Cabecalho
				
				aadd(xCabec, {ZT_TPCAMPO, Alltrim(ZT_FCAMPO), Alltrim(ZT_UTAG)})
				
				If Alltrim(ZT_FCAMPO) == "F2_CUPOM" .And. Alltrim(ZT_ORDEM) == "070"
					nPosCupom := Len(xCabec) //ECF
				EndIf
				
				If Alltrim(ZT_FCAMPO) == "F2_CUPOM" .And. Alltrim(ZT_ORDEM) == "150"
					nPosNFCe := Len(xCabec) //NFCE
				EndIf
				
				If Alltrim(ZT_FCAMPO) == "F2_CUPOM" .And. Alltrim(ZT_ORDEM) == "160"
					nPosSAT := Len(xCabec) //SAT
				EndIf

				If Upper(Alltrim(ZT_FCAMPO)) == "CANCELADO"
					nPosCanc := Len(xCabec) 
				EndIf
				
				If Upper(Alltrim(ZT_FCAMPO)) == "F2_NUMECF"
					nPosECF := Len(xCabec)
				EndIf

			ElseIf (ZT_SUBENTI == "ITE") //Item
				
				aadd(xItem, {ZT_TPCAMPO, Alltrim(ZT_FCAMPO), Alltrim(ZT_UTAG)})
				
			ElseIf (ZT_SUBENTI == "PAR") //Parcelas
				
				aadd(xParcela, {ZT_TPCAMPO, Alltrim(ZT_UTAG)})
				
			EndIf
			
			DbSkip()
		EndDo
		
		xEntidade := SZU->ZU_ENTIDAD
	EndIf
	
	//----------------------------- Leitura do XML para o objeto oXML ----------------------------------------
	
	oXML := XMLParser(Alltrim(SZU->ZU_XML),"_", @cErro, @cAviso)
	
	If  !( Empty(cErro) ) .Or. !( Empty(cAviso) )
		cMensagem := "Problema na estrutura do XML: Erro: " + cErro + " / Aviso: " + cAviso
		Break
	EndIf
	
	If Type("oXML:_vendas:_cabecalho:_condicao") == "U"
		cMensagem := "Problema na estrutura do XML: Não há parcelas."
		Break
	EndIF
	
	If nPosCupom > 0 .or. nPosNFCe > 0 .Or. nPosSAT > 0
		bTag1 := &('{|| ' + xCabec[nPosCupom][3] + '}') 
		bTag2 := &('{|| ' + xCabec[nPosNFCe][3] + '}')
		bTag3 := &('{|| ' + xCabec[nPosSAT][3] + '}')
		If Eval(bTag1) == Nil .or. Eval(bTag2) == Nil .or. Eval(bTag3) == Nil 
			cMensagem := "Problema na estrutura do XML: Erro: Não dados sobre o cupom" 
			Break
		EndIf
		If !(Eval(bTag1, xCabec[nPosCupom][3]) == "0" .Or. Eval(bTag1, xCabec[nPosCupom][3]) == "")
			cCupom := Eval(bTag1, xCabec[nPosCupom][3]) //pega o numero do cupom	
		ElseIf !(Eval(bTag2, xCabec[nPosNFCe][3]) == "0" .Or. Eval(bTag1, xCabec[nPosNFCe][3]) == "")
			cCupom := Eval(bTag2, xCabec[nPosNFCe][3]) //pega o numero do NFce	
		Else
			cCupom := Eval(bTag3, xCabec[nPosSAT][3]) //pega o numero do SAT	
		EndIf
	Else
		nPosCupom := aScan(xCabec, { |c| Upper(AllTrim(c[2])) == "F2_CUPOM" })
			If nPosCupom > 0
			bTag1 := &('{|| ' + xCabec[nPosCupom][3] + '}') 
			If Eval(bTag1) == Nil 
				cMensagem := "Problema na estrutura do XML: Erro: Não dados sobre o cupom" 
				Break
			EndIf
			cCupom := Eval(bTag1, xCabec[nPosCupom][3]) //pega o numero do cupom
		EndIf	
	EndIf

	If nPosCanc > 0
		bTag2 := &('{|| ' + xCabec[nPosCanc][3] + '}') 
		If Eval(bTag2) == Nil 
			cMensagem := "Problema na estrutura do XML: Erro: Não há dados sobre cancelamento do cupom." 
			Break
		EndIf	
	Else
		nPosCanc := aScan(xCabec, { |c| Upper(AllTrim(c[2])) == "CANCELADO" })
		If nPosCanc > 0
			bTag2 := &('{|| ' + xCabec[nPosCanc][3] + '}') 
			If Eval(bTag2) == Nil 
				cMensagem := "Problema na estrutura do XML: Erro: Não há dados sobre cancelamento do cupom." 
				Break
			EndIf	
		EndIf	
	EndIf
	
	If nPosECF > 0
		bTag4 := &('{|| ' + xCabec[nPosECF][3] + '}') 
		If !(Eval(bTag4) == Nil)
			cNumECF := Eval(bTag4, xCabec[nPosECF][3]) //pega o numero do cupom
		EndIf
	EndIf
	
	If Empty(cCupom) .Or. AllTrim(cCupom) == "0"
		cMensagem := "Número do cupom não informado na venda."
		Break
	EndIf
	
	//Antes de continuar com a importação do XML, chama-se a funçao de cancelamento 
	//de cupom que tambem serve para verificar se essa venda ja esta integrada.
	cData := &(xCabec[aScan(xCabec, { |c| c[2] == "F2_EMISSAO" }),3])
	cData := DtoS(cData)
	lCan := SmCanCupom (cCupom, @cSucesso, nPosCanc, cNumECF, cData) //Chama a função de verificação de cancelamento para não permitir incluir novamente a venda que já foi recebida e cancelada.
	cCancelado := Eval(bTag2, xCabec[nPosCanc][3]) //verifica a tag cancelado.
	
	If !lCan 
	
		//----------------------------------- Itens da Nota Fiscal -----------------------------------------------
		
		If Type("oXML:_vendas:_Itens:_Item") == "U"
			cMensagem := "Problema na estrutura do XML: não há itens no xml"
			Break
		EndIf
		
		aItemXml  := GetXMLArr(oXML:_vendas:_Itens:_Item)
		nTam1 := Len(aItemXml)
		nTam2 := Len(xItem)
		
		For nA := 1 to nTam1  //Itens
			oItem := aItemXml[nA]
			cItem := StrZero(nA,3)
			aItem := {}
			
			bTag2 := {|| OITEM:_PRODUTO:TEXT}
			cEnt:= Eval(bTag2)
			
			bTag3 := {|| SubStr(OITEM:_PRODUTO:TEXT,12)}
			cCodProd := Eval(bTag3)
			cChave:= POSICIONE("SB1", 1, cCodProd, "B1_IPDVCHV")
			
			If cChave != cEnt //Verifica se o dado recebido é da entidade correta
				cMensagem:= "Item informado não foi encontrado nos cadastros."
				Break
			EndIf			
			
			bTag1 := &('{|nY, xItem, oItem| ' + xItem[28][3] + '}')
			
			If Eval(bTag1, nA, cItem, oItem) == "S"
				Loop
			EndIf
			
			For nB := 1 to nTam2  //Tags
				
				If  (xItem[nB][1] == "9")
					Loop
				EndIf
				
				bTag := &('{|nX, xItem, oItem| ' + xItem[nB][3] + '}')
				
				uValTag := Eval(bTag, nA, cItem, oItem)
				
				If xItem[nB][2] == "D2_VALDESC"
					nPosTot := aScan(aItem, { |c| Upper(AllTrim(c[1])) == "D2_TOTAL" })
					//Comparar valor do desconto com o valor total do item.
					If uValTag >= aItem[nPosTot, 2]
					 	uValTag := aItem[nPosTot, 2] - 0.01
					EndIf
				EndIf
				
				aAdd(aItem, {xItem[nB][2], uValTag})
				
				If  !( Empty(cMensagem) )  //caso ocorra erro na execução do Eval(), irá gerar mensagem de erro.
					Break
				EndIf
				
			Next nB
			
			If  (Len(aItem) <= 0)
				cMensagem := "Problema para montar os itens de venda! Item: " + cItem
				Break
				
			EndIf
			
			AADD(aGrvSD2,	aItem)
			
			AADD(aGrvCalc,{.F., "" })
			
		Next nA

		//----------------------------------- Cabeçalho da Nota Fiscal -----------------------------------------------
		
		If Type("oXML:_vendas:_cabecalho:_condicao") == "U" .Or. Type("oXML:_vendas:_cabecalho:_cancelado") == "U"
			cMensagem := "Problema na estrutura do XML: não há todos os dados do cabeçalho no xml"
			Break
		EndIf
		
		nTam1 := Len(xCabec)
		
		For nA := 1 to nTam1  //Itens
											
			If  (xCabec[nA][1] == "9")
				Loop
			EndIf
												
			bTag := &('{|| ' + xCabec[nA][3] + '}')
														
			aAdd(aGrvSF2, {xCabec[nA][2], Eval(bTag)})
												
			If  !( Empty(cMensagem) )  //caso ocorra erro na execução do Eval(), irá gerar mensagem de erro.
				Break
			EndIf
		Next nA
				
		
		If  (Len(aGrvSF2) <= 0)
			cMensagem := "Problema para montar o Cabeçalho de venda!"
			Break
		EndIf
		
		
		//----------------------------------- Parcelas da Nota Fiscal -----------------------------------------------
		
		If Type("oXML:_vendas:_parcelas:_parcela") == "U"
			cMensagem := "Problema na estrutura do XML: não há itens no xml"
			Break
		EndIf
		
		
		aParcelas := GetXMLArr(oXML:_vendas:_parcelas:_parcela)
		nTam1 := Len(aParcelas)
		nTam2 := Len(xParcela)
		
		For nA := 1 to nTam1  //Parcelas
			
			aParcela := {}
			
			For nB := 1 to nTam2  //Tags
				
				If  (xParcela[nB][1] == "9")
					Loop
				EndIf
				
				bTag := &('{|nX, oParcela| ' + xParcela[nB][2] + '}')
				
				aAdd(aParcela, Eval(bTag, nA, aParcelas[nA]))
				
				If  !( Empty(cMensagem) )  //caso ocorra erro na execução do Eval(), irá gerar mensagem de erro.
					Break
				EndIf
				
			Next nB
			
			If  (Len(aParcela) <= 0)
				cMensagem := "Problema para montar as parcelas de venda!"
				Break
			EndIf
			
			AADD(aGrvParc, aParcela)
			
		Next nA
		
		lCan := SmCanCupom(cCupom, @cSucesso, nPosCanc, cNumECF, cData, aGrvSD2)
		
		If !lCan
			//----------------------------------- Executa o faturamento -----------------------------------------------

			CONOUT("CCUPOM: "+cCupom)
			cNumero := Space(9)
			If  M4M010F(cSerie, @cNumero, aGrvSF2, aGrvSD2, aGrvSC9, lRecVenc, .T., aGrvCalc, aGrvSDE, @oObjClass, lInterface, @aErrorMsg,, @aNotas, .T./*lAutoProc*/, aGrvParc)
				cSucesso := "Nota Fiscal: " + cNumero + " - " + cSerie
				ConOut("SmIPDV534: Nota Fiscal: " + cNumero + " - " + cSerie)
			Else
				cMensagem := "Erro: " + Alltrim(aErrorMsg[6]) + " : " + Alltrim(aErrorMsg[7])
				Break
			EndIf
			
			//É necessário verificar novamente se o documento veio como cancelado do Vitrine,
			//pois antes o documento ainda não havia sido incluido
			If cCancelado == "S"
				If SmCanCupom(cCupom, , nPosCanc, cNumECF, cData, aGrvSD2)
					cSucesso := "Cupom Cancelado"
				Else
					cSucesso:= "Não foi possivel cancelar o cupom"
				EndIf
			Else
				cSucesso := "Sucesso"
			EndIf
		EndIf
		
	EndIf
	If lCan .And. cCancelado == "S"
		cSucesso := "Cupom Cancelado"
	EndIf
End Sequence

RestArea( aArea )

Return Empty(cMensagem)


Static Function SM530VErro(oErro, cMensagem)
	
	Default oErro     := nil
	Default cMensagem := ""
	
	Begin Sequence
		
		If  (ValType(oErro) != "O") .Or. (oErro:gencode <= 0)
			cMensagem := "Processo de geracao da intermediaria de exportacao interrompido por erro desconhecido!"
			Break
		EndIf
		
		cMensagem += "CODIGO DO ERRO:" + oErro:ERRORSTACK + CRLF        //
		cMensagem += "DESCRICAO DO ERRO:" + oErro:DESCRIPTION              //
		
	End Sequence

	Alert(cMensagem)
Return Nil



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Sm530Log  º Autor ³ Antonio C Ferreira º Data ³  16/10/14  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Log de erro da integracao                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TOTVS S/A                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

STATIC Function Sm530Log(cIntermediaria, cEntidade, cAlias, nIndice, cMensagem)
	
	Local aArea     := GetArea()
	Local cLogErro  := ""
	Local cVChave   := (cAlias)->( &(IndexKey(nIndice)) )
	
	ConOut("SmIPDV530: Sm530Log: Mensagem: " + cMensagem)
	
	ChkFile("SZV")
	
	Begin Sequence
		
		DbSelectArea("SZV")
		DbSetOrder(2) //ZV_FILIAL+ZV_STATUS+ZV_TABELA+ZV_VCHAVE
		
		If  DbSeek(xFilial("SZV")+"1"+cAlias+cVChave)
			Conout("...")
			Conout("SmIPDV530: Sm530Log: " + "Log encontrado e não gerado novamente na SZV...")     //
			ConOut(cMensagem)
			Conout("...")
		EndIf
		
		DbSetOrder(1) //ZV_FILIAL+ZV_CODIGO
		
		Conout("...")
		ConOut(cMensagem)
		Conout("...")
		
		cLogErro  := GetSX8Num("SZV","ZV_CODIGO")
		ConfirmSX8()
		
		SZV->( RecLock("SZV", .T.) )    //Gera o log de erro da exportacao.
		SZV->ZV_FILIAL  := xFilial("SZV")
		SZV->ZV_STATUS  := "1"  //Pendente
		SZV->ZV_CODIGO  := cLogErro
		SZV->ZV_INTERME := cIntermediaria
		SZV->ZV_DATA    := Date()
		SZV->ZV_HORA    := Time()
		SZV->ZV_ENTIDAD := cEntidade
		SZV->ZV_TABELA  := cAlias
		SZV->ZV_INDICE  := nIndice
		SZV->ZV_VCHAVE  := cVChave
		SZV->ZV_MENSAG  := cMensagem
		SZV->( MsUnLock() )
		
		If  !( Empty(cIntermediaria) )
			SZU->( SoftLock("SZU") )     //Trava o registro novamente para gravar log de erro
			SZU->ZU_STATUS  := "9"       //Erro
			SZU->ZU_LOGERRO := cLogErro  //Relaciona o log de erro na intermediaria.
			SZU->ZU_DPROCES := Date()
			SZU->ZU_HPROCES := Time()
			SZU->( MsUnLock() )
		EndIf
		
	End Sequence
	
	RestArea(aArea)
	
Return .T.


STATIC Function Sm530Confirma(cEntidade, cToken, oWS, cIntermediaria, cImpID, cStatus, cMensagem)
	
	Local cMsg := ""
	
	//Confirma no SaaS a importacao do cadastro.
	oWS:cCodigo        := cEntidade
	oWS:cToken         := cToken
	oWS:cIntermediaria := cImpID     //Intermediaria do SaaS
	oWS:cStatus        := cStatus    //1=Ok;9=Erro
	oWS:cMensagem      := cMensagem
	
	If  !( oWS:ConfirmarDados() )
		cMsg := "Problema para confirmar a importacao! Intermediaria: " + cIntermediaria + CRLF
		cMsg += SmWSCError()
		
		ConOut("...")
		ConOut("SmIPDV530: " + cMsg)
		ConOut("...")
	EndIf
	
Return .T.

Function SmIntrPDV()
	
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GetXmlArr
Retorna um array contendo o Nó passado por parâmetro. Caso o nó já seja um array, retorna ele mesmo

@param xNode nó a analisar

@return Um array com nós de xml
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetXMLArr(xNode)
Return Iif(VALTYPE(xNode) == "A",	xNode, { xNode })

//-------------------------------------------------------------------
/*/{Protheus.doc} SmGetPerg
Retorna conteudo do pergunte solicitado
@param cPerg, nome do pergunte
@param nPos, numero do mv desejado

@return conteudo do pergunte
@author janaina.jesus
@since 15/01/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function SmGetPerg(cPerg, nPos)
	Local cMVName := "MV_PAR" + Padl(nPos, 2, "0")
	
	Pergunte(cPerg, .F.)
	
Return  &cMVName

/*/{Protheus.doc} SmCanCupom
Efetua o cancelamento do cupom
@param cCupom, número do cupom cancelado
@param cMensagem, mensagem para o logger

@return lRet, retonra se encontrou a nota e cancelou
@author janaina.jesus
@since 05/02/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function SmCanCupom (cCupom, cSucesso, nPosCanc, cNumECF, cData, aItens)
Local aAreas      := GetAreas({"SF2", "SD2"})
Local lRet       := .F.
Local bTag1		 := NIL
Local nX         := 0
Local lAux       := .T.

DbSelectArea("SF2") //Documento de Saída
DbSetOrder(10) //F2_FILIAL+F2_CUPOM

Default nPosCanc  := 10
Default cNumECF   := ""
Default cData     := ""

//Esse primeiro If apenas verifica se a venda ja existe. No primeiro momento não temos os itens do XML lidos ainda.
If DbSeek(SF2->(xFilial("SF2")+Padr(cCupom, TamSX3("F2_CUPOM")[1]))+cData+Padr(cNumECF, TamSX3("F2_NUMECF")[1]))
	lRet := .T.
//Segundo If criado devido a uma mudança de versão. Como antes dessa atualização a chave não era completa (era composta
//apenas por numero de cupom, e hoje é composta por cupom + dt emissao + num ECF), para garantir que não estamos duplicando
//a venda, verificamos algumas informações do documento, como codigo do produto, numero de itens, valor, e quantidade. 
ElseIf !Empty(aItens) .And. !Empty(cNumECF) ;
	.And. DbSeek(SF2->(xFilial("SF2")+Padr(cCupom, TamSX3("F2_CUPOM")[1]))+cData + Padr("", TamSX3("F2_NUMECF")[1]))
	//Se houver naquela data um registro daquela filial, com aquele cupom e com numecf em branco
	//É preciso validar os itens para ter certeza que se trata do cupom desejado
	//Não é possível que haja na mesma data duas notas do mesmo cupom pois o Sistema não permitia
	//
	DbSelectArea("SD2")
	DbSetOrder(1)
	
	nX := 0
	If SD2->(DbSeek(xFilial("SD2") + SF2->(F2_DOC + F2_SERIE + F2_PESSOA + F2_TIPO)))
		lAux := .T.
		While !SD2->(Eof()) ;
			.And. SD2->D2_FILIAL = xFilial("SD2") ;
			.And. SD2->D2_DOC = SF2->F2_DOC ;
			.And. SD2->D2_SERIE = SF2->F2_SERIE ;
			.And. SD2->D2_PESSOA = SF2->F2_PESSOA ;
			.And. SD2->D2_TIPO = SF2->F2_TIPO
			//
			nX++
			If Len(aItens) < nX
				lAux := .F.
				Exit //A nota recebida tem menos itens que a nota que está no banco
			ElseIf !(aItens[nX,aScan(aItens[nX], { |c| c[1] == "D2_QUANT" }),2] == SD2->D2_QUANT .And. ;
				AllTrim(aItens[nX,aScan(aItens[nX], { |c| c[1] == "D2_CODPROD" }),2]) == AllTrim(SD2->D2_CODPROD) .And. ;
				aItens[nX,aScan(aItens[nX], { |c| c[1] == "D2_PRCUNI" }),2] == SD2->D2_PRCUNI)
				//
				lAux := .F.
				Exit //O item nX da nota do banco não bate com o da nota recebida
			EndIf
			SD2->(dbSkip())
		EndDo
		//Só é verdade se todos os itens bateram e a quantidade de itens do banco for igual a do aItens
		lRet := (lAux .And. Len(aItens) == nX)
	EndIf
EndIf

If lRet
	bTag1 := &('{|| ' + xCabec[nPosCanc][3] + '}')
	If Eval(bTag1) == "S" .And. SF2->F2_STATUS == "1" //Verifica se o cupom foi cancelado
		If SmCanPDV()
			cSucesso := "Cupom Cancelado" 
		Else
			cSucesso := "Não foi possivel efetuar o cancelamento do cupom. Efetue o cancelamento manualmente do documento. " + SF2->F2_SERIE + " - " + SF2->F2_DOC 
		EndIf	
	Else
		cSucesso:= "Cupom " + cCupom + " já existente e/ou cancelado. " + SF2->F2_SERIE + " - " + SF2->F2_DOC
	EndIf
EndIf

RestAreas(aAreas)

Return lRet

/*/{Protheus.doc} SmCanPDV
Efetua o cancelamento do cupom

@return lRet, retonra se encontrou a nota e cancelou
@author janaina.jesus
@since 09/02/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function SmCanPDV()
	Local lRet	
	Local nRet       := 0
	Local oModel     := FwLoadModel("SM4M030")
						
	PRIVATE aNFBasRet := {}					
	
	PRIVATE aNFVRetIR := {}
	
	PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
	PRIVATE aColsSDE := {}
	
	Private bDoRefresh := {||}
	Private bGDRefresh := {|| (oView:Refresh()) }		// Efetua o Refresh da GetDados
	Private bRefresh   := {|| (A030Refresh()),Eval(bDoRefresh)}	//Efetua o Refresh da NF
	Private bListRefresh	
	
	//Carrega variaveis com a definicao default dos tipos de titulos financeiro
	PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI	
	Private lRps            := .F.
	Private lShowView 		:= .F. //Para não exibir controles visuais
	Private lCancel        := .T.

	CarTpTit()
	
	oModel:SetOperation( MODEL_OPERATION_DELETE )
		
	oModel:Activate() //Antes de atribuirmos os valores dos campos temos que ativar o modelo
		
	If (lRet:= oModel:Vlddata())		
		lRet:= oModel:CommitData()
		If lRet
			CancSF2()
		EndIf
	EndIf

Return lRet

/*/{Protheus.doc} SmIPDV535
Rotina para geracao de Movimentação Bancária no processo de integração PDV.

@author Edilson Cruz
@since 30/03/2015
@version 1.0
/*/

Function SmIPDV535(cVChave, cMensagem, cSucesso, cEnti)
	
	Local aArea      := GetArea()
	
	Local nA         := 0
	Local nB         := 0
	Local nZ			:= 0
	Local nTam       := 0
	
	Local aAux			:= {}
	Local aGrvCabec	:= {}
	Local aGrvOrigem	:= {}
	Local aGrvDestino	:= {}
	
	Local cErro      := ""
	Local cAviso     := ""
	Local oAux

	Static xEntidade  := "xxx"
	Static xCabec     := {}
	Static xOrigem	:= {}
	Static xDestino 	:= {}
	Static xAux		:= {}
	
	Private oXML       := nil
	
	Private INCLUI := .T.
	Private ALTERA := .F.
	
	Pergunte("IMP_NF",.F.)
	
	DbSelectArea("SZT")  //Campos De/Para da Configuracao de importacao
	DbSetOrder(1)  //ZT_FILIAL+ZT_ENTIDAD+ZT_SUBENTI+ZT_ORDEM
	
	DbSelectArea("SZS")  //Configuracao de importacao
	DbSetOrder(2)  //ZS_FILIAL+ZS_CODIGO
	
	cSucesso := ""
	
	Begin Sequence
		
		If  !( SZS->( DbSeek(xFilial("SZS")+SZU->ZU_ENTIDAD) ) )
			cMensagem := "Entidade nao encontrada na tabela de configuração! Entidade: " + SZU->ZU_ENTIDAD
			Break
		EndIf
		
		If  !( SZT->( DbSeek(xFilial("SZT")+SZU->ZU_ENTIDAD) ) )
			cMensagem := "Entidade nao encontrada na tabela de configuração! Entidade: " + SZU->ZU_ENTIDAD
			Break
		EndIf
		
		If  (xEntidade != SZU->ZU_ENTIDAD)
			
			DbSelectArea("SZT")
			
			xCabec   := {}
			xOrigem	:= {}
			xDestino	:= {}
			
			Do  While !( Eof() ) .And. (ZT_FILIAL+ZT_ENTIDAD == xFilial("SZT")+SZU->ZU_ENTIDAD)
			
			If  (ZT_SUBENTI == "CAB") //Cabecalho
				
				aadd(xCabec, {ZT_TPCAMPO, Alltrim(ZT_FCAMPO), Alltrim(ZT_UTAG)})
				
			ElseIf (ZT_SUBENTI == "ORI") //Origem
				
				aadd(xOrigem, {ZT_TPCAMPO, Alltrim(ZT_FCAMPO), Alltrim(ZT_UTAG)})
				
			ElseIf (ZT_SUBENTI == "DES") //Destino
				
				aadd(xDestino, {ZT_TPCAMPO, Alltrim(ZT_FCAMPO), Alltrim(ZT_UTAG)})
				
			EndIf
			
			DbSkip()
		EndDo
		
		xEntidade := SZU->ZU_ENTIDAD
	EndIf
	
	//----------------------------- Leitura do XML para o objeto oXML ----------------------------------------
	
	oXML := XMLParser(Alltrim(SZU->ZU_XML),"_", @cErro, @cAviso)
	
	If  !( Empty(cErro) ) .Or. !( Empty(cAviso) )
		cMensagem := "Problema na estrutura do XML: Erro: " + cErro + " / Aviso: " + cAviso
		Break
	EndIf
	
	If Type("oXML:_movbancaria:_cabecalho") == "U"
		cMensagem := "Problema na estrutura do XML: Não há cabeçalho."
		Break
	EndIf
	
	If Type("oXML:_movbancaria:_origem") == "U"
		cMensagem := "Problema na estrutura do XML: Não há origem."
		Break
	EndIf
	
	If Type("oXML:_movbancaria:_destino") == "U"
		cMensagem := "Problema na estrutura do XML: Não há destino."
		Break
	EndIf
	
	For nZ := 1 to 3
		If nZ = 1
			aAuxXml := GetXMLArr(oXML:_movbancaria:_cabecalho)
			nTam2 := Len(xCabec)
			xAux	:= xCabec
		Elseif nZ = 2
			aAuxXml := GetXMLArr(oXML:_movbancaria:_origem)
			nTam2	:= Len(xOrigem)
			xAux	:= xOrigem
		Elseif nZ = 3
			aAuxXml := GetXMLArr(oXML:_movbancaria:_destino)
			nTam2	:= Len(xDestino)
			xAux	:= xDestino
		EndIf
		nTam1 := Len(aAuxXML)
		
		For nA := 1 to nTam1  //Cabeçalho
			oAux := aAuxXml[nA]
			cAux := StrZero(nA,3)
			aAux := {}
			
			For nB := 1 to nTam2  //Tags
				
				If  (xAux[nB][1] == "9")
					Loop
				EndIf
				
				bTag := &('{|nX, xAux, oAux| ' + xAux[nB][3] + '}')
				
				Eval(bTag, nA, cAux, oAux)
				
				aAdd(aAux, {xAux[nB][2], Eval(bTag, nA, cAux, oAux)})
				
				If  !( Empty(cMensagem) )  //caso ocorra erro na execução do Eval(), irá gerar mensagem de erro.
					Break
				EndIf
				
			Next nB
			
			If  (Len(aAux) <= 0)
				cMensagem := "Problema para montar os dados!"
				Break
			EndIf
			
			If nZ = 1
				AADD(aGrvCabec, aAux)
			Elseif nZ = 2
				AADD(aGrvOrigem, aAux)
			Elseif nZ = 3
				AADD(aGrvDestino, aAux)
			EndIf
			
		Next nA
	
	Next nZ
	
		//-------------------------------------- Validações -----------------------------------------------

	aGrvOrigem[1][1][2] := PadR(aGrvOrigem[1][1][2],TamSX3("E8_BANCO")[1])
	aGrvOrigem[1][2][2] := PadR(aGrvOrigem[1][2][2],TamSX3("E8_AGENCIA")[1])
	aGrvOrigem[1][3][2] := PadR(aGrvOrigem[1][3][2],TamSX3("E8_CONTA")[1])

	aGrvDestino[1][1][2] := PadR(aGrvDestino[1][1][2],TamSX3("E8_BANCO")[1])
	aGrvDestino[1][2][2] := PadR(aGrvDestino[1][2][2],TamSX3("E8_AGENCIA")[1])
	aGrvDestino[1][3][2] := PadR(aGrvDestino[1][3][2],TamSX3("E8_CONTA")[1])
	
	If Empty(aGrvOrigem[1][4][2])
		aGrvOrigem[1][4][2] := GetMv("MV_PDVCATO",,"")
	EndIf
	
	If Empty(aGrvDestino[1][4][2])
		aGrvDestino[1][4][2] := GetMv("MV_PDVCATD",,"")
	EndIf	
	

	// Ver se registro existe na SA6
	//DbSelectArea("SA6")	//Banco
	SA6->(DbSetOrder(1)) //A6_FILIAL+A6_BANCO+A6_AGENCIA+A6_CONTA
	If !(aGrvCabec[1][1][2]>="1" .AND. aGrvCabec[1][1][2]<="4")  //Tipo de Transferência
		lOk := .F.
		cMensagem := "Tipo de transferência inválido!"
		Break
	Elseif !SA6->(DbSeek(xFilial("SA6")+aGrvOrigem[1][1][2]+aGrvOrigem[1][2][2]+aGrvOrigem[1][3][2] ))
		lOk := .F.
		cMensagem := "Banco/Agência/Conta de origem não cadastrada!"
		Break
	Elseif !SA6->(DbSeek(xFilial("SA6")+aGrvDestino[1][1][2]+aGrvDestino[1][2][2]+aGrvDestino[1][3][2] ))
		lOk := .F.
		cMensagem := "Banco/Agência/Conta de destino não cadastrada!"
		Break
	Elseif Empty(Len(aGrvCabec[1][4][2]))
		lOk := .F.
		cMensagem := "Número do documento não preenchido!"
		Break
	Else
			//Categoria
		SED->(DbSetOrder(1)) //ED_FILIAL+ED_CODIGO//Codigo
		If !SED->(DbSeek(xFilial("SED")+aGrvOrigem[1][4][2]))
			lOk := .F.
			cMensagem := "Categoria de origem não cadastrada!"
			Break
		ElseIf !SED->(DbSeek(xFilial("SED")+aGrvDestino[1][4][2]))
			lOk := .F.
			cMensagem := "Categoria de destino não cadastrada!"
			Break
		EndIf 
	EndIf
	
	
		//------------------------------ Executa a movimentação bancária -----------------------------------------------

	If Empty(cMensagem) 
		lOk := M030Trans("SE5",0,0,.F.,@cMensagem,;
									{aGrvOrigem[1][1][2],;	//Banco origem
									aGrvDestino[1][1][2],;	//Banco destino
									aGrvOrigem[1][2][2],;	//Agência origem
									aGrvDestino[1][2][2],;	//Agência destino
									aGrvOrigem[1][3][2],;	//Conta origem
									aGrvDestino[1][3][2],;	//Conta destino
									aGrvOrigem[1][4][2],;	//Categoria origem
									aGrvDestino[1][4][2],;	//Categoria destino
									aGrvCabec[1][1][2],;		//Tipo de transferência
									aGrvCabec[1][2][2],;		//Histórico
									aGrvCabec[1][3][2],;		//Valor
									aGrvCabec[1][4][2],;		//Documento (número)
									aGrvCabec[1][5][2]})		//Data da movimentação
										
		If !lOk .AND. Empty(cMensagem)
			cMensagem := "Erro na gravação da movimentação bancária"
		EndIf
	EndIf										

End Sequence

RestArea( aArea )

Return Empty(cMensagem)

/*/{Protheus.doc} SmXmlText
Função que verifica se a tag existe.

@author janaina.jesus
@since 15/07/2016
@version 1.0
/*/

Function SmXmlText(oParent, cTag, cDefault)
Local uTagTmp := XmlChildEx(oParent, UPPER(cTag))
Local cRet    := cDefault

IF !Empty(uTagTmp)
	cRet := uTagTmp:Text
EndIf

//Verifica o tipo de venda enviada pelo PDV
If UPPER(Alltrim(cRet)) == "ECF"
	cRet:= "1"
ElseIf UPPER(Alltrim(cRet)) == "SAT"
	cRet:= "2"
ElseIf UPPER(Alltrim(cRet)) == "NFCE"
	cRet:= "3"
EndIf
Return cRet