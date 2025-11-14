#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"


User Function PPB03A()

Local aArea   																						:= GetArea()
Local lRetorno																						:= .F.
Local nLko																										:= 0	



Private aPar010Sys																			:= {}
Private cNomeTabelatemp													:= ""				// sera utilizada para gurdar nome real da tabela cAlias10TabResultado para efeito de exclusão
Private	a15Dicionario															:= {}				// Dicionario de Dados da Função. Informa detalhes do campo
Private nQtdocorrencia														:= 0	
Private lRetorno01																	:= .T.				// Ira sinalizar se encontros registros em processos de saida. Não encontrando considere que a tabela temporaria esta fechada
Private lRetorno02																	:= .T.				// Ira sinalizar se encontros registros em processos de Entrada. Não encontrando considere que a tabela temporaria esta fechada
Private a30PROCESSO_PARAMETRO							:= {}				// Ira carregar PARAMETROS DO PROCESSO	

Private cZ9PPBA10	:= "" 	  //  OK-Códigos Produto Incentivado
Private cZ9PPBA14	:= "" 	  //  OK-Modelos
Private cZ9PPBA16	:= "" 	  //  OK-PPB Classe
Private cZ9PPBA18	:= ""    //  Classe Descrição   / POSICIONE("SX5",1,xFILIAL("SX5")+"70" +SZ9->Z9_PPBA16,"X5_DESCRI")              '
Private cZ9PPBA20	:= "" 	  //  OK-Portaria PPB
Private cZ9PPBA22	:= "" 	  //  OK-Codigo insumo exigido
Private cZ9PPBA26	:= "" 	  //  OK-Código do  Serviço
Private dZ9PPBA30	:= Nil   //  OK-Data Inicio
Private dZ9PPBA32	:= NIL   //  OK-Data Fim						

Private CIDFUNCPPB																		:= "PPB03A-PPB_Tab3_Produto/Insumo_Estoque v_4"

Private cFABDIST																				:= ""  
Private cCNPJFAD																			:= ""

//                                   		123456																																
Private N12CONTA																				:= 100000
Private N12SEQUE 																			:= 100000
Private c12SEQUE 																			:= 1 // 1-Gera novo registro filho  2-Inclui no mesmo campo

Private cPPB03A0			    :=   ""     //  NFE-Codigos de material a ser considerado           
Private cPPB03A1			    :=   ""     //  NFE-Tipos de material a ser considerado           
Private cPPB03A2       :=   ""     //  NFE-Grupos de material a ser considerado          
Private cPPB03A3       :=   ""     //  NFE-Armazens a ser considerado                    
Private dPPB03A4       :=   NIL    //  NFE-Data Inicio Movimento                         
Private dPPB03A5       :=   NIL    //  NFE-Data Fim Movimento                            
Private cPPB03A6       :=   ""     //  NFE-CFOP a ser considerada                        
Private cPPB03A7       :=   ""     //  NFE-TES  a ser considerada                        
Private cPPB03A8       :=   ""     //  NFE-Fornecedor/Cliente/Loja a ser considerado     
Private cPPB03A9       :=   ""     //  NFE-CFOP A SER DESCONSIDERADA                        
Private cPPB03AA       :=   ""     //  NFE-TIPO A SER DESCONSIDERADA                        
Private cPPB03AB       :=   ""     //  NFE-GRUPOS A SER DESCONSIDERADA                        
Private cPPB03AC       :=   ""     //  NFE-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     

Private cPPB03B0			    :=   ""     //  NFS-Codigos de material a ser considerado           
Private cPPB03B1       :=   ""     //  NFS-Tipos de material a ser considerado           
Private cPPB03B2       :=   ""     //  NFS-Grupos de material a ser considerado          
Private cPPB03B3       :=   ""     //  NFS-Armazens a ser considerado                    
Private dPPB03B4       :=   NIL    //  NFS-Data Inicio Movimento                         
Private dPPB03B5       :=   NIL    //  NFS-Data Fim Movimento                            
Private cPPB03B6       :=   ""     //  NFS-CFOP a ser considerada                        
Private cPPB03B7       :=   ""     //  NFS-TES  a ser considerada                        
Private cPPB03B8       :=   ""     //  NFS-Fornecedor/Cliente/Loja a ser considerado     
Private cPPB03B9       :=   ""     //  NFS-CFOP A SER DESCONSIDERADA                        
Private cPPB03BA       :=   ""     //  NFS-TIPO A SER DESCONSIDERADA                        
Private cPPB03BB       :=   ""     //  NFS-GRUPOS A SER DESCONSIDERADA                        
Private cPPB03BC       :=   ""     //  NFS-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     

Private cPPB03C0			    :=   ""     //  SFT-Codigos de material a ser considerado           
Private cPPB03C1       :=   ""     //  SFT-Tipos de material a ser considerado           
Private cPPB03C2       :=   ""     //  SFT-Grupos de material a ser considerado          
Private cPPB03C3       :=   ""     //  SFT-Armazens a ser considerado                    
Private dPPB03C4       :=   NIL    //  SFT-Data Inicio Movimento                         
Private dPPB03C5       :=   NIL    //  SFT-Data Fim Movimento                            
Private cPPB03C6       :=   ""     //  SFT-CFOP a ser considerada                        
Private cPPB03C7       :=   ""     //  SFT-TES  a ser considerada                        
Private cPPB03C8       :=   ""     //  SFT-Fornecedor/Cliente/Loja a ser considerado     
Private cPPB03C9       :=   ""     //  SFT-CFOP A SER DESCONSIDERADA                        
Private cPPB03CA       :=   ""     //  SFT-TIPO A SER DESCONSIDERADA                        
Private cPPB03CB       :=   ""     //  SFT-GRUPOS A SER DESCONSIDERADA                        
Private cPPB03CC       :=   ""     //  SFT-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     

Private cPPB03D0			    :=   ""     //  SB9-Codigos de material a ser considerado           
Private cPPB03D1       :=   ""     //  SB9-Tipos de material a ser considerado           
Private cPPB03D2       :=   ""     //  SB9-Grupos de material a ser considerado          
Private cPPB03D3       :=   ""     //  SB9-Armazens a ser considerado                    
Private dPPB03D4       :=   NIL    //  SB9-Data Inicio Movimento                         
Private dPPB03D5       :=   NIL    //  SB9-Data Fim Movimento                            
Private cPPB03D6       :=   ""     //  SB9-CFOP a ser considerada                        
Private cPPB03D7       :=   ""     //  SB9-TES  a ser considerada                        
Private cPPB03D8       :=   ""     //  SB9-Fornecedor/Cliente/Loja a ser considerado     
Private cPPB03D9       :=   ""     //  SB9-CFOP A SER DESCONSIDERADA                        
Private cPPB03DA       :=   ""     //  SB9-TIPO A SER DESCONSIDERADA                        
Private cPPB03DB       :=   ""     //  SB9-GRUPOS A SER DESCONSIDERADA                        
Private cPPB03DC       :=   ""     //  SB9-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     




cPPB03A0			     :=  Upper(AllTrim(GETMV("MV_PPB03A0")))          //  NFE-Codigos de material a ser considerado           
cPPB03A1			     :=  Upper(AllTrim(GETMV("MV_PPB03A1")))          //  NFE-Tipos de material a ser considerado           
cPPB03A2        :=  Upper(AllTrim(GETMV("MV_PPB03A2")))          //  NFE-Grupos de material a ser considerado          
cPPB03A3        :=  Upper(AllTrim(GETMV("MV_PPB03A3")))          //  NFE-Armazens a ser considerado                    
dPPB03A4        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB03A4"))))    //  NFE-Data Inicio Movimento                         
dPPB03A5        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB03A5"))))    //  NFE-Data Fim Movimento                            
cPPB03A6        :=  Upper(AllTrim(GETMV("MV_PPB03A6")))          //  NFE-CFOP a ser considerada                        
cPPB03A7        :=  Upper(AllTrim(GETMV("MV_PPB03A7")))          //  NFE-TES  a ser considerada                        
cPPB03A8        :=  Upper(AllTrim(GETMV("MV_PPB03A8")))          //  NFE-Fornecedor/Cliente/Loja a ser considerado     
cPPB03A9        :=  Upper(AllTrim(GETMV("MV_PPB03A9")))          //  NFE-CFOP A SER DESCONSIDERADA                        
cPPB03AA        :=  Upper(AllTrim(GETMV("MV_PPB03AA")))          //  NFE-TIPO A SER DESCONSIDERADA                        
cPPB03AB        :=  Upper(AllTrim(GETMV("MV_PPB03AB")))          //  NFE-GRUPOS A SER DESCONSIDERADA                        
cPPB03AC        :=  Upper(AllTrim(GETMV("MV_PPB03AC")))          //  NFE-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     

