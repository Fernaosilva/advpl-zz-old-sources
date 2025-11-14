#INCLUDE 'TOTVS.CH'
#INCLUDE "WMSDTCBloqueioSaldoItens.ch"
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0062
Função para permitir que a classe seja visualizada
no inspetor de objetos
@author Squad WMS Embarcador
@since 26/07/2017
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0062()
Return Nil
//-----------------------------------------
/*/{Protheus.doc} WMSDTCBloqueioSaldoItens
Classe de Itens do Bloqueio de Saldo (D0V)
@author Squad WMS Embarcador
@since 26/07/2017
@version 1.0
/*/
//-----------------------------------------
CLASS WMSDTCBloqueioSaldoItens FROM LongClassName
	// Data	
	DATA oOrdServ
	DATA oMovServ
	DATA oBlqSaldo
	DATA cPrdOri
	DATA cProduto
	DATA cLoteCtl
	DATA cNumLote
	DATA cArmazem
	DATA cEnder
	DATA cIdUnit
	DATA cIdDCF
	DATA cTM
	DATA dDtValid
	DATA cErro
	DATA nRecno
	DATA nIndex
	DATA nQtdOri
	DATA nQtdBlq
	DATA nQtdBlq2
	// Method
	METHOD New() CONSTRUCTOR
	METHOD GoToD0V(nRecno)
	METHOD LoadData(nIndex)
	METHOD RecordD0V()
	METHOD AssignSDD()
	METHOD AssignD0V()
	METHOD RecordSDD()
	METHOD UpdSldBlq()
	METHOD UpdateD0V()
	METHOD GravaEmp(lEstorno)
	METHOD RevBlqSld()
	METHOD RevBlqSDD()
	METHOD DeleteD0V()
	METHOD ClearData()
	// Setters
	METHOD SetOrdServ(oOrdServ)
	METHOD SetMovServ(oMovServ)
	METHOD SetPrdOri(cPrdOri)
	METHOD SetProduto(cProduto)
	METHOD SetLoteCtl(cLoteCtl)
	METHOD SetNumLote(cNumLote)
	METHOD SetArmazem(cArmazem)
	METHOD SetEnder(cEnder)
	METHOD SetIdUnit(cIdUnit)
	METHOD SetIdDCF(cIdDCF)
	METHOD SetTM(cTM)
	METHOD SetQtdOri(nQtdOri)
	METHOD SetQtdBlq(nQtdBlq)
	METHOD SetDtValid(dDtValid)
	// Getters
	METHOD GetIdBlq()
	METHOD GetPrdOri()
	METHOD GetProduto()
	METHOD GetLoteCtl()
	METHOD GetNumLote()
	METHOD GetArmazem()
	METHOD GetEnder()
	METHOD GetIdUnit()
	METHOD GetQtdOri()
	METHOD GetQtdBlq()
	METHOD GetQtdBlq2()
	METHOD GetDtValid()
	METHOD GetRecno()
	METHOD GetErro()
	METHOD Destroy()
ENDCLASS
//-----------------------------------------
/*/{Protheus.doc} New
Método construtor
@author Squad WMS Embarcador
@since 26/07/2017
@version 1.0
/*/
//-----------------------------------------
METHOD New() CLASS WMSDTCBloqueioSaldoItens
	Self:oOrdServ := Nil
	Self:oMovServ := Nil
	Self:oBlqSaldo:= WMSDTCBloqueioSaldo():New() 
	Self:ClearData()
Return
//----------------------------------------
METHOD ClearData() CLASS WMSDTCBloqueioSaldoItens
	Self:oBlqSaldo:ClearData()
	Self:cPrdOri  := PadR("", TamSx3("D0V_PRDORI")[1])
	Self:cProduto := PadR("", TamSx3("D0V_PRODUT")[1])
	Self:cLoteCtl := PadR("", TamSx3("D0V_LOTECT")[1])
	Self:cNumLote := PadR("", TamSx3("D0V_NUMLOT")[1])
	Self:cArmazem := PadR("", TamSx3("D0V_LOCAL")[1])
	Self:cEnder   := PadR("", TamSx3("D0V_ENDER")[1])
	Self:cIdUnit  := PadR("", TamSx3("D0V_IDUNIT")[1])
	Self:cTM      := ""
	Self:dDtValid := CtoD("")
	Self:nQtdOri  := 0
	Self:nQtdBlq  := 0
	Self:nRecno   := 0
	Self:cErro    := ""
Return
//----------------------------------------
METHOD Destroy() CLASS WMSDTCBloqueioSaldoItens
	FreeObj(Self)
Return Nil
//----------------------------------------
METHOD GoToD0V(nRecno) CLASS WMSDTCBloqueioSaldoItens
	Self:nRecno := nRecno
Return Self:LoadData(0)
//-----------------------------------------
METHOD LoadData(nIndex) CLASS WMSDTCBloqueioSaldoItens
Local aAreaD0V    := D0V->(GetArea())
Local lRet        := .T.
Local cQuery      := ""
Local cAliasD0V   := ""
Local aD0V_QTDORI := TamSx3("D0V_QTDORI")

