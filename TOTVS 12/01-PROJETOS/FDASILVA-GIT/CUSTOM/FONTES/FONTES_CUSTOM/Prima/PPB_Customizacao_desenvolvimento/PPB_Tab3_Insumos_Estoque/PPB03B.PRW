#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"

/** ------------------------------------------------------------------------------------------
{Protheus.doc} PPB03B
NITERE

@param: Nil
@author: Prima - Paulo Melo
@since: 12/02/2019
@version:  1.1
@Uso: Prima Projetos - Direitos Reservados

TABELA 3 - EXEMPLO DE PLANILHA DE ESTOQUE
1. Estoques de Insumoss em 31/12/2017 e 31/12/2018.


------------------------------------------------------------------------------------------ **/
User Function PPB03B()

Local aArea   																						:= GetArea()
Local lRetorno																						:= .F.
Local nLko																										:= 0	
Private cNomeTabelatemp													:= ""				// sera utilizada para gurdar nome real da tabela cAlias10TabResultado para efeito de exclusão
Private	a15Dicionario															:= {}				// Dicionario de Dados da Função. Informa detalhes do campo
Private nQtdocorrencia														:= 0	
Private lRetorno01																	:= .T.				// Ira sinalizar se encontros registros em processos de saida. Não encontrando considere que a tabela temporaria esta fechada
Private lRetorno02																	:= .T.				// Ira sinalizar se encontros registros em processos de Entrada. Não encontrando considere que a tabela temporaria esta fechada
Private a30PROCESSO_PARAMETRO							:= {}				// Ira carregar PARAMETROS DO PROCESSO	
Private cPPB03B1																				:= ""   	//  - Tipos de material a ser considerado
Private cPPB03B2																				:= ""   	//  - SB9 Armazens a ser considerado
Private dPPB03B3																				:= NIL   	//  - SB9 - Data fechamento a ser considerada
Private cPPB03B4																				:= ""	


Private nB9QINI		                   := 0  			// Somatoria Qtde inicial no mes      
Private nB9VINI1	                   := 0  			// Somatoria Sal.ini.do mes em valor  
Private CIDFUNCPPB																		:= "PPB03B-PPB_Tab3_Insumos_Estoque"



cPPB03B1		:= Upper(AllTrim(GETMV("MV_PPB03B1")))	 								//  	- Tipos de material a ser considerado
cPPB03B2		:= Upper(AllTrim(GETMV("MV_PPB03B2")))	 								//  	- SB9 Armazens a ser considerado
dPPB03B3		:= CTOD(Upper(AllTrim(GETMV("MV_PPB03B3"))))	 		//  	- SB9 - Data fechamento a ser considerada
cPPB03B4		:= Upper(AllTrim(GETMV("MV_PPB03B4")))	 								//  	- SB9 -Tipos de material a serem desconsiderados  

/////////////////////////////////////////////////
// Carrega Popula Dicionario de Dados										//																																																																															//
/////////////////////////////////////////////////
a15Dicionario	:= Fun201DicionarioRetorna()

/////////////////////////////////////////////////
// SALDOS ESTOQUE  Gera Query		     											//
/////////////////////////////////////////////////
FwMsgRun( ,{|| lRetorno	:= Fun210QueryMaster() }, ,"Analise de Informação " + substr(cUsuario,7,15) )	
// Verifica se obteve exito na extração de dados
If lRetorno	= .F.
			Aviso("Prima Suporte suporte@primanet.com.br",AllTrim(substr(cUsuario,7,15)) + ". Nada Encontramos. Verifique as informações passadas nas perguntas e tente novamente. Tudo Bem.",{"Ok"})
			RestArea( aArea )
			Return(.F.)
Endif




/////////////////////////////////////////////////////////////////////////
// GERA ESTRUTURA TABELA DE RESULTADO BASESEADA NO DICIONARIO DE DADOS // 
////////////////////////////////////////////////////////////////////////
FwMsgRun( ,{|| lRetorno	:= Fun220CriaTabResultado() }, ,"Geração de area de trabalho " + substr(cUsuario,7,15) )	


/////////////////////////////////////////////////////////////////////////
// ATUALIZA TABELA DE RESULTADO																																								//
/////////////////////////////////////////////////////////////////////////
FwMsgRun( ,{|| lRetorno	:= Fun230PopulaTabResultado("") }, ,"Atualizando area de trabalho " + substr(cUsuario,7,15) )	

/////////////////////////////////////////////////////////////////////////
// TOTALIZA OCORRENCIA DO MATERIAL EM SB9																														//
/////////////////////////////////////////////////////////////////////////
FwMsgRun( ,{|| lRetorno	:= Fun233TotalizaSB9("") }, ,"Trabalho em ocorrencia de Saldo fechamento" + substr(cUsuario,7,15) )	


