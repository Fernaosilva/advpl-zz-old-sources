#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH' //Necessita desse include quando usar MVC.
#include "dbtree.ch"
#include "plsa443.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ PLSA443  บ Autor ณEverton M. Fernandesบ Data ณ  03/05/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Fun็ใo De x Para das Terminologias TISS					    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ PLSA443                                                    ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function PLSA443(CCODTAB)
Local oDlgPrinc
Local oBrwPrinc		// variaveis para os browsers da BTP
Local oPanelPrin		// variaveis para os paineis da BTP 
Local oLayerPrin		// variaveis para os relacionamentos da BTP

Local oLayerBTU, oRelBtpBtu		// variaveis para os relacionamentos da BTU
Local oPnlUpBTU, oPnlADBTU		// variaveis para os paineis da BTU
Local oBrwUpBTU				// variaveis para os browsers da BTU

Local oLayerBVL, oRelBtpBvl, oRelBvlBtu	// variaveis para os relacionamentos da BVL
Local oPnlUpBVL, oPnlBVLBTU				// variaveis para os paineis da BVL
Local oBrwUpBVL, oBrwBVLBTU				// variaveis para os browsers da BVL

Local aCoors	:= FWGetDialogSize( oMainWnd )
Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local aPosObj		:= {}
Local aCpoBTU		:= {}
Local cAliasBTU	:= getNextAlias()

aCpoBTU := getCPOs( @aCpoBTU,"BTU" )

If Select( cAliasBTU ) <= 0 
	chkFile( "BTU",.F.,cAliasBTU )
EndIf	

DEFINE MSDIALOG oDlgPrinc TITLE ".:: Rela็ใo TISS x Protheus (De/Para) ::." FROM aCoors[ 1 ], aCoors[ 2 ] TO aCoors[ 3 ], aCoors[ 4 ] PIXEL


//--< *** Terminologias TISS *** >--
dbSelectArea( "BTP" )
BTP->( dbSetOrder( 1 ) )

//--< Montagem da tela principal >---
oLayerPrin := FWLayer():New()
oLayerPrin:Init( oDlgPrinc,.F.,.T. )
oLayerPrin:AddLine( 'LIN_MAIN',30,.F. )
oLayerPrin:AddCollumn( 'COL_MAIN',100,.T.,'LIN_MAIN' )
oPanelPrin := oLayerPrin:GetColPanel( 'COL_MAIN','LIN_MAIN' )

//--< Browse Principal >---
oBrwPrinc := FWMBrowse():New()
oBrwPrinc:SetFilterDefault("BTP_FILIAL = '"+xFilial("BTP")+"' .AND. BTP_CODTAB = '"+CCODTAB+"'" )
oBrwPrinc:SetOwner( oPanelPrin )
oBrwPrinc:SetDescription( "Terminologias TISS" )
oBrwPrinc:SetAlias( "BTP" )
oBrwPrinc:SetMenuDef( "" )
oBrwPrinc:DisableDetails()
oBrwPrinc:ForceQuitButton()
oBrwPrinc:SetProfileID( '0' )
oBrwPrinc:SetWalkthru( .F. )
oBrwPrinc:SetAmbiente( .F. )

oBrwPrinc:Activate()




//--< Define tamanho das abas superiores >---
aSize := msAdvSize()
aadd( aObjects,{ 100,100,.T.,.T. } )
aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := msObjSize( aInfo,aObjects,.T. )

//--< Cria as abas superiores >---
aTFolder := { 'Termos Alias Prin.','Termos Alias Secund.' }
oTFolder := TFolder():New( 150,0,aTFolder,,oPnlUpBTU,,,,.T.,,aPosObj[ 1 ][ 4 ],aPosObj[ 1 ][ 3 ] )


//--< *** Termos Alias Prin. *** >--
//--< Divisao dos Flayers para os Termos BTU >---
oLayerBTU := FWLayer():New()
oLayerBTU:Init( oTFolder:aDialogs[ 1 ],.F.,.T. )

oLayerBTU:AddLine( 'UP',60,.F. )
oLayerBTU:AddCollumn( 'ALLUP',100,.T.,'UP' )
oPnlUpBTU := oLayerBTU:GetColPanel( 'ALLUP','UP' )

oLayerBTU:AddLine( 'DOWN',60,.F. )
oLayerBTU:AddCollumn( 'ALLDOWN' ,100,.T.,'DOWN' )