Default nIndex := 1

	Do Case
		Case nIndex == 0 // R_E_C_N_O_
			If Empty(Self:nRecno)
				lRet := .F.
			EndIf
		Case nIndex == 1 // D0V_FILIAL+D0V_IDBLOQ+D0V_PRDORI+D0V_PRODUT+D0V_LOTECT+D0V_NUMLOT+D0V_LOCAL+D0V_ENDER+D0V_IDUNIT
			If Empty(Self:GetIdBlq()) .Or. Empty(Self:cPrdOri) .Or. Empty(Self:cProduto) .Or. Empty(Self:cArmazem)
				lRet := .F.
			EndIf

		Otherwise
			lRet := .F.
	EndCase

	If !lRet
		Self:cErro := STR0001 + " (" + GetClassName(Self) + ":LoadData(" + cValToChar(nIndex) + " )(D0V))" // Dados para busca não foram informados! 
	Else
		cQuery := " SELECT D0V.D0V_IDBLOQ,"
		cQuery +=        " D0V.D0V_PRDORI,"
		cQuery +=        " D0V.D0V_PRODUT,"
		cQuery +=        " D0V.D0V_LOTECT,"
		cQuery +=        " D0V.D0V_NUMLOT,"
		cQuery +=        " D0V.D0V_LOCAL,"
		cQuery +=        " D0V.D0V_ENDER,"
		cQuery +=        " D0V.D0V_IDUNIT,"
		cQuery +=        " D0V.D0V_QTDORI,"
		cQuery +=        " D0V.D0V_QTDBLQ,"
		cQuery +=        " D0V.D0V_DTVALD,"
		cQuery +=        " D0V.R_E_C_N_O_ RECNOD0V"
		cQuery +=   " FROM "+RetSqlName('D0V')+" D0V"
		cQuery +=  " WHERE D0V.D0V_FILIAL = '"+xFilial('D0V')+"'"	
		Do Case
			Case nIndex == 0 // D0V.R_E_C_N_O_
				cQuery += " AND D0V.R_E_C_N_O_ = " + cValtoChar(Self:nRecno)

			Case nIndex == 1 // D0V_FILIAL+D0V_IDBLOQ+D0V_PRDORI+D0V_PRODUT+D0V_LOTECT+D0V_NUMLOT+D0V_LOCAL+D0V_ENDER+D0V_IDUNIT
				cQuery += " AND D0V.D0V_IDBLOQ = '"+Self:GetIdBlq()+"'"
				cQuery += " AND D0V.D0V_PRDORI = '"+Self:cPrdOri+"'"
				cQuery += " AND D0V.D0V_PRODUT = '"+Self:cProduto+"'"
				cQuery += " AND D0V.D0V_LOTECT = '"+Self:cLoteCtl+"'"
				cQuery += " AND D0V.D0V_NUMLOT = '"+Self:cNumLote+"'"
				cQuery += " AND D0V.D0V_LOCAL  = '"+Self:cArmazem+"'"
				If !Empty(Self:cEnder)
					cQuery += " AND D0V.D0V_ENDER  = '"+Self:cEnder+"'"
				EndIf
				If !Empty(Self:cIdUnit)
					cQuery += " AND D0V.D0V_IDUNIT = '"+Self:cIdUnit+"'"
				EndIf
		EndCase
		cQuery +=    " AND D0V.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasD0V:= GetNextAlias()
		dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD0V,.F.,.T.)
		TCSetField(cAliasD0V,'D0V_QTDORI','N',aD0V_QTDORI[1],aD0V_QTDORI[2])
		TCSetField(cAliasD0V,'D0V_QTDBLQ','N',aD0V_QTDORI[1],aD0V_QTDORI[2])
		TcSetField(cAliasD0V,'D0V_DTVALD','D')
		If (lRet := (cAliasD0V)->(!Eof()))
			Self:oBlqSaldo:cIdBloq  := (cAliasD0V)->D0V_IDBLOQ
			Self:cPrdOri  := (cAliasD0V)->D0V_PRDORI
			Self:cProduto := (cAliasD0V)->D0V_PRODUT
			Self:cLoteCtl := (cAliasD0V)->D0V_LOTECT
			Self:cNumLote := (cAliasD0V)->D0V_NUMLOT
			Self:cArmazem := (cAliasD0V)->D0V_LOCAL
			Self:cEnder   := (cAliasD0V)->D0V_ENDER
			Self:cIdUnit  := (cAliasD0V)->D0V_IDUNIT
			Self:nQtdOri  := (cAliasD0V)->D0V_QTDORI
			Self:nQtdBlq  := (cAliasD0V)->D0V_QTDBLQ
			Self:dDtValid := (cAliasD0V)->D0V_DTVALD
			Self:nRecno   := (cAliasD0V)->RECNOD0V
		EndIf
		(cAliasD0V)->(dbCloseArea())
	EndIf
	RestArea(aAreaD0V)
Return lRet
//-----------------------------------
// Setters
//-----------------------------------
METHOD SetOrdServ(oOrdServ) CLASS WMSDTCBloqueioSaldoItens
	Self:oOrdServ := oOrdServ
Return
//----------------------------------------
METHOD SetMovServ(oMovServ) CLASS WMSDTCBloqueioSaldoItens
	Self:oMovServ := oMovServ
Return
//----------------------------------------
METHOD SetPrdOri(cPrdOri) CLASS WMSDTCBloqueioSaldoItens
	Self:cPrdOri := PadR(cPrdOri,TamSx3("D0V_PRDORI")[1])
Return
//----------------------------------------
METHOD SetProduto(cProduto) CLASS WMSDTCBloqueioSaldoItens
	Self:cProduto := PadR(cProduto,TamSx3("D0V_PRODUT")[1])
Return
//----------------------------------------
METHOD SetLoteCtl(cLoteCtl) CLASS WMSDTCBloqueioSaldoItens
	Self:cLoteCtl := PadR(cLoteCtl,TamSx3("D0V_LOTECT")[1])
Return
//----------------------------------------
METHOD SetNumLote(cNumLote) CLASS WMSDTCBloqueioSaldoItens
	Self:cNumLote := PadR(cNumLote,TamSx3("D0V_NUMLOT")[1])
Return
//----------------------------------------
METHOD SetArmazem(cArmazem) CLASS WMSDTCBloqueioSaldoItens
	Self:cArmazem := PadR(cArmazem,TamSx3("D0V_LOCAL")[1])
Return
//----------------------------------------
METHOD SetEnder(cEnder) CLASS WMSDTCBloqueioSaldoItens
	Self:cEnder := PadR(cEnder,TamSx3("D0V_ENDER")[1])
Return
//----------------------------------------
METHOD SetIdUnit(cIdUnit) CLASS WMSDTCBloqueioSaldoItens
	Self:cIdUnit := PadR(cIdUnit,TamSx3("D0V_IDUNIT")[1])
Return
//----------------------------------------
METHOD SetTM(cTM) CLASS WMSDTCBloqueioSaldoItens
	Self:cTM := PadR(cTM,TamSx3("D13_TM")[1])
Return
//----------------------------------------
METHOD SetQtdOri(nQtdOri) CLASS WMSDTCBloqueioSaldoItens
	Self:nQtdOri := nQtdOri
Return
//----------------------------------------
METHOD SetQtdBlq(nQtdBlq) CLASS WMSDTCBloqueioSaldoItens
	Self:nQtdBlq := nQtdBlq
Return	
//----------------------------------------
METHOD SetDtValid(dDtValid) CLASS WMSDTCBloqueioSaldoItens
	Self:dDtValid := dDtValid
