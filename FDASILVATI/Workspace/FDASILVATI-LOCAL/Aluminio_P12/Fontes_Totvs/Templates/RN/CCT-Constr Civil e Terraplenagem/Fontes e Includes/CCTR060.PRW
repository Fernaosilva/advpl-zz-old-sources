#include "CCTR060.ch"
#DEFINE CHRCOMP If(aReturn[4]==1,15,18)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CCTR060  ³ Autor ³ Rodrigo Antonio	    ³ Data ³ 21.08.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de alocacao de recursos por frente               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Template CCTR											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTR060()

Local cDesc1   := STR0001 //"Este relatorio ira imprimir os detalhes da alocacao dos recursos nos projetos no periodo e frente solicitado."
Local cDesc2   := "" 
Local cDesc3   := ""
Local cString  := "AF9"
Local lDic     := .F.
Local lComp    := .T.
Local lFiltro  := .T.
Local wnrel    := "CCTR060"

Private nomeprog:= "CCTR060"
Private Titulo  := STR0002 //"Alocacao de Recursos"
Private Tamanho := "G"   // P/M/G
Private Limite  := 220   // 80/132/220
Private nLi     := 100 // Contador de Linhas
Private aOrdem  := {STR0003,STR0004,STR0012,"PROJETO+GRUPO DE TAREFAS+TAREFA+RECURSO"}  // Ordem do Relatorio //"PROJETO+TAREFA"###"RECURSO+DATA DE ALOCACAO" //"EQUIPE+DATA DE ALOCACAO"
Private cPerg   := "CCT060"  // Pergunta do Relatorio
Private aReturn := { STR0005, 1, STR0006, 1, 2, 1, "",1 } //"Zebrado"###"Administracao"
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Projeto de ?                                                ³
//³ MV_PAR02 : Projeto Ate?                                                ³
//³ MV_PAR03 : Data projeto de                                             ³
//³ MV_PAR04 : Data projeto ate                                            ³
//³ MV_PAR05 : Versao                                                      ³
//³ MV_PAR06 : Fase                                                        ³
//³ MV_PAR07 : Recurso de ?                                                ³
//³ MV_PAR08 : Recurso Ate?                                                ³
//³ MV_PAR09 : Alocacao de?                                                ³
//³ MV_PAR10 : Alocacao Ate?                                               ³
//³ MV_PAR11 : Considerar tarefas?                                         ³
//³ MV_PAR12 : Equipe de                                                   ³
//³ MV_PAR13 : Equipe ate                                                  ³
//³ MV_PAR14 : Frente de                                                   ³
//³ MV_PAR15 : Frente ate                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,aOrdem,lComp,Tamanho,lFiltro)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	dbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

