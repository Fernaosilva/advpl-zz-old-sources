#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"




/** ------------------------------------------------------------------------------------------
{Protheus.doc} CUSTOM - PPB Processo Produtivo Basico 

Retornna .F. = Tabela Vazia      .T. = Tabela com conteudo
@param: NIL
@author: Prima - Paulo Melo
@since: 01/03/2019
@version:  P01A
@Uso: Função que retorna estrutura do material contida na tabela SZ9. Gera estrutura de componentes a partir do campo
*/




User Function PPBFL12()


Local aArea   				:= GetArea()
lOCAL lJaProcessou 	:= .F.
Local 	           cQUERY := ""




private aEstoque		:= {}
private aSimula			:= {}
Private cEstruCriada	:= ""

// forma nova de perguntas
// Parametros do relatorio
Private mv_par01		:= ""						// Codigo da Peça
Private mv_par02		:= 1							// Pai Quantidade - Quantidade a ser simulada para producao
Private mv_par03		:= 99							// Nivel da estrutura que sera exibido
Private mv_par04		:= 2   				// Exibe apenas componentes em falta
Private mv_par05		:= ""   			// Almoxarifado
Private mv_par06		:= 3  					// Tipo Material 1-importa. 2-nacional  3-Ambos

Private cFABDIST																				:= ""  
Private cCNPJFAD																			:= ""


// Gera120FileTemporarios()

//  Return(.T.)

// Nexta etapa é necessario que o array    aSimula   esteja completado paar cada PAI contido em SZ9 - Z9_PPBA10 Campo  Códigos Produto Incentivado










MsgInfo("INICIO GERAR ESTRUTURA")
// Zerar Tabela SZQ
dbSelectArea("SZQ")
dbGotop()
While !eof()
				   Reclock("SZQ",.F.)	
				   dbDelete()
				   MsUnlock()
				   dbSkip()
Enddo

dbSelectArea("SZ9")
dbGotop()
While !eof()
						aSimula		:= {}
						Gera10BaseEstrutura(SZ9->Z9_PPBA10)
					
						// Verifica se a estrutura ja foi processada. Isto é necessario devido a fato de ter repetição
						If Upper(AllTrim(SZ9->Z9_PPBA10)) $  cEstruCriada
									dbSelectArea("SZ9")
									dbSkip()
									Loop
						Endif			

						
						// Apos a conclusão da etapa acima é necessario gravar o resultado contido no ARRAY aSimula com o codigo do conteudo de SZ9->Z9_PPBA10
						// O array    aSimula deve ser limpo a cada processamento de um PAI-Estrutura
						// Valida se array tem Estrutura
						If Len(aSimula) = 0
									MsgStop("ATENÇÃO.. Não foi encontrado estrutura para Produto Incentivado " + SZ9->Z9_PPBA10 )	
						Else			
									// Grava o Resultado da Estrutura
									FwMsgRun( ,{|| Gera20SZQ() }, , "Processando Estrutura  " + SZ9->Z9_PPBA10 )	
									
									// Atualiza variavel  de ocorrencia codigo Estrutura
									cEstruCriada := cEstruCriada + " " + Upper(AllTrim(SZ9->Z9_PPBA10))

						Endif			

						dbSelectArea("SZ9")
						dbSkip()
Enddo
						







// MsgInfo("FASE 1. ATUALIZA SZQ BASE CONCLUIDA")












