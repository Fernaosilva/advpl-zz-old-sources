#Include "Totvs.ch"  
#Include "WMSDTCVolumeItens.ch"

//---------------------------------------------
/*/{Protheus.doc} WMSCLS0041
Função para permitir que a classe seja visualizada
no inspetor de objetos 
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0041()
Return Nil
//-----------------------------------------
/*/{Protheus.doc} WMSDTCVolumeItens
Classe itens do volume
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//-----------------------------------------
CLASS WMSDTCVolumeItens FROM LongClassName
	// Data
	DATA oVolume
	DATA cPrdOri
	DATA cProduto
	DATA cLoteCtl
	DATA cNumLote
	DATA cItem
	DATA cSequen
	DATA cStatus
	DATA nQuant
	DATA dDtInicio
	DATA cHrInicio
	DATA dDtFinal
	DATA cHrFinal
	DATA cCodOpe
	DATA nRecno
	DATA cErro
	// Method
	METHOD New() CONSTRUCTOR
	METHOD GoToDCV(nRecno)
	METHOD LoadData(nIndex)
	METHOD RecordDCV()
	METHOD UpdateDCV()
	// Setters
	METHOD SetCarga(cCarga)
	METHOD SetPedido(cPedido)
	METHOD SetCodMnt(cCodMnt)
	METHOD SetCodVol(cCodVol) 
	METHOD SetPrdOri(cPrdOri)
	METHOD SetProduto(cProduto)
	METHOD SetLoteCtl(cLoteCtl)
	METHOD SetNumLote(cNumLote)
	METHOD SetStatus(cStatus)
	METHOD SetItem(cItem)
	METHOD SetSequen(cSequen)
	METHOD SetQuant(nQuant)
	METHOD SetCodOpe(cCodOpe)
	METHOD SetDtIni(dDtInicio)
	METHOD SetHrIni(cHrInicio)
	// Getters
	METHOD GetCarga()
	METHOD GetPedido()
	METHOD GetCodMnt()
	METHOD GetCodVol()
	METHOD GetPrdOri()
	METHOD GetProduto()
	METHOD GetLoteCtl()
	METHOD GetNumLote()
	METHOD GetStatus()
	METHOD GetItem()
	METHOD GetSequen()
	METHOD GetQuant()
	METHOD GetCodOpe()
	METHOD GetRecno()
	METHOD GetErro()
	// Metodo
	METHOD AssignDCV()
	METHOD Destroy()
	METHOD GetQtSeqLib()
ENDCLASS
//-----------------------------------------
/*/{Protheus.doc} New
Método construtor
@author alexsander.correa
@since 27/02/2015
@version 1.0
/*/
//-----------------------------------------
METHOD New() CLASS WMSDTCVolumeItens
	Self:oVolume   := WMSDTCVolume():New()
	Self:cPrdOri   := PadR("", TamSx3("DCV_PRDORI")[1])
	Self:cProduto  := PadR("", TamSx3("DCV_CODPRO")[1])
	Self:cLoteCtl  := PadR("", TamSx3("DCV_LOTE")[1])
	Self:cNumLote  := PadR("", TamSx3("DCV_SUBLOT")[1])
	Self:cItem     := PadR("", TamSx3("DCV_ITEM")[1])
	Self:cSequen   := PadR("", TamSx3("DCV_SEQUEN")[1])
	Self:cCodOpe   := __cUserID
	Self:cStatus   := "1"
	Self:nQuant    := 0
	Self:dDtInicio := dDataBase
	Self:cHrInicio := Time()
	Self:dDtFinal  := CtoD("  /  /    ")
	Self:cHrFinal  := ""
	Self:nRecno    := 0
	Self:cErro     := ""
Return

METHOD Destroy() CLASS WMSDTCVolumeItens
	FreeObj(Self)
Return Nil

//----------------------------------------
/*/{Protheus.doc} GoToDCF
Posicionamento para atualização das propriedades
@author felipe.m
@since 23/12/2014
@version 1.0
@param nRecnoDCT, numérico, (Descrição do parâmetro)
/*/
//----------------------------------------
METHOD GoToDCV(nRecno) CLASS WMSDTCVolumeItens
	Self:nRecno := nRecno
