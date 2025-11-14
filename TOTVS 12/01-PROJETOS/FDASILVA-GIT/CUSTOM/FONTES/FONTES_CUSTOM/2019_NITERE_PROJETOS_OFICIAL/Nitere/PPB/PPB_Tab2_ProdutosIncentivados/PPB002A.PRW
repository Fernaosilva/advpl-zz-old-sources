#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"

/** ------------------------------------------------------------------------------------------

TABELA 1 - EXEMPLO DE PLANILHA DE INSUMOS

------------------------------------------------------------------------------------------ **/
User Function PPB002A()

Local aArea   																						:= GetArea()
Local aDataParamBox																	:= {}
Local lRetorno																						:= .F.
Local nLko																										:= 0	
Local oSay 																									:= NIL // CAIXA DE DIÁLOGO GERADA

Private cNomeTabelatemp													:= ""	// sera utilizada para ggurdar nome real da tabela cAlias01TMP para efeito de exclusão
Private	aAmb007ARQTRF_ViewCampos				:= {}
Private aPRIA001																				:= {}

Private	aDic10DicionarioCampos						:= {}		// Dicionario de Dados da Função. Informa apenas is campos e ordem
Private	aDic15DicionarioDetalhe					:= {}		// Dicionario de Dados da Função. Informa detalhes do campo
Private	cPrima10FunName													:= ProcName()

Private	aDic10DicionarioCampos						:= {}		// Dicionario de Dados da Função. Informa apenas is campos e ordem
Private	aDic15DicionarioDetalhe					:= {}		// Dicionario de Dados da Função. Informa detalhes do campo
Private CIDFUNCPPB																			:= "TABELA 2 - COMPOSIÇÃO DOS PRODUTOS INCENTIVADOS  "




// Carrega Dicionario Padrão
//												                     			                               ,03																		            ,04																																				         ,05																																						          ,06																																								,"ID DO REGISTRO"																																		,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 																													
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"Z9_PPBA10"																					,GetSx3Cache("Z9_PPBA10","X3_TIPO")  										,GetSx3Cache("Z9_PPBA10","X3_TAMANHO")            ,GetSx3Cache("Z9_PPBA10","X3_DECIMAL")    								,NIL 																																															,"Código do Produto Incentivado"																			,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"Z9_PPBA12"																					,GetSx3Cache("Z9_PPBA12","X3_TIPO")  										,GetSx3Cache("Z9_PPBA12","X3_TAMANHO")            ,GetSx3Cache("Z9_PPBA12","X3_DECIMAL")    								,NIL 																																															,"Nome Produto Incentivado"																								,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"Z9_PPBA14"																					,GetSx3Cache("Z9_PPBA14","X3_TIPO")  										,GetSx3Cache("Z9_PPBA14","X3_TAMANHO")            ,GetSx3Cache("Z9_PPBA14","X3_DECIMAL")    								,NIL 																																															,"Modelo"																																										,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"Z9_PPBA16"																					,GetSx3Cache("Z9_PPBA16","X3_TIPO")  										,GetSx3Cache("Z9_PPBA16","X3_TAMANHO")            ,GetSx3Cache("Z9_PPBA16","X3_DECIMAL")    								,NIL 																																															,"Classe"																																										,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"Z9_PPBA18"																					,GetSx3Cache("Z9_PPBA18","X3_TIPO")  										,GetSx3Cache("Z9_PPBA18","X3_TAMANHO")            ,GetSx3Cache("Z9_PPBA18","X3_DECIMAL")    								,NIL 																																															,"Classe Descrição"																																,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"Z9_PPBA20"																					,GetSx3Cache("Z9_PPBA20","X3_TIPO")  										,GetSx3Cache("Z9_PPBA20","X3_TAMANHO")            ,GetSx3Cache("Z9_PPBA20","X3_DECIMAL")    								,NIL 																																															,"Portaria PPB"																																				,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 

AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD090"																					,GetSx3Cache("FT_PRODUTO","X3_TIPO")  									,GetSx3Cache("FT_PRODUTO","X3_TAMANHO")           ,GetSx3Cache("FT_PRODUTO","X3_DECIMAL")    							,NIL 																																															,"Código do Insumo"																																,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 	
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRD110"																					,GetSx3Cache("B1_DESC","X3_TIPO")  												,GetSx3Cache("B1_DESC","X3_TAMANHO")              ,GetSx3Cache("B1_DESC","X3_DECIMAL")              ,NIL 																																															,"Descrição Insumo/Serviço"																								,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL })
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR002"																					,"C" 																																										,020																																														,000																																														,NIL 																																															,"Tipo Insumo"																																					,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPRDQTD"																					,GetSx3Cache("G1_QUANT","X3_TIPO")  											,GetSx3Cache("G1_QUANT","X3_TAMANHO")             ,GetSx3Cache("G1_QUANT","X3_DECIMAL")             ,NIL 																																															,"Quantidade Insumo"																												  	,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL })


// PARAMETROS
AADD(aDic15DicionarioDetalhe,{		Nil											,Nil																			,"PPBPAR005"																					,"C" 																																											,120																																															,000																																															,NIL 																																															,"PARAMETRO-IDENTIFICAÇÃO"																									,NIL																																											, 1                  ,NIL      										 ,NIL      									,NIL                        ,NIL             			, NIL }) 



/////////////// Gera tabela temporaria			////////////////////////////////////////////////////////////////////
FwMsgRun( ,{|| lRetorno	:= Fun220CriaTemporarios(aDic15DicionarioDetalhe) }, ,"Geração de area de trabalho " + substr(cUsuario,7,15) )	


/////////////// Gera Query			////////////////////////////////////////////////////////////////////////////////
FwMsgRun(NIL, {|| FunSD1_SFTQuery("PRD_SERVICO")}, "Processing", "Starting PRD_SERVICO...")
FwMsgRun(NIL, {|| FunSD1_SFTQuery("PRD_INSUMO")}	, "Processing", "Starting PRD_INSUMO...")
FwMsgRun(NIL, {|| Fun100SZQ()}	, "Processing", "Processa quantidade insumo...")

/////////////// Apresenta Resultado 			////////////////////////////////////////////////////////////////////
FwMsgRun( ,{|| Fun240ExibeResultado(aDic15DicionarioDetalhe) }, , 	"Apresenta Resultado.... " + substr(cUsuario,7,15) )


RestArea( aArea )
Return()



					
					

/** ------------------------------------------------------------------------------------------
{Protheus.doc} FunSD1_SFTQuery
WorkView


@param: Array com resultados das perguntas informadas pela rotina de ParamBox
@author: Prima - Paulo Melo
@since: 28/09/2017
@version:  1.1
@Uso: Prima Projetos - Direitos Reservados

------------------------------------------------------------------------------------------ **/					
Static Function FunSD1_SFTQuery(cPar10TipoInsumo)					
					
Local cQUERY 					:= ""					
Local lRetorno				:= .T.
Local n10RegAceito		:= 0
Local n12RegRcusado	:= 0
Local cCodInsumo				:= ""


Do Case
Case cPar10TipoInsumo = "PRD_SERVICO"
					dBSelectArea("SZ9")
					dbSetOrder(4)		// Serviços
					dbGotop()
Case cPar10TipoInsumo = "PRD_INSUMO"
					dBSelectArea("SZ9")
					dbSetOrder(3)		// Filial + InsumoCodigo                                                 
					dbGotop()
EndCase
					
