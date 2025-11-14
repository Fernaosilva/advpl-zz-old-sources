#Include "Totvs.ch"
#Include "WMSDTCMontagemVolumeItens.ch"

//---------------------------------------------
/*/{Protheus.doc} WMSCLS0025
Função para permitir que a classe seja visualizada
no inspetor de objetos
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0025()
Return Nil
//-----------------------------------------
/*/{Protheus.doc} WMSDTCMontagemVolumeItens
Classe estrutura física
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//-----------------------------------------
CLASS WMSDTCMontagemVolumeItens FROM LongClassName
	// Data
	DATA oMntVol
	DATA oVolume
	DATA oVolItens
	DATA cPrdOri
	DATA cProduto
	DATA cLoteCtl
	DATA cNumLote
	DATA cItem
	DATA cStatus
	DATA nQtdOri
	DATA nQtdSep
	DATA nQtdEmb
	DATA dData
	DATA cHora
	DATA nTotOri
	DATA nTotSep
	DATA nTotEmb
	DATA cMntExc
	DATA nRecno
	DATA cErro
	DATA cIdDCF
	// Method
	METHOD New() CONSTRUCTOR
	METHOD GoToDCT(nRecno)
	METHOD LoadData(nIndex)
	METHOD AssignD0I()
	METHOD DeleteD0I()
	METHOD AssignDCT()
	METHOD RecordDCT()
	METHOD UpdateDCT()
	// Setters
	METHOD SetCarga(cCarga)
	METHOD SetPedido(cPedido)
	METHOD SetCodMnt(cCodMnt)
	METHOD SetPrdOri(cPrdOri)
	METHOD SetProduto(cProduto)
	METHOD SetLoteCtl(cLoteCtl)
	METHOD SetNumLote(cNumLote)
	METHOD SetStatus(cStatus)
	METHOD SetQtdOri(nQtdOri)
	METHOD SetQtdSep(nQtdSep)
	METHOD SetQtdEmb(nQtdEmb)
	METHOD SetLibPed(cLibPed)
	METHOD SetMntExc(cMntExc)
	METHOD SetIdDCF(cIdDCF)
	// Getters
	METHOD GetCarga()
	METHOD GetPedido()
	METHOD GetCodMnt()
	METHOD GetPrdOri()
	METHOD GetProduto()
	METHOD GetLoteCtl()
	METHOD GetNumLote()
	METHOD GetStatus()
	METHOD GetQtdOri()
	METHOD GetQtdSep()
	METHOD GetQtdEmb()
	METHOD GetQtdLib()
	METHOD GetTotOri()
	METHOD GetTotSep()
	METHOD GetTotEmb()
	METHOD GetTotLib()
	METHOD GetLibPed()
	METHOD GetMntExc()
	METHOD GetIdDCF()
	METHOD GetRecno()
	METHOD GetErro()
	// Metodos
	METHOD CalcMntVol(nAcao)
	METHOD VldPrdCmp(lEstorno)
	METHOD QtdPrdVol(lEstorno)
	METHOD LoadPrdVol(aProdutos,nQtde)
	METHOD MntPrdVol(aProdutos)
	METHOD RevMntVol(nQtdOri,nQtdSep)
	METHOD DelMntVol()
	METHOD Destroy()
	METHOD UpdQtdParc(nQtdQuebra,lBxEmp)
	METHOD GeraIdDCF()
	METHOD CalcQtdMnt()
	METHOD ChkQtdMnt(aIdDCFs)

ENDCLASS
//-----------------------------------------
/*/{Protheus.doc} New
Método construtor
@author alexsander.correa
@since 27/02/2015
@version 1.0
/*/
//-----------------------------------------
METHOD New() CLASS WMSDTCMontagemVolumeItens
	Self:oMntVol    := WMSDTCMontagemVolume():New()
	Self:oVolume    := WMSDTCVolume():New()
	Self:oVolume:oMntVol := Self:oMntVol //Faz com que classe aponte para o mesmo objeto (sincronismo)
	Self:oVolItens  := WMSDTCVolumeItens():New()
	Self:oVolItens:oVolume := Self:oVolume //Faz com que classe aponte para o mesmo objeto (sincronismo)
	Self:cPrdOri    := PadR("", TamSx3("DCT_PRDORI")[1])
	Self:cProduto   := PadR("", TamSx3("DCT_CODPRO")[1])
	Self:cLoteCtl   := PadR("", TamSx3("DCT_LOTE")[1])
	Self:cNumLote   := PadR("", TamSx3("DCT_SUBLOT")[1])
	Self:cStatus    := "1"
	Self:nQtdOri    := 0
	Self:nQtdSep    := 0
	Self:nQtdEmb    := 0
	Self:nTotOri    := 0
	Self:nTotSep    := 0
	Self:nTotEmb    := 0
	Self:cIdDCF     := ""
	Self:dData      := dDataBase
	Self:cHora      := Time()
	Self:nRecno     := 0
	Self:cErro      := ""
Return

METHOD Destroy() CLASS WMSDTCMontagemVolumeItens
	FreeObj(Self)
Return

//----------------------------------------
/*/{Protheus.doc} GoToDCF
Posicionamento para atualização das propriedades
@author felipe.m
@since 23/12/2014
@version 1.0
@param nRecnoDCT, numérico, (Descrição do parâmetro)
/*/
//----------------------------------------
METHOD GoToDCT(nRecno) CLASS WMSDTCMontagemVolumeItens
	Self:nRecno := nRecno
Return Self:LoadData(0)
//-----------------------------------------
/*/{Protheus.doc} LoadData
Carregamento dos dados DCT
@author alexsander.correa
@since 27/02/2015
@version 1.0
@param nIndex, numérico, (Descrição do parâmetro)
/*/
//-----------------------------------------
METHOD LoadData(nIndex) CLASS WMSDTCMontagemVolumeItens
Local aAreaAnt    := GetArea()
Local lRet        := .T.
Local cQuery      := ""
Local cAliasDCT   := ""
Local aDCT_QTSEPA := TamSx3("DCT_QTSEPA")
Local aDCT_QTEMBA := TamSx3("DCT_QTEMBA")
Local aDCT_QTORIG := TamSx3("DCT_QTORIG")
Local aAreaDCT    := DCT->(GetArea())
Default nIndex := 1
	Do Case
		Case nIndex == 0
			If Empty(Self:nRecno)
				lRet := .F.
			EndIf
		Case nIndex == 1 // DCT_FILIAL+DCT_CODMNT+DCT_CARGA+DCT_PEDIDO+DCT_PRDORI+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT
			If Empty(Self:GetPedido()) .Or. Empty(Self:cPrdOri) .Or. Empty(Self:cProduto) .Or. Empty(Self:GetCodMnt())
				lRet := .F.
			EndIf
		Otherwise
			lRet := .F.
	EndCase
	If !lRet
		Self:cErro := STR0002 // Dados para busca não foram informados!
	Else
		cQuery := " SELECT DCT.DCT_CARGA,"
		cQuery +=        " DCT.DCT_PEDIDO,"
		cQuery +=        " DCT.DCT_STATUS,"
		cQuery +=        " DCT.DCT_CODPRO,"
		cQuery +=        " DCT.DCT_LOTE,"
		cQuery +=        " DCT.DCT_SUBLOT,"
		cQuery +=        " DCT.DCT_QTSEPA,"
		cQuery +=        " DCT.DCT_QTEMBA,"
		cQuery +=        " DCT.DCT_CODMNT,"
		cQuery +=        " DCT.DCT_PRDORI,"
		cQuery +=        " DCT.DCT_DATA,"
		cQuery +=        " DCT.DCT_HORA,"
		cQuery +=        " DCT.DCT_QTORIG,"
		cQuery +=        " DCT.R_E_C_N_O_ RECNODCT"
		cQuery +=   " FROM "+RetSqlName("DCT")+" DCT"
		cQuery +=  " WHERE DCT.DCT_FILIAL = '"+xFilial("DCT")+"'"
		Do Case
			Case nIndex == 0
				cQuery += " AND DCT.R_E_C_N_O_ = " + AllTrim(Str(Self:nRecno))
			Case nIndex == 1
				cQuery += " AND DCT.DCT_CODMNT = '"+Self:GetCodMnt()+"'"
				If !Empty(Self:GetCarga()) .And. WmsCarga(Self:GetCarga())
					cQuery += " AND DCT.DCT_CARGA = '"+Self:GetCarga()+"'"
				EndIf
				cQuery += " AND DCT.DCT_PEDIDO = '"+Self:GetPedido()+"'"
				cQuery += " AND DCT.DCT_PRDORI = '"+Self:cPrdOri+"'"
				cQuery += " AND DCT.DCT_CODPRO = '"+Self:cProduto+"'"
				If !Empty(Self:cLoteCtl)
					cQuery += " AND DCT.DCT_LOTE = '"+Self:cLoteCtl+"'"
				Endif
				If !Empty(Self:cNumLote)
					cQuery += " AND DCT.DCT_SUBLOT = '"+Self:cNumLote+"'"
				EndIf
		EndCase
		cQuery +=   " AND DCT.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasDCT:= GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCT,.F.,.T.)
		TCSetField(cAliasDCT,'DCT_QTSEPA','N',aDCT_QTSEPA[1],aDCT_QTSEPA[2])
		TCSetField(cAliasDCT,'DCT_QTEMBA','N',aDCT_QTEMBA[1],aDCT_QTEMBA[2])
		TCSetField(cAliasDCT,'DCT_QTORIG','N',aDCT_QTORIG[1],aDCT_QTORIG[2])
		TcSetField(cAliasDCT,'DCT_DATA','D')
		If (lRet := (cAliasDCT)->(!Eof()))
			Self:SetCodMnt((cAliasDCT)->DCT_CODMNT)
			Self:SetCarga((cAliasDCT)->DCT_CARGA)
			Self:SetPedido((cAliasDCT)->DCT_PEDIDO)
			// Montagem
			Self:oMntVol:LoadData()
			// Busca dados lote/produto
			Self:SetPrdOri((cAliasDCT)->DCT_PRDORI)
			Self:SetProduto((cAliasDCT)->DCT_CODPRO)
			Self:SetLoteCtl((cAliasDCT)->DCT_LOTE)
			Self:SetNumLote((cAliasDCT)->DCT_SUBLOT)
			// Busca dados endereco origem
			// Dados complementares
			Self:cStatus  := (cAliasDCT)->DCT_STATUS
			Self:nQtdOri  := (cAliasDCT)->DCT_QTORIG
			Self:nQtdSep  := (cAliasDCT)->DCT_QTSEPA
			Self:nQtdEmb  := (cAliasDCT)->DCT_QTEMBA
			Self:dData    := (cAliasDCT)->DCT_DATA
			Self:cHora    := (cAliasDCT)->DCT_HORA
			Self:nRecno   := (cAliasDCT)->RECNODCT
		EndIf
		(cAliasDCT)->(dbCloseArea())
	EndIf
	RestArea(aAreaDCT)
	RestArea(aAreaAnt)
