#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
#include 'PLSMVCDESP.CH'
#include 'COLORS.CH'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCB3M

Manutencao de Eventos X Despesas no nucleo de informacoes e obrigacoes

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCDESP()
Local oBrowse	:= Nil

oBrowse := FWmBrowse():New()
oBrowse:SetAlias('B3L')
oBrowse:SetDescription(STR0001) //Eventos X Despesas 
oBrowse:Activate()

Return( Nil )
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Defininao das opcoes do menu

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()
Private aRotina	:= {}

aAdd( aRotina, { STR0002	, 'PesqBrw'				, 0 , 1 , 0 , .T. } ) //Pesquisar
aAdd( aRotina, { STR0003	, 'VIEWDEF.PLSMVCDESP'	, 0 , 2 , 0 , Nil } ) //Visualizar
//aAdd( aRotina, { STR0004	, 'VIEWDEF.PLSMVCDESP'	, 0 , 3 , 0 , Nil } ) //Incluir
//aAdd( aRotina, { STR0005	, 'VIEWDEF.PLSMVCDESP'	, 0 , 4 , 0 , Nil } ) //Alterar
aAdd( aRotina, { STR0006	, 'VIEWDEF.PLSMVCDESP'	, 0 , 5 , 0 , Nil } ) //Excluir
aAdd( aRotina, { STR0007	, 'VIEWDEF.PLSMVCDESP'	, 0 , 8 , 0 , Nil } ) //Imprimir
aAdd( aRotina, { STR0008	, 'PLSCARDESP'			, 0 , 3 , 0 , Nil } ) //Imp. Eve. X Desp.
aAdd( aRotina, { STR0009	, 'PLSVALSIP'			, 0 , 4 , 0 , Nil } ) //Val. Eve. X Desp.
aAdd( aRotina, { STR0010	, 'PLSDESPSNT'			, 0 , 4 , 0 , Nil } ) //Sintetiza Despesas

Return aRotina
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B3M

@return oModel	objeto model criado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
// Cria as estruturas a serem usadas no Modelo de Dados
Local oStruB3L 		:= FWFormStruct( 1, 'B3L' )
Local oStruB3F 		:= FWFormStruct( 1, 'B3F' )
Local oModel // Modelo de dados construído

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New( STR0001 )

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'B3LMASTER', /*cOwner*/ , oStruB3L )
// Adiciona ao modelo componente de grid
oModel:AddGrid( 'B3FDETAIL', 'B3LMASTER', oStruB3F )

// Faz relacionamento entre os componentes do model
oModel:SetRelation( 'B3FDETAIL',  { 	{ 'B3F_FILIAL', 'xFilial( "B3F" )' },;
											{ 'B3F_ORICRI' , '"B3L"' },;
											{ 'B3F_CHVORI' , 'B3L->(Recno())' };
					}, B3F->( IndexKey( 1 ) ) )
					
// Adiciona a descrição do Modelo de Dados
oModel:SetDescription( 'Críticas' )

// Adiciona a descrição dos Componentes do Modelo de Dados
oModel:GetModel( 'B3LMASTER' ):SetDescription( "Compromissos" )
oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Críticas" )

oModel:GetModel( 'B3FDETAIL' ):SetOnlyView(.T.)
oModel:GetModel( 'B3FDETAIL' ):SetOptional(.T.)

// Retorna o Modelo de dados
Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B3M

@return oView	objeto view criado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()  
Local oModel   := FWLoadModel( 'PLSMVCDESP' )
// Cria as estruturas a serem usadas na View
Local oStruB3L 			:= FWFormStruct( 2, 'B3L' )
Local oStruB3F 			:= FWFormStruct( 2, 'B3F' )
// Interface de visualização construída
Local oView

oView := FWFormView():New()

// Define qual Modelo de dados será utilizado
oView:SetModel( oModel )

// Adiciona no nosso View um controle do tipo formulário (antiga Enchoice)
oView:AddField( 'VIEW_B3L', oStruB3L, 'B3LMASTER' )

//Adiciona no nosso View um controle do tipo Grid (antiga Getdados)
oView:AddGrid( 'VIEW_B3F', oStruB3F, 'B3FDETAIL' )

