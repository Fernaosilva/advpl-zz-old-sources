#Include "Totvs.ch"  
#Include "WMSDTCEstruturaFisica.ch"
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0021
Função para permitir que a classe seja visualizada
no inspetor de objetos 
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0021()
Return Nil
//-----------------------------------------
/*/{Protheus.doc} WMSDTCEstruturaFisica
Classe estrutura física
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//-----------------------------------------
CLASS WMSDTCEstruturaFisica FROM LongClassName
	// Data
	DATA cEstFis
	DATA cDesEst
	DATA nLargura
	DATA nAltura
	DATA nCompri
	DATA nCapaci
	DATA cStatus
	DATA cTipoEst
	DATA cDesTipEs
	DATA nRecno
	DATA cErro
	// Controle dados anteriores
	DATA cEstFisAnt
	// Method
	METHOD New() CONSTRUCTOR
	METHOD LoadData(nIndex)
	METHOD SetEstFis(cEstFis)
	METHOD SetDesEst(cDesEst)
	METHOD SetLargura(nLargura)
	METHOD SetAltura(nAltura)
	METHOD SetComprim(nCompri)
	METHOD SetCapacid(nCapaci)
	METHOD SetStatus(cStatus)
	METHOD SetTipoEst(cTipoEst)
	METHOD GetEstFis()
	METHOD GetDesEst()
	METHOD GetLargura()
	METHOD GetAltura()
	METHOD GetComprim()
	METHOD GetCapacid()
	METHOD GetStatus()
	METHOD GetTipoEst()
	METHOD GetTipoSep()
	METHOD GetDesTpEs() 
	METHOD GetErro()
	METHOD Destroy()
ENDCLASS
//-----------------------------------------
/*/{Protheus.doc} New
Método construtor
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//-----------------------------------------
METHOD New() CLASS WMSDTCEstruturaFisica
	Self:cEstFis    := PadR("", TamSx3("DC8_CODEST")[1])
	Self:cEstFisAnt := PadR("", TamSx3("DC8_CODEST")[1])	
	Self:cDesEst    := PadR("", TamSx3("DC8_DESEST")[1])
	Self:nLargura   := 0
	Self:nAltura    := 0
	Self:nCompri    := 0
	Self:nCapaci    := 0
	Self:cStatus    := PadR("", TamSx3("DC8_STATUS")[1])
	Self:cTipoEst   := PadR("", TamSx3("DC8_TPESTR")[1])
	Self:cDesTipEs  := ""
	Self:nRecno     := 0
Return

METHOD Destroy() CLASS WMSDTCEstruturaFisica
	FreeObj(Self)