Return lRet
//-----------------------------------
// Setters
//-----------------------------------
METHOD SetCarga(cCarga) CLASS WMSDTCMontagemVolumeItens
	Self:oMntVol:SetCarga(cCarga)
Return

METHOD SetPedido(cPedido) CLASS WMSDTCMontagemVolumeItens
	Self:oMntVol:SetPedido(cPedido)
Return

METHOD SetCodMnt(cCodMnt) CLASS WMSDTCMontagemVolumeItens
	Self:oMntVol:SetCodMnt(cCodMnt)
Return

METHOD SetPrdOri(cPrdOri) CLASS WMSDTCMontagemVolumeItens
	Self:cPrdOri := PadR(cPrdOri, TamSx3("DCT_PRDORI")[1])
Return

METHOD SetProduto(cProduto) CLASS WMSDTCMontagemVolumeItens
	Self:cProduto := PadR(cProduto, TamSx3("DCT_CODPRO")[1])
Return

METHOD SetLoteCtl(cLoteCtl) CLASS WMSDTCMontagemVolumeItens
	Self:cLoteCtl := PadR(cLoteCtl, TamSx3("DCT_LOTE")[1])
Return

METHOD SetNumLote(cNumLote) CLASS WMSDTCMontagemVolumeItens
	Self:cNumLote := PadR(cNumLote, TamSx3("DCT_SUBLOT")[1])
Return

METHOD SetStatus(cStatus) CLASS WMSDTCMontagemVolumeItens
	Self:cStatus := PadR(cStatus, TamSx3("DCT_STATUS")[1])
Return

METHOD SetQtdOri(nQtdOri) CLASS WMSDTCMontagemVolumeItens
	Self:nQtdOri := nQtdOri
Return

METHOD SetQtdSep(nQtdSep) CLASS WMSDTCMontagemVolumeItens
	Self:nQtdSep := nQtdSep
Return

METHOD SetQtdEmb(nQtdEmb) CLASS WMSDTCMontagemVolumeItens
	Self:nQtdEmb := nQtdEmb
Return

METHOD SetLibPed(cLibPed) CLASS WMSDTCMontagemVolumeItens
	Self:oMntVol:SetLibPed(cLibPed)
Return

METHOD SetMntExc(cMntExc) CLASS WMSDTCMontagemVolumeItens
	Self:oMntVol:SetMntExc(cMntExc)
Return

METHOD SetIdDCF(cIdDCF) CLASS WMSDTCMontagemVolumeItens
	Self:cIdDCF := cIdDCF
Return
//-----------------------------------
// Getters
//-----------------------------------
METHOD GetCarga() CLASS WMSDTCMontagemVolumeItens
Return Self:oMntVol:GetCarga()

METHOD GetPedido() CLASS WMSDTCMontagemVolumeItens
Return Self:oMntVol:GetPedido()

METHOD GetCodMnt() CLASS WMSDTCMontagemVolumeItens
Return Self:oMntVol:GetCodMnt()

METHOD GetPrdOri() CLASS WMSDTCMontagemVolumeItens
Return Self:cPrdOri

METHOD GetProduto() CLASS WMSDTCMontagemVolumeItens
Return Self:cProduto

METHOD GetLoteCtl() CLASS WMSDTCMontagemVolumeItens
Return Self:cLoteCtl

METHOD GetNumLote() CLASS WMSDTCMontagemVolumeItens
Return Self:cNumLote

METHOD GetStatus() CLASS WMSDTCMontagemVolumeItens
Return Self:cStatus

METHOD GetQtdOri() CLASS WMSDTCMontagemVolumeItens
Return  Self:nQtdOri

METHOD GetQtdSep() CLASS WMSDTCMontagemVolumeItens
Return Self:nQtdSep

METHOD GetQtdEmb() CLASS WMSDTCMontagemVolumeItens
Return Self:nQtdEmb

METHOD GetTotOri() CLASS WMSDTCMontagemVolumeItens
Return Self:nTotOri

METHOD GetTotSep() CLASS WMSDTCMontagemVolumeItens
Return Self:nTotSep

METHOD GetTotEmb() CLASS WMSDTCMontagemVolumeItens
Return Self:nTotEmb

METHOD GetLibPed() CLASS WMSDTCMontagemVolumeItens
Return Self:oMntVol:GetLibPed()

METHOD GetMntExc() CLASS WMSDTCMontagemVolumeItens
Return Self:oMntVol:GetMntExc()

METHOD GetIdDCF() CLASS WMSDTCMontagemVolumeItens
Return Self:cIdDCF

METHOD GetRecno() CLASS WMSDTCMontagemVolumeItens
Return Self:nRecno

METHOD GetErro() CLASS WMSDTCMontagemVolumeItens
Return Self:cErro

//-----------------------------------------
/*/{Protheus.doc} AssignD0I
Cria registro na tabela de Mnt. Volume x OS

@author  felipe.m
@since   02/09/2016
@version 1.0
/*/
//-----------------------------------------
METHOD AssignD0I() CLASS WMSDTCMontagemVolumeItens
	D0I->(dbSetOrder(1)) // D0I_FILIAL+D0I_CODDIS+D0I_IDDCF
	If !D0I->(dbSeek(xFilial('D0I')+Self:GetCodMnt()+Self:GetIdDCF()))
		RecLock('D0I',.T.)
		D0I->D0I_FILIAL := xFilial('D0I')
		D0I->D0I_CODMNT := Self:GetCodMnt()
		D0I->D0I_IDDCF  := Self:GetIdDCF()
		D0I->(MsUnlock())
	EndIf
Return .T.

