#INCLUDE 'Protheus.ch'
#INCLUDE "ESTA000.ch"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} ESTA000()
Cadastro Empresas que utilizam Protheus
@author Bruno.Schmidt
@since 18/08/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function ESTA000()

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("IN0")                                                     
oBrowse:SetDescription(STR0001) // Cadastro de Equipe de trabalho genérica 

oBrowse:AddLegend("Alltrim(IN0->IN0_TIPOEQ) == '01'"	,"BLUE" ,STR0002)		// "Operador"
oBrowse:AddLegend("Alltrim(IN0->IN0_TIPOEQ) == '02'"	,"GREEN",STR0003) 	// "Supervisor"
oBrowse:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definicao do Menu
@author Bruno.Schmidt
@since 18/08/2015
@version 1.0
@return aRotina (vetor com botoes da EnchoiceBar)
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina:={}

aAdd(aRotina,{STR0004,"PesqBrw"		   ,0,1,1,NIL})//"Pesquisar"
aAdd(aRotina,{STR0005,"VIEWDEF.ESTA000",0,2,1,NIL})//"Visualizar"
aAdd(aRotina,{STR0006,"VIEWDEF.ESTA000",0,3,1,NIL})//"Incluir"
aAdd(aRotina,{STR0007,"VIEWDEF.ESTA000",0,4,1,NIL})//"Alterar"
aAdd(aRotina,{STR0008,"VIEWDEF.ESTA000",0,5,1,NIL})//"Excluir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definicao do Modelo
@author Bruno.Schmidt
@since 18/08/2015
@version 1.0
@return oModel
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruCab	:= FWFormModelStruct():New()
Local oStruGrid  	:= FWFormStruct(1,"IN0",{|cCampo| AllTrim(cCampo) $ "IN0_FILIAL|IN0_CODUSU|IN0_DESCRI|IN0_LOCAIS|IN0_ESTRUT|IN0_ENDERE|IN0_TIPOEQ"})
Local oStruGrid02	:= FWFormStruct(1,"IN0",{|cCampo| AllTrim(cCampo) $ "IN0_FILIAL|IN0_CODUSU|IN0_DESCRI|IN0_TIPOEQ"})
Local oStruGridGD	:= FWFormStruct(1,"ING",{|cCampo| AllTrim(cCampo) $ "ING_CODCFG|ING_SEQUEN|ING_FILTRO|ING_CODUSU"})
Local oStru1 		:= FWFormModelStruct():New()
Local oModel		:= Nil