///////////////////////////////////////////////////////////////////////////////////////////
// TRATAMENTO PARA  CRITICA PARA REGISTROS PROCESSADOS TABELA DE RESULTADOS            	 //
///////////////////////////////////////////////////////////////////////////////////////////
FwMsgRun( ,{|| lRetorno	:= Fun260GeraCritica() }, ,"Avaliando Integridade dos Registros " + substr(cUsuario,7,15) )	



///////////////////////////////////////////////////////////////////////////////////////////
// APRESENTA RESULTADO FINAL DO PROCESSAMENTO																														            	 //
///////////////////////////////////////////////////////////////////////////////////////////
FwMsgRun( ,{|| Fun240BrowserExibeResultado() }, , 	"Apresenta Resultado.... " + substr(cUsuario,7,15) )



RestArea( aArea )
Return()







/** ------------------------------------------------------------------------------------------
{Protheus.doc} PPB03BA
WorkView
FUNÇÃO SELETORA da ParamBox

@param: Nome da rotina que deve ser executada e parametros necessarios
@author: Prima - Paulo Melo
@since: 12/02/2019
@version:  1.1
@Uso: Prima Projetos - Direitos Reservados

------------------------------------------------------------------------------------------ **/
User Function PPB03BA(c02CampoNome,c03CampoConteudo,cNomeMV_PAR)

Local lRetorno		:= .T.

Return(lRetorno)					

Do Case 
Case UPPER(c02CampoNome) = "DATAANO"
					If Empty(&cNomeMV_PAR)
								MsgBox("Informe ano para analise")
								lRetorno		:= .F.			
					Endif			
					If Len(AllTrim(&cNomeMV_PAR)) <> 4
								MsgBox("Formato do ano incorreto AAAA")
								lRetorno		:= .F.			
					Endif			
EndCase
Return(lRetorno)					
					
					
					
					

/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun210QueryMaster
WorkView - Trata Saldos

@param: 
@author: Prima - Paulo Melo
@since: 12/02/2019
@version:  1.1
@Uso: Prima Projetos - Direitos Reservados

------------------------------------------------------------------------------------------ **/					
Static Function Fun210QueryMaster()					
					
Local cQUERY 					:= ""					
Local lRetorno				:= .T.

lRetorno01	:= .T.
lRetorno02	:= .T.

// Processa Saida
cQuery := "	SELECT  SB1.R_E_C_N_O_ SB1RECNO   " 
cQuery += " FROM " +RetSqlName("SB1")+" SB1 "
cQuery += " WHERE SB1.D_E_L_E_T_  = ' '    AND SB1.B1_FILIAL='"+xFILIAL("SB1")+"'       "
cQuery += " AND SB1.B1_PPB10 = 'S'  "
cQUERY := ChangeQuery(cQUERY)
MsAguarde({|| dbUseArea(.T., "TOPCONN", TCGenQry(,,cQUERY),'Sb1Query', .F., .T.)},"Preparando Analise de Dados") 
dBSelectArea('Sb1Query')
dbGotop()
If eof()
			lRetorno	:= .F.
			Sb1Query->(dbCloseArea())						
Endif			
Return(lRetorno)





			
					
				

//-------------------------------------------------------------------
/*/{Protheus.doc} 
WorkView - Cria tabela temporaria para uso da interface principal
          
@param: Nil
@author    Prima projetos
@version   1.1
@since     29/09/2017
@Uso: 
/*/
//-------------------------------------------------------------------

Static Function Fun220CriaTabResultado()

Local aCampos 							:= {}
Local cAlias  							:= ""
Local cAliasArq 					:= GetNextAlias()	    // Gera alias para a tabela temporÃ¡ria
Local aRetorno							:= {}
Local Lk1Next 							:= 0

For Lk1Next := 1 To Len(a15Dicionario)
				// Verifica se campo participa do DataBase
				If Upper(AllTrim(a15Dicionario[Lk1Next][04]))	= "S" 			// 04-DataBaseUso
							//             01-Nome do Campo           ,02-Tipo Campo              ,03-Tamanho campo    							,15-Decimais Campo
							AADD(aCampos, {a15Dicionario[Lk1Next][03] ,a15Dicionario[Lk1Next][13] ,a15Dicionario[Lk1Next][14]	,a15Dicionario[Lk1Next][15] })	
				Endif			
Next Lk1Next

cNomeArq:=CriaTrab(Nil,.F.)
cNomeTabelatemp		:= cNomeArq

IF TCCanOpen(cNomeArq)
	TCDelFile(cNomeArq)
ENDIF

DBCreate(cNomeArq,aCampos, "TOPCONN")
DbUseArea(.T.,"TOPCONN",cNomeArq,"cAlias10TabResultado")
DBSelectArea("cAlias10TabResultado")

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Trata a chave 	/ indice da tabela  																																																																																						//
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
cChave := "CB1_COD"
cAlias10TabResultado->(DbCreateIndex(cNomeArq, cChave,{|| &cChave},.F.))
Return Nil

					
					
					
					
					
					