While !eof()
						CodInsumo				:= ""
						dBSelectArea('cAlias01TMP')
						dbGotop()

						Do Case
						Case cPar10TipoInsumo = "PRD_SERVICO"
											cCodInsumo				:= SZ9->Z9_PPBA26
											If dbSeek(SZ9->Z9_PPBA10 + SZ9->Z9_PPBA26 )
														dBSelectArea('SZ9')						
														dbSkip()
														loop
											Endif
						Case cPar10TipoInsumo = "PRD_INSUMO"											
											cCodInsumo				:= SZ9->Z9_PPBA22
											If dbSeek(SZ9->Z9_PPBA10 + SZ9->Z9_PPBA22 )
														dBSelectArea('SZ9')						
														dbSkip()
														loop
											Endif
						EndCase
						
						// Valida existencia do Codigo
						If Empty(cCodInsumo)			
									dBSelectArea('SZ9')						
									dbSkip()
									loop
						Endif
						
						dBSelectArea('SB1')						
						dbSetOrder(1)
						dbGotop()
					If ! dbSeek(xFilial("SB1") + cCodInsumo )
								dBSelectArea('SZ9')						
								dbSkip()
								loop
					Endif						
					dBSelectArea('SZ9')						


      
						dBSelectArea('cAlias01TMP')
						Reclock("cAlias01TMP",.T.)
						cAlias01TMP->Z9_PPBA10	   :=  SZ9->Z9_PPBA10                                             // Código do Produto Incentivado"																		 
						cAlias01TMP->Z9_PPBA12	   :=  SZ9->Z9_PPBA12                                             // Nome Produto Incentivado"																							 
						cAlias01TMP->Z9_PPBA14	   :=  SZ9->Z9_PPBA14                                             // Modelo"																																									 
						cAlias01TMP->Z9_PPBA16	   :=  SZ9->Z9_PPBA16                                             // Classe"																																									 
						cAlias01TMP->Z9_PPBA18	   :=  POSICIONE("SX5",1,xFILIAL("SX5")+"70" +SZ9->Z9_PPBA16,"X5_DESCRI")    // Classe Descrição"																															 
						cAlias01TMP->Z9_PPBA20	   :=  SZ9->Z9_PPBA20                                             // Portaria PPB"																																			 

						Do Case
						Case cPar10TipoInsumo = "PRD_SERVICO"
											cAlias01TMP->PPBPRD090	   :=  SZ9->Z9_PPBA26                                            							 				// Código do Insumo"																															 	
											cAlias01TMP->PPBPRD110	   :=  POSICIONE("SB1",1,XFILIAL("SB1") + SZ9->Z9_PPBA26  ,"B1_DESC")         // Descrição do Insumo"																												
											cAlias01TMP->PPBPAR002	   :=  "Serviço"                                            							 				// Tipo Insumo																															 	
						Case cPar10TipoInsumo = "PRD_INSUMO"
											cAlias01TMP->PPBPRD090	   :=  SZ9->Z9_PPBA22                                             											// Código do Insumo"																															 	
											cAlias01TMP->PPBPRD110	   :=  POSICIONE("SB1",1,XFILIAL("SB1") + SZ9->Z9_PPBA22  ,"B1_DESC")         // Descrição do Insumo"																												
											cAlias01TMP->PPBPAR002	   :=  "Insumo"                                            							 				// Tipo Insumo																															 							
						EndCase

						cAlias01TMP->PPBPAR005					:= "TABELA 2 - COMPOSIÇÃO DOS PRODUTOS INCENTIVADOS  " + substr(cUsuario,7,15)  + "  |  "+Dtos(Date())+"  |  "+Substr(Time(),1,2)+":"+Substr(Time(),4,2)+":"+Substr(Time(),7,2)
						MsUnlock()

						dBSelectArea('SZ9')
						dbSkip()
Enddo						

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

Static Function Fun220CriaTemporarios(aDic15DicionarioDetalhe)

Local aCampos 							:= {}
Local cAlias  							:= ""
Local cAliasArq 					:= GetNextAlias()	    // Gera alias para a tabela temporÃ¡ria
Local aRetorno							:= {}
Local Lk1Next 							:= 0

For Lk1Next := 1 To Len(aDic15DicionarioDetalhe)
				//             01-Nome do Campo           ,02-Tipo Campo              ,03-Tamanho campo    							,04-Decimais Campo
				AADD(aCampos, {aDic15DicionarioDetalhe[Lk1Next][03] ,aDic15DicionarioDetalhe[Lk1Next][04] ,aDic15DicionarioDetalhe[Lk1Next][05]	,aDic15DicionarioDetalhe[Lk1Next][06] })	
