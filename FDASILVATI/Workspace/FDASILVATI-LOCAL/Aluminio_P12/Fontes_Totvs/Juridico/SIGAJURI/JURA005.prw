#INCLUDE "JURA005.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//Utilização de variável static para não utilizar a função FWAliasInDic a cada validação, comprometendo a performance das rotinas
Static lNY3InDic:= Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA005
Comarca Juridica

@author Raphael Zei Cartaxo Silva
@since 23/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA005()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias("NQ6")
oBrowse:SetLocate()
//oBrowse:DisableDetails()
JurSetLeg( oBrowse, "NQ6" )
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

@author Raphael Zei Cartaxo Silva
@since 23/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) //"Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA005", 0, 2, 0, NIL } ) //"Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA005", 0, 3, 0, NIL } ) //"Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA005", 0, 4, 0, NIL } ) //"Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA005", 0, 5, 0, NIL } ) //"Excluir"
aAdd( aRotina, { STR0006, "VIEWDEF.JURA005", 0, 8, 0, NIL } ) //"Imprimir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Comarca Juridica

@author Raphael Zei Cartaxo Silva
@since 23/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel := FwLoadModel( "JURA005" )
Local oStructNQ6
Local oStructNQC
Local oStructNQE
Local oStructNY3
Local oView

Default lNY3InDic:= FWAliasInDic("NY3")

//--------------------------------------------------------------
//Montagem da interface via dicionario de dados
//--------------------------------------------------------------
oStructNQ6 := FWFormStruct( 2, "NQ6" )
oStructNQC := FWFormStruct( 2, "NQC" )
oStructNQE := FWFormStruct( 2, "NQE" )

If lNY3InDic
	oStructNY3 := FWFormStruct( 2, "NY3" )	
EndIf

oStructNQC:RemoveField( "NQC_CCOMAR" )
oStructNQE:RemoveField( "NQE_CLOC2N" )

If lNY3InDic
	oStructNY3:RemoveField( "NY3_CLOC3N" )	// Remove o campo "NY3_CLOC3N" da visualização do grid para o usuario
EndIf

//--------------------------------------------------------------
//Montagem do View normal se Container
//--------------------------------------------------------------
JurSetAgrp( 'NQ6',, oStructNQ6 )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:SetDescription( STR0007 ) //"Comarca Juridica"

oView:AddField( "JURA005_COMARCA" 	, oStructNQ6	, "NQ6MASTER" )

oView:AddGrid(  "JURA005_2NIVEL"  	, oStructNQC	, "NQC2NIVEL"  )
oView:AddGrid(  "JURA005_3NIVEL"  	, oStructNQE	, "NQE3NIVEL"  )

If lNY3InDic
	oView:AddGrid(  "JURA005_NY3DETAIL", oStructNY3	, "NY3DETAIL"  )
EndIf

oView:CreateHorizontalBox( "FORMCOMARCA" 	, 10 )
oView:CreateHorizontalBox( "FORM2NIVEL"  	, 35 )
oView:CreateHorizontalBox( "FORM3NIVEL"  	, 35 )

If lNY3InDic
	oView:CreateHorizontalBox( "FORMNY3DETAIL", 20 )
EndIf

oView:SetOwnerView( "NQ6MASTER" , "FORMCOMARCA" )
oView:SetOwnerView( "NQC2NIVEL" , "FORM2NIVEL"  )
oView:SetOwnerView( "NQE3NIVEL" , "FORM3NIVEL"  )

If lNY3InDic
	oView:SetOwnerView( "NY3DETAIL" , "FORMNY3DETAIL" )
EndIf

oView:AddIncrementField( "NQC2NIVEL" , "NQC_COD"  )	
oView:AddIncrementField( "NQE3NIVEL" , "NQE_COD"  )

oView:SetUseCursor( .T. )
oView:EnableControlBar( .T. )

oView:EnableTitleView( "JURA005_2NIVEL"	)

If lNY3InDic
	oView:EnableTitleView( "JURA005_NY3DETAIL")
EndIf	
oView:EnableTitleView( "JURA005_3NIVEL"		)