Return
//----------------------------------------
// Getters
//-----------------------------------
METHOD GetIdBlq() CLASS WMSDTCBloqueioSaldoItens
Return Self:oBlqSaldo:GetIdBlq()
//----------------------------------------
METHOD GetPrdOri() CLASS WMSDTCBloqueioSaldoItens
Return Self:cPrdOri
//----------------------------------------
METHOD GetProduto() CLASS WMSDTCBloqueioSaldoItens
Return Self:cProduto
//----------------------------------------
METHOD GetLoteCtl() CLASS WMSDTCBloqueioSaldoItens
Return Self:cLoteCtl
//----------------------------------------
METHOD GetNumLote() CLASS WMSDTCBloqueioSaldoItens
Return Self:cNumLote
//----------------------------------------
METHOD GetArmazem() CLASS WMSDTCBloqueioSaldoItens
Return Self:cArmazem
//----------------------------------------
METHOD GetEnder() CLASS WMSDTCBloqueioSaldoItens
Return Self:cEnder
//----------------------------------------
METHOD GetIdUnit() CLASS WMSDTCBloqueioSaldoItens
Return Self:cIdUnit
//----------------------------------------
METHOD GetQtdOri() CLASS WMSDTCBloqueioSaldoItens
Return Self:nQtdOri
//----------------------------------------
METHOD GetQtdBlq() CLASS WMSDTCBloqueioSaldoItens
Return Self:nQtdBlq
//----------------------------------------
METHOD GetQtdBlq2() CLASS WMSDTCBloqueioSaldoItens
Return ConvUm(Self:cPrdOri,Self:nQtdBlq,0,2)
//----------------------------------------
METHOD GetDtValid() CLASS WMSDTCBloqueioSaldoItens
Return Self:dDtValid
//----------------------------------------
METHOD GetRecno() CLASS WMSDTCBloqueioSaldoItens
Return Self:nRecno
//----------------------------------------
METHOD GetErro() CLASS WMSDTCBloqueioSaldoItens
Return Self:cErro
//----------------------------------------
METHOD RecordD0V() CLASS WMSDTCBloqueioSaldoItens
Local aAreaAnt := GetArea()
Local lRet := .T.
	dbSelectArea("D0V")
	D0V->(dbSetOrder(1)) //D0V_FILIAL+D0V_IDBLOQ+D0V_PRDORI+D0V_PRODUT+D0V_LOTECT+D0V_NUMLOT+D0V_LOCAL+D0V_ENDER+D0V_IDUNIT
	If !D0V->(DbSeek(xFilial('D0V')+Self:GetIdBlq()+Self:cPrdOri+Self:cProduto+Self:cLoteCtl+Self:cNumLote+Self:cArmazem+Self:cEnder+Self:cIdUnit))
		RecLock("D0V", .T.)
		D0V->D0V_FILIAL := xFilial("D0V")
		D0V->D0V_IDBLOQ := Self:GetIdBlq()
		D0V->D0V_PRDORI := Self:cPrdOri
		D0V->D0V_PRODUT := Self:cProduto
		D0V->D0V_LOTECT := Self:cLoteCtl
		D0V->D0V_NUMLOT := Self:cNumLote
		D0V->D0V_QTDORI := Self:nQtdOri
		D0V->D0V_QTDBLQ := Self:nQtdBlq
		D0V->D0V_DTVALD := Self:dDtValid
		D0V->D0V_LOCAL  := Self:cArmazem
		D0V->D0V_ENDER  := Self:cEnder
		D0V->D0V_IDUNIT := Self:cIdUnit
		D0V->(MsUnLock())
		// Grava recno
		Self:nRecno := D0V->(Recno())
	Else
		RecLock("D0V", .F.)
		D0V->D0V_QTDORI += Self:nQtdOri
		D0V->D0V_QTDBLQ += Self:nQtdBlq
		D0V->(MsUnLock())
	EndIf
	RestArea(aAreaAnt)
