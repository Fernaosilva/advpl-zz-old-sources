#Include "Totvs.ch"  
#Include "WMSDTCDistribuicaoSeparacao.CH"
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0017
Função para permitir que a classe seja visualizada
no inspetor de objetos 
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0017()
Return Nil
//-----------------------------------------
/*/{Protheus.doc} WMSDTCDistribuicaoSeparacao
Classe distribuição de separação
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//-----------------------------------------
CLASS WMSDTCDistribuicaoSeparacao FROM LongClassName
	// Data
	DATA oDisEndDes
	DATA cCarga
	DATA cPedido
	DATA cCodDis
	DATA dData
	DATA cStatus
	DATA nQtdOri
	DATA nQtdSep
	DATA nQtdDis
	DATA nRecno
	DATA cErro
	DATA cLibEst
	// Method
	METHOD New() CONSTRUCTOR
	METHOD LoadData(nIndex)
	METHOD FindCodDis()
	METHOD RecordD0D()
	METHOD UpdateD0D()
	METHOD ExcludeD0D()
	METHOD ChkPedFat()
	METHOD Destroy()
	METHOD UpdLibEst()
	// Setters
	METHOD SetPedido(cPedido)
	METHOD SetCarga(cCarga)
	METHOD SetCodDis(cCodDis)
	METHOD SetData(dData)
	METHOD SetStatus(cStatus)
	METHOD SetQtdOri(nQtdOri)
	METHOD SetQtdSep(nQtdSep)
	METHOD SetQtdDis(nQtdDis)
	METHOD SetLibEst(cLibEst)
	// Getters
	METHOD GetPedido()
	METHOD GetCarga()
	METHOD GetCodDis()
	METHOD GetData()
	METHOD GetStatus()
	METHOD GetQtdOri()
	METHOD GetQtdSep()
	METHOD GetQtdDis()
	METHOD GetRecno()
	METHOD GetErro()
	METHOD GetLibEst()
ENDCLASS
//-----------------------------------------
/*/{Protheus.doc} New
Método construtor
@author alexsander.correa
@since 27/02/2015
@version 1.0
/*/
//-----------------------------------------
METHOD New() CLASS WMSDTCDistribuicaoSeparacao
	Self:oDisEndDes := WMSDTCEndereco():New()
	Self:cPedido    := PadR("", TamSx3("D0D_PEDIDO")[1])
	Self:cCarga     := PadR("", TamSx3("D0D_CARGA")[1])
	Self:cCodDis    := PadR("", TamSx3("D0D_CODDIS")[1])
	Self:dData      := dDataBase
	Self:cStatus    := "1"
	Self:nQtdOri    := 0
	Self:nQtdSep    := 0
	Self:nQtdDis    := 0
	Self:cErro      := ""
	Self:cLibEst    := "2"
	Self:nRecno     := 0
Return

METHOD Destroy() CLASS WMSDTCDistribuicaoSeparacao
	FreeObj(Self)
Return

//-----------------------------------------
/*/{Protheus.doc} LoadData
Carregamento dos dados D0B
@author alexsander.correa
@since 27/02/2015
@version 1.0
@param nIndex, numérico, (Descrição do parâmetro)
/*/
//-----------------------------------------
METHOD LoadData(nIndex) CLASS WMSDTCDistribuicaoSeparacao
Local aAreaAnt    := GetArea()
Local lRet        := .T.
Local cQuery      := ""
Local cAliasD0D   := ""
Local aD0D_QTDORI := TamSx3("D0D_QTDORI")
Local aD0D_QTDSEP := TamSx3("D0D_QTDSEP")
Local aD0D_QTDDIS := TamSx3("D0D_QTDDIS") 
Local aAreaD0D    := D0D->(GetArea())

Default nIndex := 1

	Do Case
		Case nIndex == 1 // D0D_FILIAL+D0D_CODDIS+D0D_CARGA+D0D_PEDIDO
			If Empty(Self:cCodDis) .Or. Empty(Self:cPedido) .Or. Empty(Self:oDisEndDes:GetArmazem())
				lRet := .F.
			EndIf
		Otherwise
			lRet := .F.
	EndCase
	If !lRet
		Self:cErro := STR0002 // Dados para busca não foram informados!
	Else
		cQuery := "SELECT D0D.D0D_CODDIS,"
		cQuery +=       " D0D.D0D_CARGA,"
		cQuery +=       " D0D.D0D_PEDIDO,"
		cQuery +=       " D0D.D0D_DATA,"
		cQuery +=       " D0D.D0D_STATUS,"
		cQuery +=       " D0D.D0D_QTDORI,"
		cQuery +=       " D0D.D0D_QTDSEP,"
		cQuery +=       " D0D.D0D_QTDDIS,"
		cQuery +=       " D0D.D0D_LOCDES,"
		cQuery +=       " D0D.D0D_ENDDES,"	
		cQuery +=       " D0D.D0D_LIBEST,"
		cQuery +=       " D0D.R_E_C_N_O_ RECNOD0D"
		cQuery +=  " FROM "+RetSqlName('D0D')+" D0D"
		cQuery += " WHERE D0D.D0D_FILIAL = '"+xFilial("D0D")+"'"
		Do Case
			Case nIndex == 1 // D0D_FILIAL+D0D_CODDIS+D0D_CARGA+D0D_PEDIDO		
				cQuery += " AND D0D.D0D_CODDIS = '" + Self:cCodDis + "'"
				If !Empty(Self:cCarga) .And. WmsCarga(Self:cCarga)
					cQuery += " AND D0D.D0D_CARGA = '" + Self:cCarga + "'"
				EndIf
				cQuery += " AND D0D.D0D_PEDIDO = '" + Self:cPedido + "'"
				cQuery += " AND D0D.D0D_LOCDES = '" + self:oDisEndDes:GetArmazem() +"'"
		EndCase
		cQuery +=   " AND D0D.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasD0D := GetNextAlias()		
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD0D,.F.,.T.)
		TCSetField(cAliasD0D,'D0D_QTDORI','N',aD0D_QTDORI[1],aD0D_QTDORI[2])
		TCSetField(cAliasD0D,'D0D_QTDSEP','N',aD0D_QTDSEP[1],aD0D_QTDSEP[2])
		TCSetField(cAliasD0D,'D0D_QTDDIS','N',aD0D_QTDDIS[1],aD0D_QTDDIS[2])
		TcSetField(cAliasD0D,'D0D_DATA','D')
		If (lRet := (cAliasD0D)->(!Eof()))
			Self:SetCodDis((cAliasD0D)->D0D_CODDIS)
			Self:SetCarga((cAliasD0D)->D0D_CARGA)
			Self:SetPedido((cAliasD0D)->D0D_PEDIDO)
			
			Self:oDisEndDes:SetArmazem((cAliasD0D)->D0D_LOCDES)
			Self:oDisEndDes:SetEnder((cAliasD0D)->D0D_ENDDES)
			Self:oDisEndDes:LoadData()
			// Busca dados lote/produto
			Self:dData   := (cAliasD0D)->D0D_DATA
			Self:cStatus := (cAliasD0D)->D0D_STATUS
			Self:nQtdOri := (cAliasD0D)->D0D_QTDORI
			Self:nQtdSep := (cAliasD0D)->D0D_QTDSEP
			Self:nQtdDis := (cAliasD0D)->D0D_QTDDIS
			Self:cLibEst := (cAliasD0D)->D0D_LIBEST
			Self:nRecno  := (cAliasD0D)->RECNOD0D
		EndIf
		(cAliasD0D)->(dbCloseArea())
	EndIf		
	RestArea(aAreaD0D)
	RestArea(aAreaAnt)
Return lRet
//-----------------------------------
//Setters
//-----------------------------------
METHOD SetCarga(cCarga) CLASS WMSDTCDistribuicaoSeparacao
	Self:cCarga := PadR(cCarga, TamSx3("D0D_CARGA")[1])
Return

METHOD SetPedido(cPedido) CLASS WMSDTCDistribuicaoSeparacao
	Self:cPedido := PadR(cPedido, TamSx3("D0D_PEDIDO")[1])
Return

METHOD SetCodDis(cCodDis) CLASS WMSDTCDistribuicaoSeparacao
	Self:cCodDis := PadR(cCodDis, TamSx3("D0D_CODDIS")[1])
Return

METHOD SetData(dData) CLASS WMSDTCDistribuicaoSeparacao
	Self:dData := dData
Return

METHOD SetQtdOri(nQtdOri) CLASS WMSDTCDistribuicaoSeparacao
	Self:nQtdOri := nQtdOri
Return

METHOD SetQtdSep(nQtdSep) CLASS WMSDTCDistribuicaoSeparacao
	Self:nQtdSep := nQtdSep
Return

METHOD SetQtdDis(nQtdDis) CLASS WMSDTCDistribuicaoSeparacao
	Self:nQtdDis := nQtdDis
Return

METHOD SetStatus(cStatus) CLASS WMSDTCDistribuicaoSeparacao
	Self:cStatus := PadR(cStatus, TamSx3("D0D_STATUS")[1])
Return

METHOD SetLibEst(cLibEst) CLASS WMSDTCDistribuicaoSeparacao
	Self:cLibEst := PadR(cLibEst, TamSx3("D0D_LIBEST")[1])
Return 
//-----------------------------------
//Getters
//-----------------------------------
METHOD GetCarga() CLASS WMSDTCDistribuicaoSeparacao
Return Self:cCarga

METHOD GetPedido() CLASS WMSDTCDistribuicaoSeparacao
Return Self:cPedido

METHOD GetCodDis() CLASS WMSDTCDistribuicaoSeparacao
Return Self:cCodDis

METHOD GetData() CLASS WMSDTCDistribuicaoSeparacao
Return Self:dData

METHOD GetQtdOri() CLASS WMSDTCDistribuicaoSeparacao
Return Self:nQtdOri

METHOD GetQtdSep() CLASS WMSDTCDistribuicaoSeparacao
Return Self:nQtdSep

METHOD GetQtdDis() CLASS WMSDTCDistribuicaoSeparacao
Return Self:nQtdDis

METHOD GetStatus() CLASS WMSDTCDistribuicaoSeparacao
Return Self:cStatus

METHOD GetRecno() CLASS WMSDTCDistribuicaoSeparacao
Return Self:nRecno

METHOD GetErro() CLASS WMSDTCDistribuicaoSeparacao
Return Self:cErro

METHOD GetLibEst() CLASS WMSDTCDistribuicaoSeparacao
Return Self:cLibEst

METHOD FindCodDis() CLASS WMSDTCDistribuicaoSeparacao
Local cQuery    := ""
Local cAliasD0D := ""
Local aAreaAnt  := GetArea()
Local cCodDis   := ""
	cQuery := "SELECT MAX(D0D_CODDIS) D0D_CODDIS"
	cQuery +=  " FROM "+RetSqlName("D0D")+" D0D"
	cQuery += " WHERE D0D.D0D_FILIAL = '"+xFilial("D0D")+"'"
	cQuery +=   " AND D0D.D0D_CARGA  = '"+Self:cCarga+"'"
	cQuery +=   " AND D0D.D0D_PEDIDO = '"+Self:cPedido+"'"
	cQuery +=   " AND D0D.D0D_LOCDES = '"+Self:oDisEndDes:GetArmazem()+"'"
	cQuery +=   " AND D0D.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasD0D := GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasD0D,.F.,.T.)
	If (cAliasD0D)->(!Eof())
		cCodDis := (cAliasD0D)->D0D_CODDIS
	EndIf
	(cAliasD0D)->(dbCloseArea())
	RestArea(aAreaAnt)
Return cCodDis

METHOD RecordD0D() CLASS WMSDTCDistribuicaoSeparacao
Local lRet := .T.
	Self:cCodDis := GetSX8Num('D0D','D0D_CODDIS'); IIf(__lSX8,ConfirmSX8(),)
	Self:cStatus := "1"
	Self:nQtdOri := 0
	Self:nQtdSep := 0
	Self:nQtdDis := 0
	// Grava DCF
	D0D->(dbSetOrder(1))
	If !D0D->(dbSeek(xFilial("D0D")+Self:cCodDis+Self:cCarga+Self:cPedido+Self:oDisEndDes:GetArmazem()))
		RecLock('D0D', .T.)
		D0D->D0D_FILIAL := xFilial("D0D")
		D0D->D0D_CODDIS := Self:cCodDis
		D0D->D0D_CARGA  := Self:cCarga
		D0D->D0D_PEDIDO := Self:cPedido
		D0D->D0D_DATA   := Self:dData
		D0D->D0D_LOCDES := Self:oDisEndDes:GetArmazem()
		D0D->D0D_ENDDES := Self:oDisEndDes:GetEnder()
		D0D->D0D_QTDORI := Self:nQtdOri
		D0D->D0D_QTDSEP := Self:nQtdSep
		D0D->D0D_QTDDIS := Self:nQtdDis
		D0D->D0D_STATUS := Self:cStatus
		D0D->D0D_LIBEST := Self:cLibEst
		D0D->(MsUnLock())
		// Grava recno
		Self:nRecno := D0D->(Recno())
	Else
		lRet := .F.
		Self:cErro := STR0003 // Chave duplicada!
	EndIf
Return lRet

METHOD UpdateD0D() CLASS WMSDTCDistribuicaoSeparacao
Local lRet     := .T.
	If !Empty(Self:GetRecno())
		D0D->(dbGoTo( Self:GetRecno() ))
		// Status
		If QtdComp(Self:nQtdOri) == QtdComp(Self:nQtdDis) .And. QtdComp(Self:nQtdOri) > 0
			Self:cStatus := "2" // Finalizado
		Else
			Self:cStatus := "1" // Não Iniciado
		EndIf		
		// Grava D0D
		RecLock('D0D', .F.)
		D0D->D0D_LOCDES := Self:oDisEndDes:GetArmazem()
		D0D->D0D_ENDDES := Self:oDisEndDes:GetEnder()
		D0D->D0D_QTDORI := Self:nQtdOri
		D0D->D0D_QTDSEP := Self:nQtdSep
		D0D->D0D_QTDDIS := Self:nQtdDis
		D0D->D0D_STATUS := Self:cStatus
		D0D->(MsUnLock())
	Else
		lRet := .F.
		Self:cErro := STR0004 // Dados não encontrados!
	EndIf
Return lRet

METHOD ExcludeD0D() CLASS WMSDTCDistribuicaoSeparacao
Local lRet     := .T.
	D0D->(dbGoTo( Self:GetRecno() ))
	RecLock('D0D', .F.)
	D0D->(DbDelete())
	D0D->(MsUnlock())
Return lRet

METHOD ChkPedFat() CLASS WMSDTCDistribuicaoSeparacao
Local lRet      := .F.
Local cAliasSC9 := ""
Local aTamSx3   := {}
Local cQuery    := ""
Local aAreaAnt  := GetArea()
Local lCarga    := WmsCarga(Self:cCarga)
	aTamSx3 := TamSx3("C9_QTDLIB")
	cQuery := " SELECT SUM(SC9.C9_QTDLIB) C9_QTDLIB"
	cQuery +=   " FROM "+RetSqlName("SC9")+" SC9"
	cQuery +=  " INNER JOIN "+RetSqlName("D0J")+" D0J"
	cQuery +=     " ON D0J.D0J_FILIAL = '"+xFilial("D0J")+"'"
	cQuery +=    " AND D0J.D0J_CODDIS = '"+Self:GetCodDis()+"'"
	cQuery +=    " AND D0J.D0J_IDDCF = SC9.C9_IDDCF"
	cQuery +=    " AND D0J.D_E_L_E_T_ = ' '"
	cQuery +=  " WHERE SC9.C9_FILIAL = '"+xFilial("SC9")+"'"
	If lCarga
		cQuery +=    " AND SC9.C9_CARGA = '"+Self:cCarga+"'"
	EndIf
	cQuery +=    " AND SC9.C9_PEDIDO = '"+Self:cPedido+"'"
	cQuery +=    " AND SC9.C9_NFISCAL <> ' '"
	cQuery +=    " AND SC9.D_E_L_E_T_ = ' '"
	// Precisa validar se tem alguma coisa distribuida
	cQuery +=    " AND EXISTS (SELECT 1 FROM "+RetSqlName("D0E")+" D0E"
	cQuery +=                 " WHERE D0E.D0E_FILIAL = '"+xFilial("D0E")+"'"
	If lCarga
		cQuery +=                   " AND D0E.D0E_CARGA = SC9.C9_CARGA"
	EndIf
	cQuery +=                   " AND D0E.D0E_PEDIDO = SC9.C9_PEDIDO"
	cQuery +=                   " AND D0E.D0E_PRDORI = SC9.C9_PRODUTO"
	cQuery +=                   " AND D0E.D0E_CODDIS = D0J.D0J_CODDIS"
	cQuery +=                   " AND D0E.D0E_QTDDIS > 0"
	cQuery +=                   " AND D0E.D_E_L_E_T_ = ' ')"
	cQuery := ChangeQuery(cQuery)
	cAliasSC9 := GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSC9,.F.,.T.)
	TcSetField(cAliasSC9,'C9_QTDLIB','N',aTamSX3[1],aTamSX3[2])
	If (cAliasSC9)->(!Eof()) .And. QtdComp((cAliasSC9)->C9_QTDLIB) > 0
		If QtdComp(Self:nQtdOri) == QtdComp((cAliasSC9)->C9_QTDLIB)
			lRet := .T.
		EndIf
	EndIf
	(cAliasSC9)->(dbCloseArea())
	RestArea(aAreaAnt)
Return lRet

METHOD UpdLibEst() CLASS WMSDTCDistribuicaoSeparacao
Local aAreaAnt := GetArea()
	
	D0D->(dbGoTo(Self:GetRecno()))
	RecLock("D0D",.F.)
	D0D->D0D_LIBEST := Self:GetLibEst()
	D0D->(MsUnlock())
	
RestArea(aAreaAnt)
Return Nil