METHOD AssignDCT() CLASS WMSDTCMontagemVolumeItens
Local lRet    := .T.
Local nQtdOri := Self:nQtdOri
Local nQtdSep := Self:nQtdSep
Local lWmsNew := SuperGetMV("MV_WMSNEW",.F.,.F.)
Local aAreaAnt:= GetArea()
// Salva valor atual
Local cLibPed := Self:GetLibPed()
Local cMntExc := Self:GetMntExc()
	// Verifica se há montagem cadastra
	If Self:oMntVol:LoadData()
		// Verifica se montagem está liberada
		If Self:oMntVol:ChkPedFat()
			// Atualiza o objeto para manter a informação atual ao invés da antiga carregada no LoadData
			Self:SetLibPed(cLibPed)
			Self:SetMntExc(cMntExc)
			// Cria nova montagem
			If !Self:oMntVol:RecordDCS()
				lRet := .T.
				Self:cErro := Self:oMntVol:GetErro()
			EndIf
		EndIf
	Else
		// Cria nova montagem
		If !Self:oMntVol:RecordDCS()
			lRet := .F.
			Self:cErro := Self:oMntVol:GetErro()
		EndIf
	EndIf

	If lRet
		// Atualiza codigo da montagem
		If Self:LoadData()
			If lWmsNew
				Self:nQtdOri += nQtdOri
			Else
				Self:nQtdOri := nQtdOri
				Self:nQtdSep += nQtdSep
			EndIf
			lRet := Self:UpdateDCT()
		Else
			lRet := Self:RecordDCT()
		EndIf
		If lRet
			Self:AssignD0I()
		EndIf
	EndIf
	RestArea(aAreaAnt)
Return lRet

METHOD RecordDCT() CLASS WMSDTCMontagemVolumeItens
Local lRet   := .T.
	Self:cStatus := "1"
	DbSelectArea("DCT")
	DCT->(DbSetOrder(1)) // DCT_FILIAL+DCT_CODMNT+DCT_CARGA+DCT_PEDIDO+DCT_PRDORI+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT
	If !DCT->(dbSeek(xFilial("DCT")+Self:GetCodMnt()+Self:GetCarga()+Self:GetPedido()+Self:cPrdOri+Self:cProduto+Self:cLoteCtl+Self:cNumLote ))
		Reclock('DCT',.T.)
		DCT->DCT_Filial := xFilial("DCT")
		DCT->DCT_CODMNT := Self:GetCodMnt()
		DCT->DCT_CARGA  := Self:GetCarga()
		DCT->DCT_PEDIDO := Self:GetPedido()
		DCT->DCT_STATUS := Self:cStatus
		DCT->DCT_PRDORI := Self:cPrdOri
		DCT->DCT_CODPRO := Self:cProduto
		DCT->DCT_LOTE   := Self:cLoteCtl
		DCT->DCT_SUBLOT := Self:cNumLote
		DCT->DCT_QTORIG := Self:nQtdOri
		DCT->DCT_QTSEPA := Self:nQtdSep
		DCT->DCT_QTEMBA := Self:nQtdEmb
		DCT->(MsUnLock())
		// Grava recno
		Self:nRecno := DCT->(Recno())
		// Analise se produto é componente
		If DCT->DCT_CODPRO <> DCT->DCT_PRDORI
			If  !DCT->(dbSeek(xFilial("DCT")+Self:GetCodMnt()+Self:GetCarga()+Self:GetPedido()+Self:cPrdOri+Self:cPrdOri+Self:cLoteCtl+Self:cNumLote))
				RecLock('DCT', .T.)
				DCT->DCT_Filial := xFilial("DCT")
				DCT->DCT_CODMNT := Self:GetCodMnt()
				DCT->DCT_CARGA  := Self:GetCarga()
				DCT->DCT_PEDIDO := Self:GetPedido()
				DCT->DCT_STATUS := Self:cStatus
				DCT->DCT_PRDORI := Self:cPrdOri
				DCT->DCT_CODPRO := Self:cPrdOri
				DCT->DCT_LOTE   := Self:cLoteCtl
				DCT->DCT_SUBLOT := Self:cNumLote
				DCT->(MsUnLock())
			EndIf
			Self:CalcMntVol(1)
			RecLock('DCT', .F.)
			DCT->DCT_QTORIG := Self:nTotOri
			DCT->DCT_QTSEPA := Self:nTotSep
			DCT->DCT_QTEMBA := Self:nTotEmb
			DCT->DCT_STATUS := Self:cStatus
			DCT->(MsUnLock())
		EndIf

		If lRet
			// Atualiza quantidade original da montagem da carga
			If Self:CalcMntVol(2)
				Self:oMntVol:SetQtdOri(Self:nTotOri)
				Self:oMntVol:SetQtdSep(Self:nTotSep) // WMS Atual
				If !Self:oMntVol:UpdateDCS()
					lRet := .F.
					Self:cErro := Self:oMntVol:GetErro()
				EndIf
			EndIf
		EndIf

	Else
		lRet := .F.
		Self:cErro := STR0003 // Chave duplicada!
	EndIf
Return lRet

METHOD UpdateDCT() CLASS WMSDTCMontagemVolumeItens
Local lRet   := .T.
Local cStatus := ""
	If !Empty(Self:GetRecno())
		DCT->(dbGoTo( Self:GetRecno() ))
		// Status
		If QtdComp(Self:nQtdEmb) == 0
			Self:cStatus := '1' // Não Iniciado
		ElseIf QtdComp(Self:nQtdEmb) == QtdComp(Self:nQtdOri)
			Self:cStatus := '3' // Finalizado
		Else
			Self:cStatus := '2' // Em Andamento
		EndIf
		// Grava DCF
		RecLock('DCT', .F.)
		DCT->DCT_QTORIG := Self:nQtdOri
		DCT->DCT_QTSEPA := Self:nQtdSep
		DCT->DCT_QTEMBA := Self:nQtdEmb
		DCT->DCT_STATUS := Self:cStatus
		DCT->(MsUnLock())
		If DCT->DCT_CODPRO <> DCT->DCT_PRDORI
			If DCT->(dbSeek(xFilial("DCT")+DCT_CODMNT+DCT_CARGA+DCT_PEDIDO+DCT_PRDORI+DCT_PRDORI+DCT_LOTE+DCT_SUBLOT))
				Self:CalcMntVol(1)

				If QtdComp(Self:nTotEmb) == 0
					cStatus := '1' // Não Iniciado
				ElseIf QtdComp(Self:nTotEmb) == QtdComp(Self:nTotOri)
					cStatus := '3' // Finalizado
				Else
					cStatus := '2' // Em Andamento
				EndIf

				RecLock('DCT', .F.)
				DCT->DCT_QTORIG := Self:nTotOri
				DCT->DCT_QTSEPA := Self:nTotSep
				DCT->DCT_QTEMBA := Self:nTotEmb
				DCT->DCT_STATUS := cStatus
				DCT->(MsUnLock())
			EndIf
		EndIf

		If lRet
			// Atualiza quantidade original da montagem da carga
			If Self:CalcMntVol(2)
				Self:oMntVol:SetQtdOri(Self:nTotOri)
				Self:oMntVol:SetQtdSep(Self:nTotSep)
				Self:oMntVol:SetQtdEmb(Self:nTotEmb)
				If !Self:oMntVol:UpdateDCS()
					lRet := .F.
					Self:cErro := Self:oMntVol:GetErro()
				EndIf
			EndIf
		EndIf

	Else
		lRet := .F.
		Self:cErro := STR0004 // Dados não encontrados!
	EndIf
Return lRet

//-----------------------------------------------------------------------------
METHOD CalcMntVol(nAcao) CLASS WMSDTCMontagemVolumeItens
Local lRet      := .T.
Local aTamSx3   := TamSx3("DCT_QTORIG")
Local cAliasDCT := ""
Local cQuery    := ""
Local aAreaAnt  := GetArea()