Return lRet
//----------------------------------------
METHOD AssignD0V() CLASS WMSDTCBloqueioSaldoItens
Local lRet      := .T.
Local cQuery    := ""
Local cAliasD0S := ""
Local cAliasDCR := ""
	// Informações do endereço
	Self:cArmazem := Self:oMovServ:oMovEndDes:GetArmazem()
	Self:cEnder   := Self:oMovServ:oMovEndDes:GetEnder()
	Self:cIdUnit  := Self:oMovServ:GetUniDes()
	Self:dDtValid := Self:oMovServ:oMovPrdLot:GetDtValid()
	Self:cTM      := "499"
	//Grava D0V (Itens do Bloqueio) e quantidade bloqueada D14
	//Caso seja um movimento unitizado grava D0V para todos os produtos do unitizador
	If Self:oMovServ:IsMovUnit()
		 If lRet
			cQuery := " SELECT D0S.D0S_IDD0Q,"
			cQuery +=        " D0S.D0S_QUANT,"
			cQuery +=        " D0S.D0S_PRDORI,"
			cQuery +=        " D0S.D0S_CODPRO,"
			cQuery +=        " D0S.D0S_LOTECT,"
			cQuery +=        " D0S.D0S_NUMLOT,"
			cQuery +=        " D0S.D0S_QUANT,"
			cQuery +=        " SB8.B8_DTVALID"
			cQuery +=   " FROM "+RetSqlName('D0S')+" D0S"
			cQuery +=  " INNER JOIN "+RetSqlName('D0Q')+" D0Q"
			cQuery +=     " ON D0Q.D0Q_FILIAL = '"+xFilial('D0Q')+"'"
			cQuery +=    " AND D0Q.D0Q_ID     = D0S.D0S_IDD0Q"
			cQuery +=    " AND D0Q.D_E_L_E_T_ = ' '"
			cQuery +=   " LEFT JOIN "+RetSqlName('SB8')+" SB8"
			cQuery +=     " ON SB8.B8_FILIAL  = '"+xFilial('SB8')+"'"
			cQuery +=    " AND SB8.B8_NUMLOTE = D0S.D0S_NUMLOT"
			cQuery +=    " AND SB8.B8_LOTECTL = D0S.D0S_LOTECT"
			cQuery +=    " AND SB8.B8_PRODUTO = D0S.D0S_CODPRO"
			cQuery +=    " AND SB8.B8_LOCAL   = D0Q.D0Q_LOCAL"
			cQuery +=    " AND SB8.D_E_L_E_T_ = ' '
			cQuery +=  " WHERE D0S.D0S_FILIAL = '"+xFilial('D0S')+"'"
			cQuery +=    " AND D0S.D0S_IDUNIT = '"+Self:oMovServ:GetIdUnit()+"'"
			cQuery +=    " AND D0S.D_E_L_E_T_ = ' '"
			cAliasD0S := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD0S,.F.,.T.)
			TcSetField(cAliasD0S,'B8_DTVALID','D')
			While (cAliasD0S)->(!EoF()) .And. lRet
				//Busca o documento de bloqueio (D0U) referente ao ID da demanda (D0Q)
				Self:oBlqSaldo:ClearData()
				Self:oBlqSaldo:SetIdDCF((cAliasD0S)->D0S_IDD0Q)
				If Self:oBlqSaldo:LoadData(2)
					Self:SetIdUnit(Self:oMovServ:GetIdUnit())
					Self:SetPrdOri((cAliasD0S)->D0S_PRDORI)
					Self:SetProduto((cAliasD0S)->D0S_CODPRO)
					Self:SetLoteCtl((cAliasD0S)->D0S_LOTECT)
					Self:SetNumLote((cAliasD0S)->D0S_NUMLOT)
					Self:SetQtdOri((cAliasD0S)->D0S_QUANT)
					Self:SetQtdBlq((cAliasD0S)->D0S_QUANT)
					Self:SetDtValid((cAliasD0S)->B8_DTVALID)
					//Atuliza D0V
					lRet := Self:RecordD0V()
					//Atualiza D14
					If lRet
						lRet := Self:UpdSldBlq()
					EndIf
				Else
					lRet := .F.
					Self:cErro := Self:oBlqSaldo:GetErro() 		
				EndIf
				(cAliasD0S)->(DbSkip())
			EndDo			
		EndIf
	Else
		cQuery := " SELECT DCR.DCR_IDDCF,"
		cQuery +=        " DCR.DCR_QUANT"
		cQuery +=   " FROM "+RetSqlName('DCR')+" DCR"
		cQuery +=  " WHERE DCR.DCR_FILIAL = '"+xFilial('DCR')+"'"
		cQuery +=    " AND DCR.DCR_IDMOV  = '"+Self:oMovServ:GetIdMovto()+"'"
		cQuery +=    " AND DCR.DCR_IDOPER = '"+Self:oMovServ:GetIdOpera()+"'"
		cQuery +=    " AND DCR.DCR_IDORI  = '"+Self:oMovServ:oOrdServ:GetIdDCF()+"'"
		cQuery +=    " AND DCR.D_E_L_E_T_ = ' '"
		cAliasDCR := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCR,.F.,.T.)
		While (cAliasDCR)->(!EoF()) .And. lRet
			//Informações do produto
			Self:SetPrdOri(Self:oMovServ:oMovPrdLot:GetPrdOri())
			Self:SetProduto(Self:oMovServ:oMovPrdLot:GetProduto())
			Self:SetLoteCtl(Self:oMovServ:oMovPrdLot:GetLoteCtl())
			Self:SetNumLote(Self:oMovServ:oMovPrdLot:GetNumLote())
			//Carrega capa do bloqueio de saldo (D0U)
			Self:oBlqSaldo:ClearData()
			Self:oBlqSaldo:SetIdDCF((cAliasDCR)->DCR_IDDCF) 
			If Self:oBlqSaldo:LoadData(2)	
				Self:SetQtdOri((cAliasDCR)->DCR_QUANT)
				Self:SetQtdBlq((cAliasDCR)->DCR_QUANT)		
				//Atuliza D0V
				lRet := Self:RecordD0V()				
			Else
				lRet := .F.
				Self:cErro := Self:oBlqSaldo:GetErro() 
			EndIf
			(cAliasDCR)->(DbSkip())
		EndDo
		(cAliasDCR)->(DbCloseArea())
		//Atualiza D14
		If lRet
			Self:SetQtdOri(Self:oMovServ:GetQtdMov())
			Self:SetQtdBlq(Self:oMovServ:GetQtdMov())	
			lRet := Self:UpdSldBlq()
		EndIf
	EndIf