//-- Cria a estrutura basica
oModel := MPFormModel():New("ESTA000", /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

//-- Criada estrutura em branco sem utilizar Tabela
oStruCab:AddTable("   ",{" "}," ")

// - Adiocando Filed para cabecalio em branco
oStruCab:AddField( "ID"   	, ; // [01] Titulo do campo 
                 "ID"		, ; // [02] ToolTip do campo
                 "ID"		, ; // [03] Id do Field
                 "C"     	, ; // [04] Tipo do campo
	              20      , ; // [05] Tamanho do campo
                 0       , ; // [06] Decimal do campo
                 Nil     , ; // [07] Code-block de validação do campo
                 Nil     , ; // [08] Code-block de validação When do campo
                 Nil     , ; // [09] Lista de valores permitido do campo
                 .F.     	, ; // [10] Indica se o campo tem preenchimento obrigatório
                 Nil     , ; // [11] Code-block de inicializacao do campo
                 Nil     , ; // [12] Indica se trata-se de um campo chave
                 Nil     , ; // [13] Indica se o campo pode receber valor em uma operação de update.
                 .F.     )   // [14] Indica se o campo é virtual



// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( 'IN0MASTER',/*cOwner*/, oStruCab, /*bPreValidacao*/, /*bPosValidacao*/, {|oModel|A00IN0Load(oModel)}/*bCarga*/ )

oModel:AddGrid("IN0OPE","IN0MASTER",oStruGrid)
oModel:AddGrid("IN0SUP","IN0MASTER",oStruGrid02)

oModel:AddGrid("IN0OPE2","IN0OPE",oStruGridGD)

//-- Configura o model
oModel:SetPrimaryKey({})

//-- Seta relacao entre os grids
oModel:SetRelation('IN0OPE',{{'IN0_FILIAL','XFilial("IN0")'},{'IN0_TIPOEQ','"01"'}},IN0->( IndexKey(1)))
oModel:SetRelation('IN0SUP',{{'IN0_FILIAL','XFilial("IN0")'},{'IN0_TIPOEQ','"02"'}},IN0->( IndexKey(1)))

oModel:SetRelation('IN0OPE2',{{'ING_FILIAL','XFilial("ING")'},{'ING_TIPOEQ','IN0_TIPOEQ'},{'ING_CODUSU','IN0_CODUSU'},{'ING_CODINV',"'"+ Space(TamSX3("ING_CODINV")[1])+"'"}},ING->( IndexKey(1)))

//-- Informando as descrições dos Grids
oModel:SetDescription(STR0011)
oModel:GetModel('IN0MASTER'):SetDescription('Operadores/Usuarios')  
oModel:GetModel('IN0OPE'):SetDescription(STR0010)
oModel:GetModel("IN0SUP"):SetDescription(STR0011)
oModel:GetModel("IN0OPE2"):SetDescription('teste')                 

//-- Não Obrigatorio o preenchimento de todos dos grids
oModel:GetModel("IN0SUP"):SetOptional(.T.)
oModel:GetModel("IN0OPE2"):SetOptional(.T.)

oModel:GetModel("IN0MASTER"):SetOnlyQuery(.T.)

oModel:GetModel("IN0OPE"):SetUniqueLine({"IN0_CODUSU"})
oModel:GetModel("IN0SUP"):SetUniqueLine({"IN0_CODUSU"})

oModel:SetActivate({|oModel| A000Active(oModel)})


Return oModel

//--------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definicao da View
@author Bruno.Schmidt
@since	18/08/2015
@version 1.0
@return oView
/*/
//--------------------------------------------------------------------
Static Function ViewDef()
Local oModel  	:= FWLoadModel("ESTA000")
Local oStruCab	:= FWFormViewStruct():New()
Local oStruUsr	:= FWFormStruct(2,"IN0",{|cCampo|AllTrim(cCampo) $ "IN0_FILIAL|IN0_CODUSU|IN0_DESCRI|IN0_LOCAIS|IN0_ESTRUT|IN0_ENDERE"	})// Itens do cadastro de equipe padrão
Local oStruSup	:= FWFormStruct(2,"IN0",{|cCampo|AllTrim(cCampo) $ "IN0_FILIAL|IN0_CODUSU|IN0_DESCRI"											})// Itens do cadastro de equipe padrão
Local oStruEnd	:= FWFormStruct(2,"ING",{|cCampo|AllTrim(cCampo) $ "ING_CODCFG|ING_SEQUEN|ING_FILTRO|ING_CODUSU"})
Local oView		:= FWFormView():New()
Local cFolder		:= ESTXVISFLD()

oView:SetModel(oModel)  //-- Define qual o modelo de dados será utilizado
oView:SetUseCursor(.F.) //-- Remove cursor de registros'

oStruCab:AddField( ;                                                            // Ord. Tipo Desc.
                'ID' , ;                    // [01] C Nome do Campo
                                                     '02' , ;                         // [02] C Ordem
                                                     AllTrim('') , ;                             // [03] C Titulo do campo
                                                     AllTrim( 'Teste Bitmap' ) , ;         // [04] C Descrição do campo
                                                     { 'teste bitmap' } , ;           // [05] A Array com Help
                                                     'C' , ;                          // [06] C Tipo do campo
                                                     '@!' , ;                       // [07] C Picture
                                                     NIL , ;                          // [08] B Bloco de Picture Var
                                                     '' , ;                           // [09] C Consulta F3
                                                     .F. , ;                          // [10] L Indica se o campo é evitável
                                                     NIL , ;                          // [11] C Pasta do campo
                                                     NIL , ;                          // [12] C Agrupamento do campo
                                                     NIL , ;                          // [13] A Lista de valores permitido do campo (Combo)
                                                     NIL , ;                          // [14] N Tamanho Maximo da maior opção do combo
                                                     NIL , ;                          // [15] C Inicializador de Browse
                                                     .T. , ;                          // [16] L Indica se o campo é virtual
                                                     NIL )                            // [17] C Picture Variável

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField('MASTER_IN0',oStruCab,'IN0MASTER')
  
oView:AddGrid('VIEW_OPE',oStruUsr,'IN0OPE')
oView:AddGrid('VIEW_SUP',oStruSup,'IN0SUP')

//--Cria os Box's
oView:CreateHorizontalBox('CAB',1)
oView:CreateHorizontalBox('FOLDER',99)

//--Cria os Folder's
oView:CreateFolder('FLDPAI','FOLDER')
oView:AddSheet('FLDPAI','ABA01',STR0010)//"Usuários Operadores"  
oView:AddSheet('FLDPAI','ABA02',STR0011)//"Usuários Supervidores"
  
//-- Caso o WMS estiver ativo retira campo IN0_ENDERE
If ("3" $ cFolder)
	oStruUsr:RemoveField("IN0_ENDERE")
	oView:AddGrid('VIEW_END',oStruEND,'IN0OPE2')
	oView:CreateHorizontalBox('Operador'	,50,/*owner*/,/*lUsePixel*/,'FLDPAI','ABA01')
	oView:CreateHorizontalBox('Supervisor'	,100,/*owner*/,/*lUsePixel*/,'FLDPAI','ABA02')
	oView:CreateHorizontalBox('Operador2'	,50,/*owner*/,/*lUsePixel*/,'FLDPAI','ABA01')
	oView:SetOwnerView('VIEW_END','Operador2')
