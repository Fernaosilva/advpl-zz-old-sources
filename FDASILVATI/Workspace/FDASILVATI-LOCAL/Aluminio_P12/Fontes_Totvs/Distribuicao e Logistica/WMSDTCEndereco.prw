#Include "Totvs.ch"   
#Include "WMSDTCEndereco.ch"
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0019
Função para permitir que a classe seja visualizada
no inspetor de objetos 
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0019()
Return Nil
//-----------------------------------
/*/{Protheus.doc} WMSDTCEndereco
Classe endereço
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//-----------------------------------
CLASS WMSDTCEndereco FROM LongClassName
	// Data
	DATA cArmazem
	DATA cEndereco
	DATA cEstFis
	DATA cPrior
	DATA cCodZona
	DATA cStatus
	DATA cCodCfg
	DATA cExcecao
	DATA cProduto
	DATA nValNv1
	DATA nValNv2
	DATA nValNv3
	DATA nValNv4
	DATA nValNv5
	DATA nValNv6	
	DATA aExceptEnd AS Array
	DATA nRecno
	DATA cErro
	// Controle dados anteriores
	DATA cArmazAnt //Performance
	DATA cEnderAnt //Performance
	// Method
	METHOD New() CONSTRUCTOR
	METHOD ClearData()
	METHOD LoadData(nIndex,lForca)
	METHOD SetArmazem(cArmazem)
	METHOD SetEnder(cEndereco)
	METHOD SetProduto(cProduto)
	METHOD SetEstFis(cEstFis)
	METHOD SetPrior(cPrior)
	METHOD SetCodZona(cCodZona)
	METHOD SetStatus(cStatus)
	METHOD SetCodCfg(cCodCfg)
	METHOD SetExcecao(cExcecao)
	METHOD GetArmazem()
	METHOD GetEnder()
	METHOD GetProduto()
	METHOD GetEstFis()
	METHOD GetPrior()
	METHOD GetCodZona()
	METHOD GetStatus()
	METHOD GetCodCfg()
	METHOD GetValNv1()
	METHOD GetValNv2()
	METHOD GetValNv3()
	METHOD GetValNv4()
	METHOD GetValNv5()
	METHOD GetValNv6()
	METHOD GetExcecao()
	METHOD GetArrExce()
	METHOD GetErro()
	METHOD ExceptEnd()
	METHOD Destroy()
ENDCLASS
//-----------------------------------
/*/{Protheus.doc} New
Método construtor
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//-----------------------------------
METHOD New() CLASS WMSDTCEndereco
	Self:ClearData()
Return
//-----------------------------------
/*/{Protheus.doc} ClearData
Atualiza o endereço
@author felipe.m
@since 23/01/2015
@version 1.0
/*/
//-----------------------------------
METHOD ClearData() CLASS WMSDTCEndereco
	Self:cArmazem   := PadR("", TamSx3("BE_LOCAL")[1])
	Self:cEndereco  := PadR("", TamSx3("BE_LOCALIZ")[1])
	Self:cArmazAnt  := PadR("", TamSx3("BE_LOCAL")[1])
	Self:cEnderAnt  := PadR("", TamSx3("BE_LOCALIZ")[1])
	Self:cEstFis    := PadR("", TamSx3("BE_ESTFIS")[1])
	Self:cPrior     := PadR("", TamSx3("BE_PRIOR")[1])
	Self:cCodZona   := PadR("", TamSx3("BE_CODZON")[1])
	Self:cStatus    := PadR("", TamSx3("BE_STATUS")[1])
	Self:cCodCfg    := PadR("", TamSx3("BE_CODCFG")[1])
	Self:cExcecao   := PadR("", TamSx3("BE_EXCECAO")[1])
	Self:cProduto   := PadR("", TamSx3("BE_CODPRO")[1])
	Self:nValNv1   := 0
	Self:nValNv2   := 0
	Self:nValNv3   := 0
	Self:nValNv4   := 0
	Self:nValNv5   := 0
	Self:nValNv6	:= 0	
	Self:aExceptEnd := {}
	Self:cErro      := ""
	Self:nRecno     := 0
Return Nil

METHOD Destroy() CLASS WMSDTCEndereco
	FreeObj(Self)