//-------------------------------------------------------------------
/*/{Protheus.doc} 
          
@param: Nil
@author    Prima projetos
@version   1.1
@since     29/09/2017
@Uso: 
/*/
//-------------------------------------------------------------------

Static Function Fun230PopulaTabResultado()

Local Lk1Next										:= 0
Local aPRIA001									:= {}
Local cDestino									:= ""
Local cOrigem										:= ""
Local cTES_CliFor							:= ""

// cPPB03B1		:= Upper(AllTrim(GETMV("MV_PPB03B1")))	 		//  	- Tipos de material a ser considerado


nQtdocorrencia									:= 0	
dBSelectArea('Sb1Query')
dbGotop()
While !Eof()					
						// Posiciona Tabelas
					
						dbSelectArea("SB1")
						dbGoto(Sb1Query->SB1RECNO)
						
						// Trata parametros para tipo que devem ser considerados
						If !Empty(cPPB03B1)
									If !AllTrim(SB1->B1_TIPO) $ cPPB03B1
												dBSelectArea('Sb1Query')
												dbSkip()
												Loop
									Endif									
						Endif			




						// Trata parametros para tipo que devem ser desconsiderados
						If !Empty(cPPB03B4)
									If !AllTrim(SB1->B1_TIPO) $ cPPB03B4
												dBSelectArea('Sb1Query')
												dbSkip()
												Loop
									Endif									
						Endif			



						

						///////////////////////////////////////////	
						// INICIA PROCESSO DE GRAVAÇÃO DOS CAMPO //
						///////////////////////////////////////////
						dbSelectArea("cAlias10TabResultado")
						dbGotop()
						Reclock("cAlias10TabResultado",.T.)
						For Lk1Next	:= 1 To Len(a15Dicionario)
										If Upper(AllTrim(a15Dicionario[Lk1Next][04]))	<> "S" 			// 04-DataBaseUso
													Loop
										Endif			
										cDestino				:= "cAlias10TabResultado->" + Upper(AllTrim(a15Dicionario[Lk1Next][03]))
										cOrigem					:= Upper(AllTrim(a15Dicionario[Lk1Next][23]))

										&cDestino			:= &cOrigem
										
						Next Lk1Next

						cAlias10TabResultado->DPPB03B3			:= M->DPPB03B3
						cAlias10TabResultado->CPPB03B1			:= M->CPPB03B1
						cAlias10TabResultado->CPPB03B2			:= M->CPPB03B2 

						MsUnlock()

						dBSelectArea('Sb1Query')						
						dbSkip()
Enddo
dBSelectArea('Sb1Query')
Sb1Query->(dbCloseArea())
Return()						




//-------------------------------------------------------------------
/*{Protheus.doc} Fun240BrowserExibeResultado
Exibe resultado de saldos 


@author Prima - Paulo Melo
@since 28/07/2009
@version P11
*/
//-------------------------------------------------------------------

Static Function Fun240BrowserExibeResultado()

Local aCampos
Local nCont 										:= 0
Local aCampos									:= {}
Local oBrowse
Local cChave 									:= ""
Local cDBFQUERY 						:= ""

Private aCols									:= {}
Private aRotina							:= MenuDef()
Private aFieFilter 			:= {}


////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Carrega Popula FILTROS		DO BROWSE    																																																																																						//
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//Campos que irão compor a tela de filtro
// Carrega campos participam do Filtro para usuario
For Lk1Next := 1 To Len(a15Dicionario)
				If Upper(AllTrim(a15Dicionario[Lk1Next][24]))	<> "S" 			// 07-BrowseFiltro
							Loop
				Endif			
			//															// Campo																					,Descrição																					,Tipo 																									,Tamanho																						, Decimal																																																								
			Aadd(aFieFilter,{a15Dicionario[Lk1Next][03]			,a15Dicionario[Lk1Next][17] 			,a15Dicionario[Lk1Next][13]				,a15Dicionario[Lk1Next][14]			,a15Dicionario[Lk1Next][15],"@!"})
Next Lk1Next

DBSelectArea("cAlias10TabResultado")		
dbGotop()


oBrowse := FWMBrowse():New()
oBrowse:SetAlias("cAlias10TabResultado")		
oBrowse:SetDescription(CIDFUNCPPB)

//oBrowse:SetAttach( .T. )
//oBrowse:SetOpenChart( .T. ) //Define se o gráfico virá aberto ou oculto no carregamento do browse

oBrowse:SetWalkthru(.F.)
oBrowse:SetAmbiente(.F.)
oBrowse:SetLocate()
oBrowse:DisableDetails()
oBrowse:DisableConfig()
oBrowse:SetUseFilter(.T.)
oBrowse:SetDBFFilter(.T.)
oBrowse:SetFieldFilter(aFieFilter)

