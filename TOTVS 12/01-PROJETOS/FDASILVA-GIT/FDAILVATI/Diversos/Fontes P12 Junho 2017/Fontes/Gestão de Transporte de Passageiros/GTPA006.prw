#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'GTPA006.CH'


//-------------------------------------------------------------------
/*/{Protheus.doc} GTPA006()
Cadastro de Agências - GI6

@sample 	GTPA006()

@return 	oBrowse  Retorna o Cadastro de Agências

@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version 	P12
/*/
//-------------------------------------------------------------------
Function GTPA006( )

Local oBrowse		:= Nil

Private aRotina 	:= {}

oBrowse := FWMBrowse():New()

oBrowse:SetAlias('GI6')  
oBrowse:SetDescription(STR0001)	//Agências
oBrowse:Activate()

Return ( oBrowse )


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definição do modelo de Dados

@sample 	ModelDef()

@return 	oModel  Retorna o Modelo de Dados

@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version 	P12
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oModel 	:= MPFormModel():New('GTPA006',,{|| VldMod(oModel) } )
Local oStru	:= FWFormStruct(1,'GI6' ) 

oModel:AddFields( 'GI6MASTER', /*cOwner*/, oStru )

oModel:SetPrimaryKey( { "GI6_FILIAL", "GI6_CODIGO"} )	  
oModel:SetDescription(STR0001)//Agências 

Return ( oModel )


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definição do interface para visualizar os históricos

@sample 	ViewDef()

@return 	oView  Retorna a View

@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version 	P12
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel	:= FWLoadModel( 'GTPA006' )
Local oStru	:= FWFormStruct( 2, 'GI6' )
Local oView	:= FWFormView():New()

oView:SetModel( oModel )
oView:SetDescription(STR0001) 
oView:AddField( 'VIEW', oStru, 'GI6MASTER' )
oView:CreateHorizontalBox( 'TELA', 100 )
oView:SetOwnerView( 'VIEW', 'TELA' )

Return ( oView )


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definição do Menu
@sample MenuDef()

@return aRotina  Retorna uma array contendo o Menu

@author Hilton T. Brandão - Consultir
@since 27/01/2014
@version P12
/*/
//-------------------------------------------------------------------
Static Function MenuDef() 

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002      ACTION 'VIEWDEF.GTPA006' OPERATION 2 ACCESS 0 //Visualizar
ADD OPTION aRotina TITLE STR0003 	  ACTION 'VIEWDEF.GTPA006' OPERATION 3 ACCESS 0 //Incluir
ADD OPTION aRotina TITLE STR0004 	  ACTION 'VIEWDEF.GTPA006' OPERATION 4 ACCESS 0 //Alterar
ADD OPTION aRotina TITLE STR0005 	  ACTION 'VIEWDEF.GTPA006' OPERATION 5 ACCESS 0 //Excluir
ADD OPTION aRotina TITLE STR0006 	  ACTION 'VIEWDEF.GTPA006' OPERATION 8 ACCESS 0 //Imprimir
ADD OPTION aRotina TITLE STR0007 	  ACTION 'VIEWDEF.GTPA006' OPERATION 9 ACCESS 0 //Copiar

Return ( aRotina )


//-------------------------------------------------------------------
/*/{Protheus.doc} VldMod(oModel)
Validação de Agências
- Não permite exclusão da Agência se existir Cálculo de Comissão cadastrado na tabela GIA - Apuração de Comissões.
- Não permite exclusão da Agência se já foi gerado ítem de comissão na tabela GI9 - Comissões de Agências.
- Não permite excluir Agências que possuem Saldo.
					  
@sample 	VldMod(oModel)
					  
@param 		oModel  Modelo de Dados

@return 	lRet  Indica se a validação bem sucedida

@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version 	P12
/*/
//-------------------------------------------------------------------
Static Function VldMod(oModel)

Local nOperation 	:= oModel:GetOperation()
Local Area			:= GetArea()
Local AreaGIA		:= GIA->( GetArea() )
Local AreaGI9		:= GI9->( GetArea() )
Local AreaGII		:= GII->( GetArea() )
Local lRet 		:= .T.

If nOperation == MODEL_OPERATION_UPDATE
	
	oModel:SetValue('GI6MASTER','GI6_DTALT',DDATABASE)
	
ElseIf nOperation == MODEL_OPERATION_DELETE

	//Não é possível excluir Agência que já foi gerado cálculo de comissão	
	DbSelectArea("GIA") // Apuração de Comissões
	GIA->(DbSetOrder(2)) //GIA_FILIAL+GIA_AGENCI
	GIA->(DbGoTop())
	
	If GIA->(DbSeek(xFilial("GIA")+GI6->GI6_CODIGO))	
		Help(,,"Help", "GTPA006", STR0008, 1,0  )// "Não é possível excluir Agência que já foi gerado cálculo de comissão."
		lRet := .F.	
	EndIf
	
	//Não permite excluir Agência que possui Ítens de Comissões cadastradas
	DbSelectArea("GI9") // Comissões de Agências
	GI9->(DbSetOrder(1))//GI9_FILIAL+GI9_AGENCI
	GI9->(DbGoTop())
	
	If lRet .And. GI9->(DbSeek( xFilial("GI9") + GI6->GI6_CODIGO))
		Help(,,"Help", "GTPA006", STR0009, 1,0  )//"Não permite excluir Agências que possuem Ítens de Comissões cadastradas."
		lRet := .F.	
	EndIf

    //"Não permite excluir Agências que possuem Saldo."
	DbSelectArea("GII")
	GII->(DbSetOrder(1))// GII_FILIAL+GII_AGENCI+GII_SERIE+GII_NUMINI+GII_NUMFIM
	GII->(DbGoTop())
	
	If lRet .And. GII->(DbSeek( xFilial("GII") + GI6->GI6_CODIGO))
		Help(,,"Help", "GTPA006", STR0010, 1,0  ) //"Não permite excluir Agências que possuem Saldo."
		lRet := .F.	
	EndIf
	
EndIf

RestArea( Area )		
RestArea( AreaGIA )	
RestArea( AreaGI9 )
RestArea( AreaGII )	

Return ( lRet )



//-----------------------------------------------------------------------------
Static Function IntegDef(cXML, nTypeTrans, cTypeMessage, cVersionRec )

	Local aRet := {}

	aRet :=  U_GTPI001( cXML, nTypeTrans, cTypeMessage, cVersionRec )

Return aRet