cPPB03B0			     :=  Upper(AllTrim(GETMV("MV_PPB03B0")))          //  NFS-Codigos de material a ser considerado           
cPPB03B1        :=  Upper(AllTrim(GETMV("MV_PPB03B1")))          //  NFS-Tipos de material a ser considerado           
cPPB03B2        :=  Upper(AllTrim(GETMV("MV_PPB03B2")))          //  NFS-Grupos de material a ser considerado          
cPPB03B3        :=  Upper(AllTrim(GETMV("MV_PPB03B3")))          //  NFS-Armazens a ser considerado                    
dPPB03B4        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB03B4"))))    //  NFS-Data Inicio Movimento                         
dPPB03B5        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB03B5"))))    //  NFS-Data Fim Movimento                            
cPPB03B6        :=  Upper(AllTrim(GETMV("MV_PPB03B6")))          //  NFS-CFOP a ser considerada                        
cPPB03B7        :=  Upper(AllTrim(GETMV("MV_PPB03B7")))          //  NFS-TES  a ser considerada                        
cPPB03B8        :=  Upper(AllTrim(GETMV("MV_PPB03B8")))          //  NFS-Fornecedor/Cliente/Loja a ser considerado     
cPPB03B9        :=  Upper(AllTrim(GETMV("MV_PPB03B9")))          //  NFS-CFOP A SER DESCONSIDERADA                        
cPPB03BA        :=  Upper(AllTrim(GETMV("MV_PPB03BA")))          //  NFS-TIPO A SER DESCONSIDERADA                        
cPPB03BB        :=  Upper(AllTrim(GETMV("MV_PPB03BB")))          //  NFS-GRUPOS A SER DESCONSIDERADA                        
cPPB03BC        :=  Upper(AllTrim(GETMV("MV_PPB03BC")))          //  NFS-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     

cPPB03C0			     :=  Upper(AllTrim(GETMV("MV_PPB03C0")))          //  SFT-Codigos de material a ser considerado           
cPPB03C1        :=  Upper(AllTrim(GETMV("MV_PPB03C1")))          //  SFT-Tipos de material a ser considerado           
cPPB03C2        :=  Upper(AllTrim(GETMV("MV_PPB03C2")))          //  SFT-Grupos de material a ser considerado          
cPPB03C3        :=  Upper(AllTrim(GETMV("MV_PPB03C3")))          //  SFT-Armazens a ser considerado                    
dPPB03C4        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB03C4"))))    //  SFT-Data Inicio Movimento                         
dPPB03C5        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB03C5"))))    //  SFT-Data Fim Movimento                            
cPPB03C6        :=  Upper(AllTrim(GETMV("MV_PPB03C6")))          //  SFT-CFOP a ser considerada                        
cPPB03C7        :=  Upper(AllTrim(GETMV("MV_PPB03C7")))          //  SFT-TES  a ser considerada                        
cPPB03C8        :=  Upper(AllTrim(GETMV("MV_PPB03C8")))          //  SFT-Fornecedor/Cliente/Loja a ser considerado     
cPPB03C9        :=  Upper(AllTrim(GETMV("MV_PPB03C9")))          //  SFT-CFOP A SER DESCONSIDERADA                        
cPPB03CA        :=  Upper(AllTrim(GETMV("MV_PPB03CA")))          //  SFT-TIPO A SER DESCONSIDERADA                        
cPPB03CB        :=  Upper(AllTrim(GETMV("MV_PPB03CB")))          //  SFT-GRUPOS A SER DESCONSIDERADA                        
cPPB03CC        :=  Upper(AllTrim(GETMV("MV_PPB03CC")))          //  SFT-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     

cPPB03D0			     :=  Upper(AllTrim(GETMV("MV_PPB03D0")))          //  SB9-Codigos de material a ser considerado           
cPPB03D1        :=  Upper(AllTrim(GETMV("MV_PPB03D1")))          //  SB9-Tipos de material a ser considerado           
cPPB03D2        :=  Upper(AllTrim(GETMV("MV_PPB03D2")))          //  SB9-Grupos de material a ser considerado          
cPPB03D3        :=  Upper(AllTrim(GETMV("MV_PPB03D3")))          //  SB9-Armazens a ser considerado                    
dPPB03D4        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB03D4"))))   	//  SB9-Data Inicio Movimento                         
dPPB03D5        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB03D5"))))    //  SB9-Data Fim Movimento                            
cPPB03D6        :=  Upper(AllTrim(GETMV("MV_PPB03D6")))          //  SB9-CFOP a ser considerada                        
cPPB03D7        :=  Upper(AllTrim(GETMV("MV_PPB03D7")))          //  SB9-TES  a ser considerada                        
cPPB03D8        :=  Upper(AllTrim(GETMV("MV_PPB03D8")))          //  SB9-Fornecedor/Cliente/Loja a ser considerado     
cPPB03D9        :=  Upper(AllTrim(GETMV("MV_PPB03D9")))          //  SB9-CFOP A SER DESCONSIDERADA                        
cPPB03DA        :=  Upper(AllTrim(GETMV("MV_PPB03DA")))          //  SB9-TIPO A SER DESCONSIDERADA                        
cPPB03DB        :=  Upper(AllTrim(GETMV("MV_PPB03DB")))          //  SB9-GRUPOS A SER DESCONSIDERADA                        
cPPB03DC        :=  Upper(AllTrim(GETMV("MV_PPB03DC")))          //  SB9-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     


/////////////////////////////////////////////////
// Carrega Popula Dicionario de Dados										//																																																																															//
/////////////////////////////////////////////////
a15Dicionario	:= Fun201DicionarioRetorna()

dbSelectArea("SZQ")
dbGotop()



/////////////////////////////////////////////////////////////////////////
// GERA ESTRUTURA TABELA DE RESULTADO BASESEADA NO DICIONARIO DE DADOS // 
////////////////////////////////////////////////////////////////////////
FwMsgRun( ,{|| lRetorno	:= Fun220CriaTabResultado() }, ,"Geração de area de trabalho " + substr(cUsuario,7,15) )	


/////////////////////////////////////////////////////////////////////////
// TOTALIZA OCORRENCIA DO MATERIAL EM SB9																														//
/////////////////////////////////////////////////////////////////////////
FwMsgRun( ,{|| lRetorno	:= F233ASB9CargaSaldo("") }, ,"Saldos Fechamento Carga  " + substr(cUsuario,7,15) )	

FwMsgRun( ,{|| lRetorno	:= F233BSB9Complementa("") }, ,"Complementa cadastro  " + substr(cUsuario,7,15) )	
FwMsgRun( ,{|| lRetorno	:= F233CSB9ProdIncentivado("") }, ,"Códigos Produto Incentivado " + substr(cUsuario,7,15) )	// szq passou aqui e resolveu




FwMsgRun( ,{|| lRetorno	:= F233DSB9FabCNPJ("") }, ,"Fabricante/Distrib  " + substr(cUsuario,7,15) )	

FwMsgRun( ,{|| lRetorno	:= F233ESB9AjusteFinal("") }, ,"Ajustes Finais" + substr(cUsuario,7,15) )	

