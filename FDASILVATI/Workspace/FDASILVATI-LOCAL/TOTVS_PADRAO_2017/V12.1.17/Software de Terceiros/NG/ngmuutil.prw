#INCLUDE "PROTHEUS.CH"
#INCLUDE "NGMUCH.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} NGMURetIns
Retorna codigo do produto para um determinado insumo e realiza os
tratamentos necessarios para integracao com backoffice.

@param cTipSTL tipo de insumo (TL_TIPOREG)
@param cCodSTL codigo do insumo (TL_CODIGO)
@author Felipe Nathan Welter
@author Hugo Rizzo Pereira
@since 18/07/12
@version MP11
@return cProduto Codigo do Produto.
/*/
//---------------------------------------------------------------------
Function NGMURetIns(cTipSTL, cCodSTL)

	Local cProduto := ""
	Local cRefer, cAlias, cField, cValInt, cValExt

	Do Case
		Case cTipSTL == "P" // Insumo Produto

			cProduto := cCodSTL

		Case cTipSTL == "T" // Terceiros

			cProduto := GetMv("MV_PRODTER") // Produto Terceiros
			cProduto := cProduto+Space(Len(SB1->B1_COD)-Len(cProduto))

		Case cTipSTL == "F" // Ferramenta

			cProduto := GetMv("MV_PRODFER") // Produto Ferramente
			cProduto := cProduto+Space(Len(SB1->B1_COD)-Len(cProduto))

		Case cTipSTL == "M" // Mao-de-obra

			If ST1->(dbSeek(xFilial('ST1')+AllTrim(cCodSTL), .F.))
				cProduto := 'MOD'+ST1->T1_CCUSTO // Produto Mao-de-Obra
				cProduto := cProduto+Space(Len(SB1->B1_COD)-Len(cProduto))
			EndIf

			/*o backoffice Protheus tem de se responsabilizar de incluir produtos no padrao MOD+CC
			  atraves da identificacao de alguma flag na mensagem unica. enquanto nao esta disponivel
			  usamos como artificio o de-para do campo B1_TIPO (escolhido de forma aleatoria) que deve
			  ser cadastrado manualmente na implantacao: caso haja um B1_TIPO para o produto MOD+CC enviamos
			  o produto associado a essa chave, caso nao haja enviamos o proprio codigo MOD+CC, esperando
			  que o mesmo ja tenha sido cadastrado no backoffice do outro sistema.
			*/
			cRefer  := "PROTHEUS"
			cAlias  := "ST1"
			cField  := "T1_CCUSTO"
			cValInt := cProduto
			cValExt := RTrim(CFGA070Ext( cRefer, cAlias, cField, cValInt ))

			If !Empty(cValExt)
				cProduto := cValExt
			EndIf

		OtherWise
			cProduto := ""
	EndCase

Return cProduto

