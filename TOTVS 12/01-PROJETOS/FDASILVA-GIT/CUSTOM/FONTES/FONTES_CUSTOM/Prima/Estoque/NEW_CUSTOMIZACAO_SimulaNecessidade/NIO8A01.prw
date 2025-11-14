#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"
#include "Ap5Mail.ch"
#DEFINE USADO Chr(0)+Chr(0)+Chr(1)

/*


@param: NIL
@author:Divisão de Projetos ESpeciais 
@since:12/10/2016
@version:1_050_20161101
@Uso:Area de Materiais Planejamento 

--*/
User Function NIO8A01()

Local nRet
Private aAmb010OnLineDicionarioApoio 					:= {}
Private aSG1CamposApoio																			:= {}
Private aSD4CamposApoio																			:= {}
Private aCols																													:= {}
Public cCodProduto 																							:= ""
Public nPaiQtd																												:= 0



/// Carrega estrutura e Dados /////////////////////////////////
Fun110CriaTMPP01ROTA()																																																	//
//////////////////////////////////////////////////////////////

nRet := FWExecView("Executando interface principal" ,'NIO8A01' ,MODEL_OPERATION_UPDATE,,{ || .T.},,) //'Altera?'

dbSelectArea("TMPP01ROTA")
TMPP01ROTA->(DbCloseArea())
dbSelectArea("cAliasSD4")
cAliasSD4->(DbCloseArea())
Return(nRet)
         


         
         




//--------------------------------------------------------------------------------------//
/*/{Protheus.doc} ModelDef()
Gereciamento da interface de coleta de ordem de produção
          
@Paulo Melo Prima Projetos
@since 14/10/2018
@version P11
/*/
//--------------------------------------------------------------------------------------//
Static Function ModelDef()

Local oStructROTA := FWFormModelStruct():New()	
Local oModel 		:= Nil                         

Local lk2 					:= 0
Local aArea    := GetArea()
Local bValid   := Nil
Local bWhen    := Nil
Local bRelac   := Nil
Local aCombo   := {}

// forma nova de perguntas
// Parametros do relatorio
// mv_par01:    Codigo Material PA/PI
// mv_par02:    Quantidade a ser simulada para producao
// mv_par03:    Nivel da estrutura que sera exibido
// mv_par04:    Exibe apenas componentes em falta
// mv_par05:    Almoxarifado
// mv_par06:    Tipo Material 1-importa. 2-nacional  3-Ambos

oStructROTA:AddTable("TMPP01ROTA" 	,;																												// [01] Alias da tabela
																											{""}			,;																													// [02] Array com os campos que correspondem a primary key
																											"Prima-Nitere Estrutura Necessidade Calculo"  )	

oStructROTA:AddField( ;                      														// Ord. Tipo Desc. 
AllTrim( 'Ordem Produção'    )        											, ;      	// [01]  C   Titulo do campo 
AllTrim( 'Ordem Produção' )     																		, ;      // [02]  C   ToolTip do campo 
"OPNUMERO"        			             																, ;      // [03]  C   identificador (ID) do Field 
TAMSX3("D4_OP")[3]                       		       , ;      // [04]  C   Tipo do campo 
TAMSX3("D4_OP")[1]                                , ;      // [05]  N   Tamanho do campo 
TAMSX3("D4_OP")[2]                                , ;      // [06]  N   Decimal do campo 
NIL																																															, ;    		// [07]  B   Code-block de validação do campo 
NIL                                               , ;      // [08]  B   Code-block de validação When do campo 
NIL                																															, ;      // [09]  A   Lista de valores permitido do campo 
.T.                                               , ;      // [10]  L   Indica se o campo tem preenchimento obrigatório 
NIL       																																								, ;      // [11]  B   Code-block de inicializacao do campo 
.F.                                               , ;      // [12]  L   Indica se trata de um campo chave 
NIL                                               , ;      // [13]  L   Indica se o campo pode receber valor em uma operação de update. 
.F.                                               )        // [14]  L   Indica se o campo é virtual 

oStructROTA:AddField( ;                      														// Ord. Tipo Desc. 
AllTrim( 'Produto'    )        																			, ;      	// [01]  C   Titulo do campo 
AllTrim( 'Produto' )     																									, ;      // [02]  C   ToolTip do campo 
"OPPRODUTO" 	       			             															, ;      // [03]  C   identificador (ID) do Field 
TAMSX3("B1_COD")[3]                       		      , ;      // [04]  C   Tipo do campo 
TAMSX3("B1_COD")[1]                               , ;      // [05]  N   Tamanho do campo 
TAMSX3("B1_COD")[2]                               , ;      // [06]  N   Decimal do campo 
NIL																																															, ;    		// [07]  B   Code-block de validação do campo 
NIL                                               , ;      // [08]  B   Code-block de validação When do campo 
NIL                																															, ;      // [09]  A   Lista de valores permitido do campo 
.F.                                               , ;      // [10]  L   Indica se o campo tem preenchimento obrigatório 
NIL       																																								, ;      // [11]  B   Code-block de inicializacao do campo 
.F.                                               , ;      // [12]  L   Indica se trata de um campo chave 
NIL                                               , ;      // [13]  L   Indica se o campo pode receber valor em uma operação de update. 
.F.                                               )        // [14]  L   Indica se o campo é virtual 

oStructROTA:AddField( ;                      														// Ord. Tipo Desc. 
AllTrim( 'Descrição'    )        																	, ;      	// [01]  C   Titulo do campo 
AllTrim( 'Descrição' )     																							, ;      // [02]  C   ToolTip do campo 
"OPPRONOME" 	       			             														, ;      // [03]  C   identificador (ID) do Field 
TAMSX3("B1_DESC")[3]                       		     , ;      // [04]  C   Tipo do campo 
TAMSX3("B1_DESC")[1]                              , ;      // [05]  N   Tamanho do campo 
TAMSX3("B1_DESC")[2]                              , ;      // [06]  N   Decimal do campo 
NIL																																															, ;    		// [07]  B   Code-block de validação do campo 
NIL                                               , ;      // [08]  B   Code-block de validação When do campo 
NIL                																															, ;      // [09]  A   Lista de valores permitido do campo 
.F.                                               , ;      // [10]  L   Indica se o campo tem preenchimento obrigatório 
NIL       																																								, ;      // [11]  B   Code-block de inicializacao do campo 
.F.                                               , ;      // [12]  L   Indica se trata de um campo chave 
NIL                                               , ;      // [13]  L   Indica se o campo pode receber valor em uma operação de update. 
.F.                                               )        // [14]  L   Indica se o campo é virtual 

oStructROTA:AddField( ;                      														// Ord. Tipo Desc. 
AllTrim( 'Quantidade'    )        																, ;      	// [01]  C   Titulo do campo 
AllTrim( 'Quantidade' )     																						, ;      // [02]  C   ToolTip do campo 
"OPQTDEORI" 	       			             															 , ;      // [03]  C   identificador (ID) do Field 
TAMSX3("C2_QUANT")[3]                       		    , ;      // [04]  C   Tipo do campo 
TAMSX3("C2_QUANT")[1]                             , ;      // [05]  N   Tamanho do campo 
TAMSX3("C2_QUANT")[2]                             , ;      // [06]  N   Decimal do campo 
NIL																																															, ;    		// [07]  B   Code-block de validação do campo 
NIL                                               , ;      // [08]  B   Code-block de validação When do campo 
NIL                																															, ;      // [09]  A   Lista de valores permitido do campo 
.F.                                               , ;      // [10]  L   Indica se o campo tem preenchimento obrigatório 
NIL       																																								, ;      // [11]  B   Code-block de inicializacao do campo 
.F.                                               , ;      // [12]  L   Indica se trata de um campo chave 
NIL                                               , ;      // [13]  L   Indica se o campo pode receber valor em uma operação de update. 
.F.                                               )        // [14]  L   Indica se o campo é virtual 



/////////////////////////////////////////// INCLUSÃO DE CAMPOS 
// mv_par01:    Codigo Material PA/PI
oStructROTA:AddField( ;                      														// Ord. Tipo Desc. 
AllTrim( 'AX-Codigo Produto'    )        									, ;      	// [01]  C   Titulo do campo 
AllTrim( 'AX-Codigo Produto-MV_PAR01' )     						, ;      // [02]  C   ToolTip do campo 
"MV_PAR01" 	       			             															, ;      // [03]  C   identificador (ID) do Field 
TAMSX3("B1_COD")[3]                       		      , ;      // [04]  C   Tipo do campo 
TAMSX3("B1_COD")[1]                               , ;      // [05]  N   Tamanho do campo 
TAMSX3("B1_COD")[2]                               , ;      // [06]  N   Decimal do campo 
NIL																																															, ;    		// [07]  B   Code-block de validação do campo 
NIL                                               , ;      // [08]  B   Code-block de validação When do campo 
NIL                																															, ;      // [09]  A   Lista de valores permitido do campo 
.T.                                               , ;      // [10]  L   Indica se o campo tem preenchimento obrigatório 
NIL       																																								, ;      // [11]  B   Code-block de inicializacao do campo 
.F.                                               , ;      // [12]  L   Indica se trata de um campo chave 
NIL                                               , ;      // [13]  L   Indica se o campo pode receber valor em uma operação de update. 
.F.                                               )        // [14]  L   Indica se o campo é virtual 



// MV_PAR02:    Quantidade a ser simulada para producao
oStructROTA:AddField( ;                      														// Ord. Tipo Desc. 
AllTrim( 'AX-Quantidade'    )        													, ;      	// [01]  C   Titulo do campo 
AllTrim( 'AX-Quantidade-MV_PAR02' )    											, ;      // [02]  C   ToolTip do campo 
"MV_PAR02" 	       			             														 , ;      // [03]  C   identificador (ID) do Field 
TAMSX3("C2_QUANT")[3]                       		    , ;      // [04]  C   Tipo do campo 
TAMSX3("C2_QUANT")[1]                             , ;      // [05]  N   Tamanho do campo 
TAMSX3("C2_QUANT")[2]                             , ;      // [06]  N   Decimal do campo 
NIL																																															, ;    		// [07]  B   Code-block de validação do campo 
NIL                                               , ;      // [08]  B   Code-block de validação When do campo 
NIL                																															, ;      // [09]  A   Lista de valores permitido do campo 
.F.                                               , ;      // [10]  L   Indica se o campo tem preenchimento obrigatório 
NIL       																																								, ;      // [11]  B   Code-block de inicializacao do campo 
.F.                                               , ;      // [12]  L   Indica se trata de um campo chave 
NIL                                               , ;      // [13]  L   Indica se o campo pode receber valor em uma operação de update. 
.F.                                               )        // [14]  L   Indica se o campo é virtual 


// MV_PAR03:    Nivel da estrutura que sera exibido
oStructROTA:AddField( ;                      														// Ord. Tipo Desc. 
AllTrim( 'AX-Nivel da estrutura'    )        							, ;      	// [01]  C   Titulo do campo 
AllTrim( 'AX-Nivel da estrutura que sera exibido' ) , ;      // [02]  C   ToolTip do campo 
"MV_PAR03" 		       			             														, ;      // [03]  C   identificador (ID) do Field 
"C"                                        		     , ;      // [04]  C   Tipo do campo 
003																 	                             , ;      // [05]  N   Tamanho do campo 
000																	                              , ;      // [06]  N   Decimal do campo 
NIL																																															, ;    		// [07]  B   Code-block de validação do campo 
NIL                                               , ;      // [08]  B   Code-block de validação When do campo 
NIL                																															, ;      // [09]  A   Lista de valores permitido do campo 
.F.                                               , ;      // [10]  L   Indica se o campo tem preenchimento obrigatório 
NIL       																																								, ;      // [11]  B   Code-block de inicializacao do campo 
.F.                                               , ;      // [12]  L   Indica se trata de um campo chave 
NIL                                               , ;      // [13]  L   Indica se o campo pode receber valor em uma operação de update. 
.F.                                               )        // [14]  L   Indica se o campo é virtual 


