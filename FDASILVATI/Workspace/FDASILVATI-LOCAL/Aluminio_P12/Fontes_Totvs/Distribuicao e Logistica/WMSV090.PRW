#INCLUDE "WMSV090.CH"  
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APVT100.CH"

#DEFINE WMSV09001 "WMSV09001"
#DEFINE WMSV09002 "WMSV09002"
#DEFINE WMSV09003 "WMSV09003"
#DEFINE WMSV09004 "WMSV09004"
#DEFINE WMSV09005 "WMSV09005"
#DEFINE WMSV09006 "WMSV09006"
#DEFINE WMSV09007 "WMSV09007"
#DEFINE WMSV09008 "WMSV09008"
#DEFINE WMSV09009 "WMSV09009"
#DEFINE WMSV09010 "WMSV09010"
#DEFINE WMSV09011 "WMSV09011"
#DEFINE WMSV09012 "WMSV09012"
#DEFINE WMSV09013 "WMSV09013"
#DEFINE WMSV09014 "WMSV09014"
#DEFINE WMSV09015 "WMSV09015"
#DEFINE WMSV09016 "WMSV09016"
//------------------------------------------------------------
/*/{Protheus.doc} WMSV095
Conferencia de recebimento de documentos de entrada.
@author alexsander.correa
@since 01/04/2015
@version 1.0
/*/
//------------------------------------------------------------
Function WMSV090()
Local cKey09    := VtDescKey(09)
Local cKey15    := VtDescKey(15)
Local cKey24    := VtDescKey(24)
Local bkey09    := VTSetKey(09)
Local bkey15    := VTSetKey(15)
Local bkey24    := VTSetKey(24)
Local lRet      := .T.
Local aEmbarque := {}
Local cEmbarque := Space(Len(DCZ->DCZ_EMBARQ))
Local lWmsCRD := SuperGetMV("MV_WMSCRD",.F.,.F.)

	If !IntWMS() .And. !lWmsCRD
		WMSVTAviso(WMSV09015,STR0034) // Permitida utilização somente com Integração com o WMS (MV_INTWMS) ou integração com a conferência de recebimento WMS (MV_WMSCRD)!
		Return
	EndIf
	
	While .T.	
		cEmbarque := Space(Len(DCZ->DCZ_EMBARQ))
		VtClear()
		WMSVTCabec(STR0001,.F.,.F.,.T.) // Conferência
		@ 01,00  VTSay STR0036 //Recebimento: 
		@ 02, 00 VTGet cEmbarque Valid VldEmb(@cEmbarque)
		VTRead()
		If VTLastKey() == 27
			Exit
		EndIf
		If Empty(cEmbarque)
			LoadCofRec(@aEmbarque)
			If Empty(aEmbarque)
				WMSVTAviso(WMSV09001,STR0002) // Não existem conferências de recebimento pendentes para execução.
				VtKeyboard(Chr(20))
				lRet := .F.
				Exit
			Else
				VtClearBuffer()
				WMSVTCabec(STR0001,.F.,.F.,.T.) // Conferência
				nPos:=VTaBrowse(1,,,,{STR0003},aEmbarque,{20}) // Recebimento
	
				If VTLastKey() == 27
					Exit
				EndIf
				cEmbarque:= aEmbarque[nPos,1]
				// Atribui tecla de atalho para estorno
				VTSetKey(24,{|| CofPrdLot(cEmbarque,.T.)}, STR0004) // Estorno
			EndIf
		EndIf
		// Efetua a conferencia dos produtos deste embarque
		If lRet
			CofPrdLot(cEmbarque)
		EndIf
	EndDo
// Restaura as teclas de talhao
VTSetKey(09,bkey09,cKey09)
VTSetKey(15,bkey15,cKey15)
VTSetKey(24,bkey24,cKey24)
Return
/*--------------------------------------------------------------------------------
---LoadCofRec
---Monta embarques disponíveis para conferencia
---Alexsander Correa - 01/04/2015
---aEmbarque, Array (aEmbarque - codigo embarque, Caracter
                               - data geraçã0, Data)
----------------------------------------------------------------------------------*/
Static Function LoadCofRec(aEmbarque)
Local cQuery    := ""
Local cAliasDCW := GetNextAlias()
	aEmbarque := {}
	cQuery := "SELECT DCW_EMBARQ, DCW_DATGER"
	cQuery +=  " FROM "+RetSqlName("DCW")
	cQuery += " WHERE DCW_FILIAL = '"+xFilial('DCW')+"'"
	cQuery +=   " AND DCW_SITEMB IN ('1','3','4','5')"
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDCW,.F.,.T.)
	TCSetField(cAliasDCW,'DCW_DATGER','D',)
	While !(cAliasDCW)->( Eof() )
		Aadd(aEmbarque,{(cAliasDCW)->DCW_EMBARQ,DTOC((cAliasDCW)->DCW_DATGER)})
		(cAliasDCW)->( DBSkip() )
	EndDo
	(cAliasDCW)->( DBCloseArea() )