//define as legendas
/*
oBrowse:AddLegend('Substr(PEDIDTIPO,1,1) ==  "N" ',"GREEN" 			,"Pedido Normal")
oBrowse:AddLegend('Substr(PEDIDTIPO,1,1) ==  "D" ',"RED" 					,"Pedido Devolucao Compra")
oBrowse:AddLegend('Substr(PEDIDTIPO,1,1) ==  "B" ',"YELLOW" 		,"Pedido Utiliza Fornecedor")
oBrowse:AddLegend('Substr(PEDIDTIPO,1,1) ==  "C" ',"ORANGE" 		,"Pedido Complem.Preco")
oBrowse:AddLegend('Substr(PEDIDTIPO,1,1) ==  "I" ',"BLUE" 				,"Pedido Complem.ICMS")
oBrowse:AddLegend('Substr(PEDIDTIPO,1,1) ==  "P" ',"GRAY" 				,"Pedido Complem.IPI")
*/

/*
São possíveis os seguintes valores:
GREEN – Para a cor Verde
RED – Para a cor Vermelha
YELLOW – Para a cor Amarela
ORANGE – Para a cor Laranja
BLUE – Para a cor Azul
GRAY – Para a cor Cinza
BROWN – Para a cor Marrom
BLACK – Para a cor Preta
PINK – Para a cor Rosa
WHITE – Para a cor Branca
*/

// Carrega campos padrão
For Lk1Next := 1 To Len(a15Dicionario)
				If Upper(AllTrim(a15Dicionario[Lk1Next][07]))	= "S" 			// 07-BrowseUso
							// 																	Titulo da coluna																																																																																																																																												,Code-Block de carga dos dados																																					,Tipo de dados																										,Picture																												,2=Direita																																					,Tamanho																												, Decimal																												,Permite Editar		,apos edição													,exibe imagem		,duplo clique												,edição (ReadVar)			,clique no header		,detalhes do Browse						,Opções de carga dos dados (Ex: 1=Sim, 2=n?o)																																																						
//							oBrowse:AddColumn({IIF(aPar010Sys[aScan( aPar010Sys,{|x|x[1]=="SYS1025"})][03]= .T.,a15Dicionario[Lk1Next][03]+"-"+a15Dicionario[Lk1Next][17] ,a15Dicionario[Lk1Next][17])						,	&("{|| cAlias10TabResultado->" + a15Dicionario[Lk1Next][03]  +"}")								,a15Dicionario[Lk1Next][13] 	 										,a15Dicionario[Lk1Next][16]								,IIF(a15Dicionario[Lk1Next][13]="C",1,2)								,a15Dicionario[Lk1Next][14]									,a15Dicionario[Lk1Next][15]										,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T., a15Dicionario[Lk1Next][20]	} )		
							oBrowse:AddColumn({a15Dicionario[Lk1Next][17]						,	&("{|| cAlias10TabResultado->" + a15Dicionario[Lk1Next][03]  +"}")								,a15Dicionario[Lk1Next][13] 	 										,a15Dicionario[Lk1Next][16]								,IIF(a15Dicionario[Lk1Next][13]="C",1,2)								,a15Dicionario[Lk1Next][14]									,a15Dicionario[Lk1Next][15]										,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T., a15Dicionario[Lk1Next][20]	} )		
				Endif
Next Lk1Next

oBrowse:Activate()
dBSelectArea('cAlias10TabResultado')
cAlias10TabResultado->(dbCloseArea())
IF TCCanOpen(cNomeTabelatemp)
	TCDelFile(cNomeTabelatemp)
Endif
dbSelectArea("SA1")
Return



/** ------------------------------------------------------------------------------------------
{Protheus.doc} 
Biblioteca de Funções do Modulo
Retorna Array com dicionario de dados da visão

@param: cXPar02																																																						// Caracter - Parametro Opcional da rotina. Uso em função do contexto.
@param: aXPar03																																																						// Array 			- Parametro Opcional da rotina. Uso em função do contexto.
@param: aXPar04																																																						// Array 			- Parametro Opcional da rotina. Uso em função do contexto.
@param: aXPar05																																																						// Array 			- Parametro Opcional da rotina. Uso em função do contexto.

	
@author: Prima - Paulo Melo
@since: 12/02/2019
@version:  KF2A
@Uso: Generic

------------------------------------------------------------------------------------------ **/
Static Function Fun201DicionarioRetorna()

Local nLko																										:= 0
Local nLkoNext																						:= 0
Local c09BrowserExibe															:= ""
LOcal a11cParamBoxUso															:= {}
LOcal n12Contador																			:= 500

