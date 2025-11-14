#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#include "PLSMGER.CH"
#include "PLSMCCR.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PLSA447  º Autor ³Everton M. Fernandesº Data ³  03/05/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Função voltada para Cadastro de Versões da TISS            ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ PLSA447                                                    ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSA447()
Local oBrowse

If !FWAliasInDic("BVV", .F.)
	MsgAlert("Para esta funcionalidade é necessário executar os procedimentos referente ao chamado: THQGIW")
	Return()
EndIf

//retorno do F3 da função PLS505TAG
PRIVATE cTagXML := ""
PRIVATE cCamTag := ""
//retorno do F3 da função PL505LEXP
PRIVATE cDADEXP := ""
// Instanciamento da Classe de Browse
oBrowse := FWMBrowse():New()
// Definição da tabela do Browse
oBrowse:SetAlias('BVV')

// Titulo da Browse
oBrowse:SetDescription( 'Versões TISS' )

// Ativação da Classe
oBrowse:Activate()

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ ModelDef º Autor ³Bruno Iserhardt     º Data ³  02/08/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Define o modelo de dados da aplicação                      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ PLSA448                                                    ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruBVV := FWFormStruct( 1, 'BVV', /*bAvalCampo*/,/*lViewUsado*/ )
Local oStruBVP := FWFormStruct( 1, 'BVP' ) //Variaveis TISS
Local oStruBVR := FWFormStruct( 1, 'BVR' ) //Validação das Transações TISS
// Modelo de dados construído
Local oModel   := MPFormModel():New('PLSA447', /*bPreValidacao*/, {|oModel| Pls447Cmt(oModel)}/*bPosValidacao*/, , /*bCancel*/ ) //
// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( 'BVVMASTER', /*cOwner*/, oStruBVV, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
// Adiciona ao modelo uma componente de grid
oModel:AddGrid( 'BVPDETAIL', 'BVVMASTER', oStruBVP )

oModel:AddGrid( 'BVRDETAIL', 'BVVMASTER', oStruBVR )

// Faz relacionamento entre os componentes do model
oModel:SetRelation( 'BVPDETAIL', {	{ 'BVP_FILIAL'	, 'xFilial( "BVP" )'	},;
       								{ 'BVP_TISVER'	, 'BVV_TISVER' 		} }, BVP->( IndexKey( 1 ) ) )

oModel:SetRelation( 'BVRDETAIL', {	{ 'BVR_FILIAL'	, 'xFilial( "BVR" )'	},;
       								{ 'BVR_TISVER'	, 'BVV_TISVER' 		} }, BVR->( IndexKey( 1 ) ) )

oModel:SetPrimaryKey( {"BVV_FILIAL", "BVV_TISVER"} )

// Adiciona a descricao do Modelo de Dados
oModel:GetModel( 'BVVMASTER' ):SetDescription( 'Versões TISS' )
oModel:GetModel( 'BVPDETAIL' ):SetDescription( 'Variáveis' )
oModel:GetModel( 'BVRDETAIL' ):SetDescription( 'Validação das Transações' )

//BVP não é obrigatoria
oModel:GetModel('BVPDETAIL'):SetOptional(.T.)
oModel:GetModel('BVRDETAIL'):SetOptional(.T.)
Return oModel

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ MenuDef  º Autor ³Everton M. Fernandesº Data ³  02/08/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Define o menu da aplicação                                 ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ PLSA448                                                    ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
Local aRotina := {}
ADD OPTION aRotina Title 'Visualizar'			Action 'VIEWDEF.PLSA447' OPERATION 2 ACCESS 0
ADD OPTION aRotina Title 'Incluir' 				Action 'VIEWDEF.PLSA447' OPERATION 3 ACCESS 0
ADD OPTION aRotina Title 'Alterar' 				Action 'VIEWDEF.PLSA447' OPERATION 4 ACCESS 0
ADD OPTION aRotina Title 'Excluir' 				Action 'VIEWDEF.PLSA447' OPERATION 5 ACCESS 0
ADD OPTION aRotina Title 'Imprimir' 			Action 'VIEWDEF.PLSA447' OPERATION 8 ACCESS 0
ADD OPTION aRotina TITLE '(re)Carregar Versao' 	Action "PRECVER" OPERATION 10 ACCESS 0

Return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ ViewDef  º Autor ³Everton M. Fernandesº Data ³  02/08/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Define o modelo de dados da aplicação                      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ PLSA448                                                    ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oStruBVV := FWFormStruct( 2, 'BVV' )
Local oStruBVP := FWFormStruct( 2, 'BVP' ) //Variáveis
Local oStruBVR := FWFormStruct( 2, 'BVR' ) //Validação das Transações