//--< Painel Superior >---
oBrwUpBTU := FWMBrowse():New()
oBrwUpBTU:SetOwner( oPnlUpBTU )
oBrwUpBTU:SetDescription( "Rela็ใo TISS x Protheus" )
oBrwUpBTU:SetAlias( "BTU" )
oBrwUpBTU:SetMenuDef( 'PLSA443' )
oBrwUpBTU:DisableDetails()
oBrwUpBTU:SetFilterDefault( "BTU_FILIAL = '"+xFilial("BTU")+"' .AND. BTU_CODTAB = '"+CCODTAB+"' " )
oBrwUpBTU:SetProfileID( '2' )
oBrwUpBTU:SetWalkthru( .F. )
oBrwUpBTU:SetAmbiente( .F. )

oBrwUpBTU:Activate()


//--< *** Termos Alias Secund. *** >--
//--< Divisao dos Flayers para os Vinculos BVL >---
oLayerBVL := FWLayer():New()
oLayerBVL:Init( oTFolder:aDialogs[ 2 ],.F.,.T. )

oLayerBVL:AddLine( 'UP',30,.F. )
oLayerBVL:AddCollumn( 'ALLUP',100,.T.,'UP' )

oPnlUpBVL := oLayerBVL:GetColPanel( 'ALLUP','UP' )

oLayerBVL:AddLine( 'DOWN',30,.F. )
oLayerBVL:AddCollumn( 'LEFTDOWN',100,.T.,'DOWN' )
oLayerBVL:AddCollumn( 'RIGHTDOWN',50,.T.,'DOWN' )

oPnlBVLBTU	:= oLayerBVL:getColPanel( 'LEFTDOWN','DOWN' )	

//--< Painel Superior : Vinculo >---
oBrwUpBVL := FWMBrowse():New()
oBrwUpBVL:SetOwner( oPnlUpBVL )
oBrwUpBVL:SetDescription( "Vํnculo Tas TISS x Tab Protheus" )
oBrwUpBVL:SetAlias( "BVL" )
oBrwUpBVL:SetMenuDef( "" )
oBrwUpBVL:DisableDetails()
oBrwUpBVL:SetProfileID( '3' )

oBrwUpBVL:Activate()

//--< Painel Inferior : TISS x Protheus >---
oBrwBVLBTU := FWMBrowse():New()
oBrwBVLBTU:SetOwner( oPnlBVLBTU )
oBrwBVLBTU:SetDescription( "Rela็ใo TISS x Protheus" )
oBrwBVLBTU:SetAlias( cAliasBTU )
oBrwBVLBTU:SetMenuDef( "PLSA443" )
oBrwBVLBTU:DisableDetails()
oBrwBVLBTU:SetProfileID( '4' )
oBrwBVLBTU:SetColumns( aCpoBTU )

oBrwBVLBTU:Activate()


//--< Relacionamento : BTP x BVL >---
oRelBtpBvl := FWBrwRelation():New()
oRelBtpBvl:AddRelation( oBrwPrinc,oBrwUpBVL, {;
	{ "BVL_FILIAL" , "BTP_FILIAL"	},;
	{ "BVL_CODTAB" , "BTP_CODTAB"    } } )
oRelBtpBvl:Activate()

//--< Relacionamento : BTP x BTU >---
oRelBtpBtu := FWBrwRelation():New()
oRelBtpBtu:AddRelation( oBrwPrinc,oBrwUpBTU, {;
	{ "BTU_FILIAL" , "BTP_FILIAL"	},;
	{ "BTU_CODTAB" , "BTP_CODTAB"    },;
	{ "BTU_ALIAS"  , "BTP_ALIAS"     } } )
oRelBtpBtu:Activate()	

//--< Relacionamento : BVL x BTU >---
oRelBvlBtu := FWBrwRelation():New()
oRelBvlBtu:AddRelation( oBrwUpBVL,oBrwBVLBTU, {;
	{ "BTU_FILIAL" , "BVL_FILIAL"	},;
	{ "BTU_CODTAB" , "BVL_CODTAB"    },;
	{ "BTU_ALIAS"  , "BVL_ALIAS"     } } )
oRelBvlBtu:Activate()


activate MsDialog oDlgPrinc Center
	
return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ MenuDef  บ Autor ณEverton M. Fernandesบ Data ณ  03/05/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Define o menu da aplica็ใo                                 ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ PLSA443                                                    ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina Title 'Visualizar'	Action 'VIEWDEF.PLSA443' OPERATION 2 ACCESS 0
	ADD OPTION aRotina Title 'Incluir' 	Action 'VIEWDEF.PLSA443' OPERATION 3 ACCESS 0
	ADD OPTION aRotina Title 'Alterar' 	Action 'VIEWDEF.PLSA443' OPERATION 4 ACCESS 0
	ADD OPTION aRotina Title 'Excluir' 	Action 'VIEWDEF.PLSA443' OPERATION 5 ACCESS 0

