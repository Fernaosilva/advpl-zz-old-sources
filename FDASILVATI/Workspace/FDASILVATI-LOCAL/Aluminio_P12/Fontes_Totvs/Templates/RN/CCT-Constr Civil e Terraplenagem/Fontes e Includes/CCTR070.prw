#include "CCTR070.ch"
#include "TOPCONN.ch" 
#define CHRCOMP If(aReturn[4]==1,15,18)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CCTR070  ³ Autor ³ BRUNO SOBIESKI        ³ Rev. ³ 01.05.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao dos quantitativos previstos x realizados do proj. ³±±
±±³          ³por fentes de trabalho - ESPECIFICO QUEIROZ GALVAO          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTR070()
Local cDesc1   := STR0001 //"Este relatorio ira imprimir os quantitativos previstos x realizados para a execucao do projeto de acordo com parametros solicitados. O folder 'Filtro' permite a criacao de um filtro especifico do usuario para os produtos a serem considerados no processamento do relatorio."
Local cDesc2   := "" 
Local cDesc3   := ""
Local cString  := "SB1"
Local lDic     := .F.
Local lComp    := .T.
Local lFiltro  := .T.
Local wnrel    := "CCTR070"

Private NomeProg:= "CCTR070"
Private Titulo  := "Quantitativos previstos x realizado por Frente"
Private Tamanho := "G"   // P/M/G
Private Limite  := 220   // 80/132/220
Private nLi     := 100 // Contador de Linhas
//Private aOrdem  := {"PROJETO+Recurso+TAREFA+PRODUTO+DESPESA","PROJETO+Recurso+PRODUTO+DESPESA"} 
Private cPerg   := "CCT070"  // Pergunta do Relatorio
Private aReturn := { STR0003, 1, STR0004, 1, 2, 1, "",1 }   //"Zebrado"###"Administracao"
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
//³ MV_PAR03 : Data projeto de                                    		     ³
//³ MV_PAR04 : Data projeto ate                                   		     ³
//³ MV_PAR05 : Versao ?		Branco = Atual                                   ³
//³ MV_PAR06 : Relatorio ?		Analitico / Sintetico                        ³
//³ MV_PAR07 : Periodo de                                    		           ³
//³ MV_PAR08 : Periodo ate                                   		           ³
//³ MV_PAR09 : Produto de                                   		           ³
//³ MV_PAR10 : Produto Ate                                   		           ³
//³ MV_PAR11 : Custo ?		Atual / Previsto                  		           ³
//³ MV_PAR12 : Recurso de                                   		       ³
//³ MV_PAR13 : Recurso Ate                                   		           ³
//³ MV_PAR16 : Tarefa de                                           		       ³
//³ MV_PAR17 : Tarefa Ate                                   		           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,/*aOrdem*/,lComp,Tamanho,lFiltro)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	//Set Filter to
	dbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