Return .T.
/*--------------------------------------------------------------------------------
---CofPrdLot
---Permite efetuar a conferência dos produtos de um processo
---até que o usuário escolha a opção de finalizar a conferência.
---Jackson Patrick Werka - 01/04/2015
---cEmbarque, character, (cEmbarque do conferencia de recebimento)
---lEstorno, Logico, (Indica se é estorno)
----------------------------------------------------------------------------------*/
Static Function CofPrdLot(cEmbarque,lEstorno)
Local aTelaAnt  := VTSave(00, 00, VTMaxRow(), VTMaxCol())
Local aTelaUMI  := {}
Local lWMSConf  := SuperGetMV('MV_WMSCONF',.F.,.F.)
Local cWmsUMI   := ""
Local cCodBar   := ""
Local cProduto  := ""
Local cPrdOri   := ""
Local cPrdAnt   := ""
Local cLoteCtl  := ""
Local cNumLote  := ""
Local nQtConf   := 0.00
Local cPictQt   := ""
Local cUM       := ""
Local cDscUM    := ""
Local aUNI      := {}
Local nItem     := 0.00
Local lEncerra  := .F.
Local lAbandona := .F.
Local lWmsNew   := SuperGetMv("MV_WMSNEW",.F.,.F.)
Local nAviso    := 0
Local cKey09    := VtDescKey(09)
Local cKey15    := VtDescKey(15)
// Ativa teclas de atalho
Local bkey09    := VTSetKey(9, {|| ShowPrdCof(cEmbarque)}, STR0016) // Produto
Local bkey15    := VTSetKey(15,{|| ShowOpeCof(cEmbarque)}, STR0014) // Operador
Local nPos      := 0
Local nLin      := 0
Local aTela     := {}
Local cAliasQry := ""
Local cAliasD11 := ""
Local nCont     := 0

