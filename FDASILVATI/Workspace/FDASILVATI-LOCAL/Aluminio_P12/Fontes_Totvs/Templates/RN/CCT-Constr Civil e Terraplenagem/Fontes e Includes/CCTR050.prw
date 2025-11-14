#include "CCTR050.ch"
#include "topconn.ch"
#DEFINE CHRCOMP If(aReturn[4]==1,15,18)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CCTR050  ³ Autor ³ Rodrigo Antonio		³ Rev. ³ 14.08.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao dos quantitativos previstos do projeto por frente ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTR050()
Local cDesc1   := STR0001 //"Este relatorio ira imprimir os quantitativos previstos para a execucao do projeto de acordo com parametros solicitados. O folder 'filtro' permite a criacao de um filtro especifico do usuario para produtos a serem considerados no processamento do relatorio."
Local cDesc2   := "" 
Local cDesc3   := ""
Local cString  := "SB1"
Local lDic     := .F.
Local lComp    := .T.
Local lFiltro  := .T.
Local wnrel    := "CCTR050"

Private NomeProg:= "CCTR050"
Private Titulo  := "Quantitativos previstos por frente"
Private Tamanho := "M"   // P/M/G
Private Limite  := 132   // 80/132/220
Private nLi     := 100 // Contador de Linhas
Private aOrdem  := {"FRENTE+TAREFA+PRODUTO+DESPESA","FRENTE+PRODUTO+DESPESA",} //"PROJETO+PRODUTO+DESPESA"###"TAREFA+PRODUTO+DESPESA"
Private cPerg   := "CCT050"  // Pergunta do Relatorio
Private aReturn := { STR0005, 1, STR0006, 1, 2, 1, "",1 }   //"Zebrado"###"Administracao"
						//[1] Reservado para Formulario
						//[2] Reservado para N§ de Vias
						//[3] Destinatario
						//[4] Formato => 1-Comprimido 2-Normal
						//[5] Midia   => 1-Disco 2-Impressora
						//[6] Porta ou Arquivo 1-LPT1... 4-COM1...
						//[7] Expressao do Filtro
						//[8] Ordem a ser selecionada
						//[9]..[10]..[n] Campos a Processar (se houver)

Private lEnd    := .F.// Controle de cancelamento do relatorio
Private m_pag   := 1  // Contador de Paginas
Private nLastKey:= 0  // Controla o cancelamento da SetPrint e SetDefault

AjustaSX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Projeto   de ?                                              ³
//³ MV_PAR02 : Ate?                                                        ³
//³ MV_PAR03 : Data projeto de                                    		   ³
//³ MV_PAR04 : Data projeto ate                                   		   ³
//³ MV_PAR05 : Versao ?		Branco = Atual                                  ³
//³ MV_PAR06 : Periodo de                                    		         ³
//³ MV_PAR07 : Periodo ate                                   		         ³
//³ MV_PAR08 : Frente de                                     		         ³
//³ MV_PAR09 : Frente Ate                                    		         ³
//³ MV_PAR10 : Tarefa de                                     		         ³
//³ MV_PAR11 : Tarefa Ate                                    		         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,aOrdem,lComp,Tamanho,lFiltro)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	Set Filter to
	Return
Endif

SetDefault(aReturn,cString)

cFilterUser := aReturn[7]