RptStatus( {|lEnd| PMR170Imp(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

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
±±³Programa  ³PMR170IMP³ Autor ³ Edson Maricate                ³ Data ³19.06.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a impressao do detalhe do relatorio                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Pmr170Imp(lEnd)

Local aArea		:= GetArea()
Local aArrayABC	:= {}
Local nCustoTrf := 0
Local nRealTrf	:= 0
Local nCustoReal:= 0
Local nPercAcm	:= 0
Local nPercAcm2	:= 0
Local nQuantAFA := 0
Local nValorAFB := 0
Local nTotEmp   := 0
Local nTotRepo	:= 0
Local nTotTarefa:= 0
Local nCusRealRe:= 0
Local nTotDsp	:= 0
Local nFaz		:= 0
Local nQtdeRepo	:= 0
Local nQtdEmp   := 0
Local nDecCst	:= TamSX3("AF9_CUSTO")[2]
Local cVersao   := mv_par05
Local aItemInfo := {}
Local nx        := 0
Local ny        := 0
Local nPrvPer	:= 0
Local nRealPer	:= 0
Local cTrunca   := "1"
Local nTsk,nGrp
Private Cabec1	
Private Cabec2

Cabec1	:= "                                                                                          |                     PREVISTO                 |                          REALIZADO                      |          Saldo         |"
// Saldo com o calculo do Custo Atual
If mv_par11 == 1
//	Cabec2	:= STR0040+STR0036+"|" //"Tarefa       Descricao                      Tp.     Codigo           Descricao         UM |    Quantidade              Valor  %Proj.  %Acum. | Qtde Empenhada  Qtde Atual      Valor   %Proj.   %Acum. | Qtde   Custo"+"(Atual)+"|"
	If mv_par06 <> 3
		If mv_par15 == 1
			Cabec2	:= "Tarefa       Descricao                      Tp.     Codigo           Descricao         UM |  Quantidade            Valor  %Proj.  %Acum. |  Qtde Emp   Qtde Atual             Valor  %Proj. %Acum. |     Qtde   Custo(Prev.)|"           		
		Else 
			Cabec2	:= "Frente       Descricao                      Tp.     Codigo           Descricao         UM |  Quantidade            Valor  %Proj.  %Acum. |  Qtde Emp   Qtde Atual             Valor  %Proj. %Acum. |     Qtde   Custo(Prev.)|"           		
		Endif	
	Else
		If mv_par15 == 1
			Cabec2	:= "Tarefa       Descricao                                                                    |  Quantidade            Valor  %Proj.  %Acum. |  Qtde Emp   Qtde Atual             Valor  %Proj. %Acum. |     Qtde   Custo(Prev.)|"           		
		Else 
			Cabec2	:= "Frente       Descricao                                                                    |  Quantidade            Valor  %Proj.  %Acum. |  Qtde Emp   Qtde Atual             Valor  %Proj. %Acum. |     Qtde   Custo(Prev.)|"           		
		Endif	
	Endif
// Saldo com o calculo do Custo Previsto
ElseIf mv_par11 == 2
	//Cabec2	:= STR0040+STR0037+"|" //"Tarefa       Descricao                      Tp.     Codigo           Descricao         UM |    Quantidade              Valor  %Proj.  %Acum. | Qtde Empenhada  Qtde Atual      Valor   %Proj.   %Acum. | Qtde   Custo"+"(Prev.)+"|"
	If mv_par06 <> 3
		If mv_par15 == 1
			Cabec2 	:= "Tarefa       Descricao                      Tp.     Codigo           Descricao         UM |  Quantidade            Valor  %Proj.  %Acum. |  Qtde Emp   Qtde Atual             Valor  %Proj. %Acum. |     Qtde   Custo(Prev.)|"           		
		Else
			Cabec2 	:= "Frente       Descricao                      Tp.     Codigo           Descricao         UM |  Quantidade            Valor  %Proj.  %Acum. |  Qtde Emp   Qtde Atual             Valor  %Proj. %Acum. |     Qtde   Custo(Prev.)|"           		
		Endif	
	Else
		If mv_par15 == 1
			Cabec2 	:= "Tarefa       Descricao                                                                    |  Quantidade            Valor  %Proj.  %Acum. |  Qtde Emp   Qtde Atual             Valor  %Proj. %Acum. |     Qtde   Custo(Prev.)|"           		
		Else
			Cabec2 	:= "Frente       Descricao                                                                    |  Quantidade            Valor  %Proj.  %Acum. |  Qtde Emp   Qtde Atual             Valor  %Proj. %Acum. |     Qtde   Custo(Prev.)|"           		
		Endif	
	Endif
EndIf

PmsNewProc()

dbSelectArea("AF8")
dbSetOrder(1)
dbSeek(xFilial("AF8") + mv_par01,.T.)
While !Eof() .And. xFilial("AF8") == AF8->AF8_FILIAL ;
			 .And. AF8->AF8_PROJET <= mv_par02
	PmsIncProc()

	If FieldPos("AF8_TRUNCA") > 0
		cTrunca:=AF8->AF8_TRUNCA
	Else
		cTrunca:="1"
	EndIf

	// se a versao nao informada
	If Empty(mv_par05)
		// utiliza a ultima versao para o projeto
		cVersao := PmsAF8Ver(AF8->AF8_PROJET)
	Else
		// utiliza a versao informada
		cVersao := mv_par05
	EndIf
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
	aItemInfo := {}
	nPercAcm  := 0
	nPercAcm2 := 0	
	nTotRepo	:= 0
	nPrvPer		:= 0
	nRealPer	:= 0       
	If mv_par14 == 1  
		PmsIncProc(,,'Calculado custo previsto total')
		aAuxHand  := PmsIniCOTP(AF8->AF8_PROJET,cVersao,CTOD("31/12/2040"))
		nCustoPrj := PmsRetCOTP(aAuxHand,2,Padr(AF8->AF8_PROJET,Len(AFC->AFC_EDT)))[1]
		PmsIncProc(,,,'Calculado custo real total')
		aAuxHand  := PmsIniCRTE(AF8->AF8_PROJET,AF8->AF8_REVISA,CTOD("31/12/2040"))
		nCustoReal:= PmsRetCRTE(aAuxHand,2,AF8->AF8_PROJET+SPACE(2))[1]
	Else
		nCustoPrj := 0
		nCustoReal:= 0
	Endif
	@ nLi,000 PSAY STR0009 + AF8->AF8_PROJET + " - " + AF8->AF8_DESCRI  //"Projeto :"
	nLi++
	@ nLi,000 PSAY STR0010 + cVersao //"Versao  :"
	nLi++
	nLi++
	aFrentes	:=	{}
	//Verificar quais Frentes estao envolvidos neste projeto
	dbSelectArea("AFA")
	dbSetOrder(1)

	cQuery	:=	" SELECT LL1.LL1_CODFRT, LL1.LL1_TAREFA, LL1.LL1_EXEC  "
	cQuery	+=	" FROM " + RetSqlName("LL1") + " LL1" 
	cQuery	+=	" WHERE "
	cQuery	+=	" LL1.LL1_FILIAL ='"+xFilial("LL1")+"' " 
	cQuery	+=	" AND LL1.LL1_PROJET = '"+ 	AF8->AF8_PROJET+"' "
	cQuery	+=	" AND LL1.LL1_REVISA = '"+cVersao+"' "            	
	cQuery	+=	" AND LL1.LL1_CODFRT BETWEEN '"+MV_PAR12+"' AND '"+MV_PAR13+"'"
	cQuery	+=	" AND LL1.LL1_TAREFA BETWEEN '"+mv_par16 + "' AND '" +mv_par17+"' "           		
	cQuery	+=	" AND LL1.D_E_L_E_T_ <> '*' "            	

	cQuery	:=	ChangeQuery(cQuery)  
    TCQUERY cQuery New Alias QRYTRB
    DbSelectArea('QRYTRB')
	DbGoTop()
	While !Eof() 
		PmsIncProc(,,,'Verificando frentes alocadas')
		If (nPosGrp	:=	Ascan(aFrentes,{|x| x[1]==QRYTRB->LL1_CODFRT})) == 0 
			aAdd(aFrentes,{QRYTRB->LL1_CODFRT,{{QRYTRB->LL1_TAREFA,QRYTRB->LL1_EXEC}}})     	
		Else
			AAdd(aFrentes[nPosGrp,2],{QRYTRB->LL1_TAREFA,QRYTRB->LL1_EXEC})
		Endif
		DbSkip()
	Enddo                                                      
    DbSelectArea('QRYTRB')
	DbCloseArea()

	DbSelectArea('AFA')
	aTotPrj		:=	{0,0,0,0,0}
	For nGrp	:=	1	To Len(aFrentes)        
		aTotFrt	:=	{0,0,0,0,0}
		aArrayABC	:=	{}
		nLen := Iif(mv_par15==1,Len(aFrentes[nGrp][2]),1)
		For nTsk	:=	1	To nLen
			nPercExec	:=	Iif(mv_par15==1,aFrentes[nGrp,02,nTsk,2]/100,0)
			aItemInfo := {}  
			If mv_par15==1
				DbSelectArea('AF9')
				DbSetOrder(1)
				DbSeek(xFilial("AF9") + AF8->AF8_PROJET + cVersao+ aFrentes[nGrp,02,nTsk,1])
			Endif
			dbSelectArea("AFA")
			dbSetOrder(1)
			dbSeek(xFilial("AFA") + AF9->AF9_PROJET + AF9->AF9_REVISA+IIf(mv_par15==1,AF9->AF9_TAREFA,"") )
			While !Eof() .And. xFilial("AFA") + AF9->AF9_PROJET+ AF9->AF9_REVISA+IIf(mv_par15==1,AF9->AF9_TAREFA,"")   == ;
								AFA->AFA_FILIAL + AFA->AFA_PROJET + AFA->AFA_REVISA + IIf(mv_par15==1,AFA->AFA_TAREFA,"") 
				AE8->(DbSetOrder(1))
				AE8->(MsSeek(xFilial() + AFA->AFA_RECURS))
				IF AE8->AE8_RECFRT == "2"
                	DbSkip()
                	Loop
	            Endif
  				
  				If !Empty(AFA->AFA_PRODUT)
					If (AFA->AFA_PRODUT < mv_par09 .Or. AFA->AFA_PRODUT > mv_par10)
						dbSelectArea("AFA")
						dbSkip()
						Loop
					Else
						SB1->(dbSetOrder(1))
						SB1->(dbSeek(xFilial()+AFA->AFA_PRODUT))
						If !Empty(aReturn[7]) .And. SB1->(!&(aReturn[7]))
							dbSelectArea("AFA")
							dbSkip()
							Loop
						EndIf
					EndIf
				EndIf
				// verifica o empenho do produto 
				If(mv_par15==1,AFJ->(dbSetOrder(1)),AFJ->(dbSetOrder(5))) 
				
				AFJ->(MsSeek(xFilial("AFJ") +IIf(mv_par15==1,AF9->AF9_TAREFA,"")+AFA->AFA_PROJET + AFA->AFA_PRODUT))					
				While !AFJ->(EOF()) .AND. AFJ->AFJ_FILIAL == xFilial("AFJ") .AND. AFJ->AFJ_PROJET == AFA->AFA_PROJET .AND.;
			   			(mv_par15<>1 .Or. AFJ->AFJ_TAREFA == AFA->AFA_TAREFA)

			   	    If mv_par15 <> 1
				   		nPosTask	:=	Ascan(aFrentes[nGrp][2],{|x| x[1]==AFJ->AFJ_TAREFA})	
						If nPosTask > 0
							nPercExec	:=	aFrentes[nGrp,02,nPosTask,2]/100
						Else
							nPerExec	:= 0
						Endif	
				    Endif

					nQtdEmp += (AFJ->AFJ_QEMP - AFJ->AFJ_QATU) * nPercExec

					AFJ->(DbSkip())
				EndDo
				If mv_par15 <> 1
					// verifica a quantidade do produto
					AF9->(dbSetOrder(1))
					AF9->(MsSeek(xFilial("AF9") + AFA->AFA_PROJET + AFA->AFA_REVISA + AFA->AFA_TAREFA))
			   		nPosTask	:=	Ascan(aFrentes[nGrp][2],{|x| x[1]==AFA->AFA_TAREFA}	)
					If nPosTask > 0
						nPercExec	:=	aFrentes[nGrp,02,nPosTask,2]/100
					Else
						nPerExec	:= 0
					Endif	
			    Endif
			    If nPercExec > 0
					nQuantAFA := PmsPrvAFA(AFA->(RecNo()),mv_par07,mv_par08,AF9->(RecNo())) * nPercExec
					//Totalizar sempre por produto
				   	If mv_par15 == 1 
//						nPosABC := aScan(aArrayABC,{|x| x[1]==If(Empty(AFA->AFA_PRODUT),"REC"+AFA->AFA_TAREFA,"SB1"+AFA->AFA_TAREFA) .And. If(!Empty(AFA->AFA_PRODUT),x[2]==SB1->B1_COD,x[2]==AFA->AFA_RECURS)})
						nPosABC := aScan(aArrayABC,{|x| x[1]==If(Empty(AFA->AFA_PRODUT),"REC"+AFA->AFA_TAREFA,"SB1"+AFA->AFA_TAREFA) .And. If(!Empty(AFA->AFA_PRODUT),x[2]==SB1->B1_COD,x[2]==AFA->AFA_RECURS)})
					Else
						nPosABC := aScan(aArrayABC,{|x| x[1]==If(Empty(AFA->AFA_PRODUT),"REC","SB1") .And. If(!Empty(AFA->AFA_PRODUT),x[2]==SB1->B1_COD,x[2]==AFA->AFA_RECURS)})
//						nPosABC := aScan(aArrayABC,{|x| x[1]==If(Empty(AFA->AFA_PRODUT),"REC","SB1") .And. If(!Empty(AFA->AFA_PRODUT),x[2]==SB1->B1_COD,x[2]==AFA->AFA_RECURS)})
					Endif
					If nPosABC > 0
						aArrayABC[nPosABC][3] += nQuantAFA
						aArrayABC[nPosABC][4] += xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
					Else
		    			If Empty(AFA->AFA_PRODUT)
	                        // Calcula o Custo Real do Frente
							nCusRealRe	:=	CalcCusRec(AFA->AFA_RECURS)
							If nCusRealRe == 0
								nCusRealRe := AFA->AFA_CUSTD
							EndIf
	
							aAdd(aArrayABC, {"REC"+Iif(mv_par15==1,AFA->AFA_TAREFA,""),;
							                 AFA->AFA_RECURS, ;
							                 nQuantAFA,;
							                 xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1),;
							                 AFA->AFA_TAREFA,;
							                 0,;
							                 0,;
							                 0,;
							                 {},;
							                 nCusRealRe})
		    			Else
							aAdd(aArrayABC,{"SB1"+Iif(mv_par15==1,AFA->AFA_TAREFA,""),;
											SB1->B1_COD,;
											nQuantAFA,;
											xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1),;
											AFA->AFA_TAREFA,;
											0,;
											0,;
											nQtdEmp,;
											{},;
											SB1->B1_CUSTD})
							nQtdEmp := 0
						EndIf
					Endif
				EndIf
				dbSelectArea("AFA")
				dbSkip()
			End
			dbSelectArea("AFB")
			dbSetOrder(1)
			dbSeek(xFilial("AFB") + AF8->AF8_PROJET + cVersao +Iif(mv_par15==1,AF9->AF9_TAREFA,""))
			While !Eof() .And. xFilial("AFB") + AF8->AF8_PROJET + cVersao  == AFB->AFB_FILIAL + AFB->AFB_PROJET + AFB->AFB_REVISA .And.;
			    (mv_par15<>1 .Or. AF9->AF9_TAREFA==AFB->AFB_TAREFA)
				PmsIncProc(,,,'Verificando despesas')

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica a despesa do produto.   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If mv_par15 <> 1
					AF9->(dbSetOrder(1))
					AF9->(MsSeek(xFilial("AF9") + AFB->AFB_PROJET + AFB->AFB_REVISA + AFB->AFB_TAREFA))
			   		nPosTask	:=	Ascan(aFrentes[nGrp][2],{|x| x[1]==AFB->AFB_TAREFA}	)
					If nPosTask > 0
						nPercExec	:=	aFrentes[nGrp,02,nPosTask,2]/100
					Else
						nPercExec	:= 0
					Endif	
  				Endif
  				nValorAFB := PmsPrvAFB(AFB->(RecNo()),mv_par07,mv_par08,AF9->(RecNo()))[1] * nPercExec 
  				If nPercExec > 0
					If mv_par15 == 1
						nPosABC := aScan(aArrayABC,{|x| x[1]=="DSP"+AFB->AFB_TAREFA .And. x[2]==AFB->AFB_TIPOD})
					Else
						nPosABC := aScan(aArrayABC,{|x| x[1]=="DSP" .And. x[2]==AFB->AFB_TIPOD})
					Endif
					If nPosABC > 0
						aArrayABC[nPosABC][4] += PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,AF9->AF9_QUANT)  
					Else
						aAdd(aArrayABC,{"DSP"+Iif(mv_par15==1,AFB->AFB_TAREFA,""),;
										AFB->AFB_TIPOD,;
										0,;
										PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,AF9->AF9_QUANT) ,;
										AFB->AFB_TAREFA,;
										0,;
										0,;
										0,;
										{},;
										0 })
					EndIf
				Endif
				dbSelectArea("AFB")
				dbSkip()
			End
			AFN->(DbSetOrder(1))
        	cQuery	:=	" SELECT AFN.*, R_E_C_N_O_ AS RECNOAFN FROM "+RETSQLNAME("AFN")+ " AFN "
			cQuery	+=	" WHERE AFN_FILIAL ='"+xFilial("AFN")+"' "             	
			cQuery	+=	" AND AFN_PROJET = '"+AF8->AF8_PROJET+"' "            	
			cQuery	+=	" AND AFN_REVISA = '"+AF8->AF8_REVISA+"' "            	
			If mv_par15 == 1
				cQuery	+=	" AND AFN_TAREFA = '"+AF9->AF9_TAREFA+"' "            	
			Endif
			cQuery	+=	" AND AFN_CODFRT = '"+aFrentes[nGrp,01]+"' "            	
			cQuery	+=	" AND AFN_COD BETWEEN '"+mv_par09+"' AND  '"+mv_par10+"' "            	
			cQuery	+=	" AND D_E_L_E_T_ <> '*' "            	
			cQuery	+=	" ORDER BY " + SQLORDER(AFN->(IndexKey()))
			cQuery	:=	ChangeQuery(cQuery)  
			TCQUERY cQuery New Alias QRYTRB
		   DbSelectArea('QRYTRB')
			DbGoTop()
			While !Eof() 
				PmsIncProc(,,,'Verificando apontamentos de notas')
				If !Empty(aReturn[7]) 
					SB1->(dbSetOrder(1))
					SB1->(dbSeek(xFilial()+QRYTRB->AFN_COD))
					If SB1->(!&(aReturn[7]))
						dbSelectArea("QRYTRB")
						dbSkip()
						Loop
					Endif
				EndIf
	        	
				SD1->(dbSetOrder(1))
				SD1->(dbSeek(PmsFilial("SD1","AFN")+QRYTRB->AFN_DOC+QRYTRB->AFN_SERIE+QRYTRB->AFN_FORNECE+QRYTRB->AFN_LOJA+QRYTRB->AFN_COD+QRYTRB->AFN_ITEM))
				
				// adiciona informacoes sobre o produto
				aItemInfo := {}
				aAdd(aItemInfo, "AFN")
				aAdd(aItemInfo, QRYTRB->AFN_FORNEC)
				aAdd(aItemInfo, Posicione("SA2", 1, xFilial("SA2") + QRYTRB->AFN_FORNECE + QRYTRB->AFN_LOJA, "A2_NOME"))				
				aAdd(aItemInfo, QRYTRB->AFN_DOC)
				aAdd(aItemInfo, QRYTRB->AFN_SERIE)
				aAdd(aItemInfo, QRYTRB->AFN_TIPONF)
				aAdd(aItemInfo, QRYTRB->AFN_QUANT )				
				aAdd(aItemInfo, SD1->D1_CUSTO*(QRYTRB->AFN_QUANT/SD1->D1_QUANT) )
				aAdd(aItemInfo, SD1->D1_EMISSAO)
								
				If SD1->D1_DTDIGIT >= mv_par07 .And. SD1->D1_DTDIGIT <= mv_par08
					AFN->(MSGOTO(QRYTRB->RECNOAFN))	          
					If mv_par15 == 1
						nPosABC := aScan(aArrayABC,{|x| x[1]=="SB1"+QRYTRB->AFN_TAREFA .And. x[2]==SB1->B1_COD})
					Else
						nPosABC := aScan(aArrayABC,{|x| x[1]=="SB1" .And. x[2]==SB1->B1_COD})
					Endif
					If nPosABC > 0
						aArrayABC[nPosABC][6] += PmsAFNQUANT("QUANT","QRYTRB") 
						aArrayABC[nPosABC][7] += SD1->D1_CUSTO*(PmsAFNQUANT("VALOR","QRYTRB")/PmsSd1Quant()) 
						aAdd(aArrayABC[nPosABC][9], aItemInfo)					
					Else
						aAdd(aArrayABC,{"SB1"+Iif(mv_par15==1,QRYTRB->AFN_TAREFA,""),;
										SB1->B1_COD,;
										0,;
										0,;
										QRYTRB->AFN_TAREFA,;
										PmsAFNQUANT("QUANT","QRYTRB") ,;
										SD1->D1_CUSTO*(PmsAFNQUANT("VALOR","QRYTRB")/PmsSd1Quant()) ,;
										0,;
										{aItemInfo},;
										SB1->B1_CUSTD })
					EndIf
				EndIf
				DbSelectArea('QRYTRB')
				dbSkip()
			End
			DbSelectArea('QRYTRB')
			dbCloseArea()
			
			dbSelectArea("AFI")
			dbSetOrder(1)
           	cQuery	:=	" SELECT AFI_COD, AFI_LOCAL, AFI_EMISSA, AFI_NUMSEQ FROM "+RETSQLNAME("AFI")+ " AFI "
			cQuery	+=	" WHERE AFI_FILIAL ='"+xFilial("AFI")+"' "             	
			cQuery	+=	" AND AFI_PROJET = '"+AF8->AF8_PROJET+"' " 
			cQuery	+=	" AND AFI_REVISA = '"+AF8->AF8_REVISA+"' "            	
			If mv_par15 == 1           	
				cQuery	+=	" AND AFI_TAREFA = '"+AF9->AF9_TAREFA+"' "            	
			Endif
			cQuery	+=	" AND AFI_CODFRT = '"+aFrentes[nGrp,01]+"' "            	
			cQuery	+=	" AND AFI_COD BETWEEN '"+mv_par09+"' AND  '"+mv_par10+"' "            	
			cQuery	+=	" AND D_E_L_E_T_ <> '*' "            	
			cQuery	+=	" ORDER BY " + SQLORDER(AFI->(IndexKey()))
			cQuery	:=	ChangeQuery(cQuery)  
		    TCQUERY cQuery New Alias QRYTRB
		    DbSelectArea('QRYTRB')
			DbGoTop()
			While !Eof() 
				PmsIncProc(,,,'Verificando requisicoes')
				SB1->(dbSetOrder(1))
				SB1->(dbSeek(xFilial()+QRYTRB->AFI_COD))
				If !Empty(aReturn[7]) .And. SB1->(!&(aReturn[7]))
					dbSelectArea("QRYTRB")
					dbSkip()
					Loop
				EndIf
				SD3->(dbSetOrder(7))
				If SD3->(dbSeek(PmsFilial("SD3","AFI")+QRYTRB->AFI_COD+QRYTRB->AFI_LOCAL+QRYTRB->AFI_EMISSA+QRYTRB->AFI_NUMSEQ)) ;
					.And. SD3->D3_ESTORNO <> "S" .And. SD3->D3_CF <> "RE5" .And. SD3->D3_EMISSAO >= mv_par07 .And. SD3->D3_EMISSAO <= mv_par08
				    If mv_par15 == 1
						nPosABC := aScan(aArrayABC,{|x| x[1]=="SB1"+SD3->D3_TASKPMS .And. x[2]==SB1->B1_COD})
					Else
						nPosABC := aScan(aArrayABC,{|x| x[1]=="SB1" .And. x[2]==SB1->B1_COD})
					Endif

					// adiciona informacao sobre o produto
					aItemInfo := {}
					aAdd(aItemInfo, "SD3")
					aAdd(aItemInfo, SD3->D3_EMISSAO)
					aAdd(aItemInfo, SD3->D3_DOC)
					aAdd(aItemInfo, SD3->D3_NUMSERI)
					aAdd(aItemInfo, SD3->D3_OP)
					aAdd(aItemInfo, SD3->D3_TIPO)
					aAdd(aItemInfo, SD3->D3_TM)

					If SD3->D3_TM > "500"
						aAdd(aItemInfo, SD3->D3_QUANT )
						If AF8->AF8_TPCUS=="2"
							aAdd(aItemInfo, SD3->D3_CUSFF1 )
						Else
							aAdd(aItemInfo, SD3->D3_CUSTO1 )
						EndIf
					Else
						aAdd(aItemInfo, SD3->D3_QUANT*-1 )
						If AF8->AF8_TPCUS=="2"
							aAdd(aItemInfo, SD3->D3_CUSFF1*-1 )
						Else
							aAdd(aItemInfo, SD3->D3_CUSTO1*-1 )
						EndIf					
					EndIf	
					If nPosABC > 0
						If SD3->D3_TM > "500"
							aArrayABC[nPosABC][6] += SD3->D3_QUANT 
							If AF8->AF8_TPCUS=="2"
								aArrayABC[nPosABC][7] += SD3->D3_CUSFF1 
							Else
								aArrayABC[nPosABC][7] += SD3->D3_CUSTO1 
							EndIf
						Else
							aArrayABC[nPosABC][6] += SD3->D3_QUANT*-1 
							If AF8->AF8_TPCUS=="2"
								aArrayABC[nPosABC][7] += SD3->D3_CUSFF1*-1 
							Else
								aArrayABC[nPosABC][7] += SD3->D3_CUSTO1*-1 
							EndIf
						EndIf	
						aAdd(aArrayABC[nPosABC][9], aItemInfo)
					Else
						If SD3->D3_TM > "500"
							If AF8->AF8_TPCUS=="2"
								aAdd(aArrayABC,{"SB1"+Iif(mv_par15==1,SD3->D3_TASKPMS,""),SB1->B1_COD,0,0,SD3->D3_TASKPMS,SD3->D3_QUANT ,SD3->D3_CUSFF1 ,0, {aItemInfo},SB1->B1_CUSTD})
							Else
								aAdd(aArrayABC,{"SB1"+Iif(mv_par15==1,SD3->D3_TASKPMS,""),SB1->B1_COD,0,0,SD3->D3_TASKPMS,SD3->D3_QUANT ,SD3->D3_CUSTO1 ,0, {aItemInfo},SB1->B1_CUSTD})
							EndIf
						Else
							If AF8->AF8_TPCUS=="2"
								aAdd(aArrayABC,{"SB1"+Iif(mv_par15==1,SD3->D3_TASKPMS,""),SB1->B1_COD,0,0,SD3->D3_TASKPMS,SD3->D3_QUANT*-1 ,SD3->D3_CUSFF1*-1 ,0, {aItemInfo},SB1->B1_CUSTD})
							Else
								aAdd(aArrayABC,{"SB1"+Iif(mv_par15==1,SD3->D3_TASKPMS,""),SB1->B1_COD,0,0,SD3->D3_TASKPMS,SD3->D3_QUANT*-1 ,SD3->D3_CUSTO1*-1 ,0, {aItemInfo},SB1->B1_CUSTD})
							EndIf						
						EndIf	
					EndIf
				EndIf
				dbSelectArea('QRYTRB')
				dbSkip()
			End
			DbSelectArea('QRYTRB')
			dbCloseArea()
			dbSelectArea("AFU")
			dbSetOrder(1)
           	cQuery	:=	" SELECT AFU.*,AE8.AE8_PRDREA,AE8.AE8_PRODUT,AE8.AE8_DESCRI,AE8.AE8_EQUIP FROM "+RETSQLNAME("AFU")+ " AFU, "+RETSQLNAME("AE8")+ " AE8 "
			cQuery	+=	" WHERE AFU_FILIAL ='"+xFilial("AFU")+"' "             	
			cQuery	+=	" AND AFU_CTRRVS = '1' "            	
			cQuery	+=	" AND AFU_PROJET = '"+AF8->AF8_PROJET+"' "            	
			cQuery	+=	" AND AFU_REVISA = '"+AF8->AF8_REVISA+"' "
			If mv_par15 == 1
				cQuery	+=	" AND AFU_TAREFA = '"+AF9->AF9_TAREFA+"' "
			Endif
			cQuery	+=	" AND AFU_CODFRT = '"+aFrentes[nGrp,01]+"' "
			cQuery	+=	" AND AFU_DATA BETWEEN '"+DTOS(mv_par07)+"' AND  '"+DTOS(mv_par08)+"' "            	
			cQuery	+=	" AND (AFU_COD BETWEEN '"+mv_par09+"' AND  '"+mv_par10+"' OR AFU_COD = '"+SPACE(TAMSX3('AFU_COD')[1])+"') " 
			cQuery	+=	" AND AFU_TPREAL <> '1' "
			cQuery	+=	" AND AE8_FILIAL ='"+xFilial("AE8")+"' "             	
			cQuery	+=	" AND AE8_RECURS = AFU_RECURS "             	
			cQuery	+=	" AND AE8.D_E_L_E_T_ <> '*' "            	
			cQuery	+=	" AND AFU.D_E_L_E_T_ <> '*' "            	
			cQuery	+=	" ORDER BY " + SQLORDER(AFU->(IndexKey()))
			cQuery	:=	ChangeQuery(cQuery)  
		    TCQUERY cQuery New Alias QRYTRB
		    TcSetField('QRYTRB','AFU_DATA','D',8,0)
		    DbSelectArea('QRYTRB')
			DbGoTop()
			While !Eof() 

				PmsIncProc(,,,'Verificando apontamento de recursos')
				cProdRec	:=	QRYTRB->AE8_PRDREA
				If !Empty(cProdRec).AND.!Empty(aReturn[7]) 
					SB1->(dbSetOrder(1))
					SB1->(dbSeek(xFilial()+cProdRec))
					If  SB1->(!&(aReturn[7]))
						dbSelectArea("QRYTRB")
						dbSkip()
						Loop
					EndIf
				EndIf

				aItemInfo := {}
				aAdd(aItemInfo, "AFU")
				aAdd(aItemInfo, QRYTRB->AFU_RECURS)
				aAdd(aItemInfo, QRYTRB->AE8_DESCRI)
				aAdd(aItemInfo, QRYTRB->AE8_EQUIP)
				aAdd(aItemInfo, Posicione("AED", 1, xFilial() + QRYTRB->AE8_EQUIP, "AED_DESCRI"))
				aAdd(aItemInfo, QRYTRB->AFU_TAREFA)
				aAdd(aItemInfo, AF9->AF9_DESCRI)
				aAdd(aItemInfo, QRYTRB->AFU_DATA)
				aAdd(aItemInfo, QRYTRB->AFU_HORAI)
				aAdd(aItemInfo, QRYTRB->AFU_HORAF)
				aAdd(aItemInfo, QRYTRB->AFU_HQUANT - QRYTRB->AFU_HALM  )                                
				aAdd(aItemInfo, QRYTRB->AFU_CUSTO1 )                               
				If mv_par15 == 1
					nPosABC := aScan(aArrayABC,{|x| x[1]==If(Empty(cProdRec),"REC"+QRYTRB->AFU_TAREFA,"SB1"+QRYTRB->AFU_TAREFA) .And. If(!Empty(cProdRec),x[2]==cProdRec,x[2]==QRYTRB->AFU_RECURS)})
				Else
					nPosABC := aScan(aArrayABC,{|x| x[1]==If(Empty(cProdRec),"REC","SB1") .And. If(!Empty(cProdRec),x[2]==cProdRec,x[2]==QRYTRB->AFU_RECURS)})
				Endif
				If nPosABC > 0
					aArrayABC[nPosABC][6] += QRYTRB->AFU_HQUANT -  QRYTRB->AFU_HALM   
					aArrayABC[nPosABC][7] += QRYTRB->AFU_CUSTO1 
					aAdd(aArrayABC[nPosABC][9], aItemInfo)
				Else
					If Empty(cProdRec)
						aAdd(aArrayABC,{"REC"+Iif(mv_par15==1,QRYTRB->AFU_TAREFA,""),QRYTRB->AFU_RECURS,0,0,QRYTRB->AFU_TAREFA,QRYTRB->AFU_HQUANT - QRYTRB->AFU_HALM ,QRYTRB->AFU_CUSTO1 ,0, {aItemInfo},0})
					Else
						aAdd(aArrayABC,{"SB1"+Iif(mv_par15==1,QRYTRB->AFU_TAREFA,""),cProdRec,0,0,QRYTRB->AFU_TAREFA,QRYTRB->AFU_HQUANT - QRYTRB->AFU_HALM ,QRYTRB->AFU_CUSTO1 ,0, {aItemInfo},SB1->B1_CUSTD})
					EndIf
				EndIf

			    dbSelectArea("QRYTRB")
				dbSkip()
			End                              
	
	
			DbSelectArea('QRYTRB')
			dbCloseArea()
			

			If PmsChkAJC(.F.)
				dbSelectArea("AJC")
				dbSetOrder(1)
	           	cQuery	:=	" SELECT * FROM "+RETSQLNAME("AJC")+ " AJC "
				cQuery	+=	" WHERE AJC_FILIAL ='"+xFilial("AJC")+"' "             	
				cQuery	+=	" AND AJC_CTRRVS = '1' "            	
				cQuery	+=	" AND AJC_PROJET = '"+AF8->AF8_PROJET+"' "            	
				cQuery	+=	" AND AJC_REVISA = '"+AF8->AF8_REVISA+"' "            	
				If mv_par15 == 1
					cQuery	+=	" AND AJC_TAREFA = '"+AF9->AF9_TAREFA+"' "            	
				Endif
				cQuery	+=	" AND AJC_CODFRT = '"+aFrentes[nGrp,01]+"' "            	
				cQuery	+=	" AND (AJC_TIPO <> '1' OR AJC_COD BETWEEN '"+mv_par09+"' AND  '"+mv_par10+"' ) "            	
				cQuery	+=	" AND AJC_DATA BETWEEN '"+dTOS(mv_par07)+"' AND  '"+DTOS(mv_par08)+"' "            	
				cQuery	+=	" AND D_E_L_E_T_ <> '*' "            	
				cQuery	+=	" ORDER BY " + SQLORDER(AJC->(IndexKey()))
				cQuery	:=	ChangeQuery(cQuery)  
			    TCQUERY cQuery New Alias QRYTRB
			    TcSetField('QRYTRB','AJC_DATA','D',8,0)
			    DbSelectArea('QRYTRB')
				DbGoTop()
				While !Eof() 
					PmsIncProc(,,,'Verificando apontamentos diretos')
					If QRYTRB->AJC_TIPO=="1"
						SB1->(dbSetOrder(1))
						SB1->(dbSeek(xFilial()+QRYTRB->AJC_COD))
						If !Empty(aReturn[7]) .And. SB1->(!&(aReturn[7]))
							dbSelectArea("QRYTRB")
							dbSkip()
							Loop
						EndIf
						If mv_par15 ==1
							nPosABC := aScan(aArrayABC,{|x| x[1]=="SB1"+QRYTRB->AJC_TAREFA .And. x[2]==SB1->B1_COD})
						Else
							nPosABC := aScan(aArrayABC,{|x| x[1]=="SB1" .And. x[2]==SB1->B1_COD})
						Endif
					Else
						If mv_par15 ==1
							nPosABC := aScan(aArrayABC,{|x| x[1]=="DSP"+QRYTRB->AJC_TAREFA .And. x[2]==QRYTRB->AJC_TIPOD})
						Else
							nPosABC := aScan(aArrayABC,{|x| x[1]=="DSP" .And. x[2]==QRYTRB->AJC_TIPOD})
						Endif
					EndIf
					If nPosABC > 0
						aArrayABC[nPosABC][6] += QRYTRB->AJC_QUANT 
						aArrayABC[nPosABC][7] += QRYTRB->AJC_CUSTO1 
					Else
						If QRYTRB->AJC_TIPO=="1"
							aAdd(aArrayABC,{"SB1"+Iif(mv_par15==1,QRYTRB->AJC_TAREFA,""),SB1->B1_COD,0,0,QRYTRB->AJC_TAREFA,QRYTRB->AJC_QUANT ,QRYTRB->AJC_CUSTO1 ,0,{},SB1->B1_CUSTD })
						Else
							aAdd(aArrayABC,{"DSP"+Iif(mv_par15==1,QRYTRB->AJC_TAREFA,""),QRYTRB->AJC_TIPOD,0,0,QRYTRB->AJC_TAREFA,QRYTRB->AJC_QUANT,QRYTRB->AJC_CUSTO1,0, {},0 })
						EndIf
					EndIf
					dbSelectArea("QRYTRB")
					dbSkip()
				Enddo       
				DbSelectArea('QRYTRB')
				dbCloseArea()
			EndIf
			dbSelectArea("AFR")
			dbSetOrder(1)
        	cQuery	:=	" SELECT * FROM "+RETSQLNAME("AFR")+ " AFR "
			cQuery	+=	" WHERE AFR_FILIAL ='"+xFilial("AFR")+"' "             	
			cQuery	+=	" AND AFR_PROJET = '"+AF8->AF8_PROJET+"' "            	        
			cQuery	+=	" AND AFR_REVISA = '"+AF8->AF8_REVISA+"' "            	
			If mv_par15==1
				cQuery	+=	" AND AFR_TAREFA = '"+AF9->AF9_TAREFA+"' "            	
			Endif
			cQuery	+=	" AND AFR_CODFRT = '"+aFrentes[nGrp,01]+"' "            	
			cQuery	+=	" AND D_E_L_E_T_ <> '*' "            	
			cQuery	+=	" ORDER BY " + SQLORDER(AFR->(IndexKey()))
			cQuery	:=	ChangeQuery(cQuery)  
		    TCQUERY cQuery New Alias QRYTRB
		    TcSetField('QRYTRB','AFR_DATA','D',8,0)
		    DbSelectArea('QRYTRB')
			DbGoTop()
			While !Eof() 
				PmsIncProc(,,,'Verificando apontamentos de despesas')
				If SE2->(dbSeek(PmsFilial("SE2","AFR")+QRYTRB->AFR_PREFIXO+QRYTRB->AFR_NUM+QRYTRB->AFR_PARCELA+QRYTRB->AFR_TIPO+QRYTRB->AFR_FORNEC+QRYTRB->AFR_LOJA)) .And.;
					SE2->E2_EMIS1 >= mv_par07 .And. SE2->E2_EMIS1 <= mv_par08
					aItemInfo := {}
					aAdd(aItemInfo, "AFR")
					aAdd(aItemInfo, QRYTRB->AFR_FORNEC)
					aAdd(aItemInfo, Posicione("SA2", 1, xFilial("SA2") + QRYTRB->AFR_FORNEC, "A2_NOME"))
					aAdd(aItemInfo, QRYTRB->AFR_NUM)
					aAdd(aItemInfo, QRYTRB->AFR_DATA)
					aAdd(aItemInfo, QRYTRB->AFR_VENREA)
					aAdd(aItemInfo, QRYTRB->AFR_VALOR1 )
                 	If mv_par15 == 1
						nPosABC := aScan(aArrayABC,{|x| x[1]=="DSP"+AFR_TAREFA .And. x[2]==QRYTRB->AFR_TIPOD})
					Else
						nPosABC := aScan(aArrayABC,{|x| x[1]=="DSP" .And. x[2]==QRYTRB->AFR_TIPOD})
					Endif
					If nPosABC > 0
						If !(SE2->E2_TIPO $ MVABATIM)		 // Se nao for abatimento
							aArrayABC[nPosABC][7] += QRYTRB->AFR_VALOR1 
						Else
							aArrayABC[nPosABC][7] -= QRYTRB->AFR_VALOR1 
						EndIf
						aAdd(aArrayABC[nPosABC][9], aItemInfo)
					Else
						SX5->(dbSetOrder(1))
						SX5->(dbSeek(xFilial()+"FD"+QRYTRB->AFR_TIPOD))
						aAdd(aArrayABC,{"DSP"+Iif(mv_par15==1,QRYTRB->AFR_TAREFA,""),AFR_TIPOD,0,0,QRYTRB->AFR_TAREFA,0,QRYTRB->AFR_VALOR1 ,0, {aItemInfo},0})
					EndIf
				EndIf
				dbSelectArea('QRYTRB')
				dbSkip()
			End
			DbSelectArea('QRYTRB')
			dbCloseArea()
			IF AJE->(fieldpos('AJE_CODFRT')) > 0
				SE5->(dbSetOrder(9))
				dbSelectArea("AJE")
				dbSetOrder(1)     
	           	cQuery	:=	" SELECT AJE_ID,AJE_VALOR FROM "+RETSQLNAME("AJE")+ " AJE "
				cQuery	+=	" WHERE AJE_FILIAL ='"+xFilial("AJE")+"' "             	
				cQuery	+=	" AND AJE_PROJET = '"+AF8->AF8_PROJET+"' "  
				cQuery	+=	" AND AJE_REVISA = '"+AF8->AF8_REVISA+"' "            	
				If mv_par15 ==1          	
					cQuery	+=	" AND AJE_TAREFA = '"+AF9->AF9_TAREFA+"' "            	
				Endif
				cQuery	+=	" AND AJE_CODFRT = '"+aFrentes[nGrp,01]+"' "            	
				cQuery	+=	" AND D_E_L_E_T_ <> '*' "            	
				cQuery	+=	" ORDER BY " + SQLORDER(AJE->(IndexKey()))
				cQuery	:=	ChangeQuery(cQuery)  
			    TCQUERY cQuery New Alias QRYTRB
			    TcSetField('QRYTRB','AJE_DATA','D',8,0)
			    DbSelectArea('QRYTRB')
				DbGoTop()
				While !Eof() 
					PmsIncProc(,,,'Verificando apontamentos de mov. bancarios')									
					If SE5->(dbSeek(xFilial()+QRYTRB->AJE_ID)) .And.(SE5->E5_SITUACA <> "C") .And. (SE5->E5_RECPAG == "P") .And.;
							SE5->E5_DATA >= mv_par07 .And. SE5->E5_DATA <= mv_par08
						aItemInfo := {}
						aAdd(aItemInfo, "SE5")
						aAdd(aItemInfo, SE5->E5_AGENCIA)
						aAdd(aItemInfo, SE5->E5_CONTA)
						aAdd(aItemInfo, QRYTRB->AJE_VALOR )
						aAdd(aItemInfo, SE5->E5_NUMERO)
						aAdd(aItemInfo, SE5->E5_VENCTO)
						aAdd(aItemInfo, SE5->E5_NUMCHEQ)
						dbSelectArea("SA6")
						SA6->(dbSetOrder(1))
						SA6->(MSSeek(xFilial() + SE5->E5_BANCO + SE5->E5_AGENCIA + SE5->E5_CONTA))
						aAdd(aItemInfo, SA6->A6_NOME)
				 		If mv_par15==1
							nPosABC := aScan(aArrayABC,{|x| x[1]=="MOV"+SE5->E5_TASKPMS})
						Else
							nPosABC := aScan(aArrayABC,{|x| x[1]=="MOV"})
						Endif 	
						If nPosABC > 0
							aArrayABC[nPosABC][7] += QRYTRB->AJE_VALOR 
							aAdd(aArrayABC[nPosABC][9], aItemInfo)
						Else
							aAdd(aArrayABC,{"MOV"+Iif(mv_par15==1,SE4->E5_TASKPMS,""),"",0,0,SE5->E5_TASKPMS,0,QRYTRB->AJE_VALOR ,0, {aItemInfo},0})
						EndIf
					EndIf
					dbSelectArea("QRYTRB")
					dbSkip()
				End
				DbSelectArea('QRYTRB')
				dbCloseArea()
			Endif
			DbSelectArea('AF9')
		Next nTsk	
		//Imprimir dados da frente		
		If Len(aArrayABC) > 0                                                                        
			If mv_par15 == 1
				aArrayABC := aSort(aArrayABC,,,{|x,y|x[5]+x[2] < y[5]+y[2]})	
				If Len(aArrayABC) > 0
					cTrfAtu	:= aArrayABC[1,5]
				EndIf
			Else
				aArrayABC := aSort(aArrayABC,,,{|x,y|x[1]+x[2] < y[1]+y[2]})	
			Endif	
			nLi++ 
			@nLi,000 PSAY "Frente :"+aFrentes[nGrp][1]+"-"+ GetAdvFVal("LJM","LJM_DESCRI",XFilial("LJM")+ aFrentes[nGrp][1] ,1,"")//Posicione("AE8", 1, xFilial() +aFrentes[nGrp][1], "AE8_DESCRI")												
			nLi++ 
			For nx := 1 to Len(aArrayABC)
                QuebrPag()//Verifica o tamanho da pag. e quebra se necessario
				AF9->(dbSetOrder(1))
				AF9->(dbSeek(xFilial()+AF8->AF8_PROJET+cVersao+aArrayABC[nx,5]))
       		   //                                                                                          |                     PREVISTO                 |                          REALIZADO                      |          Saldo         |
