#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURAZ04
Log Consumo WebService

@author André Spirigoni Pinto
@since 28/07/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURAZ04()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( "Log Andamentos" ) // Log Consumo WebService
oBrowse:SetAlias( "Z04" )
oBrowse:SetLocate()
oBrowse:SetMenuDef( 'JURAZ04' )
//JurSetBSize( oBrowse )

oBrowse:Activate()

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author André Spirigoni Pinto
@since 28/07/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

//aAdd( aRotina, { "Pesquisar" , "PesqBrw"      , 0, 1, 0, .T. } ) //"Pesquisar"
aAdd( aRotina, { "Visualizar", "VIEWDEF.JURAZ04", 0, 2, 0, NIL } ) //"Visualizar"
aAdd( aRotina, { "Excluir"   , "VIEWDEF.JURAZ04", 0, 5, 0, NIL } ) //"Excluir"
aAdd( aRotina, { "Imprimir"  , "VIEWDEF.JURAZ04", 0, 8, 0, NIL } ) //"Imprimir"
aAdd( aRotina, { "Limpar Log", "JAZ04Limpa"     , 0, 4, 0, NIL } ) //"Limpar Log"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Log de Importação de Publicações

@author André Spirigoni Pinto
@since 28/07/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURAZ04" )
Local oStruct := FWFormStruct( 2, "Z04" )

oStruct:RemoveField("Z04_COD")

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURAZ04_VIEW", oStruct, "Z04MASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JURAZ04_VIEW", "FORMFIELD" )
oView:SetDescription( "Log Consumo WebService" ) //"Log Consumo WebService"
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Log Consumo WebService

@author André Spirigoni Pinto
@since 28/07/16
@version 1.0