///////////////////////////////////////////////////////////////////////////////////////////
// APRESENTA RESULTADO FINAL DO PROCESSAMENTO																														            	 //
///////////////////////////////////////////////////////////////////////////////////////////
FwMsgRun( ,{|| Fun240BrowserExibeResultado() }, , 	"Apresenta Resultado.... " + substr(cUsuario,7,15) )



RestArea( aArea )
Return()





	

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
cChave := "PPBPRD090"
cAlias10TabResultado->(DbCreateIndex(cNomeArq, cChave,{|| &cChave},.F.))
Return Nil

					
					
					
					
					


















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


//////////////////////////////////////////////////////////////////////////////////////
// TRATA ORDEM DE EXIBIÇÃO DO RESULTADO																																													//
//////////////////////////////////////////////////////////////////////////////////////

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


dbSelectArea("SZQ")

dbSelectArea("SA1")
Return



/** ------------------------------------------------------------------------------------------
{Protheus.doc} 
Biblioteca de Funções do Modulo
Retorna Array com dicionario de dados da visão

SB1->B1_PPB10 	:= "3"		// 1=Não Participa PPB;2=Produto Incentivado;3=Insumo Incentivado                                                                  
SB1->B1_PPB12		:= Upper(AllTrim(SZ8->Z8_MODELO))
SB1->B1_PPB13		:= Substr(aCampos[Lk1Next][01],1,1)     // A=Conjunto;B=Placas;C=Impressoras;D=Monitor
	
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

//                                123456																																
// N12CONTA																				:= 100000
// N12SEQUE 																			:= 100000
// c12SEQUE 																			:= 1 // 1-Gera novo registro filho  2-Inclui no mesmo campo



a15Dicionario																							:= {}
					// Popula Dicionario de Dados
					//																					01-RESULTADO		 ,02-Nome Parametro					,03-Nome Parametro	Curto									,04-Tipo																																								,05-Tamanho																																								,06-Decimal																																								,07-Picture																																									,08-Descrição																																						,09-F3																																									,10-TipoRegParamBox		,11-COMBOBOX																																																																											,			12-RESERVADO						,13-RESERVADO															,14-RESERVADO								,15-RESERVADO																																																								
					//AADD(a15Dicionario,{		Nil											,Nil																			,aDic10Dicionario[nLko]										,GetSx3Cache(aDic10Dicionario[nLko]	,"X3_TIPO") ,GetSx3Cache(aDic10Dicionario[nLko],"X3_TAMANHO") 	,GetSx3Cache(aDic10Dicionario[nLko],"X3_DECIMAL") 	,GetSx3Cache(aDic10Dicionario[nLko]	,"X3_PICTURE") 	,GetSx3Cache(aDic10Dicionario[nLko],"X3_DESCRIC")		,GetSx3Cache(aDic10Dicionario[nLko],"X3_F3") 		, 1                  ,StrToKarr(GetSx3Cache(aDic10Dicionario[nLko],"X3_CBOX")    ,"; ")              	      ,NIL     													,NIL                       	,NIL   	          			, NIL }) 


//																			01-RESULTADO	,02-RESULTADO	,03-CampoDataBase,04-DataBaseUso,05-ParamBoxUso,06-ParamBoxOrdem,07-BrowseUso,08-BrowseOrdem,09-CampoGrupo,10-CampoPasta,11-PodeAlterar,12-PodeVisualizar,13 04-Tipo																																									,14/05-Tamanho																																					,15/06-Decimal																																					,16/07-Picture																																						,17/08-Descrição																																				,18/09-F3																																						,19/10-AUTOFIL					,20/11-COMBOBOX																																																																										,21-1-Get 2-Cbox			,22-Cbox Tamanho     ,23-REGRA CAMPO RESULTADO GRAVAR                                                           ,24-BrowserFiltro    ,25-RESERVADO        ,26-RESERVADO        ,27-RESERVADO        ,28-RESERVADO        ,29-RESERVADO        ,30-RESERVADO        ,31-RESERVADO        


//	// 															01-RESULTADO	,02-RESULTADO	,03-CampoDataBase,04-DataBaseUso,05-ParamBoxUso,06-ParamBoxOrdem,07-BrowseUso,08-BrowseOrdem,09-CampoGrupo,10-CampoPasta,11-PodeAlterar,12-PodeVisualizar,13 04-Tipo																																									,14/05-Tamanho																																					,15/06-Decimal																																					,16/07-Picture																																						,17/08-Descrição																																				,18/09-F3																																						,19/10-AUTOFIL							,20/11-COMBOBOX																																																																								,21-1-Get 2-Cbox			,22-Cbox Tamanho     ,23-REGRA CAMPO RESULTADO GRAVAR                                                           ,24-BrowserFiltro    ,25-RESERVADO        ,26-RESERVADO        ,27-RESERVADO        ,28-RESERVADO        ,29-RESERVADO        ,30-RESERVADO        ,31-RESERVADO        

//AADD(a15Dicionario,{		NIL 								,""  									,"N12CONTA"				 	,"S"       				,"S"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C" 																																															,006     									     										     													,000																																													  ,""																																																	,"CONTADOR"  																																						 ,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"M->cPPB03D3"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
//AADD(a15Dicionario,{		NIL 								,""  									,"N12SEQUE"				 	,"S"       				,"S"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C" 																																															,006     									     										     													,000																																													  ,""																																																	,"SEQUENCIAL"  																																				 ,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"M->cPPB03D3"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 


AADD(a15Dicionario,{		NIL 								,""  									,"PPBPRD110"						,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_DESC"	,"X3_TIPO") 																	,GetSx3Cache("B1_DESC","X3_TAMANHO")     										,GetSx3Cache("B1_DESC","X3_DECIMAL")															,GetSx3Cache("B1_DESC","X3_PICTURE")																,"Descrição Produto/Insumo"   																						,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"SB1->B1_DESC"																																																																												,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"PPBPRD090"							,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_COD"	,"X3_TIPO") 																		,GetSx3Cache("B1_COD","X3_TAMANHO")     											,GetSx3Cache("B1_COD","X3_DECIMAL")																,GetSx3Cache("B1_COD","X3_PICTURE")																	,"Codigo Produto/Insumo"   																						   ,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"SB1->B1_COD"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"PPBPRD100"				,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_POSIPI"	,"X3_TIPO") 															,GetSx3Cache("B1_POSIPI","X3_TAMANHO")     								,GetSx3Cache("B1_POSIPI","X3_DECIMAL")													,GetSx3Cache("B1_POSIPI","X3_PICTURE")														,"NCM" 	      			  	      			  	      			  	      		,GetSx3Cache("B1_POSIPI","X3_F3")    							 		, "N"                ,	  																																																																																			,"1"															,NIL																	,"SB1->B1_POSIPI"																																																																										,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 


AADD(a15Dicionario,{		NIL 								,""  									,"Z8CLASSED"			 			,"S"       				,"N"           ,"001" 										,"S"      			,"0001" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C"																																																,100																																 					 								,000																																 														,""																																	 															,"Produto Incentivado"																												 		,""																									 																		, "N"                ,{}  																																																																																		,"1"															,NIL																	,""																																																																																								,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		})                                                                  


AADD(a15Dicionario,{		NIL 								,""  									,"FABDIST"			 			,"S"       				,"N"           ,"001" 										,"S"      			,"0001" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C"																																																,100																																 					 								,000																																 														,""																																	 															,"Fabricante/Distrib"																												 		,""																									 																		, "N"                ,{}  																																																																																		,"1"															,NIL																	,""																																																																																								,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		})                                                                  
AADD(a15Dicionario,{		NIL 								,""  									,"CNPJFAD"						,"S"       				,"N"           ,"001" 										,"S"      			,"0001" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C"																																																,100																																 					 								,000																																 														,""																																	 															,"CNPJ Fabricante/Distrib"																										,""																									 																		, "N"                ,{}  																																																																																		,"1"															,NIL																	,""																																																																																								,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		})                                                                  
AADD(a15Dicionario,{		NIL 								,""  									,"CB9_QINI"						,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B9_QINI"	,"X3_TIPO") 																	,GetSx3Cache("B9_QINI","X3_TAMANHO")     										,GetSx3Cache("B9_QINI","X3_DECIMAL")															,GetSx3Cache("B9_QINI","X3_PICTURE")																,"Quantidade"   																						   											,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,""																																																																																					  	,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"CB1_UM"								,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_UM"	,"X3_TIPO") 																			,GetSx3Cache("B1_UM","X3_TAMANHO")     												,GetSx3Cache("B1_UM","X3_DECIMAL")																	,GetSx3Cache("B1_UM","X3_PICTURE")																		,"Unidade Medida"   																						   							,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"SB1->B1_UM"																																																																														,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"CB2_CM1"							,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B2_CM1"	,"X3_TIPO") 																		,GetSx3Cache("B2_CM1","X3_TAMANHO")     											,GetSx3Cache("B2_CM1","X3_DECIMAL")																,GetSx3Cache("B2_CM1","X3_PICTURE")																	,"Valor Unitario R$"   																						   				,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,""																																																																																			   		,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"CB9_VINI1"					,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B9_VINI1"	,"X3_TIPO") 																,GetSx3Cache("B9_VINI1","X3_TAMANHO")     									,GetSx3Cache("B9_VINI1","X3_DECIMAL")														,GetSx3Cache("B9_VINI1","X3_PICTURE")															,"Valor Total R$"   																						   							,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,""																																																																																					  	,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"NUPAGINV"						,"S"       				,"N"           ,"001" 										,"S"      			,"0001" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C"																																																,010																																 					 								,000																																 														,""																																	 															,"Pagina Inventario"																																,""																									 																		, "N"                ,{}  																																																																																		,"1"															,NIL																	,""																																																																																								,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		})                                                                  


AADD(a15Dicionario,{		NIL 								,""  									,"CIDFUNCPPB"				,"S"       				,"S"           ,"001" 										,"N"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C" 																																															,040     									     										     													,000																																													  ,""																																																	,"PARAMETRO IDENTIFICAÇÃO" 				 																				,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"M->CIDFUNCPPB"																																																																											,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"B1_TIPO"							,"S"       				,"N"           ,"001" 										,"N"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_TIPO"	,"X3_TIPO") 																	,GetSx3Cache("B1_TIPO","X3_TAMANHO")     									 ,GetSx3Cache("B1_TIPO","X3_DECIMAL")															,GetSx3Cache("B1_TIPO","X3_PICTURE")																,GetSx3Cache("B1_TIPO","X3_DESCRIC")																,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"SB1->B1_TIPO"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"B1_GRUPO"						,"S"       				,"N"           ,"001" 										,"N"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_GRUPO"	,"X3_TIPO") 																,GetSx3Cache("B1_GRUPO","X3_TAMANHO")     			 				 ,GetSx3Cache("B1_GRUPO","X3_DECIMAL")														,GetSx3Cache("B1_GRUPO","X3_PICTURE")															,GetSx3Cache("B1_GRUPO","X3_DESCRIC")			         			,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"SB1->B1_GRUPO"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"B1_PICM	"						,"S"       				,"N"           ,"001" 										,"N"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_PICM"	,"X3_TIPO") 																 ,GetSx3Cache("B1_PICM","X3_TAMANHO")     			 			 	 ,GetSx3Cache("B1_PICM","X3_DECIMAL")												 		,GetSx3Cache("B1_PICM","X3_PICTURE")													 		,GetSx3Cache("B1_PICM","X3_DESCRIC")			         	 		,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"SB1->B1_PICM"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"B1_IPI	"				 		,"S"       				,"N"           ,"001" 										,"N"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B1_IPI"	,"X3_TIPO") 																  ,GetSx3Cache("B1_IPI","X3_TAMANHO")     			 			  	 ,GetSx3Cache("B1_IPI","X3_DECIMAL")												  		,GetSx3Cache("B1_IPI","X3_PICTURE")													 	 	,GetSx3Cache("B1_IPI","X3_DESCRIC")			         	 	  	,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"SB1->B1_IPI"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"DPPB03A3"						,"S"       				,"S"           ,"001" 										,"N"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("B9_DATA"	,"X3_TIPO") 																	,GetSx3Cache("B9_DATA","X3_TAMANHO")     										,GetSx3Cache("B9_DATA","X3_DECIMAL")															,GetSx3Cache("B9_DATA","X3_PICTURE")												 			,"PARAMETRO Data Fechamento"  																						,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"M->dPPB03A3"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"cPPB03D1"						,"S"       				,"S"           ,"001" 										,"N"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C" 																																															,050     									     										     													,000																																													  ,""																																																	,"PARAMETRO Tipos de material"  																				,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"M->cPPB03D1"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"cPPB03D3"						,"S"       				,"S"           ,"001" 										,"N"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C" 																																															,050     									     										     													,000																																													  ,""																																																	,"PARAMETRO Armazens"  																													,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"M->cPPB03D3"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 

AADD(a15Dicionario,{		NIL 								,""  									,"B1PPB10"					 	,"S"       				,"S"           ,"001" 										,"N"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C" 																																															,050     									     										     													,000																																													  ,""																																																	,"PARAMETRO PPB Posição"  																										,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"M->cPPB03D3"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"B1PPB12"					 	,"S"       				,"S"           ,"001" 										,"N"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C" 																																															,050     									     										     													,000																																													  ,""																																																	,"PARAMETRO PPB Modelo"																													,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"M->cPPB03D3"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 
AADD(a15Dicionario,{		NIL 								,""  									,"B1PPB13"					 	,"S"       				,"S"           ,"001" 										,"N"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C" 																																															,050     									     										     													,000																																													  ,""																																																	,"PARAMETRO PPB Classe"  																											,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"M->cPPB03D3"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 

AADD(a15Dicionario,{		NIL 								,""  									,"PPBPAR005"				,"S"        				,"S"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,"C" 																																															,120     									     										     													,000																																													  ,""																																																	,"PARAMETRO-IDENTIFICAÇÃO"  																											,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,"M->cPPB03D3"																																																																													,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 

// SG1 Indice order(2) G1_FILIAL+G1_COMP+G1_COD
AADD(a15Dicionario,{		NIL 								,""  									,"PPBPRD130"							,"S"       				,"N"           ,"001" 										,"S"      			,"0100" 							,"PADRAO"					,"PADRAO"					,"N"											,"S"														,GetSx3Cache("G1_COD"	,"X3_TIPO") 																		,260																															    												,GetSx3Cache("G1_COD","X3_DECIMAL")																,GetSx3Cache("G1_COD","X3_PICTURE")																	,"Produto Incentivado"   																											,""																									 																		, "N"                ,	  																																																																																			,"1"															,NIL																	,""																																																																																								,"N"																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																	,NIL																		      		}) 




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

//ADD OPTION aRotina Title 'Visualizar' 											Action 'VIEWDEF.PPB03A' 				OPERATION 2 ACCESS 0
//ADD OPTION aRotina Title 'Incluir' 												Action 'VIEWDEF.PPB03A' 				OPERATION 3 ACCESS 0
//ADD OPTION aRotina Title 'Alterar' 												Action 'VIEWDEF.PPB03A' 				OPERATION 4 ACCESS 0
//ADD OPTION aRotina Title 'Excluir' 												Action 'VIEWDEF.PPB03A' 				OPERATION 5 ACCESS 0
ADD OPTION aRotina Title 'Imprimir' 													Action 'VIEWDEF.PPB03A' 				OPERATION 8 ACCESS 0
//ADD OPTION aRotina Title 'Copiar' 													Action 'VIEWDEF.PPB03A' 				OPERATION 9 ACCESS 0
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

Static Function F233ASB9CargaSaldo()

Local Lk1Next										:= 0
Local aPRIA001									:= {}
Local cDestino									:= ""
Local cOrigem										:= ""
Local cQuery1 									:= ""					
Local cB9_COD										:= ""					
Local cZ9PPBA22	 						:= "" // SZ9->Z9_PPBA22	:= AllTrim(aCampos[Lk1Next][06]) 	  //  OK-Codigo insumo exigido
lOCAL C10B1TIPO								:= "" // Posicione("SB1",1,xFilial("SB1") + mv_par01, "B1_DESC") 


cQuery1 :="SELECT SB9.B9_COD , SB9.B9_DATA   , SB9.B9_QINI , SB9.B9_VINI1 , SB9.B9_LOCAL, SB9.B9_CM1  "
cQuery1 += "  FROM "
cQuery1 += RetSqlName("SB9") + " SB9 "
cQuery1 += "  WHERE   SB9.B9_FILIAL = '" +XFILIAL("SB9") + "'  "
cQuery1 += "  AND   SB9.D_E_L_E_T_ <>'*' "
cQuery1 += " 	AND SB9.B9_DATA='"+Dtos(dPPB03D4)+"' "
//cQuery1  += " AND SB9.B9_DATA<='"+Dtos(dPPB03D5)+"' "
cQuery1 += " 	ORDER BY SB9.B9_COD "
cQuery1:=ChangeQuery(cQuery1)
TCQUERY cQuery1 ALIAS cQuery1 NEW

/*
cPPB03D0			     :=  Upper(AllTrim(GETMV("MV_PPB03D0")))          //  SB9-Codigos de material a ser considerado           
cPPB03D1        :=  Upper(AllTrim(GETMV("MV_PPB03D1")))          //  SB9-Tipos de material a ser considerado           
cPPB03D2        :=  Upper(AllTrim(GETMV("MV_PPB03D2")))          //  SB9-Grupos de material a ser considerado          
cPPB03D3        :=  Upper(AllTrim(GETMV("MV_PPB03D3")))          //  SB9-Armazens a ser considerado                    
dPPB03D4        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB03D4"))))   	//  SB9-Data Inicio Movimento                         
dPPB03D5        :=  CTOD(Upper(AllTrim(GETMV("MV_PPB03D5"))))    //  SB9-Data Fim Movimento                            
cPPB03D6        :=  Upper(AllTrim(GETMV("MV_PPB03D6")))          //  SB9-CFOP a ser considerada                        
cPPB03D7        :=  Upper(AllTrim(GETMV("MV_PPB03D7")))          //  SB9-TES  a ser considerada                        
cPPB03D8        :=  Upper(AllTrim(GETMV("MV_PPB03D8")))          //  SB9-Fornecedor/Cliente/Loja a ser considerado     
cPPB03D9        :=  Upper(AllTrim(GETMV("MV_PPB03D9")))          //  SB9-CFOP A SER DESCONSIDERADA                        
cPPB03DA        :=  Upper(AllTrim(GETMV("MV_PPB03DA")))          //  SB9-TIPO A SER DESCONSIDERADA                        
cPPB03DB        :=  Upper(AllTrim(GETMV("MV_PPB03DB")))          //  SB9-GRUPOS A SER DESCONSIDERADA                        
cPPB03DC        :=  Upper(AllTrim(GETMV("MV_PPB03DC")))          //  SB9-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     

*/