Default lEstorno := .F.
	While !lEncerra .And. !lAbandona
		cCodBar   := Space(128)
		cProduto  := Space(Len(DCZ->DCZ_PROD))
		cPrdOri   := Space(Len(DCZ->DCZ_PRDORI))
		cLoteCtl  := Space(Len(DCZ->DCZ_LOTE))
		cNumLote  := Space(Len(DCZ->DCZ_SUBLOT))
		nQtConf   := 0.00
		nCont     := 0

		//   01234567890123456789
		// 0 ____Conferência_____
		// 1 Recebimento: 000000
		// 2 Informe o Produto
		// 3 PA1
		// 4 Informe o Lote
		// 5 AUTO000636
		// 6 Informe a Qtde
		// 7               240.00
		WMSVTCabec(STR0001+Iif(lEstorno,' '+STR0004,''),.F.,.F.,.T.) // Conferência
		@ 01,00  VtSay STR0003 + ': ' + cEmbarque // Recebimento
		@ 02,00  VTSay STR0005 // Informe o Produto
		@ 03,00  VtGet cCodBar Picture "@!" Valid ValidPrdLot(@cProduto,@cLoteCtl,@cNumLote,@nQtConf,@cCodBar)
		// Descricao do Produto com tamanho especifico.
		VtRead
		If VTLastKey()==27
			If !lEstorno
				nAviso := WMSVTAviso(WMSV09002,STR0010,{STR0012,STR0013}) // Deseja encerrar a conferencia? // Encerrar // Interromper
			Else
				Exit
			EndIf
			If nAviso == 1
				lEncerra := .T.
			ElseIf nAviso == 2
				lAbandona  := .T.
			Else
				Loop
			EndIf
		EndIf

		If !lEncerra .And. !lAbandona
			nLin := 4
	
			dbSelectArea('DCW')
			DCW->(dbSetOrder(1))//DCW_FILIAL+DCW_EMBARQ
			DCW->( dbSeek(xFilial('DCW')+cEmbarque) )

			// Se tiver espaço na tela suficiente ele mostra o sub-lote na mesma tela
			If Rastro(cProduto)
				@ nLin,00  VtSay STR0037 // Lote
				@ nLin++,06  VtGet cLoteCtl Picture "@!" When VTLastKey()==05 .Or. Empty(cLoteCtl) Valid !Empty(cLoteCtl)
			EndIf
			//Solicita lote apenas quando a conferência for de Pré-Nota
			If DCW->DCW_TPCONF == "2" .And. Rastro(cProduto,"S")
				@ nLin,00 VTSay STR0038 // Sub-Lote
				@ nLin++,10 VTGet cNumLote Picture "@!" When VTLastKey()==05 .Or. Empty(cNumLote) Valid !Empty(cNumLote)				
			EndIf
			VtRead
			
			If VTLastKey()==27
				Loop // Volta para o inicio do produto
			EndIf
		EndIf
		If !lEncerra .And. !lAbandona
			// Forca selecionar unidade de medida se informou produto diferente ou a cada leitura do codigo do produto
			If cProduto <> cPrdAnt .Or. lWMSConf
				//  Carrega unidade de medida, simbolo da unidade e quantidade na unidade
				WmsValUM(@Nil,;    // Quantidade movimento
						@cWmsUMI,;  // Unidade parametrizada
						cProduto)   // Produto

				//  Seleciona unidade de medida
				WmsSelUM(cWmsUMI,; // Unidade parametrizada
						@cUM,;      // Unidade medida reduzida
						@cDscUM,;   // Descrição unidade medida
						Nil,;       // Quantidade movimento
						@nItem,;    // Item seleção unidade
						@cPictQt,;  // Mascara unidade medida
						Nil,;       // Quantidade no item seleção unidade
						.T.,;       // Indica se é uma conferência
						STR0001,;   // Descrição da tarefa
						Nil,;       // Armazem
						Nil,;       // Endereço
						cProduto,;  // Produto Origem
						cProduto,;  // Produto
						cLoteCtl,;  // Lote
						cNumLote)   // sub-lote
				If (VTLastKey()==27)
					Loop
				EndIf
			EndIf
			cPrdAnt := cProduto
		EndIf
		If !lEncerra .And. !lAbandona
			cPrdOri := cProduto
			// Verificar se produto existe na DCY como produto e componente ao mesmo tempo
			cQuery := " SELECT DCY.DCY_PRDORI,"
			cQuery +=        " DCY.DCY_PROD,"
			cQuery +=        " DCY.DCY_LOTE,"
			cQuery +=        " DCY.DCY_SUBLOT"
			cQuery += " FROM "+RetSqlName('DCY')+" DCY"
			cQuery += " WHERE DCY.DCY_FILIAL = '"+xFilial('DCY')+"'"
			cQuery += " AND DCY.DCY_EMBARQ = '"+cEmbarque+"'"
			cQuery += " AND DCY.DCY_PROD = '"+cProduto+"'"
			cQuery += " AND DCY.DCY_LOTE = '"+cLoteCtl+"'"
			cQuery += " AND DCY.DCY_SUBLOT = '"+cNumLote+"'"
			cQuery += " AND DCY.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasQry := GetNextAlias()
			dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
			While (cAliasQry)->(!Eof())
				If (cAliasQry)->DCY_PRDORI <> (cAliasQry)->DCY_PROD
					cPrdOri := (cAliasQry)->DCY_PRDORI
				EndIf
				nCont++
				(cAliasQry)->(dbSkip())
			EndDo
			(cAliasQry)->(dbCloseArea())
			If lWmsNew .And. !lEstorno .And. nCont == 0 .And. cPrdOri == cProduto
				cQuery := "SELECT D11.D11_PRDORI"
				cQuery +=  " FROM "+RetSqlName("D11")+" D11"
				cQuery += " WHERE D11.D11_FILIAL = '"+xFilial("D11")+"'"
				cQuery +=   " AND D11.D11_PRDCMP = '"+cProduto+"'"
				cQuery +=   " AND D11.D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
				cAliasD11 := GetNextAlias()
				dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasD11,.F.,.T.)
				If (cAliasD11)->(!Eof())
					cPrdOri := (cAliasD11)->D11_PRDORI
					nCont   := 2
				EndIf
				(cAliasD11)->(dbCloseArea())
			EndIf 
			If nCont > 1
				If WMSVTAviso(WMSV09005,STR0032, {STR0016 ,STR0031}) == 1
					cPrdOri := cProduto
				EndIf
			EndIf
			If VTLastKey()==27
				Loop
			EndIf
			
			@ nLin++,00 VTSay PadR(STR0011+' '+cDscUM,VTMaxCol())
			@ nLin++,00 VTGet nQtConf Picture cPictQt When Empty(nQtConf) Valid ValidQtd(cEmbarque,__cUserID,cPrdOri,cProduto,cLoteCtl,cNumLote,@nQtConf,lEstorno,nItem)
			VTRead

			If VTLastKey()==27
				Loop
			EndIf
		EndIf
		// Somente grava a quantidade se o usuário não cancelar
		If !lEncerra .And. !lAbandona
			VTMsg(STR0033) // Processando...
			GravCofOpe(cEmbarque,__cUserID,cPrdOri,cProduto,cLoteCtl,cNumLote,nQtConf,lEstorno)
		EndIf
		// Se o usuário optou por encerrar, deve verificar se pode ser finalizado a conferência
		If lEncerra
			lEncerra := FinCofRec(cEmbarque)
		EndIf
		// Se for estorno, sai ao executar a primeira vez
		If lEstorno
			Exit
		EndIf
	EndDo
	// Restaura teclas
	VTSetKey(09,bkey09,cKey09)
	VTSetKey(15,bkey15,cKey15)
	VTRestore(00, 00, VTMaxRow(), VTMaxCol(), aTelaAnt)
