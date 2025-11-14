#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SmCshopImp.ch"

Function SmCshopExp()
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
aLegenda := SmSZXLegen()
aRotina  := MenuDef()


oBrowse:SetAlias("SZX")
oBrowse:SetaRotina(aRotina)
oBrowse:SetDescription("Log de exportação")

AEval(aLegenda, {|aL| oBrowse:AddLegend(aL[1], aL[2], aL[3])})

oBrowse:Activate()

Return

Function SmSZXLegen()
Local aRet := {}

aAdd(aRet, {"ZX_STATUS == '1'", "BLACK", GetCmbDsc(, "ZX_STATUS", "1")})
aAdd(aRet, {"ZX_STATUS == '2'", "GREEN", GetCmbDsc(, "ZX_STATUS", "2")})
aAdd(aRet, {"ZX_STATUS == '3'", "GRAY", GetCmbDsc(, "ZX_STATUS", "3")})
aAdd(aRet, {"ZX_STATUS == '9'", "RED", GetCmbDsc(, "ZX_STATUS", "9")})

Return aRet

Static Function MenuDef()
Local aRet       := {}
ADD OPTION aRet TITLE STR0002 	ACTION 'VIEWDEF.SmCshopExp'	OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0003 	ACTION 'SmCRegSZX()'	OPERATION 4  ACCESS 0 //"Corrigir"
ADD OPTION aRet TITLE STR0006 	ACTION 'SmPostEnv(.F., .T.)'	OPERATION 4  ACCESS 0 //"Corrigir todos"
ADD OPTION aRet TITLE STR0007 	ACTION 'SmMarcSZX()'	OPERATION 4  ACCESS 0 //"Marcar como corrigido"
ADD OPTION aRet TITLE STR0004 	ACTION 'SmCancSZX'	OPERATION 4  ACCESS 0 //"Cancelar"
ADD OPTION aRet TITLE STR0005	ACTION 'SmPostEnv(,,.T.)' operation 3 ACCESS 0 //Processar pendentes

Return aRet

Function SmMarcSZX()
If SZX->ZX_STATUS == "9"
	ChangeStatus("2")
EndIf
Return

Function SmCancSZX()
Local cStatus := Posicione('SZX', 2, SZX->ZX_CODIGO, 'ZX_STATUS')
If SZX->ZX_STATUS $ "2|3"
	HELP(2,"CANC", "Não é permitido cancelar este registro!", "Apenas registros pendentes ou com erro podem ser cancelados")
	
ElseIf MsgYesNo("Este procedimento fará com que este registro seja perdido!" ;
				+" Aconselhamos que primeiro tente corrigí-lo. Mesmo assim, deseja prosseguir?")
	ChangeStatus("3")
EndIf
Return

Function SmCRegSZX()
If SZX->ZX_STATUS == "9"
	SoftLock("SZX")
	SZX->ZX_STATUS := "3"
	SZX->(MsUnlock())
	
	SmLogCSExp(SZX->ZX_TABELA, SZX->ZX_CHAVE, SZX->ZX_LAYOUT)
EndIf
//Processar exportação
Return

Static Function ChangeStatus(cStatus)
Default cStatus := "3"

RecLock("SZX", .F.)
SZX->ZX_STATUS := cStatus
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

 
Local oStr1:= FWFormStruct(1,'SZX')

oModel := MPFormModel():New('SmCshopExp')
oModel:addFields('SZXMASTER',,oStr1)

oModel:SetDescription('Log de exportação')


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
Local oStr1:= FWFormStruct(2,'SZX')

oView := FWFormView():New()

oView:SetModel(oModel)
oView:AddField('SZXMASTER' , oStr1 )

oView:CreateHorizontalBox( 'BOXMASTER', 50)

oView:SetOwnerView('SZXMASTER', 'BOXMASTER')


Return oView