// Inicia Processo para popular tabela SZQ com registros da tabela SZ9
dbSelectArea("SZ9")
dbGotop()
While !eof()
						lJaProcessou 	:= .F.
						dbSelectArea("SZQ")
						dbSetOrder(1)
						dbGotop()
						dbSeek(xFilial("SZQ") + SZ9->Z9_PPBA10 )
						While SZQ->ZQ_PCOD = SZ9->Z9_PPBA10
												lJaProcessou 	:= .T.
												dbSelectArea("SZQ")
												Reclock("SZQ",.F.)	
            SZQ->ZQ_PPBA10    := SZ9->Z9_PPBA10			//	 Produto Incentivado      
            SZQ->ZQ_PPBA12    := SZ9->Z9_PPBA12			//		Produto Descrição
            SZQ->ZQ_PPBA14    := SZ9->Z9_PPBA14			//  Modelo Prod.Incentivado  
            SZQ->ZQ_PPBA16    := SZ9->Z9_PPBA16			//		Classe                   
        //  SZQ->ZQ_PPBA18    := SZ9->Z9_PPBA18 		//		Clase Descrição          
            SZQ->ZQ_PPBA20    := SZ9->Z9_PPBA20			//		Portaria PPB             
            SZQ->ZQ_PPBA22    := SZ9->Z9_PPBA22 		//		InsumoCodigo             
            SZQ->ZQ_PPBA24    := SZ9->Z9_PPBA24 		//		Insumo Descrição         
            SZQ->ZQ_PPBA26    := SZ9->Z9_PPBA26			//		Serviço Codigo
        //  SZQ->ZQ_PPBA28    := SZ9->Z9_PPBA28			//		Sevico Descrição
            SZQ->ZQ_PPBA30    := SZ9->Z9_PPBA30			//		Data Inicio
            SZQ->ZQ_PPBA32    := SZ9->Z9_PPBA32			//		Data Fim
            MsUnlock()
            
            dbSkip()
      Enddo      
						dbSelectArea("SZ9")
						dbSkip()
Enddo
						


//					MsgInfo("INICIO SD1")


// Inicia Processo para popular Campos ZQ_FABDIST   e   ZQ_CNPJFAD    para campo  ZQ_COMP
dbSelectArea("SZQ")
dbSetOrder(1)
dbGotop()
While !eof()
						Reclock("SZQ",.F.)
						dbSelectArea("SZQ")
						SZQ->ZQ_FABDIST					:= ""
			   SZQ->ZQ_CNPJFAD					:= ""
						MsUnlock()									

						FunSZ95Produto(SZQ->ZQ_COMP)			// Busca na tabela SD1 ocorrencia de entrada do material como insumo exigido
						dbSelectArea("SZQ")
						dbSkip()
Enddo

MsgInfo("Tratamento para inclusão de Fornecedor+LOja     CONCLUIDO ")

Return()



Static Function FunSZ95Produto(cPar01Insumo)

// Retorna Inicia processo para busca de Fabricante/Distrib e CNPJ Fabricante/Distrib

// MV_PPB03AK   -  SB9 -Tipos de material a serem desconsiderados     -   "  ST SP SM SL PV PR PP OI MT MR MO ME MC KT GG GE FE EM CP BN AI "                                                                                                                                                                                           
// MV_PPB03AL   -  Codigo e Loja para fornecedores a desconsiderar    -   "  00124701 00083801 00094101 00010101  00046401 00079801 00110001  00123001 00000801 00009601  00008201 00033601 00057202 00115201  00021301  00106901 00027401"                                                                                              

					
Local cQUERY 														:= ""					
Local lRetorno													:= .T.
Local cForCodigoOcorrencia	:= ""
Local nYearParam											:= 0
Local dPar01DeData									:= NIL
Local dPar02AteData								:= NIL
Local cpar01_cFABDIST						:= ""
Local cpar02_cCNPJFAD						:= ""


cFABDIST    := ""                  // Fun10FABDIST(AllTrim(SB1->B1_PPB14))																									   //    Fabricante/Distrib"																												 								                                                                
cCNPJFAD   	:= ""                  // Fun10FABDIST(AllTrim(SB1->B1_PPB14))																										   //    CNPJ Fabricante/Distrib"																																                                                                

cQuery := "	SELECT SD1.R_E_C_N_O_ SD1RECNO " //, SD1.D1_FORNECE , SD1.D1_LOJA , SD1.D1_EMISSAO      "
cQuery += " FROM " +RetSqlName("SD1")+" SD1 "
// cQuery += " LEFT JOIN "+ RetSqlName("SA2")+" SA2 ON  SA2.A2_COD+SA2.A2_LOJA = SD1.D1_FORNECE+SD1.D1_LOJA    AND SA2.D_E_L_E_T_ = ' '    AND SA2.A2_FILIAL='"+xFILIAL("SA2")+"' "
cQuery += " WHERE  SD1.D_E_L_E_T_  = ' '    AND SD1.D1_FILIAL='"+xFILIAL("SD1")+"'       "

