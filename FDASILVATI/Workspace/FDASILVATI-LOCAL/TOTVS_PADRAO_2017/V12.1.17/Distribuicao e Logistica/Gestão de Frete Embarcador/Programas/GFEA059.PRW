#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH" 
/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA059 Requisição de Negociação de Frete

Generico.

@sample
GFEA059()

@author Equipe Frete Embarcador
@since 03/04/2018
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFEA059()
    Local oBrowse := Nil

	oBrowse := FWMBrowse():New()
	oBrowse:setAlias("GXR")
	oBrowse:setMenuDef("GFEA059")
	oBrowse:setDescription("Requisição de Negociação de Frete")
	
	oBrowse:AddLegend("GXR_SIT=='1'", "WHITE", "Em Edição") //"Em Edição"
	oBrowse:AddLegend("GXR_SIT=='2'", "BLUE", "Requisitada") //"Requisitada"
	oBrowse:AddLegend("GXR_SIT=='3'", "YELLOW", "Em Negociação") //"Em Negociação"
	oBrowse:AddLegend("GXR_SIT=='4'", "GREEN", "Atendida") //"Atendida"
	oBrowse:AddLegend("GXR_SIT=='5'", "RED", "Cancelada") //"Cancelada"
	
	oBrowse:SetFilterDefault("GXR_CODUSU = '" + RetCodUsr() + "'") 
	
	oBrowse:Activate()
    
Return Nil  

//------------------------------------------------------------------------------
// Função MenuDef
//------------------------------------------------------------------------------

Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina TITLE "Pesquisar"				ACTION "AxPesqui"					OPERATION 1 ACCESS 0 	//"Pesquisar"
	ADD OPTION aRotina TITLE "Visualizar"				ACTION "VIEWDEF.GFEC059"			OPERATION 2 ACCESS 0 	//"Visualizar"
	ADD OPTION aRotina TITLE "Incluir"					ACTION "VIEWDEF.GFEA059"			OPERATION 3 ACCESS 0 	//"Incluir"
	ADD OPTION aRotina TITLE "Alterar"					ACTION "VIEWDEF.GFEA059"			OPERATION 4 ACCESS 0 	//"Alterar"
	ADD OPTION aRotina TITLE "Excluir"					ACTION "VIEWDEF.GFEA059"			OPERATION 5 ACCESS 0 	//"Excluir"
	ADD OPTION aRotina TITLE "Concluir Edição"			ACTION "GFEA59ConcluirEdicao(,,)"	OPERATION 10 ACCESS 0  	//"Concluir Edição"
	ADD OPTION aRotina TITLE "Retornar para Em Edição"	ACTION "GFEA59RetornarEdicao(,,)"	OPERATION 10 ACCESS 0  	//"Retornar para Em Edição"
	ADD OPTION aRotina TITLE "Cancelar"					ACTION "GFEA59Cancelar(,,)"			OPERATION 10 ACCESS 0  	//"Cancelar"

Return aRotina

//------------------------------------------------------------------------------
// Função ModelDef
//------------------------------------------------------------------------------
Static Function ModelDef()
    Local oModel   := MPFormModel():New('GFEA059', /*bPreValid*/ , /*pValid*/ , /*bComValid*/ ,/*bCancel*/ )
    Local oStruGXR := FWFormStruct(1,'GXR')

    oModel:AddFields('GFEA059_GXR', /*cOwner*/, oStruGXR)
    
    oModel:SetVldActivate ( { |oMod| GFEA059VL( oMod ) } )

Return oModel

//------------------------------------------------------------------------------
// Função ViewDef
//------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel('GFEA059')
	Local oView    := FWFormView():New()
	Local oStruGXR := FWFormStruct(2,'GXR')
	
	oView:SetModel(oModel)
	oView:AddField('GFEA059_GXR', oStruGXR, /**/ )
	
Return oView

/* Validação para os campos no Dicionário de Dados */
Function GFEA059Ret(cCodUsu,nCampo)
	Local aArray := {}
	Local cDepto := ""
	Local cRamal := ""
	
	PswOrder(1)
	
	If PswSeek( cCodUsu, .T. )  
   		aArray := PswRet() // Retorna vetor com informações do usuário
	EndIf
	
    If nCampo = 1 //fone/ramal
    	cRamal := aArray[1][20] // Retorna ramal
    	Return cRamal
    EndIF
    
    If nCampo = 2 //departamento
		cDepto := aArray[1][12] // Retorna Departamento
		Return cDepto
	EndIf
	