//				"Frente       Descricao                      Tp.     Codigo           Descricao         UM |  Quantidade            Valor  %Proj.  %Acum. |  Qtde Emp   Qtde Atual             Valor  %Proj. %Acum. |     Qtde   Custo(Prev.)|"           		
			   //123456789012 123456789012345678901234567890 XXX 123456789012345 1234567890123456789012 12  999999999.99 9,999,999,999.99 999.99% 999.99%  9999999.99 999999999.99  9,999,999,999.99 999.99% 999.99% 999999.99 999,999,999.99 
			   //0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222
			   //0000000000111111111122222222223333333333444444444455555555556666666666777777777788888888889999999999000000000011111111112222222222333333333344444444445555555555666666666677777777778888888888999999999900000000001111111111222222
			   //0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345
				aTotFrt[1]	+=	aArrayABC[nx,3]
				aTotFrt[2]	+=	aArrayABC[nx,4]	
				aTotFrt[3]	+=	aArrayABC[nx,6]	
				aTotFrt[4]	+=	aArrayABC[nx,7]	
				aTotFrt[5]	+=	aArrayABC[nx,8]	
				Do Case
					Case Substr(aArrayABC[nx,1],1,3)=="SB1"
						QuebrPag()
						If mv_par06 <> 3
							SB1->(dbSetOrder(1))
							SB1->(dbSeek(xFilial()+aArrayABC[nx,2]))
							If mv_par15 == 1
								If nx == 1 .Or. aArrayABC[nx-1,5]!= cTrfAtu
									@ nLi,000 PSAY AF9->AF9_TAREFA
									
									If Len(AF9->AF9_TAREFA) > 12
										nLi++								
									EndIf
									@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,29)
								EndIf
							Endif
							@ nLi,044 PSAY "PRD"
							@ nLi,048 PSAY SB1->B1_COD
							@ nLi,064 PSAY Substr(SB1->B1_DESC,1,20)
							@ nLi,087 PSAY SB1->B1_UM
							@ nLi,091 PSAY aArrayABC[nx,3] Picture Tm(aArrayABC[nx,3],12,2) //X3Picture("AFA_QUANT")), 15)
							@ nLi,104 PSAY aArrayABC[nx,4] Picture Tm(aArrayABC[nx,4],16,2)//"@E 999,999,999,999.99"
							@ nLi,121 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							@ nLi,129 PSAY nPercAcm Picture "@E 999.99%"
	
				            If aArrayABC[nx,8] < 0
				               @ nLi,138 PSAY 0 Picture Tm(0,10,2)
				            Else 
				               @ nLi,138 PSAY aArrayABC[nx,8] Picture Tm(aArrayABC[nx,8],10,2)
				               nTotEmp += aArrayABC[nx,8]
				            EndIf
				
							@ nLi,149 PSAY aArrayABC[nx,6] Picture  Tm(aArrayABC[nx,6],12,2)
							@ nLi,163 PSAY aArrayABC[nx,7] Picture  Tm(aArrayABC[nx,7],16,2) //"@E 999,999,999,999.99"
							@ nLi,181 PSAY aArrayABC[nx,7]/nCustoReal*100 Picture "@E 999.99%"
							nPercAcm2 += aArrayABC[nx,7]/nCustoReal*100
							@ nLi,188 PSAY nPercAcm2 Picture "@E 999.99%"
							
							nQtdeRepo:= (aArrayABC[nx,3]-aArrayABC[nx,6])
							@ nLi,196 PSAY nQtdeRepo Picture TM(nQtdeRepo,9,2)
	
							// Saldo com o calculo do Custo Previsto
							If mv_par11 == 2
								@ nLi,206 PSAY aArrayABC[nx,4]-aArrayABC[nx,7] Picture Tm(aArrayABC[nx,4]-aArrayABC[nx,7],14,2)
							// Saldo com o calculo do Custo Atual
							Else
								If aArrayABC[nx,10]>0
									nValRepo:=aArrayABC[nx,10]
									@ nLi,206 PSAY nValRepo*nQtdeRepo Picture Tm(nValRepo*nQtdeRepo,14,2)
									nTotTarefa+= nValRepo*nQtdeRepo
								Else
									nValRepo:=aArrayABC[nx,4]-aArrayABC[nx,7]
									@ nLi,206 PSAY nValRepo Picture Tm(nValRepo,14,2)
									nTotTarefa+= nValRepo
								EndIf
							EndIf
							nLi++
							
							// impressao dos detalhes do apontamento
	
							// os detalhes do apontamento sao armazenados no elemento
							// de indice 9 do aArrayABC						
							If !Empty(aArrayABC[nx, 9]) .And. mv_par06 == 1 // relatorio analitico
								For ny := 1 To Len(aArrayABC[nx, 9])
									Do Case
										// Nota Fiscal de Entrada
										Case aArrayABC[nx, 9, ny, 1] == "AFN"
											QuebrPag()
											@ nLi, 013 PSAY STR0019 //"Fornecedor: "
											@ nLi, 025 PSAY aArrayABC[nx, 9, ny, 2]
											@ nLi, 043 PSAY "-"
											@ nLi, 045 PSAY Substr(aArrayABC[nx, 9, ny, 3], 1, 30) Picture PesqPict("SA2", "A2_NOME")
	
											@ nLi, 076 PSAY STR0020 //"NF:"
											@ nLi, 080 PSAY aArrayABC[nx, 9, ny, 4] Picture PesqPict("AFN", "AFN_DOC")
											@ nLi, 089 PSAY STR0021 //"Serie:"
											@ nLi, 096 PSAY aArrayABC[nx, 9, ny, 5] Picture PesqPict("AFN", "AFN_SERIE")
											@ nLi, 102 PSAY STR0022 //"Tipo:"
											@ nLi, 108 PSAY aArrayABC[nx, 9, ny, 6] Picture PesqPict("AFN", "AFN_TIPONF")
											@ nLi, 112 PSAY STR0023 //"Dt. Emis.:"
											@ nLi, 123 PSAY aArrayABC[nx, 9, ny, 9] Picture PesqPict("SD1", "D1_EMISSAO")
											
											@ nLi, 149 PSAY aArrayABC[nx, 9, ny, 7] Picture Tm(aArrayABC[nx, 9, ny, 8],12,2)
											@ nLi, 163 PSAY aArrayABC[nx, 9, ny, 8] Picture Tm(aArrayABC[nx, 9, ny, 8],16,2)
											@ nLi, 181 PSAY Round(aArrayABC[nx, 9, ny, 8] / nCustoReal * 100, 2) Picture "@E 999.99%"										
											nLi++
										
										// Movimentacoes Internas
										Case aArrayABC[nx, 9, ny, 1] == "SD3"
											QuebrPag()
											@ nLi, 013 PSAY STR0024 //"Movimentacao Interna"
											@ nLi, 045 PSAY STR0023 //"Dt. Emis.:"
											@ nLi, 056 PSAY aArrayABC[nx, 9, ny, 2] Picture PesqPict("SD3", "D3_EMISSAO")
											@ nLi, 066 PSAY STR0025 //"Doc.:"
											@ nLi, 072 PSAY aArrayABC[nx, 9, ny, 3] Picture PesqPict("SD3", "D3_DOC")
											@ nLi, 081 PSAY STR0026 //"Num. Ser.:"
											@ nLi, 092 PSAY aArrayABC[nx, 9, ny, 4] Picture PesqPict("SD3", "D3_NUMSERI")
											@ nLi, 115 PSAY STR0027 //"Tp. Mov.:"
											@ nLi, 125 PSAY aArrayABC[nx, 9, ny, 7] Picture PesqPict("SD3", "D3_TM")
											@ nLi, 149 PSAY aArrayABC[nx, 9, ny, 8] Picture Tm(aArrayABC[nx, 9, ny, 8],12,2)
											@ nLi, 163 PSAY aArrayABC[nx, 9, ny, 9] Picture Tm(aArrayABC[nx, 9, ny, 9],16,2)
											@ nLi, 181 PSAY Round(aArrayABC[nx, 9, ny, 9] / nCustoReal * 100, 2) Picture "@E 999.99%"										                    
											nLi++
									EndCase								
								Next nY
							EndIf
	
							If mv_par06 == 1 // relatorio analitico
								@ nLi, 000 PSAY __PrtThinLine()
								nLi++
							End If
						Endif
						nCustoTrf += aArrayABC[nx,4]
					Case Substr(aArrayABC[nx,1],1,3)=="DSP"
		                QuebrPag()//Verifica o tamanho da pag. e quebra se necessario
						If mv_par06 <> 3
							SX5->(dbSetOrder(1))
							SX5->(dbSeek(xFilial()+"FD"+aArrayABC[nx,2]))
							If mv_par15 == 1
								If nx == 1 .Or. aArrayABC[nx-1,5]!= cTrfAtu
									@ nLi,000 PSAY AF9->AF9_TAREFA
									
									If Len(AF9->AF9_TAREFA) > 12
										nLi++								
									EndIf
								
									@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,29)
								EndIf
							Endif	
							@ nLi,044 PSAY "DSP"
							@ nLi,048 PSAY Substr(aArrayABC[nx,2],1,20)
	//							@ nLi,064 PSAY Substr(aArrayABC[nx,9], 1, 20)
							@ nLi,104 PSAY aArrayABC[nx,4] Picture Tm(aArrayABC[nx,4],16,2)//"@E 999,999,999,999.99"
							@ nLi,121 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							@ nLi,129 PSAY nPercAcm Picture "@E 999.99%"
							@ nLi,138 PSAY 0 Picture Tm(0,10,2)// X3Picture("AFA_QUANT")), 15)
							@ nLi,149 PSAY aArrayABC[nx,6] Picture  Tm(aArrayABC[nx,6],12,2)
							@ nLi,163 PSAY aArrayABC[nx,7] Picture  Tm(aArrayABC[nx,7],16,2) //"@E 999,999,999,999.99"
							@ nLi,181 PSAY aArrayABC[nx,7]/nCustoReal*100 Picture "@E 999.99%"
							nPercAcm2 += aArrayABC[nx,7]/nCustoReal*100
							@ nLi,188 PSAY nPercAcm2 Picture "@E 999.99%"
							@ nLi,206 PSAY aArrayABC[nx,4]-aArrayABC[nx,7] Picture TM(aArrayABC[nx,4]-aArrayABC[nx,7],14,2)
							nLi++
	
							// impressao dos detalhes do apontamento
							If !Empty(aArrayABC[nx, 9]) .And. mv_par06 == 1 // relatorio analitico
								For ny := 1 To Len(aArrayABC[nx, 9])
									Do Case
										// Despesas Financeiras
										Case aArrayABC[nx, 9, ny, 1] == "AFR"
										// Caso ultrapassar o tamanho da pagina "58", passa imprimir em nova pg	 
											QuebrPag()
											@ nLi, 013 PSAY aArrayABC[nx, 9, ny, 2]
											@ nLi, 029 PSAY "-"
											@ nLi, 031 PSAY Substr(aArrayABC[nx, 9, ny, 3], 1, 30) Picture PesqPict("SA2", "A2_NOME")
											
											@ nLi, 066 PSAY STR0028 //"Data:"
											@ nLi, 072 PSAY aArrayABC[nx, 9, ny, 5] Picture PesqPict("AFR", "AFR_DATA")
											@ nLi, 163 PSAY aArrayABC[nx, 9, ny, 7] Picture Tm(aArrayABC[nx, 9, ny, 7],16,2)
											@ nLi, 181 PSAY Round(aArrayABC[nx, 9, ny, 7]/nCustoReal*100, 2) Picture "@E 999.99%"
											nLi++
									EndCase								
								Next nY
							EndIf
							
							If mv_par06 == 1 // relatorio analitico
								@ nLi, 000 PSAY __PrtThinLine()
								nLi++
							End If
						Endif
						nTotTarefa += aArrayABC[nx,4]
						nCustoTrf  += aArrayABC[nx,4]
					Case Substr(aArrayABC[nx,1],1,3)=="MOV"
		                QuebrPag()//Verifica o tamanho da pag. e quebra se necessario
						If mv_par06 <> 3
							If mv_par15==1
								If nx == 1 .Or. aArrayABC[nx-1,5]!= cTrfAtu
									@ nLi,000 PSAY AF9->AF9_TAREFA
									
									If Len(AF9->AF9_TAREFA) > 12
										nLi++
									EndIf
									
									@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,29)
								EndIf
							Endif
							QuebrPag()
							@ nLi,044 PSAY "MOV"
							@ nLi,064 PSAY STR0013 //"MOVIMENTO BANCARIO"
							@ nLi,104 PSAY aArrayABC[nx,4] Picture "@E 999,999,999,999.99"
							@ nLi,121 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							@ nLi,138 PSAY nPercAcm Picture "@E 999.99%"
	//						@ nLi,142 PSAY PadL(Transform(0, X3Picture("AFA_QUANT")), 15)
							@ nLi,149 PSAY aArrayABC[nx,6] Picture Tm(aArrayABC[nx,7],11,2)
							@ nLi,163 PSAY aArrayABC[nx,7] Picture Tm(aArrayABC[nx,7],16,2)
							@ nLi,181 PSAY aArrayABC[nx,7]/nCustoReal*100 Picture "@E 999.99%"
							nPercAcm2 += aArrayABC[nx,7]/nCustoReal*100
							@ nLi,188 PSAY nPercAcm2 Picture "@E 999.99%"
							nLi++
							
							// impressao dos detalhes do apontamento
							If !Empty(aArrayABC[nx, 9]) .And. mv_par06 == 1 // relatorio analitico
								For ny := 1 To Len(aArrayABC[nx, 9])
									Do Case
										// movimento bancario
										Case aArrayABC[nx, 9, ny, 1] == "SE5"
											QuebrPag()
											@ nLi, 013 PSAY STR0013 //"Movimento bancario"
	
											@ nLi, 045 PSAY STR0029 //"Banco:"
											@ nLi, 052 PSAY Substr(aArrayABC[nx, 9, ny, 8], 1, 30) Picture PesqPict("SA6", "A6_NOME")
											
											@ nLi, 086 PSAY STR0030 //"Agencia:"
											@ nLi, 095 PSAY aArrayABC[nx, 9, ny, 2] Picture PesqPict("SE5", "E5_AGENCIA")
											
											@ nLi, 103 PSAY STR0031 //"Conta:"
											@ nLi, 110 PSAY aArrayABC[nx, 9, ny, 3] Picture PesqPict("SE5", "E5_CONTA")
											
											@ nLi, 123 PSAY STR0032 //"Num. Tit.:"
											@ nLi, 134 PSAY aArrayABC[nx, 9, ny, 5] Picture PesqPict("SE5", "E5_NUMERO")
											
											@ nLi, 143 PSAY STR0033 //"Dt. Venc.:"
											@ nLi, 155 PSAY aArrayABC[nx, 9, ny, 6] Picture PesqPict("SE5", "E5_VENCTO")
											
											@ nLi, 163 PSAY aArrayABC[nx, 9, ny, 4] Picture Tm(aArrayABC[nx, 9, ny, 4],16,2)
											@ nLi, 181 PSAY Round(aArrayABC[nx, 9, ny, 4]/nCustoReal*100, 2) Picture "@E 999.99%"										
											nLi++
									EndCase								
								Next
							EndIf
	
							If mv_par06 == 1 // relatorio analitico
								@ nLi, 000 PSAY __PrtThinLine()
								nLi++
							End If
						Endif
						nCustoTrf += aArrayABC[nx,4]
					Case Substr(aArrayABC[nx,1],1,3)=="REC"
		                QuebrPag()//Verifica o tamanho da pag. e quebra se necessario
						If mv_par06 <> 3
							AE8->(dbSetOrder(1))
							AE8->(dbSeek(xFilial()+aArrayABC[nx,2]))
							If mv_par15 == 1
								If nx == 1 .Or. aArrayABC[nx-1,5]!= cTrfAtu
									@ nLi,000 PSAY AF9->AF9_TAREFA
									
									If Len(AF9->AF9_TAREFA) > 12
										nLi++
									EndIf
									
									@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,29)
								EndIf
							EndIf
	                        
	                        IF AE8->AE8_RECFRT <> '2'

						    dBselectarea("SB1")
						    dBsetorder(1)
						    dbseek(xFilial("SB1")+AE8->AE8_PRODUT)   
	                        
							@ nLi,044 PSAY "REC"
							@ nLi,048 PSAY AE8->AE8_RECURS
							@ nLi,064 PSAY Substr(SB1->B1_DESC,1,20)
							@ nLi,087 PSAY "HR"
							@ nLi,091 PSAY aArrayABC[nx,3] Picture Tm(aArrayABC[nx,3],12,2) //X3Picture("AFA_QUANT")), 15)
							@ nLi,104 PSAY aArrayABC[nx,4] Picture Tm(aArrayABC[nx,4],16,2)//"@E 999,999,999,999.99"
							@ nLi,121 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							@ nLi,129 PSAY nPercAcm Picture "@E 999.99%"
	 			            @ nLi,138 PSAY 0 Picture Tm(0,10,2)
	 
							@ nLi,149 PSAY aArrayABC[nx,6] Picture  Tm(aArrayABC[nx,6],12,2)
							@ nLi,163 PSAY aArrayABC[nx,7] Picture  Tm(aArrayABC[nx,7],16,2) //"@E 999,999,999,999.99"
							@ nLi,181 PSAY aArrayABC[nx,7]/nCustoReal*100 Picture "@E 999.99%"
	
							nPercAcm2 += aArrayABC[nx,7]/nCustoReal*100
							@ nLi,188 PSAY nPercAcm2 Picture "@E 999.99%"
	
							nQtdeRepo:= (aArrayABC[nx,3]-aArrayABC[nx,6])
							@ nLi,196 PSAY nQtdeRepo Picture Tm(nQtdeRepo,9,2)
	
							// saldo com o cálculo do Custo Previsto
							If mv_par11==2
								@ nLi,206 PSAY aArrayABC[nx,4]-aArrayABC[nx,7] Picture Tm(aArrayABC[nx,4]-aArrayABC[nx,7],14,2)
	
							// saldo com o cálculo do Custo Atual
							Else
								If aArrayABC[nx,10]>0
									nValRepo:=aArrayABC[nx,10]
									@ nLi,207 PSAY nValRepo*nQtdeRepo Picture Tm(nValRepo*nQtdeRepo,14,2)
									nTotTarefa+= nValRepo*nQtdeRepo
								Else
									nValRepo:=aArrayABC[nx,4]-aArrayABC[nx,7]
									@ nLi,207 PSAY nValRepo Picture Tm(nValRepo,14,2)
									nTotTarefa+= nValRepo
								EndIf
							EndIf
							nLi++
							
							ENDIF                        
	
	
							// impressao dos detalhes do apontamento
							If mv_par15 <> 1 .And. !Empty(aArrayABC[nx, 9]) .And. mv_par06 == 1 // relatorio analitico
								For ny := 1 To Len(aArrayABC[nx, 9])
									Do Case
										// Apontamento de Recurso
										Case aArrayABC[nx, 9, ny, 1] == "AFU"
											QuebrPag()
		  									@ nLi, 037 PSAY STR0035 //"Tarefa:"
											@ nLi, 050 PSAY aArrayABC[nx, 9, ny, 06] Picture PesqPict("AFU", "AFU_TAREFA")
											
											If Len(aArrayABC[nx, 9, ny, 06]) > 12
												nLi++
											EndIf
											
											@ nLi, 062 PSAY "-"
											@ nLi, 064 PSAY Substr(aArrayABC[nx, 9, ny, 07], 1, 70) Picture PesqPict("AF9", "AF9_DESCRI")
											@ nLi, 149 PSAY aArrayABC[nx, 9, ny, 11]      Picture Tm(aArrayABC[nx, 9, ny, 11],12,2)//, X3Picture("AFA_QUANT")), 15)
											@ nLi, 163 PSAY aArrayABC[nx, 9, ny, 12]      Picture Tm(aArrayABC[nx, 9, ny, 12],16,2)
											nLi++
									EndCase								
								Next nY
							EndIf
	
							If mv_par06 == 1 // relatorio analitico
								@ nLi, 000 PSAY __PrtThinLine()
								nLi++
							End If
						Endif
						nCustoTrf += aArrayABC[nx,4]							
				EndCase

				nRealTrf += aArrayABC[nx,7]
				nPrvPer += aArrayABC[nx,4]
				nRealPer+= aArrayABC[nx,7]
				If mv_par15 == 1
					If nx==Len(aArrayABC) .Or. aArrayABC[nx+1,5]!= cTrfAtu
						If mv_par06 <> 3
							@ nLi,086 PSAY "Total da Tarefa :"
						Else
							@ nLi,000 PSAY AF9->AF9_TAREFA
				
							If Len(AF9->AF9_TAREFA) > 12
								nLi++								
							EndIf
							@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,80)
						Endif

						@ nLi,104 PSAY nCustoTrf  Picture Tm(nCustoTrf,16,2)
						@ nLi,121 PSAY nCustoTrf /nCustoPrj*100 Picture "@E 999.99%"
						@ nLi,129 PSAY nPercAcm Picture "@E 999.99%"

						@ nLi,163 PSAY nRealTrf  Picture Tm(nRealTrf,16,2)
						@ nLi,181 PSAY nRealTrf /nCustoReal*100 Picture "@E 999.99%"
						@ nLi,188 PSAY nPercAcm2 Picture "@E 999.99%"
						// Saldo com o calculo do Custo Atual
						
						
						If mv_par11 == 1
							nTotDsp	:= 0
							For nFaz:=1 to Len(aArrayABC)
								If Substr(aArrayABC[nFaz][1],1,3)=="DSP" 
									If nx == 1 .Or. aArrayABC[nx-1,5] == cTrfAtu
										nTotDsp += aArrayABC[nFaz][7]
									EndIf
								EndIf
							Next nFaz
							@ nLi,206 PSAY nTotTarefa-nTotDsp Picture TM(nTotTarefa-nTotDsp,14,2)
							nTotRepo   += nTotTarefa
							nTotDsp    := 0
							nTotTarefa := 0
						// Saldo com o calculo do Custo Previsto
						Else
							@ nLi,206 PSAY nCustoTrf-nRealTrf Picture TM(nCustoTrf-nRealTrf,14,2)
						EndIf
						
						nLi:=nLi+1
						If mv_par06 <> 3
							@ nLi,080 PSAY "Custo Unit.Prv.Tarefa:"
							@ nLi,104 PSAY AF9->AF9_UNIT    Picture Tm(nCustoTrf,16,2)

                            dBselectarea("AFF")
                            dbsetorder(1)
                            dbseek(xFilial("AFF")+AF8->AF8_PROJET+AF8->AF8_REVISA+aArrayABC[nx,5])
							_nUniReal:=0
							
                            While AFF_FILIAL + AFF_PROJET + AFF_REVISA + AFF_TAREFA == xFilial("AFF")+AF8->AF8_PROJET+AF8->AF8_REVISA+aArrayABC[nx,5] .AND. !Eof()
                                                                                                 
                                 
                                  IF AFF->AFF_DATA <= MV_PAR08 .AND. Alltrim(AFF_FRENTE) = Alltrim(aFrentes[nGrp][1])
                                     _nUniReal:=AFF->AFF_QUANT
                                  ENDIF
                            
                                  dBselectarea("AFF")
                                  dBskip()
                            Enddo 
                            
                            
							@ nLi,139 PSAY "Custo Unit.Real.Tarefa:"
							@ nLi,163 PSAY nRealTrf / _nUniReal Picture Tm(nCustoTrf,16,2)
							@ nLi,181 PSAY "Qtd Medicao :"						
							@ nLi,195 PSAY _nUniReal Picture Tm(nCustoTrf,10,2)
						Endif

						
						nCustoTrf := 0
						nRealTrf  := 0
						nLi++
						If mv_par06 <> 3
							nLi++
						Endif
						If nx!=Len(aArrayABC) 
							cTrfAtu := aArrayABC[nx+1,5]
						EndIf
					EndIf
				Endif
			Next nX

			nLi++
			@ nLi,070 PSAY "Totais da frente"
		//	@ nLi,091 PSAY aTotFrt[1] Picture Tm(aTotFrt[1],12,2)
			@ nLi,104 PSAY aTotFrt[2] Picture Tm(aTotFrt[2],16,2)
        //  @ nLi,138 PSAY aTotFrt[5] Picture Tm(aTotFrt[5],10,2)
		//	@ nLi,149 PSAY aTotFrt[3] Picture Tm(aTotFrt[1],12,2)
			@ nLi,163 PSAY aTotFrt[4] Picture Tm(aTotFrt[2],16,2)
			@ nLi,206 PSAY aTotFrt[2]-aTotFrt[4] Picture Tm(aTotFrt[2]-aTotFrt[4],14,2)

			nLi++
		EndIf                        
		aTotPrj[1]	+=	aTotFrt[1]
		aTotPrj[2]	+=	aTotFrt[2]
		aTotPrj[3]	+=	aTotFrt[3]
		aTotPrj[4]	+=	aTotFrt[4]
		aTotPrj[5]	+=	aTotFrt[5]
	Next nGrp	
    QuebrPag()//Verifica o tamanho da pag. e quebra se necessario

	@ nLi,070 PSAY "Totais do Projeto"