Return oView
	
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Comarca Juridica

@author Raphael Zei Cartaxo Silva
@since 23/04/09
@version 1.0

@obs NQ6MASTER - Cabecalho Comarca Juridica / NQCDETAIL - Itens Comarca Juridica
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStructNQ6 := NIL
Local oStructNQC := NIL
Local oStrcutNY3 := NIL
Local oStructNQE := NIL
Local oModel      := NIL

Default lNY3InDic:= FWAliasInDic("NY3")

//-----------------------------------------
//Monta a estrutura do formulário com base no dicionário de dados
//-----------------------------------------
oStructNQ6 := FWFormStruct(1,"NQ6")
oStructNQC := FWFormStruct(1,"NQC")

If lNY3InDic
	oStructNY3 := FWFormStruct(1,"NY3")
EndIf
oStructNQE := FWFormStruct(1,"NQE")

oStructNQC:RemoveField( "NQC_CCOMAR" )
oStructNQE:RemoveField( "NQE_CLOC2N" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MpFormModel():New( "JURA005", /*Pre-Validacao*/, /*Pos-Validacao*/,{|oX|JA005Commit(oX)}/*Commit*/ )
oModel:SetDescription( STR0007 ) //"Modelo de Dados da Comarca Juridica"

oModel:AddFields( "NQ6MASTER", /*cOwner*/, oStructNQ6,/*Pre-Validacao*/,/*Pos-Validacao*/)
oModel:GetModel( "NQ6MASTER" ):SetDescription( STR0008 ) //"Cabecalho Comarca Juridica"

// NQC - Localização 2º Nivel
oModel:AddGrid( "NQC2NIVEL", "NQ6MASTER" /*cOwner*/, oStructNQC, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:GetModel( "NQC2NIVEL"  ):SetDescription( STR0009 ) //"Itens Comarca Juridica"
oModel:SetRelation( "NQC2NIVEL", { { "NQC_FILIAL", "XFILIAL('NQC')" }, { "NQC_CCOMAR", "NQ6_COD" } }, NQC->( IndexKey( 1 ) ) )

// NQE - Localização 3º Nivel
oModel:AddGrid( "NQE3NIVEL", "NQC2NIVEL" /*cOwner*/, oStructNQE, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:GetModel( "NQE3NIVEL"  ):SetDescription( STR0010 ) //"Itens Comarca Juridica"
oModel:SetRelation( "NQE3NIVEL", { { "NQE_FILIAL", "XFILIAL('NQE')" }, { "NQE_CLOC2N", "NQC_COD" } }, NQE->( IndexKey( 1 ) ) )

// NY3 - SubVara
If lNY3InDic
	oModel:AddGrid( "NY3DETAIL", "NQE3NIVEL" /*cOwner*/, oStructNY3, {|oX|JA005VGrdNY3(oX)} /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
	oModel:GetModel( "NY3DETAIL"  ):SetDescription( STR0011 )  //"Cadastro de Subvara"
	oModel:SetRelation( "NY3DETAIL", { { "NY3_FILIAL", "XFILIAL('NY3')" }, { "NY3_CLOC3N", "NQE_COD" } }, NY3->( IndexKey( 1 ) ) )
EndIF

oModel:GetModel( "NQC2NIVEL" ):SetUniqueLine( { "NQC_COD" } )
oModel:GetModel( "NQE3NIVEL" ):SetUniqueLine( { "NQE_COD" } )
If lNY3InDic
	oModel:GetModel( "NY3DETAIL" ):SetUniqueLine( { "NY3_COD" } )
EndIF
oModel:GetModel( "NQE3NIVEL" ):SetDelAllLine( .T. )     

oModel:SetOptional( "NQE3NIVEL" , .T. )
If lNY3InDic
	oModel:SetOptional( "NY3DETAIL" , .T. )
EndIF

JurSetRules( oModel, 'NQ6MASTER',, 'NQ6' )
JurSetRules( oModel, 'NQC2NIVEL',, 'NQC' )
JurSetRules( oModel, 'NQE3NIVEL',, 'NQE' )
If lNY3InDic
	JurSetRules( oModel, 'NY3DETAIL',, 'NY3' ) 
EndIF

//oModel:SetOnDemand()

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA005Commit
Commit de dados de Comarca Jurídica

@author Jorge Luis Branco Martins Junior
@since 17/08/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA005Commit(oModel)
Local lRet := .T.
Local cCod := oModel:GetValue("NQ6MASTER","NQ6_COD")
Local nOpc := oModel:GetOperation()

	FWFormCommit(oModel)

	If nOpc == 3  // Se for Inclusão
		lRet := JurSetRest('NQ6',cCod)
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA005VGrdNY3
Valida o grid da NY3.
 O Grid de NY3 (Cadastro subvara) só poderá estar preenchido se o
 Grid NQE (localização 3º NIvel)estiver populado.

@author Rafael Rezende Costa
@since 10/01/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA005VGrdNY3(oModel)
Local lRet 				:= .T.                    							
Local aArea        := GetArea()
Local aAreaNQC 	  := NQC->( GetArea() )
Local aAreaNQE 	  := NQE->( GetArea() )
Local aAreaNY3
Local aSaveLines  := FWSaveRows()  									    // Guarda a posicão dos grids  
Local oModel2 	    := FwModelActive() 							     // Model Ativo
Local oModelNQE   := oModel2:GetModel("NQE3NIVEL")	// Informações sobre o grid de NQE (3º Nível)

Default lNY3InDic:= FWAliasInDic("NY3")

If lNY3InDic
	aAreaNY3 := NY3->( GetArea() )
EndIF

/*/
  oModelNQE:GetValue("NQE_DESC")					    --> Informação do campo Descrição da tabela NQE
  oModel2:GetModel("NQE3NIVEL"):IsDeleted() --> Verifica se a descrição do 3º Nível esta deletada 
*/
	
	DO CASE 
	 // Verifica se a descrição do 3º Nível não esta deletada 
 	 Case oModel2:GetModel("NQE3NIVEL"):IsDeleted() 
		  JurMsgErro(STR0012) 			 //"É necessário que o grid do 3º nível esteja preenchido para cadastrar as subvara(s) !"
			lRet := .F.			
			
	 // Verifica se o campo esta preenchido e se não esta deletada. 		 	 
	 Case Empty(Alltrim(oModelNQE:GetValue("NQE_DESC"))) .and. !oModel2:GetModel("NQE3NIVEL"):IsDeleted()
		  JurMsgErro(STR0012)			  //"É necessário que o grid do 3º nível esteja preenchido para cadastrar as subvara(s) !"
			lRet := .F.
			
	 OTHERWISE
	 		lRet := .T.
	ENDCASE         

FWRestRows( aSaveLines ) // Restaura os posicionamentos	

// Restura a posição dos ponteiros da tabela
RestArea( aArea )
RestArea( aAreaNQC )
RestArea( aAreaNQE )

If lNY3InDic
	RestArea( aAreaNY3 )
EndIf

Return lRet                 

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA005NY3()
Filtra consulta padrão de localização de 4. nivel conforme localização de 3. nivel
Uso no cadastro de Instância.

@Return cRet	 	Comando para filtro
@#JURA005NY3()

@author Rafael Rezende Costa
@since 12/01/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA005NY3()
Local aArea        := GetArea()
Local aSaveLines  := FWSaveRows()
Local	 oModel		    := FwModelActive()  // Tela Ativa
Local oModelNQE	  := oModel:GetModel( "NQE3NIVEL" )	
local cCodNQE		  := oModelNQE:GetValue("NQE_COD")
Local cRet 		   	:= "@#@#"

Default lNY3InDic:= FWAliasInDic("NY3")

If lNY3InDic	
	If !Empty(Alltrim(cCodNQE)) 
		cRet := "@#NY3->NY3_CLOC3N == '"+ cCodNQE +"'@#"
	EndIf		 
EndIf

RestArea( aArea )
FWRestRows( aSaveLines )

Return cRet