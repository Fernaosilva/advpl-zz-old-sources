#INCLUDE "JURA005.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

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
oBrowse:SetaRotina(MenuDef())
oBrowse:DisableDetails()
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
//aAdd( aRotina, { STR0006, "VIEWDEF.JURA005", 0, 8, 0, NIL } ) //"Imprimir"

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
Local oView

//--------------------------------------------------------------
//Montagem da interface via dicionario de dados
//--------------------------------------------------------------
oStructNQ6 := FWFormStruct( 2, "NQ6" )
oStructNQC := FWFormStruct( 2, "NQC" )
oStructNQE := FWFormStruct( 2, "NQE" )

oStructNQC:RemoveField( "NQC_CCOMAR" )
oStructNQE:RemoveField( "NQE_CLOC2N" )
oStructNQE:RemoveField( "NQE_CCOMAR" )


//--------------------------------------------------------------
//Montagem do View normal se Container
//--------------------------------------------------------------
//JurSetAgrp( 'NQ6',, oStructNQ6 )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:SetDescription( STR0007 ) //"Comarca Juridica"

oView:AddField( "JURA005_COMARCA" , oStructNQ6, "NQ6MASTER" )
oView:AddGrid(  "JURA005_2NIVEL"  , oStructNQC, "NQC2NIVEL"  )
oView:AddGrid(  "JURA005_3NIVEL"  , oStructNQE, "NQE3NIVEL"  )   

oView:CreateHorizontalBox( "FORMCOMARCA" , 10 )
oView:CreateHorizontalBox( "FORM2NIVEL"  , 45 )
oView:CreateHorizontalBox( "FORM3NIVEL"  , 45 )

oView:SetOwnerView( "NQ6MASTER" , "FORMCOMARCA" )
oView:SetOwnerView( "NQC2NIVEL"  , "FORM2NIVEL"  )
oView:SetOwnerView( "NQE3NIVEL"  , "FORM3NIVEL"  )

oView:AddIncrementField( "JURA005_2NIVEL" , "NQC_COD"  )	
oView:AddIncrementField( "JURA005_3NIVEL" , "NQE_COD"  )

oView:SetUseCursor( .T. )
oView:EnableControlBar( .T. )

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
Local oStructNQE := NIL
Local oModel     := NIL

//-----------------------------------------
//Monta a estrutura do formulário com base no dicionário de dados
//-----------------------------------------
oStructNQ6 := FWFormStruct(1,"NQ6")
oStructNQC := FWFormStruct(1,"NQC")
oStructNQE := FWFormStruct(1,"NQE")

//oStructNQC:RemoveField( "NQC_CCOMAR" )
//oStructNQE:RemoveField( "NQE_CLOC2N" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MpFormModel():New( "JURA005", /*Pre-Validacao*/, {|oModel|JURA005TOK(oModel)}/*Pos-Validacao*/ )
oModel:SetDescription( STR0007 ) //"Modelo de Dados da Comarca Juridica"

oModel:AddFields( "NQ6MASTER", /*cOwner*/, oStructNQ6,/*Pre-Validacao*/,/*Pos-Validacao*/)
oModel:GetModel( "NQ6MASTER" ):SetDescription( STR0008 ) //"Cabecalho Comarca Juridica"