Return Self:LoadData(0)
//-----------------------------------------
/*/{Protheus.doc} LoadData
Carregamento dos dados DCv
@author alexsander.correa
@since 27/02/2015
@version 1.0
@param nIndex, numérico, (Descrição do parâmetro)
/*/
//-----------------------------------------
METHOD LoadData(nIndex) CLASS WMSDTCVolumeItens
Local aAreaAnt  := GetArea()
Local lRet      := .T.
Local cQuery    := ""
Local cAliasDCV := ""
Local aDCV_QUANT:= TamSx3("DCV_QUANT")
Local aAreaDCV  := DCV->(GetArea())
Default nIndex  := 1
	Do Case
	    Case nIndex == 0 // DCV.R_E_C_N_O_
	    	If Empty(Self:nRecno)
	    		lRet := .F.
	    	EndIf
		Case nIndex == 1 // DCV_FILIAL+DCV_CODVOL+DCV_PRDORI+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT+DCV_ITEM+DCV_SEQUEN+DCV_CODMNT
			If Empty(Self:GetPedido()) .Or. Empty(Self:GetCodMnt()) .Or. Empty(Self:cPrdOri) .Or. Empty(Self:cProduto)			
				lRet := .F.
			EndIf
			
		Case nIndex == 4 // DCV_FILIAL+DCV_CODVOL+DCV_CODMNT
			If Empty(Self:GetCodVol())
				lRet := .F.
			EndIf
		Case nIndex == 5 //DCV_FILIAL+DCV_PEDIDO+DCV_ITEM+DCV_SEQUEN+DCV_PRDORI
			If Empty(Self:GetPedido()) .Or. Empty(Self:GetItem()) .Or. Empty(Self:GetSequen()) .Or. Empty(Self:GetPrdOri())
				lRet := .F.
			EndIf
		Otherwise
			lRet := .F.
	EndCase
	If !lRet
		Self:cErro := STR0002 // Dados para busca não foram informados!
	Else
		cQuery := "SELECT DCV.DCV_CODMNT,"
		cQuery +=       " DCV.DCV_CARGA,"
		cQuery +=       " DCV.DCV_PEDIDO,"
		cQuery +=       " DCV.DCV_ITEM,"
		cQuery +=       " DCV.DCV_SEQUEN,"	
		cQuery +=       " DCV.DCV_CODVOL,"		
		cQuery +=       " DCV.DCV_PRDORI,"
		cQuery +=       " DCV.DCV_CODPRO,"
		cQuery +=       " DCV.DCV_LOTE,"
		cQuery +=       " DCV.DCV_SUBLOT,"
		cQuery +=       " DCV.DCV_STATUS,"
		cQuery +=       " DCV.DCV_QUANT,"
		cQuery +=       " DCV.DCV_CODOPE,"
		cQuery +=       " DCV.DCV_DATINI,"
		cQuery +=       " DCV.DCV_HORINI,"
		cQuery +=       " DCV.DCV_DATFIM,"
		cQuery +=       " DCV.DCV_HORFIM,"					
		cQuery +=       " DCV.R_E_C_N_O_ RECNODCV"
		cQuery +=  " FROM "+RetSqlName('DCV')+" DCV"
		cQuery += " WHERE DCV.DCV_FILIAL = '" + xFilial("DCV")+ "'"
		Do Case
			Case nIndex == 0 // DCV.R_E_C_N_O_
				cQuery += " AND DCV.R_E_C_N_O_ = " + AllTrim(Str(Self:nRecno))
			Case nIndex == 1 // DCV_FILIAL+DCV_CODMNT+DCV_CODVOL+DCV_PRDORI+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT+DCV_ITEM+DCV_SEQUEN
				cQuery += " AND DCV.DCV_CODMNT = '" + Self:GetCodMnt() + "'"
				If !Empty(Self:GetCodVol())
					cQuery += " AND DCV.DCV_CODVOL = '" + Self:GetCodVol() + "'"
				EndIf
				cQuery += " AND DCV.DCV_PRDORI = '" + Self:cPrdOri + "'"
				cQuery += " AND DCV.DCV_CODPRO = '" + Self:cProduto + "'"
				If !Empty(Self:cLoteCtl)
					cQuery += " AND DCV.DCV_LOTE = '" + Self:cLoteCtl + "'"
				EndIf
				If !Empty(Self:cNumLote)
					cQuery += " AND DCV.DCV_SUBLOT = '" + Self:cNumLote + "'"
				EndIf
			Case nIndex == 4 //DCV_FILIAL+DCV_CODVOL
				cQuery += " AND DCV.DCV_CODVOL = '" + Self:GetCodVol() + "'"
			Case nIndex == 5 //DCV_FILIAL+DCV_PEDIDO+DCV_ITEM+DCV_SEQUEN+DCV_PRDORI
				If !Empty(Self:GetPedido())
					cQuery += " AND DCV.DCV_PEDIDO = '" + Self:GetPedido() + "'"
				EndIf
				If !Empty(Self:GetItem())
					cQuery += " AND DCV.DCV_ITEM = '" + Self:GetItem() + "'"
				EndIf
				If !Empty(Self:GetSequen())
					cQuery += " AND DCV.DCV_SEQUEN = '" + Self:GetSequen() + "'"
				EndIf
				If !Empty(Self:GetPrdOri())
					cQuery += " AND DCV.DCV_PRDORI = '" + Self:GetPrdOri() + "'"
				EndIf
		EndCase
		cQuery +=   " AND DCV.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasDCV := GetNextAlias()		
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCV,.F.,.T.)
		TCSetField(cAliasDCV,'DCV_QUANT','N',aDCV_QUANT[1],aDCV_QUANT[2])
		TcSetField(cAliasDCV,'DCV_DATINI','D')
		TcSetField(cAliasDCV,'DCV_DATFIM','D')
		If (lRet := (cAliasDCV)->(!Eof()))
			// Dados Gerais
			Self:SetCodMnt((cAliasDCV)->DCV_CODMNT)
			Self:SetCodVol((cAliasDCV)->DCV_CODVOL)
			Self:SetCarga((cAliasDCV)->DCV_CARGA)
			Self:SetPedido((cAliasDCV)->DCV_PEDIDO)
			Self:SetItem((cAliasDCV)->DCV_ITEM)
			Self:SetSequen((cAliasDCV)->DCV_SEQUEN)			
			// Montagem
			Self:oVolume:LoadData()
			// Busca dados lote/produto
			Self:SetPrdOri((cAliasDCV)->DCV_PRDORI)
			Self:SetProduto((cAliasDCV)->DCV_CODPRO)
			Self:SetLoteCtl((cAliasDCV)->DCV_LOTE)
			Self:SetNumLote((cAliasDCV)->DCV_SUBLOT)
			// Busca dados endereco origem
			// Dados complementares
			Self:cStatus  := (cAliasDCV)->DCV_STATUS
			Self:nQuant   := (cAliasDCV)->DCV_QUANT
			Self:cCodOpe  := (cAliasDCV)->DCV_CODOPE
			Self:dDtInicio:= (cAliasDCV)->DCV_DATINI
			Self:cHrInicio:= (cAliasDCV)->DCV_HORINI
			Self:dDtFinal := (cAliasDCV)->DCV_DATFIM
			Self:cHrFinal := (cAliasDCV)->DCV_HORFIM
			Self:nRecno   := (cAliasDCV)->RECNODCV
		EndIf
		(cAliasDCV)->(dbCloseArea())
	EndIf	
	RestArea(aAreaDCV)
	RestArea(aAreaAnt)