Return

/*/{Protheus.doc} GFEA59ConcluirEdicao
//TODO Descrição auto-gerada.
@author Leonardo Ribas Jimenez Hernandez
@since 07/05/2018
@version 1.0
@param cGXRFILIAL, characters, Filial da Requisição de Frete
@param cGXRIDREQ, characters, Requisição de Frete
@type function
/*/
Function GFEA59ConcluirEdicao(cGXRFILIAL,cGXRIDREQ)
	Local aRetSit := {.T.,""}
	Local cDescSit := "concluir a edição" //"Concluir a Edição da"
	Local lRetPerg := .T.
	Local cMsgPadrao := "Requisição de Negociação de Frete (SIGAGFE) " +chr(13)+chr(10)
	
	Default cGXRFILIAL	:= '' 
	Default cGXRIDREQ	:= '' 
	
	//Caso for chamado por outro lugar, fazer a verificação aqui
	If GXR->GXR_SIT == "1"
		lRetPerg := MsgYesNo("Deseja " + cDescSit + " da Requisição de Negociação de Frete selecionada?", Capital(cDescSit) + "?") //"Deseja "###" a requisição de frete selecionada?"
		
		If lRetPerg
			// Como a função é executada pela própria rotina, o registro já está posicionado.
			// quando a função for chamada externamente, deverá posicionar no registro para depois executar a ação.
			If !Empty(cGXRIDREQ)
				GXR->(dbSetOrder(1))
				If !GXR->(dbSeek(cGXRFILIAL + cGXRIDREQ))
					aRetSit := {.F., "Requisição de Negociação de Frete não existe na base de dados! Verifique os dados informados. Filial:("+ cGXRFILIAL +") Requisição:("+ cGXRIDREQ +") "}
				EndIf
			EndIf
			
			//Verificação existente caso função seja chamada por outro lugar
			If GXR->GXR_SIT != "1" //em edição
				aRetSit := {.F., cMsgPadrao + "A edição da Requisição de Negociação de Frete não pode ser concluída, pois ela não está Em Edição."}
			EndIf
			
			If aRetSit[1] == .T.
				RecLock("GXR", .F.)
					GXR->GXR_SIT := '2'
				GXR->(MsUnlock())
			EndIf
		EndIf
	Else
		aRetSit := {.F., cMsgPadrao + "A edição da Requisição de Negociação de Frete não pode ser concluída, pois ela não está Em Edição."}
	EndIf
	
	If aRetSit[1] == .F.
		GFEHelp(aRetSit[2])
	EndIf
Return

/*/{Protheus.doc} GFEA59RetornarEdicao
//TODO Descrição auto-gerada.
@author Leonardo Ribas Jimenez Hernandez
@since 07/05/2018
@version 1.0
@param cGXRFILIAL, characters, Filial da Requisição de Frete
@param cGXRIDREQ, characters, Requisição de Frete
@type function
/*/
Function GFEA59RetornarEdicao(cGXRFILIAL,cGXRIDREQ)
	Local aRetSit := {.T.,""}
	Local cDescSit := "retornar para Em Edição" //"retornar para Em Edição"
	Local lRetPerg := .T.
	Local cMsgPadrao := "Requisição de Negociação de Frete (SIGAGFE) " +chr(13)+chr(10)
	
	Default cGXRFILIAL	:= '' 
	Default cGXRIDREQ	:= '' 


	//Caso for chamado por outro lugar, fazer a verificação aqui
	If GXR->GXR_SIT == "2"
		lRetPerg := MsgYesNo("Deseja " + cDescSit + " a Requisição de Negociação de Frete selecionada?", Capital(cDescSit) + "?") //"Deseja "###" a requisição de frete selecionada?"
		
		If lRetPerg
			// Como a função é executada pela própria rotina, o registro já está posicionado.
			// quando a função for chamada externamente, deverá posicionar no registro para depois executar a ação.
			If !Empty(cGXRIDREQ)
				GXR->(dbSetOrder(1))
				If !GXR->(dbSeek(cGXRFILIAL + cGXRIDREQ))
					aRetSit := {.F., "Requisição de Negociação de Frete não existe na base de dados! Verifique os dados informados. Filial:("+ cGXRFILIAL +") Requisição:("+ cGXRIDREQ +") "}
				EndIf
			EndIf
			
			//Verificação existente caso função seja chamada por outro lugar
			If GXR->GXR_SIT != "2" //requisitada
				aRetSit := {.F., cMsgPadrao + "Retornar para Em Edição somente se a Requisição estiver como Requisitada."}
			EndIf
			
			If aRetSit[1] == .T.
				RecLock("GXR", .F.)
					GXR->GXR_SIT := '1'
				GXR->(MsUnlock())
			EndIf
		EndIf
	Else
		aRetSit := {.F., cMsgPadrao + "Retornar para Em Edição da Requisição de Negociação de Frete não pode ser feito, pois ela não como Requisitada."}
	EndIf
	
	If aRetSit[1] == .F.
		GFEHelp(aRetSit[2])
	EndIf
