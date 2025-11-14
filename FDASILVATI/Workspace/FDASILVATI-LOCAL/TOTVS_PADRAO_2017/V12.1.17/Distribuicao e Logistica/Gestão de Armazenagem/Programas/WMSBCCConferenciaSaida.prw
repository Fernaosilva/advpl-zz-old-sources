#Include "Totvs.ch"
#Include "WMSBCCConferenciaSaida.ch"
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0003
Função para permitir que a classe seja visualizada
no inspetor de objetos
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0003()
Return Nil
//---------------------------------------------
/*/{Protheus.doc} WMSBCCConferenciaSaida
Classe de conferência de saída
no inspetor de objetos
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
CLASS WMSBCCConferenciaSaida FROM WMSDTCMovimentosServicoArmazem

	METHOD New() CONSTRUCTOR
	METHOD ExecFuncao()
	METHOD SetOrdServ(oOrdServ)
	METHOD VldGeracao()
	METHOD ProcConfSai()
	METHOD Destroy()
ENDCLASS

//-----------------------------------------------------------------
METHOD New() CLASS WMSBCCConferenciaSaida
	_Super:New()
Return

METHOD SetOrdServ(oOrdServ) CLASS WMSBCCConferenciaSaida
	Self:oOrdServ := oOrdServ
	Self:oMovServic := Self:oOrdServ:oServico
	// Carrega dados endereço origem
	Self:oMovEndOri:SetArmazem(Self:oOrdServ:oOrdEndDes:GetArmazem())
	Self:oMovEndOri:SetEnder(Self:oOrdServ:oOrdEndDes:GetEnder())
	Self:oMovEndOri:LoadData()
	Self:oMovEndOri:ExceptEnd()
	// Carrega dados endereço destino
	Self:oMovEndDes:SetArmazem(Self:oOrdServ:oOrdEndDes:GetArmazem())
	Self:oMovEndDes:SetEnder(Self:oOrdServ:oOrdEndDes:GetEnder())
	Self:oMovEndDes:LoadData()
	Self:oMovEndDes:ExceptEnd()
Return

METHOD Destroy() CLASS WMSBCCConferenciaSaida
	FreeObj(Self)
Return

METHOD VldGeracao() CLASS WMSBCCConferenciaSaida
Local lRet := .T.
Return lRet

METHOD ExecFuncao() CLASS WMSBCCConferenciaSaida
Local lRet      := .T.
Local nRecnoDCF := Self:oOrdServ:GetRecno()
Local nRegraWMS := Self:oOrdServ:GetRegra()

	If Self:VldGeracao()
		lRet := Self:ProcConfSai()
	Else
		lRet := .F.
	EndIf

	If Self:oOrdServ:GetRecno() != nRecnoDCF
		Self:oOrdServ:GoToDCF(nRecnoDCF) // Recarrega a DCF original quando aglutina tarefas
	EndIf
	Self:oOrdServ:SetRegra(nRegraWMS) // Recarrega também a regra WMS, que pode estar em branco no registro da DCF, porém foi definida no processo de separação
Return lRet

METHOD ProcConfSai() CLASS WMSBCCConferenciaSaida
Local aAreaAnt  := GetArea()
Local aAreaDC5  := DC5->(GetArea())
Local lRet      := .T.
Local cQuery    := ""
Local cAliasQry := ""
Local cDCFID    := ""
Local aTamSX3   := TamSx3('DCR_QUANT')
Local cOrdSep   := "01"
Local nI        := 0

	DC5->(DbSetOrder(1))
	If DC5->(MsSeek(xFilial("DC5")+Self:oMovServic:GetServico()+Self:oMovServic:GetOrdem()))
		DC5->(DbSkip(-1))
		If DC5->DC5_SERVIC == Self:oMovServic:GetServico()
			cOrdSep := DC5->DC5_ORDEM
		EndIf
	EndIf

	//Variável utilzada para gravar todas as IdDCF contindas no array de aglutinação para utilização na query
	If Len(Self:GetOrdAglu()) > 0
		cDCFID := " ("
		For nI := 1 To Len(Self:GetOrdAglu())
			cDCFID += IIF (nI  == Len(Self:GetOrdAglu()),"'"+Self:GetOrdAglu()[nI][1]+"'","'"+Self:GetOrdAglu()[nI][1]+"',")
		Next nI
		cDCFID += " )"
	EndIf

	cQuery := "SELECT D12.D12_PRODUT, D12.D12_LOTECT, D12.D12_NUMLOT, D12.D12_NUMSER,DCR.DCR_IDDCF, sum(DCR.DCR_QUANT) DCR_QUANT"
	cQuery +=  " FROM "+RetSqlName("DCR")+" DCR, "+RetSqlName("D12")+" D12"
	cQuery += " WHERE DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	If Len(Self:GetOrdAglu()) > 0
		cQuery +=   " AND DCR.DCR_IDDCF  IN "+cDCFID
	Else
		cQuery +=   " AND DCR.DCR_IDDCF  = '"+Self:GetIdDCF()+"'"
	EndIf
	cQuery +=   " AND DCR.D_E_L_E_T_ = ' '"
	cQuery +=   " AND D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=   " AND D12.D12_SERVIC = '"+Self:oMovServic:GetServico()+"'"
	cQuery +=   " AND D12.D12_PRDORI = '"+Self:oMovPrdLot:GetPrdOri()+"'"
	cQuery +=   " AND D12.D12_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
	cQuery +=   " AND D12.D12_LOCORI = '"+Self:oMovEndOri:GetArmazem()+"'"
	cQuery +=   " AND D12.D12_IDDCF  = DCR.DCR_IDORI"
	cQuery +=   " AND D12.D12_IDMOV  = DCR.DCR_IDMOV"
	cQuery +=   " AND D12.D12_IDOPER = DCR.DCR_IDOPER"
	cQuery +=   " AND D12.D12_STATUS IN ('4','-')"
	cQuery +=   " AND D12.D12_ORDTAR = '"+cOrdSep+"'" // Assume a tarefa exatamante anterior
	cQuery +=   " AND D12.D12_ORDMOV IN ('3','4')"
	cQuery +=   " AND D12.D_E_L_E_T_ = ' '"
	cQuery += " GROUP BY D12.D12_PRODUT, D12.D12_LOTECT, D12.D12_NUMLOT, D12.D12_NUMSER,DCR.DCR_IDDCF"
	cQuery += " ORDER BY D12.D12_PRODUT, D12.D12_LOTECT, D12.D12_NUMLOT, D12.D12_NUMSER,DCR.DCR_IDDCF"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	TcSetField(cAliasQry,'DCR_QUANT','N',aTamSX3[1],aTamSX3[2])
	While lRet .And. (cAliasQry)->(!Eof())
		// Carregando as informações do movimento
		Self:oMovPrdLot:SetLoteCtl((cAliasQry)->D12_LOTECT) // Lote
		Self:oMovPrdLot:SetNumLote((cAliasQry)->D12_NUMLOT) // Sub-Lote
		Self:oMovPrdLot:SetNumSer((cAliasQry)->D12_NUMSER)  // Numero de série

		If Self:oOrdServ:GetIdDCF() != (cAliasQry)->DCR_IDDCF
			Self:oOrdServ:SetIdDCF((cAliasQry)->DCR_IDDCF)
			Self:oOrdServ:LoadData()
		EndIf
		// Status movimento
		Self:cStatus := IIf(Self:oMovServic:GetBlqSrv() == "1","2","4")
		Self:SetLibPed(Self:oMovServic:GetLibPed())
		Self:nQtdMovto := (cAliasQry)->DCR_QUANT
		// Executa todas as Atividades (DC6) da Tarefa (DC5) Atual
		If !Self:AssignD12()
			lRet := .F.
		EndIf
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(DbCloseArea())

	RestArea(aAreaDC5)
	RestArea(aAreaAnt)
Return lRet