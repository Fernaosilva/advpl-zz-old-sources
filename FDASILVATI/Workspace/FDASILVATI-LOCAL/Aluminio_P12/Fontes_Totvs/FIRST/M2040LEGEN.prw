#Include 'Protheus.ch'
#Include 'SM2M040.ch'
#Include 'ISAMQry.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} M2040LEGEN

Cria a Legenda da Rotina

@author Edson Maricate
@since 20/02/2002
@version' 1.0
/*/
//-------------------------------------------------------------------
Function M2040LEGEN(cAlias, nReg, nOpc, nTipo)

Local aLegRet := {}

AADD(aLegRet, {"SF1->F1_STATUS $ '2'"	, "BR_PRETO"	, STR0132}) //"Nf Cancelada"
AADD(aLegRet, {"SF1->F1_TIPO == '1'"	, "BR_VERDE"	, STR0079}) //"Nf Normal"
AADD(aLegRet, {"SF1->F1_TIPO == '2'"	, "BR_VERMELHO"   	, STR0051}) //"Nf Devolucao"
AADD(aLegRet, {"SF1->F1_TIPO == '3'"	, "BR_AZUL"   	, STR0052}) //"Nf Complemento de Preço"
AADD(aLegRet, {"SF1->F1_TIPO == '6'"	, "BR_MARROM"  	, STR0112}) //"Nf Complemento de ICMS"
AADD(aLegRet, {"SF1->F1_TIPO == '7'"	, "BR_AMARELO" 	, STR0113}) //"Nf Complemento de IPI"
AADD(aLegRet, {"SF1->F1_TIPO == '4'"	, "BR_LARANJA" 	, STR0133}) //"Nf Beneficiamento"

aLegRet := SmSubTitle(aLegRet, aLegRet, nTipo)

Return aLegRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M040PERG

Criação das Perguntas da rotina

@author Allan Constantino Bonfim
@since 04/11/2015
@version 1.0
/*/
//------------------------------------------------------------------- 
FUNCTION M040PERG(cPerg, nOpcRest, aPerg)

Local lRet		:= .T.
Local oDados 	:= SmRestContent()
Local cResp		:= ""
Local aValParam	:= {}
Local cMensagem
Local nA

Default cPerg	:= "M2M040"
Default nOpcRest:= 1
Default aPerg	:= {}

//FDelSX1(cPerg)

AADD(aPerg, {cPerg, "01", "Visualiza LP ?"			, "Visualiza LP ?"			, "Visualiza LP ?"			, "MV_CH1", "N", 1, 0, 1, "C", "M040VLPERG('MV_PAR01')"	, "MV_PAR01", "Não", "No", "No", "", "", "Sim", "Sim", "Yes", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
AADD(aPerg, {cPerg, "02", "LP Default ?"			, "LP Default ?"			, "LP Default ?"			, "MV_CH2", "C", 3, 0, 0, "G", "M040VLPERG('MV_PAR02')"	, "MV_PAR02", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "VA1"})
AADD(aPerg, {cPerg, "03", "Rec. Custo. Rep. Auto ?"	, "Rec. Custo. Rep. Auto ?"	, "Rec. Custo. Rep. Auto ?"	, "MV_CH3", "N", 1, 0, 1, "C", "M040VLPERG('MV_PAR03')"	, "MV_PAR03", "Não", "No", "No", "", "", "Sim", "Sim", "Yes", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
AADD(aPerg, {cPerg, "04", "Duplicata de Crédito ?"	, "Duplicata de Crédito ?"	, "Duplicata de Crédito ?"	, "MV_CH4", "C", 1, 0, 2, "C", "M040VLPERG('MV_PAR04')"	, "MV_PAR04", "Sim", "Sim", "Yes", "", "", "Não", "No", "No", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})

CreateSX1(aPerg)
Pergunte(cPerg, .F.)

If !Empty(oDados)
	If nOpcRest == 1 //GET
	
		cResp := '{'			
		cResp += ' "viewstandardrelease":' + SmTrimJson(MV_PAR01)
		cResp += ',"standardreleasedefault":' + SmTrimJson(MV_PAR02)
		cResp += ',"recalculationcostauto":' + SmTrimJson(MV_PAR03)
		cResp += ',"creditduplicate":' + SmTrimJson(MV_PAR04)
		cResp += '}'
		
		SmRestResponse(cResp)	
	
	ElseIf nOpcRest == 2 //PUT
		
		AADD(aValParam, oDados[#"viewstandardrelease"])
		AADD(aValParam, oDados[#"standardreleasedefault"])
		AADD(aValParam, oDados[#"recalculationcostauto"])
		AADD(aValParam, oDados[#"creditduplicate"])
				
		lRet := WritePergunte(cPerg, aValParam, @cMensagem, @nA)

		If !lRet
			Help(2, "Parametros", cMensagem+" "+STR(nA), "")
		EndIf
	
	EndIf
Endif


Return lRet