//	@ nLi,091 PSAY aTotPrj[1] Picture Tm(aTotPrj[1],12,2)
	@ nLi,104 PSAY aTotPrj[2] Picture Tm(aTotPrj[2],16,2)
//  @ nLi,138 PSAY aTotPrj[5] Picture Tm(aTotPrj[5],10,2)
//	@ nLi,149 PSAY aTotPrj[3] Picture Tm(aTotPrj[1],12,2)
	@ nLi,163 PSAY aTotPrj[4] Picture Tm(aTotPrj[2],16,2)
	@ nLi,206 PSAY aTotPrj[2]-aTotPrj[4] Picture Tm(aTotPrj[2]-aTotPrj[4],14,2)
	nLi++
	dbSelectArea("AF8")
	dbSkip()
EndDo
		
Roda(0,"",Tamanho)	

RestArea(aArea)
Return

Static Function QuebrPag()//Verifica se a quantid. de linha estoura o tam. da pag, pulando para a proxima.
If nLi > 58
	nLi := 0
	nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
	nLi++
EndIf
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
//³ MV_PAR01 : Projeto   de ?                                              ³
//³ MV_PAR02 : Ate?                                                        ³
//³ MV_PAR03 : Data projeto de                                    		     ³
//³ MV_PAR04 : Data projeto ate                                   		     ³
//³ MV_PAR05 : Versao ?		Branco = Atual                                   ³
//³ MV_PAR06 : Relatorio ?		Analitico / Sintetico                        ³
//³ MV_PAR07 : Periodo de                                    		           ³
//³ MV_PAR08 : Periodo ate                                   		           ³
//³ MV_PAR09 : Produto de                                   		           ³
//³ MV_PAR10 : Produto Ate                                   		           ³
//³ MV_PAR11 : Custo ?		Atual / Previsto                  		           ³
//³ MV_PAR12 : Recurso de                                   		       ³
//³ MV_PAR13 : Recurso Ate                                   		           ³
//³ MV_PAR16 : Tarefa de                                           		       ³
//³ MV_PAR17 : Tarefa Ate                                   		           ³