RptStatus( {|lEnd| U_CCT060Imp(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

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
±±³Programa  ³CCT060Imp³ Autor ³ Edson Maricate                ³ Data ³19.06.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a impressao do detalhe do relatorio                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function CCT060Imp()
Local aArea		:= GetArea()
Local nTotal	:= 0
Local nQuantAFA := 0
Local nDecCst	:= TamSX3("AF9_CUSTO")[2]
Local cTrunca	:= "1"
Local cRecurso	:=	""
Local cEquipe 	:=	""
Local cProjeto	:=	""
Local nTotalGrp := 0
Local nTotalG	:= 0
Local nTotalFt  := 0 
Local cFrenteOld :=""
Local cDescFrente := ""
Do Case
	//----------------------------------
	// PROJETO + TAREFA
	//----------------------------------	

	Case aReturn[8] == 1
		Cabec1	:= STR0007 //"TAREFA                                                     RECURSO                                                        DATA INICIO        DATA FINAL        %ALOC    QUANTIDADE  UM       CUSTO PRV.         TOTAL PREV."
		Cabec2	:= ""
		SetRegua(AFA->(LastRec()))
	
		dbSelectArea("AF8")
		dbSetOrder(1) // AF8_FILIAL + AF8_PROJET
		MSSeek(xFilial("AF8") + mv_par01,.T.)
		While !Eof() .And. xFilial("AF8") == AF8->AF8_FILIAL ;
					 .And. AF8->AF8_PROJET <= mv_par02
			If FieldPos("AF8_TRUNCA") > 0
				cTrunca:=AF8->AF8_TRUNCA
			Else
				cTrunca:="1"
			EndIf
			If nLi > 58
				nLi := 0
				nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
				nLi++
			EndIf

			cRevisa := If(Empty(mv_par05),AF8->AF8_REVISA,mv_par05) 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Procura todas tarefas das frentes do filtro.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			LL1->(DbSetOrder(3)) //LL1_FILIAL, LL1_PROJET, LL1_REVISA,LL1_CODFRT, LL1_TAREFA
			LL1->(DbSeek (xFilial("LL1") +AF8->AF8_PROJET+AF8->AF8_REVISA+ MV_PAR14 ),.T.)
			cFrenteOld := ""
			nTotalFt :=0
			While LL1->(!EOF() .And. LL1_PROJET == AF8->AF8_PROJET .And. LL1_REVISA == AF8->AF8_REVISA .AND.;
						LL1_CODFRT <= MV_PAR15 )
					 	
				dbSelectArea("AFA")
				dbSetOrder(1)
				MSSeek(xFilial()+AF8->AF8_PROJET+cRevisa+LL1->LL1_TAREFA)
				While !Eof() .And. xFilial()+AF8->AF8_PROJET+cRevisa+LL1->LL1_TAREFA==;
							AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA+AFA->AFA_TAREFA
					
					If !Empty(AFA->AFA_RECURS)
						AE8->(dbSetOrder(1))
						AE8->(MSSeek(xFilial()+AFA->AFA_RECURS))
			
						// valida o filtro do usuario
						dbSelecTArea("AF9")
						dbSetOrder(1)
						MsSeek(xFilial()+AFA->AFA_PROJET+AFA->AFA_REVISA+AFA->AFA_TAREFA)
						// valida o filtro do usuario
						If !Empty(aReturn[7]) .And. !&(aReturn[7])
							dbSelecTArea("AFA")
							dbSkip()
							Loop
						EndIf
						dbSelecTArea("AFA")
	
						If AE8->AE8_RECURS < mv_par07 .Or. AE8->AE8_RECURS > mv_par08
							dbSelectArea("AFA")
							dbSkip()
							Loop
						EndIf
						If AFA->AFA_PROJET < mv_par01 .Or. AFA->AFA_PROJET > mv_par02
							dbSelectArea("AFA")
							dbSkip()
							loop
						EndIf
						If AF8->AF8_DATA < mv_par03 .Or. AF8->AF8_DATA > mv_par04
							dbSelectArea("AFA")
							dbSkip()
							loop
						EndIf
						If (!Empty(mv_par05) .And. AFA->AFA_REVISA != mv_par05) .Or.;
						    (Empty(mv_par05) .And. AFA->AFA_REVISA != AF8->AF8_REVISA)
							dbSelectArea("AFA")
							dbSkip()
							loop
						EndIf
						If (AFA->AFA_START < mv_par09 .And. AFA->AFA_FINISH < mv_par09) .Or.;
							(AFA->AFA_START > mv_par10 .And. AFA->AFA_FINISH > mv_par10)
							dbSelectArea("AFA")
							dbSkip()
							loop
						EndIf
						
						If (AE8->AE8_EQUIP < mv_par12 .Or. AE8->AE8_EQUIP > mv_par13)
							dbSelectArea("AFA")
							dbSkip()
							Loop	
						End If
						
						If nLi > 58
							nLi := 0
							nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
							nLi++
						EndIf
		
						If 	(mv_par11==1).Or.; //Todas as tarefas 
							(mv_par11==3.And.!Empty(AF9->AF9_DTATUF)).Or.; //Tarefas finalizadas
							(mv_par11==2.And.Empty(AF9->AF9_DTATUF)) // Tarefas a executar
	
							If cProjeto <> AF8->AF8_PROJET	
								nLi++
								@ nLi,000 PSAY STR0008 + AF8->AF8_PROJET + " - " + AF8->AF8_DESCRI //"Projeto    : "
								nLi++
								@ nLi,000 PSAY __PrtThinLine()
								nLi++
								cProjeto	:=	AF8->AF8_PROJET	
							Endif	
							If cFrenteOld != LL1->LL1_CODFRT
								If nTotalFt >0 
									nLi++
									@ nLi,000 PSAY "Total da Frente"
									@ nLi,016 PSAY Replicate(".", 160)
									@ nLi,172 PSAY nTotalFt PICTURE "@E 999999999999.99"									 
									nLi++
								Endif
								nLi++
								@ nLi,000 PSAY "Frente:" + LL1->LL1_CODFRT + " - " + GetAdvFVal("LJM","LJM_DESCRI",XFilial("LJM")+ LL1->LL1_CODFRT ,1,"")								
								nLi++
								@ nLi,000 PSAY __PrtThinLine()
								nLi++
								cFrenteOld := LL1->LL1_CODFRT                      
								nTotalFt :=0 
							Endif		
							dbSelectArea("AED")
							AED->(dbSetOrder(1))
							AED->(MSSeek(xFilial()+AE8->AE8_EQUIP))
							
							@ nLi,000 PSAY AF9->AF9_TAREFA PICTURE PesqPict("AF9","AF9_TAREFA")
							@ nLi,013 PSAY Substr(AF9->AF9_DESCRI, 1, 30) PICTURE PesqPict("AF9","AF9_DESCRI")
							@ nLi,044 PSAY AFA->AFA_RECURS PICTURE PesqPict("AFA","AFA_RECURS")
							@ nLi,060 PSAY AE8->AE8_DESCRI PICTURE PesqPict("AE8","AE8_DESCRI")
							@ nLi,091 PSAY AE8->AE8_EQUIP  PICTURE PesqPict("AE8","AE8_EQUIP")
							@ nLi,102 PSAY AED->AED_DESCRI PICTURE PesqPict("AED","AED_DESCRI")
							@ nLi,134 PSAY AFA->AFA_START  PICTURE PesqPict("AFA","AFA_START")
							@ nLi,143 PSAY AFA->AFA_HORAI  PICTURE PesqPict("AFA","AFA_HORAI")
							@ nLi,149 PSAY AFA->AFA_FINISH PICTURE PesqPict("AFA","AFA_FINISH")
							@ nLi,158 PSAY AFA->AFA_HORAF  PICTURE PesqPict("AFA","AFA_HORAF")
							@ nLi,164 PSAY AFA->AFA_ALOC   PICTURE "@E 999.99%"
		
							nQuantAFA:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT,AF9->AF9_HDURAC)
							@ nLi,172 PSAY nQuantAFA PICTURE "@E 999999999.99"
							nTotal += nQuantAFA
							nTotalG += nQuantAFA
							nTotalFt += nQuantAFA
							If !Empty(AFA->AFA_PRODUT)
								SB1->(dbSetOrder(1))
								SB1->(xFilial()+AFA->AFA_PRODUT)
								@ nLi,185 PSAY SB1->B1_UM PICTURE PesqPict("AFA","AFA_UM")
							EndIf
		
							@ nLi,188 PSAY AFA->AFA_CUSTD PICTURE "@E 999,999,999.99"
							@ nLi,203 PSAY PmsTrunca(cTrunca,AFA->AFA_CUSTD*nQuantAFA,nDecCst,AF9->AF9_QUANT) PICTURE "@E 999,999,999,999.99"
			
							nLi++
						EndIf
					EndIf
		
					dbSelectArea("AFA")
					dbSkip()
					IncRegua()				
				End//Fim do While na AFA
			LL1->(DbSkip())
			EndDo		
			If nTotal > 0
				nLi++
				@ nLi,000 PSAY STR0009 //"Total"
				@ nLi,006 PSAY Replicate(".", 165)
				@ nLi,172 PSAY nTotal PICTURE "@E 999999999.99"	
				nTotal := 0
			EndIf         
			nLi++
			If nTotalFt >0 
				nLi++
				@ nLi,000 PSAY "Total da Frente"
				@ nLi,016 PSAY Replicate(".", 160)
				@ nLi,006 PSAY Replicate(".", 165)
				@ nLi,172 PSAY nTotalFt PICTURE "@E 999999999.99"									 			
			Endif
			nLi++
			dbSelectArea("AF8")
			dbSkip()
		End 
		If nTotalG > 0
			nLi++
			@ nLi,000 PSAY "Total Geral"
			@ nLi,012 PSAY Replicate(".", 158)
			@ nLi,172 PSAY nTotal PICTURE "@E 999999999.99"

			nTotalG := 0
		EndIf


	//----------------------------------
	// RECURSO + DATA DE ALOCACAO
	//----------------------------------	
	Case aReturn[8] == 2
		Cabec1	:= STR0010 //"PROJETO                                                     TAREFA                                                        DATA INICIO        DATA FINAL        %ALOC    QUANTIDADE  UM       CUSTO PRV.         TOTAL PREV."
		Cabec2	:= ""
		SetRegua(AFA->(LastRec()))
	
		dbSelectArea("AE8")
		dbSetOrder(1)  // AE8_FILIAL + AE8_RECURS
		MSSeek(xFilial("AE8") + mv_par07, .T.)
	
		While !Eof() .And. xFilial("AE8") == AE8->AE8_FILIAL ;
					 .And. AE8->AE8_RECURS <= mv_par08

			If (AE8->AE8_EQUIP < mv_par12 .Or. AE8->AE8_EQUIP > mv_par13)
				dbSelectArea("AE8")
				dbSkip()
				Loop	
			End If
			
			If nLi > 58
				nLi := 0
				nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
				nLi++
			EndIf

			dbSelectArea("AFA")
			dbSetOrder(3)
			MSSeek(xFilial()+AE8->AE8_RECURS)
			While !Eof() .And. AFA->AFA_FILIAL==xFilial("AFA") .And.;
								AFA->AFA_RECURS==AE8->AE8_RECURS
				AF8->(dbSetOrder(1))
				AF8->(MSSeek(xFilial()+AFA->AFA_PROJET))

				// valida o filtro do usuario
				dbSelecTArea("AF9")
				dbSetOrder(1)
				MsSeek(xFilial()+AFA->AFA_PROJET+AFA->AFA_REVISA+AFA->AFA_TAREFA)
				// valida o filtro do usuario
				If !Empty(aReturn[7]) .And. !&(aReturn[7])
					dbSelecTArea("AFA")
					dbSkip()
					Loop
				EndIf
				dbSelecTArea("AFA")
					
				If AFA->AFA_PROJET < mv_par01 .Or. AFA->AFA_PROJET > mv_par02
					dbSelectArea("AFA")
					dbSkip()
					Loop
				EndIf
				
				If AF8->AF8_DATA < mv_par03 .Or. AF8->AF8_DATA > mv_par04
					dbSelectArea("AFA")
					dbSkip()
					Loop
				EndIf
				LL1->(DbSetOrder(1)) //LL1_FILIAL, LL1_PROJET, LL1_REVISA,LL1_TAREFA,LL1_CODFRT, 
				If !LL1->(DbSeek (xFilial("LL1") +AF8->AF8_PROJET+AF8->AF8_REVISA+ AFA->AFA_TAREFA ))
					dbSelectArea("AFA")
					dbSkip()
					Loop			
				Endif
				If 	LL1->LL1_CODFRT < MV_PAR14 .Or. LL1->LL1_CODFRT > MV_PAR15  
					dbSelectArea("AFA")
					dbSkip()
					Loop				
				Endif
				If (!Empty(mv_par05) .And. AFA->AFA_REVISA != mv_par05) .Or.;
				    (Empty(mv_par05) .And. AFA->AFA_REVISA != AF8->AF8_REVISA)
					dbSelectArea("AFA")
					dbSkip()
					Loop
				EndIf

				If (AFA->AFA_START < mv_par09 .And. AFA->AFA_FINISH < mv_par09) .Or.;
					(AFA->AFA_START > mv_par10 .And. AFA->AFA_FINISH > mv_par10)
					dbSelectArea("AFA")
					dbSkip()
					Loop
				EndIf
	
				If nLi > 58
					nLi := 0
					nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
					nLi++
				EndIf
				
				If 	(mv_par11==1).Or.; //Todas as tarefas 
						(mv_par11==3.And.!Empty(AF9->AF9_DTATUF)).Or.; //Tarefas finalizadas
						(mv_par11==2.And.Empty(AF9->AF9_DTATUF)) // Tarefas a executar

					If cRecurso <> AE8->AE8_RECURS 
						nLi++
				
						@ nLi,000 PSAY STR0011 + AE8->AE8_RECURS + " - " + AE8->AE8_DESCRI //"Recurso    : "
						
						dbSelectArea("AED")
						AED->(dbSetOrder(1))
						AED->(MSSeek(xFilial() + AE8->AE8_EQUIP))
						@ nLi,065 PSAY STR0013 + AE8->AE8_EQUIP + " - " + AED->AED_DESCRI //"Equipe     : "
						nLi++
						
						@ nLi,000 PSAY __PrtThinLine()
						nLi++ 
						cRecurso	:=	AE8->AE8_RECURS 
						cDescFrente := Alltrim (LL1->LL1_CODFRT) + " - " + Alltrim(GetAdvFVal("LJM","LJM_DESCRI",XFilial("LJM")+ LL1->LL1_CODFRT ,1,""))
						cFrenteOld:= LL1->LL1_CODFRT
						@ nLi,000 PSAY "Frente: " + cDescFrente
						nLi++
					Endif	
					If cFrenteOld != LL1->LL1_CODFRT
						cDescFrente := Alltrim (LL1->LL1_CODFRT) + " - " + Alltrim(GetAdvFVal("LJM","LJM_DESCRI",XFilial("LJM")+ LL1->LL1_CODFRT ,1,""))
						cFrenteOld:= LL1->LL1_CODFRT
						@ nLi,000 PSAY "Frente: " + cDescFrente
						nLi++
					Endif
					@ nLi,000 PSAY Substr(AF8->AF8_PROJET,1,20) PICTURE PesqPict("AF8","AF8_PROJET")
					@ nLi,021 PSAY Substr(AF8->AF8_DESCRI,1,38) PICTURE PesqPict("AF8","AF8_DESCRI")
					@ nLi,060 PSAY Substr(AF9->AF9_TAREFA,1,20) PICTURE PesqPict("AF9","AF9_TAREFA")
					@ nLi,081 PSAY Substr(AF9->AF9_DESCRI,1,38) PICTURE PesqPict("AF9","AF9_DESCRI")
					@ nLi,120 PSAY AFA->AFA_START PICTURE PesqPict("AFA","AFA_START")
					@ nLi,131 PSAY AFA->AFA_HORAI PICTURE PesqPict("AFA","AFA_HORAI")
					@ nLi,138 PSAY AFA->AFA_FINISH PICTURE PesqPict("AFA","AFA_FINISH")
					@ nLi,149 PSAY AFA->AFA_HORAF PICTURE PesqPict("AFA","AFA_HORAF")
					@ nLi,158 PSAY AFA->AFA_ALOC PICTURE "@E 999.99%"
	
					nQuantAFA:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT,AF9->AF9_HDURAC)
					@ nLi,166 PSAY nQuantAFA PICTURE "@E 999999999.99"
					nTotal += nQuantAFA
					nTotalG += nQuantAFA

					@ nLi,185 PSAY AFA->AFA_CUSTD PICTURE "@E 999,999,999.99"
					@ nLi,201 PSAY PmsTrunca(cTrunca,AFA->AFA_CUSTD*nQuantAFA,nDecCst,AF9->AF9_QUANT) PICTURE "@E 999,999,999,999.99"
	
					If !Empty(AFA->AFA_PRODUT)
						SB1->(dbSetOrder(1))
						SB1->(xFilial()+AFA->AFA_PRODUT)
						@ nLi,180 PSAY SB1->B1_UM PICTURE PesqPict("AFA","AFA_UM")
					EndIf
					nLi++
	
				EndIf
				dbSelectArea("AFA")
				dbSkip()    
				IncRegua()						
			End

			If nTotal > 0
				nLi++
				@ nLi,00 PSAY STR0009+Replicate(".",161) //"Total"
				@ nLi,166 PSAY nTotal PICTURE "@E 999999999.99"
				nTotal := 0
			EndIf
			nLi++		
			dbSelectArea("AE8")
			dbSkip()

		End
		If nTotalG > 0
			nLi++
			@ nLi,000 PSAY "Total Geral"
			@ nLi,012 PSAY Replicate(".", 145)
			@ nLi,166 PSAY nTotalG PICTURE "@E 999999999.99"

		EndIf


	//----------------------------------
	// EQUIPE + DATA DE ALOCACAO
	//----------------------------------	
	Case aReturn[8]==3
		Cabec1  := STR0014 //"PROJETO                                   TAREFA                                      RECURSO                                         DATA INICIO    DATA FINAL       %ALOC   QUANTIDADE UM     CUSTO PRV.        TOTAL PREV."
		Cabec2	:= ""
		SetRegua(AFA->(LastRec()))
	
		dbSelectArea("AED")
		dbSetOrder(1)  // AED_FILIAL + AE8_EQUIP 
		MSSeek(xFilial("AED") + mv_par12,.T.)
	
		While !Eof() .And. xFilial("AED") == AED->AED_FILIAL ;
					 .And. AED->AED_EQUIP <= mv_par13

			If (AED->AED_EQUIP < mv_par12 .Or. AED->AED_EQUIP > mv_par13)
				dbSelectArea("AED")
				AED->(dbSkip())
				Loop	
			EndIf
					 
			If nLi > 58
				nLi := 0
				nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
				nLi++
			EndIf
			
			dbSelectArea("AE8")
			AE8->(dbSetOrder(4))
			AE8->(MSSeek(xFilial() + AED->AED_EQUIP))
			
			While !AE8->(Eof()) .And. xFilial("AE8")+AED->AED_EQUIP==AE8->AE8_FILIAL+AE8->AE8_EQUIP	

				If AE8->AE8_RECURS < mv_par07 .Or. AE8->AE8_RECURS > mv_par08
					dbSelectArea("AE8")
					dbSkip()
					Loop
				EndIf
					
				// procura cada recurso na tabela AFA - tarefa x recurso
				dbSelectArea("AFA")
				AFA->(dbSetOrder(3))
				AFA->(MSSeek(xFilial() + AE8->AE8_RECURS))
				
				While !AFA->(Eof()) .And. xFilial()+AFA->AFA_RECURS==AE8->AE8_FILIAL+AE8->AE8_RECURS
					dbSelectArea("AF8")
					dbSetOrder(1)
					AF8->(MSSeek(xFilial() + AFA->AFA_PROJET))

					If AFA->AFA_PROJET < mv_par01 .Or. AFA->AFA_PROJET > mv_par02
						dbSelectArea("AFA")
						dbSkip()
						loop
					EndIf
										
					If AF8->AF8_DATA < mv_par03 .Or. AF8->AF8_DATA > mv_par04
						dbSelectArea("AFA")
						dbSkip()
						loop
					EndIf					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Considera as Frentes.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
					LL1->(DbSetOrder(1)) //LL1_FILIAL, LL1_PROJET, LL1_REVISA,LL1_TAREFA,LL1_CODFRT, 
					If !LL1->(DbSeek (xFilial("LL1") +AF8->AF8_PROJET+AF8->AF8_REVISA+ AFA->AFA_TAREFA ))
						dbSelectArea("AFA")
						dbSkip()
						Loop			
					Endif
					If 	LL1->LL1_CODFRT < MV_PAR14 .Or. LL1->LL1_CODFRT > MV_PAR15  
						dbSelectArea("AFA")
						dbSkip()
						Loop				
					Endif
						
					If (!Empty(mv_par05) .And. AFA->AFA_REVISA != mv_par05) .Or.;
					    (Empty(mv_par05) .And. AFA->AFA_REVISA != AF8->AF8_REVISA)
						dbSelectArea("AFA")
						dbSkip()
						loop
					EndIf
		
					If (AFA->AFA_START < mv_par09 .And. AFA->AFA_FINISH < mv_par09) .Or.;
						(AFA->AFA_START > mv_par10 .And. AFA->AFA_FINISH > mv_par10)
						dbSelectArea("AFA")
						dbSkip()
						loop
					EndIf	

					If nLi > 58
						nLi := 0
						nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
						nLi++
					EndIf
					
					// valida o filtro do usuario
					dbSelectArea("AF9")
					dbSetOrder(1)
					MsSeek(xFilial()+AFA->AFA_PROJET+AFA->AFA_REVISA+AFA->AFA_TAREFA)
					// valida o filtro do usuario
					If !Empty(aReturn[7]) .And. !&(aReturn[7])
						dbSelecTArea("AFA")
						dbSkip()
						Loop
					EndIf
					dbSelecTArea("AFA")

					If cEquipe <> AED->AED_EQUIP
						@ nLi,000 PSAY STR0015 //"Equipe   :"
						@ nLi,011 PSAY AED->AED_EQUIP PICTURE  PesqPict("AED","AED_EQUIP")
						@ nLi,022 PSAY "-"
						@ nLi,024 PSAY AED->AED_DESCRI PICTURE PesqPict("AED","AED_DESCRI")
						@ nLi,070 PSAY STR0016 //"Un. Max  :"
						@ nLi,081 PSAY Str(UMaxEquip(AED->AED_EQUIP))
						nLi++
						@ nLi,000 PSAY __PrtThinLine()
						nLi++ 
						cEquipe	:=	AED->AED_EQUIP             
						cDescFrente := Alltrim (LL1->LL1_CODFRT) + " - " + Alltrim(GetAdvFVal("LJM","LJM_DESCRI",XFilial("LJM")+ LL1->LL1_CODFRT ,1,""))
						cFrenteOld:= LL1->LL1_CODFRT
						@ nLi,000 PSAY "Frente: " + cDescFrente
						nLi++
					Endif	 
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Imprime a Frente.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
					If cFrenteOld != LL1->LL1_CODFRT
						cDescFrente := Alltrim (LL1->LL1_CODFRT) + " - " + Alltrim(GetAdvFVal("LJM","LJM_DESCRI",XFilial("LJM")+ LL1->LL1_CODFRT ,1,""))
						cFrenteOld:= LL1->LL1_CODFRT
						@ nLi,000 PSAY "Frente: " + cDescFrente
						nLi++
					Endif
					nQuantAFA:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT,AF9->AF9_HDURAC)	

					@ nLi,000 PSAY Substr(AFA->AFA_PROJET,1,20) PICTURE PesqPict("AFA","AFA_PROJET")
					@ nLi,022 PSAY Substr(SGetProjDec(AFA->AFA_PROJET), 1, 20)
					@ nLi,042 PSAY Substr(AF9->AF9_TAREFA,1,20) PICTURE PesqPict("AF9","AF9_TAREFA")
					@ nLi,063 PSAY Substr(AF9->AF9_DESCRI,1,22)
					@ nLi,086 PSAY Substr(AE8->AE8_RECURS,1,15) PICTURE PesqPict("AE8","AE8_RECURS")
					@ nLi,102 PSAY Substr(AE8->AE8_DESCRI,1,31) PICTURE PesqPict("AE8","AE8_DESCRI")
					@ nLi,134 PSAY AF9->AF9_START  PICTURE PesqPict("AF9","AF9_START")
					@ nLi,143 PSAY AF9->AF9_HORAI  PICTURE PesqPict("AF9","AF9_HORAI")
					@ nLi,149 PSAY AF9->AF9_FINISH PICTURE PesqPict("AF9","AF9_FINISH")
					@ nLi,158 PSAY AF9->AF9_HORAF  PICTURE PesqPict("AF9","AF9_HORAF")
					@ nLi,165 PSAY AFA->AFA_ALOC   PICTURE PesqPict("AFA","AFA_ALOC")	
					@ nLi,172 PSAY nQuantAFA       PICTURE "@E 999999999.99"

					If !Empty(AFA->AFA_PRODUT)
						SB1->(dbSetOrder(1))
						SB1->(xFilial()+AFA->AFA_PRODUT)
						@ nLi,185 PSAY SB1->B1_UM PICTURE PesqPict("AFA","AFA_UM")
					EndIf
					
					@ nLi,188 PSAY AFA->AFA_CUSTD PICTURE "@E 999,999,999.99"
					@ nLi,203 PSAY PmsTrunca(cTrunca,AFA->AFA_CUSTD*nQuantAFA,nDecCst,AF9->AF9_QUANT) PICTURE "@E 999,999,999,999.99"

					nTotal += nQuantAFA
					nTotalG += nQuantAFA
					nLi++

					dbSelectArea("AFA")
					AFA->(dbSkip())
					IncRegua()
				End

				dbSelectArea("AE8")
				AE8->(dbSkip())
			End Do			

			If nTotal > 0			
				nLi++
			
				@ nLi,00 PSAY STR0009 + Replicate(".",166) //"Total"
				@ nLi,172 PSAY nTotal PICTURE "@E 999999999.99"
				nTotal := 0
			EndIf
			nLi+=3
			
			dbSelectArea("AED")
			AED->(dbSkip())

		End		
		If nTotalG > 0
			nLi++
			@ nLi,000 PSAY "Total Geral"
			@ nLi,012 PSAY Replicate(".", 158)
			@ nLi,172 PSAY nTotalG PICTURE "@E 999999999.99"

		EndIf
		
	Case aReturn[8] == 4
		Cabec1	:= STR0007 //"TAREFA                                                     RECURSO                                                        DATA INICIO        DATA FINAL        %ALOC    QUANTIDADE  UM       CUSTO PRV.         TOTAL PREV."
		Cabec2	:= ""
		cGrupo 	:= "XX"
		SetRegua(AFA->(LastRec()))
	
		dbSelectArea("AF8")
		dbSetOrder(1) // AF8_FILIAL + AF8_PROJET
		MSSeek(xFilial("AF8") + mv_par01,.T.)
		While !Eof() .And. xFilial("AF8") == AF8->AF8_FILIAL ;
					 .And. AF8->AF8_PROJET <= mv_par02
			If FieldPos("AF8_TRUNCA") > 0
				cTrunca:=AF8->AF8_TRUNCA
			Else
				cTrunca:="1"
			EndIf
			If nLi > 58
				nLi := 0
				nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
				nLi++
			EndIf
			cRevisa := If(Empty(mv_par05),AF8->AF8_REVISA,mv_par05)
			dbSelectArea("AF9")
			dbSetOrder(4)
			MSSeek(xFilial()+AF8->AF8_PROJET+cRevisa  )
			While !Eof() .And. xFilial()+AF8->AF8_PROJET+cRevisa==;
									AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Procura A  tarefas na tab.frentes do filtro.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
				LL1->(DbSetOrder(1)) //LL1_FILIAL, LL1_PROJET, LL1_REVISA,LL1_TAREFA,LL1_CODFRT
				If !LL1->(DbSeek (xFilial("LL1") +AF8->AF8_PROJET+AF8->AF8_REVISA+ AF9->AF9_TAREFA ))
					dbSelectArea("AF9")
					dbSkip()
					Loop			
				Endif
				If 	LL1->LL1_CODFRT < MV_PAR14 .Or. LL1->LL1_CODFRT > MV_PAR15  
					dbSelectArea("AF9")
					dbSkip()
					Loop				
				Endif
				dbSelectArea("AFA")
				dbSetOrder(1)
				MSSeek(xFilial()+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)
				While !Eof() .And. xFilial()+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA==;
										AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA+AFA->AFA_TAREFA
					
					If !Empty(AFA->AFA_RECURS)
						AE8->(dbSetOrder(1))
						AE8->(MSSeek(xFilial()+AFA->AFA_RECURS))
			
						// valida o filtro do usuario
						dbSelecTArea("AF9")
						// valida o filtro do usuario
						If !Empty(aReturn[7]) .And. !&(aReturn[7])
							dbSelecTArea("AFA")
							dbSkip()
							Loop
						EndIf
						dbSelecTArea("AFA")
	
						If AE8->AE8_RECURS < mv_par07 .Or. AE8->AE8_RECURS > mv_par08
							dbSelectArea("AFA")
							dbSkip()
							Loop
						EndIf
						If AFA->AFA_PROJET < mv_par01 .Or. AFA->AFA_PROJET > mv_par02
							dbSelectArea("AFA")
							dbSkip()
							loop
						EndIf
						If AF8->AF8_DATA < mv_par03 .Or. AF8->AF8_DATA > mv_par04
							dbSelectArea("AFA")
							dbSkip()
							loop
						EndIf
						If (!Empty(mv_par05) .And. AFA->AFA_REVISA != mv_par05) .Or.;
						    (Empty(mv_par05) .And. AFA->AFA_REVISA != AF8->AF8_REVISA)
							dbSelectArea("AFA")
							dbSkip()
							loop
						EndIf
						If (AFA->AFA_START < mv_par09 .And. AFA->AFA_FINISH < mv_par09) .Or.;
							(AFA->AFA_START > mv_par10 .And. AFA->AFA_FINISH > mv_par10)
							dbSelectArea("AFA")
							dbSkip()
							loop
						EndIf
						
						If (AE8->AE8_EQUIP < mv_par12 .Or. AE8->AE8_EQUIP > mv_par13)
							dbSelectArea("AFA")
							dbSkip()
							Loop	
						End If
						
						If nLi > 58
							nLi := 0
							nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
							nLi++
						EndIf
		
						If 	(mv_par11==1).Or.; //Todas as tarefas 
							(mv_par11==3.And.!Empty(AF9->AF9_DTATUF)).Or.; //Tarefas finalizadas
							(mv_par11==2.And.Empty(AF9->AF9_DTATUF)) // Tarefas a executar
	
							If cProjeto <> AF8->AF8_PROJET	
								nLi++
								@ nLi,000 PSAY STR0008 + AF8->AF8_PROJET + " - " + AF8->AF8_DESCRI //"Projeto    : "
								nLi++
								@ nLi,000 PSAY __PrtThinLine()
								nLi++
								cProjeto	:=	AF8->AF8_PROJET	
							Endif	
	

							If cGrupo <> AF9->AF9_GRPCOM 
								If nTotalGrp > 0
									nLi++
									@ nLi,000 PSAY "Total Grupo"
									@ nLi,012 PSAY Replicate(".", 158)
									@ nLi,172 PSAY nTotalGrp PICTURE "@E 999999999.99"						
									nTotalGrp := 0							
								EndIf
		
								nTotalGrp := 0

								dbSelectArea("AE5")
								dbSetOrder(1)
								If dbSeek(xFilial()+AF9->AF9_GRPCOM)
									nLI++								
									@ nLi,000 PSAY "Grupo :"
									@ nLi,011 PSAY AF9->AF9_GRPCOM +"-" +AE5->AE5_DESCRI PICTURE  PesqPict("AF9","AF9_GRPCOM")
								Else
									nLI++								
									@ nLi,000 PSAY "Grupo :"
									@ nLi,011 PSAY "Outros - Nao especificado" 
								EndIf
								nLi++
								cGrupo :=	AF9->AF9_GRPCOM
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Imprime a Frente.³	
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If cFrenteOld != "" 
									cDescFrente := Alltrim (LL1->LL1_CODFRT) + " - " + Alltrim(GetAdvFVal("LJM","LJM_DESCRI",XFilial("LJM")+ LL1->LL1_CODFRT ,1,""))
									cFrenteOld:= LL1->LL1_CODFRT
									@ nLi,000 PSAY "Frente: " + cDescFrente
									nLi++           
								Endif
							Endif				
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Imprime a Frente.³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
							If cFrenteOld != LL1->LL1_CODFRT
								cDescFrente := Alltrim (LL1->LL1_CODFRT) + " - " + Alltrim(GetAdvFVal("LJM","LJM_DESCRI",XFilial("LJM")+ LL1->LL1_CODFRT ,1,""))
								cFrenteOld:= LL1->LL1_CODFRT
								@ nLi,000 PSAY "Frente: " + cDescFrente
								nLi++
							Endif
							dbSelectArea("AED")
							AED->(dbSetOrder(1))
							AED->(MSSeek(xFilial()+AE8->AE8_EQUIP))
							
							@ nLi,000 PSAY Substr(AF9->AF9_TAREFA,1,20) PICTURE PesqPict("AF9","AF9_TAREFA")
							@ nLi,021 PSAY Substr(AF9->AF9_DESCRI, 1, 22) PICTURE PesqPict("AF9","AF9_DESCRI")
							@ nLi,044 PSAY AFA->AFA_RECURS PICTURE PesqPict("AFA","AFA_RECURS")
							@ nLi,060 PSAY AE8->AE8_DESCRI PICTURE PesqPict("AE8","AE8_DESCRI")
							@ nLi,091 PSAY AE8->AE8_EQUIP  PICTURE PesqPict("AE8","AE8_EQUIP")
							@ nLi,102 PSAY AED->AED_DESCRI PICTURE PesqPict("AED","AED_DESCRI")
							@ nLi,134 PSAY AFA->AFA_START  PICTURE PesqPict("AFA","AFA_START")
							@ nLi,143 PSAY AFA->AFA_HORAI  PICTURE PesqPict("AFA","AFA_HORAI")
							@ nLi,149 PSAY AFA->AFA_FINISH PICTURE PesqPict("AFA","AFA_FINISH")
							@ nLi,158 PSAY AFA->AFA_HORAF  PICTURE PesqPict("AFA","AFA_HORAF")
							@ nLi,164 PSAY AFA->AFA_ALOC   PICTURE "@E 999.99%"
		
							nQuantAFA:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT,AF9->AF9_HDURAC)
							@ nLi,172 PSAY nQuantAFA PICTURE "@E 999999999.99"
							nTotal += nQuantAFA
							nTotalGrp += nQuantAFA
		
							If !Empty(AFA->AFA_PRODUT)
								SB1->(dbSetOrder(1))
								SB1->(xFilial()+AFA->AFA_PRODUT)
								@ nLi,185 PSAY SB1->B1_UM PICTURE PesqPict("AFA","AFA_UM")
							EndIf
		
							@ nLi,188 PSAY AFA->AFA_CUSTD PICTURE "@E 999,999,999.99"
							@ nLi,203 PSAY PmsTrunca(cTrunca,AFA->AFA_CUSTD*nQuantAFA,nDecCst,AF9->AF9_QUANT) PICTURE "@E 999,999,999,999.99"
			
							nLi++
						EndIf
					EndIf
		
					dbSelectArea("AFA")
					dbSkip()
					IncRegua()					
				End

				dbSelectArea("AF9")
				dbSkip()           					
			End                    
			If nTotalGrp > 0
				nLi++
				@ nLi,000 PSAY "Total Grupo"
				@ nLi,012 PSAY Replicate(".", 158)
				@ nLi,172 PSAY nTotalGrp PICTURE "@E 999999999.99"
	
				nTotalGrp := 0
			EndIf

			nLi++
			dbSelectArea("AF8")
			dbSkip()

		End

		If nTotal > 0
			nLi++
			@ nLi,000 PSAY "Total Geral"
			@ nLi,012 PSAY Replicate(".", 158)
			@ nLi,172 PSAY nTotal PICTURE "@E 999999999.99"

		EndIf


End Case

Roda(0,"",Tamanho)

RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GetProjDe³ Autor ³ Adriano Ueda                  ³ Data ³28.05.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a descricao de um projeto a partir de seu codigo           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SGetProjDec(cCode)
Local aAreaAF8 := GetArea("AF8")
Local cBuffer  := ""

dbSelectArea("AF8")
AF8->(dbSetOrder(1))

If AF8->(MSSeek(xFilial("AF8") + cCode))
	cBuffer := AF8->AF8_DESCRI
EndIf

RestArea(aAreaAF8)
Return cBuffer
