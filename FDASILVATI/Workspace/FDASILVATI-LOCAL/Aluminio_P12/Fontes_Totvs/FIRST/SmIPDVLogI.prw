#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SmUMov060I.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} SmIPDVLogI
Log de Importação da Integração do First com o PDV
@author Janaina de Jesus
@since 22/06/2015
@version 1.0 
/*/
//-------------------------------------------------------------------
Function SmIPDVLogI()
Local oBrowse := FWMBrowse():New()
Local aLegenda := SmSZULegen()
Local aRotina  := MenuDef()

oBrowse:SetAlias("SZV")
oBrowse:SetaRotina(aRotina)
oBrowse:SetDescription("Log de importação")

AEval(aLegenda, {|aL| oBrowse:AddLegend(aL[1], aL[2], aL[3])})

oBrowse:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SmSZULegen
Legenda dos registros na tabela Intermediária da importação
@author Janaina de Jesus
@since 22/06/2015
@version 1.0 
/*/
//-------------------------------------------------------------------
Function SmSZULegen()
Local aRet := {}

aAdd(aRet, {"ZV_STATUS == '1'", "RED", GetCmbDsc(, "ZV_STATUS", "1")})
aAdd(aRet, {"ZV_STATUS == '2'", "GREEN", GetCmbDsc(, "ZV_STATUS", "2")})
aAdd(aRet, {"ZV_STATUS == '3'", "BLACK", GetCmbDsc(, "ZV_STATUS", "3")})
aAdd(aRet, {"ZV_STATUS == '4'", "GRAY", GetCmbDsc(, "ZV_STATUS", "4")})

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Log de Importação
@author Janaina de Jesus
@since 22/06/2015
@version 1.0 
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRet       := {}
ADD OPTION aRet TITLE STR0002 	ACTION 'VIEWDEF.SmIPDVLogI'	OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0003 	ACTION 'SmCorrSZU'	OPERATION 4  ACCESS 0 //"Corrigir"
ADD OPTION aRet TITLE STR0004 	ACTION 'SmCancSZU'	OPERATION 4  ACCESS 0 //"Cancelar"
ADD OPTION aRet TITLE STR0005	ACTION 'SmIPDV530()' operation 3 ACCESS 0

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SmCorrSZU
Corrige log de erro da importação
@author Janaina de Jesus
@since 22/06/2015
@version 1.0 
/*/
//-------------------------------------------------------------------
Function SmCorrSZU()
Local cStatus := Posicione('SZU', 4, SZV->ZV_CODIGO, 'ZU_STATUS')
Local oActions

If SZV->ZV_STATUS != "1"
	HELP(2, "CANC", "Não é permitido corrigir este registros!", "Apenas registro pendentes podem ser corrigidos")
ElseIf cStatus != '9'
	ChangeStatus()
	MsgInter(cStatus)
Else
	oActions   := SmActions():New() 
//Abaixo insira em aActions ações sugeridas, de acordo com o contexto
	oActions:addAction("Apenas marcar como corrigido", {|| .T. })
	
//Abaixo executa as ações
	If oActions:Execute(SZV->ZV_MENSAG)
		ChangeStatus("1")
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SmCancSZU
Cancela log de erro da importação
@author Janaina de Jesus
@since 22/06/2015
@version 1.0 
/*/
//-------------------------------------------------------------------
Function SmCancSZU()
Local cStatus := Posicione('SZU', 4, SZV->ZV_CODIGO, 'ZU_STATUS')

If SZV->ZV_STATUS != "1"
	HELP(2,"CANC", "Não é permitido cancelar este registros!", "Apenas registros pendentes podem ser cancelados")
ElseIf cStatus != '9'
	ChangeStatus()
	MsgInter(cStatus)
ElseIf MsgYesNo("Este procedimento fará com que este registro seja perdido, ele pode ser uma venda válida!" ;
				+" Aconselhamos que primeiro tente corrigí-lo. Mesmo assim, deseja prosseguir?")
	ChangeStatus("3")
EndIf


//-------------------------------------------------------------------
/*/{Protheus.doc} MsgInter
Mensagem apresentada conforme o status do log de importação
@author Janaina de Jesus
@since 22/06/2015
@version 1.0 
/*/
//-------------------------------------------------------------------
Static Function MsgInter(cStatus)

If !Empty(cStatus)
	HELP(2, "CANC", "Não há uma ação possível para este registro!", "A importação referente a este registro já teve uma ação. Ela está com o status "+GetCmbDsc(, "ZU_STATUS", cStatus)+"!")
Else
	HELP(2, "CANC", "Não há uma ação possível para este registro!", "Isto pode ocorrer porque a importação em questão já pôde ser executada ou um outro registro de log já foi associado a ela!")
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ChangeStatus
Altera status de acordo com a operação solicitada.
@param Status para ser alterado 
@param cStatus2
@author Janaina de Jesus
@since 22/06/2015
@version 1.0 
/*/
//-------------------------------------------------------------------
Static Function ChangeStatus(cStatus, cStatus2)
Local cStatus2 := IIF(Empty(cStatus), "3", IIF(cStatus == "3", "4", "2"))

RecLock("SZV", .F.)
SZV->ZV_DSOLUC := DATE()
SZV->ZV_HSOLUC := TIME()
SZV->ZV_USOLUC := cUsuario()
SZV->ZV_STATUS := cStatus2
MsUnLock()

While !SZU->(Eof()) .And.  xFilial("SZV") == SZU->ZU_FILIAL .And. !Empty(cStatus) 
	If SZU->ZU_LOGERRO == SZV->ZV_CODIGO
		RecLock("SZU", .F.)
		SZU->ZU_STATUS := cStatus
		MsUnlock()
	EndIf
	SZU->(dbSkip())
EndDo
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

 
Local oStr1:= FWFormStruct(1,'SZV')
Local oStr2:= FWFormStruct(1,'SZU')

oModel := MPFormModel():New('SmIPDVLogI')
oModel:addFields('SZVMASTER',,oStr1)
oModel:addFields('SZUDETAIL','SZVMASTER',oStr2)

oModel:SetRelation('SZUDETAIL', { { 'ZU_FILIAL', 'ZV_FILIAL' }, { 'ZU_LOGERRO', 'ZV_CODIGO' } }, SZU->(IndexKey(4)) )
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
Local oStr1:= FWFormStruct(2,'SZV')
Local oStr2:= FWFormStruct(2,'SZU')

oView := FWFormView():New()

oView:SetModel(oModel)
oView:AddField('SZVMASTER' , oStr1 )
oView:AddField('SZUDETAIL' , oStr2)

oView:CreateHorizontalBox( 'BOXMASTER', 50)
oView:CreateHorizontalBox( 'BOXDETAIL', 50)

oView:SetOwnerView('SZVMASTER', 'BOXMASTER')
oView:SetOwnerView('SZUDETAIL', 'BOXDETAIL')

oView:EnableTitleView('SZUDETAIL' , 'Intermediária' ) 

Return oView