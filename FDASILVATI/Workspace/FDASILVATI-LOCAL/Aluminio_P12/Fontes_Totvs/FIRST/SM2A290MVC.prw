#INCLUDE 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SM2A010.CH"


static aTabRelat := {{"SC1",2,.T.},;
					{"SC8",3,.T.},;
					{"SD1",2,.T.},;
					{"SB9",1,.T.},;
					{"SD3",1,.T.},;
					{"SD3",1,.T.},;						
					{"SG1",1,.T.},;
					{"SC2",2,.T.},;
					{"SD4",3,.T.},;						
					{"SD4",3,.T.},;						
					{"SC6",2,.T.},;
					{"SD2",2,.T.},;
					{"SBX",1,.T.},;
					{"SBZ",1,.T.},;
					{"AB7",3,.T.},;
					{"AB8",7,.T.},;
					{"SB7",5,.T.} }

//-------------------------------------------------------------------
/*/{Protheus.doc} SM2A290
Função para a chamada da rotina de cadastro do Produto 
@author Bruno Akyo Kubagawa
@since 20/08/2013
/*/
//-------------------------------------------------------------------
Function SM2A290MVC()
Local aRotina    := MenuDef()
PRIVATE oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("SB1")
oBrowse:SetaRotina(aRotina)
oBrowse:SetDescription("Produto")
oBrowse:SetUseCursor(.F.)
oBrowse:Activate()
					
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Definição da Manutenção do cadastro do Produto
@return Array, Retorna o vetor da manutenção da Rotina
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRet       := SmMenuDef("SM2A290MVC")
Local lAllMenu   := FWIsAllMenu()

ADD OPTION aRet TITLE 'Imprimir'		ACTION 'VIEWDEF.SM2A290MVC' OPERATION 8 ACCESS 0
ADD OPTION aRet TITLE "Copiar"			ACTION 'VIEWDEF.SM2A290MVC' OPERATION 9  ACCESS 0 //"Copia"
ADD OPTION aRet TITLE "Copiar"			ACTION 'VIEWDEF.SM2A290MVC' OPERATION 9  ACCESS 0 //"Copia"
ADD OPTION aRet TITLE STR0044			ACTION "M2A010Prc" OPERATION 2 ACCESS 0 //"Alt.Prc.Venda"
ADD OPTION aRet TITLE STR0008			ACTION "M2A010Txt" OPERATION 2 ACCESS 0 //"Importar"
ADD OPTION aRet TITLE STR0083			ACTION "M2A010Csv" OPERATION 2 ACCESS 0 //"Atualizar CSV" 
ADD OPTION aRet TITLE "Alt.Impostos"	ACTION "M2A010Imp" OPERATION 2 ACCESS 0 //"Alterar impostos" 
ADD OPTION aRet TITLE STR0062			ACTION "alttabprc" OPERATION 2 ACCESS 0 //"Alt. Tab.Preços"
ADD OPTION aRet TITLE STR0112			ACTION "M2A010Video (.T.)" OPERATION  3 ACCESS 0 //"Vídeo de Treinamento"
ADD OPTION aRet TITLE STR0116			ACTION "M2A010UMOV()" OPERATION 2 ACCESS 0 //Executa Integração
// Verifica se a tabela de codigos de barra ( loja ) esta presente 
If lAllMenu .Or. AliasInDic( "SLK" )
	ADD OPTION aRet TITLE STR0025		ACTION "M2A010Bar" OPERATION 4 ACCESS 0 // "Cod.Barras"
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo MVC
@return object, Retorna o objeto modelo do MVC
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruSB1  := FWFormStruct( 1, "SB1", /*bAvalCampo*/, /*lViewUsado*/ )
Local oStruZ05  := FWFormStruct( 1, "Z05", /*bAvalCampo*/, /*lViewUsado*/ )
Local oStruSA5  := FWFormStruct( 1, "SA5", /*bAvalCampo*/, /*lViewUsado*/ )  
Local oModel

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("SM2A290MVC", , { |oMdl| M2A290Pos( oMdl ) }, { |oMdl|  commit(oMdl) }, /*{ |oMdl| M4M010Canc( oMdl ) } */)
// Campos do cabeçalho
oModel:AddFields( "SB1MASTER", /*cOwner*/, oStruSB1,   /*bLinePre*/,  /*bPosValidacao*/,  /*bCarga*/ )
// Adiciona a descricao do Modelo de Dados
oModel:SetDescription("Produto")
// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( "SB1MASTER" ):SetDescription( "Produto" ) 
// Adiciona grid de departamento
oModel:AddGrid('Z05DETAIL','SB1MASTER',oStruZ05)
oModel:GetModel( "Z05DETAIL" ):SetDescription( "Departamentos" ) 
oModel:GetModel( "Z05DETAIL" ):SetOptional(.T.)

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( "Z05DETAIL", { { "Z05_FILIAL", "xFilial( 'Z05' )" }, { "Z05_CODPRD", "B1_CODPROD" } }, Z05->( IndexKey( 2 ) ) )
oModel:GetModel("Z05DETAIL"):SetUniqueLine( {"Z05_CODIGO"} )