Default nAcao := 1
	// ----------nAcao-----------
	// [1] - Totalizador do item da montagem de volume
	// [2] - Totalizador da montagem do volume
	Self:nTotOri := 0
	Self:nTotSep := 0
	Self:nTotEmb := 0

	cQuery := " SELECT "
	If nAcao == 1
		cQuery +=    " MIN(DCT.DCT_QTORIG / CASE WHEN D11.D11_QTMULT IS NULL THEN 1 ELSE D11.D11_QTMULT END) DCT_QTORIG,"
		cQuery +=    " MIN(DCT.DCT_QTSEPA / CASE WHEN D11.D11_QTMULT IS NULL THEN 1 ELSE D11.D11_QTMULT END) DCT_QTSEPA,"
		cQuery +=    " MIN(DCT.DCT_QTEMBA / CASE WHEN D11.D11_QTMULT IS NULL THEN 1 ELSE D11.D11_QTMULT END) DCT_QTEMBA"
	Else
		cQuery +=    " SUM(DCT.DCT_QTORIG) DCT_QTORIG,"
		cQuery +=    " SUM(DCT.DCT_QTSEPA) DCT_QTSEPA,"
		cQuery +=    " SUM(DCT.DCT_QTEMBA) DCT_QTEMBA"
	EndIf
	cQuery +=   " FROM "+RetSqlName("DCT")+" DCT"
	If nAcao == 1
		cQuery +=" LEFT JOIN "+RetSqlName("D11")+" D11"
		cQuery +=  " ON D11_FILIAL = '"+xFilial("D11")+"'"
		cQuery += " AND D11.D11_PRDORI = DCT.DCT_PRDORI"
		cQuery += " AND D11.D11_PRDCMP = DCT.DCT_CODPRO"
		cQuery += " AND D11.D_E_L_E_T_ = ' '"
	EndIf
	cQuery +=  " WHERE DCT.DCT_FILIAL = '"+xFilial("DCT")+"'"
	cQuery +=    " AND DCT.DCT_CARGA = '"+Self:oMntVol:GetCarga()+"'"
	cQuery +=    " AND DCT.DCT_PEDIDO = '"+Self:oMntVol:GetPedido()+"'"
	cQuery +=    " AND DCT.DCT_CODMNT = '"+Self:oMntVol:GetCodMnt()+"'"
	If nAcao == 1
		cQuery += " AND DCT.DCT_PRDORI = '"+Self:cPrdOri+"'"
		cQuery += " AND DCT.DCT_LOTE = '"+Self:cLoteCtl+"'"
		cQuery += " AND DCT.DCT_SUBLOT = '"+Self:cNumLote+"'"
		cQuery += " AND DCT.DCT_PRDORI <> DCT.DCT_CODPRO"
	Else
		cQuery += " AND DCT.DCT_PRDORI = DCT.DCT_CODPRO"
	EndIf
	cQuery +=    " AND DCT.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasDCT := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCT,.F.,.T.)
	TcSetField(cAliasDCT,'DCT_QTORIG','N',aTamSX3[1],aTamSX3[2])
	TcSetField(cAliasDCT,'DCT_QTSEPA','N',aTamSX3[1],aTamSX3[2])
	TcSetField(cAliasDCT,'DCT_QTEMBA','N',aTamSX3[1],aTamSX3[2])
	If (cAliasDCT)->(!Eof() )
		Self:nTotOri := Int((cAliasDCT)->DCT_QTORIG)
		Self:nTotSep := Int((cAliasDCT)->DCT_QTSEPA)
		Self:nTotEmb := Int((cAliasDCT)->DCT_QTEMBA)
	Else
		lRet := .F.
	EndIf
	(cAliasDCT)->(dbCloseArea())
	RestArea(aAreaAnt)
Return lRet

Return lRet

//-----------------------------------------------------------------------------
METHOD VldPrdCmp(lEstorno) CLASS WMSDTCMontagemVolumeItens
Local aAreaAnt  := GetArea()
Local cQuery    := ""
Local cAliasDCT := ""
Local nPrdOri   := 0
Local nOpcao    := 0
Local cPrdOriAnt:= ""
Default lEstorno:= .F.

	cQuery := " SELECT DCT_PRDORI"
	cQuery +=   " FROM "+RetSqlName("DCT")
	cQuery +=  " WHERE DCT_FILIAL = '"+xFilial("DCT")+"'"
	cQuery +=    " AND DCT_CODMNT = '"+Self:GetCodMnt()+"'"
	cQuery +=    " AND DCT_CARGA  = '"+Self:GetCarga()+"'"
	cQuery +=    " AND DCT_PEDIDO = '"+Self:GetPedido()+"'"
	cQuery +=    " AND DCT_CODPRO = '"+Self:cProduto+"'"
	If !Empty(Self:cLoteCtl)
		cQuery += " AND DCT_LOTE   = '"+Self:cLoteCtl+"'"
	EndIf
	If !Empty(Self:cNumLote)
		cQuery += " AND DCT_SUBLOT = '"+Self:cNumLote+"'"
	EndIf
	cQuery +=    " AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasDCT := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCT,.F.,.T.)
	(cAliasDCT)->(dbEval( {|| Iif(cPrdOriAnt!=DCT_PRDORI,nPrdOri++,), cPrdOriAnt := DCT_PRDORI }))
	// Pergunta o que deve considerar
	If nPrdOri > 1
		nOpcao := WmsMessage(STR0008,STR0007,4,.T.,{STR0009,STR0010}) // Montagem Volume // Considerar produto como: // Componente // Produto
	EndIf

	(cAliasDCT)->(dbGoTop())
	While (cAliasDCT)->(!Eof())
		If nPrdOri > 1
			// Quando "Componente", pula aquele que é produto
			If nOpcao == 1 .And. (cAliasDCT)->DCT_PRDORI == cProduto
				(cAliasDCT)->(DbSkip())
				Loop
			EndIf
			// Quando "Produto", pula aquele que é componente
			If nOpcao == 2 .And. (cAliasDCT)->DCT_PRDORI != cProduto
				(cAliasDCT)->(DbSkip())
				Loop
			EndIf
		EndIf
		Self:cPrdOri := (cAliasDCT)->DCT_PRDORI
		lAchou := .T.
		Exit
	EndDo
	(cAliasDCT)->(DbCloseArea())
	RestArea(aAreaAnt)
Return lAchou

//-----------------------------------------------------------------------------
// Permite carregar a quantidade do produto que está pendente de montagem de volumes
//-----------------------------------------------------------------------------
METHOD QtdPrdVol(lEstorno) CLASS WMSDTCMontagemVolumeItens
Local aAreaAnt  := GetArea()
Local cQuery    := ""
Local cAliasQry := GetNextAlias()
Local aTamSX3   := TamSx3('DCT_QTORIG')
Default lEstorno:= .F.

	Self:SetQtdOri(0)
	Self:SetQtdSep(0)
	Self:SetQtdEmb(0)

	cQuery := "SELECT SUM(DCT.DCT_QTORIG) DCT_QTORIG,"
	cQuery +=       " SUM(DCT.DCT_QTSEPA) DCT_QTSEPA,"
	If !lEstorno
		cQuery +=    " SUM(DCT.DCT_QTEMBA) DCT_QTEMBA"
	Else
		cQuery +=    " SUM(DCV.DCV_QUANT) DCT_QTEMBA"
	EndIf
	cQuery +=  " FROM " + RetSqlName('DCT') + " DCT"
	If lEstorno
		cQuery += "," + RetSqlName('DCV') + " DCV"
	EndIf
	cQuery += " WHERE DCT.DCT_FILIAL = '"+xFilial('DCT')+"'"
	cQuery +=   " AND DCT.DCT_CODMNT = '"+Self:GetCodMnt()+"'"
	cQuery +=   " AND DCT.DCT_CARGA  = '"+Self:GetCarga()+"'"
	cQuery +=   " AND DCT.DCT_PEDIDO = '"+Self:GetPedido()+"'"
	cQuery +=   " AND DCT.DCT_PRDORI = '"+Self:cPrdOri+"'"
	cQuery +=   " AND DCT.DCT_CODPRO = '"+Self:cProduto+"'"
	If !Empty(Self:cLoteCtl)
		cQuery += " AND DCT.DCT_LOTE   = '"+Self:cLoteCtl+"'"
	EndIf
	If !Empty(Self:cNumLote)
		cQuery += " AND DCT.DCT_SUBLOT = '"+Self:cNumLote+"'"
	EndIf
	cQuery +=   " AND DCT.D_E_L_E_T_ = ' '"
	If lEstorno
		cQuery += " AND DCV.DCV_FILIAL = '"+xFilial('DCV')+"'"
		cQuery += " AND DCV.DCV_CODVOL = '"+Self:oVolume:GetCodVol()+"'"
		cQuery += " AND DCV.DCV_CODMNT = DCT.DCT_CODMNT"
		cQuery += " AND DCV.DCV_CARGA  = DCT.DCT_CARGA "
		cQuery += " AND DCV.DCV_PEDIDO = DCT.DCT_PEDIDO"
		cQuery += " AND DCV.DCV_PRDORI = DCT.DCT_PRDORI"
		cQuery += " AND DCV.DCV_CODPRO = DCT.DCT_CODPRO"
		cQuery += " AND DCV.DCV_LOTE   = DCT.DCT_LOTE  "
		cQuery += " AND DCV.DCV_SUBLOT = DCT.DCT_SUBLOT"
		cQuery += " AND DCV.D_E_L_E_T_ = ' '"
	EndIf
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	TcSetField(cAliasQry,'DCT_QTORIG','N',aTamSX3[1],aTamSX3[2])
	TcSetField(cAliasQry,'DCT_QTSEPA','N',aTamSX3[1],aTamSX3[2])
	TcSetField(cAliasQry,'DCT_QTEMBA','N',aTamSX3[1],aTamSX3[2])
	If (cAliasQry)->(!Eof())
		Self:SetQtdOri((cAliasQry)->DCT_QTORIG)
		Self:SetQtdSep((cAliasQry)->DCT_QTSEPA)
		Self:SetQtdEmb((cAliasQry)->DCT_QTEMBA)
	EndIf
	(cAliasQry)->(DbCloseArea())
	RestArea(aAreaAnt)