Return lRet
//-----------------------------------
// Setters
//-----------------------------------
METHOD SetCarga(cCarga) CLASS WMSDTCVolumeItens
	Self:oVolume:SetCarga(cCarga)
Return

METHOD SetPedido(cPedido) CLASS WMSDTCVolumeItens
	Self:oVolume:SetPedido(cPedido)
Return

METHOD SetCodMnt(cCodMnt) CLASS WMSDTCVolumeItens
	Self:oVolume:SetCodMnt(cCodMnt)
Return

METHOD SetCodVol(cVolume) CLASS WMSDTCVolumeItens
	Self:oVolume:SetCodVol(cVolume)
Return

METHOD SetPrdOri(cPrdOri) CLASS WMSDTCVolumeItens
	Self:cPrdOri := PadR(cPrdOri, TamSx3("DCV_PRDORI")[1])
Return

METHOD SetProduto(cProduto) CLASS WMSDTCVolumeItens
	Self:cProduto := PadR(cProduto, TamSx3("DCV_CODPRO")[1])
Return

METHOD SetLoteCtl(cLoteCtl) CLASS WMSDTCVolumeItens
	Self:cLoteCtl := PadR(cLoteCtl, TamSx3("DCV_LOTE")[1])
Return

METHOD SetNumLote(cNumLote) CLASS WMSDTCVolumeItens
	Self:cNumLote := PadR(cNumLote, TamSx3("DCV_SUBLOT")[1])