RptStatus( {|lEnd| PMR150Imp(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

Set Device To Screen

If ( aReturn[5] = 1 )
	dbCommitAll()
	Set Printer To
	OurSpool(wnrel)
Endif


MS_FLUSH()

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PMR150IMP³ Autor ³ Edson Maricate                ³ Data ³19.06.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a impressao do detalhe do relatorio                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Pmr150Imp(lEnd)

Local aArea		:= GetArea()
Local aArrayABC	:= {}
Local nCustoTrf := 0
Local nCustoPrj := 0
Local nCustoPer := 0
Local nPercAcm	:= 0
Local nQuantAFA := 0
Local nValorAFB := 0
Local nDecCst	:= TamSX3("AF9_CUSTO")[2]
Local cPictQuant := ""
Local aAreaAFA  := GetArea("AFA")
Local lRevAtu   := .F.
Local mvpar05ant
Local nX 		:= 0
Local cTrunca	:= "1"
Local nTsk	:=	0
Local nGrp	:=	0
Local aRecursos	:=	{}        
local cTrfAtu := "OLD"
Local cFrenteOld := "OLD"
Private Cabec1	
Private Cabec2

Do Case 
	Case aReturn[8] == 1
		//Tarefa       Descricao            Tp.     Codigo           Descricao       UM        Quantidade            Valor  %Proj.  %Acum.           
		//123456789012 12345678901234567890 XXX 123456789012345 12345678901234567890 12    9,999,999.9999 999,999,999,999.99 999.99% 999.99%
		//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
		//0         1         2         3         4         5         6         7         8         9         0         1         2         
  		//0                                                                                                   1                            
		Cabec1	:= STR0008 		//"Tarefa       Descricao            Tp.     Codigo           Descricao       UM        Quantidade            Valor  %Proj.  %Acum."
		Cabec2	:= ""
	Case aReturn[8] == 2
		//Tp.      Codigo                  Descricao                       UM         Quantidade                 Valor     %Proj.     %Acum.
		//XXX  123456789012345   1234567890123456789012345678901234567890  12     9,999,999.9999    999,999,999,999.99    999.99%    999.99%
		//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
		//0         1         2         3         4         5         6         7         8         9         0         1         2         
  		//0                                                                                                   1                            
		Cabec1	:= STR0007 //"Tp.      Codigo                  Descricao                       UM         Quantidade                 Valor     %Proj.     %Acum."
		Cabec2	:= ""		
EndCase

PmsNewProc()

// formato da picture na coluna quantidade 
cPictQuant := PesqPict("AFA", "AFA_QUANT")
lRevAtu    := Empty(mv_par05)
RestArea(aAreaAFA)

dbSelectArea("AF8")
dbSetOrder(1)
dbSeek(xFilial("AF8") + mv_par01,.T.)
While !Eof() .And. xFilial("AF8") == AF8->AF8_FILIAL ;
			 .And. AF8->AF8_PROJET <= mv_par02
	PmsIncProc()
	If AF8->AF8_DATA > mv_par04 .Or. AF8->AF8_DATA < mv_par03
		dbSelectArea("AF8")
		dbSkip()
		Loop
	EndIf
	nLi := 0
	nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
	nLi++
	nTotal	  := 0
	aArrayABC := {}
	nPercAcm  := 0
	mvpar05Ant := mv_par05

	If FieldPos("AF8_TRUNCA") > 0
		cTrunca:=AF8->AF8_TRUNCA
	Else
		cTrunca:="1"
	EndIf

	If lRevAtu
		mv_par05 := AF8->AF8_REVISA
   Else
      If mv_par05 > AF8->AF8_REVISA
         mv_par05 := AF8->AF8_REVISA
      EndIf
   EndIf      
	aAuxHand	:= PmsIniCOTP(AF8->AF8_PROJET,mv_par05,CTOD("31/12/2040"))
	nCustoPrj	:= PmsRetCOTP(aAuxHand,2,Padr(AF8->AF8_PROJET,Len(AFC->AFC_EDT)))[1]
	nCustoPer	:= 0
	@ nLi,000 PSAY STR0009 + AF8->AF8_PROJET + " - " + AF8->AF8_DESCRI  //"Projeto :"
	nLi++
	@ nLi,000 PSAY STR0010+ mv_par05 //"Versao  :"
	nLi++
	nLi++	
	If lEnd
		Exit
	Endif	

//		Case aReturn[8] == 1 //FRENTE+TAREFA+PRODUTO+DESPESA
			Cabec1	:= STR0008 //"Tarefa       Descricao            Tp.     Codigo           Descricao         UM      Quantidade              Valor  %Proj.  %Acum."
			Cabec2	:= ""
			PmsIncProc(,,,'Verificando frentes alocadas')			
			cQuery	:=	" SELECT LL1_CODFRT, AFA_TAREFA,AF9.R_E_C_N_O_ AF9_RECNO,AF9_QUANT ,LL1_EXEC,AFA.R_E_C_N_O_ AFA_RECNO ,AFA_PRODUT,B1_DESC ,AFA_QUANT,AFA_RECURS,AFA_CUSTD,AFA_MOEDA "
			cQuery	+=	" FROM "
			cQuery	+=	RetSqlName("AFA") + " AFA LEFT JOIN " + RetSqlName("SB1") + " SB1 ON (B1_FILIAL= AFA_FILIAL AND B1_COD=AFA_PRODUT AND SB1.D_E_L_E_T_ <> '*') , "
			cQuery	+=	RetSqlName("LL1") + " LL1 LEFT JOIN " + RetSqlName("AF9") + " AF9 ON (LL1_FILIAL = AF9_FILIAL AND LL1_PROJET = AF9_PROJET  AND LL1_REVISA = AF9_REVISA AND LL1_TAREFA = AF9_TAREFA AND AF9.D_E_L_E_T_ <> '*')"
			cQuery	+=	" WHERE "
			cQuery	+=	" AFA.AFA_FILIAL ='" + xFilial("AFA") + "'" 			
			//ÚÄÄÄÄÄÄÄ¿
			//³Filtros³
			//ÀÄÄÄÄÄÄÄÙ						
			cQuery	+=	" AND AFA.AFA_PROJET = '"+AF8->AF8_PROJET+"' "            	
			cQuery	+=	" AND AFA.AFA_REVISA = '"+mv_par05+"' "            	
			cQuery	+=	" AND LL1.LL1_CODFRT BETWEEN '"+MV_PAR08+"' AND '"+MV_PAR09+"'"             	
			cQuery	+=	" AND AFA.AFA_TAREFA >= '"+MV_PAR10+"'   "            				
			cQuery	+=	" AND AFA.AFA_TAREFA <= '"+MV_PAR11+"'   "            							
			cQuery	+=	" AND AFA_TAREFA = LL1_TAREFA"
			cQuery	+=	" AND AFA.AFA_FILIAL = LL1.LL1_FILIAL "
			cQuery	+=	" AND AFA.AFA_PROJET = LL1.LL1_PROJET "
			cQuery	+=	" AND AFA.AFA_REVISA = LL1.LL1_REVISA "
			cQuery	+=	" AND AFA.AFA_TAREFA = LL1.LL1_TAREFA "
			cQuery	+=	" AND AFA.D_E_L_E_T_ <> '*' "
			cQuery	+=	" AND LL1.D_E_L_E_T_ <> '*'	"		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Remover quando virar tamplete, somente para a Queiroz.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			cQuery	+=	" AND AFA_RECURS NOT IN ('100','200','300','400','500','999')"			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Fim do Remover.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			cQuery	+=	" ORDER BY LL1_CODFRT,AFA_TAREFA,AFA_PRODUT " 
			cQuery	:=	ChangeQuery(cQuery)  
		 	TCQUERY cQuery New Alias QRYTRB
		   	DbSelectArea('QRYTRB')
			QRYTRB->(DbGoTop())
		   	aArrayABC	:=	{}
			aItemInfo   := {}    
		   	nCustoRecurso	:=	0
			While QRYTRB->(!Eof()) 
				nPercExec	:=	(QRYTRB->LL1_EXEC)/100	
				PmsIncProc()		                        					
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calculo do Produto.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				nQuantAFA := PmsPrvAFA(QRYTRB->AFA_RECNO,mv_par06,mv_par07,QRYTRB->AF9_RECNO) * nPercExec
				nPosABC := aScan(aArrayABC,{|x| x[1]=="SB1"+QRYTRB->AFA_TAREFA .And. x[2]==QRYTRB->AFA_PRODUT})
				If nPosABC > 0
					aArrayABC[nPosABC][3] += nQuantAFA
					aArrayABC[nPosABC][4] += xMoeda(PmsTrunca(cTrunca,nQuantAFA * QRYTRB->AFA_CUSTD,nDecCst,QRYTRB->AF9_QUANT),QRYTRB->AFA_MOEDA,1)
				Else
					If !Empty(QRYTRB->AFA_PRODUT)
						aAdd(aArrayABC,{"SB1"+QRYTRB->AFA_TAREFA,QRYTRB->AFA_PRODUT,nQuantAFA,xMoeda(PmsTrunca(cTrunca,nQuantAFA * QRYTRB->AFA_CUSTD,nDecCst,QRYTRB->AF9_QUANT),QRYTRB->AFA_MOEDA,1),QRYTRB->AFA_TAREFA,QRYTRB->LL1_CODFRT})
					Else
						aAdd(aArrayABC,{"REC"+QRYTRB->AFA_TAREFA,QRYTRB->AFA_RECURS,nQuantAFA,xMoeda(PmsTrunca(cTrunca,nQuantAFA * QRYTRB->AFA_CUSTD,nDecCst,QRYTRB->AF9_QUANT),QRYTRB->AFA_MOEDA,1),QRYTRB->AFA_TAREFA,QRYTRB->LL1_CODFRT})
					Endif                                       					
				EndIf				
				QRYTRB->(DbSkip())
			EndDo
			DbselectArea("QRYTRB")
			DbCloseArea()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula das Despesas.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery	:=	" SELECT LL1_CODFRT, AFB_TAREFA,AF9.R_E_C_N_O_ AF9_RECNO,AF9_QUANT,LL1_EXEC,AFB.R_E_C_N_O_ AFB_RECNO ,AFB_MOEDA 
			cQuery	+=	" FROM "			
			cQuery	+=	RetSqlName("AFB") + " AFB, "
			cQuery	+=	RetSqlName("LL1") + " LL1 LEFT JOIN "+ RetSqlName("AF9") +" AF9 ON (LL1_FILIAL = AF9_FILIAL AND LL1_PROJET = AF9_PROJET  AND LL1_REVISA = AF9_REVISA AND LL1_TAREFA = AF9_TAREFA AND AF9.D_E_L_E_T_ <> '*')"
			cQuery	+=	" WHERE "
			cQuery	+=	" AFB.AFB_FILIAL ='" + xFilial("AFB") + "'" 			
			cQuery  += "  AND AFB_TAREFA = LL1_TAREFA"                        
			//ÚÄÄÄÄÄÄÄ¿
			//³Filtros³
			//ÀÄÄÄÄÄÄÄÙ						
			cQuery	+=	" AND AFB.AFB_PROJET = '"+AF8->AF8_PROJET+"' "            	
			cQuery	+=	" AND AFB.AFB_REVISA = '"+mv_par05+"' "            	
			cQuery	+=	" AND LL1.LL1_CODFRT BETWEEN '"+MV_PAR08+"' AND '"+MV_PAR09+"'"             	
			cQuery	+=	" AND AFB.AFB_TAREFA >= '"+MV_PAR10+"'   "            				
			cQuery	+=	" AND AFB.AFB_TAREFA <= '"+MV_PAR11+"'   "            							
			cQuery	+=	" AND AFB_FILIAL = LL1_FILIAL "
			cQuery	+=	" AND AFB_PROJET = LL1_PROJET "
			cQuery	+=	" AND AFB_REVISA = LL1_REVISA  "
			cQuery	+=	" AND AFB_TAREFA = LL1_TAREFA "			
			cQuery	+=	" AND AFB.D_E_L_E_T_ <> '*'"
			cQuery	+=	" AND LL1.D_E_L_E_T_ <> '*'	"		
			cQuery	+=	" ORDER BY LL1_CODFRT,AFB_TAREFA"
		
			TCQUERY cQuery New Alias QRYTRB
		   	DbSelectArea('QRYTRB')
			QRYTRB->(DbGoTop())
			While QRYTRB->(!Eof()) 
				nPercExec	:=	(QRYTRB->LL1_EXEC)/100	
				PmsIncProc()		                        					
				nValorAFB:= PmsPrvAFB(AFB->(RecNo()),mv_par06,mv_par07,QRYTRB->AF9_RECNO)[1] * nPercExec
				nPosABC := aScan(aArrayABC,{|x| x[1]=="DSP"+AFB->AFB_TAREFA .And. x[2]==AFB->AFB_DESCRI})
				If nPosABC > 0						   
					aArrayABC[nPosABC][4] += PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,QRYTRB->AF9_QUANT)
				Else
					aAdd(aArrayABC,{"DSP"+AFB->AFB_TAREFA,AFB->AFB_DESCRI,0,PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,QRYTRB->AF9_QUANT),AFB->AFB_TAREFA,QRYTRB->LL1_CODFRT})
				EndIf
			    QRYTRB->(DbSkip())
		    Enddo
   			DbselectArea("QRYTRB")
			DbCloseArea()
		Do Case 
			Case aReturn[8] == 1
			aArrayABC 	:= aSort(aArrayABC,,,{|x,y|x[6]+x[5] < y[6]+y[5]})
			If Len(aArrayABC) > 0 .Or. lEnd
				For nx := 1 to Len(aArrayABC)			
					If cFrenteOld != aArrayABC[nx,6]
						cFrenteOld := aArrayABC[nx,6]
						If nX != 1
							nLi++      				
							@ nLi,076 PSAY STR0012 //"Total da Tarefa....."
							@ nLi,096 PSAY nCustoTrf  Picture "@E 999,999,999,999.99"
							@ nLi,115 PSAY nCustoTrf /nCustoPrj*100 Picture "@E 999.99%"
							@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
						Endif
						If nCustoRecurso > 0 
							nLi++      				
							@ nLi,075 PSAY "Total da frente"
							@ nLi,096 PSAY nCustoRecurso  Picture "@E 999,999,999,999.99"
							nCustoRecurso := 0
						Endif
						nLi++
						@ nLi,000 PSAY "Frente : "+aArrayABC[nx,6] // +" - "+Posicione("AE8", 1, xFilial() + aRecursos[nGrp,1], "AE8_DESCRI")
      					nLi++
      					//Nova tarefa
      					nCustoTrf := 0
						nLi++
						nLi++
	  					cTrfAtu	:= aArrayABC[nX,5]      					      					      					
      					AF9->(dbSetOrder(1))
						AF9->(dbSeek(xFilial()+AF8->AF8_PROJET+mv_par05+aArrayABC[nx,5]))
						@ nLi,000 PSAY AF9->AF9_TAREFA						
						If Len(AF9->AF9_TAREFA) > 12
							nLi++
						EndIf
						@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,19)								
						If nX!=Len(aArrayABC) 
							cTrfAtu := aArrayABC[nx+1,5]
						EndIf
   					ElseIf cTrfAtu != aArrayABC[nX,5] //Mudou a terefa na mesma frente
						If nX != 1      				
							nLi++
							@ nLi,076 PSAY STR0012 //"Total da Tarefa....."
							@ nLi,096 PSAY nCustoTrf  Picture "@E 999,999,999,999.99"
							@ nLi,115 PSAY nCustoTrf /nCustoPrj*100 Picture "@E 999.99%"
							@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
						Endif
						nCustoTrf := 0
						nLi++
						nLi++
	  					cTrfAtu	:= aArrayABC[nX,5]      					      					      					
      					AF9->(dbSetOrder(1))
						AF9->(dbSeek(xFilial()+AF8->AF8_PROJET+mv_par05+aArrayABC[nx,5]))
						@ nLi,000 PSAY AF9->AF9_TAREFA						
						If Len(AF9->AF9_TAREFA) > 12
							nLi++
						EndIf
						@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,19)								
						If nX!=Len(aArrayABC) 
							cTrfAtu := aArrayABC[nx+1,5]
						EndIf
      				Endif

      				If lEnd
		      			nLi++
						@ nLi,000 PSAY "*** Cancelado pelo operador***"
						Exit
					Endif				
					If nLi > 58
						nLi := 0
						nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
						nLi++
					EndIf							
					Do Case
						Case Substr(aArrayABC[nx,1],1,3)=="SB1"
								SB1->(dbSetOrder(1))
								SB1->(dbSeek(xFilial()+aArrayABC[nx,2]))
								@ nLi,034 PSAY "PRD"
								@ nLi,038 PSAY SB1->B1_COD
								@ nLi,054 PSAY Substr(SB1->B1_DESC,1,20)
								@ nLi,075 PSAY SB1->B1_UM
								@ nLi,081 PSAY aArrayABC[nx,3] Picture cPictQuant  // "@E 999999999999.9999"
								@ nLi,096 PSAY aArrayABC[nx,4] Picture "@E 999,999,999,999.99"
								@ nLi,115 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
								nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
								@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
								nLi++
								nCustoTrf += aArrayABC[nx,4]
							Case Substr(aArrayABC[nx,1],1,3)=="REC"									
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³REMOVER PARA VIRAR TEMPLATE³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
								AE8->(dbSetOrder(1))
								AE8->(dbSeek(xFilial()+aArrayABC[nx,2]))
								IF AE8->AE8_RECFRT <> '2'     
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Fim do Remover.³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								@ nLi,034 PSAY "REC"
								@ nLi,038 PSAY AE8->AE8_RECURS
								@ nLi,054 PSAY Substr(AE8->AE8_DESCRI,1,20)
								@ nLi,075 PSAY SB1->B1_UM
								@ nLi,081 PSAY aArrayABC[nx,3] Picture cPictQuant  // "@E 999999999999.9999"
								@ nLi,096 PSAY aArrayABC[nx,4] Picture "@E 999,999,999,999.99"
								@ nLi,115 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
								nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
								@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
								nLi++
 								nCustoTrf += aArrayABC[nx,4]
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³REMOVER PARA VIRAR TEMPLATE³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
								Endif
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Fim do Remover.³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
														
							Case Substr(aArrayABC[nx,1],1,3)=="DSP"
								@ nLi,034 PSAY "DSP"
								@ nLi,054 PSAY Substr(aArrayABC[nx,2],1,20)
								@ nLi,096 PSAY aArrayABC[nx,4] Picture "@E 999,999,999,999.99"
								@ nLi,115 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
								nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
								@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
								nLi++
								nCustoTrf += aArrayABC[nx,4]
							EndCase
							nCustoPer 	+= aArrayABC[nx,4]
							nCustoRecurso	+= aArrayABC[nx,4]							
						Next nX
					EndIf
				If nLi > 56
					nLi := 0
					nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
					nLi++
				EndIf  
	@ nLi,076 PSAY STR0012 //"Total da Tarefa....."
	@ nLi,096 PSAY nCustoTrf  Picture "@E 999,999,999,999.99"
	@ nLi,115 PSAY nCustoTrf /nCustoPrj*100 Picture "@E 999.99%"
	@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
	nLi++						
	@ nLi,075 PSAY "Total da frente"
	@ nLi,096 PSAY nCustoRecurso  Picture "@E 999,999,999,999.99"
	nLi++
	@ nLi,075 PSAY "Total do Periodo"
	@ nLi,096 PSAY nCustoPer  Picture "@E 999,999,999,999.99"
	nLi++
	@ nLi,075 PSAY "Total do Projeto"
	@ nLi,096 PSAY nCustoPrj  Picture "@E 999,999,999,999.99"
	nLi++ 
	Case aReturn[8] == 2		
		Cabec1	:= STR0008 //"Tarefa       Descricao            Tp.     Codigo           Descricao         UM      Quantidade              Valor  %Proj.  %Acum."
		Cabec2	:= ""
		If Len(aArrayABC) > 0 .Or. lEnd