oModel:AddGrid( "NQC2NIVEL", "NQ6MASTER" /*cOwner*/, oStructNQC, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:GetModel( "NQC2NIVEL"  ):SetDescription( STR0009 ) //"Itens Comarca Juridica"
oModel:SetRelation( "NQC2NIVEL", { { "NQC_FILIAL", "XFILIAL('NQ6')" }, { "NQC_CCOMAR", "NQ6_COD" } }, NQC->( IndexKey( 1 ) ) )

oModel:AddGrid( "NQE3NIVEL", "NQC2NIVEL" /*cOwner*/, oStructNQE, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:GetModel( "NQE3NIVEL"  ):SetDescription( STR0010 ) //"Itens Comarca Juridica"
oModel:SetRelation( "NQE3NIVEL", { { "NQE_FILIAL", "XFILIAL('NQC')" }, {"NQE_CCOMAR","NQ6_COD"},{ "NQE_CLOC2N", "NQC_COD" } }, NQE->( IndexKey( 1 ) ) )

oModel:GetModel( "NQC2NIVEL" ):SetUniqueLine( { "NQC_COD" } )
oModel:GetModel( "NQE3NIVEL" ):SetUniqueLine( { "NQE_COD" } )
                                                                  
oModel:GetModel( "NQE3NIVEL" ):SetDelAllLine( .T. )     

oModel:SetOptional( "NQE3NIVEL" , .T. )

JurSetRules( oModel, 'NQ6MASTER',, 'NQ6' )
JurSetRules( oModel, 'NQC2NIVEL',, 'NQC' )
JurSetRules( oModel, 'NQE3NIVEL',, 'NQE' )

Return oModel

Function JURA005TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()       
Local nX
Local oModelNQC := oModel:GetModel('NQC2NIVEL')
Local oModelNQE := oModel:GetModel('NQE3NIVEL')

If oModel:GetOperation() == 5
	DbSelectArea("NTD")
	DbSetOrder(3)

	If DbSeek(xFilial("NTD")+NQ6->NQ6_COD)
		lRet:=.F.    
		Help(2,'','Há Juiz relacionado com essa comarca.','Efetue primeiramente a exclusão do juiz.')
	Endif          
	
	If lRet
		DbSelectArea("NUQ")
		DbSetOrder(5)

		If DbSeek(xFilial("NUQ")+NQ6->NQ6_COD)//+NQC->NQC_COD+NQE->NQE_COD)
			lRet:=.F.    
			Help(2,'','Há Instâncias relacionada com essa      comarca.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif 	
	Endif	
Endif                        

If oModel:GetOperation() == 4       
	For nX:=1 To Len(oModelNQE:Acols)
		If	oModelNQE:Acols[nX][Len(oModelNQE:aHeader)+1]==.T.
			DbSelectArea("NUQ")
			DbSetOrder(5)
			If DbSeek(xFilial("NUQ")+oModelNQE:Acols[nX][5]+oModelNQE:Acols[nX][4]+oModelNQE:Acols[nX][2])
				lRet:=.F.    
				Help(2,'','Há Instância relacionada com essa       vara/camara.','Efetue primeiramente a exclusão do      relacionamento.')	
			Endif
		
	
			If lRet
				DbSelectArea("NTD")
				DbSetOrder(3)
				If DbSeek(xFilial("NTD")+oModelNQE:Acols[nX][5]+oModelNQE:Acols[nX][4]+oModelNQE:Acols[nX][2])
					lRet:=.F.    
					Help(2,'','Há juiz relacionado com essa vara/camara','Efetue primeiramente a exclusão do      relacionamento.')	
				Endif
	        Endif
	    Endif    
	Next
	
	If lRet
		For nX:=1 To Len(oModelNQC:Acols)
			If	oModelNQC:Acols[nX][Len(oModelNQC:aHeader)+1]==.T.
				DbSelectArea("NUQ")
				DbSetOrder(5)
				If DbSeek(xFilial("NUQ")+oModelNQE:Acols[nX][5]+oModelNQE:Acols[nX][4])
					lRet:=.F.    
					Help(2,'','Há Instância relacionada com esse       forum/tribunal.','Efetue primeiramente a exclusão do      relacionamento.')	
				Endif
			
	
				If lRet
					DbSelectArea("NTD")
					DbSetOrder(3)
					If DbSeek(xFilial("NTD")+oModelNQE:Acols[nX][5]+oModelNQE:Acols[nX][4])
						lRet:=.F.    
						Help(2,'','Há juiz relacionado com esse            forum/tribunal','Efetue primeiramente a exclusão do      relacionamento.')	
					Endif
	        	Endif
			Endif
		Next	
				
	Endif 
Endif	
RestArea(aArea)
Return lRet