#Include 'Protheus.ch'
#INCLUDE 'FWMVCDEF.CH' 
#include "isamqry.ch"

//--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} SmPDVMvc
 Cadastro de PDV
 @author Claudio Donizete
 @version 11
 @since 26/08/2015
 @return Nil
 @obs 
 @sample
 ..........
 */
 //--------------------------------------------------------------------------------------------------------
Function SMPDVMVC
	
	CreateZ07()
	CreateZ08()
	FWExecView(SmOpcDesc(MODEL_OPERATION_UPDATE), "SMPDVMVC", MODEL_OPERATION_UPDATE)
		
Return Nil
//--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} MenuDef
 Menu do Cadastro de PDV
 @author Claudio Donizete
 @version 11
 @since 26/08/2015
 @return Nil
 @obs 
 @sample
 ..........
 Uma função MenuDef define as operações quer serão realizadas pela
 aplicação, tais como inclusão, alteração, exclusão, etc..
 Deve retornar um array em um formato específico com as seguintes
 informações:
 1. Título;
 2. Nome da aplicação associada;
 3. Reservado;
 4. Tipo de Transação a ser efetuada.
 E que podem ser:
 1 para Pesquisar
 2 para Visualizar
 3 para Incluir
 4 para Alterar
 5 para Excluir
 6 para Imprimir
 7 para Copiar
 5. Nível de acesso;
 6. Habilita Menu Funcional;
 ..........
 */
 //--------------------------------------------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
	ADD OPTION aRotina Title 'Visualizar' Action 'VIEWDEF.SMPDVMVC' OPERATION 2 ACCESS 0
	ADD OPTION aRotina Title 'Alterar' 	Action 'VIEWDEF.SMPDVMVC' OPERATION 4 ACCESS 0
	ADD OPTION aRotina Title 'Imprimir' 	Action 'VIEWDEF.SMPDVMVC'  OPERATION 8 ACCESS 0
Return aRotina
 //--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} ModelDef
 Model do Cadastro de PDV
 @author Claudio Donizete
 @version 11
 @since 26/08/2015
 @return oModel
 @obs 
 @sample
 */
 //--------------------------------------------------------------------------------------------------------
Static Function ModelDef()
// Cria as estruturas a serem usadas no Modelo de Dados
Local oStruZ07Pai := FWFormStruct( 1, 'Z07', , /*lViewUsado*/ )
Local oStruZ08Fil := FWFormStruct( 1, 'Z08',, /*lViewUsado*/ )
Local oModel // Modelo de dados construído

	// Cria o objeto do Modelo de Dados
	oModel := MPFormModel():New('MSMPDVMVC',, {|oMdl| ValidaPdv(oMdl)} )
	// Adiciona ao modelo um componente de formulário
	oModel:AddFields( 'Z07Pai', /*cOwner*/, oStruZ07Pai )
	// Adiciona ao modelo uma componente de grid
	oModel:AddGrid( 'Z08Fil', 'Z07Pai', oStruZ08Fil )
	// Faz relacionamento entre os componentes do model
	oModel:SetRelation( 'Z08Fil', { { 'Z08_FILIAL', 'xFilial("Z08")'} }, Z08->( IndexKey( 1 ) ) )
	// Adiciona a descrição do Modelo de Dados
	oModel:SetDescription( 'Entidades' )
	// Adiciona a descrição dos Componentes do Modelo de Dados
	oModel:GetModel( 'Z08Fil' ):SetDelAllLine(.T.)
	oModel:GetModel( 'Z07Pai' ):SetDescription( 'Quantidade de PDV' )
	oModel:GetModel( 'Z08Fil' ):SetOptional(.T.)
	oModel:GetModel( 'Z08Fil' ):SetDescription( 'Entidades' )
	oModel:SetPrimaryKey( {"Z07_FILIAL"} )
	// Retorna o Modelo de dados