Return Nil

//-----------------------------------------------------------------------------
// Carrega as quantidades a serem montadas volumes de acordo com os dados informados
// Pode ser que um produto informado gere mais de um registro em função de ser
// produto componente, ou controlar lote e não pedir lote no coletor
//-----------------------------------------------------------------------------
METHOD LoadPrdVol(aProdutos,nQtde) CLASS WMSDTCMontagemVolumeItens
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local cQuery     := ""
Local cAliasQry  := GetNextAlias()
Local aTamDCT    := TamSx3('DCT_QTORIG')
Local aTamD11    := {}
Local lVerChild  := .T.
Local lHasChild  := .F.
Local cLastChild := ""
Local nQtdPrd    := 0
Local nQtdOri    := 0
Local cProdAnt   := ""
Local lWmsNew    := SuperGetMV("MV_WMSNEW",.F.,.F.)
Default nQtde    := 0

	If lWmsNew
		// Guarda a quantidade total para rateio entre produtos filhos
		nQtdOri := nQtde
		aTamD11 := TamSx3('D11_QTMULT')
		// Esta query deve ordenar primeiro os produtos filhos quando possuir
		// pois neste caso o produto pai não poderá ser considerado e deverá ser descartado ficando por ultimo
		cQuery := "SELECT CASE WHEN D11.D11_QTMULT IS NULL THEN 2 ELSE 1 END ORD_PRDCMP,"
		cQuery +=       " DCT.DCT_PRDORI,"
		cQuery +=       " DCT.DCT_CODPRO,"
		cQuery +=       " DCT.DCT_LOTE,"
		cQuery +=       " DCT.DCT_SUBLOT,"
		cQuery +=       " (DCT.DCT_QTSEPA - DCT.DCT_QTEMBA) DCT_SALDO,"
		cQuery +=       " (CASE WHEN D11.D11_QTMULT IS NULL THEN 1 ELSE D11.D11_QTMULT END) D11_QTMULT"
		cQuery +=  " FROM "+RetSqlName("DCT")+" DCT"
		cQuery +=  " LEFT JOIN "+RetSqlName("D11")+" D11"
		cQuery +=    " ON D11.D11_FILIAL = '"+xFilial("D11")+"'"
		cQuery +=   " AND DCT.DCT_FILIAL = '"+xFilial("DCT")+"'"
		cQuery +=   " AND D11.D11_PRODUT = DCT.DCT_PRDORI"
		cQuery +=   " AND D11.D11_PRDORI = DCT.DCT_PRDORI"
		cQuery +=   " AND D11.D11_PRDCMP = DCT.DCT_CODPRO"
		cQuery +=   " AND D11.D_E_L_E_T_ = ' '"
		cQuery += " WHERE DCT.DCT_FILIAL = '"+xFilial("DCT")+"'"
		cQuery +=   " AND DCT.DCT_CODMNT = '"+Self:GetCodMnt()+"'"
		cQuery +=   " AND DCT.DCT_CARGA  = '"+Self:GetCarga()+"'"
		cQuery +=   " AND DCT.DCT_PEDIDO = '"+Self:GetPedido()+"'"
		cQuery +=   " AND DCT.DCT_PRDORI = '"+Self:cPrdOri+"'"
		If Self:cProduto != Self:cPrdOri
			cQuery += " AND DCT.DCT_CODPRO = '"+Self:cProduto+"'"
			lVerChild := .F. // Ja é produto filho, não precisa verificar
		EndIf
		If !Empty(Self:cLoteCtl)
			cQuery += " AND DCT.DCT_LOTE   = '"+Self:cLoteCtl+"'"
		EndIf
		If !Empty(Self:cNumLote)
			cQuery += " AND DCT.DCT_SUBLOT = '"+Self:cNumLote+"'"
		EndIf
		cQuery +=   " AND DCT.D_E_L_E_T_ = ' '"
		cQuery +=   " ORDER BY ORD_PRDCMP,DCT.DCT_CODPRO,DCT.DCT_LOTE,DCT.DCT_SUBLOT"
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
		TcSetField(cAliasQry,'ORD_PRDCMP','N',5,0)
		TcSetField(cAliasQry,'DCT_SALDO','N',aTamDCT[1],aTamDCT[2])
		TcSetField(cAliasQry,'D11_QTMULT','N',aTamD11[1],aTamD11[2])
		While (cAliasQry)->(!Eof())
			If (cAliasQry)->DCT_PRDORI != (cAliasQry)->DCT_CODPRO
				lHasChild := .T.
			EndIf
			If lVerChild .And. lHasChild .And.; //Se deve verificar os filhos e já encontrou um filho
				(cAliasQry)->DCT_PRDORI == (cAliasQry)->DCT_CODPRO // e o produto atual é o pai, sai fora
				Exit
			EndIf
			// Se mudou o filho ou é o primeiro restaura a quantidade original
			If Empty(cLastChild) .Or. cLastChild != (cAliasQry)->DCT_CODPRO
				// Se pro filho anterior não conseguiu atender tudo, sai fora
				If !Empty(cLastChild) .And. QtdComp(nQtde) > 0
					Exit
				EndIf
				nQtde := nQtdOri
				cLastChild := (cAliasQry)->DCT_CODPRO
			EndIf
			// Calcula a quantidade que pode ser "rateada" para este produto
			If QtdComp(nQtde) > Iif(!lVerChild,QtdComp((cAliasQry)->DCT_SALDO),QtdComp((cAliasQry)->DCT_SALDO / (cAliasQry)->D11_QTMULT))
				nQtdPrd := (cAliasQry)->DCT_SALDO
				nQtde   -= Iif(!lVerChild,(cAliasQry)->DCT_SALDO,((cAliasQry)->DCT_SALDO / (cAliasQry)->D11_QTMULT))
			Else
				nQtdPrd := Iif(!lVerChild,nQtde,(nQtde * (cAliasQry)->D11_QTMULT))
				nQtde   := 0
			EndIf
			// Adiciona o produto no array de produtos a serem colocados no volume
			If QtdComp(nQtdPrd) > 0
				AAdd(aProdutos, {(cAliasQry)->DCT_CODPRO, (cAliasQry)->DCT_LOTE, (cAliasQry)->DCT_SUBLOT, nQtdPrd, (cAliasQry)->DCT_PRDORI})
			EndIf
			cProdAnt := (cAliasQry)->DCT_CODPRO
			// Se não é produto componente e zerou a quantidade, deve sair
			If lVerChild .And. !lHasChild .And. QtdComp(nQtde) == 0
				Exit
			EndIf
			(cAliasQry)->(DbSkip())
		EndDo
	Else
		cQuery := "SELECT DCT.DCT_PRDORI,"
		cQuery +=       " DCT.DCT_CODPRO,"
		cQuery +=       " DCT.DCT_LOTE,"
		cQuery +=       " DCT.DCT_SUBLOT,"
		cQuery +=       " (DCT.DCT_QTSEPA - DCT.DCT_QTEMBA) DCT_SALDO"
		cQuery +=  " FROM "+RetSqlName("DCT")+" DCT"
		cQuery += " WHERE DCT.DCT_FILIAL = '"+xFilial("DCT")+"'"
		cQuery +=   " AND DCT.DCT_CODMNT = '"+Self:GetCodMnt()+"'"
		cQuery +=   " AND DCT.DCT_CARGA  = '"+Self:GetCarga()+"'"
		cQuery +=   " AND DCT.DCT_PEDIDO = '"+Self:GetPedido()+"'"
		cQuery +=   " AND DCT.DCT_PRDORI = '"+Self:cPrdOri+"'"
		If !Empty(Self:cLoteCtl)
			cQuery += " AND DCT.DCT_LOTE   = '"+Self:cLoteCtl+"'"
		EndIf
		If !Empty(Self:cNumLote)
			cQuery += " AND DCT.DCT_SUBLOT = '"+Self:cNumLote+"'"
		EndIf
		cQuery +=   " AND DCT.D_E_L_E_T_ = ' '"
		cQuery +=   " ORDER BY DCT.DCT_CODPRO,DCT.DCT_LOTE,DCT.DCT_SUBLOT"
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
		TcSetField(cAliasQry,'DCT_SALDO','N',aTamDCT[1],aTamDCT[2])
		While (cAliasQry)->(!Eof())
			// Calcula a quantidade que pode ser "rateada" para este produto
			If QtdComp(nQtde) > QtdComp((cAliasQry)->DCT_SALDO)
				nQtdPrd := (cAliasQry)->DCT_SALDO
				nQtde   -= (cAliasQry)->DCT_SALDO
			Else
				nQtdPrd := nQtde
				nQtde   := 0
			EndIf
			// Adiciona o produto no array de produtos a serem colocados no volume
			If QtdComp(nQtdPrd) > 0
				AAdd(aProdutos, {(cAliasQry)->DCT_CODPRO, (cAliasQry)->DCT_LOTE, (cAliasQry)->DCT_SUBLOT, nQtdPrd, (cAliasQry)->DCT_PRDORI})
			EndIf
			// Se zerou a quantidade, deve sair
			If QtdComp(nQtde) == 0
				Exit
			EndIf
			(cAliasQry)->(DbSkip())
		EndDo
	EndIf
	(cAliasQry)->(DbCloseArea())
	// Se sobrou quantidade de um produto filho ou do produto normal
	If QtdComp(nQtde) > 0
		Self:cErro := WmsFmtMsg(STR0006,{{"[VAR01]",cProdAnt}}) //"Quantidade em volumes mais informada ultrapassa a quantidade separada do produto [VAR01]."
		lRet := .F.
	EndIf
	RestArea(aAreaAnt)
