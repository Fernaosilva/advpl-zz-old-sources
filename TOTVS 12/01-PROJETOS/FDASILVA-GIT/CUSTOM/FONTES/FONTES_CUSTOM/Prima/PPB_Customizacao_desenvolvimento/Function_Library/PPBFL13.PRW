#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"
#include "Ap5Mail.ch"
#include "TbiConn.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} PPBFL13_TAB2_ROTAS
cTab5AutorizaMenuUser Contera o nome da rota principal a que o Parametro esta ligado. Ao selecionar a ROTA SERA EXIBIDO OS GRUPOS ASSOCIADOS           
@param: Nil
@author: Prima - Paulo Melo
@since: 01/01/2015
@version:  P01A
@Uso: PPBFL13

/*/
//-------------------------------------------------------------------

User Function PPBFL13()

Local cGFI00ID_campo	:= ""
Local aCampos
Local nCont := 0
Local aCampos			:= {}
Local lAchouCampo	:= .F.
Local nPar01Master_Qtd							:= 0
Local nPar02Associate_Qtd				:= 0
Local cPar03Master_Query					:= ""
Local cPar04Associate_Query		:= ""
	
Local cAlias  							:= ""
Local cAliasArq 					:= ""  // Gera alias para a tabela temporaria
	
	
	
Private oBrowse
Private cTab5AutorizaMenuUser //Alias da tabela temporaria com os dados

// Par?metros

	Private nPosDescNomeCampo		:= 34
Private cNomeArq												:=	""
Private lRetPergunta 							:= .F.

Private aPM4Field																									:= {}
Private aMain25Menu						      											:= {}		//  Array que conterar a lista menu de usuario

// Define Array da tabela temporaria


// Prefixo de Tipo de Registro
// = PM = Parametros Master
// = EP = Dados da Empresa e compartilhamento de registros
// = AP = Dados do Parametro em uso para aplicação
// = ME = Dados referente quando registro for relacionado a MENU DE USUARIOS
// = WV = Dados Referente a processamento de WorkView
// Inicia processo de criação da tabela GFIPARAMETROS

//Ascan(aPM4Data,{|x| Upper(x[1]) == 'ZKA_PM03' })

//               01-Nome do Campo     02-Tipo Campo  03-Tamanho campo 04-Decimais Campo
AADD(aPM4Field,	{"ZKA_FILIAL"	,"C"	,002		,00}) //Corresponde ao padrão Protheus. Ira Gravar Codigo da Filial Padrao SX2 - xFilial
AADD(aPM4Field,	{"ZKA_A010"			,"C"	,010		,00})	//Corresponde ao padrão Protheus. Ira Gravar Codigo da Filial contido em SM0->M0_CODFIL
AADD(aPM4Field,	{"ZKA_A015"			,"C"	,010		,00})	//Corresponde ao padrão Protheus. Ira Gravar Codigo da Empresa contido em SM0->M0_CODIGO

// Em 28/07/2016 Campos Novos
AADD(aPM4Field,	{"ZKA_A020"			,"C"	,006		,00})	//Codigo Cliente
AADD(aPM4Field,	{"ZKA_A025"			,"C"	,002		,00})	//Loja  Cliente
AADD(aPM4Field,	{"ZKA_A030"			,"C"	,006		,00})	//Codigo Fornecedor
AADD(aPM4Field,	{"ZKA_A035"			,"C"	,002		,00})	//Loja  Fornecedor
AADD(aPM4Field,	{"ZKA_A040"			,"C"	,250		,00})	//Grupo Codigo Cliente
AADD(aPM4Field,	{"ZKA_A045"			,"C"	,250		,00})	//Grupo Codigo Fornecedor
// Em 28/07/2016 Campos Novos


AADD(aPM4Field,	{"ZKA_C010"			,"C"	,004		,00})	//Prefixo do Produto dono do registro F100=GFI
AADD(aPM4Field,	{"ZKA_C015"			,"C"	,001		,00})	//Ativo S/N
AADD(aPM4Field,	{"ZKA_C020"			,"C"	,010	,00})	//Data Validade
AADD(aPM4Field,	{"ZKA_C025"			,"C"	,250		,00})	//CNPJ Liberados para uso
AADD(aPM4Field,	{"ZKA_C030"			,"C"	,250		,00})	//ADMINISTRADOR ID de Usuarios Autorizados alterar
AADD(aPM4Field,	{"ZKA_C035"			,"C"	,250		,00})	//ADMINISTRADOR - Grupo de Usuarios Autorizados alterar

AADD(aPM4Field,	{"ZKA_E010"			,"C"	,004		,00})	//Tipo Função TFM0=MenuUsuario TFP0=Parametro Usuario TFPG=Grupo a qual o Parametro esta ligado TFPP=Parametro Prima. Não Pode ser alterado por usuario
AADD(aPM4Field,	{"ZKA_E015"			,"C"	,020		,00})	//ID DA FUNÇÃO. Sempre inicia com prefixo do produto definido em ZKA_C010. Exemplo F100nnnnnnnnnnnnn
AADD(aPM4Field,	{"ZKA_E020"			,"C"	,010		,00})	//PREFIXO DA FUNÇÃO. Sempre inicia com prefixo do produto definido em ZKA_E015. Uso apenas para menu de usuario
AADD(aPM4Field,	{"ZKA_E025"			,"C"	,160		,00})	//Contem a Descrição do Conteudo do campo ZKA_E015
AADD(aPM4Field,	{"ZKA_E030"			,"C"	,020		,00})	//Contera o Grupo a qual a função pertence. Campo ZKA_E015
AADD(aPM4Field,	{"ZKA_E035"			,"C"	,120		,00})	//Contera  a Descrição do Grupo a qual a função pertence. Campo ZKA_E015
AADD(aPM4Field,	{"ZKA_E040"			,"C"	,250		,00})	//ID de Usuarios Autorizados Uso
AADD(aPM4Field,	{"ZKA_E045"			,"C"	,250		,00})	//Grupo de Usuarios Autorizados Uso
AADD(aPM4Field,	{"ZKA_EX01"			,"C"	,250		,00})	//Uso exclusivo quando registro for um Parametro. Sera o conteudo da regra de negocio
AADD(aPM4Field,	{"ZKA_EX02"			,"C"	,250		,00})	//Uso exclusivo quando registro for um Parametro. Sera o conteudo da regra de negocio

AADD(aPM4Field,	{"ZKA_EX03"			,"C"	,250		,00})	//COMBOBOX DO PARAMETRO -Uso exclusivo quando registro for um Parametro. Sera o conteudo da regra de negocio
AADD(aPM4Field,	{"ZKA_EX04"			,"C"	,250		,00})	//COMBOBOX DO PARAMETRO -Uso exclusivo quando registro for um Parametro. Sera o conteudo da regra de negocio
AADD(aPM4Field,	{"ZKA_EX05"			,"C"	,250		,00})	//RESPOSTA PADRAO DO PARAMETRO -Uso exclusivo quando registro for um Parametro. Sera o conteudo da regra de negocio


////////////////////////////////////////////////////////
// Gera estrutura arquivo temporario																		//
///////////////////////////////////////////////////////

cAlias  							:= ""
cAliasArq 					:= GetNextAlias()	    // Gera alias para a tabela temporaria

//-------------------------------------------------------------------------------------------------------------------------------------+
// cTab5AutorizaMenuUser Contera o nome da rota principal a que o Parametro esta ligado. Ao selecionar a ROTA SERA EXIBIDO OS GRUPOS ASSOCIADOS    +
//-------------------------------------------------------------------------------------------------------------------------------------+

c2NomeArq:=CriaTrab(Nil,.F.)
IF TCCanOpen(c2NomeArq)
	TCDelFile(c2NomeArq)
ENDIF
DBCreate(c2NomeArq,aPM4Field, "TOPCONN")
DbUseArea(.T.,"TOPCONN",c2NomeArq,"cTab5AutorizaMenuUser")
DBSelectArea("cTab5AutorizaMenuUser")
cChave := "ZKA_E020"
cTab5AutorizaMenuUser->(DbCreateIndex(c2NomeArq, cChave,{|| &cChave},.F.))
	
////////////////////////////////////////////////////////////////////////////////
// POPULA ARQUIVO TEMPORARIO COM AS ROTAS DEFINIDAS NO ARRAY MASTER DE ROTAS		//
////////////////////////////////////////////////////////////////////////////////

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////  ARRAY MENU USUARIO  ///////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//                 ZKA_E015      		,ZKA_E020														,ZKA_E025
AADD(aMain25Menu, {"PPB001A"      	,"TAB1_050"												,"Oficial PPB-Tabela 1. Planilha De Insumos"})
AADD(aMain25Menu, {"PPB002A"      	,"TAB2_050"												,"Oficial PPB-Tabela 2. Composição Dos Produtos Incentivados"})

AADD(aMain25Menu, {"PPB03A"      		,"TAB3_030"												,"Oficial PPB-Tabela 3. Prod/Insumo Estoque"})
AADD(aMain25Menu, {"PPB004A"      	,"TAB4_040"												,"Oficial PPB-Tabela 4. Notas Emitidas"})
AADD(aMain25Menu, {"PPB005A"      	,"TAB5_050"												,"Oficial PPB-Tabela 5. Notas Recebidas"})
AADD(aMain25Menu, {"PPB0MA"      		,"CAD_SZ8_H"											,"Cadastro Capa PPB - MODELOS"})
AADD(aMain25Menu, {"PPB0MB"      		,"CAD_SZ9_I"											,"Cadastro Insumos PPB - MODELOS"})
AADD(aMain25Menu, {"PPBFL12"      	,"UTIL_SZQ-A"						 			,"PPBFL12-Produtos Incentivados - Gera Estrutura SZQ A Partir da tabela SZ9"})
AADD(aMain25Menu, {"PPBFL11"      	,"UTIL_MOD7"						 			 ,"PPBFL11-Importa Relatorio Modelo 7 - registro de INventario"})
AADD(aMain25Menu, {"PPB0UA2"      	,"UTIL_SB1-A"						 			,"PPB0UA2-Atualiza SB1-Cadastro Material / SB5-Complemento a Partir tabela SZ8"})


For LkoNext := 1 To Len(aMain25Menu)
						// Inicia processo para gravar os CAMPOS do registro correspondente a MENU DE usuarios
						DBSelectArea("cTab5AutorizaMenuUser")
						Reclock("cTab5AutorizaMenuUser",.T.)
						cTab5AutorizaMenuUser->ZKA_E015		:=  aMain25Menu[LkoNext][01]
						cTab5AutorizaMenuUser->ZKA_E020		:=  aMain25Menu[LkoNext][02]
						cTab5AutorizaMenuUser->ZKA_E025		:=  aMain25Menu[LkoNext][03]
    		MsUnlock()
Next LkoNext


///////////////////////////////////////////////////////////////////

// AADD(aCampos, {"Processo ID" 							, 	"ZKA_E015" ,"C",020,00, "@!"	})				
AADD(aCampos, {"PREFIXO" 											, 	"ZKA_E020" ,"C",010,00, "@!"	})				
AADD(aCampos, {"Descrição" 									, 	"ZKA_E025" ,"C",120,00, "@!"	})				
///////////////////////////////////////////////////////////////////

	
oBrowse := FWMBrowse():New()
oBrowse:SetAlias("cTab5AutorizaMenuUser")					   		// Alias da tabela utilizada
oBrowse:SetMenuDef("PPBFL13")			   			// Nome do fonte onde esta a função MenuDef
oBrowse:SetDescription("Prima Projeto PPB "   )
oBrowse:SetWalkthru(.F.)
oBrowse:SetAmbiente(.F.)
oBrowse:SetLocate()
oBrowse:DisableDetails()
oBrowse:DisableConfig()

For nCont := 1 To Len(aCampos)
				// oBrowse:AddColumn({aCampos[nCont][1],&("{|| cTab5AutorizaMenuUser->" + aCampos[nCont][2] + "}"),aCampos[nCont][3],aCampos[nCont][6],1,aCampos[nCont][4],aCampos[nCont][5],.T.,{||.T.},.F.,{||.T.},NIL,{||.T.},.F.,.T.,{} } )
				oBrowse:AddColumn({;
					aCampos[nCont][1],;					  																								// T?tulo da coluna
				&("{|| cTab5AutorizaMenuUser->" + aCampos[nCont][2] + "}"),;	// Code-Block de carga dos dados
				aCampos[nCont][3],;																															 // Tipo de dados
				""	,; // aCampos[nCont][6],;																																// M?scara
				IIF(aCampos[nCont][3]="N" .OR. aCampos[nCont][3]="D",2,1),;				// Alinhamento (0=Centralizado, 1=Esquerda ou 2=Direita)																																												// Alinhamento (0=Centralizado, 1=Esquerda ou 2=Direita)
				aCampos[nCont][4],;																																// Tamanho
				aCampos[nCont][5],;																																// Decimal
				.T.,;																																														// Indica se permite a edição				
				{||.T.},;																																										// Code-Block de validação da coluna ap?s a edição				
				.F.,;																																														// Indica se exibe imagem			
				{||u_PPBFL13B("DUPLO_CLIQUE")},;																					// Code-Block de execução do duplo clique
				NIL,;																																														// Vari?vel a ser utilizada na edição (ReadVar)
				{||.T.},;																																										// Code-Block de execução do clique no header
				.F.,;																																														// Indica se a coluna ser? exibida nos detalhes do Browse
				.T.,{} } )																																									// Opções de carga dos dados (Ex: 1=Sim, 2=n?o)

	Next nCont

oBrowse:Activate()


// Fecha tabelas temporarias
Fun100CloseFile()
Return NIL






//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
          
@param: Nil
@author: Prima - Paulo Melo
@since: 01/01/2015
@version:  P01A
@Uso: MenuDef
/*/
//-------------------------------------------------------------------
Static Function MenuDef()


	Local aRotina  := {}
	Local lKBK10PrimaUSRMAN_ExistDir	:= .T.
	Local lKBK11PrimaUSRMAN_ExistLIB	:= .T.
	Local lKBK12PrimaUSRMAN_ExistVOL	:= .T.
	Local lKBK00PrimaSuporte									:= .F.
