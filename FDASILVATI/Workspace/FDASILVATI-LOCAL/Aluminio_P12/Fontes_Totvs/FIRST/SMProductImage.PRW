#Include 'Protheus.ch'
#INCLUDE 'FWMVCDEF.CH' 
#include "isamqry.ch"

#define MAX_SIZE_IMAGE 524288 // Tamanho maximo da imagem 512Kb (524288 Bytes)
//--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} Sm1Z06A01
 Repositório de imagens por produto
 @author Claudio Donizete
 @version 11
 @since 11/08/2015
 @return Nil
 @obs 
 @sample
 ..........
 */
 //--------------------------------------------------------------------------------------------------------
Function Sm1Z06A01()
local oBrowse

	// Instanciamento da Classe de Browse
	oBrowse := FWMBrowse():New()
	// Definição da tabela do Browse
	oBrowse:SetAlias('Z06')
	oBrowse:SetDescription('Repositório de imagem de produtos')
	oBrowse:setaRotina(menudef())
	 
	// Ativação da Classe
	oBrowse:Activate()

Return Nil
//--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} MenuDef
 Menu do Repositório de imagens por produto
 @author Claudio Donizete
 @version 11
 @since 11/08/2015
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
	 ADD OPTION aRotina Title 'Visualizar' Action 'VIEWDEF.SMProductImage' OPERATION 2 ACCESS 0
	 ADD OPTION aRotina Title 'Incluir' 	Action 'VIEWDEF.SMProductImage' OPERATION 3 ACCESS 0
	 ADD OPTION aRotina Title 'Alterar' 	Action 'VIEWDEF.SMProductImage' OPERATION 4 ACCESS 0
	 ADD OPTION aRotina Title 'Excluir' 	Action 'VIEWDEF.SMProductImage' OPERATION 5 ACCESS 0
	 ADD OPTION aRotina Title 'Imprimir' 	Action 'VIEWDEF.SMProductImage'  OPERATION 8 ACCESS 0
 Return aRotina
 //--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} ModelDef
 Model do Repositório de imagens por produto
 @author Claudio Donizete
 @version 11
 @since 12/08/2015
 @return oModel
 @obs 
 @sample
 */
 //--------------------------------------------------------------------------------------------------------
 Static Function ModelDef()
 // Cria a estrutura a ser usada no Modelo de Dados
 Local oStruZ06 := FWFormStruct( 1, 'Z06' )
 // Modelo de dados que será construído
 Local oModel
	 // Cria o objeto do Modelo de Dados
	 oModel := MPFormModel():New('MSmProductImage', /*pre*/, /*pos*/, {|oMdl| GrvImgProd(oMdl)} )
	 // Adiciona ao modelonte um componente de formulário
	 oModel:AddFields( 'Z06MASTER', /*cOwner*/, oStruZ06)
	 // Adiciona a descrição do Modelo de Dados
	 oModel:SetDescription( 'Repositório de imagens de produtos' )
	 // Adiciona a descrição do Componente do Modelo de Dados
	 oModel:GetModel( 'Z06MASTER' ):SetDescription( 'Imagens de produtos' )
	 oModel:SetPrimaryKey( {"Z06_FILIAL", "Z06_CODPRO", "Z06_IDIMG"} )
	 // Retorna o Modelo de dados
 Return oModel
 //--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} ViewDef
 View do Repositório de imagens por produto
 @author Claudio Donizete
 @version 11
 @since 12/08/2015
 @return oView
 @obs 
 @sample
 ..........
 /*/
 //--------------------------------------------------------------------------------------------------------
Static Function ViewDef()
	// Cria um objeto de Modelo de dados baseado no ModelDef() do fonte informado
	Local oModel := FWLoadModel( 'SMProductImage' )
	// Cria a estrutura a ser usada na View
	Local oStruZ06 := FWFormStruct( 2, 'Z06' )
	// Interface de visualização construída
	Local oView
	// Cria o objeto de View
	oView := FWFormView():New()
	// Define qual o Modelo de dados será utilizado na View
	oView:SetModel( oModel )
	// Adiciona no nosso View um controle do tipo formulário
	// (antiga Enchoice)
	oView:AddField( 'VIEW_Z06', oStruZ06, 'Z06MASTER' )
	// Criar um "box" horizontal para receber algum elemento da view
	oView:CreateHorizontalBox( 'TELA' , 100 )
	// Relaciona o identificador (ID) da View com o "box" para exibição
	oView:SetOwnerView( 'VIEW_Z06', 'TELA' )
	// Retorna o objeto de View criado
Return oView
//--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} GrvImgProd
 Gera ID da Imagem conforme o produto selecionado
 @author Claudio Donizete
 @version 11
 @since 12/08/2015
 @return Nil
 @obs 
 @sample
 ..........
 */
 //--------------------------------------------------------------------------------------------------------
Static Function GrvImgProd(oModel)
Local cIdImg
Local nLen := LEN(Z06->Z06_IDIMG)
Local lRet := .F.

// Cria semaforo para o produto que está sendo gravado, para evitar duplicação de ID de imagem por dois usuários
If oModel:GetOperation() == MODEL_OPERATION_INSERT 
	If 	LockByName("Z06_IDIMG" + M->Z06_CODPRO)
		// Obtem o ultimo numero gravado na tabela para aquele produto
		cIdImg := XSELECT #(Z06_IDIMG) ;
						FROM (TAB Z06 ;
							ORDER -1 ;
							WHERE Z06_FILIAL == ?xFilial("Z06")? ;
								.And. Z06_CODPRO == ?M->Z06_CODPRO?) ;
					TOP 1
		
		// Não tem nenhum registro para aquele produto, inicia numeração 
		If Empty(cIdImg)
			cIdImg := Strzero(0,nLen)
		EndIf
		
		// Incrementa numeração
		cIdImg := Soma1(cIdImg)
		// Carrega numero gravado para o modelo
		oModel:GetModel("Z06MASTER"):LoadValue("Z06_IDIMG", cIdImg)
		
		// Grava o modelo
		FWFormCommit(oModel)
		
		// Libera semaforo
		UnlockByname("Z06_IDIMG" + M->Z06_CODPRO)
		lRet := .T.
	Endif	
Else	
	lRet := .T.
	// Grava o modelo
	FWFormCommit(oModel)
Endif

Return lRet
//--------------------------------------------------------------------------------------------------------
 /*{Protheus.doc} SmVldImage
 Validação do tamanho da imagem. Executada pelo dicoonário, opção de validação do campo Z06_MEMO
 @author Claudio Donizete
 @version 11
 @since 14/08/2015
 @return Nil
 @obs 
 @sample
 ..........
 */
 //--------------------------------------------------------------------------------------------------------
Function SmVldImage
Local lRet := .T.
 
If Len(M->Z06_MEMO) > MAX_SIZE_IMAGE
	Help("",1,"Imagem",,"Não é permitido imagem maior que " + Alltrim(Str(MAX_SIZE_IMAGE))+" Bytes",1,0)
 	lRet := .F.
Endif 

Return lRet