//			aArrayABC 	:= aSort(aArrayABC,,,{|x,y|x[1]+x[2] < y[1]+y[2]})
			aArrayABC 	:= aSort(aArrayABC,,,{|x,y|x[6]+x[5] < y[6]+y[5]})
			nCustoRecurso := 0 
			For nx := 1 to Len(aArrayABC)
				If cFrenteOld != aArrayABC[nX,6]
					If nCustoRecurso > 0 
						@ nLi,075 PSAY "Total da frente"
						@ nLi,096 PSAY nCustoRecurso  Picture "@E 999,999,999,999.99"
						nLi++						
						nCustoRecurso := 0
					Endif

					cFrenteOld := aArrayABC[nX,6]
   					nLi++
					@ nLi,000 PSAY "Frente : "+  aArrayABC[nX,6]///aRecursos[nGrp,1] +" - "+Posicione("AE8", 1, xFilial() + aRecursos[nGrp,1], "AE8_DESCRI")
 					nLi++   
   				Endif                        				
				If lEnd
    				nLi++
					@ nLi,000 PSAY "*** Cancelado pelo operador***"
					Exit
				Endif	
			
//					cProdAtu		:= aArrayABC[1,1]+aArrayABC[1,2]
			
				If nLi > 58
					nLi := 0
					nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
					nLi++
				EndIf
				Do Case
							//Case aArrayABC[nx,1]=="SB1"
						Case Substr(aArrayABC[nx,1],1,3)=="SB1"
								SB1->(dbSetOrder(1))
								SB1->(dbSeek(xFilial()+aArrayABC[nx,2]))
								@ nLi,000 PSAY "PRD"
								@ nLi,005 PSAY SB1->B1_COD
								@ nLi,023 PSAY Substr(SB1->B1_DESC,1,30)
								@ nLi,065 PSAY SB1->B1_UM
								@ nLi,072 PSAY aArrayABC[nx,3] Picture cPictQuant  // "@E 999999999999.9999"
								@ nLi,090 PSAY aArrayABC[nx,4] Picture "@E 999,999,999,999.99"
								@ nLi,112 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
								nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
								@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
								nLi++
