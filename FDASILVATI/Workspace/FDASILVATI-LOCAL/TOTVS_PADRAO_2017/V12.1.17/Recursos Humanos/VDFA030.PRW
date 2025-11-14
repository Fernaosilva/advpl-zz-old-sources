#include "VDFA030.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VDFA030    ³ Autor ³ Totvs                    ³ Data ³ 19/11/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cadastro de Candidato x Concurso / Controle de Requisitos.         ³±±
±±³          ³                                                                   ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               ³±±±±±±±±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄ¿±±
±±³Programador   ³ Data   ³ PRJ/REQ-Chamado ³  Motivo da Alteracao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivia F.      ³19/11/13³PRJ. M_RH001     ³-GSP-Cadastro de Candidato x Concurso /     ³±±
±±³              ³        ³REQ. 001851      ³  Controle de Requisitos.                   ³±±
±±³              ³        ³                 ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//------------------------------------------------------------------------------
/*/{Protheus.doc} VDFA030
Cadastro de Candidato x Concurso / Controle de Requisitos.

@sample 	VDFA030()

@param		
						
@return		aRotina 

@author	    Everson S P Junior			
@since		19/08/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function VDFA030()
Local oBrowse

oBrowse := FWmBrowse():New()
oBrowse:SetAlias( 'REW' )
oBrowse:SetDescription(STR0001) //'Manutenção Concurso/Funções/Requesitos'
oBrowse:DisableDetails()
oBrowse:Activate()

Return NIL


//------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Incluindo opção no Menu do browse.

@sample 	MenuDef()

@param		
						
@return		aRotina 

@author	    Everson S P Junior
@since		15/08/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina Title STR0002  Action 'VIEWDEF.VDFA030' OPERATION 2 ACCESS 0//'Visualizar'
ADD OPTION aRotina Title STR0003  Action 'VIEWDEF.VDFA030' OPERATION 4 ACCESS 0//'Manutenção'
ADD OPTION aRotina Title STR0004  Action 'VIEWDEF.VDFA030' OPERATION 5 ACCESS 0//'Excluir'

Return aRotina


//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Cria a estrutura a ser usada no Modelo de Dados.

@sample 	ModelDef()

@param		
						
@return		oModel	Retorna o Modelo de dados 

@author	   Everson S P Junior
@since		15/08/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Static Function ModelDef()
// 
Local oStruREW := FWFormStruct( 1, 'REW', /*bAvalCampo*/, /*lViewUsado*/ )
Local oStruRI7 := FWFormStruct( 1, 'RI7', /*bAvalCampo*/, /*lViewUsado*/ )
Local oStruREX := FWFormStruct( 1, 'REX', /*bAvalCampo*/, /*lViewUsado*/ )
Local oModel

                            
bCpoInit1 := {|| oModel:GetValue("REWMASTER", "REW_CODIGO") } 
oStruRI7:SetProperty('RI7_CODCON', MODEL_FIELD_INIT, bCpoInit1 )
/*
bCpoInit1 := {|| oModel:GetValue("RI7DETAIL", "RI7_CPF") } 
oStruREX:SetProperty('REX_CPF', MODEL_FIELD_INIT, bCpoInit1 )
*/
//passa para o campo não obrigatorio.
oStruRI7:SetProperty('RI7_CODCON',    MODEL_FIELD_OBRIGAT, .F. )
oStruREX:SetProperty('REX_CODCON',    MODEL_FIELD_OBRIGAT, .F. )
oStruREX:SetProperty('REX_CODFUN',    MODEL_FIELD_OBRIGAT, .F. )

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New('VDFA030MODEL', /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )


// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( 'REWMASTER', /*cOwner*/, oStruREW )     

// Adiciona ao modelo uma estrutura de formulário de edição por grid
oModel:AddGrid( 'RI7DETAIL', 'REWMASTER', oStruRI7, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
oModel:AddGrid( 'REXDETAIL', 'RI7DETAIL', oStruREX, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )    


// Faz relaciomaneto entre os compomentes do model 
oModel:SetRelation( 'RI7DETAIL', { { 'RI7_FILIAL', 'FWxFilial( "RI7" )' }, { 'RI7_CODCON', 'REW_CODIGO' } }, RI7->(IndexKey( 1 ) ) )
oModel:SetRelation( 'REXDETAIL', { { 'REX_FILIAL', 'FWxFilial( "REX" )' }, { 'REX_CODCON', 'RI7_CODCON' }, { 'REX_CODFUN', 'RI7_CODFUN' }} , REX->( IndexKey( 1 ) ) )
                                          

oModel:SetPrimaryKey( { "REW_FILIAL", "REW_CODIGO" } )                                       
// Liga o controle de nao repeticao de linha        
oModel:GetModel( 'RI7DETAIL' ):SetUniqueLine( { 'RI7_CODFUN' } )
oModel:GetModel( 'REXDETAIL' ):SetUniqueLine( { 'REX_CODREQ' } ) 


// Adiciona a descricao do Modelo de Dados
oModel:SetDescription( STR0005 )//'Manutenção de Concursos/Funções/Requesitos'

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'REWMASTER' ):SetDescription( STR0006)//'Dados do Concurso'
oModel:GetModel( 'RI7DETAIL' ):SetDescription( STR0007)//'Funções do Concurso'
oModel:GetModel( 'REXDETAIL' ):SetDescription( STR0008  )//'Requisitos do Concurso/Função'

                                                    
//Permissão de grid sem dados
oModel:GetModel( 'REXDETAIL' ):SetOptional( .T. )   
                                          
//Não permite alterar as linhas do grid.
oModel:GetModel( 'RI7DETAIL' ):SetNoDeleteLine( .F. )    

Return oModel


//------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado.

@sample 	ViewDef()

@param		
						
@return		oView	Retorna o objeto de View criado 

@author	    Everson S P Junior
@since		15/08/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Static Function ViewDef()

Local oStruREW := FWFormStruct( 2, 'REW' )
Local oStruRI7 := FWFormStruct( 2, 'RI7' )
Local oStruREX := FWFormStruct( 2, 'REX' ) 

// Cria a estrutura a ser usada na View
Local oModel   := FWLoadModel( 'VDFA030' )
Local oView
Local nOper   := ALTERA

//Remove campos da struct
oStruRI7:RemoveField( 'RI7_CODCON')
oStruRI7:RemoveField( 'RI7_DESCON')
oStruREX:RemoveField( 'REX_CODCON')
oStruREX:RemoveField( 'REX_DESCON')
oStruREX:RemoveField( 'REX_CODFUN')
oStruREX:RemoveField( 'REX_DESFUN')

//Deixa o campo  visual.
oStruREW:SetProperty('REW_CODIGO', MVC_VIEW_CANCHANGE  ,.F.)

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_REW', oStruREW, 'REWMASTER' )

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  'VIEW_RI7',  oStruRI7,  'RI7DETAIL' )
oView:AddGrid(  'VIEW_REX',  oStruREX,  'REXDETAIL' )
                               
// Criar um "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( 'SUPERIOR',  20 )
oView:CreateHorizontalBox( 'INFERIOR1', 40 )
oView:CreateHorizontalBox( 'INFERIOR2', 40 )

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( 'VIEW_REW', 'SUPERIOR' )
oView:SetOwnerView( 'VIEW_RI7', 'INFERIOR1')
oView:SetOwnerView( 'VIEW_REX', 'INFERIOR2')

// Liga a identificacao do componente
oView:EnableTitleView( 'VIEW_REW' )
oView:EnableTitleView( 'VIEW_RI7' )
oView:EnableTitleView( 'VIEW_REX' )       
Return oView 