Return

METHOD SetStatus(cStatus) CLASS WMSDTCVolumeItens
	Self:cStatus := PadR(cStatus, TamSx3("DCV_STATUS")[1])
Return

METHOD SetItem(cItem) CLASS WMSDTCVolumeItens
	Self:cItem := PadR(cItem, TamSx3("DCV_ITEM")[1])
Return

METHOD SetSequen(cSequen) CLASS WMSDTCVolumeItens
	Self:cSequen := PadR(cSequen, TamSx3("DCV_SEQUEN")[1])
Return

METHOD SetQuant(nQuant) CLASS WMSDTCVolumeItens
	Self:nQuant := nQuant
Return

METHOD SetCodOpe(cCodOpe) CLASS WMSDTCVolumeItens
	Self:cCodOpe := PadR(cCodOpe, TamSx3("DCV_CODOPE")[1])
Return

METHOD SetDtIni(dDtInicio) CLASS WMSDTCVolumeItens
	Self:dDtInicio := dDtInicio
Return

METHOD SetHrIni(cHrInicio) CLASS WMSDTCVolumeItens
	Self:cHrInicio := PadR(cHrInicio, TamSx3("DCV_HORINI")[1])
Return
//-----------------------------------
// Getters
//-----------------------------------
METHOD GetCarga() CLASS WMSDTCVolumeItens
Return Self:oVolume:GetCarga()

METHOD GetPedido() CLASS WMSDTCVolumeItens	
Return Self:oVolume:GetPedido()

METHOD GetCodMnt() CLASS WMSDTCVolumeItens
Return Self:oVolume:GetCodMnt()

METHOD GetCodVol() CLASS WMSDTCVolumeItens
Return Self:oVolume:GetCodVol()

METHOD GetPrdOri() CLASS WMSDTCVolumeItens
Return Self:cPrdOri

METHOD GetProduto() CLASS WMSDTCVolumeItens
Return Self:cProduto

METHOD GetLoteCtl() CLASS WMSDTCVolumeItens
Return Self:cLoteCtl

METHOD GetNumLote() CLASS WMSDTCVolumeItens
Return Self:cNumLote

METHOD GetStatus() CLASS WMSDTCVolumeItens
Return Self:cStatus

METHOD GetItem() CLASS WMSDTCVolumeItens
Return Self:cItem

METHOD GetSequen() CLASS WMSDTCVolumeItens
Return Self:cSequen

METHOD GetQuant() CLASS WMSDTCVolumeItens
Return  Self:nQuant

METHOD GetCodOpe() CLASS WMSDTCVolumeItens
Return Self:cCodOpe

METHOD GetRecno() CLASS WMSDTCVolumeItens
Return Self:nRecno

METHOD GetErro() CLASS WMSDTCVolumeItens
Return Self:cErro

METHOD AssignDCV() CLASS WMSDTCVolumeItens
Local lRet := .T.

	// Criar um volume DCU caso não exista
	Self:SetCodMnt(Self:GetCodMnt())
	If !Self:oVolume:RecordDCU()
		lRet := .F.
		Self:cErro := Self:oVolume:GetErro()
	EndIf
	
	// Seta as informações para a criação da DCV
	If lRet
		If !Self:RecordDCV()
			lRet := .F.
		EndIf
	EndIf
	
Return lRet