// ADD OPTION aRotina TITLE ""  ACTION 'U_PPBFL13B("MODEL1",3)'          OPERATION 3 ACCESS 0
// ADD OPTION aRotina TITLE "Executar Opção Selecionada"  ACTION 'U_PPBFL13B("DUPLO_CLIQUE",3)'          OPERATION 3 ACCESS 0
ADD OPTION aRotina TITLE "Executar Opção Selecionada" ACTION 'U_PPBFL13B("DUPLO_CLIQUE",3)'          OPERATION 3 ACCESS 0

Return aRotina









/** ------------------------------------------------------------------------------------------
{Protheus.doc} PPBFL13B()
WorkProcess
          
@param:NIL
@author: Prima - Paulo Melo
@since: 01/01/2015
@version:  P01A
@Uso: P01A0MB
------------------------------------------------------------------------------------------ **/
User Function PPBFL13B(cFuncao,nOperation)

Local aArea							:= GetArea()
Local lRet								:= .T.
Local nRet       	:= Nil
Local lAchouReg			:= .F.


/*
/////////////////////////////////////////  ARRAY MENU USUARIO  ///////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//                 ZKA_E015      		,ZKA_E020														,ZKA_E025

AADD(aMain25Menu, {"PPB001A"      	,"TAB1_050"												,"Oficial PPB-Tabela 1. Planilha De Insumos"})
AADD(aMain25Menu, {"PPB002A"      	,"TAB2_050"												,"Oficial PPB-Tabela 2. Composição Dos Produtos Incentivados"})


AADD(aMain25Menu, {"PPB03A"      		,"TAB3_030"												,"Oficial PPB-Tabela 3. Prod/Insumo Estoque"})
AADD(aMain25Menu, {"PPB004A"      	,"TAB4_040"												,"Oficial PPB-Tabela 4. Notas Emitidas"})
AADD(aMain25Menu, {"PPB005A"      	,"TAB5_050"												,"Oficial PPB-Tabela 5. Notas Recebidas"})
AADD(aMain25Menu, {"PPB0MA"      	,"CAD_SZ8_H"														,"Cadastro Capa PPB - MODELOS"})
AADD(aMain25Menu, {"PPB0MB"      	,"CAD_SZ9_I"														,"Cadastro Insumos PPB - MODELOS"})
AADD(aMain25Menu, {"PPBFL12"      	,"UTIL_SZQ-A"						 			,"PPBFL12-Produtos Incentivados - Gera Estrutura SZQ A Partir da tabela SZ9"})
AADD(aMain25Menu, {"PPBFL11"      	,"UTIL_MOD7"						 			 ,"PPBFL11-Importa Relatorio Modelo 7 - registro de INventario"})
AADD(aMain25Menu, {"PPB0UA2"      	,"UTIL_SB1-A"						 			,"PPB0UA2-Atualiza SB1-Cadastro Material / SB5-Complemento a Partir tabela SZ8"})


*/