Return oModel
 //--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} ViewDef
 View do Cadastro de PDV
 @author Claudio Donizete
 @version 11
 @since 26/08/2015
 @return oView
 @obs 
 @sample
 ..........
 /*/
 //--------------------------------------------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oModel := FWLoadModel( 'SMPDVMVC' )
// Cria as estruturas a serem usadas na View
Local oStruZ07Pai := FWFormStruct( 2, 'Z07', , /*lViewUsado*/ )
Local oStruZ08Fil := FWFormStruct( 2, 'Z08', , /*lViewUsado*/ )
// Interface de visualização construída
Local oView
	// Cria o objeto de View
	oView := FWFormView():New()
	// Define qual Modelo de dados será utilizado
	oView:SetModel( oModel )
	// Adiciona no nosso View um controle do tipo formulário (antiga	Enchoice)
	oView:AddField( 'VIEW_Z07Pai', oStruZ07Pai, 'Z07Pai' )
	//Adiciona no nosso View um controle do tipo Grid (antiga Getdados)
	oView:AddGrid( 'VIEW_Z08Fil', oStruZ08Fil, 'Z08Fil' )
	// Cria um "box" horizontal para receber cada elemento da view
	oView:CreateHorizontalBox( 'SUPERIOR', 15 )
	oView:CreateHorizontalBox( 'INFERIOR', 85 )
	// Relaciona o identificador (ID) da View com o "box" para exibição
	oView:SetOwnerView( 'VIEW_Z07Pai', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_Z08Fil', 'INFERIOR' )
// Retorna o objeto de View criado
Return oView

//--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} GravaPdv
 ValidaPdv os dados
 @author Claudio Donizete
 @version 11
 @since 28/08/2015
 @return oView
 @obs 
 @sample
 ..........
 /*/
 //--------------------------------------------------------------------------------------------------------
Static Function ValidaPdv(oModel)
Local nChildren 	:= oModel:GetModel("Z07Pai"):GetValue("Z07_QTDE")
Local oWS      	:= WSINTEGRACAOPDV():New()
Local oJson    	:= Array(#)
Local oFilial  	:= FilialHash():New()
Local cError
Local aChildren
Local cJson
Local nI
Local cUrl           := Alltrim(GetMV("MV_URLSAAS"))
Local cEntidadeResult
Local lRet := .T.
Local cCnpj
Local cNome
Local nLinhas 
Local nLen
Local lExclui := .F.
Local cInfoEntidade
Local nX, lEmpty

If !Empty(cUrl)
	If Right(cUrl, 1) != "/"
		cUrl += "/"
	EndIf
	oWS:_URL := cURL + "wspdv/INTEGRACAOPDV.apw"
EndIf

cCnpj := JustChars(oFilial[#"CNPJ"], "0123456789")
cNome := oFilial[#"NOME"]

oJson[#"cnpj"] := cCnpj
oJson[#"description"] := oFilial[#"FANTASIA"]
oJson[#"children"] := nChildren

cJson := SmObj2Json({ oJson })

FWFreeObj(oJson)
FWFreeObj(oFilial)

oWS:cMetaInfo := cJson
lEmpty := .T.

For nX := 1 To 7
	If Empty( oWS:SetEntidade() )
		lEmpty := .T.
		Sleep(500)
	Else
		lEmpty := .F.
		Exit	
	Endif	
Next


If !lEmpty  // !Empty( oWS:SetEntidade() )
	
	cEntidadeResult := oWS:cSetEntidadeResult
	
	If SmJson2Obj(cEntidadeResult, @oJson, @cError)
		If Len(oJson) > 0
			// O retorno será sempre com um elemento, se não der erro no json
			oJson := oJson[1]
			If Empty(oJson[#"entity"])
				lRet := .F.
				Help(2,"HTTP503", "Serviço indisponível no momento (1)", "Tente novamente mais tarde")
			Else	
				If SmGrvToken(cCnpj, cNome, oJson[#"entity"])
					If !Empty(aChildren := oJson[#"children"])
						nLen := Len(aChildren)
						// Sempre apaga todas as linhas, antes de incluir as entidades, para garantir que todas as entidades referem-se ao mesmo
						// token
						nLinhas := Min(oModel:GetModel("Z08Fil"):Length(),nLen)
						// Altera as linhas que já existem
						For nI := 1 To nLinhas
							// Gravar na Z08
							oModel:GetModel("Z08Fil"):GoLine(nI)
							oModel:GetModel("Z08Fil"):LoadValue("Z08_ENTIDA", aChildren[nI])
						Next
						// Adiciona ou exclui as linhas restantes
						If nI > nLen
							nLen := oModel:GetModel("Z08Fil"):Length()
							lExclui := .T.
						Endif
						While nI <= nLen
							If lExclui
								oModel:GetModel("Z08Fil"):GoLine(nI)
								oModel:GetModel("Z08Fil"):DeleteLine()
							Else
								oModel:GetModel("Z08Fil"):AddLine()
								oModel:GetModel("Z08Fil"):LoadValue("Z08_ENTIDA", aChildren[nI])
							Endif	
							nI++
						End
						// Grava o modelo
						//FWFormCommit(oModel) // Estamos no POSVALID, então não precisa do FwFormCommit
					EndIf
				Else
					lRet := .F.
					Help(2,"HTTP503", "Serviço indisponível no momento (2)", "Tente novamente mais tarde")	
				Endif
			EndIf
		Else
			lRet := .F.
			Help(2,"HTTP503", "Serviço indisponível no momento (3)", "Tente novamente mais tarde")	
		EndIf			
	EndIf
Else
	lRet := .F.
	Help(2,"HTTP503", "Serviço indisponível no momento (4)", "Tente novamente mais tarde")	
Endif

Return lRet
//--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} VldQtdePdv
 Valida a quantidade máxima permitida de PDV
 @author Claudio Donizete
 @version 11
 @since 02/09/2015
 @return oView
 @obs 
 @sample
 ..........
 /*/
 //--------------------------------------------------------------------------------------------------------
Function VldQtdePdv
Local lRet := .T.

If M->Z07_QTDE > 50
	Help(2,"LIMITEPDV", "Quantidade informada ultrapassou o limite máximo permitido de PDV")	 
	lRet := .F.
Endif

Return lRet

//--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} CreateZ07
 Cria o registro da filial corrente na tabela Z07, caso não exista
 @author Claudio Donizete
 @version 11
 @since 28/08/2015
 @return oView
 @obs 
 @sample
 ..........
 /*/
 //--------------------------------------------------------------------------------------------------------
Function CreateZ07()

Z07->(dbSetorder(1))
If Z07->(!SMSeek(xFilial("Z07")))
	RecLock("Z07", .T.)
	Z07->Z07_FILIAL := xFilial("Z07")
	MSUnlock()
EndIf

Function CreateZ08()
Local cInfoEntidade
Local aJson
Local cError
Local nI
Local cUrl           := Alltrim(GetMV("MV_URLSAAS"))
Local lRet := .T.
Local cInfoEntidade
Local nLen
Local oWS      	:= WSINTEGRACAOPDV():New()

If !Empty(cUrl)
	If Right(cUrl, 1) != "/"
		cUrl += "/"
	EndIf
	oWS:_URL := cURL + "wspdv/INTEGRACAOPDV.apw"
EndIf

CreateZ07()

If !Empty(aJson := XSELECT #(Z08_ENTIDA) FROM (TAB Z08 WHERE Z08_FILIAL == ?xFilial("Z08")?))

	oWS:cMetaInfo := SmObj2Json(aJson)
	
	FWFreeObj(aJson)
	
	If !Empty(oWS:GetInfoEntidade()) // Pesquisa o nome a ultima sincronização das entidades
		cInfoEntidade := oWS:cGetInfoEntidadeResult
		
		If SmJson2Obj(cInfoEntidade, @aJson)
			nLen := Len(aJson)
			For nI := 1 to nLen
				Z08->(SMSeek(xFilial("Z08")+aJson[nI][#"entity"]))
				RecLock("Z08",.F.)
				Z08->Z08_NOME := 	aJson[nI][#"name"]
				Z08->Z08_LSYNC := aJson[nI][#"lastSync"]
				MsUnlock()
			Next
		EndIf
	EndIf
	FWFreeObj(aJson)
Endif	

Return Nil