Return lRet
//----------------------------------------
METHOD AssignSDD() CLASS WMSDTCBloqueioSaldoItens
Local lRet       := .T.
Local oSaldoADis := WMSDTCSaldoADistribuir():New()
Local cAliasQry  := "" 
Local nSaldo     := 0
Local nCont      := 1
Local nQtdBlq    := 0
	If Len(Self:oOrdServ:aRecDCF) == 0	
		AAdd(Self:oOrdServ:aRecDCF ,{Self:oOrdServ:GetRecno(),.T.})
	EndIf
	For nCont := 1 to Len(Self:oOrdServ:aRecDCF)
		Self:oOrdServ:GoToDCF(Self:oOrdServ:aRecDCF[nCont][1])
		Self:cArmazem := Self:oOrdServ:oOrdEndDes:GetArmazem()
		//Grava uma D0U para cada IDDCF ou IDD0Q
		If !Empty(Self:oOrdServ:GetIdUnit())
			cQuery := " SELECT DISTINCT D0Q.D0Q_ID,"
			cQuery +=                 " D0Q.D0Q_DOCTO,"
			cQuery +=                 " D0Q.D0Q_QUANT,"
			cQuery +=                 " D0Q.D0Q_CODPRO," 
			cQuery +=                 " D0Q.D0Q_LOTECT,"
			cQuery +=                 " D0Q.D0Q_NUMLOT,"
			cQuery +=                 " SB8.B8_DTVALID,"
			cQuery +=                 " D0S.D0S_PRDORI,"
			cQuery +=                 " D0S.D0S_CODPRO,"
			cQuery +=                 " D0S.D0S_QUANT"
			cQuery +=   " FROM "+RetSqlName('D0S')+" D0S"
			cQuery +=  " INNER JOIN "+RetSqlName('D0Q')+" D0Q"
			cQuery +=     " ON D0Q.D0Q_FILIAL = '"+xFilial('D0Q')+"'"
			cQuery +=    " AND D0Q.D0Q_ID = D0S.D0S_IDD0Q"
			cQuery +=    " AND D0Q.D_E_L_E_T_ = ' '"
			cQuery +=   " LEFT JOIN "+RetSqlName('SB8')+" SB8"
			cQuery +=     " ON SB8.B8_FILIAL  = '"+xFilial('SB8')+"'"
			cQuery +=    " AND SB8.B8_NUMLOTE = D0S.D0S_NUMLOT"
			cQuery +=    " AND SB8.B8_LOTECTL = D0S.D0S_LOTECT"
			cQuery +=    " AND SB8.B8_PRODUTO = D0S.D0S_CODPRO"
			cQuery +=    " AND SB8.B8_LOCAL   = D0Q.D0Q_LOCAL"
			cQuery +=    " AND SB8.D_E_L_E_T_ = ' '
			cQuery +=  " WHERE D0S.D0S_FILIAL = '"+xFilial('D0S')+"'"
			cQuery +=    " AND D0S.D0S_IDUNIT = '"+Self:oOrdServ:GetIdUnit()+"'"
			cQuery +=    " AND D0S.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasQry := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
			TcSetField(cAliasQry,'B8_DTVALID','D')
			//Grava D0U
			While (cAliasQry)->(!EoF()) .And. lRet
				//Caso o produto seja um componente é necessário gravar toda a quantidade do produto pai no bloqueio
				If !((cAliasQry)->D0S_PRDORI == (cAliasQry)->D0S_CODPRO)
					nQtdBlq := (cAliasQry)->D0Q_QUANT
				Else
					nQtdBlq := (cAliasQry)->D0S_QUANT
				EndIF
				//Informções do bloqueio D0U
				Self:oBlqSaldo:ClearData()
				Self:oBlqSaldo:SetTipBlq("2")
				Self:oBlqSaldo:SetMotivo("US")
				Self:oBlqSaldo:SetObserv("Geração automática WMS")
				Self:oBlqSaldo:SetOrigem("D0Q")
				Self:oBlqSaldo:SetIdDCF((cAliasQry)->D0Q_ID)
				Self:oBlqSaldo:SetDocto((cAliasQry)->D0Q_DOCTO)
				If !Self:oBlqSaldo:LoadData(2)
					If !(lRet := Self:oBlqSaldo:RecordD0U())
						Self:cErro := Self:oBlqSaldo:GetErro()
					EndIf
				EndIf
				//Se existir D0G deve apagar para gravar o bloqueio
				oSaldoADis:SetIdDCF((cAliasQry)->D0Q_ID)
				If oSaldoADis:LoadData(3)
					nSaldo := oSaldoADis:GetSaldo() - nQtdBlq
					oSaldoADis:SetQtdSld(nSaldo)
					If QtdComp(nSaldo) == 0
						oSaldoADis:DeleteD0G()
					Else
						oSaldoADis:UpdateD0G()
					EndIf
				EndIf
				//Grava SDD com base nos itens do unitizador
				Self:nQtdBlq  := nQtdBlq
				Self:cPrdOri  := (cAliasQry)->D0Q_CODPRO
				Self:cLoteCtl := (cAliasQry)->D0Q_LOTECT
				Self:cNumLote := (cAliasQry)->D0Q_NUMLOT
				Self:dDtValid := (cAliasQry)->B8_DTVALID
				lRet := Self:RecordSDD()	
				(cAliasQry)->(DbSkip())
			EndDo
			(cAliasQry)->(DbCloseArea())
		Else
			//Grava D0U
			Self:oBlqSaldo:SetTipBlq("2")
			Self:oBlqSaldo:SetMotivo("US")
			Self:oBlqSaldo:SetObserv("Geração automática WMS")
			Self:oBlqSaldo:SetOrigem("DCF")
			Self:oBlqSaldo:SetIdDCF(Self:oOrdServ:GetIdDCF())
			Self:oBlqSaldo:SetDocto(Self:oOrdServ:GetDocto())		
			If !(lRet := Self:oBlqSaldo:RecordD0U())
				Self:cErro := Self:oBlqSaldo:GetErro()
			EndIf
			//Se existir D0G deve apagar para gravar o bloqueio	
			oSaldoADis:SetIdDCF(Self:oBlqSaldo:GetIdDCF())
			If oSaldoADis:LoadData(3)
				nSaldo := oSaldoADis:GetSaldo() - Self:oOrdServ:GetQuant()
				oSaldoADis:SetQtdSld(nSaldo)
				oSaldoADis:SetQtdOri(nSaldo)
				If QtdComp(nSaldo) == 0
					oSaldoADis:DeleteD0G()
				Else
					oSaldoADis:UpdateD0G()
				EndIf		
			EndIf
			//Grava SDD com base na DCF
			Self:cPrdOri  := Self:oOrdServ:oProdLote:GetPrdOri()
			Self:cLoteCtl := Self:oOrdServ:oProdLote:GetLoteCtl()
			Self:cNumLote := Self:oOrdServ:oProdLote:GetNumLote()
			Self:dDtValid := Self:oOrdServ:oProdLote:GetDtValid()
			Self:nQtdBlq  := Self:oOrdServ:GetQuant()
			lRet := Self:RecordSDD()
		EndIf
	Next nCont
Return lRet
//----------------------------------------
METHOD RecordSDD() CLASS WMSDTCBloqueioSaldoItens
Local lRet := .T.
	DbSelectArea('SDD')
	SDD->(DbSetOrder(1))//DD_FILIAL+DD_DOC+DD_PRODUTO+DD_LOCAL+DD_LOTECTL+DD_NUMLOTE
	If !SDD->(DbSeek(xFilial('SDD')+Self:oBlqSaldo:GetDocto()+Self:cPrdOri+Self:cArmazem+Self:cLoteCtl+Self:cNumLote))
		RecLock("SDD", .T.)
		SDD->DD_FILIAL  := xFilial('SDD')
		SDD->DD_DOC     := Self:oBlqSaldo:GetDocto()
		SDD->DD_MOTIVO  := Self:oBlqSaldo:GetMotivo()
		SDD->DD_OBSERVA := Self:oBlqSaldo:GetObserv()
		SDD->DD_LOCAL   := Self:cArmazem
		SDD->DD_PRODUTO := Self:cPrdOri
		SDD->DD_LOTECTL := Self:cLoteCtl
		SDD->DD_NUMLOTE := Self:cNumLote
		SDD->DD_DTVALID := Self:dDtValid
		SDD->DD_QUANT   := Self:nQtdBlq
		SDD->DD_SALDO   := Self:nQtdBlq
		SDD->DD_QTDORIG := Self:nQtdBlq
		SDD->DD_QTSEGUM := Self:GetQtdBlq2()
		SDD->DD_SALDO2  := Self:GetQtdBlq2()
		SDD->DD_LOCALIZ := ""
		SDD->(MsUnLock())
	Else
		RecLock("SDD", .F.)
		SDD->DD_QUANT   += Self:nQtdBlq
		SDD->DD_SALDO   += Self:nQtdBlq
		SDD->DD_QTDORIG += Self:nQtdBlq
		SDD->DD_QTSEGUM += Self:GetQtdBlq2()
		SDD->DD_SALDO2  += Self:GetQtdBlq2()		
		SDD->(MsUnLock())
	End
	// Grava empenho SB2, SB8  e SDC
	If lRet
		lRet := Self:GravaEmp()
	EndIf