dBSelectArea('cQuery1')
dbGotop()
While !eof()
  				If Empty(cQuery1->B9_COD)
									// Descarta registros invalidos
									dbSkip()
									Loop
						Endif
						// Valida Armazens para PROCESSAMENTO
						If !Empty(cPPB03D3)
									If !AllTrim(cQuery1->B9_LOCAL) $ cPPB03D3
												dbSkip()
												Loop
									Endif
						Endif
						// Valida Tipo para Considerar
						If ! Empty(cPPB03D1)
									If !AllTrim(Posicione("SB1",1,xFilial("SB1") + cQuery1->B9_COD, "B1_TIPO")) $ AllTrim(cPPB03D1)
												dBSelectArea('cQuery1')
												dbSkip()
												Loop
									Endif
						Endif
						// Valida Grupos para Considerar
						If !Empty(cPPB03D2)
									If ! AllTrim(Posicione("SB1",1,xFilial("SB1") + cQuery1->B9_COD, "B1_GRUPO")) $ AllTrim(cPPB03D2)
												dBSelectArea('cQuery1')
												dbSkip()
												Loop
									Endif
						Endif

						// Valida Tipo para DESCONSIDERAR
						If !Empty(cPPB03DA)
									If AllTrim(Posicione("SB1",1,xFilial("SB1") + cQuery1->B9_COD, "B1_TIPO")) $ AllTrim(cPPB03DA)
												dBSelectArea('cQuery1')
												dbSkip()
												Loop
									Endif
						Endif
						// Valida Grupos para DESCONSIDERAR
						If !Empty(cPPB03DB)
									If AllTrim(Posicione("SB1",1,xFilial("SB1") + cQuery1->B9_COD, "B1_GRUPO")) $ AllTrim(cPPB03DB)
												dBSelectArea('cQuery1')
												dbSkip()
												Loop
									Endif
						Endif

						// Valida CODIGO MATERIAL para CONSIDERAR
						If !Empty(cPPB03D0)
									If ! AllTrim(Posicione("SB1",1,xFilial("SB1") + cQuery1->B9_COD, "B1_COD")) $ AllTrim(cPPB03D0)
												dBSelectArea('cQuery1')
												dbSkip()
												Loop
									Endif
						Endif

						Reclock("cAlias10TabResultado",.T.)
						cAlias10TabResultado->PPBPRD090			:= cQuery1->B9_COD	
						cAlias10TabResultado->CB9_QINI				:= cQuery1->B9_QINI
						cAlias10TabResultado->CB9_VINI1			:= cQuery1->B9_VINI1																		
						cAlias10TabResultado->CB2_CM1					:= cQuery1->B9_CM1
						MsUnlock()
				
						dBSelectArea('cQuery1')
						dbSkip()