Return
/*--------------------------------------------------------------------------------
---ShowPrdCof
---Apresenta produtos da conferencia
---Alexsander.Correa - 01/04/2015
---cEmbarque, character, (cEmbarque do conferencia de recebimento)
----------------------------------------------------------------------------------*/
Static Function ShowPrdCof(cEmbarque)
Local lRet     := .T.
Local aProduto := {}
Local aTelaAnt := VTSave(00, 00, VTMaxRow(), VTMaxCol())
	DCY->( dbSetOrder(1) )
	DCY->( dbSeek(xFilial('DCY')+cEmbarque) )
	While !DCY->( Eof() ) .And.;
			 DCY->DCY_FILIAL == xFilial('DCY') .And.;
			 DCY->DCY_EMBARQ == cEmbarque
		If QtdComp(DCY->DCY_QTCONF) > 0
			Aadd(aProduto,{IIf(DCY->DCY_QTORIG <> DCY->DCY_QTCONF,'*',' '),DCY->DCY_PROD,Posicione('SB1',1,xFilial('SB1')+DCY->DCY_PROD,'SB1->B1_DESC'),DCY->DCY_LOTE,DCY->DCY_SUBLOT,DCY->DCY_QTCONF})
			EndIf
			DCY->( dbSkip() )
	EndDo
	VtClearBuffer()
	WMSVTCabec(STR0001,.F.,.F.,.T.) // Produto
	nPos:=VTaBrowse(1,,,,{' ',STR0016,STR0017,STR0018,STR0019,STR0020},aProduto,{1,TamSx3("DCY_PROD")[1],30,TamSx3("DCY_LOTE")[1],TamSx3("DCY_SUBLOT")[1],11})//Produto|Descrição|Lote|Sub-Lote|Qtde Conferida
	VTKeyBoard(chr(20))
	VTRestore(00, 00, VTMaxRow(), VTMaxCol(), aTelaAnt)
Return lRet
/*--------------------------------------------------------------------------------
---ShowOpeCof
---Apresenta os operados dos produtos conferidos
---Alexsander.Correa - 01/04/2015
---cEmbarque, character, (cEmbarque do conferencia de recebimento)
----------------------------------------------------------------------------------*/
Static Function ShowOpeCof(cEmbarque)
Local lRet      := .T.
Local cQuery    := ""
Local cAliasDCZ := GetNextAlias()
Local aOperador := {}
Local aTelaAnt  := VTSave(00, 00, VTMaxRow(), VTMaxCol())
	// Movimento do SF1
	cQuery := " SELECT DISTINCT DCZ_OPER, DCD_NOMFUN "
	cQuery +=   " FROM "+RetSqlName("DCZ")+ " DCZ,"+RetSqlName("DCD")+" DCD"
	cQuery +=  " WHERE DCZ_FILIAL ='"+xFilial("DCZ")+"'"
	cQuery +=    " AND DCZ_EMBARQ = '" + cEmbarque +"'"
	cQuery +=    " AND DCZ.D_E_L_E_T_ = ' '"
	cQuery +=    " AND DCD_FILIAL = '"+xFilial("DCD")+"'"
	cQuery +=    " AND DCD_CODFUN = DCZ_OPER"
	cQuery +=    " AND DCD.D_E_L_E_T_ = ' '"
	cQuery +=  " ORDER BY DCZ_OPER"
	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDCZ,.F.,.T.)
	While !(cAliasDCZ)->( Eof() )
		AAdd(aOperador,{(cAliasDCZ)->DCZ_OPER,(cAliasDCZ)->DCD_NOMFUN})
		(cAliasDCZ)->( DBSkip() )
	EndDo
	(cAliasDCZ)->( DBCloseArea() )

	If Empty(aOperador)
		WMSVTAviso(WMSV09003,STR0030) // Nao foi realizada nenhuma conferencia por nenhum operador.
		VtKeyboard(Chr(20))
		lRet := .F.
	Else
		VtClearBuffer()
		WMSVTCabec(STR0001,.F.,.F.,.T.) // Conferência
		nPos:=VTaBrowse(1,,,,{STR0014,STR0015},aOperador,{TamSx3("DCZ_OPER")[1],30}) // Operador // Nome
		VTKeyBoard(chr(20))
	EndIf
	VTRestore(00, 00, VTMaxRow(), VTMaxCol(), aTelaAnt)
