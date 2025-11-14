#INCLUDE "JURA062.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA062
Valores Atualizáveis

@author Juliana Iwayama Velho
@since 18/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA062()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0001 ) 
oBrowse:SetAlias( "NW8" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NW8" )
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

@author Juliana Iwayama Velho
@since 19/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0002, "PesqBrw"        , 0, 1, 0, .T. } )  //"Pesquisar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA062", 0, 2, 0, NIL } ) //"Visualizar"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA062", 0, 3, 0, NIL } ) //"Incluir"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA062", 0, 4, 0, NIL } ) //"Alterar"
aAdd( aRotina, { STR0006, "VIEWDEF.JURA062", 0, 5, 0, NIL } ) //"Excluir"
//aAdd( aRotina, { STR0007, "VIEWDEF.JURA062", 0, 8, 0, NIL } ) //"Imprimir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Valores Atualizáveis

@author Juliana Iwayama Velho
@since 19/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA062" )
Local oStruct := FWFormStruct( 2, "NW8" )

JurSetAgrp( "NW8",, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA062", oStruct, "NW8MASTER"  )
oView:CreateHorizontalBox( "NW8MASTER" , 100 )
oView:SetOwnerView( "JURA062", "NW8MASTER" )

oView:SetDescription( STR0001 )
oView:EnableControlBar( .T. )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Valores Atualizáveis

@author Juliana Iwayama Velho
@since 19/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel  := NIL
Local oStruct := FWFormStruct( 1, "NW8" )
//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA062", /*Pre-Validacao*/, {|oX| JA002TOK(oX)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NW8MASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) 

oModel:GetModel( "NW8MASTER" ):SetDescription( STR0009 )

JurSetRules( oModel, "NW8MASTER",, "NW8" )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002VTipo
Valida o tipo do campo

@param 	cCampo  	Nome do campo
@param 	cTipo  		Tipo do campo  

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 11/02/10
@version 1.0
/*/
//-------------------------------------------------------------------                            
Function JA002VTipo(cCampo,cTipo)
Local lRet := IIF(FieldDIC( cCampo,2, SubStr(cCampo,1,3)) == cTipo,.T.,.F.)

If !lRet                
    JurMsgErro(STR0010)
EndIf

Return lRet    

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002TOK
Valida informações ao salvar.

@param 	oModel  	Model a ser verificado	
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 11/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002TOK(oModel)
Local lRet := .T.

//Se o tipo de data for juros, é necessário escolher o campo de data
If FwFldGet('NW8_DJUROS') == '4' .And. Empty(FwFldGet('NW8_CDATAJ'))
	lRet := .F.
    JurMsgErro(STR0011+Rettitle('NW8_CDATAJ'))
EndIf

Return lRet
        
//-------------------------------------------------------------------
/*/{Protheus.doc} JANW8CONFG
Realiza a carga inicial da configuração dos campos valores atualizaveis

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Sandro Constancio Ferreira
@since 27/06/11
@version 1.0

/*/
//------------------------------------------------------------------- 
/*Function JANW8CONFG()
Local lRet     := .T.
Local oModel   := ModelDef()
Local aArea    := GetArea()
Local aAreaNW8 := NW8->( GetArea() )
Local aDados   := {} 
Local aErro    := {}
Local nI       := 0

NW8->(dbGoTop())

If !(NW8->(DBSEEK(XFILIAL("NW8"))))
	
	aDados := {}
	
	aAdd( aDados, {'01','NT2','NT2_VALOR' ,'NT2_DATA'  ,'NT2_VLRATU','3',''          ,'NT2_DTULAT','NT2_PERMUL'} )
	
	aAdd( aDados, {'01','NSZ','NSZ_VLCAUS','NSZ_DTCAUS','NSZ_VACAUS','3',''          ,'NSZ_DTULAT','NSZ_PERMUL'} )
	aAdd( aDados, {'02','NT2','NT2_VALOR' ,'NT2_DATA'  ,'NT2_VLRATU','3',''          ,'NT2_DTULAT','NT2_PERMUL'} )
	aAdd( aDados, {'03','NSY','NSY_PEVLR' ,'NSY_PEDATA','NSY_PEVLRA','4','NSY_DTJURO','NSY_DTULAT','NSY_PERMUL'} )
	aAdd( aDados, {'04','NSZ','NSZ_VLENVO','NSZ_DTENVO','NSZ_VAENVO','4','NSZ_DTCONS','NSZ_DTULAT','NSZ_PERMUL'} )
	aAdd( aDados, {'05','NSY','NSY_V1VLR' ,'NSY_V1DATA','NSY_V1VLRA','4','NSY_DTJURO','NSY_DTULAT','NSY_PERMUL'} )
	aAdd( aDados, {'06','NSY','NSY_V2VLR' ,'NSY_V2DATA','NSY_V2VLRA','3',''          ,'NSY_DTULAT','NSY_PERMUL'} )
	aAdd( aDados, {'07','NSY','NSY_TRVLR' ,'NSY_TRDATA','NSY_TRVLRA','3',''     	 ,'NSY_TRDATA','NSY_PERMUL'} )
	aAdd( aDados, {'08','NSY','NSY_VLCONT','NSY_DTCONT','NSY_VLCONA','3',''			 ,'NSY_DTULAT','NSY_PERMUL'} )
	aAdd( aDados, {'06','NSZ','NSZ_VACAUS','NSZ_DTINCL','NSZ_PERENC','1',''			 ,'NSZ_DTENVO','NSZ_PERMUL'} )
	
	oModel:SetOperation( 3 )
	oModel:Activate()		
	
	For nI := 1 To Len( aDados )
			
		If !oModel:SetValue("NW8MASTER",'NW8_COD',aDados[nI][1]) .Or. !oModel:SetValue("NW8MASTER",'NW8_CTABEL',aDados[nI][2]) .Or.;
			!oModel:SetValue("NW8MASTER",'NW8_CCAMPO',aDados[nI][3]) .Or. !oModel:SetValue("NW8MASTER",'NW8_CDATA',aDados[nI][4]) .Or.;
			!oModel:SetValue("NW8MASTER",'NW8_CCMPAT',aDados[nI][5]) .Or. !oModel:SetValue("NW8MASTER",'NW8_DJUROS',aDados[nI][6]) .Or.;
			!oModel:SetValue("NW8MASTER",'NW8_CDATAJ',aDados[nI][7]) .Or. !oModel:SetValue("NW8MASTER",'NW8_CDATAU',aDados[nI][8]) .Or.;
			!oModel:SetValue("NW8MASTER",'NW8_CMULTA',aDados[nI][9])
			
			lRet := .F.
			JurMsgErro( STR0012 )
			Exit
		EndIf
		
		If	lRet
			If ( lRet := oModel:VldData() )
				oModel:CommitData()				
				If __lSX8
					ConfirmSX8()
				EndIf
			Else
				aErro := oModel:GetErrorMessage()
				JurMsgErro(aErro[6])				
			EndIf
		EndIf
			
	Next

	oModel:DeActivate()
	
Else
	lRet := .F.
  //	JurMsgErro( STR0011 )
EndIf

RestArea(aAreaNW8)
RestArea(aArea)

Return lRet
*/