/*
cQuery += " CASE SD1.D1_TIPO "
cQuery += "      WHEN 'N' THEN 'N-Normal' "
cQuery += "      WHEN 'C' THEN 'C-Complem.Preco' "
cQuery += "      WHEN 'I' THEN 'I-Complem.ICMS' "
cQuery += "      WHEN 'P' THEN 'P-Complem.IPI' "
cQuery += "      WHEN 'D' THEN 'D-Devolucao Compra/Cliente' "
cQuery += "      WHEN 'B' THEN 'B-Beneficiamento Cliente' "

*/
cQuery += " AND SD1.D1_TIPO = 'N' "
cQuery += " AND SD1.D1_COD='" + cPar01Insumo  +"' "
cQuery += " AND SD1.D1_DTDIGIT>='20080101' "
cQuery += " AND SD1.D1_DTDIGIT<='20181231' "
cQUERY += " ORDER BY SD1.D1_DTDIGIT "

    
cQUERY := ChangeQuery(cQUERY)
MsAguarde({|| dbUseArea(.T., "TOPCONN", TCGenQry(,,cQUERY),'TRB1SD1', .F., .T.)},"Preparando Base de Dados") 

// 
dBSelectArea('TRB1SD1')
dbGotop()
While !Eof()					
						// Posiona no registro para avaliação
						dbSelectArea("SD1")
						dbGoto(TRB1SD1->SD1RECNO)
						
/*
						// cfop
						If SD1->D1_CF $ " 2352 1352       "
									dBSelectArea('TRB1SD1')
									dbSkip()
									Loop
						Endif
*/

/*						
						// MV_PPB03AL   -  Codigo e Loja para fornecedores a desconsiderar    -   "  00124701 00083801 00094101 00010101  00046401 00079801 00110001  00123001 00000801 00009601  00008201 00033601 00057202 00115201  00021301  00106901 00027401"                                                                                              
						If SD1->D1_FORNECE+SD1->D1_LOJA $  "  00124701 00083801 00094101 00010101  00046401 00079801 00110001  00123001 00000801 00009601  00008201 00033601 00057202 00115201  00021301  00106901 00027401"            
									dBSelectArea('TRB1SD1')
									dbSkip()
									Loop
						Endif
*/

/*
						// TIPO MATERIAL
						If AllTrim(Posicione("SB1",1,xFilial("SB1") + SD1->D1_COD, "B1_TIPO") )					$  "  ST SP SM SL PV PR PP OI MT MR MO ME MC KT GG GE FE EM CP BN AI "   		
									dBSelectArea('TRB1SD1')
									dbSkip()
									Loop
						Endif
*/

						
						// Para evitar repetição, coleta unica ocorrencia do codigo do Fornecedor
						If !SD1->D1_FORNECE+SD1->D1_LOJA $  SZQ->ZQ_FABDIST
									// Ocorrencia de codigo do fornecedor não existe, então inclui
									dbSelectArea("SZQ")
									Reclock("SZQ",.F.)
									If Empty(SZQ->ZQ_FABDIST)
									   SZQ->ZQ_FABDIST					:= SD1->D1_FORNECE+SD1->D1_LOJA           //    Fabricante/Distrib"																												 								                                                                
									Else
									   SZQ->ZQ_FABDIST					:= AllTrim(SZQ->ZQ_FABDIST) + " | " + SD1->D1_FORNECE+SD1->D1_LOJA           //    Fabricante/Distrib"																												 								                                                                
									Endif
									MsUnlock()									
						Endif			

									// Trata cfop
						If !SD1->D1_CF $  SZQ->ZQ_CNPJFAD
									// Ocorrencia de CFOP não existe, então inclui
									dbSelectArea("SZQ")
									Reclock("SZQ",.F.)
									If Empty(SZQ->ZQ_CNPJFAD)
									   SZQ->ZQ_CNPJFAD					:= SD1->D1_CF           //    Fabricante/Distrib"																												 								                                                                
									Else
									   SZQ->ZQ_CNPJFAD					:= AllTrim(SZQ->ZQ_CNPJFAD) + " | " + SD1->D1_CF           //    Fabricante/Distrib"																												 								                                                                
									Endif
									MsUnlock()									
						Endif

						dBSelectArea('TRB1SD1')
						dbSkip()