Return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ ModelDef บ Autor ณEverton M. Fernandesบ Data ณ  03/05/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Define o modelo de dados da aplica็ใo                      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ PLSA443                                                    ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ModelDef()
	local oStruBTU := FWFormStruct( 1,'BTU',/*bAvalCampo*/,/*lViewUsado*/ )
	
	local oModel
	
	//--< RELACAO TISSxPROTHEUS >---
	// Cria o objeto do Modelo de Dados
	oModel := MPFormModel():New( 'PLSA443', /*bPreValidacao*/, {|| PL443VALID(oModel,BTP->BTP_CODTAB,BTP->BTP_ALIAS )}/*bPosValidacao*/,{|oModel|PL443COMM(oModel,BTP->BTP_CODTAB,BTP->BTP_ALIAS)}/*bCommit*/, /*bCancel*/ )
	
	// Adiciona ao modelo um componente de formulario
	oModel:AddFields( 'MODEL_BTU',,oStruBTU )
	
	// Adiciona a descricao do Modelo de Dados	
	oModel:SetDescription( "Rela็ใo TISS x Protheus" )
	
	// Adiciona a descricao dos Componentes do Modelo de Dados
	oModel:GetModel( 'MODEL_BTU' ):SetDescription( ".:: Rela็ใo TISSxProtheus(De/Para)  ::." )
	
	/*oModel:SetPrimaryKey( { "BTU_FILIAL","BTU_CODTAB","BTU_VLRSIS","BTU_VLRBUS","BTU_CDTERM","BTU_ALIAS" } )*/

return oModel


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PL443VALID
Realiza a valida็ใo do BTQ_HASVIN