//							Case aArrayABC[nx,1]=="REC"
						Case Substr(aArrayABC[nx,1],1,3)=="REC"
								AE8->(dbSetOrder(1))
								AE8->(dbSeek(xFilial()+aArrayABC[nx,2]))
								
								IF AE8->AE8_RECFRT<>'2'
									@ nLi,000 PSAY "REC"
									@ nLi,005 PSAY AE8->AE8_RECURS
									@ nLi,023 PSAY Substr(AE8->AE8_DESCRI,1,30)
									@ nLi,065 PSAY "HR"
									@ nLi,072 PSAY aArrayABC[nx,3] Picture cPictQuant  // "@E 999999999999.9999"
									@ nLi,090 PSAY aArrayABC[nx,4] Picture "@E 999,999,999,999.99"
									@ nLi,112 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
									nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
									@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
									nLi++
								ENDIF
//							Case aArrayABC[nx,1]=="DSP"
							Case Substr(aArrayABC[nx,1],1,3)=="DSP"
								@ nLi,000 PSAY "DSP"
								@ nLi,023 PSAY aArrayABC[nx,2]
								@ nLi,072 PSAY aArrayABC[nx,3] Picture cPictQuant  // "@E 999999999999.9999"
								@ nLi,090 PSAY aArrayABC[nx,4] Picture "@E 999,999,999,999.99"
								@ nLi,112 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
								nPercAcm += aArrayABC[nx,4]/nCustoPrj*100				
								@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
								nLi++
						EndCase
						nCustoPer 	+= aArrayABC[nx,4]
						nCustoRecurso	+= aArrayABC[nx,4]
					Next nX
					If nLi > 56
						nLi := 0
						nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
						nLi++
					EndIf  