METHOD RecordDCV() CLASS WMSDTCVolumeItens
Local lRet   := .T.
Local lAchou := .F.
	DbSelectArea("DCV")
	DCV->(DbSetOrder(1)) // DCV_FILIAL+DCV_CODVOL+DCV_PRDORI+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT+DCV_ITEM+DCV_SEQUEN+DCV_CODMNT
	lAchou := DCV->(dbSeek(xFilial("DCV")+Self:GetCodMnt()+Self:GetCodVol()+Self:cPrdOri+Self:cProduto+Self:cLoteCtl+Self:cNumLote+Self:cItem+Self:cSequen))
	Reclock('DCV',!lAchou)
	If !lAchou
		DCV->DCV_Filial := xFilial("DCT")
		DCV->DCV_CODVOL := Self:GetCodVol()
		DCV->DCV_CODMNT := Self:GetCodMnt()
		DCV->DCV_CARGA  := Self:GetCarga()		
		DCV->DCV_PEDIDO := Self:GetPedido()
		DCV->DCV_STATUS := Self:cStatus
		DCV->DCV_PRDORI := Self:cPrdOri
		DCV->DCV_CODPRO := Self:cProduto
		DCV->DCV_LOTE   := Self:cLoteCtl
		DCV->DCV_SUBLOT := Self:cNumLote
		DCV->DCV_QUANT  := Self:nQuant
		DCV->DCV_CODOPE := Self:cCodOpe
		DCV->DCV_ITEM   := Self:cItem
		DCV->DCV_SEQUEN := Self:cSequen
		DCV->DCV_DATINI := Self:dDtInicio
		DCV->DCV_HORINI := Self:cHrInicio
		DCV->DCV_DATFIM := dDataBase
		DCV->DCV_HORFIM := Time()
	Else
		DCV->DCV_STATUS := Self:cStatus
		DCV->DCV_DATFIM := dDataBase
		DCV->DCV_HORFIM := Time()
		DCV->DCV_QUANT  += Self:nQuant
	EndIf
	DCV->(MsUnLock())	
Return lRet

METHOD UpdateDCV() CLASS WMSDTCVolumeItens
Local lRet   := .T.
	If !Empty(Self:GetRecno())
		DCV->(dbGoTo( Self:GetRecno() ))
		If Self:cStatus == "2"
			Self:cStatus := "1"
		EndIf
		// Grava DCV
		RecLock('DCV', .F.)
		DCV->DCV_STATUS := Self:cStatus
		DCV->(MsUnLock())
	Else
		lRet := .F.
		Self:cErro := STR0003 // Dados não encontrados!
	EndIf		
Return lRet

METHOD GetQtSeqLib() CLASS WMSDTCVolumeItens
Local aAreaAnt := GetArea()
Local cQuery := ""
Local cAliasQry := ""
Local nQtSeqLib := 0
	
	cQuery += "SELECT MIN(DCV.DCV_QUANT / CASE WHEN D11.D11_QTMULT IS NULL THEN 1 ELSE D11.D11_QTMULT END) DCV_QUANT"
	cQuery +=  " FROM "+RetSqlName("DCV")+" DCV"
	cQuery +=  " LEFT JOIN "+RetSqlName("D11")+" D11"
	cQuery +=    " ON D11.D11_FILIAL = '"+xFilial("D11")+"'"
	cQuery +=   " AND DCV.DCV_FILIAL = '"+xFilial("DCV")+"'"
	cQuery +=   " AND D11.D11_PRODUT = DCV.DCV_PRDORI"
	cQuery +=   " AND D11.D11_PRDORI = DCV.DCV_PRDORI"
	cQuery +=   " AND D11.D11_PRDCMP = DCV.DCV_CODPRO"
	cQuery +=   " AND D11.D_E_L_E_T_ = ' '"
	cQuery += " WHERE DCV.DCV_FILIAL = '"+xFilial("DCV")+"'"
	cQuery +=   " AND DCV.DCV_PEDIDO = '"+Self:GetPedido()+"'"
	cQuery +=   " AND DCV.DCV_ITEM   = '"+Self:GetItem()+"'"
	cQuery +=   " AND DCV.DCV_SEQUEN = '"+Self:GetSequen()+"'"
	cQuery +=   " AND DCV.DCV_PRDORI = '"+Self:GetPrdOri()+"'"
	cQuery +=   " AND DCV.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	If (cAliasQry)->(!Eof())
		nQtSeqLib := (cAliasQry)->DCV_QUANT
	EndIf
	(cAliasQry)->(dbCloseArea())
	
RestArea(aAreaAnt)
Return nQtSeqLib
