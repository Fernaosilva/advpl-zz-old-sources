#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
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




User Function PPBFL10()


Local aArea   				:= GetArea()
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


Gera120FileTemporarios()

//  Return(.T.)

// Nexta etapa é necessario que o array    aSimula   esteja completado paar cada PAI contido em SZ9 - Z9_PPBA10 Campo  Códigos Produto Incentivado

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
									FwMsgRun( ,{|| Gera20PreparaEstrutura() }, , "Processando Estrutura  " + SZ9->Z9_PPBA10 )	
									
									// Atualiza variavel  de ocorrencia codigo Estrutura
									cEstruCriada := cEstruCriada + " " + Upper(AllTrim(SZ9->Z9_PPBA10))

						Endif			

						dbSelectArea("SZ9")
						dbSkip()
Enddo
						

dbSelectArea("cAliasSG1")
dbGotop()
If eof()
			Return(.F.)
Endif
			
dbSelectArea("cAliasSG1")
dbGotop()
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
												// nNecessidade	:= (nQuantPai * sg1->g1_quant) * mv_par02
												nNecessidade	:= 1  // Prima Atua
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
															Gera30AbreEstrutura(	G1_COD,;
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
{Protheus.doc} Gera20PreparaEstrutura() - Prepara carga da estrutura

@param: Nil
@author: Prima - Paulo Melo
@since: 10/10/2016
@version:  1.1
@Uso: NIO8A01
------------------------------------------------------------------------------------------ **/

Static FUNCTION Gera20PreparaEstrutura()

FOR I := 1 TO LEN(aSimula) 

				// Atualiza tabela de materiais necessarios	
				dbSelectArea("cAliasSG1")
    Reclock("cAliasSG1",.T.)
    cAliasSG1->G1_FILIAL      :=   xFilial("SG1")
    cAliasSG1->SEQUENC								:= 		""	  // aTMPESTR[I][1]	// cSeq
    cAliasSG1->G1_PCOD		      :=   mv_par01		// Codigo Pai do Componente
				cAliasSG1->G1_PDESC     		:=   Posicione("SB1",1,xFilial("SB1") + mv_par01, "B1_DESC")   // Descrição Produto PAI
    cAliasSG1->G1_PQUANT      :=   mv_par02		// 	Pai Quantidade

    cAliasSG1->G1_COMP		      :=   aSimula[I,2]										// cAliasSG1->G1_COMP
    cAliasSG1->G1_DESC		      :=   Posicione("SB1",1,xFilial("SB1") + aSimula[I,2], "B1_DESC")   // Descrição Produto Componente
    cAliasSG1->G1_QUANT      	:=   aSimula[I,6]
    cAliasSG1->G1_NIV 	      	:=   aSimula[I,1]
				cAliasSG1->B1_TIPO			     :=   Posicione("SB1",1,xFilial("SB1") + aSimula[I,2], "B1_TIPO") 
    cAliasSG1->B1_GRUPO	      :=   Posicione("SB1",1,xFilial("SB1") + aSimula[I,2], "B1_GRUPO") 
				cAliasSG1->B1_UM				      :=   Posicione("SB1",1,xFilial("SB1") + aSimula[I,2], "B1_UM") 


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
AADD(aSG1CamposApoio,  {"SEQUENC"  				,"C"																					,008																					,0				})	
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
DbUseArea(.T.,"TOPCONN",cNomeArq,"cAliasSG1")
DBSelectArea("cAliasSG1")
// cChave := "SEQUENC+G1_PCOD"   //Original
cChave := "G1_COMP"
cAliasSG1->(DbCreateIndex(cNomeArq, cChave,{|| &cChave},.F.))

Return Nil