@author    PLS TEAM
@version   1.xx
@since     01/01/2018
/*/
//------------------------------------------------------------------------------------------
Function PL443VALID(oModel,cCodTab,cAlias)
LOCAL lRet		:= .T.
LOCAL cMsg		:= ""
LOCAL oModelMaster	:= oModel:GetModel('MODEL_BTU' )
LOCAL cCodTab
LOCAL cCodVlSis
LOCAL cCodVlBus
LOCAL cCodTerm
LOCAL cCodAlias
LOCAL nOpc		:= oModel:GetOperation()
LOCAL nTab		:= oTFolder:nOption	//verifica a aba selecionada
LOCAL cAlias 		:= iif(nTab <> 2, cAlias, BVL->BVL_ALIAS) 


	// X2_UNICO: BTU_FILIAL+BTU_CODTAB+BTU_VLRSIS+BTU_VLRBUS+BTU_CDTERM+BTU_ALIAS                                                                                                                                                                                          
	cCodTab   := cCodTab
	cCodVlSis := oModelMaster:GetValue('BTU_VLRSIS')
	cCodVlBus := oModelMaster:GetValue('BTU_VLRBUS')
	cCodTerm  := oModelMaster:GetValue('BTU_CDTERM')
	cCodAlias := cAlias 

	If (nOpc <> 5)
		BTU->(DbSelectArea("BTU"))
		BTU->(DbSetOrder(1)) // BTU_FILIAL+BTU_CODTAB+BTU_ALIAS+BTU_VLRBUS
		If BTU->(dbSeek(xFilial("BTU")+cCodTab+cCodAlias+cCodVlBus))
	
			   While (BTU->(!Eof()) .AND. BTU->BTU_FILIAL == xFilial("BTU") .AND. BTU->BTU_CODTAB == cCodTab .AND. BTU->BTU_VLRSIS == cCodVlSis .AND. BTU->BTU_VLRBUS == cCodVlBus .AND. BTU->BTU_CDTERM == cCodTerm .AND. BTU->BTU_ALIAS  == cCodAlias .AND. lRet)
		                        
			      //MsgAlert("Item Duplicado","Atencao")
		      	Help( ,, 'HELP',, "Item duplicado.", 1, 0)
		      	lRet := .F.
		      	BTU->(dbSkip())
		   	EndDo
		EndIf
		BTU->(DbCloseArea())	
	EndIf

	// Funcao que atualiza o banco indicando se o termo tem vinculo com algum item do protheus na BTU.
	PLSAHASVIN(cCodTab,cCodTerm,cCodAlias)

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ ViewDef  บ Autor ณEverton M. Fernandesบ Data ณ  03/05/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Define o modelo de dados da aplica็ใo                      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ PLSA443                                                    ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ViewDef()
	// Interface de visualizacao construํda
	Local oView     := nil
	
	// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
	Local oModel	:= FWLoadModel( 'PLSA443' )
	
    // Cria as estruturas a serem usadas na View
	Local oStruBTU := FWFormStruct( 2, 'BTU' )	
	
	Local aArea      := GetArea()
	
	//Retira o campo codigo da tela
	oStruBTU:RemoveField('BTU_CODTAB')
	oStruBTU:RemoveField('BTU_ALIAS')	
	
	oView := FWFormView():New()
	
	// Define qual Modelo de dados serแ utilizado
	oView:SetModel( oModel )
	
	// Adiciona no nosso View um controle do tipo formulแrio (antiga Enchoice)
	oView:AddField( 'VIEW_BTU', oStruBTU, 'MODEL_BTU' )	
	
	RestArea( aArea )
	
// Retorna o objeto de View criado	
return oView


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณ PLPROCXMLบ Autor ณ TOTVS S/A			    บ Data ณ 02/01/13 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ Processa a Importacao Arquivo XML recebido da ANS   		  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PL443XML(cErro,cDirOri)
LOCAL lValidXML	:= .T.
LOCAL nI			:= 0
LOCAL nJ			:= 0
LOCAL nLenArqs 		:= 0
LOCAL nLenArqSch 	:= 0
LOCAL nLenXML		:= 0
LOCAL cError		:= ""  			 // Erro ao ler o arquivo xml
LOCAL cWarning		:= ""  			 // Avisos ao ler o arquivo xml
LOCAL cXMLPath		:= ""
LOCAL cSchemaPath	:= ""
LOCAL cTabCab		:= SuperGetMv("MV_TISSCAB",.F.,"87")//GetMv()
LOCAL cTexto		:= ""
//Variaveis da importa็ใo
LOCAL cCode			:= ""
LOCAL cDescri		:= ""
LOCAL cDataIni		:= ""
LOCAL cDataFim		:= ""
LOCAL cDataImp		:= ""
LOCAL cTabTiss		:= ""
LOCAL aArqSch		:= {}
LOCAL aTrbItem		:= {}
LOCAL aArquivos		:= {}
LOCAL lInclui		:= .T.

Static oXml			:= NIL
Static oTrbXml		:= Nil
DEFAULT cDirOri		:= ""

If !FWAliasInDic("BTU", .F.)
	MsgAlert(STR0040) //"Para esta funcionalidade ้ necessแrio executar os procedimentos referente ao chamado: THQGIW"
	Return()
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
//ณ Selecionar arquivos xml
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
If Empty(cDirOri)
	cDirOri	  := cGetFile("Arquivos XML |*.xml|","Selecione o diretorio de arquivos XML",,"SERVIDOR\",.T.,GETF_ONLYSERVER+GETF_RETDIRECTORY)//GETF_RETDIRECTORY+GETF_OVERWRITEPROMPT + GETF_NETWORKDRIVE + GETF_LOCALHARD +
EndIf
If Empty(cDirOri) // cancelou a janela de selecao do diretorio
	Return(.F.)
EndIf

//Carrega a lista de arquivos a ser importada
aArquivos := directory(cDirOri+"*.xml")
//aArqSch   := directory(cDirOri+"*.xsd")
nLenArqs := Len(aArquivos)
//nLenArqSch := Len(aArqSch)

DbSelectArea("BTQ")
DbSelectArea("BTP")
BTQ->(DbSetOrder(2))
BTP->(DbSetOrder(1))

oProcess:setRegua1(Len(aArquivos))

If nLenArqs = 0
	cErro += Replicate( "-", 128 ) + CRLF
	cErro += "Erro na importa็ใo." + CRLF
	cErro += "Nใo existem arquivos para serem importados." + CRLF
	cErro += Replicate( "-", 128 ) + CRLF
	lValidXML := .F.
	cTexto += cErro
Else
	AjustaTabCab(aArquivos,cTabCab)
EndIf

For nI := 1 to nLenArqs

		cXMLPath :=  AllTrim(cDirOri)+AllTrim(aArquivos[ni,1])
		oXml	 := XmlParserFile( cXMLPath,"_",@cError,@cWarning)  //carregou o XML

		If ValType(oXml) == "U"
			lValidXML := .F.
			cErro += Replicate( "-", 128 ) + CRLF
			cErro += STR0008 + CRLF
			cErro += cError + CRLF + cWarning + CRLF
			cErro += Replicate( "-", 128 ) + CRLF
			cTexto += cErro
		Else
			//Retorna a tabela de dominio e seus itens
			cTabTiss := oXml:_DOMAINTABLE:_TABLETYPE:TEXT
			aTrbItem := XmlChildEx(oXml:_DOMAINTABLE,"_ITEM") // Carrega o objeto XML com o conteudo do arquivo

			If ValType(aTrbItem) <> "A"
				lValidXML := .F.
				cErro += Replicate( "-", 128 ) + CRLF
				cErro += STR0009 + cTabTiss  + CRLF
				cErro += cError + CRLF + cWarning + CRL
				cErro += Replicate( "-", 128 ) + CRLF
				cTexto += cErro
			Else
				//Retorna a tabela de dominio


				oProcess:IncRegua1(STR0010 + cTabTiss + "( " + aArquivos[ni,1] + " )" )

				cTexto += Replicate( "-", 128 ) + CRLF
				cTexto += STR0011 + cTabTiss + "( " + aArquivos[ni,1] + " )" + CRLF
				cTexto += Replicate( "-", 128 ) + CRLF

				nLenXML := Len(aTrbItem)
				oProcess:setRegua2(nLenXML)

				If allTrim(cTabTiss) == allTrim(cTabCab)
					For nJ := 1 to nLenXML
						//Inicia valida็๕es para inserir o item
						cCode := aTrbItem[nJ]:_CODE:TEXT
						cDescri := aTrbItem[nJ]:_DESCRIPTION:TEXT
						cDataIni := StrTran(aTrbItem[nJ]:_DATESTARTVALIDITY:TEXT,'-')
						cDataFim := StrTran(aTrbItem[nJ]:_DATEENDVALIDITY:TEXT,'-')
						cDataImp := StrTran(aTrbItem[nJ]:_DATEENDDEPLOYMENT:TEXT,'-')

						//Verifica se jแ foi cadstrado o termo
						If BTP->(MsSeek(xFilial("BTP")+cCode+cDataIni))
							lInclui := .F.
						Else
							lInclui := .T.
						EndIf
						//Corre็ใo datas cabe็alho
							cDataIni := StrTran(aTrbItem[nJ]:_DATESTARTVALIDITY:TEXT,'-')
							If cDataIni == '00010101'
								cDataIni:= ''
							EndIf

							cDataFim := StrTran(aTrbItem[nJ]:_DATEENDVALIDITY:TEXT,'-')
							If cDataFim == '00010101'
								cDataFim:= ''
							EndIf

							cDataImp := StrTran(aTrbItem[nJ]:_DATEENDDEPLOYMENT:TEXT,'-')
							If cDataImp == '00010101'
								cDataImp:= ''
							EndIf

						//Inclui / Altera a tabela de terminologia
						BTP->(RecLock("BTP", lInclui))
							BTP->BTP_FILIAL := xFilial("BTP")
							BTP->BTP_CODTAB := cCode
							BTP->BTP_DESCRI := cDescri
							BTP->BTP_VIGDE  := CTOD(cDataIni)
							BTP->BTP_VIGATE := CTOD(cDataFim)
							BTP->BTP_DATFIM := CTOD(cDataImp)
							BTP->BTP_TIPVIN := '0'
						BTP->(MsUnlock())
						cTexto += STR0012 + cCode + CRLF
					Next nJ
				EndIf
				//Varre o XML
				For nJ := 1 to nLenXML
					
					//Verifica se a tabela de terminologia ja estแ cadastrada
					If BTP->(MsSeek(xFilial("BTP")+cTabTiss))

						//Le os campos e libera os objetos da mem๓ria
						If XmlNodeExist(aTrbItem[nJ],"_TUSSCode" )
							cCode := aTrbItem[nJ]:_TUSSCode:TEXT
							Freeobj(aTrbItem[nJ]:_TUSSCode)
						Else
 							cCode := aTrbItem[nJ]:_CODE:TEXT
							Freeobj(aTrbItem[nJ]:_CODE)
						EndIf

						cDescri := aTrbItem[nJ]:_DESCRIPTION:TEXT
						Freeobj(aTrbItem[nJ]:_DESCRIPTION)

						cDataIni := StrTran(aTrbItem[nJ]:_DATESTARTVALIDITY:TEXT,'-')
						If cDataIni == '00010101'
							cDataIni:= ''
						EndIf
						Freeobj(aTrbItem[nJ]:_DATESTARTVALIDITY)

						cDataFim := StrTran(aTrbItem[nJ]:_DATEENDVALIDITY:TEXT,'-')
						If cDataFim == '00010101'
							cDataFim:= ''
						EndIf
						Freeobj(aTrbItem[nJ]:_DATEENDVALIDITY)

						cDataImp := StrTran(aTrbItem[nJ]:_DATEENDDEPLOYMENT:TEXT,'-')
						If cDataImp == '00010101'
							cDataImp:= ''
						EndIf
						Freeobj(aTrbItem[nJ]:_DATEENDDEPLOYMENT)

						oProcess:IncRegua2(STR0013 + cCode)

						//Verifica se jแ foi cadastrado
						If BTQ->(MsSeek(xFilial("BTQ")+cTabTiss+PadR(cCode,len(BTQ->BTQ_CDTERM))))
							lInclui := .F.
						Else
							lInclui := .T.
						EndIf

						BTQ->(RecLock("BTQ", lInclui))
						BTQ->BTQ_FILIAL := xFilial("BTQ")
						BTQ->BTQ_CODTAB := cTabTiss
						BTQ->BTQ_DESTER := FwNoAccent(cDescri)
						BTQ->BTQ_VIGDE := CTOD(cDataIni)
						BTQ->BTQ_VIGATE := CTOD(cDataFim)
						BTQ->BTQ_DATFIM := CTOD(cDataImp)
						BTQ->BTQ_HASVIN := '0'

						If XmlNodeExist(aTrbItem[nJ],"_ReferenceManufacturer" )
							BTQ->BTQ_REFFAB := aTrbItem[nJ]:_ReferenceManufacturer:TEXT
							Freeobj(aTrbItem[nJ]:_ReferenceManufacturer)
						EndIf
						If XmlNodeExist(aTrbItem[nJ],"_Manufacturer" )
							BTQ->BTQ_FABRIC := aTrbItem[nJ]:_Manufacturer:TEXT
							Freeobj(aTrbItem[nJ]:_Manufacturer)
						EndIf
						If XmlNodeExist(aTrbItem[nJ],"_Presentation")
							BTQ->BTQ_APRESE := aTrbItem[nJ]:_Presentation:TEXT
							Freeobj(aTrbItem[nJ]:_Presentation)
						EndIf
						If XmlNodeExist(aTrbItem[nJ],"_Laboratory" )
							BTQ->BTQ_LABORA := aTrbItem[nJ]:_Laboratory:TEXT
							Freeobj(aTrbItem[nJ]:_Laboratory)
						EndIf
						If XmlNodeExist(aTrbItem[nJ],"_DetailedDescription" )
							BTQ->BTQ_DSCDET := FwNoAccent(aTrbItem[nJ]:_DetailedDescription:TEXT)
							Freeobj(aTrbItem[nJ]:_DetailedDescription)
						EndIf
						If XmlNodeExist(aTrbItem[nJ],"_Acronym" )
							BTQ->BTQ_SIGLA := aTrbItem[nJ]:_Acronym:TEXT
							Freeobj(aTrbItem[nJ]:_Acronym)
						EndIf
						If XmlNodeExist(aTrbItem[nJ],"_TUSSCode" )
							BTQ->BTQ_CDTERM := aTrbItem[nJ]:_TUSSCode:TEXT
							cCode += " - " + BTQ->BTQ_CDTERM
						Else
							BTQ->BTQ_CDTERM := cCode
						EndIf
						If XmlNodeExist(aTrbItem[nJ],"_ShippingMethod" )
							BTQ->BTQ_FENVIO := aTrbItem[nJ]:_ShippingMethod:TEXT
						EndIf
						If XmlNodeExist(aTrbItem[nJ],"_GroupCode" )
							BTQ->BTQ_CODGRU := aTrbItem[nJ]:_GroupCode:TEXT
						EndIf
						If XmlNodeExist(aTrbItem[nJ],"_GroupDescription" )
							BTQ->BTQ_DESGRU := aTrbItem[nJ]:_GroupDescription:TEXT
						EndIf
						BTQ->(dbCommit())
						BTQ->(MsUnlock())
						cTexto += STR0012 + cCode + CRLF
					Else

						cTexto += STR0014 + cCode + CRLF
					EndIf

				Next nJ
				cTexto += Replicate( "-", 128 ) + CRLF
				cTexto += CRLF + CRLF

			EndIf

		EndIf
		cErro += STR0015 + CRLF
		cErro += STR0016 + CRLF
	//Else
		/*cErro += Replicate( "-", 128 ) + CRLF
		cErro += STR0017 + CRLF
		cErro += cError + CRLF + cWarning + CRLF
		cErro += Replicate( "-", 128 ) + CRLF
		cTexto += cErro
	Endif*/

	//Libera os objetos da mem๓ria
	If Valtype(oXml) <> 'U'
		FreeObj(oXml)
		DelClassIntF()
	EndIf
	PLSLogFil(cTexto,aArquivos[ni,1]+".txt")
	cTexto := ""
	FErase ( cXMLPath )