Return lRet

//-----------------------------------------------------------------------------
METHOD MntPrdVol(aProdutos) CLASS WMSDTCMontagemVolumeItens
Local lRet        := .T.
Local cQuery      := ''
Local cAliasSC9   := ''
Local cAliasDCV   := ''
Local oProdComp   := WMSDTCProdutoComponente():New()
Local nY          := 0
Local nQtdVol     := 0
Local nQtdMult    := 1
Local nQtdTot     := 0
Local nQtdSld     := 0
Local aTamSC9     := TamSx3('C9_QTDLIB')
Local aTamDCV     := TamSx3('DCV_QUANT')
Local lCarga      := WmsCarga(Self:GetCarga())

	Begin Transaction

	Self:oVolItens:SetCodOpe(__cUserID)

	For nY := 1  To Len(aProdutos)
		Self:cProduto := aProdutos[nY,1]
		Self:cLoteCtl := aProdutos[nY,2]
		Self:cNumLote := aProdutos[nY,3]
		Self:cPrdOri  := aProdutos[nY,5]
		If Self:LoadData()
			nQtdTot := aProdutos[nY,4]
			nQtdMult := 1
			// Verifica se o produto é um filho
			If aProdutos[nY,1] != aProdutos[nY,5]
				oProdComp:SetPrdCmp(aProdutos[nY,1])
				If oProdComp:LoadData(2)
					nQtdMult := oProdComp:GetQtMult()
				EndIf
			EndIf
			nQtdTot := aProdutos[nY,4] / nQtdMult
			// Buscar o item e sequen da SC9 correspondente
			cQuery := "SELECT C9_ITEM,"
			cQuery +=       " C9_SEQUEN,"
			cQuery +=       " C9_QTDLIB"
			cQuery +=  " FROM "+RetSqlName('SC9')+" SC9"
			cQuery += " WHERE C9_FILIAL = '"+xFilial('SC9')+"'"
			If lCarga
				cQuery += " AND C9_CARGA = '"+Self:GetCarga()+"'"
			EndIf
			cQuery +=   " AND C9_PEDIDO  = '"+Self:GetPedido()+"'"
			cQuery +=   " AND C9_PRODUTO = '"+Self:cPrdOri+"'"
			cQuery +=   " AND C9_LOTECTL = '"+Self:cLoteCtl+"'"
			cQuery +=   " AND C9_NUMLOTE = '"+Self:cNumLote+"'"
			cQuery +=   " AND C9_BLWMS   = '01'"
			cQuery +=   " AND C9_BLEST   = '  '"
			cQuery +=   " AND D_E_L_E_T_ = ' '"
			cQuery += " ORDER BY C9_ITEM, C9_SEQUEN"
			cQuery := ChangeQuery(cQuery)
			cAliasSC9 := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSC9,.F.,.T.)
			TcSetField(cAliasSC9,'C9_QTDLIB','N',aTamSC9[1],aTamSC9[2])
			If (cAliasSC9)->(Eof())
				Self:cErro := STR0011+" "+; // "Não foi encontrado a liberação do pedido:[VAR01]"
							  Iif(lCarga,STR0012+" ","")+; // "carga:[VAR02]"
							  STR0013+" "+; // "produto:[VAR03]"
							  Iif(!Empty(Self:cLoteCtl),STR0014,"") // "lote:[VAR04]"
			
				Self:cErro := WmsFmtMsg(Self:cErro,{{"[VAR01]",Self:GetPedido()},{"[VAR02]",Self:GetCarga()},{"[VAR03]",Self:cPrdOri},{"[VAR04]",Self:cLoteCtl}})
				lRet := .F.
			EndIf
			Do While lRet .And. (cAliasSC9)->(!Eof()) .And. nQtdTot > 0
				// É preciso descontar a quantidade embalada em volumes anteriores
				cQuery := "SELECT SUM(DCV_QUANT) AS SOMADCV"
				cQuery +=  " FROM "+RetSqlName('DCV')+" DCV"
				cQuery += " WHERE DCV_FILIAL = '"+xFilial('DCV')+"'"
				cQuery +=   " AND DCV_CODMNT = '"+Self:GetCodMnt()+"'"
				cQuery +=   " AND DCV_CARGA  = '"+Self:GetCarga()+"'"
				cQuery +=   " AND DCV_PEDIDO = '"+Self:GetPedido()+"'"
				cQuery +=   " AND DCV_PRDORI = '"+Self:cPrdOri+"'"
				cQuery +=   " AND DCV_CODPRO = '"+Self:cProduto+"'"
				cQuery +=   " AND DCV_LOTE   = '"+Self:cLoteCtl+"'"
				cQuery +=   " AND DCV_SUBLOT = '"+Self:cNumLote+"'"
				cQuery +=   " AND DCV_ITEM   = '"+(cAliasSC9)->C9_ITEM+"'"
				cQuery +=   " AND DCV_SEQUEN = '"+(cAliasSC9)->C9_SEQUEN+"'"
				cQuery +=   " AND DCV_STATUS = '1'"
				cQuery +=   " AND D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
				cAliasDCV := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCV,.F.,.T.)
				TcSetField(cAliasDCV,'SOMADCV','N',aTamDCV[1],aTamDCV[2])

				nQtdSld := ((cAliasSC9)->C9_QTDLIB - ((cAliasDCV)->SOMADCV / nQtdMult))
				(cAliasDCV)->(dbCloseArea())

				If QtdComp(nQtdSld) > QtdComp(nQtdTot)
					nQtdVol := nQtdTot * nQtdMult
				Else
					nQtdVol := nQtdSld * nQtdMult
				EndIf
				If QtdComp(nQtdVol) <= 0
					(cAliasSC9)->(dbSkip())
					Loop
				EndIf
				nQtdTot -= (nQtdVol / nQtdMult)
				// DCV
				Self:oVolItens:SetDtIni(dDataBase)
				Self:oVolItens:SetHrIni(Time())
				Self:oVolItens:SetPrdOri(Self:cPrdOri)
				Self:oVolItens:SetProduto(Self:cProduto)
				Self:oVolItens:SetLoteCtl(Self:cLoteCtl)
				Self:oVolItens:SetNumLote(Self:cNumLote)
				Self:oVolItens:SetItem((cAliasSC9)->C9_ITEM)
				Self:oVolItens:SetSequen((cAliasSC9)->C9_SEQUEN)
				Self:oVolItens:SetQuant(nQtdVol)
				Self:oVolItens:AssignDCV()
				// DCT
				Self:SetQtdEmb(Self:GetQtdEmb() + nQtdVol)
				Self:UpdateDCT()
			EndDo
			(cAliasSC9)->(dbCloseArea())
		EndIf
		If !lRet
			Exit
		EndIf
	Next nY
	// Atualiza o status para da DCV para liberado
	If lRet .And. Self:oMntVol:GetLibPed() == "6" .And. Self:oMntVol:GetStatus() == "3"
		Self:oMntVol:LiberSC9()
	EndIf
	If !lRet
		DisarmTransaction()
	EndIf
	End Transaction