Return Nil
//-----------------------------------
/*/{Protheus.doc} LoadData
Carregamento dos daods SBE
@author felipe.m
@since 23/12/2014
@version 1.0
@param nIndex, numérico, (Descrição do parâmetro)
@param lForca, Logico, (Indica se força a atualização das informações)
/*/
//-----------------------------------
METHOD LoadData(nIndex,lForca) CLASS WMSDTCEndereco
Local aAreaAnt := GetArea()
Local lRet     := .T.
Local aAreaSBE := SBE->(GetArea())
Local cQuery   := ""
Local cAliasSBE:= ""
Local lCarrega := .T.
Default nIndex := 1
Default lForca := .F.
	Do Case
		Case nIndex == 1 // BE_FILIAL+BE_LOCAL+BE_LOCALIZ
			If Empty(Self:cArmazem) .OR. Empty(Self:cEndereco)
				lRet := .F.
			Else
				//Se não mudou a chave não recarrega nada - Performance
				If !lForca .And. Self:cArmazem == Self:cArmazAnt .And. Self:cEndereco == Self:cEnderAnt 
					lCarrega := .F.
				EndIf
			EndIf
		Otherwise
			lRet := .F.
	EndCase
	If !lRet
		Self:cErro := STR0001 // Dados para busca não foram informados!
	ElseIf lCarrega
		cQuery := "SELECT SBE.BE_LOCAL,"
		cQuery +=       " SBE.BE_LOCALIZ,"
		cQuery +=       " SBE.BE_ESTFIS,"
		cQuery +=       " SBE.BE_PRIOR,"
		cQuery +=       " SBE.BE_CODZON,"
		cQuery +=       " SBE.BE_STATUS,"
		cQuery +=       " SBE.BE_CODCFG," 
		cQuery +=       " SBE.BE_EXCECAO,"
		cQuery +=       " SBE.BE_CODPRO,"
		cQuery +=       " SBE.BE_VALNV1,"
		cQuery +=       " SBE.BE_VALNV2,"
		cQuery +=       " SBE.BE_VALNV3,"
		cQuery +=       " SBE.BE_VALNV4,"
		cQuery +=       " SBE.BE_VALNV5,"
		cQuery +=       " SBE.BE_VALNV6,"
		cQuery +=       " SBE.R_E_C_N_O_ RECNOSBE"
		cQuery +=  " FROM "+RetSqlName('SBE')+" SBE"
		cQuery += " WHERE SBE.BE_FILIAL = '"+xFilial('SBE')+"'"
		Do Case
			Case nIndex == 1 // BE_FILIAL+BE_LOCAL+BE_LOCALIZ
				cQuery += " AND SBE.BE_LOCAL = '" + Self:cArmazem + "'"
				cQuery += " AND SBE.BE_LOCALIZ = '" + Self:cEndereco + "'"
		EndCase
		cQuery +=   " AND SBE.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasSBE:= GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSBE,.F.,.T.)
		If (lRet := (cAliasSBE)->(!Eof()))
			Self:cArmazem  := (cAliasSBE)->BE_LOCAL
			Self:cEndereco := (cAliasSBE)->BE_LOCALIZ
			Self:cEstFis   := (cAliasSBE)->BE_ESTFIS
			Self:cPrior    := (cAliasSBE)->BE_PRIOR
			Self:cCodZona  := (cAliasSBE)->BE_CODZON
			Self:cStatus   := (cAliasSBE)->BE_STATUS
			Self:cCodCfg   := (cAliasSBE)->BE_CODCFG
			Self:cExcecao  := (cAliasSBE)->BE_EXCECAO
			Self:cProduto  := (cAliasSBE)->BE_CODPRO
			Self:nValNv1   := (cAliasSBE)->BE_VALNV1
			Self:nValNv2   := (cAliasSBE)->BE_VALNV2
			Self:nValNv3   := (cAliasSBE)->BE_VALNV3
			Self:nValNv4   := (cAliasSBE)->BE_VALNV4
			Self:nValNv5   := (cAliasSBE)->BE_VALNV5
			Self:nValNv6   := (cAliasSBE)->BE_VALNV6
			Self:nRecno    := (cAliasSBE)->RECNOSBE
			// Controle dados anteriores
			Self:cArmazAnt := Self:cArmazem
			Self:cEnderAnt := Self:cEndereco	
			// Valida Estrutura e Zona de armazenagem
			If Empty(Self:cEstFis) .OR. Empty(Self:cCodZona)
				Self:cErro := STR0002 // Endereço não destinado para produtos com controle WMS!
				lRet := .F. 				
			EndIf
		Else
			Self:cErro := WmsFmtMsg(STR0003,{{"[VAR01]",AllTrim(Self:cArmazem)},{"[VAR02]",AllTrim(Self:cEndereco)}}) // Armazém [VAR01] e endereço [VAR02] não cadastrados! 
		EndIf
		(cAliasSBE)->(dbCloseArea())
	EndIf
	RestArea(aAreaSBE)
	RestArea(aAreaAnt)
Return lRet

//-----------------------------------
// Setters
//-----------------------------------
METHOD SetArmazem(cArmazem) CLASS WMSDTCEndereco
	Self:cArmazem := PadR(cArmazem, TamSx3("BE_LOCAL")[1])
Return

METHOD SetEnder(cEndereco) CLASS WMSDTCEndereco
	Self:cEndereco := PadR(cEndereco, TamSx3("BE_LOCALIZ")[1])
