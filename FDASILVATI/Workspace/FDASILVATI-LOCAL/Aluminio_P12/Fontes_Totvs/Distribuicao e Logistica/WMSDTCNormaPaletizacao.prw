#Include "Totvs.ch"   
#Include "WMSDTCNormaPaletizacao.ch"
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0028
Função para permitir que a classe seja visualizada
no inspetor de objetos 
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0028()
Return Nil
//-------------------------------------------
/*/{Protheus.doc} WMSDTCNormaPaletizacao
Classe norma paletização
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//-------------------------------------------
CLASS WMSDTCNormaPaletizacao FROM LongClassName
	// Data
	DATA cCodNorma
	DATA cDesNorma
	DATA cUnitiz
	DATA cDesUnit
	DATA nLastro
	DATA nCamada
	DATA nRecno
	DATA cErro
	// Controle dados anteriores
	DATA cCodNorAnt
	// Method
	METHOD New() CONSTRUCTOR
	METHOD LoadData(nIndex)
	METHOD SetCodNor(CodNorma)
	METHOD SetDesNor(cDesNorma)
	METHOD SetUnitiz(cUnitiz)
	METHOD SetLastro(nLastro)
	METHOD SetCamada(nCamada)
	METHOD GetCodNor()
	METHOD GetDesNor()
	METHOD GetUnitiz()
	METHOD GetDesUnit()
	METHOD GetLastro()
	METHOD GetCamada()
	METHOD GetErro()
	METHOD Destroy()
ENDCLASS
//-------------------------------------------
/*/{Protheus.doc} New
Método construtor
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//-------------------------------------------
METHOD New() CLASS WMSDTCNormaPaletizacao
	Self:cCodNorma  := PadR("", TamSx3("DC2_CODNOR")[1])
	Self:cDesNorma  := PadR("", TamSx3("DC2_DESNOR")[1])
	Self:cUnitiz    := PadR("", TamSx3("DC2_CODUNI")[1])
	Self:nLastro    := 0
	Self:nCamada    := 0
	Self:nRecno     := 0
	Self:cCodNorAnt := PadR("", TamSx3("DC2_CODNOR")[1])
Return

METHOD Destroy() CLASS WMSDTCNormaPaletizacao
	FreeObj(Self)
Return Nil
//-------------------------------------------
/*/{Protheus.doc} LoadData
Cerregamento dos dados DC2
@author felipe.m
@since 23/12/2014
@version 1.0
@param nIndex, numérico, (Descrição do parâmetro)
/*/
//-------------------------------------------
METHOD LoadData(nIndex) CLASS WMSDTCNormaPaletizacao
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local cQuery     := ""
Local cAliasDC2  := ""
Local aDC2_LASTRO:= TamSx3("DC2_LASTRO") 
Local aDC2_CAMADA:= TamSx3("DC2_CAMADA")
Local aAreaDC2   := DC2->(GetArea())
Local lCarrega   := .T.
Default nIndex := 1
	Do Case
		Case nIndex == 1 // DC2_FILIAL+DC2_CODNOR
			If Empty(Self:cCodNorma)
				lRet := .F.
			Else
				If Self:cCodNorma == Self:cCodNorAnt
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
			cQuery := "SELECT DC2.DC2_CODNOR,"
			cQuery +=       " DC2.DC2_DESNOR,"
			cQuery +=       " DC2.DC2_CODUNI,"
			cQuery +=       " DC2.DC2_LASTRO,"
			cQuery +=       " DC2.DC2_CAMADA,"
			cQuery +=       " DC2.R_E_C_N_O_ RECNODC2"
			cQuery +=  " FROM "+RetSqlName('DC2')+" DC2"
			cQuery += " WHERE DC2.DC2_FILIAL = '"+xFilial('DC2')+"'"
			Do Case
				Case nIndex == 1 // DC2_FILIAL+DC2_CODNOR
					cQuery += " AND DC2.DC2_CODNOR = '" + Self:cCodNorma + "'"
			EndCase
			cQuery +=   " AND DC2.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasDC2  := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDC2,.F.,.T.)
			TCSetField(cAliasDC2,'DC2_LASTRO','N',aDC2_LASTRO[1],aDC2_LASTRO[2])
			TCSetField(cAliasDC2,'DC2_CAMADA','N',aDC2_CAMADA[1],aDC2_CAMADA[2])						
			lRet := (cAliasDC2)->(!Eof())		
			If lRet
				Self:cCodNorma  := (cAliasDC2)->DC2_CODNOR
				Self:cDesNorma  := (cAliasDC2)->DC2_DESNOR
				Self:cUnitiz    := (cAliasDC2)->DC2_CODUNI
				Self:nLastro    := (cAliasDC2)->DC2_LASTRO
				Self:nCamada    := (cAliasDC2)->DC2_CAMADA
				Self:nRecno     := (cAliasDC2)->RECNODC2
				// Controle dados anteriores
				Self:cCodNorAnt := Self:cCodNorma
			EndIf
			(cAliasDC2)->(dbCloseArea())
		EndIf
	EndIf
	RestArea(aAreaDC2)
	RestArea(aAreaAnt)
Return lRet
//-----------------------------------
// Setters
//-----------------------------------
METHOD SetCodNor(cCodNorma) CLASS WMSDTCNormaPaletizacao
	Self:cCodNorma := PadR(cCodNorma, TamSx3("DC2_CODNOR")[1])
Return

METHOD SetDesNor(cDesNorma) CLASS WMSDTCNormaPaletizacao
	Self:cDesNorma := PadR(cDesNorma, TamSx3("DC2_DESNOR")[1])
Return

METHOD SetUnitiz(cUnitiz) CLASS WMSDTCNormaPaletizacao
	Self:cUnitiz := PadR(cUnitiz, TamSx3("DC2_CODUNI")[1])
Return

METHOD SetLastro(nLastro) CLASS WMSDTCNormaPaletizacao
	Self:nLastro := nLastro
Return

METHOD SetCamada(nCamada) CLASS WMSDTCNormaPaletizacao
	Self:nCamada := nCamada
Return
//-----------------------------------
// Getters
//-----------------------------------

METHOD GetCodNor() CLASS WMSDTCNormaPaletizacao
Return Self:cCodNorma

METHOD GetDesNor() CLASS WMSDTCNormaPaletizacao
Return Self:cDesNorma

METHOD GetUnitiz() CLASS WMSDTCNormaPaletizacao
Return Self:cUnitiz

METHOD GetLastro() CLASS WMSDTCNormaPaletizacao
Return Self:nLastro

METHOD GetCamada() CLASS WMSDTCNormaPaletizacao
Return Self:nCamada

METHOD GetErro() CLASS WMSDTCNormaPaletizacao
Return Self:cErro