Else
	oStruUsr:RemoveField("IN0_ESTRUT")
	oView:CreateHorizontalBox('Operador'	,100,/*owner*/,/*lUsePixel*/,'FLDPAI','ABA01')
	oView:CreateHorizontalBox('Supervisor'	,100,/*owner*/,/*lUsePixel*/,'FLDPAI','ABA02')
EndIf

//--Associa os componentes
oView:SetOwnerView('MASTER_IN0','CAB')
oView:SetOwnerView('VIEW_OPE','Operador')
oView:SetOwnerView('VIEW_SUP','Supervisor')

Return oView

//--------------------------------------------------------------------
/*/{Protheus.doc} A000Active(oModel)
Ativar o campo virtual na Inclusão
@author Bruno Schmidt
@since	18/08/2015
@version 1.0
@return oView
/*/
//--------------------------------------------------------------------
Function A000Active(oModel)

oModel:SetValue('IN0MASTER','ID','A')

Return .T.

//--------------------------------------------------------------------
/*/{Protheus.doc} A00IN0Load()
Ativar o campo virtual na Alteração
@author Bruno.Schmidt
@since	18/08/2015
@version 1.0
@return oView
/*/
//--------------------------------------------------------------------
Function A00IN0Load(oModel)
Local aLoad := {}

Aadd(aLoad,{"A"})
Aadd(aLoad,0)

Return aLoad

//--------------------------------------------------------------------
/*/{Protheus.doc} A00IN0Nome()
Função para carregar o nome do usuário
@author Bruno.Schmidt
@since	04/09/2015
@version 1.0
@return cNome
/*/
//--------------------------------------------------------------------
Function A00IN0Nome()
Local cNome  := " "

cNome := UsrRetName(FWFldGet("IN0_CODUSU"))  

Return cNome
