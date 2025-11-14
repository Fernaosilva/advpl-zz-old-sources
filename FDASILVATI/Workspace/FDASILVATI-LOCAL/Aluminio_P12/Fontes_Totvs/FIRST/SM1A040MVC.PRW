#Include 'Protheus.ch'
#INCLUDE 'FWMVCDEF.CH' 
#include "isamqry.ch"

//--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} Sm1SA2A01
 Cadastro de endereço alternativo em MVC
 @author Claudio Donizete
 @version 11
 @since 21/08/2015
 @return Nil
 @obs 
 @sample
 ..........
 */
 //--------------------------------------------------------------------------------------------------------
Function SM1A040MVC
local oBrowse

	// Instanciamento da Classe de Browse
	oBrowse := FWMBrowse():New()
	// Definição da tabela do Browse
	oBrowse:SetAlias('SA2')
	oBrowse:SetDescription('Cadastro de Endereço Alternativo')
	oBrowse:setaRotina(menudef())
	 
	// Ativação da Classe
	oBrowse:Activate()

Return Nil
//--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} MenuDef
 Menu do Cadastro de endereço alternativo em MVC
 @author Claudio Donizete
 @version 11
 @since 21/08/2015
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
	 ADD OPTION aRotina Title 'Visualizar' Action 'VIEWDEF.SM1A040MVC' OPERATION 2 ACCESS 0
	 ADD OPTION aRotina Title 'Incluir' 	Action 'VIEWDEF.SM1A040MVC' OPERATION 3 ACCESS 0
	 ADD OPTION aRotina Title 'Alterar' 	Action 'VIEWDEF.SM1A040MVC' OPERATION 4 ACCESS 0
	 ADD OPTION aRotina Title 'Excluir' 	Action 'VIEWDEF.SM1A040MVC' OPERATION 5 ACCESS 0
	 ADD OPTION aRotina Title 'Imprimir' 	Action 'VIEWDEF.SM1A040MVC'  OPERATION 8 ACCESS 0
 Return aRotina
 //--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} ModelDef
 Model do Cadastro de endereço alternativo em MVC
 @author Claudio Donizete
 @version 11
 @since 21/08/2015
 @return oModel
 @obs 
 @sample
 */
 //--------------------------------------------------------------------------------------------------------
 Static Function ModelDef()
 // Cria a estrutura a ser usada no Modelo de Dados
 Local oStruSA2 := FWFormStruct( 1, 'SA2' )
 // Modelo de dados que será construído
 Local oModel
	 // Cria o objeto do Modelo de Dados
	 oModel := MPFormModel():New('MSM1A040MVC', /*pre*/, /*pos*/, /* bCommit */ )
	 // Adiciona ao modelonte um componente de formulário
	 oModel:AddFields( 'SA2MASTER', /*cOwner*/, oStruSA2)
	 
	 // Adiciona a descrição do Modelo de Dados
	 oModel:SetDescription( 'Cadastro Endereço alternativo' )
	 oModel:SetVldActivate({ |oMdl| CanDel(oMdl)})
	 
	 // Adiciona a descrição do Componente do Modelo de Dados
	 oModel:GetModel( 'SA2MASTER' ):SetDescription( 'Endereço alternativo' )
	 oModel:SetPrimaryKey( {"A2_FILIAL", "A2_PESSOA", "A2_TIPO", "A2_SEQUEN"} )
	 // Retorna o Modelo de dados
 Return oModel
 //--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} ViewDef
 View do Cadastro de endereço alternativo em MVC
 @author Claudio Donizete
 @version 11
 @since 21/08/2015
 @return oView
 @obs 
 @sample
 ..........
 /*/
 //--------------------------------------------------------------------------------------------------------
Static Function ViewDef()
	// Cria um objeto de Modelo de dados baseado no ModelDef() do fonte informado
	Local oModel := FWLoadModel( 'SM1A040MVC' )
	// Cria a estrutura a ser usada na View
	Local oStruSA2 := FWFormStruct( 2, 'SA2' )
	// Interface de visualização construída
	Local oView
	// Cria o objeto de View
	oView := FWFormView():New()
	// Define qual o Modelo de dados será utilizado na View
	oView:SetModel( oModel )
	// Adiciona no nosso View um controle do tipo formulário
	// (antiga Enchoice)
	oView:AddField( 'VIEW_SA2', oStruSA2, 'SA2MASTER' )
	// Criar um "box" horizontal para receber algum elemento da view
	oView:CreateHorizontalBox( 'TELA' , 100 )
	// Relaciona o identificador (ID) da View com o "box" para exibição
	oView:SetOwnerView( 'VIEW_SA2', 'TELA' )
	// Retorna o objeto de View criado
Return oView
//--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} CanDel
 Valida se o registro do cadastro de endereço alternativo pode ser excluido
 @author Claudio Donizete
 @version 11
 @since 21/08/2015
 @return Nil
 @obs 
 @sample
 ..........
 */
 //--------------------------------------------------------------------------------------------------------
