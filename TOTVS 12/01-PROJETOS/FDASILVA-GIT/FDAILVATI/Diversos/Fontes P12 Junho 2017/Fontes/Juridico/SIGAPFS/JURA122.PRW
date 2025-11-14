#INCLUDE "JURA122.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA122
Exceções Grupo TS

@author Felipe bonvicini Conti
@since 28/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA122()
Local oBrowse
Local lContinua := .F.

If lContinua
	oBrowse := FWMBrowse():New()
	oBrowse:SetDescription( STR0007 ) // "Exceções Grupo TS"
	oBrowse:SetAlias( "NTO" )
	oBrowse:SetLocate()
	JurSetLeg( oBrowse, "NTO" )
	JurSetBSize( oBrowse )
	oBrowse:Activate()
Else
	MsgInfo(STR0013)
Endif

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

@author Felipe bonvicini Conti
@since 23/03/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

	aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
	aAdd( aRotina, { STR0002, "VIEWDEF.JURA122", 0, 2, 0, NIL } ) // "Visualizar"
	aAdd( aRotina, { STR0003, "VIEWDEF.JURA122", 0, 3, 0, NIL } ) // "Incluir"
	aAdd( aRotina, { STR0004, "VIEWDEF.JURA122", 0, 4, 0, NIL } ) // "Alterar"
	aAdd( aRotina, { STR0005, "VIEWDEF.JURA122", 0, 5, 0, NIL } ) // "Excluir"
	aAdd( aRotina, { STR0006, "VIEWDEF.JURA122", 0, 8, 0, NIL } ) // "Imprimir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Exceções Grupo TS

@author Felipe bonvicini Conti
@since 23/03/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA122" )
Local oStruct := FWFormStruct( 2, "NTO" )

	oStruct:RemoveField( "NTO_CPART" )
	oStruct:RemoveField( "NTO_CPART2" )

	JurSetAgrp( 'NTO',, oStruct )

	oView := FWFormView():New()
	oView:SetModel( oModel )
	oView:AddField( "JURA122_VIEW", oStruct, "NTOMASTER"  )
	oView:CreateHorizontalBox( "FORMFIELD", 100 )
	oView:SetOwnerView( "JURA122_VIEW", "FORMFIELD" )
	oView:SetDescription( STR0007 ) // "Exceções Grupo TS"
	oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Exceções Grupo TS

@author Felipe bonvicini Conti
@since 23/03/11
@version 1.0

@obs NTOMASTER - Dados do Exceções Grupo TS

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NTO" )

	//-----------------------------------------
	//Monta o modelo do formulário
	//-----------------------------------------
	oModel:= MPFormModel():New( "JURA122", /*Pre-Validacao*/,{ |oX| J0122OK(oX) } /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
	oModel:AddFields( "NTOMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
	oModel:SetDescription( STR0008 ) // "Modelo de Dados de Exceções Grupo TS"
	oModel:GetModel( "NTOMASTER" ):SetDescription( STR0009 ) // "Dados de Exceções Grupo TS"

	JurSetRules( oModel, 'NTOMASTER',, 'NTO' )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} J0122OK
Validações ao salvar as Exceções Grupo TS.

@author Cristina Cintra
@since 25/06/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J0122OK(oModel)
Local lRet     := .T.
Local cQuery   := ""
Local aArea    := GetArea()
Local cResQRY  := GetNextAlias()

  If oModel:GetOperation() == OP_INCLUIR .OR. oModel:GetOperation() == OP_ALTERAR

		cQuery := "SELECT COUNT(NTO.NTO_CPART) NTOQTD "
		cQuery += "  FROM " + RetSqlName("NTO") + " NTO "
		cQuery += " WHERE NTO.D_E_L_E_T_ = ' ' "
		cQuery += "   AND NTO.NTO_FILIAL = '" + xFilial("NTO") +"' "
		cQuery += "   AND NTO.NTO_CPART   = '" + FwFldGet("NTO_CPART")  + "'"
		cQuery += "   AND NTO.NTO_CPART2  = '" + FwFldGet("NTO_CPART2") + "'"
		
		cQuery := ChangeQuery(cQuery)
				
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)
	
		If (cResQRY)->NTOQTD > 0
			JurMsgErro(STR0010) // "Já existe revisor para este participante."
			lRet := .F.
		EndIF

		dbSelectArea(cResQRY)
	 	(cResQRY)->( dbcloseArea() )
	
		RestArea( aArea )

		If lRet
			If Empty(FWFldGet('NTO_CPART'))
				JurMsgErro(STR0011)  //"O revisor não foi preenchido. Verifique!"
				lRet := .F.
			ElseIf Empty(FWFldGet('NTO_CPART2'))
				JurMsgErro(STR0012)  //"O participante revisado não foi preenchido. Verifique!"
				lRet := .F.
			EndIf
		EndIf

  EndIf

Return lRet