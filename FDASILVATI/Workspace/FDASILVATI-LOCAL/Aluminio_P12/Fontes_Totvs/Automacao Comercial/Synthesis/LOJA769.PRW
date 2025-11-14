#INCLUDE "PROTHEUS.CH"  
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "LOJA769.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA769
Cadastro dos Parametros por Estacao x Pagto

@author Carlos.Gorgulho
@since 03/07/2014
@version P11.80
*/
//-------------------------------------------------------------------	
Function LOJA769()
 
Local oBrowse	:= FWMBrowse():New()        // Objeto do Browse

oBrowse:SetAlias("MGF")       

oBrowse:SetDescription(STR0001)  	//"Parametros por estacao x pagto"

oBrowse:Activate()

Return NIL 

//-------------------------------------------------------------------
/*{Protheus.doc} MenuDef
Rotina para montagem do menu de opcoes

@author Carlos.Gorgulho
@since 03/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function MenuDef()  

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.LOJA769' OPERATION 2 ACCESS 0		// "Visualizar"
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.LOJA769' OPERATION 3 ACCESS 0    	// "Incluir"
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.LOJA769' OPERATION 4 ACCESS 0    	// "Alterar"
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.LOJA769' OPERATION 5 ACCESS 0    	// "Excluir"
                                                          
Return aRotina   

//-------------------------------------------------------------------
/*{Protheus.doc} ModelDef
Rotina para criacao do Model do cadastro de paramentros por estacao(MGF)

@author Carlos.Gorgulho
@since 03/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruMGF 	:= FWFormStruct( 1, "MGF" )						// Cria as estruturas a serem usadas no Modelo de Dados
Local oModel	:= Nil											// Modelo de dados construido  
Local bCommit  := { |oModel| Lj769Cmt( oModel ) } 				// Grava os dados

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria model da rotina ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel := MPFormModel():New("LOJ769",,, bCommit)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona componente de formulario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:AddFields( 'MGFMASTER',, oStruMGF )
                                                                                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave primaria ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:SetPrimaryKey( { "MGF_FILIAL", "MGF_CDPEST" } )
                                                                                                                                                                                                                            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descricao do Modelo de Dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:SetDescription( STR0001 ) 	// "Parametros por estacao"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descricao dos Componentes do Modelo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:GetModel( 'MGFMASTER' ):SetDescription( STR0001 )   // "Parametros por estacao"

Return oModel

//-------------------------------------------------------------------
/*{Protheus.doc} ViewDef
Rotina para criacao da View do cadstro de parametros por estacao(MGF)

@author Carlos.Gorgulho
@since 03/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( "LOJA769" )   	 	// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oStruMGF := FWFormStruct( 2, "MGF" )  		// Cria as estruturas a serem usadas na View
Local oView		:= FWFormView():New()  				// Cria o objeto de View

// Define qual Modelo de dados sera utilizado
oView:SetModel( oModel )     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona controle do tipo formulario (antiga Enchoice)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:AddField( 'VIEW_MGF', oStruMGF, 'MGFMASTER' ) 

oView:CreateHorizontalBox( 'TELA', 100 )

oView:SetOwnerView( 'VIEW_MGF', 'TELA' ) 

Return oView

//-------------------------------------------------------------------
/*{Protheus.doc} Lj769Cmt
Rotina para gravacao dos dados

@param oModel	Modelo de dados

@author Carlos.Gorgulho
@since 03/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function Lj769Cmt(oModel)

Local aArea			:= GetArea()
Local nOperation	:= oModel:GetOperation()
Local lRet			:= .T.
Local lIntPOS 		:= (SuperGetMV("MV_LJSYNT",,"0") == "1") 
     
If nOperation == MODEL_OPERATION_UPDATE .AND. lIntPOS .And. MGF->(FieldPos("MGF_POSFLG") > 0) .And. MGF->(FieldPos("MGF_POSDTE") > 0) .And. (MGF->MGF_POSFLG == "1")
   oModel:GetModel("MGFMASTER"):SetValue("MGF_POSDTE",CtoD(""))
Endif

//Grava os dados
lRet := FWFormCommit(oModel) 

RestArea( aArea )

Return lRet   