Enddo

dBSelectArea('cQuery1')
cQuery1->(dbCloseArea())
Return()











					
//-------------------------------------------------------------------
/*/{Protheus.doc} 
          
@param: Nil
@author    Prima projetos
@version   1.1
@since: 12/02/2019
@Uso: 
/*/
//-------------------------------------------------------------------

Static Function F233BSB9Complementa()

Local Lk1Next										:= 0
Local aPRIA001									:= {}
Local cDestino									:= ""
Local cOrigem										:= ""
Local cQuery1 									:= ""					
Local cB9_COD										:= ""					
Local cZ9PPBA22	 						:= "" // SZ9->Z9_PPBA22	:= AllTrim(aCampos[Lk1Next][06]) 	  //  OK-Codigo insumo exigido

// Complementa cadastro com informações de BASE
dBSelectArea('cAlias10TabResultado')
dbGotop()
While !eof()
						dBSelectArea("SB1")
						dbSetorder(1)
						dbGotop()
						dbSeek(xFilial("SB1") + cAlias10TabResultado->PPBPRD090 )

						dBSelectArea('cAlias10TabResultado')
						Reclock("cAlias10TabResultado",.F.)
// 						cAlias10TabResultado->N12CONTA		:= SB1->B1_DESC							   								//    Descrição Produto/Insumo"   																												
						cAlias10TabResultado->PPBPRD110				:= SB1->B1_DESC							   								//    Descrição Produto/Insumo"   																												
						cAlias10TabResultado->PPBPRD100				:= SB1->B1_POSIPI							   						//    NCM" 	      			  	      			  	      			  	      								
						cAlias10TabResultado->CB1_UM							:= SB1->B1_UM							   										//    Unidade Medida"   																						   													
						cAlias10TabResultado->B1_TIPO						:= SB1->B1_TIPO															   //    GetSx3Cache("B1_TIPO","X3_DESCRIC")																						
						cAlias10TabResultado->B1_GRUPO					:= SB1->B1_GRUPO														   //    GetSx3Cache("B1_GRUPO","X3_DESCRIC")			         									 
						cAlias10TabResultado->B1_PICM						:= SB1->B1_PICM															   //    GetSx3Cache("B1_PICM","X3_DESCRIC")			         	 								
						cAlias10TabResultado->B1_IPI							:= SB1->B1_IPI															   	//    GetSx3Cache("B1_IPI","X3_DESCRIC")			         	 									
						cAlias10TabResultado->PPBPAR005				:= "TABELA 3 - PLANILHA DE ESTOQUE  " + substr(cUsuario,7,15)  + "  |  "+Dtos(Date())+"  |  "+Substr(Time(),1,2)+":"+Substr(Time(),4,2)+":"+Substr(Time(),7,2)
	
						Do Case
						Case Year(dPPB03D4) = 2017
											cAlias10TabResultado->NUPAGINV					:= SB1->B1_PPB13																									   //    Pagina Inventario"																																						                                                                
						Case Year(dPPB03D4) = 2018
											cAlias10TabResultado->NUPAGINV					:= SB1->B1_PPB14																									   //    Pagina Inventario"																																						                                                                
						EndCase

						MsUnlock()
						dbSkip()