Return lRet
//----------------------------------------
METHOD GravaEmp(lEstorno) CLASS WMSDTCBloqueioSaldoItens
Local lRet := .T.
Default lEstorno := .F.
	//Grava empenhos SB8 e SB2
	GravaEmp(Self:cPrdOri,; //cProduto
			  Self:cArmazem,; //cLocal
			  Self:nQtdBlq,;  //nQtd
			  Self:GetQtdBlq2(),; //nQtd2UM
			  Self:cLoteCtl,; //cLoteCtl
			  Self:cNumLote,; //cNumLote
			  Nil,; //cLocaliza
			  Nil,; //cNumSerie
			  Nil,; //cOp
			  Nil,; //cTrt
			  Nil,; //cPedido
			  Nil,; //cItem
			  "SDD",; //cOrigem
			  Nil,; //cOpOrig
			  Nil,; //dEntrega
			  Nil,; //aTravas
			  lEstorno,; //lEstorno
			  .F.,; //lProj
			  .T.,; //lEmpSB2
			  .F.,; //lGravaSD4
			  .T.,; //lConsVenc
			  .T.,; //lEmpSB8SBF
			  .F.,; //lCriaSDC
			  .F.,; //lEncerrOp
			  Self:oBlqSaldo:GetIdDCF(),; //cIdDCF
			  Nil,; //aSalvCols
			  Nil,; //nSG1
			  .F.,; //lOpEncer
			  Nil,; //cTpOp
			  Nil,; //cCAT83
			  Nil,; //dDtEmissao
			  .F.,; //lGravLote
			  Nil)  //aSDC			  
	//Grava composição do empenho SDC		  
	lRet := WmsAtuSDC("SDD",; //cOrigem
					   Nil,; //cOp
					   Nil,; //cTrt
					   Nil,; //cPedido
					   Nil,; //cItem
					   Nil,; //cSeqSC9
					   Self:cPrdOri,;  //cProduto
					   Self:cLoteCtl,; //cLoteCtl
					   Self:cNumLote,; //cNumLote
					   "",; //cNumSerie
					   Self:nQtdBlq,; //nQuant
					   Self:GetQtdBlq2(),; //nQuant2UM
					   Self:cArmazem,; //cLocal
					   "",; //cEndereco
					   Self:oBlqSaldo:GetIdDCF(),; //cIdDCF
					   1,; //nIndex
					   lEstorno) //lEstorno
	If !lRet
		Self:cErro := STR0002 //"Erro na gravação da composição do empenho (SDC)."
	EndIf
Return lRet
//----------------------------------------
METHOD UpdSldBlq() CLASS WMSDTCBloqueioSaldoItens
Local lRet      := .T.
Local oEstEnder := WMSDTCEstoqueEndereco():New()
	//Informações do endereço
	oEstEnder:oEndereco:SetArmazem(Self:cArmazem)
	oEstEnder:oEndereco:SetEnder(Self:cEnder)
	oEstEnder:oEndereco:LoadData()
	If !(oEstEnder:oEndereco:GetTipoEst() == 2) .And. !(oEstEnder:oEndereco:GetTipoEst() == 7) 
		oEstEnder:SetIdUnit(Self:cIdUnit)
	EndIf
	oEstEnder:oProdLote:SetDtValid(Self:dDtValid)	
	// Informações do produto
	oEstEnder:oProdLote:SetPrdOri(Self:cPrdOri)
	oEstEnder:oProdLote:SetProduto(Self:cProduto)
	oEstEnder:oProdLote:SetLoteCtl(Self:cLoteCtl)
	oEstEnder:oProdLote:SetNumLote(Self:cNumLote)
	oEstEnder:oProdLote:SetNumSer("")
	oEstEnder:oProdLote:LoadData()
	oEstEnder:SetQuant(Self:nQtdBlq)
	If !(lRet := oEstEnder:UpdSaldo(Self:cTM,.F./*lEstoque*/,.F./*lEntPrev*/,.F./*lSaiPrev*/,.F./*lEmpenho*/,.T./*lBloqueio*/,.F./*lEmpPrev*/,.F./*lMovEstEnd*/))
		Self:cErro := oEstEnder:GetErro()
	EndIf
Return lRet
//----------------------------------------
METHOD DeleteD0V() CLASS WMSDTCBloqueioSaldoItens
Local lRet       := .T.
	If !Empty(Self:GetRecno())
		D0V->(dbGoTo(Self:GetRecno()))
		RecLock('D0V',.F.)
		D0V->(dbDelete())
		D0V->(MsUnLock())
	Else
		lRet := .F.
		Self:cErro := STR0003 // Dados não encontrados (D0V)!
	EndIf