Enddo
dBSelectArea('TRB1SD1')
TRB1SD1->(dbCloseArea())

Return(.T.)
















static function Gera10BaseEstrutura(CPar01Produto)
// Nome Original Gera10BaseEstrutura()

local nNivel						:= 0
local aArray						:= {}
local cProduto				:= ''
local cQuery						:= ''
local cAlias						:= 'TRB_SB2'

mv_par01										:= CPar01Produto

dbSelectArea("SG1") 
dbSetOrder(1)
dbGotop()
If !dbSeek(xFilial("SG1") +  mv_par01 )
			MsgBox("Atenção. Não foi encontrado estrutura para Codigo = " + mv_par01)
			Return()
Endif
			
While !Eof() .And. SG1->G1_FILIAL+SG1->G1_COD == xFilial("SG1")+mv_par01
						cProduto := SG1->G1_COD
						nNivel   := 2
						dbSelectArea("SB1")
						dbSeek(xFilial("SB1")+cProduto)

							Gera30AbreEstrutura(	cProduto,;
							IF(RetFldProd(SB1->B1_COD,"B1_QB")==0,1,RetFldProd(SB1->B1_COD,"B1_QB")),;
									nNivel,;
									RetFldProd(SB1->B1_COD,"B1_OPC"),;
									IF(RetFldProd(SB1->B1_COD,"B1_QB")==0,1,RetFldProd(SB1->B1_COD,"B1_QB")),;
									SB1->B1_REVATU)

    			dbskip()
							dbSelectArea("SG1")
EndDo
Return()





/*
Processa estrutura

*/
Static Function Gera30AbreEstrutura(cProduto,nQuantPai,nNivel,cOpcionais,nQtdBase,cRevisao)
LOCAL nReg										:= 0
local nQuantItem				:= 0
LOCAL nX        				:= 0
LOCAL aAreaSB1						:={}
LOCAL cAteNiv   				:= If(alltrim(str(mv_par03))='',"999",str(mv_par03,3)) 
LOCAL cComp
local nNecessidade  := 0
local nPos										:= 0