Next nI


Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณ PLPROCXMLบ Autor ณ TOTVS S/A			    บ Data ณ 02/01/13 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ Processa a Importacao Arquivo XML recebido da ANS   		  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PL443IMP(cDir)
LOCAL cErro := " "
Private oProcess	:= nil
PRIVATE _lEnd		:= .f.
DEFAULT cDir		:= ''
oProcess := msNewProcess():new( {|_lEnd| PL443XML(@cErro,cDir) },STR0018,STR0019,.T.)
oProcess:activate()
PL443RET(@cErro)
Return ()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณ PLPROCXMLบ Autor ณ TOTVS S/A			    บ Data ณ 02/01/13 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ Processa a Importacao Arquivo XML recebido da ANS   		  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PL443RET(cErro)
LOCAL cAux 	:= ""
LOCAL aInfo	:= {}
LOCAL nPos	:= 0
LOCAL cFile	:= ""
LOCAL cFileLog:= ""
LOCAL oMemo	:= Nil
LOCAL oDlg	:= Nil
LOCAL oFonte:= Nil
LOCAL cTexto:= ""

cAux += Replicate( "-", 128 ) + CRLF
cAux += Replicate( " ", 128 ) + CRLF
cAux += STR0020 + CRLF
cAux += Replicate( " ", 128 ) + CRLF
cAux += Replicate( "-", 128 ) + CRLF
cAux += CRLF
cAux += STR0021  + CRLF
cAux += STR0022 + DtoC( dDataBase )  + CRLF
cAux += STR0023 + DtoC( Date() )  + " / " + Time()  + CRLF
cAux += STR0024 + GetEnvServer()  + CRLF
cAux += STR0025 + GetSrvProfString( "StartPath", "" )  + CRLF
cAux += STR0026 + GetSrvProfString( "RootPath" , "" )  + CRLF
cAux += STR0027 + GetVersao(.T.)  + CRLF
cAux += STR0028 + __cUserId + " " +  cUserName + CRLF
cAux += STR0029 + GetComputerName() + CRLF