PutSx1( "CCT070", "01","Projeto de         ?","De Proyecto        ?","From project       ?","mv_ch1","C",10,0,1,"G","","AF8","","",;
	"mv_par01","","","","","","","","","","","","","","","","",,,)

PutSx1( "CCT070", "02","Projeto ate         ?","A Proyecto        ?","To project       ?","mv_ch2","C",10,0,1,"G","","AF8","","",;
	"mv_par02","","","","","","","","","","","","","","","","",,,)

PutSx1( "CCT070", "03","Data projeto de         ?","De fecha proyecto       ?","From project date          ?","mv_ch3","D",8,0,1,"G","","","","",;
	"mv_par03","","","","","","","","","","","","","","","","",,,)

PutSx1( "CCT070", "04","Data projeto Ate        ?","Fecha proyecto a          ?","To project Date            ?","mv_ch4","D",8,0,1,"G","","","","",;
	"mv_par04","","","","","","","","","","","","","","","","",,,)

PutSx1( "CCT070", "05","Versao       ?","Version          ?","Version           ?","mv_ch5","C",4,0,1,"G","","","","",;
	"mv_par05","","","","","","","","","","","","","","","","",,,)

PutSx1( "CCT070", "06","Tipo            ?","Tipo                 ?","Type               ?","mv_ch6","N",1,0,2,"C","","","","",;
	"mv_par06","Analitico","Analitico","Analitico","1","Sintetico","Sintetico","Sintetico","Resumido","Resumido","Resumido","","","","","","",,,)