// MV_PAR04:    Exibe apenas componentes em falta
oStructROTA:AddField( ;                      														// Ord. Tipo Desc. 
AllTrim( 'AX-Exibe apenas componentes em falta'    )        							, ;      	// [01]  C   Titulo do campo 
AllTrim( 'AX-Exibe apenas componentes em falta' ) , ;      // [02]  C   ToolTip do campo 
"MV_PAR04" 		       			             														, ;      // [03]  C   identificador (ID) do Field 
"C"                                        		     , ;      // [04]  C   Tipo do campo 
001																 	                             , ;      // [05]  N   Tamanho do campo 
000																	                              , ;      // [06]  N   Decimal do campo 
NIL																																															, ;    		// [07]  B   Code-block de validação do campo 
NIL                                               , ;      // [08]  B   Code-block de validação When do campo 
NIL                																															, ;      // [09]  A   Lista de valores permitido do campo 
.F.                                               , ;      // [10]  L   Indica se o campo tem preenchimento obrigatório 
NIL       																																								, ;      // [11]  B   Code-block de inicializacao do campo 
.F.                                               , ;      // [12]  L   Indica se trata de um campo chave 
NIL                                               , ;      // [13]  L   Indica se o campo pode receber valor em uma operação de update. 
.F.                                               )        // [14]  L   Indica se o campo é virtual 


// MV_PAR05:    Almoxarifados a considerar
oStructROTA:AddField( ;                      														// Ord. Tipo Desc. 
AllTrim( 'AX-Almoxarifados a considerar'    )        							, ;      	// [01]  C   Titulo do campo 
AllTrim( 'AX-Almoxarifados a considerar' ) , ;      // [02]  C   ToolTip do campo 
"MV_PAR05" 		       			             														, ;      // [03]  C   identificador (ID) do Field 
"C"                                        		     , ;      // [04]  C   Tipo do campo 
030																 	                             , ;      // [05]  N   Tamanho do campo 
000																	                              , ;      // [06]  N   Decimal do campo 
NIL																																															, ;    		// [07]  B   Code-block de validação do campo 
NIL                                               , ;      // [08]  B   Code-block de validação When do campo 
NIL                																															, ;      // [09]  A   Lista de valores permitido do campo 
.F.                                               , ;      // [10]  L   Indica se o campo tem preenchimento obrigatório 
NIL       																																								, ;      // [11]  B   Code-block de inicializacao do campo 
.F.                                               , ;      // [12]  L   Indica se trata de um campo chave 
NIL                                               , ;      // [13]  L   Indica se o campo pode receber valor em uma operação de update. 
.F.                                               )        // [14]  L   Indica se o campo é virtual 

// MV_PAR06:    Tipo Material 1-importa. 2-nacional  3-Ambos
oStructROTA:AddField( ;                      														// Ord. Tipo Desc. 
AllTrim( 'AX-Tipo Material'    )        							, ;      	// [01]  C   Titulo do campo 
AllTrim( 'AX-Tipo Material' ) , ;      // [02]  C   ToolTip do campo 
"MV_PAR06" 		       			             														, ;      // [03]  C   identificador (ID) do Field 
"C"                                        		     , ;      // [04]  C   Tipo do campo 
030																 	                             , ;      // [05]  N   Tamanho do campo 
000																	                              , ;      // [06]  N   Decimal do campo 
NIL																																															, ;    		// [07]  B   Code-block de validação do campo 
NIL                                               , ;      // [08]  B   Code-block de validação When do campo 
NIL                																															, ;      // [09]  A   Lista de valores permitido do campo 
.F.                                               , ;      // [10]  L   Indica se o campo tem preenchimento obrigatório 
NIL       																																								, ;      // [11]  B   Code-block de inicializacao do campo 
.F.                                               , ;      // [12]  L   Indica se trata de um campo chave 
NIL                                               , ;      // [13]  L   Indica se o campo pode receber valor em uma operação de update. 
.F.                                               )        // [14]  L   Indica se o campo é virtual 





oStructROTA:AddTrigger( ;
"OPNUMERO"    , ;                                 																									// [01] Id do campo de origem
"OPPRODUTO"   , ;                                 																									// [02] Id do campo de destino
{ |oModel| .T. } , ;                               																								// [03] Bloco de codigo de validação da execução do gatilho
{ |oModel| Posicione("SC2",1,xFilial("SC2") + oModel:GetValue("OPNUMERO"), "C2_PRODUTO")}  )   // [04] Bloco de codigo de execução do gatilho


oStructROTA:AddTrigger( ;
"OPNUMERO"    , ;                                 																									// [01] Id do campo de origem
"OPQTDEORI"   , ;                                 																									// [02] Id do campo de destino
{ |oModel| .T. } , ;                               																								// [03] Bloco de codigo de validação da execução do gatilho
{ |oModel| Posicione("SC2",1,xFilial("SC2") + oModel:GetValue("OPNUMERO"), "C2_QUANT")}  )   // [04] Bloco de codigo de execução do gatilho


oStructROTA:AddTrigger( ;
"OPPRODUTO"    , ;                                 																									// [01] Id do campo de origem
"OPPRONOME"   , ;                                 																									// [02] Id do campo de destino
{ |oModel| .T. } , ;                               																								// [03] Bloco de codigo de validação da execução do gatilho
{ |oModel| Left(Posicione("SB1",1,xFilial("SB1") + oModel:GetValue("OPPRODUTO"), "B1_DESC"),40)}  )   // [04] Bloco de codigo de execução do gatilho


//-----------------------------------------
//Monta o modelo do formulario 
//-----------------------------------------
oModel:= MPFormModel():New("NIO8A01M"  ,/*Pre-Validacao*/,/*Pos-Validacao*/                              ,/*Commit*/                             ,/*Cancel*/)

oModel:AddFields("P01A0MF_XX6", Nil/*cOwner*/, oStructROTA ,/*Pre-Validacao*/,/*Pos-Validacao*/,/*Carga*/)
oModel:GetModel("P01A0MF_XX6"):SetDescription("Model-Prima Processo") 
oModel:GetModel("P01A0MF_XX6"):SetPrimaryKey({""})

//---------------------------------
// Valida apos a Ativação do model
//---------------------------------
oModel:SetActivate( { |oModel| Fun105AposAtivacaoModel( oModel ) } )
Return oModel





//-------------------------------------------------------------------
/*{Protheus.doc} ViewDef
Definicao da Visao

@Paulo Melo Prima Projetos
@since 14/10/2018
@version P11
*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView      		:= Nil 
Local oModel     		:= FWLoadModel("NIO8A01") 
Local oStructROTA 	:= FWFormViewStruct():New() 

// forma nova de perguntas
// Parametros do relatorio
// mv_par01:    Codigo Material PA/PI
// mv_par02:    Quantidade a ser simulada para producao
// mv_par03:    Nivel da estrutura que sera exibido
// mv_par04:    Exibe apenas componentes em falta
// mv_par05:    Almoxarifado
// mv_par06:    Tipo Material 1-importa. 2-nacional  3-Ambos

oStructROTA:AddField( ;                    // Ord. Tipo Desc. 
"OPNUMERO"                       		, ;  // [01]  C   Nome do Campo 
'010'                              , ;  // [02]  C   Ordem 
AllTrim( 'Ordem Produção'    )     , ;  // [03]  C   Titulo do campo 
AllTrim( 'Ordem Produção' )       	, ;  // [04]  C   Descrição do campo 
{ 'Ordem Produção' } 														, ;  // [05]  A   Array com Help 
TAMSX3("D4_OP")[3]                 , ;  // [06]  C   Tipo do campo 
PesqPict("SD4","D4_OP")            , ;  // [07]  C   Picture 
NIL                                , ;  // [08]  B   Bloco de Picture Var 
"SC2"                              , ;  // [09]  C   Consulta F3 
.T.                                , ;  // [10]  L   Indica se o campo é evitável 
NIL                                , ;  // [11]  C   Pasta do campo 
NIL                                , ;  // [12]  C   Agrupamento do campo 
NIL                  														, ;  // [13]  A   Lista de valores permitido do campo (Combo)  
NIL                                , ;  // [14]  N   Tamanho Máximo da maior opção do combo 
NIL                                , ;  // [15]  C   Inicializador de Browse 
.F.                                , ;  // [16]  L   Indica se o campo é virtual 
NIL                                )    // [17]  C   Picture Variável 

oStructROTA:AddField( ;                    // Ord. Tipo Desc. 
"OPPRODUTO"                       		, ;  // [01]  C   Nome do Campo 
'020'                              , ;  // [02]  C   Ordem 
AllTrim( 'Produto'    )     							, ;  // [03]  C   Titulo do campo 
AllTrim( 'Produto' )       								, ;  // [04]  C   Descrição do campo 
{ 'Produto' } 																					, ;  // [05]  A   Array com Help 
TAMSX3("B1_COD")[3]                , ;  // [06]  C   Tipo do campo 
PesqPict("SB1","B1_COD")           , ;  // [07]  C   Picture 
NIL                                , ;  // [08]  B   Bloco de Picture Var 
""                              			, ;  // [09]  C   Consulta F3 
.F.                                , ;  // [10]  L   Indica se o campo é evitável 
NIL                                , ;  // [11]  C   Pasta do campo 
NIL                                , ;  // [12]  C   Agrupamento do campo 
NIL                  														, ;  // [13]  A   Lista de valores permitido do campo (Combo)  
NIL                                , ;  // [14]  N   Tamanho Máximo da maior opção do combo 
NIL                                , ;  // [15]  C   Inicializador de Browse 
.F.                                , ;  // [16]  L   Indica se o campo é virtual 
NIL                                )    // [17]  C   Picture Variável 

oStructROTA:AddField( ;                    // Ord. Tipo Desc. 
"OPPRONOME"                       	, ;  // [01]  C   Nome do Campo 
'030'                              , ;  // [02]  C   Ordem 
AllTrim( 'Descrição'    )     					, ;  // [03]  C   Titulo do campo 
AllTrim( 'Descrição' )       						, ;  // [04]  C   Descrição do campo 
{ 'Descrição' } 																			, ;  // [05]  A   Array com Help 
TAMSX3("B1_DESC")[3]               , ;  // [06]  C   Tipo do campo 
PesqPict("SB1","B1_DESC")          , ;  // [07]  C   Picture 
NIL                                , ;  // [08]  B   Bloco de Picture Var 
""                              			, ;  // [09]  C   Consulta F3 
.F.                                , ;  // [10]  L   Indica se o campo é evitável 
NIL                                , ;  // [11]  C   Pasta do campo 
NIL                                , ;  // [12]  C   Agrupamento do campo 
NIL                  														, ;  // [13]  A   Lista de valores permitido do campo (Combo)  
NIL                                , ;  // [14]  N   Tamanho Máximo da maior opção do combo 
NIL                                , ;  // [15]  C   Inicializador de Browse 
.F.                                , ;  // [16]  L   Indica se o campo é virtual 
NIL                                )    // [17]  C   Picture Variável 

oStructROTA:AddField( ;                    // Ord. Tipo Desc. 
"OPQTDEORI"                       	, ;  // [01]  C   Nome do Campo 
'040'                              , ;  // [02]  C   Ordem 
AllTrim( 'Quantidade'    )     					, ;  // [03]  C   Titulo do campo 
AllTrim( 'Quantidade' )       						, ;  // [04]  C   Descrição do campo 
{ 'Quantidade' } 																			, ;  // [05]  A   Array com Help 
TAMSX3("C2_QUANT")[3]               , ;  // [06]  C   Tipo do campo 
PesqPict("SC2","C2_QUANT")          , ;  // [07]  C   Picture 
NIL                                , ;  // [08]  B   Bloco de Picture Var 
""                              			, ;  // [09]  C   Consulta F3 
.F.                                , ;  // [10]  L   Indica se o campo é evitável 
NIL                                , ;  // [11]  C   Pasta do campo 
NIL                                , ;  // [12]  C   Agrupamento do campo 
NIL                  														, ;  // [13]  A   Lista de valores permitido do campo (Combo)  
NIL                                , ;  // [14]  N   Tamanho Máximo da maior opção do combo 
NIL                                , ;  // [15]  C   Inicializador de Browse 
.F.                                , ;  // [16]  L   Indica se o campo é virtual 
NIL                                )    // [17]  C   Picture Variável 



///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// MV_PAR01:    Codigo Material PA/PI
oStructROTA:AddField( ;                    // Ord. Tipo Desc. 
"MV_PAR01"                       		, ;  // [01]  C   Nome do Campo 
'120'                              , ;  // [02]  C   Ordem 
AllTrim( 'AX-Codigo Produto'    )     , ;  // [03]  C   Titulo do campo 
AllTrim( 'AX-Codigo Produto' )       	, ;  // [04]  C   Descrição do campo 
{ 'AX-Codigo Produto-MV_PAR01' } 														, ;  // [05]  A   Array com Help 
TAMSX3("B1_COD")[3]                 , ;  // [06]  C   Tipo do campo 
PesqPict("SB1","B1_COD")            , ;  // [07]  C   Picture 
NIL                                , ;  // [08]  B   Bloco de Picture Var 
"SB1"                              , ;  // [09]  C   Consulta F3 
.T.                                , ;  // [10]  L   Indica se o campo é evitável 
NIL                                , ;  // [11]  C   Pasta do campo 
NIL                                , ;  // [12]  C   Agrupamento do campo 
NIL                  														, ;  // [13]  A   Lista de valores permitido do campo (Combo)  
NIL                                , ;  // [14]  N   Tamanho Máximo da maior opção do combo 
NIL                                , ;  // [15]  C   Inicializador de Browse 
.F.                                , ;  // [16]  L   Indica se o campo é virtual 
NIL                                )    // [17]  C   Picture Variável 



// MV_PAR02:    Quantidade a ser simulada para producao
oStructROTA:AddField( ;                    // Ord. Tipo Desc. 
"MV_PAR02"                       	, ;  // [01]  C   Nome do Campo 
'130'                              , ;  // [02]  C   Ordem 
AllTrim( 'AX-Quantidade'    )     					, ;  // [03]  C   Titulo do campo 
AllTrim( 'AX-Quantidade-MV_PAR02' )       						, ;  // [04]  C   Descrição do campo 
{ 'AX-Quantidade-MV_PAR02' } 																			, ;  // [05]  A   Array com Help 
TAMSX3("C2_QUANT")[3]               , ;  // [06]  C   Tipo do campo 
PesqPict("SC2","C2_QUANT")          , ;  // [07]  C   Picture 
NIL                                , ;  // [08]  B   Bloco de Picture Var 
""                              			, ;  // [09]  C   Consulta F3 
.T.                                , ;  // [10]  L   Indica se o campo é evitável 
NIL                                , ;  // [11]  C   Pasta do campo 
NIL                                , ;  // [12]  C   Agrupamento do campo 
NIL                  														, ;  // [13]  A   Lista de valores permitido do campo (Combo)  
NIL                                , ;  // [14]  N   Tamanho Máximo da maior opção do combo 
NIL                                , ;  // [15]  C   Inicializador de Browse 
.F.                                , ;  // [16]  L   Indica se o campo é virtual 
NIL                                )    // [17]  C   Picture Variável 





// MV_PAR03:    Nivel da estrutura que sera exibido
oStructROTA:AddField( ;                    // Ord. Tipo Desc. 
"MV_PAR03"                       	, ;  // [01]  C   Nome do Campo 
'140'                              , ;  // [02]  C   Ordem 
AllTrim( 'AX-Nivel da estrutura'    )     					, ;  // [03]  C   Titulo do campo 
AllTrim( 'AX-Nivel da estrutura que sera exibido' )       						, ;  // [04]  C   Descrição do campo 
{ 'AX-Nivel da estrutura que sera exibido' } 																			, ;  // [05]  A   Array com Help 
TAMSX3("G1_NIV")[3]               , ;  // [06]  C   Tipo do campo 
PesqPict("SG1","G1_NIV")          , ;  // [07]  C   Picture 
NIL                                , ;  // [08]  B   Bloco de Picture Var 
""                              			, ;  // [09]  C   Consulta F3 
.T.                                , ;  // [10]  L   Indica se o campo é evitável 
NIL                                , ;  // [11]  C   Pasta do campo 
NIL                                , ;  // [12]  C   Agrupamento do campo 
NIL                  														, ;  // [13]  A   Lista de valores permitido do campo (Combo)  
NIL                                , ;  // [14]  N   Tamanho Máximo da maior opção do combo 
NIL                                , ;  // [15]  C   Inicializador de Browse 
.F.                                , ;  // [16]  L   Indica se o campo é virtual 
NIL                                )    // [17]  C   Picture Variável 





























//-----------------------------------------
//Monta o modelo da interface do formulario
//-----------------------------------------
oView := FWFormView():New()
oView:SetModel(oModel)
oView:EnableControlBar(.T.)
oView:AddField( "P01A0MF_XX6" , oStructROTA,"P01A0MF_XX6" )
oView:CreateHorizontalBox( "HEADER" , 100 )
oView:SetOwnerView( "P01A0MF_XX6" , "HEADER" )

Return oView


//--------------------------------------------------------------------------------------//
/*/{Protheus.doc} MenuDef()
Gereciamento de Interface Principal de Rotas / Processo
          