Return lRet
//----------------------------------------
METHOD RevBlqSld()  CLASS WMSDTCBloqueioSaldoItens
Local lRet      := .T.
Local cQuery    := ""
Local cAliasD0S := ""
Local cAliasD0Q := ""
Local cAliasD0V := ""
Local cAliasSDC := ""
Local nQtdBlq   := 0
	//Informações gerais DCF
	Self:cArmazem := Self:oOrdServ:oOrdEndDes:GetArmazem()
	Self:cTM      := "999"
	If !Empty(Self:oOrdServ:GetIdUnit())
		//Faz ajustes necessários para o estorno
		Self:cTM     := "999" 
		cQuery := " SELECT D0S.D0S_IDD0Q,"
		cQuery +=        " D0S.D0S_QUANT,"
		cQuery +=        " D0S.D0S_PRDORI,"
		cQuery +=        " D0S.D0S_CODPRO,"
		cQuery +=        " D0S.D0S_LOTECT,"
		cQuery +=        " D0S.D0S_NUMLOT,"
		cQuery +=        " D0S.D0S_ENDREC"
		cQuery +=   " FROM "+RetSqlName('D0S')+" D0S"
		cQuery +=  " WHERE D0S.D0S_FILIAL = '"+xFilial('D0S')+"'"
		cQuery +=    " AND D0S.D0S_IDUNIT = '"+Self:oOrdServ:GetIdUnit()+"'"
		cQuery +=    " AND D0S.D_E_L_E_T_ = ' '"
		cAliasD0S := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD0S,.F.,.T.)
		While (cAliasD0S)->(!EoF())  .And. lRet
			//Carrega documento (D0U) referente à demanda (D0Q)
			Self:oBlqSaldo:ClearData()
			Self:oBlqSaldo:SetIdDCF((cAliasD0S)->D0S_IDD0Q)
			If Self:oBlqSaldo:LoadData(2)
				Self:cIdUnit  := Self:oOrdServ:GetIdUnit()
				Self:cPrdOri  := (cAliasD0S)->D0S_PRDORI
				Self:cProduto := (cAliasD0S)->D0S_CODPRO
				Self:cLoteCtl := (cAliasD0S)->D0S_LOTECT
				Self:cNumLote := (cAliasD0S)->D0S_NUMLOT
				//Apaga D0V  e D14 para O.S. já movimentadas
				If Self:LoadData(1)
					nQtdBlq := Self:nQtdBlq
					//Remove quantidade bloqueada D14
					If (lRet := Self:UpdSldBlq())
						lRet := Self:DeleteD0V()
					EndIf
				ElseIf (cAliasD0S)->D0S_ENDREC == "2"
					//Se ainda não foi endereçado é necessário estornar toda a quantidade do unitizador, visto que ainda não gerou D0V
					nQtdBlq := (cAliasD0S)->D0S_QUANT
				EndIf
			EndIf
			//Verifica se não existe mais bloqueios de estoque relacionados à demanda e desfaz empenhos. Busca por D0Q para pegar toda a quantidade bloqueada.
			If lRet
				cQuery := " SELECT D0Q.D0Q_ID,"
				cQuery +=        " D0Q.D0Q_QUANT,"
				cQuery +=        " D0Q.D0Q_CODPRO,"
				cQuery +=        " D0Q.D0Q_LOTECT,"
				cQuery +=        " D0Q.D0Q_NUMLOT"
				cQuery +=   " FROM "+RetSqlName('D0Q')+" D0Q"
				cQuery +=  " INNER JOIN "+RetSqlName('D0U')+" D0U"
				cQuery +=     " ON D0U.D0U_FILIAL = '"+xFilial('D0U')+"'"
				cQuery +=    " AND D0U.D0U_IDDCF  = D0Q.D0Q_ID"
				cQuery +=    " AND D0U.D0U_ORIGEM = 'D0Q'"
				cQuery +=    " AND D0U.D_E_L_E_T_ = ' '"
				cQuery +=  " WHERE D0Q.D0Q_FILIAL = '"+xFilial('D0Q')+"'"
				cQuery +=    " AND D0Q.D0Q_ID     = '"+(cAliasD0S)->D0S_IDD0Q+"'"
				//Quando tratar-se de um produto componente, verifica se a demanda não está relacionada à outras ordens de serviços já executadas para só então estornar o produto pai
				cQuery +=    " AND NOT EXISTS ( SELECT D0S_IDUNIT"
				cQuery +=                       " FROM "+RetSqlName('D0S')+" D0S"
				cQuery +=                      " INNER JOIN "+RetSqlName('DCF')+" DCF"
				cQuery +=                         " ON DCF.DCF_FILIAL = '"+xFilial('DCF')+"'"
				cQuery +=                        " AND DCF.DCF_UNITIZ = D0S.D0S_IDUNIT"
				cQuery +=                        " AND DCF.DCF_ORIGEM = 'D0R'"
				cQuery +=                        " AND DCF.DCF_STSERV = '3'"
				cQuery +=                        " AND DCF.DCF_ID    <> '"+Self:oOrdServ:GetIdDCF()+"'"
				cQuery +=                        " AND DCF.D_E_L_E_T_ = ' '"
				cQuery +=                      " WHERE D0S.D0S_FILIAL = '"+xFilial('D0S')+"'"
				cQuery +=                        " AND D0S.D0S_IDD0Q  = D0Q.D0Q_ID"
				cQuery +=                        " AND D0S.D0S_PRDORI = D0Q.D0Q_CODPRO"
				cQuery +=                        " AND D0S.D0S_LOTECT = D0Q.D0Q_LOTECT"
				cQuery +=                        " AND D0S.D0S_NUMLOT = D0Q.D0Q_NUMLOT"
				cQuery +=                        " AND D0S.D0S_PRDORI <> D0S.D0S_CODPRO"
				cQuery +=                        " AND D0S.D0S_IDUNIT <> '"+Self:oOrdServ:GetIdUnit()+"'"
				cQuery +=                        " AND D0S.D_E_L_E_T_ = ' ')"
				cQuery +=    " AND D0Q.D_E_L_E_T_ = ' '
				cQuery := ChangeQuery(cQuery)
				cAliasD0Q := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD0Q,.F.,.T.)
				If (cAliasD0Q)->(!EoF())
					Self:cPrdOri  := (cAliasD0Q)->D0Q_CODPRO
					Self:cProduto := (cAliasD0Q)->D0Q_CODPRO
					Self:cLoteCtl := (cAliasD0Q)->D0Q_LOTECT
					Self:cNumLote := (cAliasD0Q)->D0Q_NUMLOT	
					Self:cIdUnit  := Self:oOrdServ:GetIdUnit()
					If WmsPrdPai((cAliasD0Q)->D0Q_CODPRO)
						Self:nQtdBlq  := (cAliasD0Q)->D0Q_QUANT //Estorno de produto com estruturas será ajustado.
					Else 
						Self:nQtdBlq := nQtdBlq
					EndIf
					//Remove empenhos SB2, SB8 e SDC
					If lRet
						Self:GravaEmp(.T.)
					EndIf
					//Apaga ou remove quantidade bloqueada SDD
					If lRet
						lRet := Self:RevBlqSDD()
					EndIf
					//Apaga D0U
					If lRet
						cQuery := " SELECT SDC.DC_QUANT"
						cQuery +=   " FROM "+RetSqlName('SDC')+" SDC"
						cQuery +=  " WHERE SDC.DC_FILIAL  = '"+xFilial('SDC')+"'"
						cQuery +=    " AND SDC.DC_PRODUTO = '"+Self:cPrdOri+"'" 
						cQuery +=    " AND SDC.DC_LOCAL   = '"+Self:cArmazem+"'"
						cQuery +=    " AND SDC.DC_LOTECTL = '"+Self:cLoteCtl+"'" 
						cQuery +=    " AND SDC.DC_NUMLOTE = '"+Self:cNumLote+"'" 
						cQuery +=    " AND SDC.DC_ORIGEM  = 'SDD'"
						cQuery +=    " AND SDC.DC_IDDCF   = '"+(cAliasD0Q)->D0Q_ID+"'"
						cQuery +=    " AND SDC.D_E_L_E_T_ = ' '"
						cAliasSDC := GetNextAlias()
						dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSDC,.F.,.T.)
						If (cAliasSDC)->(EoF()) 
							Self:oBlqSaldo:DeleteD0U()
						EndIf
						(cAliasSDC)->(DbCloseArea())
					EndIf
				EndIf
				(cAliasD0Q)->(DbCloseArea())
			EndIf
			(cAliasD0S)->(DbSkip())
		EndDo                       
		(cAliasD0S)->(DbCloseArea())		
	Else
		//Verifica se existe bloqueio de saldo para a DCF
		Self:oBlqSaldo:SetIDDCF(Self:oOrdServ:GetIdDCF())
		If !(Self:oBlqSaldo:LoadData(2))
			Return .T.
		EndIf
		cQuery := " SELECT D0V.R_E_C_N_O_ RECNOD0V"
		cQuery +=   " FROM "+RetSqlName('D0V')+" D0V"
		cQuery +=  " WHERE D0V.D0V_FILIAL = '"+xFilial('D0V')+"'"
		cQuery +=    " AND D0V.D0V_IDBLOQ = '"+Self:GetIdBlq()+"'"
		cQuery +=    " AND D0V.D_E_L_E_T_ = ' '"
		cAliasD0V := GetNextAlias()
		dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD0V,.F.,.T.)
		While (cAliasD0V)->(!EoF()) 
			//Apaga D0V  e D14 para O.S. já movimentadas
			If Self:GoToD0V((cAliasD0V)->RECNOD0V)
				//Remove quantidade bloqueada D14
				If (lRet := Self:UpdSldBlq())
					//Apaga D0V
					lRet := Self:DeleteD0V()
				EndIf
			EndIf
			(cAliasD0V)->(DbSkip())
		EndDo
		(cAliasD0V)->(DbCloseArea())
		
		//Informações do produto
		Self:cPrdOri  := Self:oOrdServ:oProdLote:GetPrdOri()
		Self:cLoteCtl := Self:oOrdServ:oProdLote:GetLoteCtl()
		Self:cNumLote := Self:oOrdServ:oProdLote:GetNumLote()
		//Busca quantidade de bloqueio a ser estornada
		cQuery := " SELECT SDC.DC_QUANT"
		cQuery +=   " FROM "+RetSqlName('SDC')+" SDC"
		cQuery +=  " WHERE SDC.DC_FILIAL  = '"+xFilial('SDC')+"'"
		cQuery +=    " AND SDC.DC_PRODUTO = '"+Self:cPrdOri+"'" 
		cQuery +=    " AND SDC.DC_LOCAL   = '"+Self:cArmazem+"'"
		cQuery +=    " AND SDC.DC_LOTECTL = '"+Self:cLoteCtl+"'" 
		cQuery +=    " AND SDC.DC_NUMLOTE = '"+Self:cNumLote+"'" 
		cQuery +=    " AND SDC.DC_ORIGEM  = 'SDD'"
		cQuery +=    " AND SDC.DC_IDDCF   = '"+Self:oOrdServ:GetIdDCF()+"'"
		cQuery +=    " AND SDC.D_E_L_E_T_ = ' '"
		cAliasSDC := GetNextAlias()
		dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSDC,.F.,.T.)
		If (cAliasSDC)->(!EoF()) 
			Self:nQtdBlq := (cAliasSDC)->DC_QUANT
		EndIf
		(cAliasSDC)->(DbCloseArea())		
		//Remove empenhos SB2, SB8 e SDC
		If lRet
			Self:GravaEmp(.T.)
		EndIf
		//Apaga ou remove quantidade bloqueada SDD
		If lRet
			lRet := Self:RevBlqSDD()
		EndIf
		//Apaga D0U
		If lRet
			Self:oBlqSaldo:DeleteD0U()
		EndIf
	EndIf