Return Nil
//-----------------------------------------
/*/{Protheus.doc} LoadData
Carregamento dos dados DC8
@author felipe.m
@since 23/12/2014
@version 1.0
@param nIndex, numérico, (Descrição do parâmetro)
/*/
//-----------------------------------------
METHOD LoadData(nIndex) CLASS WMSDTCEstruturaFisica
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local cQuery     := ""
Local cAliasDC8  := ""
Local aAreaDC8   := DC8->(GetArea())
Local aDC8_LARGUR:= TamSx3("DC8_LARGUR") 
Local aDC8_ALTURA:= TamSx3("DC8_ALTURA")
Local aDC8_COMPRI:= TamSx3("DC8_COMPRI")
Local aDC8_CAPACI:= TamSx3("DC8_CAPACI")
Local lCarrega   := .T.
Local aBoxDC8    := RetSx3Box(Posicione('SX3',2,'DC8_TPESTR','X3CBox()'),,,1)
Local nSeek      := 0
Default nIndex := 1
	Do Case
		Case nIndex == 1 // DC8_FILIAL+DC8_CODEST
			If Empty(Self:cEstFis)
				lRet := .F.
			Else
				If Self:cEstFis == Self:cEstFisAnt
					lCarrega := .F.
				EndIf
			EndIf			
		Otherwise
			lRet := .F.		
	EndCase	
	If !lRet
		Self:cErro := STR0001 // Dados para busca não foram informados!
	Else
		If lCarrega
			cQuery := "SELECT DC8.DC8_CODEST,"
			cQuery +=       " DC8.DC8_DESEST,"
			cQuery +=       " DC8.DC8_LARGUR,"
			cQuery +=       " DC8.DC8_ALTURA,"
			cQuery +=       " DC8.DC8_COMPRI,"
			cQuery +=       " DC8.DC8_CAPACI,"
			cQuery +=       " DC8.DC8_STATUS,"
			cQuery +=       " DC8.DC8_TPESTR,"						
			cQuery +=       " DC8.R_E_C_N_O_ RECNODC8"
			cQuery +=  " FROM "+RetSqlName("DC8")+" DC8"
			cQuery += " WHERE DC8.DC8_FILIAL = '"+xFilial("DC8")+"'"
			Do Case
				Case nIndex == 1 // DC8_FILIAL+DC8_CODEST
					cQuery += " AND DC8.DC8_CODEST = '" + Self:cEstFis + "'"
			EndCase
			cQuery +=   " AND DC8.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasDC8  := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDC8,.F.,.T.)
			TCSetField(cAliasDC8,'DC8_LARGUR','N',aDC8_LARGUR[1],aDC8_LARGUR[2])
			TCSetField(cAliasDC8,'DC8_ALTURA','N',aDC8_ALTURA[1],aDC8_ALTURA[2])						
			TCSetField(cAliasDC8,'DC8_COMPRI','N',aDC8_COMPRI[1],aDC8_COMPRI[2])
			TCSetField(cAliasDC8,'DC8_CAPACI','N',aDC8_CAPACI[1],aDC8_CAPACI[2])
			If (lRet := (cAliasDC8)->(!Eof()))
				Self:cEstFis   := (cAliasDC8)->DC8_CODEST
				Self:cDesEst   := (cAliasDC8)->DC8_DESEST
				Self:nLargura  := (cAliasDC8)->DC8_LARGUR
				Self:nAltura   := (cAliasDC8)->DC8_ALTURA
				Self:nCompri   := (cAliasDC8)->DC8_COMPRI
				Self:nCapaci   := (cAliasDC8)->DC8_CAPACI
				Self:cStatus   := (cAliasDC8)->DC8_STATUS
				Self:cTipoEst  := (cAliasDC8)->DC8_TPESTR
				Self:cDesTipEs := IIf ((nSeek := Ascan(aBoxDC8, { |x| x[ 2 ] == Self:cTipoEst})) > 0,AllTrim(aBoxDC8[nSeek,3]),"")
				Self:nRecno   := (cAliasDC8)->RECNODC8
				// Controle dados anteriores
				Self:cEstFisAnt := Self:cEstFis
			EndIf
			(cAliasDC8)->(dbCloseArea())
		EndIf
	EndIf
	RestArea(aAreaDC8)
	RestArea(aAreaAnt)
Return lRet
//-----------------------------------
// Setters
//-----------------------------------
METHOD SetEstFis(cEstFis) CLASS WMSDTCEstruturaFisica
	Self:cEstFis := PadR(cEstFis, TamSx3("DC8_CODEST")[1])
Return

METHOD SetDesEst(cDesEst) CLASS WMSDTCEstruturaFisica
	Self:cDesEst := PadR(cDesEst, TamSx3("DC8_DESEST")[1])
Return

METHOD SetLargura(nLargura) CLASS WMSDTCEstruturaFisica
	Self:nLargura := nLargura
Return

METHOD SetAltura(nAltura) CLASS WMSDTCEstruturaFisica
	Self:nAltura := nAltura
Return

METHOD SetComprim(nCompri) CLASS WMSDTCEstruturaFisica
	Self:nCompri := nCompri
Return

METHOD SetCapacid(nCapaci) CLASS WMSDTCEstruturaFisica
	Self:nCapaci := nCapaci
Return

METHOD SetStatus(cStatus) CLASS WMSDTCEstruturaFisica
	Self:cStatus := PadR(cStatus, TamSx3("DC8_STATUS")[1])
Return

METHOD SetTipoEst(cTipoEst) CLASS WMSDTCEstruturaFisica
	Self:cTipoEst := PadR(cTipoEst, TamSx3("DC8_TPESTR")[1])
Return
//-----------------------------------
// Getters
//-----------------------------------
METHOD GetEstFis() CLASS WMSDTCEstruturaFisica
Return Self:cEstFis

METHOD GetDesEst() CLASS WMSDTCEstruturaFisica
Return Self:cDesEst

METHOD GetLargura() CLASS WMSDTCEstruturaFisica
Return Self:nLargura

METHOD GetAltura()  CLASS WMSDTCEstruturaFisica
Return Self:nAltura

METHOD GetComprim() CLASS WMSDTCEstruturaFisica
Return Self:nCompri

METHOD GetCapacid() CLASS WMSDTCEstruturaFisica
Return Self:nCapaci

METHOD GetStatus() CLASS WMSDTCEstruturaFisica
Return Self:cStatus

METHOD GetTipoEst() CLASS WMSDTCEstruturaFisica
Return Self:cTipoEst

METHOD GetDesTpEs() CLASS WMSDTCEstruturaFisica
Return Self:cDesTipEs

METHOD GetErro() CLASS WMSDTCEstruturaFisica
Return Self:cErro