/*					nLi++
					@ nLi,075 PSAY "Total da frente"
					@ nLi,096 PSAY nCustoRecurso  Picture "@E 999,999,999,999.99"
					nLi++*/
				Endif	
			nLi++						
			@ nLi,075 PSAY "Total da frente"
			@ nLi,096 PSAY nCustoRecurso  Picture "@E 999,999,999,999.99"
			nLi++
			@ nLi,075 PSAY "Total do Periodo"
			@ nLi,096 PSAY nCustoPer  Picture "@E 999,999,999,999.99"
			nLi++
			@ nLi,075 PSAY "Total do Projeto"
			@ nLi,096 PSAY nCustoPrj  Picture "@E 999,999,999,999.99"
			nLi++
	
	EndCase
	mv_par05 :=  mvpar05Ant
	dbSelectArea("AF8")
	dbSkip()
End
		
Roda(0,"",Tamanho)	

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Edson Maricate      º Data ³  06/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMSR150 AP7                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local aHelpPor1	:= {}
Local aHelpEng1	:= {}
Local aHelpSpa1	:= {}
Local aHelpPor2	:= {}
Local aHelpEng2	:= {}
Local aHelpSpa2	:= {}
Local aHelpPor3	:= {}
Local aHelpEng3	:= {}
Local aHelpSpa3	:= {}