Enddo
Return()










					
//-------------------------------------------------------------------
/*/{Protheus.doc} 
          
@param: Nil
@author    Prima projetos
@version   1.1
@since: 12/02/2019
@Uso: 
/*/
//-------------------------------------------------------------------

Static Function F233CSB9ProdIncentivado()


/////////////////////////////////////////////////////////////////////////////////////////
// Processa campo contidas na tabela SZ9	Códigos Produto Incentivado																			//
////////////////////////////////////////////////////////////////////////////////////////
dBSelectArea('cAlias10TabResultado')
dbGotop()
While !eof()
						// Tratamento para campo ",,7"		Produto incentivado para o qual será usado o insumo 
						// Procura na tabela SZ9 ocorrencia do campo PPBPRD090 Codigo Produto/Insumo

						cZ9PPBA10	:= "" 	  //  OK-Códigos Produto Incentivado
						cZ9PPBA14	:= "" 	  //  OK-Modelos
						cZ9PPBA16	:= "" 	  //  OK-PPB Classe
						cZ9PPBA18	:= ""    //  Classe Descrição   / POSICIONE("SX5",1,xFILIAL("SX5")+"70" +SZ9->Z9_PPBA16,"X5_DESCRI")              '
						cZ9PPBA20	:= "" 	  //  OK-Portaria PPB
						cZ9PPBA22	:= "" 	  //  OK-Codigo insumo exigido
						cZ9PPBA26	:= "" 	  //  OK-Código do  Serviço
						dZ9PPBA30	:= Nil   //  OK-Data Inicio
						dZ9PPBA32	:= NIL   //  OK-Data Fim						

						FunSZ91Produto(cAlias10TabResultado->PPBPRD090)			// Busca na tabela SZ9 ocorrencia do material como insumo exigido
						If ! Empty(cZ9PPBA10)
									dBSelectArea("cAlias10TabResultado")
									Reclock("cAlias10TabResultado",.F.)
									cAlias10TabResultado->PPBPRD130	:= cZ9PPBA10	//  OK-Códigos Produto Incentivado
									cAlias10TabResultado->Z8CLASSED	:= cZ9PPBA18	//  OK-Códigos CLASSE
									MsUnlock()
						Endif			
						dbSkip()
Enddo


Return()








					
//-------------------------------------------------------------------
/*/{Protheus.doc} 
          
@param: Nil
@author    Prima projetos
@version   1.1
@since: 12/02/2019
@Uso: 
/*/
//-------------------------------------------------------------------

Static Function F233DSB9FabCNPJ()

Local cCNPJFormatado							:= ""

/*
Private cPPB03A0			    :=   ""     //  NFE-Codigos de material a ser considerado           
Private cPPB03A1			    :=   ""     //  NFE-Tipos de material a ser considerado           
Private cPPB03A2       :=   ""     //  NFE-Grupos de material a ser considerado          
Private cPPB03A3       :=   ""     //  NFE-Armazens a ser considerado                    
Private dPPB03A4       :=   NIL    //  NFE-Data Inicio Movimento                         
Private dPPB03A5       :=   NIL    //  NFE-Data Fim Movimento                            
Private cPPB03A6       :=   ""     //  NFE-CFOP a ser considerada                        
Private cPPB03A7       :=   ""     //  NFE-TES  a ser considerada                        
Private cPPB03A8       :=   ""     //  NFE-Fornecedor/Cliente/Loja a ser considerado     
Private cPPB03A9       :=   ""     //  NFE-CFOP A SER DESCONSIDERADA                        
Private cPPB03AA       :=   ""     //  NFE-TIPO A SER DESCONSIDERADA                        
Private cPPB03AB       :=   ""     //  NFE-GRUPOS A SER DESCONSIDERADA                        
Private cPPB03AC       :=   ""     //  NFE-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     

*/

/////////////////////////////////////////////////////////////////////////////////////////
// Processa campo contidas na tabela SZ9	Códigos Fabricante/Distrib / CNPJ Fabricante/Distrib																			//
////////////////////////////////////////////////////////////////////////////////////////
dBSelectArea('cAlias10TabResultado')
dbGotop()
While !eof()
						cFABDIST																			:= ""  
						cCNPJFAD																			:= ""




  				// Procura na tabela SZ9 ocorrencia do campo cAlias10TabResultado->PPBPRD130	:= cZ9PPBA10	//  OK-Códigos Produto Incentivado
						// Verifica se tabela de apoio SZQ ja contem esta Informação
						dBSelectArea('SZQ')
						dbSetOrder(2)		// Indices De Insumos
						dbGotop()
						If dbSeek(xFilial("SZQ") + cAlias10TabResultado->PPBPRD090)
									// Processa FILTROS
									Do Case
									Case !Empty(AllTrim(cPPB03AC)) // NFE-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
														Fun101FornecedorDesconsidera(AllTrim(cPPB03AC),AllTrim(SZQ->ZQ_FABDIST))
									EndCase								
						Endif


						If !Empty(cFABDIST)
									// Busca Nome Curto do Fornecedor
						
									dBSelectArea("cAlias10TabResultado")
									Reclock("cAlias10TabResultado",.F.)
									cAlias10TabResultado->FABDIST						:= cFABDIST   	//    Fabricante/Distrib"																												 								                                                                
									cAlias10TabResultado->CNPJFAD						:= cCNPJFAD    //    CNPJ Fabricante/Distrib"																																                                                                
									MsUnlock()
						Else
									FunSZ95Produto(cAlias10TabResultado->PPBPRD090)			// Busca na tabela SD1 ocorrencia de entrada do material como insumo exigido
									dBSelectArea("cAlias10TabResultado")
									Reclock("cAlias10TabResultado",.F.)
									cAlias10TabResultado->FABDIST						:= cFABDIST   //    Fabricante/Distrib"																												 								                                                                
									cAlias10TabResultado->CNPJFAD						:= cCNPJFAD  //    CNPJ Fabricante/Distrib"																																                                                                
									MsUnlock()
						Endif			
						dBSelectArea("cAlias10TabResultado")
						dbSkip()
Enddo
Return()










					
//-------------------------------------------------------------------
/*/{Protheus.doc} 

Ajuste Final
          
@param: Nil
@author    Prima projetos
@version   1.1
@since: 12/02/2019
@Uso: 
/*/
//-------------------------------------------------------------------

Static Function F233ESB9AjusteFinal()

Local Lk1Next										:= 0
Local aPRIA001									:= {}
Local cDestino									:= ""
Local cOrigem										:= ""
Local cQuery1 									:= ""					
Local cB9_COD										:= ""					
Local cZ9PPBA22	 						:= "" // SZ9->Z9_PPBA22	:= AllTrim(aCampos[Lk1Next][06]) 	  //  OK-Codigo insumo exigido

