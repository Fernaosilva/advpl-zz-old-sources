#INCLUDE "PROTHEUS.CH" 
#INCLUDE "WMSV080.CH"
#INCLUDE "APVT100.CH"

// Considera a quantidade retornada pelo código de barras do produto
Static __lHasLot   := (AllTrim(SuperGetMV("MV_RASTRO",.F.,"N")) == "S") .And. SuperGetMV("MV_WMSLOTE",.F.,.F.)
Static __lCodBar   := SuperGetMV("MV_WMSQCBV",.F.,.F.) 
Static __lCBRETEAN := ExistBlock("CBRETEAN")
Static __lWV080CDV := ExistBlock("WV080CDV")
Static __lWV080GVA := ExistBlock("WV080GVA")
Static __nOpc      := 0

//----------------------------------------------------------
/*/{Protheus.doc} WMSV080
Montagem de Volume via Coletor de Dados  RF        

@version	P11
@since   09/10/06 - revisão 19/05/14
/*/
//----------------------------------------------------------
Function WMSV080()
Local aTela := {}

Private cCodOpe  := __cUserID

If SuperGetMv("MV_WMSNEW",.F.,.F.)
	Return WMSV081()
EndIf

aTela := VtSave()
VTClear()
If !Empty(cCodOpe)
  //Dependendo da função que o usuário tem cadastrada no coletor ele poderá escolher entre
  //Montagem de Volume por Carga ou Pedido, ou então ser direcionado automaticamente para
  //uma das duas funções sem opção de escolha
	If FunName() == 'WMSV080'
		@ 00,00 VTSay STR0058 //Selecione
		__nOpc := VTaChoice(2,0,4,VTMaxCol(),{STR0057+STR0045,STR0057+STR0046}) //Montar Volume Carga //Montar Volume Pedido
	ElseIf FunName() == 'WMSV080A'
		__nOpc := 1
	ElseIf FunName() == 'WMSV080B'
		__nOpc := 2
	EndIf

	If !(VtLastKey() == 27)
		WmsV0801()
	EndIf
Else
	DLVTAviso(STR0027,STR0001) //Operador não cadastrado
EndIf
VtRestore(,,,,aTela)

Return

//----------------------------------------------------------
/*/{Protheus.doc} WMSV080A
Remete automaticamente à montagem de volume por carga     

@version	P11
@since   09/10/06 - revisão 19/05/14
/*/
//----------------------------------------------------------
Function WMSV080A()

	WmsV080()

Return Nil

//----------------------------------------------------------
/*/{Protheus.doc} WMSV080B
Remete automaticamente à montagem de volume por pedido     

@version	P11
@since   09/10/06 - revisão 19/05/14
/*/
//----------------------------------------------------------
Function WMSV080B()

	WmsV080()

Return Nil

//----------------------------------------------------------
/*/{Protheus.doc} WmsV0801
Tela de montagem de volumes     

@version	P11
@since   09/10/06 - revisão 19/05/14
/*/
//----------------------------------------------------------
Static __bkey09 := VTSetKey(09) //Ctrl+I
Static __bkey22 := VTSetKey(22) //Ctrl+V
Static __bkey24 := VTSetKey(24) //Ctrl+X
Static __cKey09 := VtDescKey(09)
Static __cKey22 := VtDescKey(22)
Static __cKey24 := VtDescKey(24)
Static Function WmsV0801()
Local aTela    := VTSave()
Local lVolume  := SuperGetMV("MV_WMSCVAC",.F.,.F.) // Geração de código de volume automática no coletor de dados
Local cVolume  := Space(Len(DCU->DCU_CODVOL))
Local cCarga   := Space(Len(DCS->DCS_CARGA))
Local cPedido  := Space(Len(DCS->DCS_PEDIDO))
Local cProduto := Space(128)
Local cLoteCtl := Space(Len(DCT->DCT_LOTE))
Local cSubLote := Space(Len(DCT->DCT_SUBLOT))
Local cRastro  := Space(Len(SB1->B1_RASTRO))
Local aList    := {}
Local nProxLin := 1
Local nQtde    := 0
Local nPos     := 0
Local lSair    := .F.
Local cRetPE   := ""

Private lFim    := .F.