Next Lk1Next

cNomeArq:=CriaTrab(Nil,.F.)
cNomeTabelatemp		:= cNomeArq
IF TCCanOpen(cNomeArq)
			TCDelFile(cNomeArq)
Endif

DBCreate(cNomeArq,aCampos, "TOPCONN")
DbUseArea(.T.,"TOPCONN",cNomeArq,"cAlias01TMP")
DBSelectArea("cAlias01TMP")
cChave := "Z9_PPBA10 + PPBPRD090"						// Código do Produto Incentivado +  Código do Insumo
cAlias01TMP->(DbCreateIndex(cNomeArq, cChave,{|| &cChave},.F.))
//Z9_PPBA10 Código do Produto Incentivado
//PPBPRD090 Código do Insumo



Return Nil





//-------------------------------------------------------------------
/*{Protheus.doc} Fun240ExibeResultado
Exibe resultado de saldos 


@author Prima - Paulo Melo
@since 28/07/2009
@version P11
*/
//-------------------------------------------------------------------

Static Function Fun240ExibeResultado(aDic15DicionarioDetalhe)


// ANALIASAR FWMsExcel
// FWFilter		Descrição.  Fornece um objeto que permite a inclusão, exclusão e execução de filtros nas rotinas

Local aCampos
Local nCont := 0
Local aCampos			:= {}
Local oBrowse
Local cChave := ""
Local	aIdentifica														:= {"R209_EMPC","R210_FILC","R211_FILN"}
Local	aAmb007ARQTRF_ViewCampos	:= {}

Private aCols		:= {}
Private aRotina		:= MenuDef()
Private aFieFilter := {}

DBSelectArea("cAlias01TMP")		
dbGotop()
oBrowse := FWMBrowse():New()
oBrowse:SetAlias("cAlias01TMP")		
oBrowse:SetWalkthru(.F.)
oBrowse:SetAmbiente(.F.)
oBrowse:SetLocate()
oBrowse:DisableDetails()
oBrowse:DisableConfig()
oBrowse:SetUseFilter(.T.)
oBrowse:SetDBFFilter(.T.)
oBrowse:SetFieldFilter(aFieFilter)
oBrowse:SetDescription(CIDFUNCPPB)

aAmb007ARQTRF_ViewCampos := { "Z9_PPBA18"		,"Z9_PPBA14"		,"Z9_PPBA10"		,"PPBPRD090"		,"PPBPRD110"	,"PPBPAR002",  "PPBPRDQTD"	,"PPBPAR005"	      }