oStruB3F:RemoveField('B3F_CODOPE')
oStruB3F:RemoveField('B3F_CDOBRI')
oStruB3F:RemoveField('B3F_ANO')
oStruB3F:RemoveField('B3F_CDCOMP')

// Cria um "box" horizontal para receber cada elemento da view
oView:CreateHorizontalBox( 'SUPERIOR', 60 )
oView:CreateHorizontalBox( 'INFERIOR', 40 )

// Relaciona o identificador (ID) da View com o "box" para exibição
oView:SetOwnerView( 'VIEW_B3L', 'SUPERIOR' )
oView:SetOwnerView( 'VIEW_B3F', 'INFERIOR' )

//Insiro descrições nas views
oView:EnableTitleView( 'VIEW_B3L', STR0011 )//"Eventos x Despesas"
oView:EnableTitleView( 'VIEW_B3F', STR0012 )//"Críticas no Processamento"

Return oView
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSSIPROT

Funcao criada para retornar a lista de rotinas / jobs a serem processados

@param cDado		Variavel passada por referencia para receber a lista de opcoes selecionada do F3
@description
	Lista de opcoes
	1 - SADT / Internacao
	2 - Alto custo
	3 - Reembolso
	4 - Exposto
	5 - Finalizacao 

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSSIPROT(cDado)
Local oDlg		:= Nil
Local aConjunto	:= {}
Local nFor		:= 0
Local nOpc		:= 0
Local bOK		:= { || nOpc := 1, oDlg:End() }
Local bCancel	:= { || oDlg:End() }
Default cDado	:= ''

aAdd(aConjunto,{'1','Despesas'			,.F.})
aAdd(aConjunto,{'2','Alto custo'		,.F.})
aAdd(aConjunto,{'3','Reembolso'			,.F.})
aAdd(aConjunto,{'4','Benef. exposto'	,.F.})
aAdd(aConjunto,{'5','Finalizacao'		,.F.})

DEFINE MSDIALOG oDlg TITLE 'Conjuntos a processar' FROM 008.0,010.3 TO 036.4,100.3 OF GetWndDefault()
@ 020,012 SAY oSay PROMPT 'Selecione o(s) conjunto(s) a serem procesados' SIZE 100,010 OF oDlg PIXEL COLOR CLR_HBLUE
oConjunto := TcBrowse():New( 035, 012, 330, 150,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )
oConjunto:AddColumn(TcColumn():New(" "			,{ || IF(aConjunto[oConjunto:nAt,3],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) }	,"@!",Nil,Nil,Nil,015,.T.,.T.,Nil,Nil,Nil,.T.,Nil))     
oConjunto:AddColumn(TcColumn():New('Codigo'		,{ || OemToAnsi(aConjunto[oConjunto:nAt,1]) }																		,"@!",Nil,Nil,Nil,020,.F.,.F.,Nil,Nil,Nil,.F.,Nil))     
oConjunto:AddColumn(TcColumn():New('Descricao'	,{ || OemToAnsi(aConjunto[oConjunto:nAt,2]) }																		,"@!",Nil,Nil,Nil,200,.F.,.F.,Nil,Nil,Nil,.F.,Nil))     
oConjunto:SetArray(aConjunto)         
oConjunto:bLDblClick := { || aConjunto[oConjunto:nAt,3] := Eval( { || nIteMar := 0, aEval(aConjunto, {|x| IIf(x[3], nIteMar++, )}), IIf(nIteMar < 12 .Or. aConjunto[oConjunto:nAt, 3],IF(aConjunto[oConjunto:nAt,3],.F.,.T.),.F.) })}
ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,bOK,bCancel,.F.,{})

If nOpc == 1
                  
   cDado := ""
   For nFor := 1 To Len(aConjunto)
       If aConjunto[nFor,3]
          cDado += aConjunto[nFor,1]+","
       Endif 
   Next

Endif
                                  
//Tira a virgula do final
If Subs(cDado,Len(cDado),1) == ","
	cDado := Subs(cDado,1,Len(cDado)-1)
EndIf 

Return .T.