//---------------------------------------------------------------------
/*/{Protheus.doc} NGMUAtuCus
Atualiza o custo dos insumos (e da OS).

@param cOrdem OS para atualizar
@param lSB2 atualiza os custos da SB2 antes de calcular (def: .F.)
@author Felipe Nathan Welter
@since 26/02/13
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Function NGMUAtuCus(cOrdem,lSB2)

	Local aArea := GetArea()
	Local aAreaSTJ := STJ->(GetArea())
	Local aAreaSTL := STL->(GetArea())
	Local aAreaSD3 := SD3->(GetArea())

	Local nTER := nTRO := nSUB := nFER := nMDO := nAPO := 0
	Local lCustFer  := NGCADICBASE("TJ_CUSTFER","A","STJ",.F.)
	Local lRet := .F.

	Default lSB2 := .F.

	dbSelectArea("STJ")
	dbSetOrder(01)
	If dbSeek(xFilial("STJ")+cOrdem)

		dbSelectArea("STL")
		dbSetOrder(01)
		dbSeek(xFilial("STL")+STJ->TJ_ORDEM)
		While STL->(!Eof()) .And. STL->TL_FILIAL == xFilial("STL") .And. STL->TL_ORDEM == STJ->TJ_ORDEM

			//atualiza saldos e custos do produto
			If lSB2
				NGMUStoLvl(STL->TL_CODIGO, STL->TL_LOCAL)
			EndIf

			//calcula o custo do insumo
			RecLock("STL",.F.)
			STL->TL_CUSTO := NGCALCUSTI(STL->TL_CODIGO,STL->TL_TIPOREG,STL->TL_QUANTID,STL->TL_LOCAL,;
												  STL->TL_TIPOHOR,/*cEmp*/,/*cFil*/,STL->TL_QUANREC)
			MsUnLock("STL")

			If Val(STL->TL_SEQRELA) > 0

				//atualiza movimentacao no estoque do Protheus (caso haja).
				//nesse caso o estoque Protheus nao eh usado como origem dos custos,
				//mas algumas funcoes podem utiliza-lo, entao eh bom manter atualizado tambem.
				If !Empty(STL->TL_NUMSEQ)
					dbSelectArea("SD3")
					dbSetOrder(04)
					If dbSeek(xFilial("SD3")+STL->TL_NUMSEQ)
						RecLock("SD3",.F.)
						SD3->D3_CUSTO1 := STL->TL_CUSTO
						MsUnLock("SD3")
					EndIf
				EndIf

				If STL->TL_TIPOREG == "T"
					nTER := nTER + stl->tl_custo
				ElseIf STL->TL_TIPOREG == "P"
					If STL->TL_DESTINO == "T"
						nTRO := nTRO + stl->tl_custo
					ElseIf STL->TL_DESTINO == "S"
						nSUB := nSUB + stl->tl_custo
					Else
						nAPO := nAPO + stl->tl_custo
					EndIf
				ElseIf STL->TL_TIPOREG == "F"
					nFER := nFER + stl->tl_custo
				ElseIf STL->TL_TIPOREG == "M"
					nMDO := nMDO + stl->tl_custo
				EndIf

			EndIf

			STL->(dbSkip())
		EndDo

		//atualiza os custos da ordem de servico
		RecLock("STJ",.F.)
		STJ->TJ_CUSTMDO := nMDO
		STJ->TJ_CUSTMAT := nTRO
		STJ->TJ_CUSTMAA := nAPO
		STJ->TJ_CUSTMAS := nSUB
		STJ->TJ_CUSTTER := nTER
		If lCustFer
			STJ->TJ_CUSTFER := nFER
		EndIf
		MsUnLock("STJ")

		lRet := .T.

	EndIf

	RestArea(aAreaSD3)
	RestArea(aAreaSTL)
	RestArea(aAreaSTJ)
	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} NGMUError
Busca e concatena os motivos dos problemas apresentados pela mensagem unica

@param xListOfMsg	Objeto do XML que contem o retorno do outro sistema integrado

@author  Lucas Guszak
@version P11
@since   01/10/2014
/*/
//-------------------------------------------------------------------
Function NGMUError( xListOfMsg )

	Local nX := 0
	Local cMotivoUTF := ''
	Local cMotivo := ''

	If ValType(xListOfMsg) == "A"
		For nX := 1 To Len(xListOfMsg)
			If ValType(xListOfMsg[nX]:_Message:Text) <> "U"
			    cMotivoUTF := EncodeUTF8(xListOfMsg[nX]:_Message:Text)
			    cMotivo	 += CRLF + '- ' + DecodeUTF8( cMotivoUTF )
			EndIf
		Next nX
	Else
		If ValType(xListOfMsg:Text) <> "U"
			cMotivoUTF	:= EncodeUTF8( xListOfMsg:Text )
			cMotivo	+= DecodeUTF8( cMotivoUTF )
		EndIf
	EndIf

Return cMotivo
//--------------------------------------------------------------------
/*/{Protheus.doc} NGMUValRes
Função responsavel por unificar a verificação de envio
e recebimento de Mensagem Unica, tratando a mensagem de erro.

@param oXmlMU	, Object	, Objeto que contêm o xml que foi retornado.
@param cTitle	, Caracter	, Titulo que erro que será apresentado.

@author  Maicon André Pinheiro
@since   27/02/2018
@version P12

@return aXml, Array, Contêm os valores para retorno:
    -> aXml[1] = Valor .T. se for "OK" e .F. caso seja "ERROR"
    -> aXml[2] = Mensagem que será apresentada.
/*/
//--------------------------------------------------------------------
Function NGMUValRes(oXmlMU,cTitle)

	Local cObs	:= ""
	Local xObj	:= ""
	Local aXml := {}

		AADD( aXml , ( "ERROR" <> Upper(oXmlMU:_TOTVSMESSAGE:_RESPONSEMESSAGE:_PROCESSINGINFORMATION:_STATUS:Text) ) )
		If !aXml[1] //Caso seja "ERROR"
			cObs := cTitle + CRLF
			cObs += STR0031 //"Motivo: "
			xObj := oXmlMU:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message
			cObs += NGMUError(xObj)
			AADD( aXml , cObs )

			MsgAlert(cObs+CRLF+STR0007,STR0008)

		EndIf

Return aXml