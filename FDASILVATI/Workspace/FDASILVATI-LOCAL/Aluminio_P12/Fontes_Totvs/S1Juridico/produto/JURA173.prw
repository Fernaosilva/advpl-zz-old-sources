#INCLUDE "JURA173.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
//----------------------------------------------------------------------
/*/{Protheus.doc} JURA173
Cadastro Follow-Up Padrão

@author Clovis E. Teixeira dos Santos
@since 27/08/09
@version 1.0
/*/
//----------------------------------------------------------------------
Function JURA173()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NRT" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NRT" )
//JurSetBSize( oBrowse )
JurSetBSize( oBrowse,"70,70,70" )  
oBrowse:Activate()

Return NIL
//----------------------------------------------------------------------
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

@author Clovis E. Teixeira dos Santos
@since 05/05/09
@version 1.0
/*/
//------------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA173", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA173", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA173", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA173", 0, 5, 0, NIL } ) // "Excluir"
aAdd( aRotina, { STR0006, "VIEWDEF.JURA173", 0, 8, 0, NIL } ) // "Imprimir"

Return aRotina
//------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Follow-Up Padrão

@author Clovis E. Teixeira dos Santos
@since 05/05/09
@version 1.0
/*/
//------------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel := FwLoadModel( "JURA173" )
Local oStructNRT
Local oStructNRR

//------------------------------------------------------------------------
//Montagem da interface via dicionario de dados
//------------------------------------------------------------------------
oStructNRT := FWFormStruct( 2, "NRT" )
oStructNRR := FWFormStruct( 2, "NRR" )

oStructNRR:RemoveField( "NRR_CFOLWP" )
//------------------------------------------------------------------------
//Montagem do View normal se Container
//------------------------------------------------------------------------
JurSetAgrp( 'NRT',, oStructNRT )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:SetDescription( STR0007 ) // "Follow-Up Padrão"

oView:AddField( "JURA173_VIEW"   , oStructNRT, "NRTMASTER" )
oView:AddGrid(  "JURA173_DETAIL" , oStructNRR, "NRRDETAIL" )

oView:CreateHorizontalBox( "FORMFUPADRAO", 50 )
oView:CreateHorizontalBox( "FORMDETAIL", 50 )

oView:SetOwnerView( "NRTMASTER", "FORMFUPADRAO" )
oView:SetOwnerView( "NRRDETAIL", "FORMDETAIL" )

oView:SetUseCursor( .T. )
oView:EnableControlBar( .T. )

Return oView

//------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Follow-Up Padrão

@author Clovis E. Teixeira dos Santos
@since 05/05/09
@version 1.0

@obs NRTMASTER - Cabecalho Follow-up Padrão / NRRDETAIL - Responsáveis Follow-Up Padrão
/*/
//------------------------------------------------------------------------
Static Function ModelDef()
Local oModel := NIL
Local oStructNRT
Local oStructNRR

//-------------------------------------------------------------------------
//Monta a estrutura do formulário com base no dicionário de dados
//-------------------------------------------------------------------------
oStructNRT := FWFormStruct(1,"NRT")
oStructNRR := FWFormStruct(1,"NRR")

oStructNRR:RemoveField( "NRR_CFOLWP" )

//-------------------------------------------------------------------------
//Monta o modelo do formulário
//-------------------------------------------------------------------------
oModel:= MpFormModel():New( "JURA173", /*Pre-Validacao*/, /*Pos-Validacao*/{|oModel| JURA173TOK(oModel)},/*Commit*/,/*Cancel*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados Follow-Up Padrão"
//JurSetRules( oModel, "NQSMASTER", , "NQS",, "JURA173" )

oModel:AddFields( "NRTMASTER", /*cOwner*/, oStructNRT, /*Pre-Validacao*/,/*Pos-Validacao*/)
oModel:AddGrid( "NRRDETAIL", "NRTMASTER" /*cOwner*/, oStructNRR, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )

oModel:GetModel( "NRTMASTER" ):SetDescription( STR0008 ) // "Cabecalho Follow-Up Padrão"
oModel:GetModel( "NRRDETAIL" ):SetDescription( STR0009 ) // "Responsáveis Follow-Up Padrão"

oModel:SetRelation( "NRRDETAIL", { { "NRR_FILIAL", "XFILIAL('NRR')" }, { "NRR_CFOLWP", "NRT_COD" } }, NRR->( IndexKey( 1 ) ) )
                
oModel:GetModel( "NRRDETAIL" ):SetDelAllLine( .F. )  
oModel:GetModel("NRRDETAIL" ):SetUniqueLine( { "NRR_CPART" } )


oModel:SetOptional( "NRRDETAIL" , .T. )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA173TOK(oModel)
Validações para que seja permitida a inclusão de registro
@author Clovis E. Teixeira dos Santos
@since 14/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURA173TOK(oModel)
Local lTudoOk  := .T.
Local cPart    := AllTrim(oModel:GetValue('NRRDETAIL','NRR_CPART'))
Local cModelNRT:= oModel:GetModel("NRTMASTER")

//*******************************************************
//Verificar o preenchimento dos campos de hora e duração
// conforme configuração do tipo de follow-up
//*******************************************************
If INCLUI .or. ALTERA
	If Posicione('NQS', 1 , xFilial('NQS') + cModelNRT:GetValue('NRT_CTIPOF') , 'NQS_HORAM') == '1'
	
		If Empty(cModelNRT:GetValue('NRT_HORAF')) .Or.;
			(cModelNRT:GetValue('NRT_DURACA') == '  :  ' .Or. cModelNRT:GetValue('NRT_DURACA') == '00:00')
		
			JurMsgErro(STR0011 + RetTitle('NRT_HORAF') +','+ RetTitle('NRT_DURACA'))
			lTudoOk = .F.
		
		EndIf
	
	EndIf

	If lTudoOk
	
	//*********************************************************************
	//Verificar o preenchimento dos campos de tipo de data e qtde de dias
	// quando for geração automática
	//*********************************************************************
	
		If cModelNRT:GetValue('NRT_TIPOGF') == '1'
			
			If Empty(cModelNRT:GetValue('NRT_DATAT'))
			
				JurMsgErro(STR0011 + RetTitle('NRT_DATAT'))
				lTudoOk = .F.
			
			ElseIf Empty(cModelNRT:GetValue('NRT_QTDED')) .Or. cModelNRT:GetValue('NRT_QTDED') == 0
			
				JurMsgErro(STR0011 + RetTitle('NRT_QTDED'))
				lTudoOk = .F.
			
			EndIf
		EndIf
	
	EndIf
Endif
If oModel:GetOperation() == 5
	DbSelectArea("NVD")
	DbSetOrder(2)

	If DbSeek(xFilial("NVD")+NRT->NRT_COD)
		lTudoOk:=.F.    
		Help(2,'','Há tipo de follow-up relacionado com esse modelo.','Efetue primeiramente a exclusão do relacionamento.')
	Endif    
	
	If lTudoOk
		DbSelectArea("NRO")
		DbSetOrder(4)

		If DbSeek(xFilial("NRO")+NRT->NRT_COD)
			lTudoOk:=.F.    
			Help(2,'','Há ato processual relacionado com esse modelo.','Efetue primeiramente a exclusão do relacionamento.')
		Endif    
	Endif
	
Endif


Return lTudoOk

