#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SmUMov060E.ch"
#Include 'ISAMQry.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} SmIPDVLogE
Log de Exportação da Integração do First com o PDV
@author Janaina de Jesus
@since 22/06/2015
@version 1.0 
/*/
//-------------------------------------------------------------------
Function SmIPDVLogE()
Local oBrowse := FWMBrowse():New()
Local aLegenda := SmSZPLegen()
Local aRotina  := MenuDef()

oBrowse:SetAlias("SZQ")
oBrowse:SetaRotina(aRotina)
oBrowse:SetDescription("Log de exportação")

AEval(aLegenda, {|aL| oBrowse:AddLegend(aL[1], aL[2], aL[3])})

oBrowse:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SmSZPLegen
Legenda dos registros na tabela Intermediária da Exportação
@author Janaina de Jesus
@since 22/06/2015
@version 1.0 
/*/
//-------------------------------------------------------------------
Function SmSZPLegen()
Local aRet := {}

aAdd(aRet, {"ZQ_STATUS == '1'", "RED", GetCmbDsc(, "ZQ_STATUS", "1")})
aAdd(aRet, {"ZQ_STATUS == '2'", "GREEN", GetCmbDsc(, "ZQ_STATUS", "2")})
aAdd(aRet, {"ZQ_STATUS == '3'", "BLACK", GetCmbDsc(, "ZQ_STATUS", "3")})
aAdd(aRet, {"ZQ_STATUS == '4'", "GRAY", GetCmbDsc(, "ZQ_STATUS", "4")})

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Log de Exportação
@author Janaina de Jesus
@since 22/06/2015
@version 1.0 
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRet       := {}
ADD OPTION aRet TITLE STR0002 	ACTION 'VIEWDEF.SmIPDVLogE'	OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0003 	ACTION 'SmCorrSZP'	OPERATION 4  ACCESS 0 //"Corrigir"
ADD OPTION aRet TITLE STR0004 	ACTION 'SmCancSZP'	OPERATION 4  ACCESS 0 //"Cancelar"
ADD OPTION aRet TITLE STR0005	ACTION 'SmExpSZP' operation 3 ACCESS 0

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SmCorrSZP
Corrige log de erro da exportação
@author Janaina de Jesus
@since 22/06/2015
@version 1.0 
/*/
//-------------------------------------------------------------------
Function SmCorrSZP()
Local cStatus := Posicione('SZP', 4, SZQ->ZQ_CODIGO, 'ZP_STATUS')
Local oActions

If SZQ->ZQ_STATUS != "1"
	HELP(2, "CANC", "Não é permitido corrigir este registros!", "Apenas registro pendentes podem ser corrigidos")
ElseIf cStatus != '9'
	ChangeStatus()
	MsgInter(cStatus)
Else
	oActions   := SmActions():New() 
//Abaixo insira em aActions ações sugeridas, de acordo com o contexto
	oActions:addAction("Apenas marcar como corrigido", {|| .T. })
	
//Abaixo executa as ações
	If oActions:Execute(SZQ->ZQ_MENSAG)
		ChangeStatus("1")
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SmCancSZP
Cancela log de erro da exportação
@author Janaina de Jesus
@since 22/06/2015
@version 1.0 
/*/
//-------------------------------------------------------------------
Static Function SmCancSZP()
Local cStatus := Posicione('SZP', 4, SZQ->ZQ_CODIGO, 'ZP_STATUS')

If SZQ->ZQ_STATUS != "1"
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
Mensagem apresentada conforme o status do log de expotação
@author Janaina de Jesus
@since 22/06/2015
@version 1.0 
/*/
//-------------------------------------------------------------------
Static Function MsgInter(cStatus)

If !Empty(cStatus)
	HELP(2, "CANC", "Não há uma ação possível para este registro!", "A importação referente a este registro já teve uma ação. Ela está com o status "+GetCmbDsc(, "ZP_STATUS", cStatus)+"!")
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

RecLock("SZQ", .F.)
SZQ->ZQ_DSOLUC := DATE()
SZQ->ZQ_HSOLUC := TIME()
SZQ->ZQ_USOLUC := cUsuario()
SZQ->ZQ_STATUS := cStatus2
MsUnLock()

While !SZP->(Eof()) .And. xFilial("SZQ") == SZP->ZP_FILIAL .And. !Empty(cStatus) 
	If SZP->ZP_LOGERRO == SZQ->ZQ_CODIGO
		RecLock("SZP", .F.)
		SZP->ZP_STATUS := cStatus
		MsUnlock()
	EndIf
	SZP->(dbSkip())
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

 
Local oStr1:= FWFormStruct(1,'SZQ')
Local oStr2:= FWFormStruct(1,'SZP')

oModel := MPFormModel():New('SmIPDVLogE')
oModel:addFields('SZQMASTER',,oStr1)
oModel:addFields('SZPDETAIL','SZQMASTER',oStr2)

oModel:SetRelation('SZPDETAIL', { { 'ZP_FILIAL', 'ZQ_FILIAL' }, { 'ZP_LOGERRO', 'ZQ_CODIGO' } }, SZP->(IndexKey(4)) )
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
Local oStr1:= FWFormStruct(2,'SZQ')
Local oStr2:= FWFormStruct(2,'SZP')

oView := FWFormView():New()

oView:SetModel(oModel)
oView:AddField('SZQMASTER' , oStr1 )
oView:AddField('SZPDETAIL' , oStr2)

oView:CreateHorizontalBox( 'BOXMASTER', 50)
oView:CreateHorizontalBox( 'BOXDETAIL', 50)

oView:SetOwnerView('SZQMASTER', 'BOXMASTER')
oView:SetOwnerView('SZPDETAIL', 'BOXDETAIL')

oView:EnableTitleView('SZPDETAIL' , 'Intermediária' ) 

Return oView

Function SmExpSZP()
Local cArqConf    := "\system\libControl\tokenkey.dat"
Local cAux        := ""
Local cError      := ""
Local cJson       := ""
Local oJson       := Array(#)
Local cIPDVEntid  := ""
Local cIPDVToken  := ""
Local cMensagem   := ""
Local oLicense    := SmGetLicense()
Local cCNPJ       := oLicense:GetCNPJ()
Local cPrivateKey := oLicense:GetHDSerial() + cCNPJ

Begin Sequence
	
	cAux := SmSysGet(cArqConf, .T.)
	If  cAux == nil
		Break
	EndIf
	
	If  !( SmJSON2Obj(cAux, @oJSON, @cError) )
		cMensagem := "Problema no arquivo de configuracao do token! " + CRLF + If(Empty(cError), "", cError)
		ConOut(cMensagem)
		Break
	EndIf
	
	SmTokenPDV(oJson, @cIPDVEntid, @cIPDVToken)
	
	SmExporSZP(cIPDVEntid, cIPDVToken, @cMensagem)

End Sequence

Return 