Return

METHOD SetEstFis(cEstFis) CLASS WMSDTCEndereco
	Self:cEstFis := PadR(cEstFis, TamSx3("BE_ESTFIS")[1])
Return

METHOD SetPrior(cPrior) CLASS WMSDTCEndereco
	Self:cPrior := PadR(cPrior, TamSx3("BE_PRIOR")[1])
Return

METHOD SetCodZona(cCodZona) CLASS WMSDTCEndereco
	Self:cCodZona := PadR(cCodZona, TamSx3("BE_CODZON")[1])
Return

METHOD SetStatus(cStatus) CLASS WMSDTCEndereco
	Self:cStatus := PadR(cStatus, TamSx3("BE_STATUS")[1])
Return

METHOD SetCodCfg(cCodCfg) CLASS WMSDTCEndereco
	Self:cCodCfg := PadR(cCodCfg, TamSx3("BE_CODCFG")[1])
Return

METHOD SetExcecao(cExcecao) CLASS WMSDTCEndereco
	Self:cExcecao := PadR(cExcecao, TamSx3("BE_EXCECAO")[1])
Return

METHOD SetProduto(cProduto) CLASS WMSDTCEndereco
	Self:cProduto := PadR(cProduto, TamSx3("BE_CODPRO")[1])
Return
//-----------------------------------
// Getters
//-----------------------------------
METHOD GetArmazem() CLASS WMSDTCEndereco
Return Self:cArmazem

METHOD GetEnder() CLASS WMSDTCEndereco
Return Self:cEndereco

METHOD GetEstFis() CLASS WMSDTCEndereco
Return Self:cEstFis

METHOD GetPrior() CLASS WMSDTCEndereco
Return Self:cPrior

METHOD GetCodZona() CLASS WMSDTCEndereco
Return Self:cCodZona

METHOD GetStatus() CLASS WMSDTCEndereco
Return Self:cStatus

METHOD GetCodCfg() CLASS WMSDTCEndereco
Return Self:cCodCfg

METHOD GetValNv1() CLASS WMSDTCEndereco
Return Self:nValNv1

METHOD GetValNv2() CLASS WMSDTCEndereco
Return Self:nValNv2

METHOD GetValNv3() CLASS WMSDTCEndereco
Return Self:nValNv3

METHOD GetValNv4() CLASS WMSDTCEndereco
Return Self:nValNv4

METHOD GetValNv5() CLASS WMSDTCEndereco
Return Self:nValNv5

METHOD GetValNv6() CLASS WMSDTCEndereco
Return Self:nValNv6

METHOD GetExcecao() CLASS WMSDTCEndereco
Return Self:cExcecao

METHOD GetProduto() CLASS WMSDTCEndereco
Return Self:cProduto

METHOD GetArrExce() CLASS WMSDTCEndereco
Return Self:aExceptEnd

METHOD GetErro() CLASS WMSDTCEndereco
Return Self:cErro

//-----------------------------------
/*/{Protheus.doc} ExceptEnd
Carrega o array de exeção a atividades
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//-----------------------------------
METHOD ExceptEnd() CLASS WMSDTCEndereco
Local aAreaSBE  := SBE->(GetArea())
Local lRet      := .T.
Local cQuery    := ''
Local cAliasDCL := GetNextAlias()
	Self:aExceptEnd := {}
	If Empty(Self:cArmazem) .OR. Empty(Self:cEstFis) .OR. Empty(Self:cEndereco)
		lRet := .F. 
		Self:cErro := STR0001 // Dados para busca não foram informados!
	EndIf
	If lRet
		cQuery := " SELECT DCL_ATIVID "
		cQuery += " FROM "+RetSqlName("SBE")+" SBE, "+RetSqlName("DCL")+" DCL "
		cQuery += " WHERE BE_FILIAL      = '"+xFilial("SBE")+"'"
		cQuery +=   " AND BE_LOCAL       = '"+Self:cArmazem+"'"
		cQuery +=   " AND BE_ESTFIS      = '"+Self:cEstFis+"'"
		cQuery +=   " AND BE_LOCALIZ     = '"+Self:cEndereco+"'"
		cQuery +=   " AND SBE.D_E_L_E_T_ = ' '"
		cQuery +=   " AND DCL_FILIAL     = '"+xFilial("DCL")+"'"
		cQuery +=   " AND DCL.DCL_CODIGO = SBE.BE_EXCECAO"
		cQuery +=   " AND DCL.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDCL,.F.,.T.)
		Do While (cAliasDCL)->(!Eof())
			aAdd(Self:aExceptEnd, (cAliasDCL)->DCL_ATIVID)
			(cAliasDCL)->( dbSkip())
		EndDo
		(cAliasDCL)->(dbCloseArea())
	EndIf
	RestArea(aAreaSBE)
Return lRet