// Cria a estrutura a ser usada na View
Local oModel   := FWLoadModel( 'PLSA447' )

Local oView
//Retira o campo código da tela
oStruBVP:RemoveField('BVP_TISVER')
oStruBVR:RemoveField('BVR_TISVER')

oModel:SetPrimaryKey( {"BVV_FILIAL", "BVV_TISVER"} )

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_BVV', oStruBVV, 'BVVMASTER' )

//Adiciona no nosso View um controle do tipo Grid (antiga Getdados)
oView:AddGrid( 'VIEW_BVP', oStruBVP, 'BVPDETAIL' )
oView:AddGrid( 'VIEW_BVR', oStruBVR, 'BVRDETAIL' )

//Nao deixa duplicar o campo BTD_CAMPO
oModel:GetModel( 'BVPDETAIL' ):SetUniqueLine( { 'BVP_NOMVAR', 'BVP_TISVER'  } )
oModel:GetModel( 'BVRDETAIL' ):SetUniqueLine( { 'BVR_TRANS' , 'BVR_TISVER'  } )

// Criar um "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( 'SUPERIOR', 20 )
oView:CreateHorizontalBox( 'INFERIOR', 80 )

//Cria as Folders
oView:CreateFolder( 'PASTA_INFERIOR' ,'INFERIOR' )

//Cria as pastas
oView:AddSheet( 'PASTA_INFERIOR'    , 'ABA_VARIAVEIS'    , "Variáveis" ) //'Variáveis'
oView:AddSheet( 'PASTA_INFERIOR'    , 'ABA_TRANSACOES'    , "Validação das Transações" ) //'Validação das Transações'

oView:CreateVerticalBox( 'BOX_VARIAVEIS',  100,,, 'PASTA_INFERIOR', 'ABA_VARIAVEIS' )
oView:CreateVerticalBox( 'BOX_TRANSACOES', 100,,, 'PASTA_INFERIOR', 'ABA_TRANSACOES' )

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( 'VIEW_BVV', 'SUPERIOR' )
oView:SetOwnerView( 'VIEW_BVP', 'BOX_VARIAVEIS' )
oView:SetOwnerView( 'VIEW_BVR', 'BOX_TRANSACOES' )

// Retorna o objeto de View criado
Return oView



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Funcao   ³PLS447CMT Autor ³Rogério Tabosa      º Data ³  31/01/2014   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Tratamentos e processamento no Commit                      ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLS447CMT(oModel)
Local aArea 	:= getArea()
Local cTisVer	:= oModel:GetValue('BVVMASTER','BVV_TISVER') //Pego a versão atribuida
Local cVerCopy 	:= BVV->BVV_TISVER
Local oObj := fwviewactive()

// Primeiro eu gravo o formulario
//FwFormCommit(oModel)
// verifico se existe o Alias de expressões das criticas e se a operaçao é alteraçao ou inclusão
If !PLSALIASEXI("BVN") .OR. oObj:GetBrowseOpc() <> 6
	Return(.T.)
EndIf

If oObj:GetBrowseOpc() == 6
	DbSelectArea("BVN")
	BVN->(DbSetOrder(1))
	If !MsSeek(xFilial("BVN") + cTisVer) .AND. MsSeek(xFilial("BVN") + cVerCopy) // Verifico se existe alguma validaçao já cadastrada na nova versão se não nao preciso gravar novamente
		If MsgYesNo("Deseja copiar as validaçoes/expressões (BVN) das criticas de XML de importação de Guias para essa versão?" )
			PlsCpyVTis("BVN", "BVN_TISVER", cVerCopy, cTisVer, 1)
		EndIf
	EndIf
	RestArea(aArea)
EndIf
Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Funcao   ³PlsCpyVTis Autor ³Rogério Tabosa      º Data ³  31/01/2014  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Tratamentos e processamento no Commit                      ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsCpyVTis(cAliUso, cCpoVer, cVCopy, cNewVer, nInd)
Local aArea	:= getArea()
Local aHeadA	:= {}
Local aColsA	:= {}
Local aTrabA	:= {}
Local nI		:= 0
Local nC		:= 0

If !Empty(cVCopy)

	dbSelectArea(cAliUso)
	HS_BDados(cAliUso, @aHeadA, @aColsA, @nC, 1, , "BVN->BVN_TISVER == '" + cVCopy + "'",,,"ALL",,,,,,,,,,,,,,,,,,,,.T.)

	If !Empty(aColsA)
		For nI := 1 to Len(aColsA)
			RecLock(cAliUso, .T.)
				HS_GRVCPO(cAliUso, aColsA, aHeadA, nI)
				&(cAliUso + "_FILIAL") 	:= xFilial(cAliUso)
				&(cCpoVer) 				:= cNewVer
			MsUnlock()
		Next nI
	EndIf