Return lRet

//-----------------------------------------------------------------------------
METHOD RevMntVol(nQtdOri,nQtdSep) CLASS WMSDTCMontagemVolumeItens
Local lRet := .T.
Local cStatus := ""

	If QtdComp(Self:nQtdOri-nQtdOri) <= 0
		DCT->(dbGoTo( Self:GetRecno() ))
		RecLock('DCT', .F.)
		DCT->(dbDelete())
		DCT->(MsUnLock())
		If DCT->DCT_CODPRO <> DCT->DCT_PRDORI
			DCT->(DbSetOrder(1)) // DCT_FILIAL+DCT_CODMNT+DCT_CARGA+DCT_PEDIDO+DCT_PRDORI+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT
			If DCT->(dbSeek(xFilial("DCT")+DCT_CODMNT+DCT_CARGA+DCT_PEDIDO+DCT_PRDORI+DCT_PRDORI+DCT_LOTE+DCT_SUBLOT))
				Self:CalcMntVol(1)
				RecLock('DCT', .F.)
				If QtdComp(Self:nTotOri) <= 0
					DCT->(dbDelete())
				Else
					If QtdComp(Self:nTotEmb) == 0
						cStatus := '1' // Não Iniciado
					ElseIf QtdComp(Self:nTotEmb) == QtdComp(Self:nTotOri)
						cStatus := '3' // Finalizado
					Else
						cStatus := '2' // Em Andamento
					EndIf
					RecLock('DCT', .F.)
					DCT->DCT_QTORIG := Self:nTotOri
					DCT->DCT_QTSEPA := Self:nTotSep
					DCT->DCT_QTEMBA := Self:nTotEmb
					DCT->DCT_STATUS := cStatus
				EndIf
				DCT->(MsUnLock())
			EndIf
		EndIf
		// Recalcula a quantidade original da capa
		Self:CalcMntVol(2)
		If QtdComp(Self:nTotOri) <= 0
			lRet := Self:oMntVol:ExcludeDCS()
			// Delete D0I
			If lRet
				Self:DeleteD0I()
			EndIf
		Else
			Self:oMntVol:SetQtdOri(Self:nTotOri)
			Self:oMntVol:SetQtdSep(Self:nTotSep)
			Self:oMntVol:SetQtdEmb(Self:nTotEmb)
			lRet := Self:oMntVol:UpdateDCS()
		EndIf
	Else
		Self:nQtdOri -= nQtdOri
		Self:nQtdSep -= nQtdSep
		lRet := Self:UpdateDCT()
	EndIf
	If !lRet
		Self:cErro := STR0005  // Problemas no processo de estorno da montagem de volume (RevMntVol)!
	EndIf
Return lRet

METHOD DelMntVol() CLASS WMSDTCMontagemVolumeItens
Local lRet      := .T.
Local cAliasDCT := ""
	// Exclui DCT
	cQuery := " SELECT DCT.R_E_C_N_O_ RECNODCT"
	cQuery +=   " FROM "+RetSqlName("DCT")+" DCT"
	cQuery +=  " WHERE DCT.DCT_FILIAL = '"+xFilial("DCT")+"'"
	cQuery +=    " AND DCT.DCT_CARGA = '"+Self:oMntVol:GetCarga()+"'"
	cQuery +=    " AND DCT.DCT_PEDIDO = '"+Self:oMntVol:GetPedido()+"'"
	cQuery +=    " AND DCT.DCT_CODMNT = '"+Self:oMntVol:GetCodMnt()+"'"
	If Self:cProduto != Self:cPrdOri
		cQuery +=    " AND DCT.DCT_PRDORI = '"+Self:cPrdOri+"'"
	Else
		cQuery +=    " AND DCT.DCT_CODPRO = '"+Self:cProduto+"'"
		cQuery +=    " AND DCT.DCT_PRDORI = '"+Self:cPrdOri+"'"
	EndIf
	cQuery +=    " AND DCT.DCT_QTORIG <= 0"
	cQuery +=    " AND DCT.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasDCT := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCT,.F.,.T.)
	Do While (cAliasDCT)->(!Eof())
		DCT->(dbGoTo((cAliasDCT)->RECNODCT))
		RecLock('DCT', .F.)
		DCT->(dbDelete())
		DCT->(MsUnLock())
		(cAliasDCT)->(dbSkip())
	EndDo
	(cAliasDCT)->(dbCloseArea())
	// Recalcula DCS cada vez que um DCT é excluído, excluindo quando chega a 0
	Self:CalcMntVol(2)
	If QtdComp(Self:nTotOri) <= 0
		lRet := Self:oMntVol:ExcludeDCS()
		// Delete D0I
		If lRet
			Self:DeleteD0I()
		EndIf
	Else
		Self:oMntVol:SetQtdOri(Self:nTotOri)
		Self:oMntVol:SetQtdSep(Self:nTotSep)
		Self:oMntVol:SetQtdEmb(Self:nTotEmb)
		lRet := Self:oMntVol:UpdateDCS()
	EndIf
Return lRet

METHOD UpdQtdParc(nQtdQuebra,lBxEmp) CLASS WMSDTCMontagemVolumeItens
Local aAreaAnt := GetArea()
Local cQuery := ""
Local cAliasQry := ""
	cQuery := "SELECT DCT.R_E_C_N_O_ RECNODCT,"
	cQuery +=       " CASE WHEN D11.D11_QTMULT IS NULL THEN 1 ELSE D11.D11_QTMULT END D11_QTMULT"
	cQuery +=  " FROM "+RetSqlName("DCT")+" DCT"
	cQuery +=  " LEFT JOIN "+RetSqlName("D11")+" D11"
	cQuery +=    " ON D11.D11_FILIAL = '"+xFilial("D11")+"'"
	cQuery +=   " AND DCT.DCT_FILIAL = '"+xFilial("DCT")+"'"
	cQuery +=   " AND D11.D11_PRDORI = DCT.DCT_PRDORI"
	cQuery +=   " AND D11.D11_PRDCMP = DCT.DCT_CODPRO"
	cQuery +=   " AND D11.D_E_L_E_T_ = ' '"
	cQuery += " WHERE DCT.DCT_FILIAL = '"+xFilial("DCT")+"'"
	cQuery +=   " AND DCT.DCT_CODMNT = '"+Self:GetCodMnt()+"'"
	cQuery +=   " AND DCT.DCT_CARGA = '"+Self:GetCarga()+"'"
	cQuery +=   " AND DCT.DCT_PEDIDO = '"+Self:GetPedido()+"'"
	cQuery +=   " AND DCT.DCT_PRDORI = '"+Self:cPrdOri+"'"
	cQuery +=   " AND DCT.DCT_LOTE = '"+Self:cLoteCtl+"'"
	cQuery +=   " AND DCT.DCT_SUBLOT = '"+Self:cNumLote+"'"
	cQuery +=   " AND DCT.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	Do While (cAliasQry)->(!Eof())
		Self:GoToDCT((cAliasQry)->RECNODCT)
		Self:nQtdOri -= (nQtdQuebra * (cAliasQry)->D11_QTMULT)
		If lBxEmp
			Self:nQtdSep -= (nQtdQuebra * (cAliasQry)->D11_QTMULT)
		EndIf
		If Self:UpdateDCT()
			Self:DelMntVol()
		EndIf
		(cAliasQry)->(dbSkip())
	EndDo
	// Liberação dos pedidos do volume
	If Self:oMntVol:GetLibPed() == "6" .And. Self:oMntVol:GetStatus() == "3"
		Self:oMntVol:LiberSC9()
	EndIf
RestArea(aAreaAnt)
Return Nil

METHOD DeleteD0I() CLASS WMSDTCMontagemVolumeItens
	D0I->(DbSetOrder(1)) // D0I_FILIAL+D0I_CODMNT+D0I_IDDCF
	If D0I->(DbSeek(xFilial('D0I')+Self:GetCodMnt()+Self:GetIdDCF()))
		RecLock('D0I',.F.)
		D0I->(DbDelete())
		D0I->(MsUnlock())
	EndIf
Return .T.

METHOD GeraIdDCF() CLASS WMSDTCMontagemVolumeItens
Local aIdDCFs  := {}
Local aAreaD0I := D0I->(GetArea())

	D0I->(dbSetOrder(1)) // D0I_FILIAL+D0I_CODMNT+D0I_IDDCF
	D0I->(dbSeek(xFilial('D0I')+Self:GetCodMnt()))
	Do While D0I->(!Eof()) .And. D0I->D0I_CODMNT == Self:GetCodMnt()
		Aadd(aIdDCFs,D0I->D0I_IDDCF)
		D0I->(dbSkip())
	EndDo
	RestArea(aAreaD0I)