aInfo   := GetUserInfo()
If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
	cAux += " "  + CRLF
	cAux += STR0030 + CRLF
	cAux += STR0021  + CRLF
	cAux += STR0031 + aInfo[nPos][1] + CRLF
	cAux += STR0032 + aInfo[nPos][2] + CRLF
	cAux += STR0033 + aInfo[nPos][5] + CRLF
	cAux += STR0024 + aInfo[nPos][6] + CRLF
	cAux += STR0034 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) )  + CRLF
EndIf
cAux += Replicate( "-", 128 ) + CRLF
cAux += CRLF
cTexto := cAux + cTexto + CRLF

cTexto += Replicate( "-", 128 ) + CRLF
cTexto +=STR0035 + DtoC( Date() ) + " / " + Time()  + CRLF
cTexto += Replicate( "-", 128 ) + CRLF

cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )

Define Font oFont Name "Mono AS" Size 5, 12

Define MsDialog oDlg Title STR0036 From 3, 0 to 340, 417 Pixel

@ 5, 5 Get oMemo Var cTexto Memo Size 200, 145 Of oDlg Pixel
oMemo:bRClicked := { || AllwaysTrue() }
oMemo:oFont     := oFont

Define SButton From 153, 175 Type  1 Action oDlg:End() Enable Of oDlg Pixel // Apaga
Define SButton From 153, 145 Type 13 Action ( cFile := cGetFile( "*.txt", "" ), If( cFile == "", .T., ;
MemoWrite( cFile, cTexto ) ) ) Enable Of oDlg Pixel