Aadd( aHelpPor, "Informe a data inicial a ser considerada" )
Aadd( aHelpPor, "no periodo de analise do relatorio.     " )
Aadd( aHelpPor, "                                        " )

Aadd( aHelpEng, "                                        " )
Aadd( aHelpEng, "                                        " )
Aadd( aHelpEng, "                                        " )

Aadd( aHelpSpa, "                                        " )
Aadd( aHelpSpa, "                                        " )
Aadd( aHelpSpa, "                                        " )

Aadd( aHelpPor1, "Informe a data final a ser considerada  " )
Aadd( aHelpPor1, "no periodo de analise do relatorio.     " )
Aadd( aHelpPor1, "                                        " )

Aadd( aHelpEng1, "                                        " )
Aadd( aHelpEng1, "                                        " )
Aadd( aHelpEng1, "                                        " )

Aadd( aHelpSpa1, "                                        " )
Aadd( aHelpSpa1, "                                        " )
Aadd( aHelpSpa1, "                                        " )
                                                                                             
Aadd( aHelpPor2, "Informe o recurso inicial para o qual   " )
Aadd( aHelpPor2, "serao filtradas as tarefas.             " )
Aadd( aHelpPor2, "Este filtro pode ser utilizado para im- " )
Aadd( aHelpPor2, "primir as tarefas da estrutura de um    " )
Aadd( aHelpPor2, "projeto, nas que somente esta envolvido " )
Aadd( aHelpPor2, "um determinado grupo de recursos.       " )