While !lSair
	VTCLear()
	VTClearBuffer()

	DLVTCabec(STR0054, .F., .F., .T.) //Montagem Volume
	If __nOpc == 1
		@ 02, 00 VTSay PadR(STR0045, VTMaxCol()) //Carga
		@ 03, 00 VTGet cCarga Valid WMSV080Vld(1,cCarga)
		@ 04, 00 VTSay PadR(STR0046, VTMaxCol()) //Pedido
		@ 05, 00 VTGet cPedido Valid WMSV080Vld(2,cCarga,cPedido)
	ElseIf __nOpc == 2
		@ 02, 00 VTSay PadR(STR0046, VTMaxCol()) //Pedido
		@ 03, 00 VTGet cPedido Valid WMSV080Vld(2,,cPedido)
	EndIf
	VTRead()

	If VtLastKey() == 27
		Exit
	EndIf

	// PE para controle de geração do código dos volumes
	If __lWV080CDV
		cRetPE := ExecBlock('WV080CDV',.F.,.F.,{cCarga,cPedido})
		If ValType(cRetPE) == 'C'
			cVolume := cRetPE
			lVolume := .F.
		EndIf
	EndIf

	// Geração automática do código dos volumes (não solicita)
	If lVolume
		cVolume := Padl(CBProxCod('MV_WMSNVOL'),10,'0')
	EndIf

	If __nOpc == 1
		@ 06,00 VTSay STR0006 //Volume
		@ 07,00 VTGet cVolume Picture "@!" When Empty(cVolume) Valid Iif(!Empty(cVolume),WmsV080VlV(cVolume,cCarga,cPedido),.F.)
	ElseIf __nOpc == 2
		@ 04,00 VTSay STR0006 //Volume
		@ 05,00 VTGet cVolume Picture "@!" When Empty(cVolume) Valid Iif(!Empty(cVolume),WmsV080VlV(cVolume,cCarga,cPedido),.F.)
	EndIf
	VTRead()

	If VtLastKey() == 27
		Exit
	EndIf

	// Ativa teclas de atalho
	VTSetKey(09,{|| WmsV080Inf(cCarga,cPedido)                 }, STR0005) //Ctrl+I Informações
	VTSetKey(22,{|| WmsV080Vol(cCarga,cPedido,@cVolume,lVolume)}, STR0006) //Ctrl+V Volume
	VTSetKey(24,{|| WmsV080Est(cCarga,cPedido,@cVolume,lVolume)}, STR0029) //Ctrl+X Estorna 

	While .T.

		VtClear()
		nProxLin := 1
		// A gravação do Volume e seus respectivos itens é realizada juntamente com
		// a validação do produto (ou produto/lote/sublote, dependendo do conteúdo da variável 'cRastro')
		DLVTCabec(STR0054, .F., .F., .T.) //Montagem Volume
		@ nProxLin++,00 VTSay STR0006 + ' ' + cVolume //Volume
		@ nProxLin++,00 VTSay STR0008 //Produto
		@ nProxLin++,00 VtGet cProduto Pict "@!" Valid ValidPrdLot(cCarga,cPedido,@cProduto,@cLoteCtl,@cSubLote,@nQtde,@cRastro) // WMA390VPLS(Nil,cCarga,cPedido,cVolume,cProduto,cLoteCtl,cSubLote,nQtde,@cRastro,1,.T.)
		VTRead()

		If VTLastKey() != 27
			If __lHasLot .And. cRastro $ 'LS'
				@ nProxLin  , 00 VTSay PadR(STR0043, VTMaxCol()) //Lote:
				@ nProxLin++, 06 VTGet cLoteCtl Picture "@!" When VTLastKey()==05 .Or. Empty(cLoteCtl) Valid ValLoteCtl(cCarga,cPedido,cProduto,cLoteCtl) // WMA390VPLS(Nil,cCarga,cPedido,cVolume,cProduto,cLoteCtl,cSubLote,nQtde,cRastro,2,.T.)
				If cRastro $ 'S'
					@ nProxLin  , 00 VTSay PadR(STR0044, VTMaxCol()) //Sub-Lote:
					@ nProxLin++, 10 VTGet cSubLote Picture "@!" When VTLastKey()==05 .Or. Empty(cSubLote) Valid ValSubLote(cCarga,cPedido,cProduto,cLoteCtl,cSubLote) // WMA390VPLS(Nil,cCarga,cPedido,cVolume,cProduto,cLoteCtl,cSubLote,nQtde,cRastro,3,.T.)
				EndIf
			EndIf
			// Processar validacoes quando etiqueta = Produto/Lote/Sub-Lote/Qtde
			While .T.
				@ nProxLin++,00 VTSay STR0018 //Qtde
				@ nProxLin++,00 VTGet nQtde Pict "@E 99,999,999.99" When VTLastKey()==05 .Or. Empty(nQtde) Valid nQtde > 0
				VTRead()
				If VTLastKey() == 27
					Exit // Volta para o inicio do produto
				EndIf
				If !ValidQtd(cCarga,cPedido,cProduto,cLoteCtl,cSubLote,nQtde)
					nQtde    := 0
					nProxLin -= 2
					Loop
				Else
					AAdd(aList,{cProduto,Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_DESC'),cLoteCtl,cSubLote,nQtde})
				EndIf
				Exit
			EndDo
		EndIf

		If VTLastKey() != 27
			If WMA390Grv(2,cCarga,cPedido,cVolume,aList)
				If lFim
					WMV080Fina(cVolume,cCarga,cPedido)
					lSair := .T.
					Exit
				EndIf
			Else
				lSair := .T.
				Exit
			EndIf
			aList := {}
		Else
			If VtYesNo(STR0009,STR0028) //Confirma a Saida
				WMV080Fina(cVolume,cCarga,cPedido)
				lSair := .T.
				Exit
			EndIf
		EndIf

		// PE para possibilitar a geração automática de um novo volume
		If __lWV080GVA
			cRetPE := ExecBlock("WV080GVA",.F.,.F.,{cCarga,cPedido,cProduto,cVolume})
			If ValType(cRetPE) == "C" .And. !Empty(cRetPE)
				cVolume := cRetPE
			EndIf
		EndIf

		VTClearBuffer()
		nQtde    := 0
		cRastro  := Space(Len(SB1->B1_RASTRO))
		cProduto := Space(128)
		cLoteCtl := Space(Len(DCT->DCT_LOTE))
		cSubLote := Space(Len(DCT->DCT_SUBLOT))

	EndDo

	cVolume   := Space(Len(DCU->DCU_CODVOL))
	cCarga    := Space(Len(DCS->DCS_CARGA))
	cPedido   := Space(Len(DCS->DCS_PEDIDO))

	//Restaura teclas
	VTSetKey(09,__bkey09,__cKey09)
	VTSetKey(22,__bkey22,__cKey22)
	VTSetKey(24,__bkey24,__cKey24)

EndDo

VtRestore(,,,,aTela)
Return

//----------------------------------------------------------
/*/{Protheus.doc} WMSV080Vld
Validação de carga e pedido     

@param   nCampo   Campo que está sendo validado:
						1 - Carga
						2 - Pedido
@param   cCarga   Número da carga
@param   cPedido  Número do pedido

@version	P11
@since   09/10/06 - revisão 19/05/14
/*/
//----------------------------------------------------------
Static Function WMSV080Vld(nCampo,cCarga,cPedido)

Default cCarga  := Space(Len(DCS->DCS_CARGA))
Default cPedido := Space(Len(DCS->DCS_PEDIDO))

DCS->(DbSetOrder(1))//DCS_FILIAL+DCS_CARGA+DCS_PEDIDO
If nCampo == 1
	If DCS->(DbSeek(xFilial("DCS")+cCarga))
		If DCS->DCS_STATUS == '3'
			WmsMessage(STR0061) // "A montagem de volumes desta carga foi finalizada!" 
			Return .F.
		EndIf
	Else
		WmsMessage(STR0062) // "Nao existe montagem de volumes para esta carga!"
		Return .F.
	EndIf
ElseIf nCampo == 2
	If DCS->(DbSeek(xFilial("DCS")+cCarga+cPedido))
		If DCS->DCS_STATUS == '3'
			WmsMessage(STR0063) // "A montagem de volumes deste pedido foi finalizada!" 
			Return .F.
		EndIf
	Else
		WmsMessage(STR0064) // "Nao existe montagem de volumes para este pedido!"
		Return .F.
	EndIf
EndIf

Return .T.

//-----------------------------------------------------------------------------
// Valida o produto informado, verificando se o mesmo pertence ao pedido/carga
// Valida se o mesmo já foi separado e pode ser conferido
//-----------------------------------------------------------------------------
Static Function ValidPrdLot(cCarga,cPedido,cProduto,cLoteCtl,cSubLote,nQtde,cRastro)
Local lRet := .T.
	// Validações genéricas relacionadas ao código do produto
	lRet := DLVValProd(@cProduto,@cLoteCtl,@cSubLote,@nQtde)
	//Deve validar se o produto possui quantidade para ser embalada
	If QtdComp(QtdPrdVol(cCarga,cPedido,cProduto,cLoteCtl,cSubLote,.F.)) == 0
		DLVTAviso(STR0034,STR0066) // "Produto nao pertence a montagem de volumes do documento!"
		lRet := .F.
	EndIf
	If QtdComp(QtdPrdVol(cCarga,cPedido,cProduto,cLoteCtl,cSubLote,.T.)) == 0
		DLVTAviso(STR0034,STR0067) // "Montagem de volumes do produto finalizada!"
		lRet := .F.
	EndIf
	If lRet
		cRastro := Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_RASTRO')
		VtGetRefresh("cProduto")
	Else
		cProduto := Space(128)
		VTKeyBoard(Chr(20))
	EndIf
Return lRet

//-----------------------------------------------------------------------------
// Valida o produto/lote informado, verificando se o mesmo pertence ao pedido/carga
// Valida se o mesmo já foi separado e pode ser conferido
//-----------------------------------------------------------------------------
Static Function ValLoteCtl(cCarga,cPedido,cProduto,cLoteCtl)
	If Empty(cLoteCtl)
		Return .F.
	EndIf
	If QtdComp(QtdPrdVol(cCarga,cPedido,cProduto,cLoteCtl,,.F.)) == 0
		DLVTAviso(STR0034,STR0068) // "Produto/lote nao pertence a montagem de volumes do documento!"
		VTKeyBoard(Chr(20))
		Return .F.
	EndIf
	If QtdComp(QtdPrdVol(cCarga,cPedido,cProduto,cLoteCtl,,.T.)) == 0
		DLVTAviso(STR0034,STR0069) // "Montagem de volumes do produto/lote finalizada!"
		VTKeyBoard(Chr(20))
		Return .F.
	EndIf
Return .T.

//-----------------------------------------------------------------------------
// Valida o produto/rastro informado, verificando se o mesmo pertence ao pedido/carga
// Valida se o mesmo já foi separado e pode ser conferido
//-----------------------------------------------------------------------------
Static Function ValSubLote(cCarga,cPedido,cProduto,cLoteCtl,cSubLote)
	If Empty(cSubLote)
		Return .F.
	EndIf
		If QtdComp(QtdPrdVol(cCarga,cPedido,cProduto,cLoteCtl,cSubLote,.F.)) == 0
			DLVTAviso(STR0034,STR0070) // "Produto/rastro nao pertence a montagem de volumes do documento!"
			VTKeyBoard(Chr(20))
			Return .F.
		EndIf
		If QtdComp(QtdPrdVol(cCarga,cPedido,cProduto,cLoteCtl,cSubLote,.T.)) == 0
			DLVTAviso(STR0034,STR0071) // "Montagem de volumes do produto/rastro finalizada!"
			VTKeyBoard(Chr(20))
			Return .F.
		EndIf
Return .T.

//-----------------------------------------------------------------------------
// Permite carregar a quantidade do produto que está pendente de montagem de volumes
//-----------------------------------------------------------------------------
Static Function QtdPrdVol(cCarga,cPedido,cProduto,cLoteCtl,cSubLote,lRestante)
Local aAreaAnt   := GetArea()
Local nQuant     := 0
Local cQuery     := ""
Local cAliasQry  := GetNextAlias()
Local aTamSX3    := TamSx3('DCT_QTSEPA')
Default cLoteCtl := ""
Default cSubLote := ""
	If !lRestante
		cQuery := "SELECT SUM(DCT_QTSEPA) QTD_SALDO"
	Else
		cQuery := "SELECT SUM(DCT_QTSEPA-DCT_QTEMBA) QTD_SALDO"
	EndIf
	cQuery +=  " FROM " + RetSqlName('DCT')
	cQuery += " WHERE DCT_FILIAL = '"+xFilial('DCT')+"'"
	cQuery +=   " AND DCT_CARGA  = '"+cCarga+"'"
	cQuery +=   " AND DCT_PEDIDO = '"+cPedido+"'"
	cQuery +=   " AND DCT_CODPRO = '"+cProduto+"'"
	If !Empty(cLoteCtl)
		cQuery += " AND DCT_LOTE = '"+cLoteCtl+"'"
	EndIf
	If !Empty(cSubLote)
		cQuery += " AND DCT_SUBLOT = '"+cSubLote+"'"
	EndIf
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	TcSetField(cAliasQry,'QTD_SALDO','N',aTamSX3[1],aTamSX3[2])
	If (cAliasQry)->(!Eof())
		nQuant := (cAliasQry)->QTD_SALDO
	EndIf
	(cAliasQry)->(DbCloseArea())
	RestArea(aAreaAnt)
Return nQuant

//-----------------------------------------------------------------------------
//Valida a quantidade informada efetuando a conversão das unidades de medida
//-----------------------------------------------------------------------------
Static Function ValidQtd(cCarga,cPedido,cProduto,cLoteCtl,cSubLote,nQtde)
Local nQtdResVol := 0
// Qtde. de tolerancia p/calculos com a 1UM. Usado qdo o fator de conv gera um dizima periodica
Local nToler1UM := QtdComp(SuperGetMV("MV_NTOL1UM",.F.,0))
	If Empty(nQtde)
		Return .F.
	EndIf
	// Validando as quantidades informadas
	nQtdResVol := QtdPrdVol(cCarga,cPedido,cProduto,cLoteCtl,cSubLote,.T.)
	If QtdComp(nQtde) > QtdComp(nQtdResVol) .And.;
		QtdComp(Abs(nQtdResVol-nQtde)) > QtdComp(nToler1UM)
		DLVTAviso(STR0034,STR0072) // "Quantidade em volumes mais informada ultrapassa a quantidade separada!"
		VTKeyBoard(Chr(20))
		Return .F.
	EndIf
Return .T.

//----------------------------------------------------------
/*/{Protheus.doc} WmsV080Vol
Tela para informar novo volume 

@param   cCarga   Número da carga
@param   cPedido  Número do pedido
@param   cVolume  Variável contendo o código do volume antigo,
						receberá o novo código de volume por referência
						se o mesmo for válido

@version	P11
@since   09/10/06 - revisão 19/05/14
/*/
//----------------------------------------------------------
Static Function WmsV080Vol(cCarga,cPedido,cVolume,lVolume)
Local aTela   := VtSave()
Local lRet    := .T.
Local cVolAux := Space(Len(DCU->DCU_CODVOL))
Local cRetPE  := ""

	// PE para controle de geração do código dos volumes
	If __lWV080CDV
		cRetPE := ExecBlock('WV080CDV',.F.,.F.,{cCarga,cPedido})
		If ValType(cRetPE) == 'C'
			cVolume := cRetPE
			@01,00 VTSay STR0006 + ' ' + cVolume //Volume
			Return .T.
		EndIf
	EndIf

	// Geração automática do código dos volumes (não solicita)
	If lVolume
		cVolume := Padl(CBProxCod('MV_WMSNVOL'),10,'0')
		WmsMessage(STR0060 + cVolume,STR0054) // Novo volume gerado:
		@01,00 VTSay STR0006 + ' ' + cVolume //Volume
		Return .T.
	EndIf

	VtClear()
	DLVTCabec(STR0054, .F., .F., .T.) //Montagem Volume
	@ 01,00 VTSay Iif(__nOpc == 1,STR0045+'/'+STR0046,STR0046) //Carga/Pedido //Pedido
	@ 02,00 VTSay Iif(__nOpc == 1,cCarga+'/'+cPedido,cPedido)
	@ 03,00 VtSay STR0042 //Informe o novo
	@ 04,00 VTSay STR0006 //Volume
	@ 05,00 VtGet cVolAux Picture '@!' Valid Iif(!Empty(cVolAux),WmsV080VlV(cVolAux,cCarga,cPedido),.F.)
	VtRead

	VtRestore(,,,,aTela)

	If VtLastkey() == 27
		lRet := .F.
	EndIf

	If lRet
		cVolume := cVolAux
		@ 01,00 VTSay STR0006 + ' ' + cVolume //Volume
	EndIf

Return lRet

//----------------------------------------------------------
/*/{Protheus.doc} WmsV080VlV
Validação do volume

@param   cVolume     Código do volume   
@param   cCarga      Número da carga
@param   cPedido     Número do pedido
@param   lWMSR410    Flag que indica se a função foi chamada pela 
							rotina de impressão de etiquetas

@version	P11
@since   09/10/06 - revisão 19/05/14
/*/
//----------------------------------------------------------
Function WmsV080VlV(cVolume,cCarga,cPedido,lWMSR410)
Local lRet := .T.

Default lWMSR410 := .F. //Flag para quando é chamado pela rotina de impressão de etiqueta

DCU->(DbSetOrder(1))
If !Empty(cVolume)
	If !lWMSR410
		If DCU->(DbSeek(xFilial('DCU')+cVolume))
			If DCU->(DCU_CARGA+DCU_PEDIDO) <> (cCarga+cPedido)
				DLVTAviso(STR0028,STR0051+Iif(!Empty(DCU->DCU_CARGA), STR0052+DCU->DCU_CARGA+'/'+DCU->DCU_PEDIDO,STR0053+DCU->DCU_PEDIDO)) //Este volume está sendo utilizado //pela Carga/Pedido //pelo Pedido
				VTClearBuffer()
				lRet := .F.
			ElseIf DCU->DCU_OPERAD <> cCodOpe
				DLVTAviso(STR0028,STR0021 +' '+DCU->DCU_OPERAD+' '+Posicione('DCD',1,xFilial('DCD')+DCU->DCU_OPERAD,'DCD_NOMFUN')) //Este volume esta sendo montado pelo operador '#####' '#####'
				VTClearBuffer()
				lRet := .F.
			EndIf
		EndIf
	Else
		If !DCU->(DbSeek(xFilial('DCU')+cVolume))
			DLVTAviso(STR0028,STR0035) //Volume Inexistente
			lRet := .F.
		EndIf
	EndIf
Else
	lRet := .F.
EndIf

Return lRet

//----------------------------------------------------------
/*/{Protheus.doc} WmsV080Est
Tela para estorno de um produto do volume
 
@param   cCarga   Número da carga
@param   cPedido  Número do pedido
@param   cVolume  Código do volume

@version	P11
@since   09/10/06 - revisão 19/05/14
/*/
//----------------------------------------------------------
Static Function WmsV080Est(cCarga,cPedido,cVolume,lVolume)
Local aTela    := VTSave()
Local cProduto := Space(Len(SB1->B1_COD))
Local cLoteCtl := Space(Len(DCV->DCV_LOTE))
Local cSubLote := Space(Len(DCV->DCV_SUBLOT))
Local cRastro  := Space(Len(SB1->B1_RASTRO))

// Desativa teclas de atalho
VTSetKey(22,__bkey22,__cKey22)
VTSetKey(24,__bkey24,__cKey24)

VtClear()
DLVTCabec(STR0054, .F., .F., .T.) //Montagem Volume
@ 01,00 VTSay STR0059
@ 02,00 VTSay STR0006 + ' ' + cVolume //Volume
@ 03,00 VTSay STR0008 //Produto
@ 04,00 VTGet cProduto Pict '@!' Valid WmsV080PEs(cVolume,cCarga,cPedido,cProduto,cLoteCtl,cSubLote,@cRastro,1)
VtRead
If __lHasLot .And. cRastro $ 'LS'
	@ 05, 00 VTSay STR0043 //Lote:
	@ 05, 06 VTGet cLoteCtl Picture '@!' Valid WmsV080PEs(cVolume,cCarga,cPedido,cProduto,cLoteCtl,cSubLote,cRastro,2)
	If cRastro $ 'S'
		@ 06, 00 VTSay STR0044 //Sub-Lote:
		@ 06, 10 VTGet cSubLote Picture '@!' Valid Wmsv080Pes(cVolume,cCarga,cPedido,cProduto,cLoteCtl,cSubLote,cRastro,3)
	EndIf
	VtRead
EndIf

VTClearBuffer()
VtRestore(,,,,aTela)

// Reativa teclas de atalho
VTSetKey(22,{|| WmsV080Vol(cCarga,cPedido,@cVolume,lVolume)}, STR0006)  //Ctrl+V Volume
VTSetKey(24,{|| WmsV080Est(cCarga,cPedido,@cVolume,lVolume)}, STR0029)  //Ctrl+X Estorna

Return

//----------------------------------------------------------
/*/{Protheus.doc} WmsV080PEs
Validação do estorno de um produto do volume

@param   cVolume     Código do volume   
@param   cCarga      Número da carga
@param   cPedido     Número do pedido
@param   cProduto    Código do produto
@param   cLoteCtl    Lote do produto
@param   cSubLote    Sublote do produto
@param   cRastro     Tipo de rastro que o produto utiliza: 
							L - Rastro por lote
							S - Rastro por sublote
@param   nCampo      Campo pelo qual a função foi chamada:
							1 - Campo produto
							2 - Campo lote                     

@version	P11
@since   09/10/06 - revisão 19/05/14
/*/
//----------------------------------------------------------
Static Function WmsV080PEs(cVolume,cCarga,cPedido,cProduto,cLoteCtl,cSubLote,cRastro,nCampo)
Local aEtiqueta := {}
Local lRet      := .T.
Local aVols     := {}

If !Empty(cProduto)
	aEtiqueta := CBRetEtiEan(cProduto)

	If Empty(aEtiqueta)
		SB1->(DbSetOrder(1))
		If !(SB1->(MsSeek(xFilial('SB1')+cProduto)))
			VTBeep(2)
			DLVTAviso(STR0027,STR0050) //Código do produto inválido!
			VTKeyboard(Chr(20))  //Zera o get
			lRet := .F.
		EndIf
	ElseIf ValType(aEtiqueta[2]) == 'N'
		cProduto := aEtiqueta[1]
	EndIf

	If lRet
		cRastro := Posicione('SB1', 1, xFilial('SB1')+cProduto, 'B1_RASTRO')

		//Se o campo é Produto e rastro é por Lote ou SubLote retorna .T. para que o usuário forneça as outras informações
		//Se o campo é Lote e rastro é por SubLote retorna .T. para que o usuário forneça o SubLote
		If !Empty(cRastro) .And. __lHasLot
			If nCampo == 1 .And. cRastro $ 'L|S'
				Return .T.
			ElseIf nCampo == 2 .And. cRastro $ 'S'
				Return .T.
			EndIf
		EndIf

		DCV->(DbSetOrder(1))//DCV_FILIAL+DCV_CODVOL+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT...
		If !DCV->(DbSeek(xFilial('DCV')+cVolume+cProduto+cLoteCtl+cSubLote))
			VtBeep(3)
			DLVTAviso(STR0027,STR0013 + ' ' + cVolume) //Produto não encontrado no volume
			VtKeyboard(Chr(20))  //Zera o get
			lRet := .F.
		ElseIf DLVTAviso(STR0027,STR0014, {STR0048,STR0049}) == 1 //Confirma o Estorno?
			WmA390GrvE(3,cCarga,cPedido,cVolume,cProduto,cLoteCtl,cSubLote,aVols)

			If !Empty(aVols)
				DLVTAviso(STR0027,STR0047) //O Item do volume não foi estornado, pois já está faturado!
			EndIf
		EndIf
	EndIf
Else
	lRet := .F.
EndIf

Return lRet

//----------------------------------------------------------
/*/{Protheus.doc} WmsV080Inf
Tela de informações da montagem de volume

@param   cCarga   Número da carga
@param   cPedido  Número do pedido


@version	P11
@since   09/10/06 - revisão 19/05/14
/*/
//----------------------------------------------------------
Static Function WmsV080Inf(cCarga,cPedido)
Local __cKey22   := VTDescKey(22)
Local __bkey22   := VTSetKey(22)
Local aSave    := VTSave()
Local aTemp    := {}
Local aTemp2   := {}
Local nPos     := 1
Local nPos2    := 1

//Desabilita tecla de atalho (Package)
VTSetKey(22,Nil)

aTemp := aClone(WmsV080Lb1(cCarga,cPedido))
While .t.
	VtClear()
	@ 00,00 VtSay Iif(__nOpc == 1, STR0045+'/'+STR0046+' '+cCarga+'/'+cPedido,STR0046+' '+cPedido) //Carga/Pedido //Pedido
	nPos := VTaBrowse(1,,,,{STR0006,STR0039},aTemp,{10,15},,nPos)  //Volume //Operador
	If VTLastkey() == 27
		Exit
	EndIf

	aTemp2:= aClone(Wmsv080Lb2(aTemp[nPos,1]))
	@ 00,00 VTSay STR0004 + aTemp[nPos,1] //Vol.
	nPos2 := VTaBrowse(1,,,,{STR0008,STR0018,STR0040,STR0040},aTemp2,{15,15,20,20},,nPos2) //Produto //Qtd.

EndDo
VtRestore(,,,,aSave)
//Restaura Tecla
VTSetKey(22,__bkey22, __cKey22)

Return ( Nil )

//----------------------------------------------------------
/*/{Protheus.doc} WmsV080Lb1
Carrega em um array os volumes e operadores da carga/pedido,
ou somente do pedido, dependendo da forma como está sendo 
montado o volume

@param   cCarga   Número da carga
@param   cPedido  Número do pedido


@version	P11
@since   09/10/06 - revisão 19/05/14
/*/
//----------------------------------------------------------
Static Function WmsV080Lb1(cCarga,cPedido)

Local aLbx1:= {}
Local cNomOpe := ''

DCU->(DbSetOrder(2))//DCU_FILIAL+DCU_CARGA+DCU_PEDIDO+DCU_CODVOL
DCU->(DbSeek(xFilial('DCU')+cCarga+cPedido))

While DCU->(!Eof()) .And. (DCU->(DCU_FILIAL+DCU_CARGA+DCU_PEDIDO) == xFilial('DCU')+DCS->(DCS_CARGA+DCS_PEDIDO))
	cNomOpe := Posicione('DCD',1,xFilial('DCD')+DCU->DCU_OPERAD,'DCD_NOMFUN')
	DCU->(AAdd(aLbx1,{DCU_CODVOL,cNomOpe}))
	DCU->(DbSkip())
EndDo

If Empty(aLbx1)
	aLbx1:= {{Space(15),Space(20)}}
EndIf

Return ( aLbx1 )

//----------------------------------------------------------
/*/{Protheus.doc} WmsV080Lb2
Carrega em um array os produtos, quantidades e a descrição
dos produtos contidos em um volume

@param   cVol  Código do volume

@version	P11
@since   09/10/06 - revisão 19/05/14
/*/
//----------------------------------------------------------
Static Function WmsV080Lb2(cVol)
Local aLbx2:={}

DCV->(DbSetOrder(1))//DCV_FILIAL+DCV_CODVOL+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT...
DCV->(DbSeek(xFilial('DCV')+cVol))
While DCV->(!Eof()) .And. (DCV->(DCV_FILIAL+DCV_CODVOL) == xFilial('DCV')+cVol)
	SB1->(DbSeek(xFilial('SB1')+DCV->DCV_CODPRO))
	DCV->(AAdd(aLbx2,{DCV_CODPRO,Str(DCV_QUANT,15,2),Subs(SB1->B1_DESC,01,20),Subs(SB1->B1_DESC,21,20)}))
	DCV->(DbSkip())
EndDo

If Empty(aLbx2)
	aLbx2:= {{Space(15),0}}
EndIf

Return ( aLbx2 )

//----------------------------------------------------------
/*/{Protheus.doc} WMV080Fina
Apresenta o status referente à montagem de volumes de uma
carga/pedido quando chega ao final do processo ou quando o 
usuário pressiona a tecla ESC

@param   cCarga   Número da carga
@param   cPedido  Número do pedido

@version	P11
@since   09/10/06 - revisão 19/05/14
/*/
//----------------------------------------------------------
Function WMV080Fina(cVolume,cCarga,cPedido)
Local cLocImp   := Space(TamSX3("CB5_CODIGO")[01])
Local lRet      := .T.
Local cQuery    := ''
Local cAliasDCU := ''

	VTClear()
	DLVTCabec(STR0054, .F., .F., .T.) //Montagem Volume
	@ 01,00 VTSay PadR(Iif(DCS->DCS_STATUS == "3",STR0011,STR0012), VTMaxCol()) //Finalizado/Em Andamento
	@ 02,00 VTSay Replicate("-",VTMaxCol())
	@ 04,00 VTSay Iif(__nOpc == 1, 'C: '+cCarga+' P:'+cPedido,'P: '+cPedido)
	@ 05,00 VTSay Replicate("-",VTMaxCol())
	DLVTRodaPe()
	If(DCS->DCS_STATUS == "3")
		//Pergunta se será feita a impressão da Etiqueta
		If VtYesNo(STR0030,STR0028) //Deseja imprimir as etiquetas de Volume?
			If Empty(SuperGetMV("MV_WMSLOCI",.F.,""))
				VtClear()
				@ 00,00 VtSay STR0031 //Informe o local
				@ 01,00 VtSay STR0032 //de Impressao:
				@ 02,00 VtGet cLocImp Picture "@!"
				VtRead
				If VtLastkey() == 27
					lRet := .F.
				EndIf
				If lRet
					If !CB5SetImp(cLocImp,IsTelNet())
						DLVTAviso(STR0028,STR0033) //Local de impressao invalido!
						lRet := .F.
					EndIf
				EndIf
			ElseIf !CB5SetImp(CBRLocImp("MV_WMSLOCI"),IsTelNet())
				DLVTAviso(STR0028,STR0033) //Local de impressao invalido!
				lRet := .F.
			EndIf
			If lRet
				cQuery := "SELECT DCU_CODVOL" 
				cQuery +=  " FROM "+RetSqlName('DCU')+" DCU"
				cQuery += " WHERE DCU_FILIAL = '"+xFilial('DCU')+"'"
				cQuery +=   " AND DCU_CARGA  = '"+DCS->DCS_CARGA+"'"
				cQuery +=   " AND DCU_PEDIDO = '"+DCS->DCS_PEDIDO+"'"
				cQuery +=   " AND DCU.D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
				cAliasDCU := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCU,.F.,.T.)
				While (cAliasDCU)->(!Eof())
					U_WMSR410A((cAliasDCU)->DCU_CODVOL,.T.)
					(cAliasDCU)->(DbSkip())
				EndDo
				(cAliasDCU)->(DbCloseArea())
				MSCBCLOSEPRINTER()
			EndIf
		EndIf
	EndIf

Return