Return aIdDCFs

METHOD CalcQtdMnt() CLASS WMSDTCMontagemVolumeItens
Local nQtdOri   := 0
Local nQtdEmb   := 0
Local cQuery    := ""
Local cAliasDCT := ""
Local aRetorno  := {}

	// Verifica a quantidade distribuida
	cQuery := " SELECT SUM(DCT.DCT_QTORIG) DCT_QTORIG,"
	cQuery +=        " SUM(DCT.DCT_QTEMBA) DCT_QTEMBA"
	cQuery +=   " FROM "+RetSqlName("DCT")+" DCT"
	cQuery +=  " WHERE DCT.DCT_FILIAL = '"+xFilial("DCT")+"'"
	If !Empty(Self:GetCarga()) .And. WmsCarga(Self:GetCarga())
		cQuery +=    " AND DCT.DCT_CARGA  = '"+Self:GetCarga()+"'"
	EndIf
	cQuery +=    " AND DCT.DCT_PEDIDO = '"+Self:GetPedido()+"'"
	cQuery +=    " AND DCT.DCT_PRDORI = '"+Self:cPrdOri+"'"
	cQuery +=    " AND DCT.DCT_CODPRO = '"+Self:cProduto+"'"
	If !Empty(Self:cLoteCtl)
		cQuery += " AND DCT.DCT_LOTE = '"+Self:cLoteCtl+"'"
	EndIf
	If !Empty(Self:cNumLote)
		cQuery += " AND DCT.DCT_SUBLOT = '"+Self:cNumLote+"'"
	EndIf
	cQuery +=    " AND DCT.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasDCT := GetNextAlias()
	aTamSX3 := TamSx3("DCT_QTORIG")
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCT,.F.,.T.)
	TcSetField(cAliasDCT,'DCT_QTORIG','N',aTamSx3[1],aTamSx3[2])
	TcSetField(cAliasDCT,'DCT_QTEMBA','N',aTamSx3[1],aTamSx3[2])
	If (cAliasDCT)->(!Eof())
		nQtdOri := (cAliasDCT)->DCT_QTORIG
		nQtdEmb := (cAliasDCT)->DCT_QTEMBA
	EndIf
	(cAliasDCT)->(dbCloseArea())
Return {nQtdOri,nQtdEmb}

METHOD ChkQtdMnt(aIdDCFs) CLASS WMSDTCMontagemVolumeItens
Local nQtdMnt   := 0
Local nQtdOri   := 0
Local cQuery    := ""
Local cAliasDCT := ""
Local cAliasD12 := ""
Local cIdDCFs   := ""
Local nI        := 0
Local aOrdSer   := {}
Local aTamSx3   := {}

Default aIdDCFs   := {}
	// Verifica a quantidade distribuida
	cQuery := " SELECT SUM(DCT.DCT_QTEMBA) DCT_QTEMBA"
	cQuery +=   " FROM "+RetSqlName("DCT")+" DCT"
	cQuery +=  " WHERE DCT.DCT_FILIAL = '"+xFilial("DCT")+"'"
	If !Empty(Self:GetCarga()) .And. WmsCarga(Self:GetCarga())
		cQuery +=    " AND DCT.DCT_CARGA  = '"+Self:GetCarga()+"'"
	EndIf
	cQuery +=    " AND DCT.DCT_PEDIDO = '"+Self:GetPedido()+"'"
	cQuery +=    " AND DCT.DCT_PRDORI = '"+Self:cPrdOri+"'"
	cQuery +=    " AND DCT.DCT_CODPRO = '"+Self:cProduto+"'"
	If !Empty(Self:cLoteCtl)
		cQuery += " AND DCT.DCT_LOTE = '"+Self:cLoteCtl+"'"
	EndIf
	If !Empty(Self:cNumLote)
		cQuery += " AND DCT.DCT_SUBLOT = '"+Self:cNumLote+"'"
	EndIf
	cQuery +=    " AND DCT.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasDCT := GetNextAlias()
	aTamSX3 := TamSx3("DCT_QTEMBA")
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCT,.F.,.T.)
	TcSetField(cAliasDCT,'DCT_QTEMBA','N',aTamSx3[1],aTamSx3[2])
	If (cAliasDCT)->(!Eof())
		nQtdTot := (cAliasDCT)->DCT_QTEMBA
	EndIf
	(cAliasDCT)->(dbCloseArea())
	// Verifica a quantidade origem
	cQuery := " SELECT DCR.DCR_IDDCF,"
	cquery +=        " SUM(DCR.DCR_QUANT) DCR_QUANT"
	cQuery +=   " FROM "+RetSqlName("D12")+" D12"
	cQuery +=  " INNER JOIN "+RetSqlName("D0I")+" D0I"
	cQuery +=     " ON D0I.D0I_FILIAL = '"+xFilial("D0I")+"'"
	cQuery +=    " AND D0I.D_E_L_E_T_ = ' '"
	cQuery +=  " INNER JOIN "+RetSqlName("DCR")+" DCR"
	cQuery +=     " ON DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=    " AND DCR.DCR_IDDCF = D0I.D0I_IDDCF"
	cQuery +=    " AND DCR.D_E_L_E_T_ = ' '"
	cQuery +=  " INNER JOIN "+RetSqlName("DCF")+" DCF"
	cQuery +=     " ON DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
	cQuery +=    " AND DCF.DCF_ID = D0I.D0I_IDDCF
	cQuery +=    " AND DCF.D_E_L_E_T_ = ' '
	cQuery +=  " WHERE D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=    " AND D12.D12_IDDCF = DCR.DCR_IDORI"
	cQuery +=    " AND D12.D12_IDMOV = DCR.DCR_IDMOV"
	cQuery +=    " AND D12.D12_IDOPER = DCR.DCR_IDOPER"
	If !Empty(Self:GetCarga()) .And. WmsCarga(Self:GetCarga())
		cQuery +=    " AND D12.D12_CARGA  = '"+Self:GetCarga()+"'"
	EndIf
	cQuery +=    " AND D12.D12_DOC = '"+Self:GetPedido()+"'"
	cQuery +=    " AND D12.D12_PRDORI = '"+Self:cPrdOri+"'"
	cQuery +=    " AND D12.D12_PRODUT = '"+Self:cProduto+"'"
	If !Empty(Self:cLoteCtl)
		cQuery += " AND D12.D12_LOTECT = '"+Self:cLoteCtl+"'"
	EndIf
	If !Empty(Self:cNumLote)
		cQuery += " AND D12.D12_NUMLOT = '"+Self:cNumLote+"'"
	EndIf
	cQuery +=    " AND D12.D12_ATUEST = '1'"
	cQuery +=    " AND D12.D12_STATUS = '1'"
	cQuery +=    " AND D12.D_E_L_E_T_ = ' '"
	cQuery +=  " GROUP BY DCR.DCR_IDDCF"
	cQuery := ChangeQuery(cQuery)
	cAliasD12 := GetNextAlias()
	aTamSX3 := TamSx3("DCR_QUANT")
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD12,.F.,.T.)
	TcSetField(cAliasD12,'DCR_QUANT','N',aTamSx3[1],aTamSx3[2])
	Do While (cAliasD12)->(!Eof())
		cIdDCF  := (cAliasD12)->DCR_IDDCF
		nQtdMov := (cAliasD12)->DCR_QUANT
		nQtdMnt := 0
		If QtdComp(nQtdTot) > QtdComp(0)
			If QtdComp(nQtdTot) > QtdComp(nQtdMov)
				nQtdMnt := nQtdMov
			Else
				nQtdMnt := nQtdTot
			EndIf
			nQtdTot -= nQtdMnt
		EndIf
		aAdd(aOrdSer,{cIdDCF,nQtdMov,nQtdMnt})
		(cAliasD12)->(dbSkip())
	EndDo
	(cAliasD12)->(dbCloseArea())
	// Inicializa quantidades
	nQtdOri := 0
	nQtdMnt := 0
	// Monta os id dcfs
	For nI := 1 To Len(aIdDCFs)
		If (nPos := AScan(aOrdSer, { |x| x[1] == aIdDCFs[nI] })) > 0
			nQtdOri += aOrdSer[nPos][2]
			nQtdMnt += aOrdSer[nPos][3]
		EndIf
	Next nI
Return {nQtdOri,nQtdMnt}
