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
	METHOD RevMntVol(nQtdOri,nQtdSep)
	METHOD DelMntVol()
	METHOD Destroy()
	METHOD UpdQtdParc(nQtdQuebra,lBxEmp)
	METHOD GerAIdDCF()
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
	Self:oVolItens  := WMSDTCVolumeItens():New()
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
Local aAreaAnt:= GetArea()
	// Verifica se há montagem cadastra
	If Self:oMntVol:LoadData()
		// Verifica se montagem está liberada
		If Self:oMntVol:ChkPedFat()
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
			Self:nQtdOri += nQtdOri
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
		cQuery += " AND DCT.DCT_LOTE = '"+Self:GetLoteCtl()+"'"
		cQuery += " AND DCT.DCT_SUBLOT = '"+Self:GetNumLote()+"'"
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
	If Self:GetProduto() != Self:GetPrdOri()
		cQuery +=    " AND DCT.DCT_PRDORI = '"+Self:GetPrdOri()+"'"
	Else
		cQuery +=    " AND DCT.DCT_CODPRO = '"+Self:GetProduto()+"'"
		cQuery +=    " AND DCT.DCT_PRDORI = '"+Self:GetPrdOri()+"'"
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
	cQuery +=   " AND DCT.DCT_PRDORI = '"+Self:GetPrdOri()+"'"
	cQuery +=   " AND DCT.DCT_LOTE = '"+Self:GetLoteCtl()+"'"
	cQuery +=   " AND DCT.DCT_SUBLOT = '"+Self:GetNumLote()+"'"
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

METHOD GerAIdDCF() CLASS WMSDTCMontagemVolumeItens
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
	cQuery +=    " AND DCT.DCT_PRDORI = '"+Self:GetPrdOri()+"'"
	cQuery +=    " AND DCT.DCT_CODPRO = '"+Self:GetProduto()+"'"
	If !Empty(Self:GetLoteCtl())
		cQuery += " AND DCT.DCT_LOTE = '"+Self:GetLoteCtl()+"'"
	EndIf
	If !Empty(Self:GetNumLote())
		cQuery += " AND DCT.DCT_SUBLOT = '"+Self:GetNumLote()+"'"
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
	cQuery +=    " AND DCT.DCT_PRDORI = '"+Self:GetPrdOri()+"'"
	cQuery +=    " AND DCT.DCT_CODPRO = '"+Self:GetProduto()+"'"
	If !Empty(Self:GetLoteCtl())
		cQuery += " AND DCT.DCT_LOTE = '"+Self:GetLoteCtl()+"'"
	EndIf
	If !Empty(Self:GetNumLote())
		cQuery += " AND DCT.DCT_SUBLOT = '"+Self:GetNumLote()+"'"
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
	cQuery +=    " AND D12.D12_PRDORI = '"+Self:GetPrdOri()+"'"
	cQuery +=    " AND D12.D12_PRODUT = '"+Self:GetProduto()+"'"
	If !Empty(Self:GetLoteCtl())
		cQuery += " AND D12.D12_LOTECT = '"+Self:GetLoteCtl()+"'"
	EndIf
	If !Empty(Self:GetNumLote())
		cQuery += " AND D12.D12_NUMLOT = '"+Self:GetNumLote()+"'"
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