// Adiciona grid de departamento
oModel:AddGrid('SA5DETAIL','SB1MASTER',oStruSA5)
oModel:GetModel( "SA5DETAIL" ):SetDescription( "Fornecedores" ) 
oModel:GetModel( "SA5DETAIL" ):SetOptional(.T.)

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( "SA5DETAIL", { { "A5_FILIAL", "xFilial( 'SA5' )" }, { "A5_PRODUTO", "B1_CODPROD" } }, SA5->( IndexKey( 2 ) ) )
oModel:GetModel("SA5DETAIL"):SetUniqueLine( {"A5_FORNECE"} )

// Adiciona rotina de pré validação (pré screen)
oModel:SetVldActivate({ |oMdl| preactivate( oMdl ) })

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição da view MVC 
@return object, Retorna o objeto view do MVC
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel     := modeldef()
Local oStruSB1   := FWFormStruct( 2, "SB1" )
Local oStruZ05   := FWFormStruct( 2, "Z05" )
Local oStruSA5   := FWFormStruct( 2, "SA5" )
Local oView  

//Remove campos que não devem aparecer na grid filha
oStruSA5:RemoveField("A5_PRODUTO")
oStruSA5:RemoveField("A5_NOMPROD")

// Cria o objeto de View
oView := FWFormView():New()
// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )
//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_CAPA", oStruSB1, "SB1MASTER" )
oView:EnableTitleView('VIEW_CAPA' , 'Produto' )


oView:AddGrid('VIEW_Z05',oStruZ05,'Z05DETAIL')
oView:EnableTitleView('VIEW_Z05' , 'Departamentos' )

oView:AddGrid('VIEW_SA5',oStruSA5,'SA5DETAIL')
oView:EnableTitleView('VIEW_SA5' , 'Fornecedores' )

oView:CreateHorizontalBox('SUPERIOR',70)
oView:CreateHorizontalBox('INFERIOR',30)
oView:CreateVerticalBox('INFESQUERDA', 50, 'INFERIOR')
oView:CreateVerticalBox('INFDIREITA', 50, 'INFERIOR')
oView:SetOwnerView( 'VIEW_CAPA', 'SUPERIOR' )
oView:SetOwnerView( 'VIEW_Z05', 'INFESQUERDA' )
oView:SetOwnerView( 'VIEW_SA5', 'INFDIREITA' )

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A290Pos
Validação ao confirmar o cadastro
@param oModel, object, Objeto do modelo
@return boolean, Retorna verdadeiro se os dados estão corretos.
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
//-------------------------------------------------------------------
Static Function M2A290Pos(oModel)
Local lRet       := .T.
Local cLocalProd := ""
Local aArea      := GetArea()
Local nOperation := oModel:GetOperation()

SB1->(DbSetOrder(1))
If nOperation == MODEL_OPERATION_INSERT .And. SB1->(DbSeek(xFilial("SB1")+oModel:GetValue("SB1MASTER", "B1_CODPROD")))
	lRet := .F.
	Help(2,"TES", STR0127, STR0128) //"Código do produto ja cadastrado.", "Informe outro código."