@obs Z04MASTER - Dados do Log Consumo WebService

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructZ04 := FWFormStruct( 1, "Z04" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURAZ04", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "Z04MASTER", NIL, oStructZ04, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( "Modelo de Dados de Log Consumo WebService" ) //"Modelo de Dados de Log Consumo WebService"
oModel:GetModel( "Z04MASTER" ):SetDescription( "Dados de Log Consumo WebService" ) //"Dados de Log Consumo WebService"

JurSetRules( oModel, 'Z04MASTER',, 'Z04' )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JAZ04SetLog
Insere o registro com o Log de erro atual

@author André Spirigoni Pinto
@since 28/07/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAZ04SetLog(cLogin,cMetodo,cObs)
Local aArea    := GetArea()
Local lRet     := .T.
Local oModel
Local aErro := {}

Default cObs := ""

If FWAliasInDic("Z04") //Verifica se existe a tabela Z04 - Log Consumo WebService (Proteção)

	oModel := FWLoadModel("JURAZ04")
	oModel:SetOperation( 3 )
	oModel:Activate()

	IIF( lRet, lRet := oModel:SetValue("Z04MASTER","Z04_LOGIN"  , cLogin ), )
	IIF( lRet, lRet := oModel:SetValue("Z04MASTER","Z04_DATA"  , Date()    ), )
	IIF( lRet, lRet := oModel:SetValue("Z04MASTER","Z04_METODO"  , cMetodo    ), )
	IIF( lRet, lRet := oModel:SetValue("Z04MASTER","Z04_OBS"  , cObs    ), )
	//IIF( lRet, lRet := oModel:SetValue("Z04MASTER","Z04_QTDPRO" , cValToChar(JZ01QTDPROC(,cLogin))   ), )

	If !(lRet .And. oModel:VldData() .And. oModel:CommitData())
			aErro := oModel:GetErrorMessage()
		If IsBlind()
			ConOut("Houve um erro na geração do histórico de Log de andamentos." + CRLF + AllToChar( aErro[6] ))
			
		Else
			Alert("Houve um erro na geração do histórico de Log de andamentos.") // Houve um erro na geração do histórico de Log.
		EndIf
	EndIf
	
	oModel:DeActivate()
	oModel:Destroy()
	
	RestArea( aArea )

EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JAZ04Limpa
Exibe tela de filtro para limpeza de Log

@author André Spirigoni Pinto
@since 28/07/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAZ04Limpa()
Local lRet    := .T.
Local aArea   := GetArea()
Local oDtIni, oDtFim, oDlg
Local dDtIni		:= CToD( '  /  /  ' )
Local dDtFim		:= CToD( '  /  /  ' )

	DEFINE MSDIALOG oDlg TITLE "Limpeza de Log" FROM 233,200 TO 380,510 PIXEL // Limpeza de Log

	oDtIni	:= TJurPnlCampo():New(02,16,50,20,oDlg,"Data Inicial",'Z04_DATA',{|| },{|| },CToD( '01/01/1900' ),,,,)//"Data Inicial"	
	oDtIni:oCampo:bValid     := {|| JAZ04VldDt(1,oDtIni:Valor,oDtFim:Valor)}

	oDtFim	:= TJurPnlCampo():New(02,95,50,20,oDlg,"Data Final",'Z04_DATA',{|| },{|| },Date()-1,,,,)//"Data Final"
	oDtFim:oCampo:bValid	:= {|| JAZ04VldDt(2,oDtIni:Valor,oDtFim:Valor)}

	@ 032,016 Button "Limpar Tudo" Size 050,015 PIXEL OF oDlg  Action ( IIf( APMsgYesNo("Deseja realmente excluir todos os registros do log?"), lRet := JAZ04Del(1), ), oDlg:End()) //Limpar Tudo - Deseja realmente excluir todos os registros do log? 
	@ 032,095 Button "Limpar" Size 050,015 PIXEL OF oDlg  Action ( lRet := JAZ04Del(2,oDtIni:Valor, oDtFim:Valor), oDlg:End()) //Limpar
 	@ 053,095 Button "Sair" Size 050,015 PIXEL OF oDlg  Action oDlg:End() //Sair
	
	ACTIVATE MSDIALOG oDlg CENTERED 

	RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA112VldDt
Valida a data

@author André Spirigoni Pinto
@since 28/07/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAZ04VldDt(nData,dDtIni,dDtFim)
Local lRet := .T.

If nData = 1
	If dTos(dDtIni) > dTos(Date())
		lRet := .F.
		ApMsgAlert("Data Inicial para limpeza do log não pode ser maior que a data atual!") //'Data Inicial para limpeza do log não pode ser maior que a data atual!'
	EndIf
EndIf	

If lRet .And. !Empty(dTos(dDtIni)) .And. !Empty(dTos(dDtFim))
	If dTos(dDtFim) < dTos(dDtIni)
		lRet := .F.
		ApMsgAlert("Data Final deve ser maior que a inicial. Verifique!") //'Data Final deve ser maior que a inicial. Verifique!'
	EndIf
EndIf

If lRet .And. nData = 2
	If dTos(dDtFim) > dTos(Date())
		lRet := .F.
		ApMsgAlert("Data Final para limpeza do log não pode ser maior que a data atual") //'Data Final para limpeza do log não pode ser maior que a data atual'
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JAZ04Del
Exclui registros do Log

@author André Spirigoni Pinto
@since 28/07/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JAZ04Del(nTipo, dDataIni, dDataFim)
Default dDataIni := CToD( '  /  /  ' )
Default dDataFim := CToD( '  /  /  ' )

dbSelectArea("Z04")
Z04->( dbSetOrder( 1 ) )

If nTipo == 1

	While !Z04->( EOF() )
	
		Reclock( 'Z04', .F. )
		dbDelete()
		MsUnlock()
	
		lRet := DELETED()
		
		If !lRet
			JurMsgErro("Erro ao excluir log") // Erro ao excluir log
			Exit
		EndIf
	
		Z04->( dbSkip() )
	End

Else

	If Empty(dDataIni) .And. Empty(dDataFim)
		dDataIni := CToD( '01/01/1900' )
		dDataFim := Date()
	ElseIf !Empty(dDataIni) .And. Empty(dDataFim)
		dDataFim := Date()
	ElseIf Empty(dDataIni) .And. !Empty(dDataFim)
		dDataIni := CToD( '01/01/1900' )
	EndIf

	While !Z04->( EOF() ) .AND.;
		Z04->Z04_DATA >= dDataIni .And. Z04->Z04_DATA <= dDataFim
	
		Reclock( 'Z04', .F. )
		dbDelete()
		MsUnlock()
	
		lRet := DELETED()
		
		If !lRet
			JurMsgErro("Erro ao excluir log") // Erro ao excluir log
			Exit
		EndIf
	
		Z04->( dbSkip() )
	End

EndIf

ApMsgInfo("Limpeza efetuada com sucesso!") //"Limpeza efetuada com sucesso!"

Return