Return()





























Static Function FunSZ95Produto(cPar01Insumo)

// Retorna Inicia processo para busca de Fabricante/Distrib e CNPJ Fabricante/Distrib
					
Local cQUERY 														:= ""					
Local lRetorno													:= .T.
Local cForCodigoOcorrencia	:= ""
Local nYearParam											:= 0
Local dPar01DeData									:= NIL
Local dPar02AteData								:= NIL
Local cCNPJFormatado							:= ""


/*
cQuery += " CASE SD1.D1_TIPO "
cQuery += "      WHEN 'N' THEN 'N-Normal' "
cQuery += "      WHEN 'C' THEN 'C-Complem.Preco' "
cQuery += "      WHEN 'I' THEN 'I-Complem.ICMS' "
cQuery += "      WHEN 'P' THEN 'P-Complem.IPI' "
cQuery += "      WHEN 'D' THEN 'D-Devolucao Compra/Cliente' "
cQuery += "      WHEN 'B' THEN 'B-Beneficiamento Cliente' "

*/

cFABDIST    := ""                  // Fun10FABDIST(AllTrim(SB1->B1_PPB14))																									   //    Fabricante/Distrib"																												 								                                                                
cCNPJFAD   := ""                  // Fun10FABDIST(AllTrim(SB1->B1_PPB14))																										   //    CNPJ Fabricante/Distrib"																																                                                                

cQuery := "	SELECT SD1.D1_FORNECE,SD1.D1_LOJA , SD1.D1_CF ,    SUM(SD1.D1_QUANT)        "
cQuery += " FROM " +RetSqlName("SD1")+" SD1 "
cQuery += " WHERE  SD1.D_E_L_E_T_  = ' '    AND SD1.D1_FILIAL='"+xFILIAL("SD1")+"'       "
cQuery += " AND SD1.D1_TIPO = 'N' "
cQuery += " AND SD1.D1_COD='" + cPar01Insumo  +"' "
cQuery += " AND SD1.D1_DTDIGIT>='"+Dtos(dPPB03A4)+"' "
cQuery += " AND SD1.D1_DTDIGIT<='"+Dtos(dPPB03A5)+"' "
cQUERY += " GROUP BY SD1.D1_FORNECE,SD1.D1_LOJA, SD1.D1_CF ORDER BY SD1.D1_FORNECE,SD1.D1_LOJA , SD1.D1_CF "    
cQUERY := ChangeQuery(cQUERY)
MsAguarde({|| dbUseArea(.T., "TOPCONN", TCGenQry(,,cQUERY),'TRB1SD1', .F., .T.)},"Preparando Base de Dados") 

// 
dBSelectArea('TRB1SD1')
dbGotop()
While !Eof()					
						
						// Aplica o Filtro para não incluir fornecedores
						// Valida Fornecedor+Loja para Desconsiderar
/*						
						// Paulo na minha tabela localizei mais 3 fornecedores:
						00124701 EJKON INDUSTRIA
						00083801 JK TAMPOGRAFIA 
						00094101 MINASTRAFO
						
						00124701 00083801 00094101
*/

									// 		00124701 00083801 00094101
						If  !Empty(AllTrim(cPPB03AC)) // NFE-FORNECEDOR/CLIENTE/LOJA A SER DESCONSIDERADA     
										If TRB1SD1->D1_FORNECE+TRB1SD1->D1_LOJA $  cPPB03AC  // Fornecedores para desconsiderar					
													dBSelectArea('TRB1SD1')
													dbSkip()
													Loop
										Endif
						Endif				

						If  !Empty(AllTrim(cPPB03A9)) // NFE-CFOP A SER DESCONSIDERADA    
										If TRB1SD1->D1_CF $  cPPB03A9  		// NFE-CFOP A SER DESCONSIDERADA 				
													dBSelectArea('TRB1SD1')
													dbSkip()
													Loop
										Endif
						Endif				

						// Para evitar repetição, coleta unica ocorrencia do codigo do Fornecedor
						If TRB1SD1->D1_FORNECE+TRB1SD1->D1_LOJA $  cForCodigoOcorrencia					
									// Ocorrencia ja existe, ignora
									dBSelectArea('TRB1SD1')
									dbSkip()
									Loop
						Endif

						// ocorrencia não existe, então inclui/apenda na Variavel
						cForCodigoOcorrencia	:= cForCodigoOcorrencia + 	" " + TRB1SD1->D1_FORNECE+TRB1SD1->D1_LOJA
						// Popula variaveis oficial

				
						
						cCNPJFormatado	:= Posicione("SA2",1,xFilial("SA2") + AllTrim(TRB1SD1->D1_FORNECE+TRB1SD1->D1_LOJA) , "A2_CGC")
						Do Case
						Case Posicione("SA2",1,xFilial("SA2") + AllTrim(TRB1SD1->D1_FORNECE+TRB1SD1->D1_LOJA) , "A2_TIPO") = "J"
											cCNPJFormatado	:= Transform(cCNPJFormatado,"@R 99.999.999/9999-99")
						Case Posicione("SA2",1,xFilial("SA2") + AllTrim(TRB1SD1->D1_FORNECE+TRB1SD1->D1_LOJA) , "A2_TIPO") = "F"
											cCNPJFormatado	:= Transform(cCNPJFormatado,"@R 999.999.999-99")
						EndCase									
						
						
	     If Empty(cFABDIST)
			   			cFABDIST    := cFABDIST  + Posicione("SA2",1,xFilial("SA2") + AllTrim(TRB1SD1->D1_FORNECE+TRB1SD1->D1_LOJA) , "A2_NREDUZ")

									// Trata Fornecedor Internacional onde o campo CNPJ não tem conteudo
									If !Empty(Posicione("SA2",1,xFilial("SA2") + AllTrim(TRB1SD1->D1_FORNECE+TRB1SD1->D1_LOJA) , "A2_CGC"))
			   				//cCNPJFAD    := cCNPJFAD  + Posicione("SA2",1,xFilial("SA2") + AllTrim(TRB1SD1->D1_FORNECE+TRB1SD1->D1_LOJA) , "A2_CGC") 
			   						cCNPJFAD    := cCNPJFAD  + cCNPJFormatado
			   			Endif			
						Else
			   			cFABDIST    := cFABDIST  + " | " + Posicione("SA2",1,xFilial("SA2") + AllTrim(TRB1SD1->D1_FORNECE+TRB1SD1->D1_LOJA) , "A2_NREDUZ")

									// Trata Fornecedor Internacional onde o campo CNPJ não tem conteudo
									If !Empty(Posicione("SA2",1,xFilial("SA2") + AllTrim(TRB1SD1->D1_FORNECE+TRB1SD1->D1_LOJA) , "A2_CGC"))
			   				//cCNPJFAD    := cCNPJFAD  + " | " + Posicione("SA2",1,xFilial("SA2") + AllTrim(TRB1SD1->D1_FORNECE+TRB1SD1->D1_LOJA) , "A2_CGC") 			
			   						cCNPJFAD    := cCNPJFAD  + " | " + cCNPJFormatado
			   			Endif			
						Endif

						dBSelectArea('TRB1SD1')
						dbSkip()
Enddo

dBSelectArea('TRB1SD1')
TRB1SD1->(dbCloseArea())
Return()									






















































































Static Function FunSZ91Produto(cPar01Insumo)

// Retorna Produto incentivado para o qual será usado o insumo 

Local cQuery1 :=	""


cZ9PPBA10	:= "" 	  //  OK-Códigos Produto Incentivado
cZ9PPBA14	:= "" 	  //  OK-Modelos
cZ9PPBA16	:= "" 	  //  OK-PPB Classe
cZ9PPBA18	:= ""    //  Classe Descrição   / POSICIONE("SX5",1,xFILIAL("SX5")+"70" +SZ9->Z9_PPBA16,"X5_DESCRI")              '
cZ9PPBA20	:= "" 	  //  OK-Portaria PPB
cZ9PPBA22	:= "" 	  //  OK-Codigo insumo exigido
cZ9PPBA26	:= "" 	  //  OK-Código do  Serviço
dZ9PPBA30	:= Nil   //  OK-Data Inicio
dZ9PPBA32	:= NIL   //  OK-Data Fim						