Return lRet
/*--------------------------------------------------------------------------------
---ValidPrdLot
---Valida o produto informado, verificando se o mesmo pertence a alguma
---distribuição de separação que está pendente ou em andamento
---Jackson Patrick Werka - 01/04/2015
---cProduto, character, (Produto informado)
---cLoteCtl, character, (Lote etiqueta)
---cNumLote, character, (Sub-lote etiqueta)
---nQtde, numerico, (Quantidade etiqueta)
---cCodBar, character, (Codigo de barras)
----------------------------------------------------------------------------------*/
Static Function ValidPrdLot(cProduto,cLoteCtl,cNumLote,nQtde,cCodBar)
Local lRet     := .T.
Local aTelaAnt := VTSave(00, 00, VTMaxRow(), VTMaxCol())
	lRet := !Empty(cCodBar)
	If lRet
		lRet := WMSValProd(Nil,@cProduto,@cLoteCtl,@cNumLote,@nQtde,@cCodBar)
	EndIf
	If lRet
		// Monta tela produto
		WmsMontPrd(Nil,;       // Unidade parametrizada
					.T.,;       // Indica se é uma conferência
					STR0001,;   // Descrição da tarefa
					Nil,;       // Armazem
					Nil,;       // Endereço
					cProduto,;  // Produto Origem
					cProduto,;  // Produto
					cLoteCtl,;  // Lote
					cNumLote)   // sub-lote
	EndIf
	VTRestore(00, 00, VTMaxRow(), VTMaxCol(), aTelaAnt)
Return lRet
/*--------------------------------------------------------------------------------
---ValidQtd
---Valida a digitação da quantidade
---Alexsander.Correa - 01/04/2015
---cEmbarque, character, (Embarque do conferencia de recebimento)
---cCodOpe, character, (Operador da  conferencia de recebimento)
---cPrdOri, character, (Produto origem da  conferencia de recebimento)
---cProduto, character, (Produto da conferencia de recebimento)
---cLoteCtl, character, (Lote do produto da conferencia de recebimento)
---cNumLote, character, (Sub-lote do lote do produto da conferencia de recebimento)
---nQtConf, numérico, (Quantidade conferida)
---lEstorno, Lógico, (Indica se é um estorno)
----------------------------------------------------------------------------------*/
Static Function ValidQtd(cEmbarque,cCodOpe,cPrdOri,cProduto,cLoteCtl,cNumLote,nQtConf,lEstorno,nItem)
Local lRet      := .T.
Local cQuery    := ""
Local cAliasDCY := ""
Local nQuant    := 0
Local lWmsNew   := SuperGetMv("MV_WMSNEW",.F.,.F.)
	If QtdComp(nQtConf) <= 0
		Return .F.
	EndIf
	
	// Converter de 2a.UM p/ 1a.UM
	If nItem == 2
		nQtConf := ConvUm(cProduto,0,nQtConf,1)
	EndIf
	If lEstorno
		DCZ->( dbSetOrder(1) )
		cAliasDCY := GetNextAlias()
		cQuery := " SELECT DCY.DCY_PRDORI, DCY.DCY_PROD"
		If lWmsNew
			cQuery += " , D11.D11_QTMULT "
		EndIf
		cQuery += " FROM "+RetSqlName("DCY")+" DCY"
		If lWmsNew
			cQuery += " , "+RetSqlName("D11")+" D11"
		EndIf
		cQuery += " WHERE DCY.DCY_FILIAL = '"+xFilial("DCY")+"'"
		cQuery += " AND DCY.DCY_EMBARQ = '"+cEmbarque+"'"
		cQuery += " AND DCY.DCY_PRDORI = '"+cProduto+"'"
		cQuery += " AND DCY.DCY_PRDORI <> DCY_PROD"
		cQuery += " AND DCY.DCY_LOTE = '"+cLoteCtl+"'"
		cQuery += " AND DCY.DCY_SUBLOT = '"+cNumLote+"'"
		cQuery += " AND DCY.D_E_L_E_T_ = ''"
		If lWmsNew
			cQuery += " AND D11.D11_FILIAL = '"+xFilial("D11")+"'"
			cQuery += " AND D11.D11_PRDORI = DCY_PRDORI"
			cQuery += " AND D11.D11_PRDCMP = DCY_PROD"
			cQuery += " AND D11.D_E_L_E_T_ = ''"
		EndIf
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDCY,.F.,.T.)
		If (cAliasDCY)->(!Eof() )
			While (cAliasDCY)->(!Eof() )
			 	nQuant := IIf(lWmsNew, nQtConf * (cAliasDCY)->D11_QTMULT, nQtConf)
				If !DCZ->( dbSeek(xFilial('DCZ')+cEmbarque+cCodOpe+(cAliasDCY)->DCY_PRDORI+(cAliasDCY)->DCY_PROD+cLoteCtl+cNumLote) )
					WMSVTAviso(WMSV09006,STR0022) // Não existe qtd conferida para este operador/produto.
					VtKeyboard(Chr(20))
					lRet := .F.
					Exit
				Else
					If QtdComp(nQuant) > QtdComp(DCZ->DCZ_QTCONF)
						WMSVTAviso(WMSV09007,STR0023) // Quantidade à estornar maior que a qtd conferida.
						VtKeyboard(Chr(20))
						lRet := .F.
						Exit
					EndIf
				EndIf
				(cAliasDCY)->(dbSkip())
			EndDo
		Else
			If !DCZ->( dbSeek(xFilial('DCZ')+cEmbarque+cCodOpe+cPrdOri+cProduto+cLoteCtl+cNumLote) )
				WMSVTAviso(WMSV09006,STR0022) // Não existe qtd conferida para este operador/produto.
				VtKeyboard(Chr(20))
				lRet := .F.
			Else
				If QtdComp(nQtConf) > QtdComp(DCZ->DCZ_QTCONF)
					WMSVTAviso(WMSV09007,STR0023) // Quantidade à estornar maior que a qtd conferida.
					VtKeyboard(Chr(20))
					lRet := .F.
				EndIf
			EndIf
		EndIf
		(cAliasDCY)->(dbCloseArea())
	EndIf