EndIf

If lRet
	If ISInCallStack("SM2M040")
		If Empty(oModel:GetValue("SB1MASTER", "B1_TE"))
			lRet := .F.
			Help(2,"TES", STR0119, STR0120) //"TES de Entrada está vazia.","Preencha a TES de Entrada"
		Else
			SF4->(DbSetOrder(1))
			If !SF4->(DbSeek(xFilial("SF4")+oModel:GetValue("SB1MASTER", "B1_TE")))	
				lRet := .F.
				Help(2,"TES", STR0121, STR0122) //"Código da TES de entrada inválido.", "Informe um TES cadastrada entre 001 até 499."
			ElseIf Val(oModel:GetValue("SB1MASTER", "B1_TE")) > 499
				lRet := .F.
				Help(2,"TES", STR0123, STR0124) // "Tipo de TES Entrada invalido. O codigo do     TES de Entrada deve ser menor ou igual a 500."	
			EndIf
		EndIf
	EndIf
EndIf

If lRet .And. !Empty(cLocalProd := oModel:GetValue("SB1MASTER", "B1_LOCAL"))
	SAG->(DbSetOrder(1))
	If !SAG->(DbSeek(xFilial("SAG")+cLocalProd))
		lRet := .F.
		Help(2,"TES", STR0125, STR0126) // "Código de Armazem invalido"#"Utilize a consulta padrão"
	EndIf
	lRet := lRet .And. ValCQProd(cLocalProd) .And. VldLocal(cLocalProd)
EndIf

If lRet
	If EMPTY(oModel:GetValue("SB1MASTER", "B1_NCM")) .AND.;
		 oModel:GetValue("SB1MASTER", "B1_TIPO") == '3' 
		//
		lRet := SmMVCYesNo(oModel, "O NCM é obrigatório para envio de NFe, mas está em branco. Esta informação pode ser preenchida depois. Deseja continuar?")
		If !lRet
			Help(2,"TES","O campo N.C.M não foi preenchido.","Preencha o campo N.C.M")
		EndIf
	EndIf
EndIf

IF lRet
	lRet := PrdBMPok2()
EndIf

RestArea(aArea)
Return lRet

Static Function commit(oMdl)
Local lRet := .T.

If lRet := FWFormCommit(oMdl)
	If oMdl:GetOperation() == MODEL_OPERATION_INSERT ;
		.And. Alltrim(oMdl:GetValue("SB1MASTER", "B1_CODPROD")) == Alltrim(cCalcCode)
		
		PutMV("MV_CODPROD", Soma1(cCalcCode))
	EndIf
	Sm010Integra("SB1", {SB1->(Recno())}, .T.)
EndIf

Return lRet

Static Function preactivate( oMdl )
Local nOper := oMdl:GetOperation()
Local lRet := .T.

If nOper == MODEL_OPERATION_DELETE
	If !SmCanDel(.T.,aTabRelat, SB1->B1_CODPROD,"SB1")
		lRet := .F.
	ElseIf !Empty(SB1->B1_IPDVCHV) 
		SmHelp(2, "Exclusão", "Este produto não pode ser excluido, pois possui integração com o PDV.", "Altere o cadastro do produto para inativo.")
		lRet := .F.
	ElseIf !Empty(SB1->B1_UMOVID) 
		SmHelp(2, "Exclusão", "Este produto não pode ser excluido, pois possui integração com Mobilidade.", "Altere o cadastro do produto para inativo.")
		lRet := .F.
	ElseIf !VerfTabPre() //Verifica se o produto esta relacionado a alguma tabeça de preços			
		lRet := .F.
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} VerfTabPre
Verifica se existe tabela de preco vinculada ao produto
@return boolean, se existe tabela de preco vinculada ao produto
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
Static Function VerfTabPre()
Local lRet       := .T.

DbSelectArea("DA1")
DbSetOrder(2)
If DbSeek(xFilial("DA1")+SB1->B1_CODPROD)
	Help(2,"EXCLUIR",STR0060, STR0061)
	lRet := .F.
EndIf

Return lRet