EndIf
RestArea(aArea)
Return                                                      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Funcao   ³PRECVER Autor ³Daher			        º Data ³  05/08/2014  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Carregar as tabelas envolvidas com tiss			          ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PRECVER()
           
LOCAL cCodOpe  := PlsIntPAd()
LOCAL cTissVer := ""
                 
If SX2->(MsSeek("BVN")) .AND. !("BVN_TISVER" $ SX2->X2_UNICO)
  MsgStop("É necessária a aplicação do compatibilizador UPDPLSBC para executar esta rotina")
  return
Endif
   
If !SX2->(MsSeek("B4D")) 
  MsgStop("É necessária a aplicação do compatibilizador UPDPLSDO para executar esta rotina")
  return
Endif
                                                             
fCriaSX1("PRECVER447")
Pergunte("PRECVER447",.T.)
If Len(alltrim(strtran(mv_par01,' ',''))) >= 7 .OR. Len(alltrim(strtran(mv_par01,' ',''))) != 7  
	If alltrim(strtran(mv_par01,".","")) == ""    
		MsgAlert("Obrigatório o preenchimento da versao TISS")
		return
	ElseIf mv_par01 < "3"
		MsgAlert("Preenchimento da versao TISS deve ser maior que a versão 2")
		return
	Else
		cTissVer := AllTrim(mv_par01)	
	EndIf
//MsgAlert("Obrigatorio o preenchimento da versao tiss no padrao X.XX.XX")
Endif                  


If  !MsgYesNo("ATENÇÃO! Deseja REALMENTE carregar as configurações para versao tiss "+cTissVer+" ?" + CHR(13)+CHR(10) +;
  			  "Efetue um backup das tabelas BVN,BVP,BVV,BVR,B7C,B7B,B7A e BTU antes de continuar.","Recarregar Versao") 
  return
Endif
		
__xFAtuGCS(cTissVer)
__xFAtuDP()
__xFAtuGAn(cCodOpe,cTissVer)
__xFAtuImp(cCodOpe,cTissVer)

MsgInfo("Tabela carregadas com sucesso!")
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Funcao   fCriaSX1 Autor ³Daher			        º Data ³  05/08/2014  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Carregar as tabelas envolvidas com tiss			          ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fCriaSX1(cPerg)

LOCAL aNewSx1Stru := { 	;
							  		'X1_GRUPO  ', ;
							  		'X1_ORDEM  ', ;
							  		'X1_PERGUNT', ;
							  		'X1_PERSPA ', ;
							  		'X1_PERENG ', ;
							  		'X1_VARIAVL', ;
							  		'X1_TIPO   ', ;
							  		'X1_TAMANHO', ;
							  		'X1_DECIMAL', ;
							  		'X1_PRESEL ', ;
							  		'X1_GSC    ', ;
							  		'X1_VALID  ', ;
							  		'X1_VAR01  ', ;
							  		'X1_DEF01  ', ;
							  		'X1_DEFSPA1', ;
							  		'X1_DEFENG1', ;
							  		'X1_CNT01  ', ;
							  		'X1_VAR02  ', ;
							  		'X1_DEF02  ', ;
							  		'X1_DEFSPA2', ;
							  		'X1_DEFENG2', ;
							  		'X1_CNT02  ', ;
							  		'X1_VAR03  ', ;
							  		'X1_DEF03  ', ;
							  		'X1_DEFSPA3', ;
							  		'X1_DEFENG3', ;
							  		'X1_CNT03  ', ;
							  		'X1_VAR04  ', ;
							  		'X1_DEF04  ', ;
							  		'X1_DEFSPA4', ;
							  		'X1_DEFENG4', ;
							  		'X1_CNT04  ', ;
							  		'X1_VAR05  ', ;
							  		'X1_DEF05  ', ;
							  		'X1_DEFSPA5', ;
							  		'X1_DEFENG5', ;
							  		'X1_CNT05  ', ;
							  		'X1_F3     ', ;
							  		'X1_PYME   ', ;
							  		'X1_GRPSXG ', ;
							  		'X1_HELP'   , ;
							  		'X1_PICTURE'}
Local aRegs	:=	{}
aadd(aRegs,{cPerg,"01",'Versao?',"","","mv_ch1","C", 8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","","","!.!!.!!",""})

PlsVldPerg(aRegs,aNewSx1Stru)

Return