Return lRet
/*--------------------------------------------------------------------------------
---GravCofOpe
---Grava conferencia
---Alexsander.Correa - 01/04/2015
---cEmbarque, character, (Embarque do conferencia de recebimento)
---cCodOpe, character, (Operador da  conferencia de recebimento)
---cPrdOri, character, (Produto origem da  conferencia de recebimento)
---cProduto, character, (Produto da conferencia de recebimento)
---cLoteCtl, character, (Lote do produto da conferencia de recebimento)
---cNumLote, character, (Sub-lote do lote do produto da conferencia de recebimento)
---nQtConf, numérico, (Quantidade conferida)
---lEstorno, Lógico, (Indica se é um estorno)
----------------------------------------------------------------------------------*/
Static Function GravCofOpe(cEmbarque,cCodOpe,cPrdOri,cProduto,cLoteCtl,cNumLote,nQtConf,lEstorno)
Local lRet      := .T.
Local nQuant    := 0
Local nI        := 0
Local oProdComp := Nil
Local lCompEnd  := .F.
Local lWmsNew   := SuperGetMV("MV_WMSNEW",.F.,.F.)
	// Verifica situação do embarque
	DCW->( dbSetOrder(1) )
	If DCW->( dbSeek(xFilial('DCW')+cEmbarque) )
		If DCW->DCW_SITEMB $ '6|7'
			WMSVTAviso(WMSV09008,STR0024) // Conferência já finalizada por outro processo!
			VtKeyboard(Chr(20))
			lRet := .F.
		EndIf
	Else
		WMSVTAviso(WMSV09009,STR0025) // Número recebimento informado não cadastrado.
		lRet := .F.
	EndIf
	If lRet
		Begin Transaction
			// Grava conferencia
			If lWmsNew
				oProdComp := WMSDTCProdutoComponente():New()
				oProdComp:SetPrdOri(IIf(cProduto <> cPrdOri,cPrdOri,cProduto))
				If oProdComp:LoadData(3) .And. oProdComp:GetNivel() == 1
					lCompEnd := .T.
					// Cria produto principal quando item conferido possui estrutura
					DCY->( dbSetOrder(1) )
					If !DCY->( dbSeek(xFilial('DCY')+cEmbarque+oProdComp:GetPrdOri()+oProdComp:GetPrdOri()+cLoteCtl+cNumLote) )
						RecLock('DCY',.T.)
						DCY->DCY_FILIAL := xFilial('DCY')
						DCY->DCY_EMBARQ := cEmbarque
						DCY->DCY_PRDORI := oProdComp:GetPrdOri()
						DCY->DCY_PROD   := oProdComp:GetPrdOri()
						DCY->DCY_LOTE   := cLoteCtl
						DCY->DCY_SUBLOT := cNumLote
						DCY->DCY_QTORIG := 0
						DCY->DCY_QTCONF := 0
						DCY->(MsUnLock())
						// Cria os componentes do produto pai
						oProdComp:EstProduto()
						For nI := 1 To Len(oProdComp:GetArrProd())
							RecLock('DCY',.T.)
							DCY->DCY_FILIAL := xFilial('DCY')
							DCY->DCY_EMBARQ := cEmbarque
							DCY->DCY_PRDORI := oProdComp:GetArrProd()[nI,3]
							DCY->DCY_PROD   := oProdComp:GetArrProd()[nI,1]
							DCY->DCY_LOTE   := cLoteCtl
							DCY->DCY_SUBLOT := cNumLote
							DCY->DCY_QTORIG := 0
							DCY->DCY_QTCONF := 0
							DCY->(MsUnLock())
						Next nI
					EndIf
					oProdComp:EstProduto()
					For nI := 1 To Len(oProdComp:GetArrProd())
						lContinua := .F.
						If cProduto <> cPrdOri
							If cProduto == oProdComp:GetArrProd()[nI,1]
								lContinua := .T.
							EndIf
						Else
							lContinua := .T.
						EndIf
						If lContinua
				   			nQuant := Iif(cProduto == cPrdOri,nQtConf * oProdComp:GetArrProd()[nI,2],nQtConf)
							DCZ->( dbSetOrder(1) )
							If !DCZ->( dbSeek(xFilial('DCZ')+cEmbarque+cCodOpe+oProdComp:GetArrProd()[nI,3]+oProdComp:GetArrProd()[nI,1]+cLoteCtl+cNumLote) )
								RecLock('DCZ',.T.)
								DCZ->DCZ_FILIAL := xFilial('DCZ')
								DCZ->DCZ_EMBARQ := cEmbarque
								DCZ->DCZ_OPER   := cCodOpe
								DCZ->DCZ_PRDORI := oProdComp:GetArrProd()[nI,3]
								DCZ->DCZ_PROD   := oProdComp:GetArrProd()[nI,1]
								DCZ->DCZ_LOTE   := cLoteCtl
								DCZ->DCZ_SUBLOT := cNumLote
								DCZ->DCZ_QTCONF := nQuant
								DCZ->(MsUnLock())
							Else
								If (lRet := RecLock('DCZ', .F.))
									If lEstorno
										DCZ->DCZ_QTCONF -= nQuant
									Else
										DCZ->DCZ_QTCONF += nQuant
									EndIf
									DCZ->(MsUnLock())
								EndIf
							EndIf
						EndIf
					Next nI
				Else
					// Cria produto principal quando item conferido possui estrutura
					DCY->( dbSetOrder(1) )
					If !DCY->( dbSeek(xFilial('DCY')+cEmbarque+cProduto+cProduto+cLoteCtl+cNumLote) )
						RecLock('DCY',.T.)
						DCY->DCY_FILIAL := xFilial('DCY')
						DCY->DCY_EMBARQ := cEmbarque
						DCY->DCY_PRDORI := cProduto
						DCY->DCY_PROD   := cProduto
						DCY->DCY_LOTE   := cLoteCtl
						DCY->DCY_SUBLOT := cNumLote
						DCY->DCY_QTORIG := 0
						DCY->DCY_QTCONF := 0
						DCY->(MsUnLock())
					EndIf
				EndIf
			EndIf
			If !lWmsNew .Or. (lWmsNew .And. !lCompEnd)
				If !DCZ->( dbSeek(xFilial('DCZ')+cEmbarque+cCodOpe+cPrdOri+cProduto+cLoteCtl+cNumLote) )
					RecLock('DCZ',.T.)
					DCZ->DCZ_FILIAL := xFilial('DCZ')
					DCZ->DCZ_EMBARQ := cEmbarque
					DCZ->DCZ_OPER   := cCodOpe
					DCZ->DCZ_PRDORI := cPrdOri
					DCZ->DCZ_PROD   := cProduto
					DCZ->DCZ_LOTE   := cLoteCtl
					DCZ->DCZ_SUBLOT := cNumLote
					DCZ->DCZ_QTCONF := nQtConf
					DCZ->(MsUnLock())
				Else
					If (lRet := RecLock('DCZ', .F.))
						If lEstorno
							DCZ->DCZ_QTCONF -= nQtConf
						Else
							DCZ->DCZ_QTCONF += nQtConf
						EndIf
						DCZ->(MsUnLock())
					EndIf
				EndIf
			EndIf
			// Atualiza informações embarque
			lRet := A320COFDCY(cEmbarque)
			If !lRet
				DisarmTransaction()
				WMSVTAviso(WMSV09010,STR0026) // Não foi possível registrar a quantidade.
			EndIf
		End Transaction
	EndIf
