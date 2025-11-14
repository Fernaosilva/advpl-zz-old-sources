#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SmUMov060E.ch"

Function SmUMov060I()
Local oLicence := SmGetLicense()

If oLicence:GetMaxMobi() == 0
	Alert("Não há integração com mobilidade para esta instalação, ou a filial acessada não é a correta")
Else
	Tela()
Endif

Return

Static Function Tela()
Local oBrowse := FWMBrowse():New()
Local aLegenda := SmSZJLegen()
Local aRotina  := MenuDef()

oBrowse:SetAlias("SZK")
oBrowse:SetaRotina(aRotina)
oBrowse:SetDescription("Log de importação")

AEval(aLegenda, {|aL| oBrowse:AddLegend(aL[1], aL[2], aL[3])})

oBrowse:Activate()

Return

Function SmSZJLegen()
Local aRet := {}

aAdd(aRet, {"ZK_STATUS == '1'", "RED", GetCmbDsc(, "ZK_STATUS", "1")})
aAdd(aRet, {"ZK_STATUS == '2'", "GREEN", GetCmbDsc(, "ZK_STATUS", "2")})
aAdd(aRet, {"ZK_STATUS == '3'", "BLACK", GetCmbDsc(, "ZK_STATUS", "3")})
aAdd(aRet, {"ZK_STATUS == '4'", "GRAY", GetCmbDsc(, "ZK_STATUS", "4")})

Return aRet

Static Function MenuDef()
Local aRet       := {}
ADD OPTION aRet TITLE STR0002 	ACTION 'VIEWDEF.SMUMOV060I'	OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0003 	ACTION 'SmCorrSZJ'	OPERATION 4  ACCESS 0 //"Corrigir"
ADD OPTION aRet TITLE STR0004 	ACTION 'SmCancSZJ'	OPERATION 4  ACCESS 0 //"Cancelar"
ADD OPTION aRet TITLE STR0005	ACTION 'Sm040Integra()' operation 3 ACCESS 0

Return aRet

Function SmCorrSZJ()
Local cStatus := Posicione('SZJ', 4, SZK->ZK_CODIGO, 'ZJ_STATUS')
Local oActions

If SZK->ZK_STATUS != "1"
	HELP(2, "CANC", "Não é permitido corrigir este registros!", "Apenas registro pendentes podem ser corrigidos")
ElseIf cStatus != '9'
	ChangeStatus()
	SZK->(dbGoTop())
	MsgInter(cStatus)
Else
	oActions   := SmActions():New() 
//Abaixo insira em aActions ações sugeridas, de acordo com o contexto
	oActions:addAction("Apenas marcar como corrigido", {|| .T. })
	
//Abaixo executa as ações
	If oActions:Execute(SZK->ZK_MENSAG)
		ChangeStatus("1")
		SZK->(dbGoTop())
	EndIf
EndIf

Return

Function SmCancSZJ()
Local cStatus := Posicione('SZJ', 4, SZK->ZK_CODIGO, 'ZJ_STATUS')

If SZK->ZK_STATUS != "1"
	HELP(2,"CANC", "Não é permitido cancelar este registros!", "Apenas registros pendentes podem ser cancelados")
ElseIf cStatus != '9'
	ChangeStatus()
	MsgInter(cStatus)
ElseIf MsgYesNo("Este procedimento fará com que este registro seja perdido, ele pode ser uma venda válida!" ;
				+" Aconselhamos que primeiro tente corrigí-lo. Mesmo assim, deseja prosseguir?")
	ChangeStatus("3")
EndIf


Static Function MsgInter(cStatus)

If !Empty(cStatus)
	HELP(2, "CANC", "Não há uma ação possível para este registro!", "A importação referente a este registro já teve uma ação. Ela está com o status "+GetCmbDsc(, "ZJ_STATUS", cStatus)+"!")
Else
	HELP(2, "CANC", "Não há uma ação possível para este registro!", "Isto pode ocorrer porque a importação em questão já pôde ser executada ou um outro registro de log já foi associado a ela!")
EndIf

Return

Static Function ChangeStatus(cStatus, cStatus2)
Local cStatus2 := IIF(Empty(cStatus), "3", IIF(cStatus == "3", "4", "2"))

RecLock("SZK", .F.)
SZK->ZK_DSOLUC := DATE()
SZK->ZK_HSOLUC := TIME()
SZK->ZK_USOLUC := cUsuario()
SZK->ZK_STATUS := cStatus2
MsUnLock()

If !Empty(cStatus)
	RecLock("SZJ", .F.)
	SZJ->ZJ_STATUS := cStatus
	MsUnlock()
EndIf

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

 
Local oStr1:= FWFormStruct(1,'SZK')
Local oStr2:= FWFormStruct(1,'SZJ')

oModel := MPFormModel():New('SMUMOV060I')
oModel:addFields('SZKMASTER',,oStr1)
oModel:addFields('SZJDETAIL','SZKMASTER',oStr2)

oModel:SetRelation('SZJDETAIL', { { 'ZJ_FILIAL', 'ZK_FILIAL' }, { 'ZJ_LOGERRO', 'ZK_CODIGO' } }, SZJ->(IndexKey(4)) )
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
Local oStr1:= FWFormStruct(2,'SZK')
Local oStr2:= FWFormStruct(2,'SZJ')

oView := FWFormView():New()

oView:SetModel(oModel)
oView:AddField('SZKMASTER' , oStr1 )
oView:AddField('SZJDETAIL' , oStr2)

oView:CreateHorizontalBox( 'BOXMASTER', 50)
oView:CreateHorizontalBox( 'BOXDETAIL', 50)

oView:SetOwnerView('SZKMASTER', 'BOXMASTER')
oView:SetOwnerView('SZJDETAIL', 'BOXDETAIL')

oView:EnableTitleView('SZJDETAIL' , 'Intermediária' ) 

Return oView