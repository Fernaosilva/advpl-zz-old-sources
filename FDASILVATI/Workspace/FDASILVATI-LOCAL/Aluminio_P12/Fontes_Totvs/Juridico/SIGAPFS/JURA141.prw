#INCLUDE "JURA141.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA141
Inclusão de WO - Fatura

@author David Gonçalves Fernandes
@since 29/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA141()
Private oBrowse
Private lMarcar := .F.

	oBrowse := FWMarkBrowse():New()
	If IsInCallStack( 'JURA074' )
		oBrowse:SetDescription( STR0016 ) //"Geração Automática" - Protocolo de fatura
		oBrowse:SetMenuDef('JURA141')
	Else
		oBrowse:SetDescription( STR0007 ) //"Inclusão de WO - Fatura"
	EndIf
	oBrowse:SetAlias( "NXA" )
	oBrowse:SetLocate()
	oBrowse:SetFilterDefault(  "NXA_TIPO == 'FT' .AND. NXA_SITUAC == '1'"  )
	oBrowse:SetFieldMark( 'NXA_OK' )
	oBrowse:bAllMark := { ||  JurMarkALL(oBrowse, "NXA", 'NXA_OK', lMarcar := !lMarcar ), oBrowse:Refresh()  }
	JurSetLeg( oBrowse, "NXA" )
	JurSetBSize( oBrowse )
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

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

	aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
	
	If IsInCallStack( 'JURA074' )
		aAdd( aRotina, { STR0015, "JA074SET(oBrowse)"     , 0, 6, 0, NIL } ) // "Gerar" //Protocolo de fatura - JURA074	
		aAdd( aRotina, { STR0002, "VIEWDEF.JURA204"   , 0, 2, 0, NIL } ) // "Visualizar"
	Else
		aAdd( aRotina, { STR0002, "VIEWDEF.JURA141"   , 0, 2, 0, NIL } ) // "Visualizar"
		aAdd( aRotina, { "WO"   , "JA141SET(oBrowse)"     , 0, 6, 0, NIL } ) // "WO"
	EndIf

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Fatura dos Profissionais

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel     := FWLoadModel( "JURA141" )
Local oStructNXA := FWFormStruct( 2, "NXA" )

	JurSetAgrp( 'NXA',, oStructNXA )
	
	oView := FWFormView():New()
	oView:SetModel( oModel )
	oView:AddField( "JURA141_NXA", oStructNXA, "NXAMASTER"  )
	oView:CreateHorizontalBox( "NXAFIELDS", 100 )
	oView:SetOwnerView( "JURA141_NXA", "NXAFIELDS" )
	
	oView:SetDescription( STR0007 ) // "Fatura dos Profissionais"
	oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Fatura dos Profissionais

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0

@obs NXAMASTER - Dados do Fatura dos Profissionais

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructNXA    := FWFormStruct( 1, "NXA" )

	//-----------------------------------------
	//Monta o modelo do formulário
	//-----------------------------------------
	oModel:= MPFormModel():New( "JURA141", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
	oModel:AddFields( "NXAMASTER", NIL, oStructNXA, /*Pre-Validacao*/, /*Pos-Validacao*/ )
	oModel:SetDescription( STR0008 ) // "Modelo de Dados de Fatura dos Profissionais"
	oModel:GetModel( "NXAMASTER" ):SetDescription( STR0009 ) // "Dados de Fatura dos Profissionais"
	JurSetRules( oModel, "NXAMASTER",, "NXA",,  )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA141SET
Envia os Lançamentos para WO: Cria um registro na Tabela de WO,
vincula os lançamentos ao número do WO e
atualiza o valor dos lançamentos na tabela WO Caso

@param 	cTipo  	Tipo da alteração a ser executada nos time-Sheets

@author David Gonçalves Fernandes
@since 07/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA141SET(oBrowse)
Local lRet       := .T.
Local cMarca     := oBrowse:Mark()
Local aArea      :=  GetArea()
Local aAreaNXA   :=  NXA->( GetArea() )
Local cFiltro    := ''
Local cMsg		 := ''
Local aOBS       := {}
Local cDefFiltro := "NXA_TIPO = 'FT' .AND. NXA_SITUAC == '1'"
Local aRetNXA

	cFiltro   := oBrowse:oBrowse:OFWFILTER:GetExprADVPL()

	If Empty(cFiltro)
		cFiltro += "(NXA_OK == '" + cMarca + "')"
	Else
		cFiltro += " .And. (NXA_OK == '" + cMarca + "')"
	EndIf
	
	If (lRet := JURA203G( 'FT', Date(), 'FATCAN' )[2]) //Testa se há período de fechamento, caso contrário, a fatura não poderá ser cancelada e nem ser realizado o WO
		aOBS := JurMotWO('NUF_OBSEMI', STR0007, STR0014 )
		If !Empty(aOBS)
			aRetNXA := JAWOFATURA(cFiltro, cDefFiltro, aOBS)
			If	aRetNXA[1] > 0
				cMsg := Alltrim(str(aRetNXA[1])) + " " +STR0012 + CRLF // "Fatura Enviada para WO "
				cMsg += STR0013 +	str(aRetNXA[2]) // "Nº de Lançamentos: "
			EndIf
		EndIf
	EndIf
		
	If !Empty(cMsg)
		ApMsgInfo( cMsg )
	EndIf
	
	RestArea( aAreaNXA )
	RestArea( aArea )

Return lRet