Return lRet
//----------------------------------------
METHOD RevBlqSDD() CLASS WMSDTCBloqueioSaldoItens
Local lRet    := .T.
Local nSaldo  := 0
Local nSaldo2 := 0
	SDD->(DbSetOrder(1)) //DD_FILIAL+DD_DOC+DD_PRODUTO+DD_LOCAL+DD_LOTECTL+DD_NUMLOTE
	If SDD->(DbSeek(xFilial('SDD')+Self:oBlqSaldo:GetDocto()+Self:cPrdOri+Self:cArmazem+Self:cLoteCtl+Self:cNumLote))
		nSaldo  := SDD->DD_SALDO - Self:nQtdBlq
		nSaldo2 := ConvUm(Self:cPrdOri,nSaldo2,0,2)
		If QtdComp(nSaldo) == 0
			RecLock('SDD',.F.)
			SDD->(dbDelete())
			SDD->(MsUnLock())
		Else
			RecLock('SDD',.F.)
			SDD->DD_SALDO  := nSaldo
			SDD->DD_QUANT  := nSaldo
			SDD->DD_SALDO2 := nSaldo2
			SDD->DD_QTSEGUM:= nSaldo2
			SDD->(MsUnLock())
		EndIf
	Else
		Self:cErro := STR0004 //Registro de bloqueio de saldo (SDD) não encontrado.
	EndIf
Return lRet
//----------------------------------------
METHOD UpdateD0V(lMsUnLock) CLASS WMSDTCBloqueioSaldoItens
Local lRet := .T.

Default lMsUnLock := .T.

	If !Empty(Self:GetRecno())
		D0V->(dbGoTo( Self:GetRecno() ))
		RecLock('D0V', .F.)
		D0V->D0V_QTDBLQ := Self:nQtdBlq				
		D0V->(dbCommit()) // Para forçar atualização do banco
		If lMsUnLock
			D0V->(MsUnLock())
		EndIf
	Else
		lRet := .F.
		Self:cErro := "Recno inválido!" + " (" + GetClassName(Self) + ":UpdateD0V()(D0V))" // Recno inválido!
	EndIf
Return lRet