dbSelectArea("SG1")
While !Eof() .And. SG1->G1_FILIAL+SG1->G1_COD == xFilial("SG1")+cProduto
						nReg       := Recno()
						nQuantItem := ExplEstr(nQuantPai,,cOpcionais,cRevisao)
						dbSelectArea("SG1")
	
						If nNivel <= Val(cAteNiv) // Verifica ate qual Nivel devera ser impresso
									If ((QtdComp(nQuantItem,.T.) > QtdComp(0) )) .And. (QtdComp(nQuantItem,.T.) # QtdComp(0,.T.))
												dbSelectArea("SB1")
												dbSeek(xFilial("SB1")+sg1->g1_comp)
												dbSelectArea("SG1")
												// nPos := 0
												// nPos := ASCAN(aEstoque, {|x| alltrim(x[1]) == alltrim(sg1->g1_comp)})

// original 20190403												// nNecessidade	:= (nQuantPai * sg1->g1_quant) * mv_par02
// original 20190403												nNecessidade	:= 1  // Prima Atua

												nNecessidade	:= (nQuantPai * sg1->g1_quant) * mv_par02
//												nNecessidade	:= 1  // Prima Atua





												AADD(aSimula, {	StrZero(nNivel,2),;                     		//Nivel
												SUBSTR(sg1->g1_comp, 1,15),;           		 	//Componente
												SUBSTR(sb1->b1_desc, 1,34),; 					//Descricao
												sb1->b1_um,; 									//Unidade
												sb1->b1_tipo,; 						   			//Tipo
												nNecessidade,;                         		 	//Necessidade
												1 ,; // Prima if(nPos==0,0,aEstoque[nPos,2]),;				//DISPONIBILIDADE;
												1 ,; // Prima if(nPos==0,0,If(aEstoque[nPos,2]-nNecessidade < 0, (aEstoque[nPos,2]-nNecessidade)*(-1), 0)),;    			//FALTA;
												1 ,; // Prima if(nPos==0,0,If(aEstoque[nPos,3]<0,0,aEstoque[nPos,3])),;    //Saldo em Pedido de Compras
												1 })  // Prima  if(nPos==0,0,If(aEstoque[nPos,4]<0,0,aEstoque[nPos,4]))})   //Saldo a Classificar
	
												// Prima If nPos # 0
												// Prima 			aEstoque[nPos,2] -= nNecessidade
												// Prima 			aEstoque[nPos,3] -= nNecessidade
												// Prima 			aEstoque[nPos,4] -= nNecessidade
												// Prima Endif
	
												//SB1->(dbSeek(xFilial("SB1")+SG1->G1_COMP))  
												//³ Verifica se existe sub-estrutura                ³
												dbSelectArea("SG1")
												if dbSeek(xFilial("SG1")+sg1->G1_COMP)
															Gera30AbreEstrutura(	sg1->G1_COD,;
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
Return()











/** ------------------------------------------------------------------------------------------
{Protheus.doc} Gera20SZQ() - Prepara carga da estrutura

@param: Nil
@author: Prima - Paulo Melo
@since: 10/10/2016
@version:  1.1
@Uso: NIO8A01
------------------------------------------------------------------------------------------ **/

Static FUNCTION Gera20SZQ()

FOR I := 1 TO LEN(aSimula) 

				// Atualiza tabela de materiais necessarios	
				dbSelectArea("SZQ")
    Reclock("SZQ",.T.)
    SZQ->ZQ_FILIAL      :=   xFilial("SZQ")
 //   SZQ->ZQ_SEQUEN						:= 		""	  // aTMPESTR[I][1]	// cSeq
    SZQ->ZQ_PCOD		      :=   mv_par01		// Codigo Pai do Componente
				SZQ->ZQ_PDESC     		:=   Posicione("SB1",1,xFilial("SB1") + mv_par01, "B1_DESC")   // Descrição Produto PAI
    SZQ->ZQ_PQUANT      :=   mv_par02		// 	Pai Quantidade

    SZQ->ZQ_COMP		      :=   aSimula[I,2]										// SZQ->G1_COMP
    SZQ->ZQ_DESC		      :=   Posicione("SB1",1,xFilial("SB1") + aSimula[I,2], "B1_DESC")   // Descrição Produto Componente
    SZQ->ZQ_PQUANT     	:=   aSimula[I,6]
    SZQ->ZQ_NIV 	      	:=   aSimula[I,1]
				SZQ->ZQ_TIPO			     :=   Posicione("SB1",1,xFilial("SB1") + aSimula[I,2], "B1_TIPO") 
    SZQ->ZQ_GRUPO	      :=   Posicione("SB1",1,xFilial("SB1") + aSimula[I,2], "B1_GRUPO") 
				SZQ->ZQ_UM				      :=   Posicione("SB1",1,xFilial("SB1") + aSimula[I,2], "B1_UM") 


Next I
Return()





































//-------------------------------------------------------------------
/*/{Protheus.doc} 
CUSTOM 
PPB - Processo ProdutiVO Basico 

Gera tabela temporaria com todos os produtos PAI contidos na tabela SZ9
Gera Estrutura de Materiais do PAI

          
@param: Nil
@author    Paulo Melo - Prima Soluções Precisas em Gestão Empresarial
@version   1.1
@since     13/03/2019
@Uso: 
/*/
//-------------------------------------------------------------------

Static Function Gera120FileTemporarios()

Local aCampos 										:= {}
Local aSG1CamposApoio 		:= {}
Local cAlias  										:= ""
Local cAliasArq 								:= GetNextAlias()	    // Gera alias para a tabela temporÃ¡ria
Local aRetorno										:= {}

////////////////////////////////////////////////////////////
// Gera estrutura temporario para SG1																					//
////////////////////////////////////////////////////////////
aCampos 			:= {}		// SG1->( dbStruct() )
cAlias  			:= ""
Lk1Next 			:= 0
cAliasArq 	:= GetNextAlias()	    // Gera alias para a tabela temporaria

AADD(aSG1CamposApoio,  {"TOTALGERAL"  	,"C"																					,004																					,0				})	
AADD(aSG1CamposApoio,  {"TOTALNIVEL"  	,"C"																					,004																					,0				})	
AADD(aSG1CamposApoio,  {"ZQ_SEQUEN"  		,"C"																					,008																					,0				})	
AADD(aSG1CamposApoio,  {"G1_FILIAL" 			,TAMSX3("G1_FILIAL")[3]		,TAMSX3("G1_FILIAL")[1]		,TAMSX3("G1_FILIAL")[2]				})	
AADD(aSG1CamposApoio,  {"STATUS" 						,"C"																					,001																					,000				})	
AADD(aSG1CamposApoio,  {"G1_PCOD" 	 			,TAMSX3("G1_COD")[3]					,TAMSX3("G1_COD")[1]					,TAMSX3("G1_COD")[2] 								})	
AADD(aSG1CamposApoio,  {"G1_PDESC" 	   ,TAMSX3("B1_DESC")[3]				,TAMSX3("B1_DESC")[1]				,TAMSX3("B1_DESC")[2] 							})	
AADD(aSG1CamposApoio,  {"G1_PQUANT" 			,TAMSX3("G1_QUANT")[3]			,TAMSX3("G1_QUANT")[1]			,TAMSX3("G1_QUANT")[2] 						})	

AADD(aSG1CamposApoio,  {"G1_COMP" 	 			,TAMSX3("G1_COMP")[3]				,TAMSX3("G1_COMP")[1]				,TAMSX3("G1_COMP")[2] 							})	
AADD(aSG1CamposApoio,  {"G1_COMPALT" 	 ,TAMSX3("G1_COMP")[3]				,TAMSX3("G1_COMP")[1]				,TAMSX3("G1_COMP")[2] 							})		// Ira informar se utilizou componente alternativo
AADD(aSG1CamposApoio,  {"G1_DESC" 	 			,TAMSX3("B1_DESC")[3]				,TAMSX3("B1_DESC")[1]				,TAMSX3("B1_DESC")[2] 							})	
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
AADD(aSG1CamposApoio,  {"B1_IMPORT"				,TAMSX3("B1_IMPORT")[3]		,TAMSX3("B1_IMPORT")[1]		,TAMSX3("B1_IMPORT")[2] 						})	

AADD(aSG1CamposApoio,  {"D4RECNO" 					,TAMSX3("D4_QTDEORI")[3]	,TAMSX3("D4_QTDEORI")[1]	,TAMSX3("D4_QTDEORI")[2] 				})	
AADD(aSG1CamposApoio,  {"D4OP" 								,TAMSX3("D4_OP")[3]						,TAMSX3("D4_OP")[1]						,TAMSX3("D4_OP")[2] 									})	
AADD(aSG1CamposApoio,  {"D4QUANT" 					,TAMSX3("D4_QTDEORI")[3]	,TAMSX3("D4_QTDEORI")[1]	,TAMSX3("D4_QTDEORI")[2] 				})	
AADD(aSG1CamposApoio,  {"D4TRT" 							,TAMSX3("D4_TRT")[3]					,TAMSX3("D4_TRT")[1]					,TAMSX3("D4_TRT")[2] 								})	
AADD(aSG1CamposApoio,  {"D4DELYN" 					,"C"																					,030																					,000 																								})	

AADD(aSG1CamposApoio,  {"B2_SLDDISP"			,TAMSX3("B2_QATU")[3]				,TAMSX3("B2_QATU")[1]				,TAMSX3("B2_QATU")[2] 						})			// Campo Calculado = (Saldo Total Soma Armazens 21 e 75   - Empenho Total Soma Armazens 21 e 75 )
AADD(aSG1CamposApoio,  {"B2_SLDTOTA"			,TAMSX3("B2_QATU")[3]				,TAMSX3("B2_QATU")[1]				,TAMSX3("B2_QATU")[2] 						})			// Saldo Total Soma Armazens 21 e 75
AADD(aSG1CamposApoio,  {"B2_EMPTOTA"			,TAMSX3("B2_QEMP")[3]				,TAMSX3("B2_QEMP")[1]				,TAMSX3("B2_QEMP")[2] 						})			// Empenho Total Soma Armazens 21 e 75

AADD(aSG1CamposApoio,  {"B2_SLD21"					,TAMSX3("B2_QATU")[3]				,TAMSX3("B2_QATU")[1]				,TAMSX3("B2_QATU")[2] 						})			// Saldo Armazens 21
AADD(aSG1CamposApoio,  {"B2_EMP21"					,TAMSX3("B2_QEMP")[3]				,TAMSX3("B2_QEMP")[1]				,TAMSX3("B2_QEMP")[2] 						})			// Empenho Armazens 21

AADD(aSG1CamposApoio,  {"B2_SLD75"					,TAMSX3("B2_QATU")[3]				,TAMSX3("B2_QATU")[1]				,TAMSX3("B2_QATU")[2] 						})			// Saldo Armazens 75
AADD(aSG1CamposApoio,  {"B2_EMP75"					,TAMSX3("B2_QEMP")[3]				,TAMSX3("B2_QEMP")[1]				,TAMSX3("B2_QEMP")[2] 						})			// Empenho Armazens 75

AADD(aSG1CamposApoio,  {"B2_SLDFAL"				,TAMSX3("B2_QATU")[3]				,TAMSX3("B2_QATU")[1]				,TAMSX3("B2_QATU")[2] 						})			// Componente Falta

AADD(aSG1CamposApoio,  {"B2_CM1"		     ,TAMSX3("B2_CM1")[3]	     ,TAMSX3("B2_CM1")[1]				,TAMSX3("B2_CM1")[2] 						})			// Custo Unitario do produto
AADD(aSG1CamposApoio,  {"B2_SALPEDI"			,TAMSX3("B2_SALPEDI")[3]	,TAMSX3("B2_SALPEDI")[1]				,TAMSX3("B2_SALPEDI")[2] 						})			// Qtde prevista p/ entrar
AADD(aSG1CamposApoio,  {"B2_NAOCLAS"			,TAMSX3("B2_NAOCLAS")[3]	,TAMSX3("B2_NAOCLAS")[1]				,TAMSX3("B2_NAOCLAS")[2] 						})			// Quantidade nao Enderecada


For Lk1Next := 1 To Len(aSG1CamposApoio)
				//             01-Nome do Campo             ,02-Tipo Campo                ,03-Tamanho campo    									,04-Decimais Campo
				AADD(aCampos, {aSG1CamposApoio[Lk1Next][01] ,aSG1CamposApoio[Lk1Next][02] ,aSG1CamposApoio[Lk1Next][03]	,aSG1CamposApoio[Lk1Next][04] })	
Next Lk1Next

cNomeArq:=CriaTrab(Nil,.F.)
IF TCCanOpen(cNomeArq)
	TCDelFile(cNomeArq)
ENDIF
DBCreate(cNomeArq,aCampos, "TOPCONN")
DbUseArea(.T.,"TOPCONN",cNomeArq,"SZQ")
DBSelectArea("SZQ")
// cChave := "SEQUENC+G1_PCOD"   //Original
cChave := "G1_COMP"
SZQ->(DbCreateIndex(cNomeArq, cChave,{|| &cChave},.F.))

Return Nil