// Carrega campos padrão
For nProc1Run := 1 To Len(aAmb007ARQTRF_ViewCampos)
    // Entra em segundo loop para localizar campo do lop superior  
    For Lk1Next := 1 To Len(aDic15DicionarioDetalhe)
        If aDic15DicionarioDetalhe[Lk1Next][03] = aAmb007ARQTRF_ViewCampos[nProc1Run]
											oBrowse:AddColumn({aDic15DicionarioDetalhe[Lk1Next][08]						,	&("{|| cAlias01TMP->" + aDic15DicionarioDetalhe[Lk1Next][03]  +"}")								,aDic15DicionarioDetalhe[Lk1Next][04] 	 										,aDic15DicionarioDetalhe[Lk1Next][07]								,IIF(aDic15DicionarioDetalhe[Lk1Next][04]="C",1,2)								,aDic15DicionarioDetalhe[Lk1Next][05]									,aDic15DicionarioDetalhe[Lk1Next][06]										,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																												
											Exit
        Endif
    Next lk        
Next nProc1Run


oBrowse:Activate()

dBSelectArea('cAlias01TMP')
cAlias01TMP->(dbCloseArea())

IF TCCanOpen(cNomeTabelatemp)
	TCDelFile(cNomeTabelatemp)
Endif

dbSelectArea("SA1")
Return






//------------------------------------------------------------------------------------------
/* {Protheus.doc} CMenuDef
Menu Funcional

@author    Paulo Melo Prima
@version   1.00
@since     20/12/2016
@protected

*/
//------------------------------------------------------------------------------------------

Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE""										ACTION 'U_PPB005AB()'			OPERATION 5 ACCESS 0	
Return aRotina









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
cZ9PPBA28	:= "" 	  //  OK-Descrição do  Serviço
dZ9PPBA30	:= Nil   //  OK-Data Inicio
dZ9PPBA32	:= NIL   //  OK-Data Fim						
c100PPBPRD140	:= "" 	  //  NCM do Produto Incentivado
c102PosIpiFormatado	:= ""

dBSelectArea('SZQ')
dbSetOrder(2)		// iNDICES DE INSUMOS
dbGotop()
dbSeek(xFilial("SZQ") + cPar01Insumo)
While !eof()
						If Upper(AllTrim(SZQ->ZQ_COMP)) <> Upper(AllTrim(cPar01Insumo))
									exit
						Endif

						// Trata as ocorrencias do CODIGO. Não permite incluir um CODIGO ja existente
						c102PosIpiFormatado	:= POSICIONE("SB1",1,XFILIAL("SB1") + SZQ->ZQ_PCOD  ,"B1_POSIPI") 	  //  NCM do Produto Incentivado
						c102PosIpiFormatado	:= Transform(c102PosIpiFormatado,"@R 9999.99.99") 
						If ! Upper(AllTrim(c102PosIpiFormatado))  $  Upper(AllTrim(c100PPBPRD140))
									If Empty(c100PPBPRD140)
												c100PPBPRD140	:= c102PosIpiFormatado 	  //  NCM do Produto Incentivado
									Else
												c100PPBPRD140	:= c100PPBPRD140 		+ " | " +     c102PosIpiFormatado	  //  NCM do Produto Incentivado
									Endif
						Endif



						If ! Upper(AllTrim(SZQ->ZQ_PCOD))  $  Upper(AllTrim(cZ9PPBA10))
									If Empty(cZ9PPBA10)
												cZ9PPBA10					:= AllTrim(SZQ->ZQ_PCOD)	  //  OK-Códigos Produto Incentivado
									Else
												cZ9PPBA10					:= cZ9PPBA10 						+ " | " +  			AllTrim(SZQ->ZQ_PCOD)	  //  OK-Códigos Produto Incentivado						
									Endif
						Endif

				

						// Trata as ocorrencias do CODIGO CLASSE . Não permite incluir um CODIGO ja existente
						If ! Upper(AllTrim(SZQ->ZQ_PPBA16))  $  Upper(AllTrim(cZ9PPBA16))
									cZ9PPBA16	:= cZ9PPBA16 + Upper(AllTrim(SZQ->ZQ_PPBA16))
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














/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun100SZQ
Projeto PPB
Busca quantidade do insumo 


@param: 
@author: Prima - Paulo Melo
@since: 28/03/2019
@version:  1.1
@Uso: Prima Projetos - Direitos Reservados

------------------------------------------------------------------------------------------ **/					
Static Function Fun100SZQ(cPar01Insumo)

Local nQtdInsumo			:= 0

dBSelectArea('cAlias01TMP')
dbGotop()
While ! eof()
						dBSelectArea('SZQ')
						dbSetOrder(1)
						dbGotop()
						dbSeek(xFilial("SZQ")	+ cAlias01TMP->Z9_PPBA10 )
						While !EOF()
												If SZQ->ZQ_PCOD + SZQ->ZQ_COMP = cAlias01TMP->Z9_PPBA10 + cAlias01TMP->PPBPRD090
															nQtdInsumo			:= SZQ->ZQ_PQUANT
															exit
												Endif
												dBSelectArea('SZQ')
												dbSkip()
						Enddo
						
						dBSelectArea('cAlias01TMP')
						Reclock("cAlias01TMP",.F.)
						cAlias01TMP->PPBPRDQTD	   :=  nQtdInsumo
						MsUnlock()
						dbSkip()
Enddo

Return()

						
						
