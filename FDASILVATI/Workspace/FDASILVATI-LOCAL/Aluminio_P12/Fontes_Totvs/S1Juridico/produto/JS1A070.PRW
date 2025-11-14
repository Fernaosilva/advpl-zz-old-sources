#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JS1A070
Cadastro de Contatos

@author Sandro Constancio Ferreira	
@since 30/06/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JS1A070(xRotAuto,nOpcAuto)
Local oMBrowse

If xRotAuto == Nil
	DEFINE FWMBROWSE oMBrowse ALIAS "SU5" DESCRIPTION "Cadastro de Contatos"
	ACTIVATE FWMBROWSE oMBrowse
Else  
	aRotina := MenuDef()
	FWMVCRotAuto(ModelDef(),"SU5",nOpcAuto,{{"JS1A070_SU5",xRotAuto}})
Endif

Return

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

@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE "Visualizar" ACTION "VIEWDEF.JS1A070" OPERATION MODEL_OPERATION_VIEW 	ACCESS 0
ADD OPTION aRotina TITLE "Incluir"    ACTION "VIEWDEF.JS1A070" OPERATION MODEL_OPERATION_INSERT ACCESS 0
ADD OPTION aRotina TITLE "Alterar"    ACTION "VIEWDEF.JS1A070" OPERATION MODEL_OPERATION_UPDATE ACCESS 143
ADD OPTION aRotina TITLE "Excluir"    ACTION "VIEWDEF.JS1A070" OPERATION MODEL_OPERATION_DELETE ACCESS 144

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados do Cadastro de Contatos

@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := Nil

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New("JS1A070",/*Pre-Validacao*/,{ | oX | TK070TUDOK( oX ) } /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields("JS1A070_SU5", Nil , FWFormStruct(1,"SU5"),/*Pre-Validacao*/,/*Pos-Validacao*/,/*Carga*/)

Return(oModel)
//-------------------------------------------------------------------
/*/ { Protheus.doc } TK070TUDOK
Executa as de validação antes de confirmar as alterações do Model

@author Sandro Constancio Ferreira
@since 30/06/11
@version 1.0
/*/
//-------------------------------------------------------------------//
Static Function TK070TUDOK( oModel )
Local lRet     := .T.
Local aArea    := GetArea()


if ( oModel:GetOperation() == 3)
	DbSelectArea("SU5")
	DbSetOrder(1)
	If DbSeek(xFilial("SU5") +  FwFldGet( 'U5_CODCONT'))
		Help(2,"EXISTCONT","Este código já foi informado em outro contato","Informe outro código para este contato.")
		
		lRet := .F.
	Endif
Endif        

If oModel:GetOperation() == 5
	DbSelectArea("NRT")
	DbSetOrder(8)

	If DbSeek(xFilial("NRT")+SU5->U5_CODCONT)
		lRet:=.F.    
		Help(2,'','Há modelo de follow-up relacionado com esse contato.','Efetue primeiramente a exclusão do relacionamento.')
	Endif 
	
	If lRet                
		DbSelectArea("NUQ")
		DbSetOrder(6)
		If DbSeek(xFilial("NUQ")+SU5->U5_CODCONT)
			lRet:=.F.                
			Help(2,'','Há instâncias relacionadas com esse     contato.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif
	Endif	 
	
	If lRet                
		DbSelectArea("NTA")
		DbSetOrder(8)
		If DbSeek(xFilial("NTA")+SU5->U5_CODCONT)
			lRet:=.F.                
			Help(2,'','Há follow-up relacionado com esse       contato.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif
	Endif	 
	
Endif



RestArea( aArea )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Visualizador de dados do Cadastro de Contatos

@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel := FWLoadModel("JS1A070")

oView := FWFormView():New()     
oView:SetModel(oModel)
oView:AddField( "JS1A070_SU5" , FWFormStruct(2,"SU5"))   
oView:CreateHorizontalBox("ALL",100)
oView:SetOwnerView("JS1A070_SU5","ALL")

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewWebDef
Gera o XML para o Portal

@param  nOperation	Tipo da operação
@param  cPk					Chave primaria para busca
@param	cFormMVC		Nome do View
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewWebDef(nOperation, cPk, cFormMVC)
Local	oView := ViewDef()
Return( oView:GetXML2Web(nOperation, cPk, cFormMVC) )   


//-------------------------------------------------------------------
/*/{Protheus.doc} MYTESTSU5
Teste para rotina automatica usando MSEXECAUTO

@version 1.0
/*/
//-------------------------------------------------------------------
User Function MYTESTSU5() 
Local aDadosCli := {} 

RpcSetType( 3 ) 
RpcSetEnv( '01', '01'  ) 
 
// Teste Inclusao 
aDadosCont := {}
aAdd( aDadosCont, { "U5_CODCONT"     , "001002"           , NIL } ) 
aAdd( aDadosCont, { "U5_CONTAT"    , "TESTE CONTATO"    , NIL } ) 
aAdd( aDadosCont, { "U5_EMAIL"  , "TESTE@TOTVS.COM.BR"    , NIL } ) 

lMsErroAuto := .F.
MSExecAuto( { | x, y | JS1A070( x, y ) } , aDadosCont, 3 ) 

If lMsErroAuto
	If __lSX8
		RollBackSX8() 
	EndIf
	
	MostraErro() 
Else
	If __lSX8
		ConFirmSX8() 
	EndIf
	
	MsgInfo('Contato inserido com sucesso.')
EndIf


//
// Teste Alteracao 
//
aDadosCont := {}
aAdd( aDadosCont, { "U5_CODCONT"     , "001002"           , NIL } ) 
aAdd( aDadosCont, { "U5_CONTAT"    , "TESTE CONTATO ALTERADO"    , NIL } ) 
aAdd( aDadosCont, { "U5_EMAIL"  , "TESTE@TOTVS.COM.BR"    , NIL } ) 

lMsErroAuto := .F.
MSExecAuto( { | x, y | JS1A070( x, y ) } , aDadosCont, 4 ) 

If lMsErroAuto
	If __lSX8
		RollBackSX8() 
	EndIf
	
	MostraErro() 
Else
	If __lSX8
		ConFirmSX8() 
	EndIf
	
	MsgInfo('Contato alterado com sucesso.')
EndIf


// 
// Teste Exclusao
//
aDadosCont := {}
aAdd( aDadosCont, { "U5_CODCONT"     , "001002"           , NIL } ) 
aAdd( aDadosCont, { "U5_CONTAT"    , "TESTE CONTATO"    , NIL } ) 


lMsErroAuto := .F.
MSExecAuto( { | x, y | JS1A070( x, y ) } , aDadosCont, 5 ) 

If lMsErroAuto
	If __lSX8
		RollBackSX8() 
	EndIf
	
	MostraErro() 
Else
	If __lSX8
		ConFirmSX8() 
	EndIf
	
	MsgInfo('Contato excluido com sucesso.')
EndIf

RpcClearEnv() 

Return NIL