dbSelectArea("cTab5AutorizaMenuUser")

If MsgBox("Confirme processamento " + AllTrim(cTab5AutorizaMenuUser->ZKA_E020) + " - " + AllTrim(cTab5AutorizaMenuUser->ZKA_E025)                                     ,"Prima Informa","YESNO") == .F.
   Return()
Endif          


Do Case
Case AllTrim(cTab5AutorizaMenuUser->ZKA_E020) = "TAB1_050"				// Oficial PPB-Tabela 1. Planilha De Insumos
					u_PPB001A()
Case AllTrim(cTab5AutorizaMenuUser->ZKA_E020) = "TAB2_050"				// Oficial PPB-Tabela 2. Composição Dos Produtos Incentivados
					u_PPB002A()
Case AllTrim(cTab5AutorizaMenuUser->ZKA_E020) = "TAB3_030"				// Oficial PPB-Tabela 3. Prod/Insumo Estoque
					u_PPB03A()
Case AllTrim(cTab5AutorizaMenuUser->ZKA_E020) = "TAB4_040"				// Oficial PPB-Tabela 4. Notas Emitidas
					u_PPB004A()
Case AllTrim(cTab5AutorizaMenuUser->ZKA_E020) = "TAB5_050"				// Oficial PPB-Tabela 5. Notas Recebidas
					u_PPB005A()