@Paulo Melo Prima Projetos
@since 14/11/2015
@version P11
/*/
//--------------------------------------------------------------------------------------//
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina Title 'Visualizar' 			Action 'VIEWDEF.P01A01A' 				OPERATION 2 ACCESS 0
ADD OPTION aRotina Title 'Incluir' 					Action 'VIEWDEF.P01A01A' 				OPERATION 3 ACCESS 0
ADD OPTION aRotina Title 'Alterar' 					Action 'VIEWDEF.P01A01A' 				OPERATION 4 ACCESS 0
ADD OPTION aRotina Title 'Excluir' 					Action 'VIEWDEF.P01A01A' 				OPERATION 5 ACCESS 0
ADD OPTION aRotina Title 'Imprimir' 				Action 'VIEWDEF.P01A01A' 				OPERATION 8 ACCESS 0
ADD OPTION aRotina Title 'Copiar' 					Action 'VIEWDEF.P01A01A' 				OPERATION 9 ACCESS 0
Return aRotina         


	
//--------------------------------------------------------------------------------------//
/*/{Protheus.doc} NIO8A01_Invoice_Capa
PONTO DE ENTRADA DO MODEL
          
@Paulo Melo
@since 14/10/2015
@version P10 R4
/*/
//--------------------------------------------------------------------------------------//
User Function NIO8A01M()

Local aParam 							:= PARAMIXB
Local xRet 									:= .T.
Local oObj 									:= ''
Local cIdPonto 					:= ''
Local cIdModel 					:= ''
Local lIsGrid 						:= .F.
Local nLinha 							:= 0
Local nQtdLinhas 			:= 0
Local cMsg 									:= ''
Local nOperation 			:= 0 
Local cArea									:= GetArea()
Local aSaveLines  		:= FWSaveRows()
Local cQUERY 							:= ""

If aParam = NIL
			Return xRet
Endif

oObj 				:= aParam[1]
cIdPonto := aParam[2]
cIdModel := aParam[3]
lIsGrid 	:= ( Len( aParam ) > 3 )

nOperation := oObj:GetOperation()

Do Case
Case cIdPonto	= "MODELVLDACTIVE"
					// Chamada na Validação da ativaÃ§Ã£o do Model
					xRet 				:= FUN010MODELVLDACTIVE(PARAMIXB)
Case cIdPonto	= "MODELCOMMITNTTS"
					FwMsgRun( ,{|| Fun120CriaTemporarios() }, , "Processa Estrutura BaseFile " + substr(cUsuario,7,15) )


/* Em 28/01/2019 Para atender Nitere este bloco foi cancelado

				cCodProduto := TMPP01ROTA->OPPRODUTO
				nPaiQtd					:= TMPP01ROTA->OPQTDEORI 
*/				

					cCodProduto := TMPP01ROTA->MV_PAR01
					nPaiQtd					:= TMPP01ROTA->MV_PAR02 


					////// Em 28/01/2019 Para atender Nitere. Carrega a rotina Padrão que esta no fonte XESTR03.PRW -->  Monta_Base()




					FwMsgRun( ,{|| Fun327PreparaStru() }, , "01-Avaliando Componentes Necessidade " + substr(cUsuario,7,15) )	

					// Distribui componentes material da estrutura encontrado no empenho 
					FwMsgRun( ,{|| Fun526Compara() }, , 	"Conecta Estrutura Fase 01 " + substr(cUsuario,7,15) )

					// Busca registros deletados
					FwMsgRun( ,{|| Fun528RegDelBusca() }, , 	"Busca registros Excluidos Fase 02 " + substr(cUsuario,7,15) )

					// Inclui Marca de Não Geou Empenho
					FwMsgRun( ,{|| Fun550MarcaNaoGerouEmpenho() }, , 	"Inclui Marce de Não Geou Empenho Fase 03 " + substr(cUsuario,7,15) )

					// Inicia processo para tratamento de alternativo na estrutura
					FwMsgRun( ,{|| Fun570TrataAlternativo() }, , 	"Tratamento alternativo estrutura Fase 04 " + substr(cUsuario,7,15) )

					// Verifica se material ainda não alocado é fantasma definido na estrutura
					FwMsgRun( ,{|| Fun575TrataMatfantasma() }, , 	"Tratamento Material Fantasma estrutura Fase 05 " + substr(cUsuario,7,15) )


					// carrega informações de Solicitação e Pedido de Compra
					FwMsgRun( ,{|| Fun587ExibeResultado() }, , 	"Resultado Avalia " + substr(cUsuario,7,15) )

					dbSelectArea("cAliasSG1")
					cAliasSG1->(DbCloseArea())

EndCase

RestArea( cArea )
FWRestRows(aSaveLines)
Return(xRet)



			
//--------------------------------------------------------------------------------------//
/*/{Protheus.doc} FUN010MODELVLDACTIVE 

@Par	PARAMIXB
@Paulo Melo
@since 14/10/2015
@version P10 R4
/*/
//--------------------------------------------------------------------------------------//
Static Function FUN010MODELVLDACTIVE(PARAMIXB)

Local aParam 							:= PARAMIXB
Local xRet 									:= .T.
Local oObj 									:= ''
Local cIdPonto 					:= ''
Local cIdModel 					:= ''
Local lIsGrid 						:= .F.
Local nLinha 							:= 0
Local nQtdLinhas 			:= 0
Local cMsg 									:= ''
Local nOperation 			:= 0 
Local cArea									:= GetArea()
Local aSaveLines  		:= FWSaveRows()
Local cQUERY 							:= ""
Local aRetorno      := {}   

oObj 				:= aParam[1]
cIdPonto := aParam[2]
cIdModel := aParam[3]
lIsGrid 	:= ( Len( aParam ) > 3 )

// Verifica operaÃ§Ã£o em uso do Model
nOperation := oObj:GetOperation()

RestArea( cArea )
FWRestRows(aSaveLines)
Return(xRet)




//-------------------------------------------------------------------
/*{Protheus.doc} Fun105AposAtivacaoModel
Atua antes de apresentar a VIEW

@author    Prima projetos para Nitere
@version   1.1
@since     13/10/2016
*/
//-------------------------------------------------------------------

Static Function Fun105AposAtivacaoModel(oModel)

Local oModelXX7			:=	oModel:GetModel('P01A0MF_XX6') 
Local aArea		     := GetArea()
Local lRet		      := .T.
Local nLinModel    := 0
Local aSaveLines 		:= FWSaveRows()


FWRestRows( aSaveLines )
Return lRet





