#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SmCshopImp.ch"

Function SmCshopImp()
Local oLic    := SmGetLicense()
Local oBrowse
Local aLegenda
Local aRotina
Local cError

If !oLic:HasCiashop(@cError)
	MsgInfo(cError)
	Return
EndIf

oBrowse := FWMBrowse():New()
aLegenda := SmSZYLegen()
aRotina  := MenuDef()

oBrowse:SetAlias("SZY")
oBrowse:SetaRotina(aRotina)
oBrowse:SetDescription("Log de importação")

AEval(aLegenda, {|aL| oBrowse:AddLegend(aL[1], aL[2], aL[3])})

oBrowse:Activate()

Return

Function SmSZYLegen()
Local aRet := {}

aAdd(aRet, {"ZY_STATUS == '1'", "BLACK", GetCmbDsc(, "ZY_STATUS", "1")})
aAdd(aRet, {"ZY_STATUS == '2'", "GREEN", GetCmbDsc(, "ZY_STATUS", "2")})
aAdd(aRet, {"ZY_STATUS == '3'", "GRAY", GetCmbDsc(, "ZY_STATUS", "3")})
aAdd(aRet, {"ZY_STATUS == '9'", "RED", GetCmbDsc(, "ZY_STATUS", "9")})
aAdd(aRet, {"ZY_STATUS == '4'", "WHITE", GetCmbDsc(, "ZY_STATUS", "4")})
aAdd(aRet, {"ZY_STATUS == '5'", "BLUE", GetCmbDsc(, "ZY_STATUS", "5")})
aAdd(aRet, {"ZY_STATUS == '6'", "ORANGE", GetCmbDsc(, "ZY_STATUS", "6")})
aAdd(aRet, {"ZY_STATUS == '7'", "VIOLET", GetCmbDsc(, "ZY_STATUS", "7")})

Return aRet

Static Function MenuDef()
Local aRet       := {}
ADD OPTION aRet TITLE STR0002 	ACTION 'VIEWDEF.SmCshopImp'	OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0003 	ACTION 'SmCorReg()'	OPERATION 4  ACCESS 0 //"Corrigir"
ADD OPTION aRet TITLE STR0006 	ACTION 'SmImpGrv(.T.)'	OPERATION 4  ACCESS 0 //"Corrigir todos"
ADD OPTION aRet TITLE STR0007 	ACTION 'SmMarcCorr()'	OPERATION 4  ACCESS 0 //"Marcar como corrigido"
ADD OPTION aRet TITLE STR0004 	ACTION 'SmCancSZY'	OPERATION 4  ACCESS 0 //"Cancelar"
ADD OPTION aRet TITLE STR0005	ACTION 'SmImpGrv()' operation 3 ACCESS 0 //Executar importações pendentes

Return aRet

Function SmMarcCorr()
If SZY->ZY_STATUS == "1"
	ChangeStatus("2")
Else
	ChangeStatus("5")
EndIf
Return

Function SmImpGrv(lReproc, oLogger)
Default lReproc := .F.

Return SmImpPostGrv(,oLogger, lReproc, .T.)

Function SmCancSZY()
Local cStatus := Posicione('SZY', 2, SZY->ZY_CODIGO, 'ZY_STATUS')

If SZY->ZY_STATUS $ "2|3"
	HELP(2,"CANC", "Não é permitido cancelar este registro!", "Apenas registros pendentes ou com erro podem ser cancelados")
	
ElseIf MsgYesNo("Este procedimento fará com que este registro seja perdido!" ;
				+" Aconselhamos que primeiro tente corrigí-lo. Mesmo assim, deseja prosseguir?")
	ChangeStatus("3")
EndIf
Return

Function SmCorReg()
If SZY->ZY_STATUS $ "6|9"
	SoftLock("SZY")
	If SZY->ZY_STATUS == "9"
		SZY->ZY_STATUS := "3"
	Else
		SZY->ZY_STATUS := "7"
	EndIf
	SZY->(MsUnlock())
	
	SmLogCSImp(SZY->ZY_CLASSE, SZY->ZY_ID, SZY->ZY_LAYOUT, SZY->ZY_CONTENT)
EndIf
//Rotina de importação

Return

Static Function ChangeStatus(cStatus)
Default cStatus := "3"

RecLock("SZY", .F.)
SZY->ZY_STATUS := cStatus
MsUnLock()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@author thiago.santos

@since 03/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel

 
Local oStr1:= FWFormStruct(1,'SZY')

oModel := MPFormModel():New('SmCshopImp')
oModel:addFields('SZYMASTER',,oStr1)

oModel:SetDescription('Log de importação')


Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@author thiago.santos

@since 03/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ViewDef()
Local oView
Local oModel := ModelDef() 
Local oStr1:= FWFormStruct(2,'SZY')

oView := FWFormView():New()

oView:SetModel(oModel)
oView:AddField('SZYMASTER' , oStr1 )

oView:CreateHorizontalBox( 'BOXMASTER', 50)

oView:SetOwnerView('SZYMASTER', 'BOXMASTER')


Return oView