Static Function CanDel(oModel)
Local aArea     := GetArea()
Local aAreaSC7  := SC7->(GetArea())
Local aAreaAB6  := AB6->(GetArea())
Local aAreaSC5  := SC5->(GetArea())
Local aAreaSF2  := SF2->(GetArea())
Local lRet      := .T.

If oModel:GetOperation() == MODEL_OPERATION_DELETE
	dbSelectArea("SC7")
	If SA2->A2_TIPO == "1" //Cobrança
		dbSetOrder(6)
	Else //Entrega
		dbSetOrder(5)
	EndIf
	If dbSeek(xFilial("SC7")+SA2->A2_PESSOA)
		If SA2->A2_TIPO == "1"
			HELP(2,"VALID","Atenção","Já existe um Pedido de Compra com deste endereço no Sistema. Verifique o pedido número " + SC7->C7_NUMPED) 
			lRet := .F.
		Else
			If SC7->C7_SEQUEN == SA2->A2_SEQUEN
				HELP(2,"VALID","Atenção","Já existe um Pedido de Compra com deste endereço no Sistema. Verifique o pedido número " + SC7->C7_NUMPED) 
				lRet := .F.
			EndIf
		EndIf
	EndIf
	
	If lRet .And. SA2->A2_TIPO == "2"
		DbSelectArea("AB6")
		DbSetOrder(5)
		If dbSeek(xFilial("AB6")+SA2->A2_PESSOA+SA2->A2_SEQUEN)
			HELP(2,"VALID","Atenção","Já existe uma Ordem de Serviço com deste endereço no Sistema.  Verifique a OS número " + AB6->AB6_NUMOS) 
			lRet := .F.
		EndIf
	EndIf
	
	If lRet .And. SA2->A2_TIPO == "2"
		DbSelectArea("SC5")
		DbSetOrder(8)
		If DbSeek(xFilial("SC5")+SA2->A2_PESSOA+SA2->A2_SEQUEN)
			HELP(2,"VALID","Atenção","Já existe um Pedido de Venda com deste endereço no Sistema.Verifique o pedilRet " + SC5->C5_NUM) 
			lRet := .F.
		EndIf
	EndIf
	
	If lRet .And. SA2->A2_TIPO == "2"
		DbSelectArea("SF2")
		DbSetOrder(9)
		If DbSeek(xFilial("SF2")+SA2->A2_PESSOA+SA2->A2_SEQUEN)
			HELP(2,"VALID","Atenção","Já existe um Documento de Saída com deste endereço no Sistema.Verifique o documento número " + SF2->F2_DOC) 
			lRet := .F.
		EndIf
	EndIf
	
	// Restauro os ambientes das tabelas relacionadas
	SC7->(RestArea(aAreaSC7))
	SC5->(RestArea(aAreaSC5))
	SF2->(RestArea(aAreaSF2))
	AB6->(RestArea(aAreaAB6))
	RestArea(aArea)
	
Endif

Return(lRet)
