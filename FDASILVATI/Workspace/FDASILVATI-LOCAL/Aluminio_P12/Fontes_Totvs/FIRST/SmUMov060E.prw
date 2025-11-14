#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SmUMov060E.ch"

Function SmUMov060E()
Local oLicence := SmGetLicense()

If oLicence:GetMaxMobi() == 0
	Alert("Não há integração com mobilidade para esta instalação, ou a filial acessada não é a correta")
Else
	Tela()
Endif

Return

Static Function Tela()
Local oBrowse := FWMBrowse():New()
Local aLegenda := SmSZHLegen()
Local aRotina  := MenuDef()

oBrowse:SetAlias("SZI")
oBrowse:SetaRotina(aRotina)
oBrowse:SetDescription("Log de exportação")

AEval(aLegenda, {|aL| oBrowse:AddLegend(aL[1], aL[2], aL[3])})

oBrowse:Activate()

Return

Function SmSZHLegen()
Local aRet := {}

aAdd(aRet, {"ZI_STATUS == '1'", "RED", GetCmbDsc(, "ZI_STATUS", "1")})
aAdd(aRet, {"ZI_STATUS == '2'", "GREEN", GetCmbDsc(, "ZI_STATUS", "2")})
aAdd(aRet, {"ZI_STATUS == '3'", "BLACK", GetCmbDsc(, "ZI_STATUS", "3")})
aAdd(aRet, {"ZI_STATUS == '4'", "GRAY", GetCmbDsc(, "ZI_STATUS", "4")})

Return aRet

Static Function MenuDef()
Local aRet       := {}
ADD OPTION aRet TITLE STR0002 	ACTION 'VIEWDEF.SMUMOV060E'	OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0003 	ACTION 'SmCorrSZH'	OPERATION 4  ACCESS 0 //"Corrigir"
ADD OPTION aRet TITLE STR0004 	ACTION 'SmCancSZH'	OPERATION 4  ACCESS 0 //"Cancelar"
ADD OPTION aRet TITLE STR0005	ACTION 'Sm010Integra(, {}) ' operation 3 ACCESS 0

Return aRet

Function SmCorrSZH()
Local cStatus := Posicione('SZH', 4, SZI->ZI_CODIGO, 'ZH_STATUS')
Local oActions

If SZI->ZI_STATUS != "1"
	HELP(2,"CANC", "Não é permitido corrigir este registros!", "Apenas registro com erro podem ser corrigidos")
ElseIf cStatus != '9'
	ChangeStatus()
	SZI->(dbGoTop())
	MsgInter(cStatus)
Else
	oActions   := SmActions():New()
//Abaixo insira em aActions ações sugeridas, de acordo com o contexto
	oActions:addAction("Apenas marcar como corrigido", {|| lRet := .T. })
	
//Abaixo executa as ações
	If oActions:Execute(SZI->ZI_MENSAG)
		ChangeStatus("1")
		SZI->(dbGoTop())
	EndIf
EndIf

Return

Function SmCancSZH()
Local cStatus := Posicione('SZH', 4, SZK->ZK_CODIGO, 'ZH_STATUS')

If SZI->ZI_STATUS != "1"
	HELP(2,"CANC", "Não é permitido cancelar este registros!", "Apenas registro com erro podem ser cancelados")
ElseIf cStatus != '9'
	ChangeStatus()
	MsgInter(cStatus)
ElseIf MsgYesNo("Este procedimento fará com que este registro seja perdido, ele pode ser importante para os lançamentos via mobilidade!" ;
				+" Aconselhamos que primeiro tente corrigí-lo. Mesmo assim, deseja prosseguir?")
	ChangeStatus("3")
EndIf

Return

Static Function MsgInter(cStatus)

If !Empty(cStatus)
	HELP(2, "CANC", "Não há uma ação possível para este registro!", "A exportação referente a este registro já teve uma ação. Ela está com o status "+GetCmbDsc(, "ZJ_STATUS", cStatus)+"!")
Else
	HELP(2, "CANC", "Não há uma ação possível para este registro!", "Isto pode ocorrer porque a exportação em questão já pôde ser executada ou um outro registro de log já foi associado a ela!")
EndIf

Return

Static Function ChangeStatus(cStatus)
Local cStatus2 := IIF(Empty(cStatus), "3", IIF(cStatus == "3", "4", "2"))

RecLock("SZI", .F.)
SZI->ZI_DSOLUC := DATE()
SZI->ZI_HSOLUC := TIME()
SZI->ZI_USOLUC := cUsuario()
SZI->ZI_STATUS := cStatus2
MsUnLock()

If !Empty(cStatus)
	RecLock("SZH", .F.)
	SZH->ZH_STATUS := cStatus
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
Local oStr1:= FWFormStruct(1,'SZI')
Local oStr2:= FWFormStruct(1,'SZH')

oModel := MPFormModel():New('SMUMOV060E')
oModel:addFields('SZIMASTER',,oStr1)
oModel:addFields('SZHDETAIL','SZIMASTER',oStr2)

oModel:SetRelation('SZHDETAIL', { { 'ZH_FILIAL', 'ZI_FILIAL' }, { 'ZH_LOGERRO', 'ZI_CODIGO' } }, SZH->(IndexKey(4)) )
oModel:SetDescription('Intermediária')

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
Local oStr1:= FWFormStruct(2, 'SZI')
Local oStr2:= FWFormStruct(2, 'SZH')

oView := FWFormView():New()

oView:SetModel(oModel)
oView:AddField('SZIMASTER' , oStr1 )
oView:AddField('SZHDETAIL' , oStr2)
  
oView:CreateHorizontalBox( 'BOXMASTER', 50)
oView:CreateHorizontalBox( 'BOXDETAIL', 50)

oView:SetOwnerView('SZIMASTER', 'BOXMASTER')
oView:SetOwnerView('SZHDETAIL', 'BOXDETAIL')

oView:EnableTitleView('SZHDETAIL' , 'Intermediária' ) 

Return oView