/** ------------------------------------------------------------------------------------------
{Protheus.doc} WorkProcess NIO8A01A
Tratamento/Validação do campo PA01COD
Verifica a existencia do codigo no cadastro de material 

@param: Nil
@author    Prima projetos para Nitere
@version   1.1
@since     13/10/2016

------------------------------------------------------------------------------------------ **/
Static Function NIO8A01A( oModel , cValorCampo )
Local aArea     			:= GetArea()
Local lRet         := .T.
Local aSaveLines  	:= FWSaveRows()
Local	oModel					 :=	FWModelActive()	

// Valida a existencia do codigo de material Informado
dbSelectArea("SB1")
dbSetOrder(1)
dbGotop()
If !dbSeek(xFilial("SB1") + cValorCampo )
   MsgInfo("Codigo do material não foi encontrado no cadastro = " + cValorCampo ,"Prima Suporte"   ,"STOP")
			RestArea( aArea )
  	FWRestRows(aSaveLines)
			Return(.F.)
	Endif		

RestArea( aArea )
FWRestRows(aSaveLines)
Return(.T.)







/** ------------------------------------------------------------------------------------------
{Protheus.doc} WorkProcess NIO8A01B
Tratamento/Validação do campo PA01QTD
Verifica a existencia do codigo no cadastro de material
Verifica se material tem saldo disponivel para transferencia 

@param: Nil
@author    Prima projetos para Nitere
@version   1.1
@since     13/10/2016
bValid. Deve retornar Nil ou Bloco de Codigo	formatado
------------------------------------------------------------------------------------------ **/
Static Function NIO8A01B( oModel , cValorCampo )
Local aArea     			:= GetArea()
Local lRet         := .T.
Local aSaveLines  	:= FWSaveRows()
Local	oModel					 :=	FWModelActive()	

// Caso naõ tenha digitado quantidade/saldo zerado
If cValorCampo = 0
   RestArea( aArea )
   FWRestRows(aSaveLines)
			Return(.T.) 		 
Endif
If cValorCampo < 0
   MsgInfo("Quantidade Informada Invalida"   ,"Prima Suporte"  ,"STOP")
   RestArea( aArea )
   FWRestRows(aSaveLines)
			Return(.T.) 		 
Endif
// Verifica se digitou codigo do material
If Empty(oModel:GetValue("P01A0MF_XX6","PA01COD"))
   MsgInfo("Informe Codigo do Material"   ,"Prima Suporte"  ,"STOP")
   RestArea( aArea )
   FWRestRows(aSaveLines)
   Return(.F.)
Endif		

RestArea( aArea )
FWRestRows(aSaveLines)
Return(.T.) 		 


/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun327PreparaStru() - Prepara carga da estrutura

@param: Nil
@author: Prima - Paulo Melo
@since: 10/10/2016
@version:  1.1
@Uso: NIO8A01
------------------------------------------------------------------------------------------ **/

Static FUNCTION Fun327PreparaStru()

Local nTOTALGERAL		:= 0
Local nTOTALNIVEL		:= 0
Local cTOTALNIVEL		:= 0
Local nSEQUENC					:= 0
Local nSaldoStru			:= 0
local I 											:= 0
PRIVATE nEstru 				:=	0 

_StatusErro		:= Space(4)
_StatusMens		:= Space(40)
aTMPESTR    	:={}
nQtd									:= nPaiQtd
aESTR 							:={}

PROCREGUA( ((1000 )))

dbSelectArea('SG1')
dbGotop()
dbSetOrder(1)
MsSeek(xFilial('SG1')+cCodProduto )

dbSelectArea('SB1')
dbGotop()
dbSetOrder(1)
MsSeek(xFilial('SB1')+cCodProduto )

Fun330AvaliaStru()

_StatusErro		:= Space(4)
_StatusMens		:= Space(40)

dbSelectArea('SB1')
dbGotop()
dbSetOrder(1)
MsSeek(xFilial('SB1')+cCodProduto )
FOR I := 1 TO LEN(aTMPESTR) 
    IncProc()
    AADD(aCols,{IIF(aTMPESTR[I][7] = 0 .AND. EMPTY(,aTMPESTR[I][1]) ,"1", " " )  ,aTMPESTR[I][1],; 
    aTMPESTR[I][2] ,; //  Componente
    aTMPESTR[I][3] ,;
    aTMPESTR[I][4] ,;
    aTMPESTR[I][5] ,;
    aTMPESTR[I][6] ,;
    aTMPESTR[I][7]  ,; //   Qtd. Estrutura
    aTMPESTR[I][8]  ,; //   Codigo Produto PAI
	   POSICIONE('SB1',1,XFILIAL('SB1')+aTMPESTR[I][2],'B1_UCOM') ,; //   Data Ultima Compra
	   POSICIONE('SB1',1,XFILIAL('SB1')+aTMPESTR[I][2],'B1_UPRC') ,; //   Ultimo preço Compra
	   POSICIONE('SB2',1,XFILIAL('SB2')+aTMPESTR[I][2]+  POSICIONE('SB1',1,XFILIAL('SB1')+aTMPESTR[I][3],'B1_LOCPAD')        ,'B2_CM1') ,; 
				.F.})      

				// Atualiza tabela de materiais necessarios	
				dbSelectArea("cAliasSG1")
    Reclock("cAliasSG1",.T.)
    cAliasSG1->G1_FILIAL      :=   xFilial("SG1")
    cAliasSG1->SEQUENC								:= 		aTMPESTR[I][1]	// cSeq
    cAliasSG1->G1_COD			      :=   aTMPESTR[I][8]			// Codigo Pai do Componente
				cAliasSG1->G1_CODDESC     :=   Left(Posicione("SB1",1,xFilial("SB1") + cAliasSG1->G1_COD, "B1_DESC"),40)   // Descrição Produto PAI
    cAliasSG1->G1_COMP		      :=   aTMPESTR[I][2]
    cAliasSG1->G1_DESC		      :=   aTMPESTR[I][3]
				cAliasSG1->B1_TIPO			     :=   aTMPESTR[I][4] 
    cAliasSG1->B1_GRUPO	      :=   aTMPESTR[I][5]
				cAliasSG1->B1_UM				      :=   aTMPESTR[I][6]
    cAliasSG1->G1_QUANT	      :=   aTMPESTR[I][7]
    cAliasSG1->G1_TRT			      :=   aTMPESTR[I][9]
    // cAliasSG1->G1_GROPC	      :=   cG1_GROPC
    // cAliasSG1->G1_OPC			      :=   cG1_OPC
    MsUnlock()												               
    dbSelectArea("cAliasSG1")
Next I


// Inclui contadores Total Geral
nTOTALGERAL	:= 0
dbSelectArea("cAliasSG1")
dbGotop()
While !eof()
						Reclock("cAliasSG1",.F.)
						cAliasSG1->TOTALGERAL      :=   StrZero(Val(cAliasSG1->TOTALGERAL) + nTOTALGERAL + 1,4)
						nTOTALGERAL	:= nTOTALGERAL	+ 1
						MsUnlock()	
						dbSkip()
Enddo

// Inclui contadores Total Nivel						
dbSelectArea("cAliasSG1")
dbGotop()

nTOTALNIVEL	:= 0
nSEQUENC 			:= Val(cAliasSG1->SEQUENC)
While !eof()
						Reclock("cAliasSG1",.F.)
						If Val(cAliasSG1->SEQUENC) = nSEQUENC
									cAliasSG1->TOTALNIVEL      :=   StrZero(Val(cAliasSG1->TOTALNIVEL) + nTOTALNIVEL	+ 1,4)
									nTOTALNIVEL																:= nTOTALNIVEL + 1
						Else
									// Mudou a sequencia, então reinicializa
									nTOTALNIVEL	:= 0
									nSEQUENC 			:= Val(cAliasSG1->SEQUENC)
									cAliasSG1->TOTALNIVEL      :=   StrZero(Val(cAliasSG1->TOTALNIVEL) + nTOTALNIVEL	+ 1,4)
									nTOTALNIVEL																:= nTOTALNIVEL + 1
						Endif
						MsUnlock()	
						dbSkip()
Enddo
dbSelectArea("cAliasSG1")
dbGotop()									
Return()










/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun330AvaliaStru() - Prepara carga da estrutura

@param: Nil
@author: Prima - Paulo Melo
@since: 10/10/2016
@version:  1.1
@Uso: NIO8A01
------------------------------------------------------------------------------------------ **/


Static Function Fun330AvaliaStru()

LOCAL Tamanho  		:= "G"
LOCAL titulo   		:= ""
LOCAL cDesc1   		:= ""
LOCAL cDesc2   		:= ""
LOCAL cDesc3   		:= ""
LOCAL cString  		:= "SG1"
LOCAL wnrel	   		:= "MATR225"
PRIVATE lNegEstr	:=GETMV("MV_NEGESTR")
PRIVATE nLastKey	:= 0 ,cPerg := "MTR225"

//	Variaveis utilizadas para parametros
mv_par01	:= cCodProduto  // Produto de
mv_par02	:= cCodProduto 	// Produto ate
mv_par03	:= "  "   						// Tipo de
mv_par04	:= "ZZ"   						// Tipo ate
mv_par05	:= "    "   				// Grupo de
mv_par06	:= "ZZZZ"   				// Grupo ate
mv_par07	:= 2   									// Salta Pagina: Sim/Nao
mv_par08	:= ""   								// Qual Rev da Estrut
mv_par09	:= "999"   					// Imprime Ate Nivel ?
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Fun334Explode001Stru()
Return NIL





/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun334Explode001Stru() - Prepara carga da estrutura

@param: Nil
@author: Prima - Paulo Melo
@since: 10/10/2016
@version:  1.1
@Uso: NIO8A01
------------------------------------------------------------------------------------------ **/
Static Function Fun334Explode001Stru()

LOCAL cRodaTxt  := ""
LOCAL nCntImpr  := 0
LOCAL nTipo     := 0
LOCAL cProduto  := ""
LOCAL nNivel    := 0
LOCAL cPictQuant:=""
LOCAL cPictPerda:=""
LOCAL nX        := 0
LOCAL nPosCnt			:= 0
LOCAL nPosOld			:= 0
LOCAL i 								:= 0

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("G1_QUANT")
If X3_TAMANHO >= 14
			For nX := 1 To 14
							If (nX == X3_TAMANHO - X3_DECIMAL) .And. X3_DECIMAL > 0
										cPictQuant := cPictQuant+"."
							Else
										cPictQuant := cPictQuant+"9"
							EndIf
			Next nX
Else
			For nX := 1 To 14
							If (nX == (X3_DECIMAL + 1)) .And. X3_DECIMAL > 0
										cPictQuant := "."+cPictQuant
							Else
										cPictQuant := "9"+cPictQuant
							EndIf
				Next nX
EndIf
dbSeek("G1_PERDA")
If X3_TAMANHO >= 6
			For nX := 1 To 6
							If (nX == X3_TAMANHO - X3_DECIMAL) .And. X3_DECIMAL > 0
										cPictPerda := cPictPerda+"."
							Else
										cPictPerda := cPictPerda+"9"
							EndIf
			Next nX
Else
			For nX := 1 To 6
							If (nX == (X3_DECIMAL + 1)) .And. X3_DECIMAL > 0
										cPictPerda := "."+cPictPerda
							Else
										cPictPerda := "9"+cPictPerda
							EndIf
			Next nX
EndIf