Aadd( aHelpEng2, "                                        " )
Aadd( aHelpEng2, "                                        " )

Aadd( aHelpSpa2, "                                        " )
Aadd( aHelpSpa2, "                                        " )

Aadd( aHelpPor3, "Informe o recurso final para o qual     " )
Aadd( aHelpPor3, "serao filtradas as tarefas.             " )
Aadd( aHelpPor3, "Este filtro pode ser utilizado para im- " )
Aadd( aHelpPor3, "primir as tarefas da estrutura de um    " )
Aadd( aHelpPor3, "projeto, nas que somente esta envolvido " )
Aadd( aHelpPor3, "um determinado grupo de recursos.       " )


Aadd( aHelpEng3, "                                        " )
Aadd( aHelpEng3, "                                        " )

Aadd( aHelpSpa3, "                                        " )
Aadd( aHelpSpa3, "                                        " )



PutSx1( "CCT050", "06","Periodo de         ?","Periodo de         ?","Periodo de         ?","mv_ch6","D",8,0,1,"G","","","","",;
	"mv_par06","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

PutSx1( "CCT050", "07","Periodo Ate        ?","Periodo Ate        ?","Periodo Ate        ?","mv_ch7","D",8,0,1,"G","","","","",;
	"mv_par07","","","","","","","","","","","","","","","","",aHelpPor1,aHelpEng1,aHelpSpa1)

PutSx1( "CCT050", "08","Frente  de         ?","Frente de         ?","Frente de         ?","mv_ch8","C",15,0,1,"G","","","","",;
	"mv_par08","","","","","","","","","","","","","","","","",aHelpPor2,aHelpEng2,aHelpSpa2)

PutSx1( "CCT050", "09","Frente  Ate        ?","Frente   Ate        ?","Frente Ate        ?","mv_ch9","C",15,0,1,"G","","","","",;
	"mv_par09","","","","","","","","","","","","","","","","",aHelpPor3,aHelpEng3,aHelpSpa3)

PutSx1( "CCT050", "10","Tarefa  de         ?","Tarefa de         ?","Tarefa de         ?","mv_cha","C",12,0,1,"G","","","","",;
	"mv_par10","","","","","","","","","","","","","","","","",aHelpPor2,aHelpEng2,aHelpSpa2)

PutSx1( "CCT050", "11","Tarefa  Ate        ?","Tarefa   Ate        ?","Tarefa Ate        ?","mv_chb","C",12,0,1,"G","","","","",;
	"mv_par11","","","","","","","","","","","","","","","","",aHelpPor3,aHelpEng3,aHelpSpa3)


Return