Return

/*/{Protheus.doc} GFEA59Cancelar
//TODO Descrição auto-gerada.
@author Leonardo Ribas Jimenez Hernandez
@since 18/04/2018
@version 1.0
@param cGXRFILIAL, characters, Filial da Requisição de Frete
@param cGXRIDREQ, characters, Requisição de Frete
@type function
/*/
Function GFEA59Cancelar(cGXRFILIAL,cGXRIDREQ)
	Local aRetSit := {.T.,""}
	Local cDescSit := "cancelar" //"cancelar"
	Local lRetPerg := .T.
	Local cMsgPadrao := "Requisição de Negociação de Frete (SIGAGFE) " +chr(13)+chr(10)
	
	Default cGXRFILIAL	:= '' 
	Default cGXRIDREQ	:= '' 
	
	//Caso for chamado por outro lugar, fazer a verificação aqui
	If GXR->GXR_SIT == "3" .Or. GXR->GXR_SIT == "2"
		lRetPerg := MsgYesNo("Deseja " + cDescSit + " a Requisição de Negociação de Frete selecionada?", Capital(cDescSit) + "?") //"Deseja "###" a requisição de frete selecionada?"
		
		If lRetPerg
			// Como a função é executada pela própria rotina, o registro já está posicionado.
			// quando a função for chamada externamente, deverá posicionar no registro para depois executar a ação.
			If !Empty(cGXRIDREQ)
				GXR->(dbSetOrder(1))
				If !GXR->(dbSeek(cGXRFILIAL + cGXRIDREQ))
					aRetSit := {.F., "Requisição de Negociação de Frete não existe na base de dados! Verifique os dados informados. Filial:("+ cGXRFILIAL +") Requisição:("+ cGXRIDREQ +") "}
				EndIf
			EndIf
			
			//Verificação existente caso função seja chamada por outro lugar
			// Se a situação atual da requisição é igual a 5-Cancelada não precisa efetuar o processamento
			If GXR->GXR_SIT == '5' //cancelada
				aRetSit := {.F., cMsgPadrao + "A Requisição de Negociação de Frete não pode ser cancelada, pois já se encontra nesta situação."}
			Elseif GXR->GXR_SIT != "3" .And. GXR->GXR_SIT != "2" //em negociação e requisitada
				aRetSit := {.F., cMsgPadrao + "A Requisição de Negociação de Frete não pode ser cancelada, pois somente requisições Em Negociação ou Requisitada podem ser canceladas."}
			EndIf
			
			If aRetSit[1] == .T.
				RecLock("GXR", .F.)
					GXR->GXR_SIT := '5'
				GXR->(MsUnlock())
			EndIf
		EndIf	
	Else
		aRetSit := {.F., cMsgPadrao + "O cancelamento da Requisição de Negociação de Frete não pode ser feito, pois ela não está Em Negociação ou Requisitada."}
	EndIf

	If aRetSit[1] == .F.
		GFEHelp(aRetSit[2])
	EndIf
Return

/*-------------------------------------------------------------------
Realiza a validação do formulário da requisição de frete na ativação
-------------------------------------------------------------------*/
Function GFEA059VL(oModel)
	Local lRet    	:= .T.
	Local nOpc    	:= (oModel:GetOperation())
	
	If (nOpc == MODEL_OPERATION_UPDATE .Or. nOpc == MODEL_OPERATION_DELETE) .And. GXR->GXR_SIT != '1'   
		GFEHelp("Não é possível alterar ou excluir se a Requisição de Negociação de Frete não esiver Em Edição.", "Verifique o status da Requisição, ela deve estar igual a: 1-Em Edição.")
		Return .F.
	EndIf

Return lRet