dbSetOrder(1)
dbSelectArea("SG1")
Set SoftSeek On
dbSeek(xFilial("SG1")+mv_par01)
Set SoftSeek Off
While !Eof() .And. G1_FILIAL+G1_COD <= xFilial("SG1")+mv_par02
						cProduto := G1_COD
						nNivel   := 2
						dbSelectArea("SB1")
						dbSeek(xFilial("SB1")+cProduto)
						If EOF() .Or. B1_TIPO < mv_par03 .Or. B1_TIPO > mv_par04 .Or.;
									B1_GRUPO < mv_par05 .Or. B1_GRUPO > mv_par06
									dbSelectArea("SG1")
									While !EOF() .And. xFilial("SG1")+cProduto == G1_FILIAL+G1_COD
															dbSkip()
									EndDo
						Else
									nPosOld:=nPosCnt
									nPosCnt+=Fun336Explode002Stru(cProduto			,nPaiQtd  ,nNivel,   cPictQuant   ,cPictPerda ,RetFldProd(SB1->B1_COD,"B1_OPC")    ,IF(RetFldProd(SB1->B1_COD,"B1_QB")==0,1  ,RetFldProd(SB1->B1_COD,"B1_QB")),If(Empty(mv_par08),SB1->B1_REVATU,mv_par08))
									For i:=nPosOld to nPosCnt
									Next I
						EndIf
						dbSelectArea("SG1")
EndDo

dbSelectArea("SG1")
Set Filter To
dbSetOrder(1)
Return()




/*/{Protheus.doc} ³Fun336Explode002Stru()
Realiza explosão da estrutura

@param:1 = Produto a ser explodido
@param:1 = Quantidade do pai a ser explodida
@param:2 = Nivel a ser impresso
@param:2 = Picture da quantidade
@param:3 = Picture da perda 
@param:4 = Opcionais do produto 
@param:3 = Quantidade do Produto Nivel Anterior
@Paulo Melo Prima Projetos
@since 14/10/2018
@version P11
/*/
Static Function Fun336Explode002Stru(cProduto,nQuantPai,nNivel,cPictQuant,cPictPerda,cOpcionais,nQtdBase,cRevisao)

LOCAL nReg,nQuantItem,nCntItens := 0
LOCAL nPrintNivel
LOCAL nX        := 0
LOCAL aObserv   := {}
LOCAL aAreaSB1		:={}
LOCAL cAteNiv   := If(mv_par09=Space(3),"999",mv_par09)

