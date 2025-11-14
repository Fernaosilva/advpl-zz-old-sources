#INCLUDE "MNTA935.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

//---------------------------------------------------------------------
/*{Protheus.doc} MNTA935
Cadastro de Sintomas para O.S.

@author Maria Elisandra de Paula
@since 09/01/2014
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Function MNTA935()

	Local oBrowse

	// Seta visualização de versão para tecla F9 
	SetKey( VK_F9, { | | NGVersao( "MNTA935" , 1 ) } )
	
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("TTB")					// Alias da tabela utilizada
	oBrowse:SetMenuDef("MNTA935")			    // Nome do fonte onde esta a função MenuDef
	oBrowse:SetDescription(STR0001)  	    // Descrição do browse //"Cadastro de Sintomas"
	oBrowse:Activate()

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Opções de menu

@author Maria Elisandra de Paula	
@since 09/01/2014
@version P11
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
/*/
//---------------------------------------------------------------------
Static Function MenuDef()
//Inicializa MenuDef com todas as opções
Return FWMVCMenu( 'MNTA935' )


//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Regras de Modelagem da gravacao

@author Maria Elisandra de Paula
@since 09/01/2014
@version P11
@return Nil
*/
//------------------------------------------------------
Static Function ModelDef()
	Local oModel
	Local oStructTTB := FWFormStruct(1,"TTB")
	

	// Cria o objeto do Modelo de Dados
	oModel := MPFormModel():New("MNTA935", /*bPre*/, {|oModel| ValidInfo(oModel)} , /*bCommit*/, /*bCancel*/)

	// Adiciona ao modelo uma estrutura de formulário de edição por campo
	oModel:AddFields("MNTA935_TTB", Nil, oStructTTB,/*bPre*/,/*bPost*/,/*bLoad*/)

	oModel:SetDescription(STR0001)//"Cadastro de Sintomas"

Return oModel

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Regras de Interface com o Usuario

@author Maria Elisandra de Paula
@since 09/01/2014
@version P11
@return Nil
/*/
//-------------------------------------------------------------------------------------------------------

Static Function ViewDef()

	Local oModel := FWLoadModel("MNTA935")
	Local oView  := FWFormView():New()

	// Objeto do model a se associar a view.
	oView:SetModel(oModel)

	//Adiciona no nosso View um controle do tipo Formulario (antiga enchoice)
	oView:AddField( "MNTA935_TTB" , FWFormStruct(2,"TTB"), /*cLinkID*/ )	//

	// Criar um "box" horizontal para receber algum elemento da view
	oView:CreateHorizontalBox( "MASTER" , 100,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )

	// Associa um View a um box
	oView:SetOwnerView( "MNTA935_TTB" , "MASTER" )
	
	//Inclusão de itens no Ações Relacionadas de acordo com o NGRightClick
	NGMVCUserBtn(oView)
	
Return oView


//---------------------------------------------------------------------
/*/{Protheus.doc} ValidInfo
Valida confirmação da tela

@author 	Maria Elisandra de Paula
@since 09/01/2014
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function ValidInfo(oModel)

	//-----------------
	// Valida exclusão
	//-----------------
	If oModel:GetOperation() == 5
		// Return NGCHKDEL("TPR")
		Return NGVALSX9( "TTB",,.T. )
	EndIf

Return .T.