PutSx1( "CCT070", "07","Periodo de         ?","De Periodo         ?","From date          ?","mv_ch7","D",8,0,1,"G","","","","",;
	"mv_par07","","","","","","","","","","","","","","","","",,,)

PutSx1( "CCT070", "08","Periodo Ate        ?","A Periodo          ?","To Date            ?","mv_ch8","D",8,0,1,"G","","","","",;
	"mv_par08","","","","","","","","","","","","","","","","",,,)

PutSx1( "CCT070", "09","Produto de         ?","De producto        ?","From product       ?","mv_ch9","C",15,0,1,"G","","SB1","","",;
	"mv_par09","","","","","","","","","","","","","","","","",,,)

PutSx1( "CCT070", "10","Produto Ate        ?","A producto         ?","To product         ?","mv_cha","C",15,0,1,"G","","SB1","","",;
	"mv_par10","","","","","","","","","","","","","","","","",,,)

PutSx1( "CCT070", "11","Custo              ?","Costo              ?","Cost               ?","mv_chb","N",1,0,2,"C","","","","",;
	"mv_par11","Atual","Actual","Current","1","Previsto","Previsto","Forecast","","","","","","","","","",,,)

PutSx1( "CCT070", "12","Frente de         ?","De frente       ?","From front         ?","mv_chc","C",15,0,1,"G","","AE8FRT","","",;
	"mv_par12","","","","","","","","","","","","","","","","",,,)