dbSelectArea("SG1")
While !Eof() .And. G1_FILIAL+G1_COD == xFilial("SG1")+cProduto
						nReg       := Recno()
						nQuantItem := ExplEstr(nQuantPai,,cOpcionais,cRevisao)
						dbSelectArea("SG1")
						If nNivel <= Val(cAteNiv) // Verifica ate qual Nivel devera ser impresso
									If (lNegEstr .Or. (!lNegEstr .And. QtdComp(nQuantItem,.T.) > QtdComp(0) )) .And. (QtdComp(nQuantItem,.T.) # QtdComp(0,.T.))
												SB1->(dbSeek(xFilial("SB1")+SG1->G1_COMP))
												// 														01																		02												03													04													05															06											07												08													09			
   									AADD(aTMPESTR,{  StrZero(nNivel,3),  SG1->G1_COMP, SB1->B1_DESC,  SB1->B1_TIPO , SB1->B1_GRUPO ,  SB1->B1_UM , nQuantItem  , SG1->G1_COD  , SG1->G1_TRT})      
												// Avalia ocorrencia de SubEstrutura	
												dbSelectArea("SG1")
												dbSeek(xFilial("SG1")+G1_COMP)
												If Found()
															Fun336Explode002Stru(G1_COD,nQuantItem,nNivel+1,cPictQuant,cPictPerda,cOpcionais,IF(RetFldProd(SB1->B1_COD,"B1_QB")==0,1,RetFldProd(SB1->B1_COD,"B1_QB")),If(!Empty(SB1->B1_REVATU),SB1->B1_REVATU,mv_par08))
												EndIf
												dbGoto(nReg)
									EndIf
						EndIf
						dbSkip()
						nCntItens++
EndDo
nCntItens--
Return nCntItens











//------------------------------------------------------------------------------------------
/* {Protheus.doc} MenuDef

@author    Prima projetos para Nitere
@version   1.1
@since     13/10/2016
*/
//------------------------------------------------------------------------------------------

Static Function BMenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE ""	 ACTION 'PesqBrw'									OPERATION 1 ACCESS 0	//'Pesquisar'
Return aRotina





//-------------------------------------------------------------------
/*/{Protheus.doc} Fun110CriaTMPP01ROTA
WorkProcess - Cria tabela temporaria para uso da interface principal
          
@param: Nil
@author    Prima projetos para Nitere
@version   1.1
@since     13/10/2016
@Uso: Fun110CriaTMPP01ROTA
/*/
//-------------------------------------------------------------------

Static Function Fun110CriaTMPP01ROTA()

Local aCampos 												:= {}
Local cAlias  												:= ""
Local cAliasArq 										:= GetNextAlias()
Local aRetorno												:= {}
Local aPRIMA12ROT  							:= {}
Local cPRIMA12ROT 								:= "PRIMA12ROT" + cEmpAnt		// "PRIMA12ROT_Rota" -  Rotas e Regras de Movimentos de Materiais
Public aTMPP01ROTA								:= {}
Public cTMPP01ROTA							 := "TMPP01ROTA"

// forma nova de perguntas
// Parametros do relatorio
// mv_par01:    Codigo Material PA/PI
// mv_par02:    Quantidade a ser simulada para producao
// mv_par03:    Nivel da estrutura que sera exibido
// mv_par04:    Exibe apenas componentes em falta
// mv_par05:    Almoxarifado
// mv_par06:    Tipo Material 1-importa. 2-nacional  3-Ambos

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Sera utilizado para incluir tratamento para campos de apoio a interface ou relatorio. Seu conteudo Ã© temporario em funÃ§Ã£o					//
aAmb010OnLineDicionarioApoio			            := {}
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																	
// 											           												01-[M03]-cIdField			,02[M04]-cTipo	                      ,03[M05]N-nTamanho	                   ,04[M06]N-nDecimal	
AADD(aAmb010OnLineDicionarioApoio,  {"A1B0VERSAO" 	 					,"C"																																	,012																																		,000		})	
AADD(aAmb010OnLineDicionarioApoio,  {"A1B0EMPRES" 	 					,"C"																																	,002																																		,000		})	
AADD(aAmb010OnLineDicionarioApoio,  {"A1B0FILIAL" 	 					,"C"																																	,002																																		,000		})	
AADD(aAmb010OnLineDicionarioApoio,  {"OPNUMERO" 	 							,  TAMSX3("D4_OP")[3]																,  TAMSX3("D4_OP")[1] 																,  TAMSX3("D4_OP")[2] 		})	
AADD(aAmb010OnLineDicionarioApoio,  {"OPPRODUTO"  							,  TAMSX3("B1_COD")[3]															,  TAMSX3("B1_COD")[1]																,  TAMSX3("B1_COD")[2]		})	
AADD(aAmb010OnLineDicionarioApoio,  {"OPPRONOME"  							,		TAMSX3("B1_DESC")[3]														, 	TAMSX3("B1_DESC")[1] 														,		TAMSX3("B1_DESC")[2]		})	
AADD(aAmb010OnLineDicionarioApoio,  {"OPQTDEORI"  							,  TAMSX3("C2_QUANT")[3] 												,  TAMSX3("C2_QUANT")[1]														,  TAMSX3("C2_QUANT")[2]		})	

AADD(aAmb010OnLineDicionarioApoio,  {"MV_PAR01"  							,  TAMSX3("B1_COD")[3]																,  TAMSX3("B1_COD")[1]																,  TAMSX3("B1_COD")[2]		})	
AADD(aAmb010OnLineDicionarioApoio,  {"MV_PAR02"  							,  TAMSX3("G1_QUANT")[3]														,  TAMSX3("G1_QUANT")[1]														,  TAMSX3("G1_QUANT")[2]		})	
AADD(aAmb010OnLineDicionarioApoio,  {"MV_PAR03"  							,  "C"																																,003                      												,  000		})	
AADD(aAmb010OnLineDicionarioApoio,  {"MV_PAR04"  							,  "N"																																,003                      												,  000		})	
AADD(aAmb010OnLineDicionarioApoio,  {"MV_PAR05"  							,  TAMSX3("B2_LOCAL")[3]														,  TAMSX3("B2_LOCAL")[1]														,  TAMSX3("B2_LOCAL")[2]		})	
AADD(aAmb010OnLineDicionarioApoio,  {"MV_PAR06"  							,  TAMSX3("B1_ORIGEM")[3]													,  TAMSX3("B1_ORIGEM")[1]													,  TAMSX3("B1_ORIGEM")[2]		})	






cNomeArq:=CriaTrab(Nil,.F.)

// Cria Campos extras
For Lk1Next := 1 To Len(aAmb010OnLineDicionarioApoio)
				//             01-Nome do Campo                										,02-Tipo Campo                    									,03-Tamanho campo         				    									,04-Decimais Campo
				AADD(aTMPP01ROTA, {aAmb010OnLineDicionarioApoio[Lk1Next][01] ,aAmb010OnLineDicionarioApoio[Lk1Next][02] ,aAmb010OnLineDicionarioApoio[Lk1Next][03]	,aAmb010OnLineDicionarioApoio[Lk1Next][04] })	
Next Lk1Next

// Cria tabela temporaria
TMPP01ROTA    := CriaTrab( aTMPP01ROTA, .T. )
dbUseArea(.T.,,TMPP01ROTA,"TMPP01ROTA",.T.,.F.)
dbSelectArea("TMPP01ROTA")
cKey   := "A1B0VERSAO+A1B0EMPRES+A1B0FILIAL"	 // Original cKey   := "A1B0EMPRES+A1B0FILIAL+A1B0PROCOD"	
cCond  := ""
cIndex := CriaTrab(NIL,.F.)
IndRegua( "TMPP01ROTA" ,cIndex ,cKey ,,cCond ,"Indexando Arq.Temporario")

// Atualiza arquivo temporario com informações da rota posicionada
dbSelectArea("TMPP01ROTA")
dbGotop()
RecLock( "TMPP01ROTA", .T. ) 			 
TMPP01ROTA->A1B0VERSAO			:= "F5_1050"	//	PRIMA12ROT_Rota->A1B0VERSAO
TMPP01ROTA->( msUnlock() )
dbSelectArea("TMPP01ROTA")
dbGotop()

Return Nil











//-------------------------------------------------------------------
/*/{Protheus.doc} 
WorkProcess - Cria tabela temporaria para uso da interface principal
          
@param: Nil
@author    Prima projetos para Nitere
@version   1.1
@since     13/10/2016
@Uso: 
/*/
//-------------------------------------------------------------------

Static Function Fun120CriaTemporarios()

Local aCampos := {}
Local cAlias  := ""
Local cAliasArq 					:= GetNextAlias()	    // Gera alias para a tabela temporÃ¡ria
Local aRetorno	:= {}

////////////////////////////////////////////////////////////
// Gera estrutura temporario para SG1																					//
////////////////////////////////////////////////////////////
aCampos 			:= {}		// SG1->( dbStruct() )
cAlias  			:= ""
Lk1Next 		:= 0
cAliasArq 	:= GetNextAlias()	    // Gera alias para a tabela temporaria

AADD(aSG1CamposApoio,  {"TOTALGERAL"  	,"C"																					,004																					,0				})	
AADD(aSG1CamposApoio,  {"TOTALNIVEL"  	,"C"																					,004																					,0				})	
AADD(aSG1CamposApoio,  {"SEQUENC"  				,"C"																					,008																					,0				})	
AADD(aSG1CamposApoio,  {"G1_FILIAL" 			,TAMSX3("G1_FILIAL")[3]		,TAMSX3("G1_FILIAL")[1]		,TAMSX3("G1_FILIAL")[2]				})	
AADD(aSG1CamposApoio,  {"STATUS" 						,"C"																					,001																					,000				})	
AADD(aSG1CamposApoio,  {"G1_COD" 	 				,TAMSX3("G1_COD")[3]					,TAMSX3("G1_COD")[1]					,TAMSX3("G1_COD")[2] 								})	
AADD(aSG1CamposApoio,  {"G1_CODDESC" 	 ,TAMSX3("G1_DESC")[3]				,TAMSX3("G1_DESC")[1]				,TAMSX3("G1_DESC")[2] 							})	
AADD(aSG1CamposApoio,  {"G1_COMP" 	 			,TAMSX3("G1_COMP")[3]				,TAMSX3("G1_COMP")[1]				,TAMSX3("G1_COMP")[2] 							})	
AADD(aSG1CamposApoio,  {"G1_COMPALT" 	 ,TAMSX3("G1_COMP")[3]				,TAMSX3("G1_COMP")[1]				,TAMSX3("G1_COMP")[2] 							})		// Ira informar se utilizou componente alternativo
AADD(aSG1CamposApoio,  {"G1_DESC" 	 			,TAMSX3("G1_DESC")[3]				,TAMSX3("G1_DESC")[1]				,TAMSX3("G1_DESC")[2] 							})	
AADD(aSG1CamposApoio,  {"G1_TRT" 	 				,TAMSX3("G1_TRT")[3]					,TAMSX3("G1_TRT")[1]					,TAMSX3("G1_TRT")[2] 								})	
AADD(aSG1CamposApoio,  {"G1_QUANT" 				,TAMSX3("G1_QUANT")[3]			,TAMSX3("G1_QUANT")[1]			,TAMSX3("G1_QUANT")[2] 						})	
AADD(aSG1CamposApoio,  {"G1_INI" 						,TAMSX3("G1_INI")[3]					,TAMSX3("G1_INI")[1]					,TAMSX3("G1_INI")[2] 								})	
AADD(aSG1CamposApoio,  {"G1_FIM" 						,TAMSX3("G1_FIM")[3]					,TAMSX3("G1_FIM")[1]					,TAMSX3("G1_FIM")[2] 								})	
AADD(aSG1CamposApoio,  {"G1_NIV" 						,TAMSX3("G1_NIV")[3]					,TAMSX3("G1_NIV")[1]					,TAMSX3("G1_NIV")[2] 								})	
AADD(aSG1CamposApoio,  {"G1_GROPC" 				,TAMSX3("G1_GROPC")[3]			,TAMSX3("G1_GROPC")[1]			,TAMSX3("G1_GROPC")[2] 						})	
AADD(aSG1CamposApoio,  {"G1_OPC" 						,TAMSX3("G1_OPC")[3]					,TAMSX3("G1_OPC")[1]					,TAMSX3("G1_OPC")[2] 								})	
AADD(aSG1CamposApoio,  {"B1_TIPO" 					,TAMSX3("B1_TIPO")[3]				,TAMSX3("B1_TIPO")[1]				,TAMSX3("B1_TIPO")[2] 							})	
AADD(aSG1CamposApoio,  {"B1_GRUPO" 				,TAMSX3("B1_GRUPO")[3]			,TAMSX3("B1_GRUPO")[1]			,TAMSX3("B1_GRUPO")[2] 						})	
AADD(aSG1CamposApoio,  {"B1_UM" 							,TAMSX3("B1_UM")[3]						,TAMSX3("B1_UM")[1]						,TAMSX3("B1_UM")[2] 									})	
AADD(aSG1CamposApoio,  {"D4RECNO" 					,TAMSX3("D4_QTDEORI")[3]	,TAMSX3("D4_QTDEORI")[1]	,TAMSX3("D4_QTDEORI")[2] 				})	
AADD(aSG1CamposApoio,  {"D4OP" 								,TAMSX3("D4_OP")[3]						,TAMSX3("D4_OP")[1]						,TAMSX3("D4_OP")[2] 									})	
AADD(aSG1CamposApoio,  {"D4QUANT" 					,TAMSX3("D4_QTDEORI")[3]	,TAMSX3("D4_QTDEORI")[1]	,TAMSX3("D4_QTDEORI")[2] 				})	
AADD(aSG1CamposApoio,  {"D4TRT" 							,TAMSX3("D4_TRT")[3]					,TAMSX3("D4_TRT")[1]					,TAMSX3("D4_TRT")[2] 								})	
AADD(aSG1CamposApoio,  {"D4DELYN" 					,"C"																					,030																					,000 																								})	

For Lk1Next := 1 To Len(aSG1CamposApoio)
				//             01-Nome do Campo             ,02-Tipo Campo                ,03-Tamanho campo    									,04-Decimais Campo
				AADD(aCampos, {aSG1CamposApoio[Lk1Next][01] ,aSG1CamposApoio[Lk1Next][02] ,aSG1CamposApoio[Lk1Next][03]	,aSG1CamposApoio[Lk1Next][04] })	
Next Lk1Next

cNomeArq:=CriaTrab(Nil,.F.)
IF TCCanOpen(cNomeArq)
	TCDelFile(cNomeArq)
ENDIF
DBCreate(cNomeArq,aCampos, "TOPCONN")
DbUseArea(.T.,"TOPCONN",cNomeArq,"cAliasSG1")
DBSelectArea("cAliasSG1")
cChave := "G1_COD+G1_COMP+G1_TRT"
cAliasSG1->(DbCreateIndex(cNomeArq, cChave,{|| &cChave},.F.))




////////////////////////////////////////////////////////////
// Gera estrutura temporario para SD4																					//
////////////////////////////////////////////////////////////
//aSD4CamposApoio 			:= SD4->( dbStruct() )
cAlias  			:= ""
Lk1Next 		:= 0
cAliasArq 	:= GetNextAlias()	    // Gera alias para a tabela temporaria

AADD(aSD4CamposApoio,  {"D4_FILIAL"  		,"C"																					,002																					,0				})	
AADD(aSD4CamposApoio,  {"D4_COD"  					,"C"																					,015																					,0				})	
AADD(aSD4CamposApoio,  {"D4_OP"  						,"C"																					,013																					,0				})	
AADD(aSD4CamposApoio,  {"D4_QTDEORI"  	,"N"																					,012																					,2				})	
AADD(aSD4CamposApoio,  {"D4_QUANT"  			,"N"																					,012																					,2				})	
AADD(aSD4CamposApoio,  {"D4_TRT"  					,"C"																					,003																					,0				})	
AADD(aSD4CamposApoio,  {"D4_LOCAL"  			,"C"																					,002																					,0				})	
AADD(aSD4CamposApoio,  {"EMUSO"  						,"C"																					,003																					,0				})	
AADD(aSD4CamposApoio,  {"D4RECNO" 					,"N"																					,010																					,0				})	

c2NomeArq:=CriaTrab(Nil,.F.)
IF TCCanOpen(cNomeArq)
			TCDelFile(cNomeArq)
ENDIF
DBCreate(c2NomeArq,aSD4CamposApoio, "TOPCONN")
DbUseArea(.T.,"TOPCONN",c2NomeArq,"cAliasSD4")
DBSelectArea("cAliasSD4")
cChave := "D4_FILIAL+D4_OP+D4_COD+D4_LOCAL"
cAliasSD4->(DbCreateIndex(c2NomeArq, cChave,{|| &cChave},.F.))


/* Em 28/01/2019 Para atender Nitere este bloco foi cancelado

// Popula arquivo temporario de empenhos
// Posiciona Empenho
DBSelectArea("SD4")
dbSetOrder(2)
dbGotop()
dbSeek(xFilial("SD4") +   TMPP01ROTA->OPNUMERO )
While !eof()
						// Verifica se ainda na mesma OP do componente da estrutura
						If Substr(SD4->D4_OP,1,6) <> Substr(TMPP01ROTA->OPNUMERO,1,6)
									Exit
						Endif

						// Grava Registro de ocorrencia na tabela de estrutura
						dbSelectArea("cAliasSD4")
						Reclock("cAliasSD4",.T.)			
						Replace cAliasSD4->D4_FILIAL				With xFilial("SD4") 
						Replace cAliasSD4->D4RECNO						With SD4->(Recno())
						Replace cAliasSD4->D4_OP								With SD4->D4_OP			
						Replace cAliasSD4->D4_QTDEORI			With SD4->D4_QTDEORI
						Replace cAliasSD4->D4_QUANT					With SD4->D4_QUANT
						Replace cAliasSD4->D4_TRT							With SD4->D4_TRT		
						Replace cAliasSD4->D4_COD				 		With SD4->D4_COD		
						MsUnlock()

						DBSelectArea("SD4")
						dbSkip()
EndDo

*/



Return Nil






User Function PCP151X(_MrpTipoConsulta)                                                                                                                                                                                                                                                                                                                                                                                            
                                                                                                                                                                                                                                                                                                                                                                                                                                     
LOCAL lRET :=.T.                                                                                                                                                                                                                                                                                                                                                                                                                     
Local _MrpCodigo   := ""                                                                                                                                                                                                                                                                                                                                                                                                            
Local aMRPCols     := {}                                                                                                                                                                                                                                                                                                                                                                                                             
Private F5USR014			:= ""                                                                                                                                                                                                                                                                                                                                                                                                              

Return Nil

          



//------------------------------------------------------------------------------------------
/* {Protheus.doc} Fun526Compara()
Valida a existencia do componente da estrutura na tabela de empenhos da ordem de produção

@author    Prima projetos para Nitere
@version   1.1
@since     13/10/2016
@protected

*/
//------------------------------------------------------------------------------------------

Static Function Fun526Compara()

Local cSQLQUERY									:= ""
Local cAliasDEL 								:= "AliasDEL"
Local cAlias04SD4 						:= "Alias04SD4"
Local aStruSD4  								:= SD4->(dbStruct())
Local cAliasSGI 								:= "AliasSGI"
Local aStruSGI  								:= SGI->(dbStruct())
LOcal lAchouAlternativo	:= .F.

DBSelectArea("cAliasSG1")
dbGotop()
While !eof()
						// Posiciona Empenho
						// Busca por registros deletados			
						cSQLQUERY := " SELECT D4.R_E_C_N_O_ AS D4RECNO , D4.D4_OP,  D4.D4_QUANT, D4.D4_TRT " 
						cSQLQUERY += " FROM "+RetSqlName('SD4')+" D4       "
						cSQLQUERY += " WHERE  D4.D_E_L_E_T_ <> '*'          "
 	    cSQLQUERY += " AND  D4_FILIAL = '"+xFilial("SD4")+"'  AND  SUBSTRING(D4_OP,1,6)='"+Substr(TMPP01ROTA->OPNUMERO,1,6)+"' " 
 	    cSQLQUERY += " AND D4_COD='"+cAliasSG1->G1_COMP+"' "
 	    cSQLQUERY += " ORDER BY D4_FILIAL,D4_OP,D4_COD,D4_LOCAL "
						cSQLQUERY	:= ChangeQuery(cSQLQUERY)
						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQLQUERY),cAlias04SD4,.F.,.F.)
						dbSelectArea(cAlias04SD4) 
						dbGotop()
						If !eof()
												// Grava Registro de ocorrencia na tabela de estrutura
												dbSelectArea("cAliasSG1")
												Reclock("cAliasSG1",.F.)			
												Replace cAliasSG1->D4RECNO					With (cAlias04SD4)->D4RECNO
												Replace cAliasSG1->D4OP								With (cAlias04SD4)->D4_OP			
												Replace cAliasSG1->D4QUANT					With (cAlias04SD4)->D4_QUANT
												Replace cAliasSG1->D4TRT							With (cAlias04SD4)->D4_TRT		
												MsUnlock()
						Endif
						dbSelectArea(cAlias04SD4)
						(cAlias04SD4)->(dbCloseArea())
						DBSelectArea("cAliasSG1")
						dbSkip()
EndDo												
Return NIL




//------------------------------------------------------------------------------------------
/* {Protheus.doc} Fun528RegDelBusca()
Valida a existencia do componente da estrutura na tabela de empenhos da ordem de produção

@author    Prima projetos para Nitere
@version   1.1
@since     13/10/2016
@protected

*/
//------------------------------------------------------------------------------------------

Static Function Fun528RegDelBusca()

Local cSQLQUERY									:= ""
Local cAliasDEL 								:= "AliasDEL"
Local aStruSD4  								:= SD4->(dbStruct())