Activate MsDialog oDlg Center

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณPLSTISSVERบ Autor ณ Everton M. Fernandes  บ Data ณ 07/08/13 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ Retorna a versใo da TISS utilizada pela operadora           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PLSTISSVER(cCodRda)
local aAreaBAU	:= {} 
local cRet		:= ""
local lRpc		:= funName() == "RPC"

default cCodRda := space(6)

If ( lRpc .or. ( valType(nModulo) <> "U" .and. (nModulo == 33 .or. nModulo == 13 ) ) ) 

    aAreaBAU := BAU->(getArea())                   
	
 	BAU->(DbSetOrder(1))//BAU_FILIAL + BAU_CODIGO
	If BAU->(MsSeek(xFilial("BAU")+cCodRda,.T.))
 		cRet := BAU->BAU_TISVER
   	EndIf

	BAU->(restArea(aAreaBAU))

	If empty(cRet)
	 
		BA0->(dbSetOrder(1))
		if BA0->(msSeek(xFilial("BA0")+PLSIntPad())) 
			cRet := allTrim(BA0->BA0_TISVER)
		endIf
			
	endIf
	
//GH	
elseIf nModulo == 51 
	
	cRet := GetNewPar("MV_TISSVER", "2.02.03")
	
EndIf

Return cRet
                     
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณPL443COMM บ Autor ณ                    บ Data ณ  23/09/2014 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Realiza a valida็ใo do BTQ_HASVIN                          ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ PLSA443                                                    ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PL443COMM(oMdlDetail,cCodTab,cAlias)
Local nI      := 1
Local nOpc	:= oMdlDetail:GetOperation()
local nTab	:= oTFolder:nOption
LOCAL cAlias  := iif(nTab <> 2,cAlias, BVL->BVL_ALIAS)
	