PutSx1( "CCT070", "13","Frente Ate        ?","A frente         ?","To front          ?","mv_chd","C",15,0,1,"G","","AE8FRT","","",;
	"mv_par13","","","","","","","","","","","","","","","","",,,)

PutSx1( "CCT070", "14","Imprimir participacao ?","Imprimir participacao ?","Imprimir participacao ?","mv_che","N",1,0,2,"C","","","","",;
	"mv_par14","Sim","Sim","Sim","1","Nao","Nao","Nao","","","","","","","","","",,,)

PutSx1( "CCT070", "15","Quebrar por tarefa ?","Quebrar por tarefa ?","Quebrar por tarefa ?","mv_chf","N",1,0,2,"C","","","","",;
	"mv_par15","Sim","Sim","Sim","1","Nao","Nao","Nao","","","","","","","","","",,,)

PutSx1( "CCT070", "16","Tarefa de         ?","De Tarea        ?","From task          ?","mv_chg","C",12,0,1,"G","","","","",;
	"mv_par16","","","","","","","","","","","","","","","","",,,)

PutSx1( "CCT070", "17","Tarefa Ate        ?","A Tarea          ?","To task           ?","mv_chh","C",12,0,1,"G","","","","",;
	"mv_par17","","","","","","","","","","","","","","","","",,,)


Return