// Proxima etapa. Procura por registros deletados para esta ordem de produção para registros de empenhos não encontrados
DBSelectArea("cAliasSG1")
dbGotop()
While !eof()
						// Caso registro do campo Ordem de produção ja tenha sido populado, então ignora
						If !Empty(cAliasSG1->D4OP)
									DBSelectArea("cAliasSG1")
									dbSkip()
									Loop
						Endif
						// Busca por registros deletados			
						cSQLQUERY := " SELECT * " 
						cSQLQUERY += " FROM "+RetSqlName('SD4')+" D4       "
						cSQLQUERY += " WHERE  D4.D_E_L_E_T_ = '*'          "
 	    cSQLQUERY += " AND  D4_FILIAL = '"+xFilial("SD4")+"'  AND  SUBSTRING(D4_OP,1,6)='"+Substr(TMPP01ROTA->OPNUMERO,1,6)+"' " 
 	    cSQLQUERY += " AND D4_COD='"+cAliasSG1->G1_COMP+"' "
 	    cSQLQUERY += " ORDER BY D4_OP,D4_COD "
						cSQLQUERY	:= ChangeQuery(cSQLQUERY)
						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQLQUERY),cAliasDEL,.F.,.F.)
						For nX := 1 To Len(aStruSD4)
    						If aStruSD4[nX][2] <> "C" .And. FieldPos(aStruSD4[nX][1])<>0
       						TcSetField(cAliasDEL,aStruSD4[nX][1],aStruSD4[nX][2],aStruSD4[nX][3],aStruSD4[nX][4])
    						EndIf
						Next nX
						dbSelectArea(cAliasDEL) 
						dbGotop()
						While !eof()
												// Verifica se codigo do material empenhado é igual ao componente da estrutura
												If AllTrim((cAliasDEL)->D4_COD) <> AllTrim(cAliasSG1->G1_COMP)			
															DBSelectArea(cAliasDEL)
															dbSkip()
															Loop
												Endif
												// Grava Registro de ocorrencia na tabela de estrutura
												dbSelectArea("cAliasSG1")
												Reclock("cAliasSG1",.F.)			
												// Replace cAliasSG1->D4RECNO					With SD4->(Recno())
												Replace cAliasSG1->D4OP								With (cAliasDEL)->D4_OP			
												Replace cAliasSG1->D4QUANT					With (cAliasDEL)->D4_QUANT
												Replace cAliasSG1->D4TRT							With (cAliasDEL)->D4_TRT		
												replace cAliasSG1->D4DELYN					With "SD4_REG_EXCLUIDO"	
												MsUnlock()
												Exit						
						EndDo
						dbSelectArea(cAliasDEL)
						(cAliasDEL)->(dbCloseArea())
			
						DBSelectArea("cAliasSG1")
						dbSkip()
EndDo


Return NIL










//------------------------------------------------------------------------------------------
/* {Protheus.doc} Fun550MarcaNaoGerouEmpenho()
Gera marca de excluido

@author    Prima projetos para Nitere
@version   1.1
@since     13/10/2016
@protected

*/
//------------------------------------------------------------------------------------------

Static Function Fun550MarcaNaoGerouEmpenho()

// PROCURA POR REGISTROS NÃO ALOCADOS E INCLUI INFORMAÇÃO DE EMPENHO NÃO gerado
DBSelectArea("cAliasSG1")
dbGotop()
While !eof()
						If !Empty(cAliasSG1->D4OP)
									DBSelectArea("cAliasSG1")
									dbSkip()
									Loop
						Endif
						// Grava Registro de ocorrencia na tabela de estrutura
						dbSelectArea("cAliasSG1")
						Reclock("cAliasSG1",.F.)			
						Replace cAliasSG1->D4DELYN					With "SD4_NAO_FOI_GERADO_EMPENHO"	
						MsUnlock()

						DBSelectArea("cAliasSG1")
						dbSkip()
EndDo

Return NIL 







//------------------------------------------------------------------------------------------
/* {Protheus.doc} Fun570TrataAlternativo()
Gera marca de excluido

@author    Prima projetos para Nitere
@version   1.1
@since     13/10/2016
@protected

*/
//------------------------------------------------------------------------------------------

Static Function Fun570TrataAlternativo()

Local cSQLQUERY									:= ""
Local cAliasSGI 								:= "AliasSGI"
Local aStruSGI  								:= SGI->(dbStruct())
LOcal lAchouAlternativo	:= .F.


// ULTIMA ETAPA. PROCURA PELA  MARCA SD4_NAO_FOI_GERADO_EMPENHO E VERIFICA SE FOI UTILIZADO MATERIAL ALTERNATIVO
DBSelectArea("cAliasSG1")
dbGotop()
While !eof()
						If cAliasSG1->D4DELYN	<> "SD4_NAO_FOI_GERADO_EMPENHO"	
									DBSelectArea("cAliasSG1")
									dbSkip()
									Loop
						Endif
						// Busca ocorrencia de material alternativo para componente
						// Busca por registros deletados			
						cSQLQUERY := " SELECT * " 
						cSQLQUERY += " FROM "+RetSqlName('SGI')+" GI       "
						cSQLQUERY += " WHERE  GI.D_E_L_E_T_ <> '*'          "
 	    cSQLQUERY += " AND  GI_FILIAL = '"+xFilial("SGI")+"'   " 
 	    cSQLQUERY += " AND GI_PRODORI='"+cAliasSG1->G1_COMP+"' "
 	    cSQLQUERY += " ORDER BY GI_PRODORI,GI_ORDEM, GI_PRODALT "
						cSQLQUERY	:= ChangeQuery(cSQLQUERY)
						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQLQUERY),cAliasSGI,.F.,.F.)
						For nX := 1 To Len(aStruSGI)
    						If aStruSGI[nX][2] <> "C" .And. FieldPos(aStruSGI[nX][1])<>0
       						TcSetField(cAliasSGI,aStruSGI[nX][1],aStruSGI[nX][2],aStruSGI[nX][3],aStruSGI[nX][4])
    						EndIf
						Next nX

						dbSelectArea(cAliasSGI) 
						dbGotop()
						lAchouAlternativo	:= .F.	
						While !eof()
												// Posiciona Empenho
												DBSelectArea("cAliasSD4")
												dbGotop()
												While !eof()

																		// Verifica se codigo do material empenhado é igual ao componente ALTERNATIVO da estrutura
																		If AllTrim(cAliasSD4->D4_COD) <> AllTrim((cAliasSGI)->GI_PRODALT)			
																					DBSelectArea("cAliasSD4")
																					dbSkip()
																					Loop
																		Endif
																		// Grava Registro de ocorrencia CODIGO ALTERNATIVO na tabela de estrutura
																		dbSelectArea("cAliasSG1")
																		Reclock("cAliasSG1",.F.)			
																		Replace cAliasSG1->D4RECNO					With cAliasSD4->D4RECNO
																		Replace cAliasSG1->D4OP								With cAliasSD4->D4_OP			
																		Replace cAliasSG1->D4QUANT					With cAliasSD4->D4_QUANT
																		Replace cAliasSG1->D4TRT							With cAliasSD4->D4_TRT		
																		Replace cAliasSG1->G1_COMPALT		With (cAliasSGI)->GI_PRODALT
																		replace cAliasSG1->D4DELYN					With "USOU_MATERIAL_ALTERNATIVO"	
																		MsUnlock()
																		lAchouAlternativo	:= .T.
																		Exit
												EndDo
												If lAchouAlternativo	= .T.
															Exit
												Endif				
												DBSelectArea(cAliasSGI)
												dbSkip()
						Enddo						
						dbSelectArea(cAliasSGI)
						(cAliasSGI)->(dbCloseArea())
						
						DBSelectArea("cAliasSG1")
						dbSkip()
Enddo						

DBSelectArea("cAliasSG1")
dbGotop()
Return Nil						















//------------------------------------------------------------------------------------------
/* {Protheus.doc} Fun575TrataMatfantasma()
Verifica se material ainda não alocado é fantasma definido na estrutura

@author    Prima projetos para Nitere
@version   1.1
@since     13/10/2016
@protected

*/
//------------------------------------------------------------------------------------------

Static Function Fun575TrataMatfantasma()

Local cSQLQUERY									:= ""
Local cAliasTMP 								:= "AliasTMP"
Local aStruSG1  								:= SG1->(dbStruct())
LOcal lAchouAlternativo	:= .F.

DBSelectArea("cAliasSG1")
dbGotop()
While !eof()
						If cAliasSG1->D4DELYN	<> "SD4_NAO_FOI_GERADO_EMPENHO"	
									DBSelectArea("cAliasSG1")
									dbSkip()
									Loop
						Endif
						// Busca ocorrencia de material fantamasma para componente
						// Busca por registros deletados			
						cSQLQUERY := " SELECT * " 
						cSQLQUERY += " FROM "+RetSqlName('SG1')+" G1       "
						cSQLQUERY += " WHERE  G1.D_E_L_E_T_ <> '*'          "
 	    cSQLQUERY += " AND  G1_FILIAL = '"+xFilial("SG1")+"'   " 
 	    cSQLQUERY += " AND G1_COD+G1_COMP+G1_TRT='"+cAliasSG1->G1_COD+cAliasSG1->G1_COMP+cAliasSG1->G1_TRT+ "' "
 	    cSQLQUERY += " AND G1_FANTASM='S' "
						cSQLQUERY	:= ChangeQuery(cSQLQUERY)
						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQLQUERY),cAliasTMP,.F.,.F.)

						dbSelectArea(cAliasTMP) 
						dbGotop()
						If !eof()
									// Grava Registro de ocorrencia CODIGO
									dbSelectArea("cAliasSG1")
									Reclock("cAliasSG1",.F.)			
									replace cAliasSG1->D4DELYN					With "FANTASMA_MATERIAL_ESTRUTURA"	
									MsUnlock()
						Endif
						dbSelectArea(cAliasTMP)
						(cAliasTMP)->(dbCloseArea())
						
						DBSelectArea("cAliasSG1")
						dbSkip()
Enddo						

DBSelectArea("cAliasSG1")
dbGotop()
Return Nil						





/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun587ExibeResultado(). Exibe resultado da comparação

@param: Nil
@author: Prima - Paulo Melo
@since: 10/10/2016
@version:  1.1
@Uso: NIO8A01
------------------------------------------------------------------------------------------ **/

Static Function Fun587ExibeResultado()

Local nCont 						:= 0
Local aCampos					:= {}
Private oBrowse
Private cAliasSG1
Private cAliasSB2
Private aCols																									:= {}
Private aAmb010OnLineDicionarioApoio		:= {}
Private aRotina																							:= BMenuDef()

dbSelectArea("cAliasSG1")
dbGotop()
oBrowse := FWMBrowse():New()
oBrowse:SetAlias("cAliasSG1")	
oBrowse:SetDescription("Prima Nitere - Analise de Capacidade de Atendimento")
oBrowse:SetWalkthru(.F.)
oBrowse:SetAmbiente(.F.)
oBrowse:SetLocate()
oBrowse:DisableDetails()
oBrowse:DisableConfig()



//oBrowse:AddColumn({STR0025, 50, "BUDGET", "N", 17, 2, "@E 999,999,999,999,999.99", "RIGHT", .F., .F.})
//																																																																																																																																																																																							,0=Centralizado																																																																																																								,Code-Block de validação																																									,Vari?vel a ser					,Code-Block								,coluna sera
//																																																																																																																																																																																							,1=Esquerda																																																																																																												,Coluna																		,														,Code-Block de execução		,utilizada										,execução										,exibida nos				
// 																				Titulo da coluna																											,Code-Block de carga dos dados																,Tipo de dados																													,Picture																										,2=Direita						,Tamanho																																			, Decimal																																		,Permite Editar		,apos edição													,exibe imagem		,duplo clique												,edição (ReadVar)			,clique no header		,detalhes do Browse						,Opções de carga dos dados (Ex: 1=Sim, 2=n?o)																																																						