FWFORMCOMMIT(oMdlDetail)
	
If nOpc <> 5
	BTU->(Reclock("BTU",.F.))
	BTU->BTU_CODTAB	:= cCodTab 
	BTU->BTU_ALIAS	:= cAlias 	
	BTU->(MsUnlock())
EndIf	
		
Return .T.


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} getCPOs
Retorna campos

@author    PLS TEAM
@version   1.xx
@since     11/01/2018
/*/
//------------------------------------------------------------------------------------------
static function getCPOs( aCampos,cAlias )	
	Local nI 		:= 1
	Local nJ 		:= 1
	Local aArea		:= getArea()
	Local aAreaSX3	:= SX3->( getArea() )
	Local aColumns	:= { }	
	Local aOptions	:= { }
	Local aCombo	:= { }
	Local cCombo	:= ""
	Local cCampos := ""
	
	/*	Uso do SX3 necessแrio pois na tela de termos alias secundario criamos duas abas com o mesmo Alias mudando apenas o filtro,
		sem criar o alias temporario os registros nใo ficam filtrados.
	*/ 
	dbSelectArea( 'SX3' )
	SX3->( dbSetOrder( 1 ) ) //X3_ARQUIVO
	
	if( SX3->( msSeek( cAlias ) ) )
		while( SX3->X3_ARQUIVO == cAlias )
		 	if( X3USO( SX3->X3_USADO ) .AND. cNivel >= SX3->X3_NIVEL .and. SX3->X3_BROWSE == "S" )
		 		aadd( aCampos,SX3->X3_CAMPO)
		 	endIf
			SX3->( dbSkip() )
		endDo

		SX3->( DbSetOrder( 2 ) ) // X3_CAMPO
		For	nI:=1 To Len( aCampos )
			If ( SX3->( msSeek( aCampos[nI] ) ) )
			
				aadd( aColumns, FWBrwColumn():New() )
				
				aColumns[ nJ ]:setTitle( X3Titulo() )
				aColumns[ nJ ]:setSize( SX3->X3_TAMANHO )
				aColumns[ nJ ]:setDecimal( SX3->X3_DECIMAL )
				aColumns[ nJ ]:setPicture( SX3->X3_PICTURE )
				aColumns[ nJ ]:setData( &( "{||" + aCampos[ nI ] + "}" ) )
				
				cCombo := X3CBox()
				if( ! empty( cCombo ) )
					aCombo := strToKarr( cCombo,";" )
					aColumns[ nJ ]:setOptions( aCombo )
				endIf
						
				nJ++
			endIf
		next nI
	endIf

	restArea( aAreaSX3 )
	restArea( aArea )
return aColumns


//+-------------------------------------+
/*/{Protheus.doc} AjustaTabCab 
Coloca o XML das terminologias como primeiro item do Array
@author  Lucas Nonato 
@version P11 
@since   22/06/2016
/*/
//+-------------------------------------+

Function AjustaTabCab(aArquivos, cTab)
Local aAux := {}
Local nPos 

nPos := aScan(aArquivos,{|x| 'ITEM'+Alltrim(cTab) $ UPPER(x[1])}) 
If nPos > 0 
	aAux := aArquivos[1]
	aArquivos[1] := aArquivos[nPos] 
	aArquivos[nPos] := aAux
EndIf

Return