Return lRet
/*--------------------------------------------------------------------------------
---FinCofRec
---Verifica/Finaliza conferencia de embarque
---Alexsander.Correa - 01/04/2015
---cEmbarque, character, (Embarque do conferencia de recebimento)
----------------------------------------------------------------------------------*/
Static Function FinCofRec(cEmbarque)
Local lRet      := .T.
Local lEncerra  := .F.
Local lDiverge  := .F.
Local aAreaDCW  := DCW->( GetArea() )
Local aBoxDCW   := RetSx3Box(Posicione('SX3',2,'DCW_SITEMB','X3CBox()'),,,1)

	DCW->( dbSetOrder(1) )
	If DCW->( dbSeek(xFilial('DCW')+cEmbarque) )
		If DCW->DCW_SITEMB $ '6|7'
			WMSVTAviso(WMSV09011,STR0024) // Conferencia já finalizada por outro processo!
			lRet := .F.
		EndIf
		If lRet
			// Verifica se algum item foi conferido
			DCY->( dbSetOrder(1) )
			// DCY_FILIAL+DCY_EMBARQ+DCY_PROD+DCY_LOTE+DCY_SUBLOT
			DCY->( dbSeek(xFilial('DCY')+DCW->DCW_EMBARQ) )
			While !DCY->( Eof() ) .And.;
					DCY->DCY_FILIAL == xFilial('DCY') .And.;
					DCY->DCY_EMBARQ == DCW->DCW_EMBARQ .And.;
					lEncerra == .F.
				If DCY->DCY_PRDORI == DCY->DCY_PROD .AND. QtdComp(DCY->DCY_QTCONF) > QtdComp(0)
					lEncerra := .T.
				EndIf
				DCY->( dbSkip() )
			EndDo
			If !lEncerra
				WMSVTAviso(WMSV09012,STR0027) // Finalização não permitida. Não foi conferido nenhuma quantidade.
				lRet := .F.
			EndIf
		EndIf

		If lRet
			// Verifica se algum item foi conferido
			DCY->( dbSetOrder(1) )
			// DCY_FILIAL+DCY_EMBARQ+DCY_PRDORI+DCY_PROD+DCY_LOTE+DCY_SUBLOT
			DCY->( dbSeek(xFilial('DCY')+DCW->DCW_EMBARQ) )
			While !DCY->( Eof() ) .And.;
					DCY->DCY_FILIAL == xFilial('DCY') .And.;
					DCY->DCY_EMBARQ == DCW->DCW_EMBARQ .And.;
					lDiverge == .F.
				If QtdComp(DCY->DCY_QTORIG) > 0 .And. QtdComp(DCY->DCY_QTORIG) <> QtdComp(DCY->DCY_QTCONF)
					lDiverge := .T.
				EndIf
				DCY->( dbSkip() )
			EndDo
			If lDiverge
				If !WmsQuestion(STR0028) // Foram encontradas divergencias na contagem. Confirma encerramento?
					lRet := .F.
				EndIf
			EndIf
		EndIf
		// Se chegou até aqui, deve finalizar a conferencia
		If lRet
			WMSVTCabec(STR0001,.F.,.F.,.T.)
			@ Int(VTMaxRow()/2), 00 VtSay STR0033 // Processando...
			lRet := A320FINCOF(DCW->DCW_EMBARQ)
		EndIf

		If lRet
			//   01234567890123456789
			// 0 ____Conferência_____
			// 1 Recebimento: 000000
			// 2 --------------------
			// 3 Conferido
			// 4 --------------------
			VtClear()
			WMSVTCabec(STR0001,.F.,.F.,.T.) // Conferência
			//Mostra Dados
			@ 01,00  VTSay STR0003 + ': ' + cEmbarque // Embarque
			@ 02,00  VTSay Replicate('-',VTMaxCol())
			@ 03,00  VtSay aBoxDCW[Val(DCW->DCW_SITEMB) , 3 ]
			@ 04,00  VTSay Replicate('-',VTMaxCol())
			WMSVTRodPe()
		Else
			WMSVTAviso(WMSV09013,STR0029) // Não foi possível finalizar a conferência.
		EndIf
	Else
		WMSVTAviso(WMSV09014,STR0025) // Número recebimento informado não cadastrado.
		lRet := .F.
	EndIf
	RestArea(aAreaDCW)
Return lRet
//-------------------------------------------------
// Valida número do embarque
//-------------------------------------------------
Static Function VldEmb(cEmbarque)
Local cQuery    := ""
Local cAliasDCW := GetNextAlias()
Local lRet      := .T.
	//Se o número do embarque está vazio retorna true para que mostre a lista de embarques pendentes
	If Empty(cEmbarque)
		Return .T.
	EndIf
	cQuery := "SELECT DCW_EMBARQ"
	cQuery +=  " FROM "+RetSqlName("DCW")
	cQuery += " WHERE DCW_FILIAL = '"+xFilial('DCW')+"'"
	cQuery +=   " AND DCW_EMBARQ = '"+cEmbarque+"'"
	cQuery +=   " AND DCW_SITEMB IN ('1','3','4','5')"
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDCW,.F.,.T.)
	If (cAliasDCW)->(Eof())
		WMSVTAviso(WMSV09016,STR0035) //Não existe conferência de recebimento pendentes com o código informado.
		VtKeyboard(Chr(20))
		lRet := .F.
	EndIf
	(cAliasDCW)->( DBCloseArea() )
Return lRet 