oBrowse:AddColumn({"ESTR-Contador Geral"														, 	&("{|| cAliasSG1->" + "TOTALGERAL" + "}")												,"C" 	 																										,"@!"																												,1														,004																								,000																									,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"ESTR-Contador Nivel"														, 	&("{|| cAliasSG1->" + "TOTALNIVEL" + "}")												,"C" 	 																										,"@!"																												,1														,004																								,000																									,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"ESTR-Sequencia"																			, 	&("{|| cAliasSG1->" + "SEQUENC" + "}")															,"C" 	 																										,"@!"																												,1														,004																								,000																									,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"ESTR-TRT"																									, 	&("{|| cAliasSG1->" + "G1_TRT" + "}")																,TAMSX3("G1_TRT")[3] 	 										,PesqPict("SG1","G1_TRT") 							,1														,TAMSX3("G1_TRT")[1]								,TAMSX3("G1_TRT")[2]									,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"ESTR-Codigo"																						, 	&("{|| cAliasSG1->" + "G1_COD" + "}")																,TAMSX3("G1_COD")[3] 	 										,PesqPict("SG1","G1_COD") 							,1														,TAMSX3("G1_COD")[1]								,TAMSX3("G1_COD")[2]									,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"ESTR-Descrição"																			, 	&("{|| cAliasSG1->" + "G1_CODDESC" + "}")												,TAMSX3("B1_DESC")[3] 	 									,PesqPict("SB1","B1_DESC") 						,1														,TAMSX3("B1_DESC")[1]							,TAMSX3("B1_DESC")[2]								,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"ESTR-Componente"																		, 	&("{|| cAliasSG1->" + "G1_COMP" + "}")															,TAMSX3("G1_COMP")[3] 	 									,PesqPict("SG1","G1_COMP") 						,1														,TAMSX3("G1_COMP")[1]							,TAMSX3("G1_COMP")[2]								,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"ESTR-Descrição"																			, 	&("{|| cAliasSG1->" + "G1_DESC" + "}")															,TAMSX3("G1_DESC")[3] 	 									,PesqPict("SB1","B1_DESC") 						,1														,TAMSX3("B1_DESC")[1]							,TAMSX3("B1_DESC")[2]								,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								

oBrowse:AddColumn({"ESTR-USOU COMPONENTE ALTERNATIVO"	, 	&("{|| cAliasSG1->" + "G1_COMPALT" + "}")												,TAMSX3("G1_COMP")[3] 	 									,PesqPict("SG1","G1_COMP") 						,1														,TAMSX3("G1_COMP")[1]							,TAMSX3("G1_COMP")[2]								,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )	

oBrowse:AddColumn({"ESTR-Tipo"																								, 	&("{|| cAliasSG1->" + "B1_TIPO" + "}")															,TAMSX3("B1_TIPO")[3] 	 									,PesqPict("SB1","B1_TIPO") 						,1														,TAMSX3("B1_TIPO")[1]							,TAMSX3("B1_TIPO")[2]								,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"ESTR-Grupo"																							, 	&("{|| cAliasSG1->" + "B1_GRUPO" + "}")														,TAMSX3("B1_GRUPO")[3] 	 								,PesqPict("SB1","B1_GRUPO") 					,1														,TAMSX3("B1_GRUPO")[1]						,TAMSX3("B1_GRUPO")[2]							,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"ESTR-UM"																										, 	&("{|| cAliasSG1->" + "B1_UM" + "}")																	,TAMSX3("B1_UM")[3] 	 											,PesqPict("SB1","B1_UM") 								,1														,TAMSX3("B1_UM")[1]									,TAMSX3("B1_UM")[2]										,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"ESTR-Quantidade"																		, 	&("{|| cAliasSG1->" + "G1_QUANT" + "}")														,TAMSX3("G1_QUANT")[3] 	 								,PesqPict("SG1","G1_QUANT") 					,2														,TAMSX3("G1_QUANT")[1]						,TAMSX3("G1_QUANT")[2]							,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"EMP-Ordem Produção"															, 	&("{|| cAliasSG1->" + "D4OP" + "}")																		,TAMSX3("D4_OP")[3] 	 											,PesqPict("SD4","D4_OP") 								,1														,TAMSX3("D4_OP")[1]									,TAMSX3("D4_OP")[2]										,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"EMP-Quantidade"																			, 	&("{|| cAliasSG1->" + "D4QUANT" + "}")															,TAMSX3("D4_QUANT")[3] 	 								,PesqPict("SD4","D4_QUANT") 					,2														,TAMSX3("D4_QUANT")[1]						,TAMSX3("D4_QUANT")[2]							,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"EMP-TRT"																										, 	&("{|| cAliasSG1->" + "D4TRT" + "}")																	,TAMSX3("D4_TRT")[3] 	 										,PesqPict("SD4","D4_TRT") 							,1														,TAMSX3("D4_TRT")[1]								,TAMSX3("D4_TRT")[2]									,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"EMP-STATUS"																							, 	&("{|| cAliasSG1->" + "D4DELYN" + "}")															,"C" 	 																										,"@!" 																											,1														,030																								,000																									,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								

oBrowse:Activate()
dbSelectArea("SB1")
Return









/////////////////////////////////////////////////////////



*/
static function Monta_Base()
local nNivel		:= 0
local aArray		:= {}
//local aEstrutura 	:= Estrut(TMPP01ROTA->MV_PAR01)
local cProduto		:= ''
local cQuery		:= ''
local cAlias		:= 'TRB_SB2'

cQuery := "SELECT DISTINCT B2_COD, "
cQuery += "CASE WHEN SB2.B2_QATU IS NULL THEN 0 ELSE SB2.B2_QATU-SB2.B2_QEMP END AS B2_SALDO, "
cQuery += "CASE WHEN SB2.B2_SALPEDI IS NULL THEN 0 ELSE SB2.B2_SALPEDI END AS B2_SALPEDI, "
cQuery += "CASE WHEN SB2.B2_NAOCLAS IS NULL THEN 0 ELSE SB2.B2_NAOCLAS END AS B2_NAOCLAS  "
cQuery += "FROM "+retsqlname("SB2") + " SB2 "
cQuery += " INNER JOIN "+retsqlname("SB1")+" SB1 ON SB1.B1_COD = SB2.B2_COD AND SB1.D_E_L_E_T_ <> '*' "
cQuery += " AND SB1.B1_FILIAL = '"+xFILIAL("SB1")+"' "  
cQuery += Iif(TMPP01ROTA->MV_PAR06 == 1, " AND (SB1.B1_ORIGEM = '1' OR SB1.B1_ORIGEM = '4')", Iif(TMPP01ROTA->MV_PAR06 == 2," AND (SB1.B1_ORIGEM <> '1') AND (SB1.B1_ORIGEM <> '4')",""))
cQuery += " WHERE SB2.B2_LOCAL = '"+TMPP01ROTA->MV_PAR05+"' "
cQuery += " AND SB2.D_E_L_E_T_ <> '*' AND SB2.B2_FILIAL = '"+xFILIAL("SB2")+"' "

TCQUERY cQuery ALIAS &cAlias NEW

dbSelectArea(cAlias) //Result Set de Query com dados de movimentacao ja pre-compilados
dbgotop()
While !Eof()
    
    AADD( aEstoque, {	B2_COD,;
						B2_SALDO,;
						B2_SALPEDI,;
						B2_NAOCLAS} )
    
    dbSkip()
    
Enddo
dbCloseArea()

dbSelectArea("SG1")
dbSetOrder(1)

procRegua(LastRec())

Set SoftSeek On
dbSeek(xFilial("SG1")+TMPP01ROTA->MV_PAR01)
Set SoftSeek Off

While !Eof() .And. G1_FILIAL+G1_COD == xFilial("SG1")+TMPP01ROTA->MV_PAR01

	If lEnd
		MsgInfo(cCancel,"Fim")
		Exit
	EndIf

	cProduto := G1_COD
	nNivel   := 2
	dbSelectArea("SB1")
	dbSeek(xFilial("SB1")+cProduto)

	Incproc()

	MR225Expl(	cProduto,;
				IF(RetFldProd(SB1->B1_COD,"B1_QB")==0,1,RetFldProd(SB1->B1_COD,"B1_QB")),;
				nNivel,;
				RetFldProd(SB1->B1_COD,"B1_OPC"),;
				IF(RetFldProd(SB1->B1_COD,"B1_QB")==0,1,RetFldProd(SB1->B1_COD,"B1_QB")),;
				SB1->B1_REVATU)

    dbskip()

	dbSelectArea("SG1")
EndDo

return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³XESTR03   ºAutor  ³Microsiga           º Data ³  05/23/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MR225Expl(cProduto,nQuantPai,nNivel,cOpcionais,nQtdBase,cRevisao)
LOCAL nReg			:= 0
local nQuantItem	:= 0
LOCAL nX        	:= 0
LOCAL aAreaSB1		:={}
LOCAL cAteNiv   	:= If(alltrim(str(TMPP01ROTA->MV_PAR03))='',"999",str(TMPP01ROTA->MV_PAR03,3)) 
LOCAL cComp
local nNecessidade  := 0
local nPos			:= 0

dbSelectArea("SG1")
While !Eof() .And. G1_FILIAL+G1_COD == xFilial("SG1")+cProduto
	nReg       := Recno()
	nQuantItem := ExplEstr(nQuantPai,,cOpcionais,cRevisao)
	dbSelectArea("SG1")
	
	If nNivel <= Val(cAteNiv) // Verifica ate qual Nivel devera ser impresso
		
		If ((QtdComp(nQuantItem,.T.) > QtdComp(0) )) .And. (QtdComp(nQuantItem,.T.) # QtdComp(0,.T.))

			dbSelectArea("SB1")
			dbSeek(xFilial("SB1")+sg1->g1_comp)
			
			dbSelectArea("SG1")
			
			nPos := 0
			nPos := ASCAN(aEstoque, {|x| alltrim(x[1]) == alltrim(sg1->g1_comp)})
			
			nNecessidade	:= (nQuantPai * sg1->g1_quant) * TMPP01ROTA->MV_PAR02
		
			AADD(aSimula, {	StrZero(nNivel,2),;                     		//Nivel
							SUBSTR(sg1->g1_comp, 1,15),;           		 	//Componente
							SUBSTR(sb1->b1_desc, 1,34),; 					//Descricao
							sb1->b1_um,; 									//Unidade
							sb1->b1_tipo,; 						   			//Tipo
							nNecessidade,;                         		 	//Necessidade
							if(nPos==0,0,aEstoque[nPos,2]),;				//DISPONIBILIDADE;
							if(nPos==0,0,If(aEstoque[nPos,2]-nNecessidade < 0, (aEstoque[nPos,2]-nNecessidade)*(-1), 0)),;    			//FALTA;
							if(nPos==0,0,If(aEstoque[nPos,3]<0,0,aEstoque[nPos,3])),;    //Saldo em Pedido de Compras
							if(nPos==0,0,If(aEstoque[nPos,4]<0,0,aEstoque[nPos,4]))})   //Saldo a Classificar
	
			If nPos # 0
				aEstoque[nPos,2] -= nNecessidade
				aEstoque[nPos,3] -= nNecessidade
				aEstoque[nPos,4] -= nNecessidade
			Endif
	
			//SB1->(dbSeek(xFilial("SB1")+SG1->G1_COMP))  
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existe sub-estrutura                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SG1")
			if dbSeek(xFilial("SG1")+sg1->G1_COMP)
				MR225Expl(	G1_COD,;
							nQuantItem,;
							nNivel+1,;
							cOpcionais,;
							IF(RetFldProd(SB1->B1_COD,"B1_QB")==0,1,RetFldProd(SB1->B1_COD,"B1_QB")),;
							SB1->B1_REVATU)
			EndIf
			dbGoto(nReg)
		endif
	
	EndIf
	dbSkip()
EndDo
Return