a15Dicionario																							:= {}
					// Popula Dicionario de Dados
					//																					01-RESULTADO		 ,02-Nome Parametro					,03-Nome Parametro	Curto									,04-Tipo																																								,05-Tamanho																																								,06-Decimal																																								,07-Picture																																									,08-Descrição																																						,09-F3																																									,10-TipoRegParamBox		,11-COMBOBOX																																																																											,			12-RESERVADO						,13-RESERVADO															,14-RESERVADO								,15-RESERVADO																																																								
					//AADD(a15Dicionario,{		Nil											,Nil																			,aDic10Dicionario[nLko]										,GetSx3Cache(aDic10Dicionario[nLko]	,"X3_TIPO") ,GetSx3Cache(aDic10Dicionario[nLko],"X3_TAMANHO") 	,GetSx3Cache(aDic10Dicionario[nLko],"X3_DECIMAL") 	,GetSx3Cache(aDic10Dicionario[nLko]	,"X3_PICTURE") 	,GetSx3Cache(aDic10Dicionario[nLko],"X3_DESCRIC")		,GetSx3Cache(aDic10Dicionario[nLko],"X3_F3") 		, 1                  ,StrToKarr(GetSx3Cache(aDic10Dicionario[nLko],"X3_CBOX")    ,"; ")              	      ,NIL     													,NIL                       	,NIL   	          			, NIL }) 


//																			01-RESULTADO	,02-RESULTADO	,03-CampoDataBase,04-DataBaseUso,05-ParamBoxUso,06-ParamBoxOrdem,07-BrowseUso,08-BrowseOrdem,09-CampoGrupo,10-CampoPasta,11-PodeAlterar,12-PodeVisualizar,13 04-Tipo																																									,14/05-Tamanho																																					,15/06-Decimal																																					,16/07-Picture																																						,17/08-Descrição																																				,18/09-F3																																						,19/10-AUTOFIL					,20/11-COMBOBOX																																																																										,21-1-Get 2-Cbox			,22-Cbox Tamanho     ,23-REGRA CAMPO RESULTADO GRAVAR                                                           ,24-BrowserFiltro    ,25-RESERVADO        ,26-RESERVADO        ,27-RESERVADO        ,28-RESERVADO        ,29-RESERVADO        ,30-RESERVADO        ,31-RESERVADO        


