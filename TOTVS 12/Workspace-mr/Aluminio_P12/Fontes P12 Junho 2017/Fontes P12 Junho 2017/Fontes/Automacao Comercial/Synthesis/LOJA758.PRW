#INCLUDE "PROTHEUS.CH"  
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "LOJA758.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA758
Cadastro de De-Para de Integracoes

@author Carlos.Gorgulho
@since 29/05/2014
@version P11.80
*/
//-------------------------------------------------------------------	
Function LOJA758()
 
Local oBrowse	:= FWMBrowse():New()        // Objeto do Browse

oBrowse:SetAlias("MGA")       

oBrowse:SetDescription(STR0001)  	//"Tabela de De-Para - Integracoes"

oBrowse:Activate()

Return NIL 

//-------------------------------------------------------------------
/*{Protheus.doc} MenuDef
Rotina para montagem do menu de opcoes

@author Carlos.Gorgulho
@since 29/05/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function MenuDef()  

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.LOJA758' OPERATION 2 ACCESS 0		// "Visualizar"
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.LOJA758' OPERATION 3 ACCESS 0    	// "Incluir"
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.LOJA758' OPERATION 4 ACCESS 0    	// "Alterar"
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.LOJA758' OPERATION 5 ACCESS 0    	// "Excluir"
ADD OPTION aRotina TITLE STR0007 ACTION 'VIEWDEF.LOJA758A' OPERATION 3 ACCESS 0    	// "Perfil"
ADD OPTION aRotina TITLE STR0008 ACTION 'VIEWDEF.LOJA758B' OPERATION 3 ACCESS 0    	// "Categ. Term."
                                                          
Return aRotina   

//-------------------------------------------------------------------
/*{Protheus.doc} ModelDef
Rotina para criacao do Model do de-para (MGA)

@author Carlos.Gorgulho
@since 29/05/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruMGA 	:= FWFormStruct( 1, "MGA" )						// Cria as estruturas a serem usadas no Modelo de Dados
Local oModel	:= Nil											// Modelo de dados construido  
Local bCommit  := { |oModel| Lj758Cmt( oModel ) } 				// Grava os dados

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria model da rotina ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel := MPFormModel():New("LOJ758",,, bCommit)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona componente de formulario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:AddFields( 'MGAMASTER',, oStruMGA )

                                                                                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave primaria ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:SetPrimaryKey( { "MGA_FILIAL", "MGA_TIPO" ,"MGA_PROTHE" } )
                                                                                                                                                                                                                            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descricao do Modelo de Dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:SetDescription( STR0006 ) 	// "De-Para de Integracoes"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descricao dos Componentes do Modelo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:GetModel( 'MGAMASTER' ):SetDescription( STR0006 )   // "De-Para de Integracoes"

//Utiliza funcao para inicializar 
oModel:SetActivate({|oModel| LJ758Act(@oModel)})

Return oModel

//-------------------------------------------------------------------
/*{Protheus.doc} ViewDef
Rotina para criacao da View do de-para (MGA)

@author Carlos.Gorgulho
@since 29/05/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( "LOJA758" )   	 	// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oStruMGA := FWFormStruct( 2, "MGA" )  		// Cria as estruturas a serem usadas na View
Local oView		:= FWFormView():New()  				// Cria o objeto de View

// Define qual Modelo de dados sera utilizado
oView:SetModel( oModel )     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona controle do tipo formulario (antiga Enchoice)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:AddField( 'VIEW_MGA', oStruMGA, 'MGAMASTER' ) 

oView:CreateHorizontalBox( 'TELA', 100 )

oView:SetOwnerView( 'VIEW_MGA', 'TELA' ) 

Return oView


//-------------------------------------------------------------------
/*{Protheus.doc} LJ745Prf
Rotina para tratamentos na ativacao do model

@param	oModel	Model MVC
    
@author Carlos.Gorgulho
@since 28/05/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ758Act(oModel)

Local aArea		:= GetArea()						// Armazena ultima area utilizada
Local cTpDePr	:= ""								// Informa o tipo do De-Para
Local lLOJA745	:= IsInCallStack("LOJA745")			// Informa se foi chamado pela rotina LOJA745
Local oViewAtu	:= FWViewActive()					// Obtem a view ativa
Local lPerfil	:= .F.								// Informa se eh de para de perfil de usuario
Local lCatTerm	:= .F.								// Informa se eh de para de categoria de terminal

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a opcao selecionada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lPerfil := oViewAtu:nBrowseOpc == 5
lCatTerm := oViewAtu:nBrowseOpc == 6

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa os campos do model³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oModel:GetOperation() == MODEL_OPERATION_INSERT

 	If lLOJA745
		cTpDePr	:= "PERFIL"
		oModel:LoadValue("MGAMASTER","MGA_PROTHE",AllTrim(cCodUsr))
	ElseIf lPerfil
		cTpDePr	:= "PERFIL"
	ElseIf lCatTerm
		cTpDePr	:= "CTGTRM"
	EndIf

	oModel:LoadValue("MGAMASTER","MGA_TIPO",cTpDePr)
	
EndIf


RestArea(aArea)

Return

//-------------------------------------------------------------------
/*{Protheus.doc} Lj746Cmt
Rotina para gravacao dos dados

@param oModel	Modelo de dados

@author Carlos.Gorgulho
@since 25/06/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function Lj758Cmt(oModel)

Local aArea			:= GetArea()  						// Armazena ultima area utilizada
Local lRet			:= .T.								// Retorno da funcao
Local lCatTerm		:= .F.								// Informa se eh de para de categoria de terminal
Local oViewAtu 		:= FWViewActive()					// Obtem a view ativa
Local cKeyPOS		:= ""								// Chave para gravacao da integracao
Local cMsgProc		:= ""  
Local cTienda		:= ""
Local nX			:= 0
Local nEmpProc		:= 0
Local aEmps         := {}
Local aCfgIni       := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a opcao selecionada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (oViewAtu:nBrowseOpc == 6) .OR. (oViewAtu:nBrowseOpc == 3 .AND. AllTrim(oModel:GetModel("MGAMASTER"):GetValue("MGA_TIPO")) == "CTGTRM")
	lCatTerm := .T. 
EndIf
                	
//Grava os dados
lRet := FWFormCommit(oModel) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Envia dados para a integracao POS  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao da tabela intermediaria MF3 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .AND. lCatTerm
	cKeyPOS := MGA->MGA_FILIAL + MGA->MGA_TIPO + MGA->MGA_PROTHE

	LJ742Emps("LOJA758",cEmpAnt,cFilAnt,@nEmpProc,@aEmps,"A",@aCfgIni)
	
	For nX := 1 to Len(aCfgIni)
		
		If Empty(aCfgIni[nX])
			Loop
		EndIf
		
		cTienda := SubStr(aCfgIni[nX],13,2) 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava tabela intermediaria MF3 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Lj742GMF3("WSBRIDGE","18","EXECUTE","MGA","02",cKeyPOS,@cMsgProc,"A",dDataBase,cTienda)
			Aviso(STR0002 , cMsgProc ,{"OK"}) //"Atenção!"   
			Loop
		EndIf                                     
	
	Next nX
	
EndIf

RestArea( aArea )

Return lRet   