Case AllTrim(cTab5AutorizaMenuUser->ZKA_E020) = "CAD_SZ8_H"				// Cadastro Capa PPB - MODELOS
					u_PPB0MA()
Case AllTrim(cTab5AutorizaMenuUser->ZKA_E020) = "CAD_SZ9_I"				// Cadastro Insumos PPB - MODELOS
					u_PPB0MB()


Case AllTrim(cTab5AutorizaMenuUser->ZKA_E020) = "UTIL_SZQ-A"		// PPBFL12-Produtos Incentivados - Gera Estrutura SZQ A Partir da tabela SZ9
					u_PPBFL12()
Case AllTrim(cTab5AutorizaMenuUser->ZKA_E020) = "UTIL_MOD7"			// PPBFL11-Importa Relatorio Modelo 7 - registro de INventario
					// u_PPBFL11()
Case AllTrim(cTab5AutorizaMenuUser->ZKA_E020) = "UTIL_SB1-A"			// PPB0UA2-Atualiza SB1-Cadastro Material / SB5-Complemento a Partir tabela SZ8
					// u_PPBFL11()


EndCase
					




dbSelectArea("cTab5AutorizaMenuUser")

RestArea( aArea )
Return Nil




















/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun100CloseFile()
Fecha e Exclui Tabela Temporaria	
          
@param:NIL
@author: Prima - Paulo Melo
@since: 01/01/2015
@version:  P01A
@Uso: P01A0MB
------------------------------------------------------------------------------------------ **/
Static Function Fun100CloseFile()

// Fecha e Exclui Tabela Temporaria	

// Contera o nome da rota principal a que o Parametro esta ligado. Ao selecionar a ROTA SERA EXIBIDO OS GRUPOS ASSOCIADOS
dbSelectArea("cTab5AutorizaMenuUser")
cTab5AutorizaMenuUser->(DbCloseArea())
//If TCCanOpen(c2NomeArq)
	TCDelFile(c2NomeArq)
//EndIf
dbSelectArea("SB1")

Return()