//	// 															01-RESULTADO	,02-RESULTADO	,03-CampoDataBase,04-DataBaseUso,05-ParamBoxUso,06-ParamBoxOrdem,07-BrowseUso,08-BrowseOrdem,09-CampoGrupo,10-CampoPasta,11-PodeAlterar,12-PodeVisualizar,13 04-Tipo																																									,14/05-Tamanho																																					,15/06-Decimal																																					,16/07-Picture																																						,17/08-Descrição																																				,18/09-F3																																						,19/10-AUTOFIL							,20/11-COMBOBOX																																																																								,21-1-Get 2-Cbox			,22-Cbox Tamanho     ,23-REGRA CAMPO RESULTADO GRAVAR                                                           ,24-BrowserFiltro    ,25-RESERVADO        ,26-RESERVADO        ,27-RESERVADO        ,28-RESERVADO        ,29-RESERVADO        ,30-RESERVADO        ,31-RESERVADO        
AADD(a15Dicionario,{		NIL 								,""  									,"CB1_DESC"						,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_DESC"	,"X3_TIPO") 																	,GetSx3Cache("B1_DESC","X3_TAMANHO")     										,GetSx3Cache("B1_DESC","X3_DECIMAL")															,GetSx3Cache("B1_DESC","X3_PICTURE")																,"Descrição Produto"   																													,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"SB1->B1_DESC"																																																																												,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"CB1_COD"							,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_COD"	,"X3_TIPO") 																		,GetSx3Cache("B1_COD","X3_TAMANHO")     											,GetSx3Cache("B1_COD","X3_DECIMAL")																,GetSx3Cache("B1_COD","X3_PICTURE")																	,"Codigo Produto"   																						   							,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"SB1->B1_COD"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"CB1_POSIPI"				,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_POSIPI"	,"X3_TIPO") 															,GetSx3Cache("B1_POSIPI","X3_TAMANHO")     								,GetSx3Cache("B1_POSIPI","X3_DECIMAL")													,GetSx3Cache("B1_POSIPI","X3_PICTURE")														,"NCM" 	      			  	      			  	      			  	      		,GetSx3Cache("B1_POSIPI","X3_F3")    							 		, "N"                ,	  																																																																																			,"1"															,NIL																	,"SB1->B1_POSIPI"																																																																										,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"CG1_COD"							,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("G1_COD"	,"X3_TIPO") 																		,GetSx3Cache("G1_COD","X3_TAMANHO")     											,GetSx3Cache("G1_COD","X3_DECIMAL")																,GetSx3Cache("G1_COD","X3_PICTURE")																	,"Produto Incentivado"   																											,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,""																																																																																								,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"FABDIST"			 			,"S"       				,"N"           ,"001" 										,"S"      			,"0001" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C"																																																,050																																 					 								,000																																 														,""																																	 															,"Fabricante/Distrib"																												 		,""																									 																		, "N"                ,{}  																																																																																		,"1"															,NIL																	,""																																																																																								,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		})                                                                  
AADD(a15Dicionario,{		NIL 								,""  									,"CNPJFADI"						,"S"       				,"N"           ,"001" 										,"S"      			,"0001" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C"																																																,050																																 					 								,000																																 														,""																																	 															,"CNPJ Fabricante/Distrib"																										,""																									 																		, "N"                ,{}  																																																																																		,"1"															,NIL																	,""																																																																																								,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		})                                                                  
AADD(a15Dicionario,{		NIL 								,""  									,"CB9_QINI"						,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B9_QINI"	,"X3_TIPO") 																	,GetSx3Cache("B9_QINI","X3_TAMANHO")     										,GetSx3Cache("B9_QINI","X3_DECIMAL")															,GetSx3Cache("B9_QINI","X3_PICTURE")																,"Quantidade"   																						   											,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,""																																																																																					  	,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"CB1_UM"								,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_UM"	,"X3_TIPO") 																			,GetSx3Cache("B1_UM","X3_TAMANHO")     												,GetSx3Cache("B1_UM","X3_DECIMAL")																	,GetSx3Cache("B1_UM","X3_PICTURE")																		,"Unidade Medida"   																						   							,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"SB1->B1_UM"																																																																														,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"CB2_CM1"							,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B2_CM1"	,"X3_TIPO") 																		,GetSx3Cache("B2_CM1","X3_TAMANHO")     											,GetSx3Cache("B2_CM1","X3_DECIMAL")																,GetSx3Cache("B2_CM1","X3_PICTURE")																	,"Valor Unitario R$"   																						   				,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,""																																																																																			   		,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"CB9_VINI1"					,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B9_VINI1"	,"X3_TIPO") 																,GetSx3Cache("B9_VINI1","X3_TAMANHO")     									,GetSx3Cache("B9_VINI1","X3_DECIMAL")														,GetSx3Cache("B9_VINI1","X3_PICTURE")															,"Valor Total R$"   																						   							,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,""																																																																																					  	,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"NUPAGINV"						,"S"       				,"N"           ,"001" 										,"S"      			,"0001" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C"																																																,003																																 					 								,000																																 														,""																																	 															,"Pagina Inventario"																																,""																									 																		, "N"                ,{}  																																																																																		,"1"															,NIL																	,""																																																																																								,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		})                                                                  
AADD(a15Dicionario,{		NIL 								,""  									,"CIDFUNCPPB"				,"S"       				,"S"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C" 																																															,040     									     										     													,000																																													  ,""																																																	,"PARAMETRO IDENTIFICAÇÃO" 				 																				,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"M->CIDFUNCPPB"																																																																											,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"B1_TIPO"							,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_TIPO"	,"X3_TIPO") 																		,GetSx3Cache("B1_TIPO","X3_TAMANHO")     									,GetSx3Cache("B1_TIPO","X3_DECIMAL")															,GetSx3Cache("B1_TIPO","X3_PICTURE")																,GetSx3Cache("B1_TIPO","X3_DESCRIC")																,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"SB1->B1_TIPO"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"B1_GRUPO"						,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_GRUPO"	,"X3_TIPO") 																	,GetSx3Cache("B1_GRUPO","X3_TAMANHO")     			 				,GetSx3Cache("B1_GRUPO","X3_DECIMAL")														,GetSx3Cache("B1_GRUPO","X3_PICTURE")															,GetSx3Cache("B1_GRUPO","X3_DESCRIC")			         			,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"SB1->B1_GRUPO"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"B1_PICM	"						,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_PICM"	,"X3_TIPO") 																 	,GetSx3Cache("B1_PICM","X3_TAMANHO")     			 			 	,GetSx3Cache("B1_PICM","X3_DECIMAL")												 		,GetSx3Cache("B1_PICM","X3_PICTURE")													 		,GetSx3Cache("B1_PICM","X3_DESCRIC")			         	 		,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"SB1->B1_PICM"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"B1_IPI	"				 		,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_IPI"	,"X3_TIPO") 																  	,GetSx3Cache("B1_IPI","X3_TAMANHO")     			 			  	,GetSx3Cache("B1_IPI","X3_DECIMAL")												  		,GetSx3Cache("B1_IPI","X3_PICTURE")													 		,GetSx3Cache("B1_IPI","X3_DESCRIC")			         	 	  	,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"SB1->B1_IPI"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"DPPB03B3"						,"S"       				,"S"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B9_DATA"	,"X3_TIPO") 																	,GetSx3Cache("B9_DATA","X3_TAMANHO")     										,GetSx3Cache("B9_DATA","X3_DECIMAL")															,GetSx3Cache("B9_DATA","X3_PICTURE")												 			,"PARAMETRO Data Fechamento"  																						,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"M->dPPB03B3"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"CPPB03B1"						,"S"       				,"S"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C" 																																															,050     									     										     													,000																																													  ,""																																																	,"PARAMETRO Tipos de material"  																				,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"M->CPPB03B1"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"CPPB03B2"						,"S"       				,"S"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C" 																																															,050     									     										     													,000																																													  ,""																																																	,"PARAMETRO Armazens"  																													,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"M->cPPB03B2"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 


// Carrega campos para uso ParamBox
//	// 																		01-RESULTADO	,02-RESULTADO	,03-CampoDataBase,04-DataBaseUso,05-ParamBoxUso,06-ParamBoxOrdem,07-BrowseUso,08-BrowseOrdem,09-CampoGrupo,10-CampoPasta,11-PodeAlterar,12-PodeVisualizar,13 04-Tipo																																									,14/05-Tamanho																																					,15/06-Decimal																																					,16/07-Picture																																						,17/08-Descrição																																				,18/09-F3																																						,19/10-AUTOFIL							,20/11-COMBOBOX																																																																								,21-1-Get 2-Cbox			,22-Cbox Tamanho     ,23-REGRA CAMPO RESULTADO GRAVAR                                                           ,24-BrowserFiltro    ,25-RESERVADO        ,26-RESERVADO        ,27-RESERVADO        ,28-RESERVADO        ,29-RESERVADO        ,30-RESERVADO        ,31-RESERVADO        
// AADD(a15Dicionario,{		NIL 								,""  									,"PPBANO"								,"N"       				,"S"           ,"001" 										,"N"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C"																																																,004																																 														,000																																 														,NIL																																	 														,"Ano"																																														,NIL																									 																	, "N"                ,  									  									  									  									  									  																													,"1"															,100  															,																																																																																										,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 

// Verifica se campo existr no dicionario de dados Caso Ativo 19-AUTOFIL
dbSelectArea("SX3")
dbSetOrder(2)
dbGotop()
For nLko := 1 To Len(a15Dicionario)
				If Upper(AllTrim(a15Dicionario[nLko][04])) = "S"  .AND. Upper(AllTrim(a15Dicionario[nLko][19])) = "S"					// 19-AUTOFIL
							// Verifica se campo existe no dicionario de dados
							dbSelectArea("SX3")
							dbSetOrder(2)
							dbGotop()
							If !dbSeek(a15Dicionario[nLko][03])
										MsgStop("O Campo " + a15Dicionario[nLko][03] + " Não existe no dicionario de dados. Sera desconsiderado")	
										a15Dicionario[nLko][04] 	:=	"N"	 // 04-DataBaseUso
										a15Dicionario[nLko][07] 	:=	"N"	 // 07-BrowseUso
							Endif			
				Endif			
Next nLko
dbSelectArea("SX3")
dbSetOrder(1)
dbGotop()

// Carrega conteudo para campos:
// 13-Tipo
// 14-Tamanho
//	15-Decimal	 
// 16-Picture
// 17-Descrição
For nLko := 1 To Len(a15Dicionario)
				If Upper(AllTrim(a15Dicionario[nLko][19])) = "S"											// 19-AUTOFIL
       a15Dicionario[nLko][13] 	:= GetSx3Cache(a15Dicionario[nLko][03]						,"X3_TIPO")	     			// 13-Tipo
       a15Dicionario[nLko][14] 	:= GetSx3Cache(a15Dicionario[nLko][03]						,"X3_TAMANHO")	     // 14-Tamanho
       a15Dicionario[nLko][15] 	:= GetSx3Cache(a15Dicionario[nLko][03]						,"X3_DECIMAL")	     //	15-Decimal	 
       a15Dicionario[nLko][16] 	:= GetSx3Cache(a15Dicionario[nLko][03]						,"X3_PICTURE")	     // 16-Picture
       a15Dicionario[nLko][17] 	:= GetSx3Cache(a15Dicionario[nLko][03]						,"X3_DESCRIC")	     // 17-Descrição
				Endif			
Next nLko


// Reseta posições 07-BrowseUso,08-BrowseOrdem
n12Contador		:= 0
For nLko := 1 To Len(a15Dicionario)
				If Upper(AllTrim(a15Dicionario[nLko][07])) = "S"											// 07-BrowseUso
							n12Contador		:= n12Contador + 20
							a15Dicionario[nLko][08] := StrZero(n12Contador,4) 					// 08-BrowseOrdem
				Endif			
Next nLko

// Reseta posições de 05-ParamBoxUso,06-ParamBoxOrdem
n12Contador		:= 0
For nLko := 1 To Len(a15Dicionario)
				If Upper(AllTrim(a15Dicionario[nLko][05])) = "S"											// 05-ParamBoxUso
							n12Contador		:= n12Contador + 20
							a15Dicionario[nLko][06] := StrZero(n12Contador,4) 					// 06-ParamBoxOrdem	
				Endif			
Next nLko

Return(a15Dicionario)














					
/*/{Protheus.doc} 
WorkView - Tabela temporaria.
Gera Critica para registros processados tabela temporaria
          
@param: Nil
@author    Prima projetos
@version   1.1
@since     29/09/2017
@Uso: 
/*/

Static Function Fun260GeraCritica()


Return()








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

//ADD OPTION aRotina Title 'Visualizar' 											Action 'VIEWDEF.PPB03B' 				OPERATION 2 ACCESS 0
//ADD OPTION aRotina Title 'Incluir' 												Action 'VIEWDEF.PPB03B' 				OPERATION 3 ACCESS 0
//ADD OPTION aRotina Title 'Alterar' 												Action 'VIEWDEF.PPB03B' 				OPERATION 4 ACCESS 0
//ADD OPTION aRotina Title 'Excluir' 												Action 'VIEWDEF.PPB03B' 				OPERATION 5 ACCESS 0
ADD OPTION aRotina Title 'Imprimir' 													Action 'VIEWDEF.PPB03B' 				OPERATION 8 ACCESS 0
//ADD OPTION aRotina Title 'Copiar' 													Action 'VIEWDEF.PPB03B' 				OPERATION 9 ACCESS 0
Return aRotina         



















					
//-------------------------------------------------------------------
/*/{Protheus.doc} 
          
@param: Nil
@author    Prima projetos
@version   1.1
@since: 12/02/2019
@Uso: 
/*/
//-------------------------------------------------------------------

Static Function Fun233TotalizaSB9()

Local Lk1Next										:= 0
Local aPRIA001									:= {}
Local cDestino									:= ""
Local cOrigem										:= ""
Local cQuery1 										:= ""					

nB9QINI		              := 0  			// Somatoria Qtde inicial no mes      
nB9VINI1	              := 0  			// Somatoria Sal.ini.do mes em valor  

dBSelectArea('cAlias10TabResultado')
dbGotop()
While !Eof()					
						nB9QINI		              := 0  			// Somatoria Qtde inicial no mes      
						nB9VINI1	              := 0  			// Somatoria Sal.ini.do mes em valor  

						cQuery1 :="SELECT SB9.B9_COD , SB9.B9_DATA   , SB9.B9_QINI , SB9.B9_VINI1 , SB9.B9_LOCAL  "
						cQuery1 := cQuery1 + "  FROM "
						cQuery1 := cQuery1 + RetSqlName("SB9") + " SB9 "
						cQuery1 := cQuery1 + "  WHERE   SB9.B9_FILIAL = '" +XFILIAL("SB9") + "'  "
						cQuery1 := cQuery1 + "  AND   SB9.D_E_L_E_T_ <>'*' "

						// Trata Filtro por codigo Material  - cSB1UseCodigo
						cQuery1 := cQuery1 + "  AND   SB9.B9_COD ='"   + cAlias10TabResultado->CB1_COD + "' "
						cQuery1 := cQuery1 + "  AND   SB9.B9_DATA = '" + DTOS(cAlias10TabResultado->DPPB03B3) + "' "
						cQuery1:=ChangeQuery(cQuery1)
						TCQUERY cQuery1 ALIAS cQuery1 NEW

						dBSelectArea('cQuery1')
						dbGotop()
						While !eof()
												// Valida Armazens para PROCESSAMENTO
												If !Empty(cPPB03B2)
															If !AllTRim(cQuery1->B9_LOCAL) $ cPPB03B2
																		dBSelectArea('cQuery1')
																		dbSkip()
																		Loop
															Endif
												Endif
												nB9QINI		              := nB9QINI 	+ cQuery1->B9_QINI  			// Somatoria Qtde inicial no mes      
												nB9VINI1	              := nB9VINI1 + cQuery1->B9_VINI1  			// Somatoria Sal.ini.do mes em valor  

												dBSelectArea('cQuery1')
												dbSkip()
						Enddo
						dBSelectArea('cAlias10TabResultado')
						Reclock("cAlias10TabResultado",.F.)
						cAlias10TabResultado->CB9_QINI				:= nB9QINI
						cAlias10TabResultado->CB9_VINI1			:= nB9VINI1																		
						cAlias10TabResultado->CB2_CM1					:= nB9VINI1 / nB9QINI
						MsUnlock()
						dBSelectArea('cQuery1')
						cQuery1->(dbCloseArea())
						
						dBSelectArea('cAlias10TabResultado')
						dbSkip()
Enddo
Return()

