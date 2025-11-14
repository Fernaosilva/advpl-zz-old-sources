#Include "Totvs.ch"  
#Include "WMSDTCProdutoZona.ch"
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0039
Função para permitir que a classe seja visualizada
no inspetor de objetos 
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0039()
Return Nil
//--------------------------------------
/*/{Protheus.doc} WMSDTCProdutoZona
Classe Zona alternativa do produto
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//--------------------------------------
CLASS WMSDTCProdutoZona FROM LongClassName
	// Data
	DATA cProduto
	DATA cCodZona
	DATA cOrdem
	DATA nRecno
	DATA cErro
	// Method
	METHOD New() CONSTRUCTOR
	METHOD LoadData(nIndex)
	
	METHOD SetProduto(cProduto)
	METHOD SetCodZona(cCodZona)
	METHOD SetOrdem(cOrdem)
	
	METHOD GetProduto()
	METHOD GetCodZona()
	METHOD GetOrdem()
	METHOD GetErro()
	METHOD Destroy()
ENDCLASS

//-----------------------------------------------------------------
METHOD New() CLASS WMSDTCProdutoZona
	Self:cProduto   := PadR("",TamSx3("DCH_CODPRO")[1])
	Self:cCodZona   := PadR("",TamSx3("DCH_CODZON")[1])
	Self:cOrdem     := PadR("",TamSx3("DCH_ORDEM")[1])
	Self:cErro      := ""
	Self:nRecno     := 0
Return

METHOD Destroy() CLASS WMSDTCProdutoZona
	FreeObj(Self)
Return 

METHOD LoadData(nIndex) CLASS WMSDTCProdutoZona
Local aAreaAnt := GetArea()
Local lRet     := .T.
Local cQuery   := ""
Local cAliasDCH:= ""
Local aAreaDCH := DCH->(GetArea())
Default nIndex := 1
	Do Case 
		Case nIndex == 1 // DCH_FILIAL+DCH_CODPRO+DCH_CODZON
			If Empty(Self:cProduto) .OR. Empty(Self:cCodZona) 
				lRet := .F.
			EndIf
		Otherwise
			lRet := .F.			
	EndCase
	If !lRet
		Self:cErro := STR0001 // Dados para busca não foram informados!
	Else
		cQuery := "SELECT DCH.DCH_CODPRO,"
		cQuery +=       " DCH.DCH_CODZON,"			
		cQuery +=       " DCH.DCH_ORDEM,"	
		cQuery +=       " DCH.R_E_C_N_O_ RECNODCH"
		cQuery +=  " FROM "+RetSqlName('DCH')+" DCH"
		cQuery += " WHERE DCH.DCH_FILIAL = '"+xFilial('DCH')+"'"	
		Do Case 
			Case nIndex == 1
				cQuery += " AND DCH.DCH_CODPRO = '" + Self:cProduto + "'"
				cQuery += " AND DCH.DCH_CODZON = '" + Self:cCodZona + "'"
		EndCase
		cQuery +=   " AND DCH.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasDCH:= GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCH,.F.,.T.)
		lRet := (cAliasDCH)->(!Eof())	
		If lRet
			Self:cProduto   := (cAliasDCH)->DCH_CODPRO
			Self:cCodZona   := (cAliasDCH)->DCH_CODZON
			Self:cOrdem     := (cAliasDCH)->DCH_ORDEM
			Self:nRecno     := (cAliasDCH)->RECNODCH
		EndIf
		(cAliasDCH)->(dbCloseArea())
	EndIf
	RestArea(aAreaDCH)
	RestArea(aAreaAnt)
Return lRet
//-----------------------------------
// Setters
//-----------------------------------
METHOD SetProduto(cProduto) CLASS WMSDTCProdutoZona
	Self:cProduto := PadR(cProduto,TamSx3("DCH_CODPRO")[1])
Return 

METHOD SetCodZona(cCodZona) CLASS WMSDTCProdutoZona
	Self:cCodZona := PadR(cCodZona,TamSx3("DCH_CODZON")[1])
Return

METHOD SetOrdem(cOrdem) CLASS WMSDTCProdutoZona
	Self:cOrdem := PadR(cOrdem,TamSx3("DCH_ORDEM")[1])
Return 
//-----------------------------------
// Getters
//-----------------------------------
METHOD GetProduto() CLASS WMSDTCProdutoZona
Return Self:cProduto

METHOD GetCodZona() CLASS WMSDTCProdutoZona
Return Self:cCodZona

METHOD GetOrdem() CLASS WMSDTCProdutoZona
Return Self:cOrdem

METHOD GetErro() CLASS WMSDTCProdutoZona
Return Self:cErro
