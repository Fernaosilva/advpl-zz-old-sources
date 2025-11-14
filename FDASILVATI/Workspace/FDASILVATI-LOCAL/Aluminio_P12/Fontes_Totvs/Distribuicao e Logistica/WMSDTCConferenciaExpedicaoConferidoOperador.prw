#Include 'TOTVS.CH'  
#Include 'WMSDTCConferenciaExpedicaoConferidoOperador.CH'
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0010
Função para permitir que a classe seja visualizada
no inspetor de objetos 
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0010()
Return Nil
//-----------------------------------------
/*/{Protheus.doc} WMSDTCConferenciaExpedicaoConferidoOperador
Classe do produto conferido por operador
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//-----------------------------------------
CLASS WMSDTCConferenciaExpedicaoConferidoOperador FROM LongClassName
	// Data
	DATA oConfExpItem
	DATA cCodOpe
	DATA cItem
	DATA cSequen
	DATA nQtConf
	DATA dDtIni
	DATA cHrIni
	DATA dDtFim
	DATA cHrFim
	DATA nRecno
	DATA cErro
	// Method
	METHOD New() CONSTRUCTOR
	METHOD LoadData(nIndex)
	// Setters
	METHOD SetCarga(cCarga)
	METHOD SetPedido(cPedido)
	METHOD SetCodExp(cCodExp)
	METHOD SetCodOpe(cCodOpe)
	METHOD SetProduto(cProduto)
	METHOD SetPrdOri(cPrdOri)
	METHOD SetLoteCtl(cLoteCtl)
	METHOD SetNumLote(cNumLote)
	METHOD SetItem(cItem)
	METHOD SetSequen(cSequen)
	METHOD SetQtConf(nQtConf)
	METHOD SetDtIni(dDtIni)
	METHOD SetHrIni(cHrIni)
	METHOD SetDtFim(dDtFim)
	METHOD SetHrFim(cHrFim)
	// Getters
	METHOD GetCarga()
	METHOD GetPedido()
	METHOD GetCodExp()
	METHOD GetCodOpe()
	METHOD GetProduto()
	METHOD GetPrdOri()
	METHOD GetLoteCtl()
	METHOD GetNumLote()
	METHOD GetIdDCF()
	METHOD GetItem()
	METHOD GetSequen()
	METHOD GetQtConf()
	METHOD GetDtIni()
	METHOD GetHrIni()
	METHOD GetDtFim()
	METHOD GetHrFim()
	// Metodos
	METHOD ClearData()
	METHOD Destroy()
	METHOD GetQtSeqLib()
ENDCLASS
//-----------------------------------------
/*/{Protheus.doc} New
Método construtor
@author felipe.m
@since 11/08/2016
@version 1.0
/*/
//-----------------------------------------
METHOD New() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
	Self:oConfExpItem := WMSDTCConferenciaExpedicaoItens():New()
	Self:ClearData()
Return

METHOD ClearData() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
	Self:cCodOpe := PadR("", TamSx3("D04_CODOPE")[1])
	Self:cItem   := PadR("", TamSx3("D04_ITEM")[1])
	Self:cSequen := PadR("", TamSx3("D04_SEQUEN")[1])
	Self:nQtConf := 0
	Self:dDtIni  := dDataBase
	Self:cHrIni  := Time()
	Self:dDtFim  := dDataBase
	Self:cHrFim  := Time()
	Self:nRecno  := 0
	Self:cErro   := ""
Return 

METHOD Destroy() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
	FreeObj(Self)
Return
//-----------------------------------------
/*/{Protheus.doc} LoadData
Carregamento dos dados D04
@author felipe.m
@since 11/08/2016
@version 1.0
@param nIndex, numérico, (Descrição do parâmetro)
/*/
//-----------------------------------------
METHOD LoadData(nIndex) CLASS WMSDTCConferenciaExpedicaoConferidoOperador
Local aAreaAnt    := GetArea()
Local aAreaD04    := D04->(GetArea())
Local lRet        := .T.
Local cQuery      := ""
Local cAliasD04   := ""
Local aD04_QTCONF := TamSx3("D04_QTCONF")

Default nIndex   := 1

	Do Case
		Case nIndex == 3 // D04_FILIAL+D04_PEDIDO+D04_ITEM+D04_SEQUEN+D04_PRDORI
			If Empty(Self:GetPedido()) .Or. Empty(Self:GetItem()) .Or. Empty(Self:GetSequen()) .Or. Empty(Self:GetPrdOri())
				lRet := .F.
			EndIf
		Otherwise
			lRet := .F.
	EndCase
	If !lRet
		Self:cErro := STR0001 // "Dados para busca não foram informados!"
	Else
		cQuery := "SELECT D04.D04_FILIAL,"
		cQuery +=       " D04.D04_CARGA,"
		cQuery +=       " D04.D04_PEDIDO,"
		cQuery +=       " D04.D04_CODEXP,"
		cQuery +=       " D04.D04_CODPRO,"
		cQuery +=       " D04.D04_PRDORI,"
		cQuery +=       " D04.D04_LOTE,"
		cQuery +=       " D04.D04_SUBLOT,"
		cQuery +=       " D04.D04_CODOPE,"
		cQuery +=       " D04.D04_ITEM,"
		cQuery +=       " D04.D04_SEQUEN,"
		cQuery +=       " D04.D04_QTCONF,"
		cQuery +=       " D04.D04_DTINI,"
		cQuery +=       " D04.D04_HRINI,"
		cQuery +=       " D04.D04_DTFIM,"
		cQuery +=       " D04.D04_HRFIM,"
		cQuery +=       " D04.R_E_C_N_O_ RECNOD04"
		cQuery +=  " FROM "+RetSqlName("D04")+" D04"
		cQuery += " WHERE D04.D04_FILIAL = '"+xFilial("D04")+"'"
		Do Case
			Case nIndex == 1 // D04_FILIAL+D04_CODEXP+D04_CARGA+D04_PEDIDO+D04_CODOPE+D04_PRDORI+D04_CODPRO+D04_LOTE+D04_SUBLOT+D04_ITEM+D04_SEQUEN
			Case nIndex == 2 // D04_FILIAL+D04_CODOPE+D04_CARGA+D04_PEDIDO+D04_PRDORI+D04_CODPRO+D04_LOTE+D04_SUBLOT+D04_ITEM+D04_SEQUEN+D04_CODEXP
			Case nIndex == 3 // D04_FILIAL+D04_PEDIDO+D04_ITEM+D04_SEQUEN+D04_PRDORI
				cQuery += " AND D04.D04_PEDIDO = '"+Self:GetPedido()+"'"
				cQuery += " AND D04.D04_ITEM = '"+Self:GetItem()+"'"
				cQuery += " AND D04.D04_SEQUEN = '"+Self:GetSequen()+"'"
				cQuery += " AND D04.D04_PRDORI = '"+Self:GetPrdOri()+"'"
		EndCase
		cQuery += " AND D04.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasD04 := GetNextAlias()
		dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD04,.F.,.T.)
		TCSetField(cAliasD04,'D04_QTCONF','N',aD04_QTCONF[1],aD04_QTCONF[2])
		If (lRet := (cAliasD04)->(!Eof()))
			Self:SetCarga((cAliasD04)->D04_CARGA)
			Self:SetPedido((cAliasD04)->D04_PEDIDO)
			Self:SetCodExp((cAliasD04)->D04_CODEXP)
			Self:SetProduto((cAliasD04)->D04_CODPRO)
			Self:SetPrdOri((cAliasD04)->D04_PRDORI)
			Self:SetLoteCtl((cAliasD04)->D04_LOTE)
			Self:SetNumLote((cAliasD04)->D04_SUBLOT)
			Self:oConfExpItem:LoadData()
			
			Self:cCodOpe := (cAliasD04)->D04_CODOPE
			Self:cItem   := (cAliasD04)->D04_ITEM
			Self:cSequen := (cAliasD04)->D04_SEQUEN
			Self:nQtConf := (cAliasD04)->D04_QTCONF
			Self:dDtIni  := (cAliasD04)->D04_DTINI
			Self:cHrIni  := (cAliasD04)->D04_HRINI
			Self:dDtFim  := (cAliasD04)->D04_DTFIM
			Self:cHrFim  := (cAliasD04)->D04_HRFIM
			Self:nRecno  := (cAliasD04)->RECNOD04
		EndIf
		(cAliasD04)->(dbCloseArea())
	EndIf
	
RestArea(aAreaD04)
RestArea(aAreaAnt)
Return lRet
//-----------------------------------
// Setters
//-----------------------------------
METHOD SetCarga(cCarga) CLASS WMSDTCConferenciaExpedicaoConferidoOperador
	Self:oConfExpItem:SetCarga(cCarga)
Return

METHOD SetPedido(cPedido) CLASS WMSDTCConferenciaExpedicaoConferidoOperador
	Self:oConfExpItem:SetPedido(cPedido)
Return

METHOD SetCodExp(cCodExp) CLASS WMSDTCConferenciaExpedicaoConferidoOperador
	Self:oConfExpItem:SetCodExp(cCodExp)
Return

METHOD SetProduto(cProduto) CLASS WMSDTCConferenciaExpedicaoConferidoOperador
	Self:oConfExpItem:SetProduto(cProduto)
Return

METHOD SetPrdOri(cPrdOri) CLASS WMSDTCConferenciaExpedicaoConferidoOperador
	Self:oConfExpItem:SetPrdOri(cPrdOri)
Return

METHOD SetLoteCtl(cLoteCtl) CLASS WMSDTCConferenciaExpedicaoConferidoOperador
	Self:oConfExpItem:SetLoteCtl(cLoteCtl)
Return

METHOD SetNumLote(cNumLote) CLASS WMSDTCConferenciaExpedicaoConferidoOperador
	Self:oConfExpItem:SetNumLote(cNumLote)
Return

METHOD SetCodOpe(cCodOpe) CLASS WMSDTCConferenciaExpedicaoConferidoOperador
	Self:cCodOpe := cCodOpe
Return

METHOD SetItem(cItem) CLASS WMSDTCConferenciaExpedicaoConferidoOperador
	Self:cItem := cItem
Return

METHOD SetSequen(cSequen) CLASS WMSDTCConferenciaExpedicaoConferidoOperador
	Self:cSequen := cSequen
Return

METHOD SetQtConf(nQtConf) CLASS WMSDTCConferenciaExpedicaoConferidoOperador
	Self:nQtConf := nQtConf
Return

METHOD SetDtIni(dDtIni) CLASS WMSDTCConferenciaExpedicaoConferidoOperador
	Self:dDtIni := dDtIni
Return

METHOD SetHrIni(cHrIni) CLASS WMSDTCConferenciaExpedicaoConferidoOperador
	Self:cHrIni := cHrIni
Return

METHOD SetDtFim(dDtFim) CLASS WMSDTCConferenciaExpedicaoConferidoOperador
	Self:dDtFim := dDtFim
Return

METHOD SetHrFim(cHrFim) CLASS WMSDTCConferenciaExpedicaoConferidoOperador
	Self:cHrFim := cHrFim
Return
//-----------------------------------
// Getters
//-----------------------------------
METHOD GetCarga() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
Return Self:oConfExpItem:GetCarga()

METHOD GetPedido() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
Return Self:oConfExpItem:GetPedido()

METHOD GetCodExp() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
Return Self:oConfExpItem:GetCodExp()

METHOD GetProduto() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
Return Self:oConfExpItem:GetProduto()

METHOD GetPrdOri() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
Return Self:oConfExpItem:GetPrdOri()

METHOD GetLoteCtl() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
Return Self:oConfExpItem:GetLoteCtl()

METHOD GetNumLote() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
Return Self:oConfExpItem:GetNumLote()

METHOD GetCodOpe() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
Return Self:cCodOpe

METHOD GetItem() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
Return Self:cItem

METHOD GetSequen() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
Return Self:cSequen

METHOD GetQtConf() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
Return Self:nQtConf

METHOD GetDtIni() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
Return Self:dDtIni

METHOD GetHrIni() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
Return Self:cHrIni

METHOD GetDtFim() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
Return Self:dDtFim

METHOD GetHrFim() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
Return Self:cHrFim

METHOD GetQtSeqLib() CLASS WMSDTCConferenciaExpedicaoConferidoOperador
Local aAreaAnt := GetArea()
Local cQuery := ""
Local cAliasQry := ""
Local nQtSeqLib := 0
	
	cQuery += "SELECT MIN(D04.D04_QTCONF / CASE WHEN D11.D11_QTMULT IS NULL THEN 1 ELSE D11.D11_QTMULT END) D04_QTCONF"
	cQuery +=  " FROM "+RetSqlName("D04")+" D04"
	cQuery +=  " LEFT JOIN "+RetSqlName("D11")+" D11"
	cQuery +=    " ON D11.D11_FILIAL = '"+xFilial("D11")+"'"
	cQuery +=   " AND D04.D04_FILIAL = '"+xFilial("D04")+"'"
	cQuery +=   " AND D11.D11_PRODUT = D04.D04_PRDORI"
	cQuery +=   " AND D11.D11_PRDORI = D04.D04_PRDORI"
	cQuery +=   " AND D11.D11_PRDCMP = D04.D04_CODPRO"
	cQuery +=   " AND D11.D_E_L_E_T_ = ' '"
	cQuery += " WHERE D04.D04_FILIAL = '"+xFilial("D04")+"'"
	cQuery +=   " AND D04.D04_PEDIDO = '"+Self:GetPedido()+"'"
	cQuery +=   " AND D04.D04_ITEM = '"+Self:GetItem()+"'"
	cQuery +=   " AND D04.D04_SEQUEN = '"+Self:GetSequen()+"'"
	cQuery +=   " AND D04.D04_PRDORI = '"+Self:GetPrdOri()+"'"
	cQuery +=   " AND D04.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	If (cAliasQry)->(!Eof())
		nQtSeqLib := (cAliasQry)->D04_QTCONF
	EndIf
	(cAliasQry)->(dbCloseArea())
	
RestArea(aAreaAnt)
Return nQtSeqLib