dBSelectArea('SZQ')
dbSetOrder(2)		// iNDICES DE INSUMOS
dbGotop()
dbSeek(xFilial("SZQ") + cPar01Insumo)
While !eof()
						If Upper(AllTrim(SZQ->ZQ_COMP)) <> Upper(AllTrim(cPar01Insumo))
									exit
						Endif

						// Trata as ocorrencias do CODIGO. Não permite incluir um CODIGO ja existente
						If ! Upper(AllTrim(SZQ->ZQ_PCOD))  $  Upper(AllTrim(cZ9PPBA10))
									If Empty(cZ9PPBA10)
												cZ9PPBA10	:= AllTrim(SZQ->ZQ_PCOD)	  //  OK-Códigos Produto Incentivado
									Else
												cZ9PPBA10	:= cZ9PPBA10 + " | " +  AllTrim(SZQ->ZQ_PCOD)	  //  OK-Códigos Produto Incentivado						
									Endif
						Endif

				

						// Trata as ocorrencias do CODIGO CLASSE . Não permite incluir um CODIGO ja existente
						If ! Upper(AllTrim(SZQ->ZQ_PPBA16))  $  Upper(AllTrim(cZ9PPBA16))
									If Empty(cZ9PPBA18)
												cZ9PPBA18	:= Upper(AllTrim(POSICIONE("SX5",1,xFILIAL("SX5")+"70" + SZQ->ZQ_PPBA16,"X5_DESCRI") ))  //  Classe Descrição
									Else
												cZ9PPBA18	:= cZ9PPBA18 + " | " +  Upper(AllTrim(POSICIONE("SX5",1,xFILIAL("SX5")+"70" + SZQ->ZQ_PPBA16,"X5_DESCRI") ))	  //  OK-Códigos Produto Incentivado						
								Endif
  				Endif

									
//						If Empty(cZ9PPBA10)
//									cZ9PPBA10	:= AllTrim(SZQ->ZQ_PCOD)	  //  OK-Códigos Produto Incentivado
//						Else
//									cZ9PPBA10	:= cZ9PPBA10 + " | " +  AllTrim(SZQ->ZQ_PCOD)	  //  OK-Códigos Produto Incentivado						
//						Endif
  						dBSelectArea('SZQ')									
  						dbSkip()
Enddo						

Return()									




Static Function Fun10FABDIST(cPar10)

// Verifica se tem Codigo Fabricante/Distribuidor
// B1_PPB14 - Cliente/Fornecedor + Loja que participam
//		12345678							
// F000798-01 X999999-99 - AGTECHNOLOGIES PRODUTOS ELETRONICOS LTDA
// NITERE IND. DE PROD ELETRONICOS LTDA
// CNPJ 10.261.693/0001-20
// Atualiza Variavel cFABDIST  e  cCNPJFAD
//	1234567890
// F000798-01
// 1234567890
// F000798-01 X999999-99    
// 1234567890123456                                                                                                                                       

Local nLko																:= 0
Local cCodCliFor										:= ""
Local clOJACliFor									:= ""
Local nPosicaoInicial					:= 0
Local cStringPai										:= ""

For nLko	:= 1 To Len(cPar10)
				If Upper(Substr(cPar10,nLko,1)) $   "FX"		// F=Fornecedor no formato F123456-12
							// Extrair o conjunto
							cStringPai			:= Substr(cPar10,nLko,10) 
							cCodCliFor			:= Substr(cStringPai,2,6) 
							clOJACliFor		:= Substr(cStringPai,9,2) 							
							// Atualiza variavel nLko
							// nLko	:= nLko + 11

							// Verifica se o codigo é NITERE
							If cStringPai = "X999999-99"
											If Empty(cFABDIST)
													cFABDIST	:=  "NITERE IND. DE PROD ELETRONICOS LTDA"
										Else
													cFABDIST	:= cFABDIST + " / " + "NITERE IND. DE PROD ELETRONICOS LTDA"
										Endif
										
										If Empty(cCNPJFAD)
													cCNPJFAD	:=  "10261693000120"
										Else
													cCNPJFAD	:= cCNPJFAD + " / " + "10261693000120"
										Endif
										Loop
							Endif			



							// Posiciona Fornecedor
							dBSelectArea('SA2')
							dbSetOrder(1)
							dbGotop()
							If !dbSeek(xFilial("SA2")	+ cCodCliFor + clOJACliFor)
										MsgInfo("Fornedor não localizado " + cCodCliFor + "-" +clOJACliFor)
							Else
										If Empty(cFABDIST)
													cFABDIST	:=  AllTrim(SA2->A2_NOME)
										Else
													cFABDIST	:= cFABDIST + " / " + AllTrim(SA2->A2_NOME)										
										Endif
										
										If Empty(cCNPJFAD)
													cCNPJFAD	:=  AllTrim(SA2->A2_CGC)
										Else
													cCNPJFAD	:= cCNPJFAD + " / " + AllTrim(SA2->A2_CGC)										
										Endif
							Endif
				Endif			

Next Lko
dbSelectArea("SB1")
Return()












































   
    

/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun101FornecedorDesconsidera
WorkProcess
Retorna array com lista de combo
          
@param: cPar01NomeCampo que devera ser buscado
@author: Prima - Paulo Melo
@since: 01/03/2019
@version:  P01A
@Uso: Fun101FornecedorDesconsidera
------------------------------------------------------------------------------------------ **/
Static Function Fun101FornecedorDesconsidera(aSX6OptionComboList,cSZQString )
Local lRetorno													:= .F.  // Informa se opções definidas nos Parametros de SX6 encontram referencia na string cSZQString
Local aRetorno      							:= StrToKarr(aSX6OptionComboList,' ')
Local nlko																	:= 0
Local cCNPJFormatado							:= ""
// CPF 		=  "@R 999.999.999-99"
// CGC   = 	"@R 99.999.999/9999-99"

cFABDIST																			:= ""  
cCNPJFAD   		    										:= ""







For nlko := 1 To Len(aRetorno)

				cCNPJFormatado	:= Posicione("SA2",1,xFilial("SA2") + AllTrim(aRetorno[nlko]) , "A2_CGC")
				Do Case
				Case Posicione("SA2",1,xFilial("SA2") + AllTrim(aRetorno[nlko]) , "A2_TIPO") = "J"
									cCNPJFormatado	:= Transform(cCNPJFormatado,"@R 99.999.999/9999-99")
				Case Posicione("SA2",1,xFilial("SA2") + AllTrim(aRetorno[nlko]) , "A2_TIPO") = "F"
									cCNPJFormatado	:= Transform(cCNPJFormatado,"@R 999.999.999-99")
				EndCase									

	   If AllTrim(aRetorno[nlko] ) $ cSZQString
	   			If Empty(cFABDIST)
			 						cFABDIST    := cFABDIST  + Posicione("SA2",1,xFilial("SA2") + AllTrim(aRetorno[nlko]) , "A2_NREDUZ")
			 						cCNPJFAD    := cCNPJFormatado 		// cCNPJFAD  + Posicione("SA2",1,xFilial("SA2") + AllTrim(aRetorno[nlko]) , "A2_CGC") 
							Else
			   				cFABDIST    := cFABDIST  + " | " + Posicione("SA2",1,xFilial("SA2") + AllTrim(aRetorno[nlko]) , "A2_NREDUZ")
			   				cCNPJFAD    := cCNPJFAD  + " | " + cCNPJFormatado     // Posicione("SA2",1,xFilial("SA2") + AllTrim(aRetorno[nlko]) , "A2_CGC") 			
							Endif
				Endif	   		
Next nlko      			
Return()
