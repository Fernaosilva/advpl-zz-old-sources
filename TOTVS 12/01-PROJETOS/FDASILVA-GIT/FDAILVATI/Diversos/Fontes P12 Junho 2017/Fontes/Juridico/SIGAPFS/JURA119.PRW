#INCLUDE "JURA119.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA119
Grupo TS / Particip

@author Felipe bonvicini Conti
@since 28/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA119()
Local oBrowse
Local lContinua := .F.

If lContinua
	oBrowse := FWMBrowse():New()
	oBrowse:SetDescription( STR0007 ) // "Grupo TS / Particip"
	oBrowse:SetAlias( "NTL" )
	oBrowse:SetLocate()
	JurSetLeg( oBrowse, "NTL" )
	JurSetBSize( oBrowse )
	oBrowse:Activate()
else
	MsgInfo(STR0012)
EndIf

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
	aAdd( aRotina, { STR0002, "VIEWDEF.JURA119", 0, 2, 0, NIL } ) // "Visualizar"
	aAdd( aRotina, { STR0003, "VIEWDEF.JURA119", 0, 3, 0, NIL } ) // "Incluir"
	aAdd( aRotina, { STR0004, "VIEWDEF.JURA119", 0, 4, 0, NIL } ) // "Alterar"
	aAdd( aRotina, { STR0005, "VIEWDEF.JURA119", 0, 5, 0, NIL } ) // "Excluir"
	aAdd( aRotina, { STR0006, "VIEWDEF.JURA119", 0, 8, 0, NIL } ) // "Imprimir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Grupo TS / Particip

@author Felipe bonvicini Conti
@since 23/03/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA119" )
Local oStruct := FWFormStruct( 2, "NTL" ) 

	oStruct:RemoveField( "NTL_CPART" )

	JurSetAgrp( 'NTL',, oStruct )

	oView := FWFormView():New()
	oView:SetModel( oModel )
	oView:AddField( "JURA119_VIEW", oStruct, "NTLMASTER"  )
	oView:CreateHorizontalBox( "FORMFIELD", 100 )
	oView:SetOwnerView( "JURA119_VIEW", "FORMFIELD" )
	oView:SetDescription( STR0007 ) // "Grupo TS / Particip"
	oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Grupo TS / Particip

@author Felipe bonvicini Conti
@since 23/03/11
@version 1.0

@obs NTLMASTER - Dados do Grupo TS / Particip

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NTL" )

	//-----------------------------------------
	//Monta o modelo do formulário
	//-----------------------------------------
	oModel:= MPFormModel():New( "JURA119", /*Pre-Validacao*/,{ |oX| J0119OK(oX) } /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
	oModel:AddFields( "NTLMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
	oModel:SetDescription( STR0008 ) // "Modelo de Dados de Grupo TS / Particip"
	oModel:GetModel( "NTLMASTER" ):SetDescription( STR0009 ) // "Dados de Grupo TS / Particip"

	JurSetRules( oModel, 'NTLMASTER',, 'NTL' )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} J0119OK
Validações ao salvar o Grupo de TS por Participante.

@author Cristina Cintra
@since 18/06/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J0119OK(oModel)
Local lRet     := .T.
Local cQuery   := ""
Local aArea    := GetArea()
Local cResQRY  := GetNextAlias()

  If oModel:GetOperation() == OP_INCLUIR .OR. oModel:GetOperation() == OP_ALTERAR

		cQuery := "SELECT COUNT(NTL.NTL_CPART) NTLQTD "
		cQuery += "  FROM " + RetSqlName("NTL") + " NTL "
		cQuery += " WHERE NTL.D_E_L_E_T_ = ' ' "
		cQuery += "   AND NTL.NTL_FILIAL = '" + xFilial("NTL") +"' "
		cQuery += "   AND NTL.NTL_CPART  = '" + FwFldGet("NTL_CPART") + "'"
		
		cQuery := ChangeQuery(cQuery)
				
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)
	
		If (cResQRY)->NTLQTD > 0
			JurMsgErro(STR0010) // "Este participante já esta relacionado a um grupo."
			lRet := .F.
		EndIF

		dbSelectArea(cResQRY)
	 	(cResQRY)->( dbcloseArea() )
	
		RestArea( aArea )

		If lRet
			If Empty(FWFldGet('NTL_CPART'))
				JurMsgErro(STR0011)  //"O participante não foi preenchido. Verifique!"
				lRet := .F.
			EndIf
		EndIf
  EndIf

Return lRet