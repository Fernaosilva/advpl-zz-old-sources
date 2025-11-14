#INCLUDE "plsa126.ch"

#include "PLSMGER.CH"
#include "PROTHEUS.CH"

#define K_ExcLote 4
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa ³ PLSA126    ³ Autor ³ Tulio Cesar       ³ Data ³ 28.12.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa o valor de pagamentos divididos entre o corpo     ³±±
±±³          ³ clinico de uma clinica.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA126
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina :=	MenuDef()
PRIVATE cCadastro := STR0005 //"Gerar Pagamentos Divididos"

BDP->(mBrowse(06,01,22,75,"BDP",,"BDP->BDP_STATUS='1'"))

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ PLSA126INC ³ Autor ³ Tulio Cesar       ³ Data ³ 28.12.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa o valor de pagamentos divididos entre o corpo     ³±±
±±³          ³ clinico de uma clinica.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA126INC(cAlias,nReg,nOpc)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nOpca
LOCAL aRetorno                                  
LOCAL cCodRDA     
LOCAL aCompPag   := {}
LOCAL cCodsPags  := GetNewPar("MV_PLSCDPM","101")
LOCAL cCalcImp 
LOCAL aLancPagto
Local nFor1
Local nFor2
Local nFor3
Local nFor4
Local aCorpoCli
Local lDivParc 
Local aNiveis
Local nNiveis
Local lAchou
Local cCodAux

PLSMONLPGT(aLancPagto,PLSINTPAD())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa funcao padrao para incluir....                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nOpca := AxInclui(cAlias,0,K_Incluir) 

If nOpca == K_OK
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Inicio do processamento...                                          ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   BAU->(DbSetOrder(1))
   BAU->(DbSeek(xFilial("BAU")))
   While ! BAU->(Eof()) .And. BAU->BAU_FILIAL == xFilial("BAU")
         
         If BAU->BAU_MODPAG $ "2,3"
            If BAU->BAU_CODIGO >= BDP->BDP_RDADE .And. BAU->BAU_CODIGO <= BDP->BDP_RDAATE
            
               cCodRDA  := BAU->BAU_CODIGO           
               aCompPag := {}
               cCalcImp := IF(BAU->(FieldPos("BAU_CALIMP"))>0,BAU->BAU_CALIMP,"2")
               aRetorno := PLSLDCRE(cCodRDA,BDP->BDP_ANO,BDP->BDP_MES,nil,nil,"","ZZZZ","","ZZZZZZZZ","","ZZZZZZZZ",;
                                    BDP->BDP_OPERDA,BAU->BAU_CODSA2,BAU->BAU_LOJSA2,aLancPagto,cCalcImp,"","ZZZZ","","","",.F.,"",.F.,.T.)

               If aRetorno[1]
                  lDivParc := .F.
                  aCorpoCli := {}
			      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			      //³ Monta array com o Corpo Clinico e Procedimentos a dividir pagamento ³
				  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  P126Proced(@aCorpoCli, BAU->BAU_CODIGO, BDP->BDP_OPERDA)
                  For nFor1 := 1 To Len(aCorpoCli)
			      	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			     	  //³ Se nao ha procedimentos/grupos de procedimentos cadastrados para o  ³
			     	  //³ medico, divide o valor de todos os procedimentos da guia.           ³
			     	  //³ Desta forma, mantem-se a funcionalidade anterior do programa.       ³
				  	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                      If Len(aCorpoCli[nFor1, 4]) == 0
	                  	 aCompPag := aRetorno[2]
	                  	 If Len(aCompPag) > 0
	                    	For nFor2 := 1 To Len(aCompPag)
	                       	    If aCompPag[nFor2,3] $ cCodsPags
	                       	       aCorpoCli[nFor1, 3] += aCompPag[nFor2,2]
	                       	    Endif
	                     	Next nFor2
	                  	 EndIf
	                  Else          
			      	     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			     	     //³ Se ha procedimentos/grupos de procedimentos cadastrados para o  ³
			     	     //³ medico, divide apenas o valor dos procedimentos da guia que se  ³
			     	     //³ enquadrem nos procedimentos/grupos de procedimentos cadastrados ³
				  	     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	                     lDivParc := .T.
	                     For nFor2 := 1 To Len(aCorpoCli[nFor1, 4])
						     aNiveis  := PLSESPNIV(aCorpoCli[nFor1, 4][nFor2, 2])
						     nNiveis  := (aNiveis[1]+1)     
		                     aCompPag := aRetorno[7]
		                     For nFor3 := 1 To Len(aCompPag)
	                       	   If aCompPag[nFor3,5] $ cCodsPags
			                      lAchou := .F.
							      For nFor4 := 1 To nNiveis
							   	   	   If  nFor4 == 1 // Procedimento
							       		   cCodAux := aCorpoCli[nFor1, 4][nFor2, 1]+aCorpoCli[nFor1, 4][nFor2, 2]+aCorpoCli[nFor1, 4][nFor2, 3]
								       Else           // Grupo de Procedimentos
								           cCodAux := aCorpoCli[nFor1, 4][nFor2, 1]+aCorpoCli[nFor1, 4][nFor2, 2]+Subs(aCorpoCli[nFor1, 4][nFor2, 3],aNiveis[2,(nFor4-1),1],aNiveis[2,(nFor4-1),2])
								       Endif
								       If SubStr(aCompPag[nFor3,1]+aCompPag[nFor3,2]+aCompPag[nFor3,3], 1, Len(AllTrim(cCodAux))) == cCodAux
								          lAchou := .T.
								          Exit
								       EndIf
						  	      Next nFor4
					      	      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				     	    	  //³ Se o procedimento da guia se enquadrou no procedimento ou no grupo ³
				     		      //³ de procedimentos cadastrado, acumular valor para ser dividido.     ³
						  	      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						  	      If lAchou
						  	         aCorpoCli[nFor1, 3] += aCompPag[nFor3, 4]
						  	      EndIf
						  	   EndIf
	                  	     Next nFor3
	                     Next nFor2
                      EndIf
                  Next nFor1
                  
		          MsAguarde( { || ProcDiv(BAU->BAU_MODPAG,BDP->BDP_OPERDA,aCorpoCli,lDivParc) }  , 'Aguarde. Processando...' , "" , .T. ) 

               Endif   
            Endif   
         Endif   
   
   BAU->(DbSkip())
   Enddo
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ ProcDiv    ³ Autor ³ Tulio Cesar       ³ Data ³ 28.12.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa a rotina.                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcDiv(cModPag,cOpeRda,aCorpoCli,lDivParc)
LOCAL nAux
Local nTotRat
Local nDif    
Local nTotPerc
LOCAL cCodLanDeb := GetNewPar("MV_PLSLNDB","900")
LOCAL cCodLanCre := GetNewPar("MV_PLSLNCR","901")
Local nInd
                                                                   
BBB->(DbSetOrder(1))
If ! BBB->(DbSeek(xFilial("BBB")+cCodLanDeb))
   CriaBBBPad("1",cCodLanDeb)
Endif   

If ! BBB->(DbSeek(xFilial("BBB")+cCodLanCre))
   CriaBBBPad("2",cCodLanCre)
Endif   

MsProcTxt(STR0006+BAU->BAU_CODIGO+" - "+BAU->BAU_NOME) //"Processando Prestador "

If  Len(aCorpoCli) > 0
	nTotRat  := 0                        
	nTotPerc := 0                                             
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se nao ha procedimentos/grupos de procedimentos cadastrados para nenhum dos    ³
	//³ membros do corpo clinico, soma percentuais de divisao. Caso a soma seja 100%,  ³
	//³ devera fazer ajuste de centavos no ultimo membro do corpo clinico              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! lDivParc
		aEval(aCorpoCli, { |x| nTotPerc += x[2] })
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula o valor a creditar para cada membro do corpo clinico.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nInd := 1 To Len(aCorpoCli)
	    If aCorpoCli[nInd, 3] > 0
			nAux    := Round((aCorpoCli[nInd, 3]*aCorpoCli[nInd, 2])/100,2)
			nTotRat += nAux                                
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se eh o ultimo item do array, nao ha procedimentos/grupos de proce- ³
			//³ dimentos cadastrados para nenhum dos membros do corpo clinico e a   ³
			//³ soma dos percentuais de divisao somam 100%, faz ajuste de centavos  ³
			//³ no ultimo membro do corpo clinico.                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nInd == Len(aCorpocli)
				If ! lDivParc .And. nTotPerc == 100
				   nDif    := aCorpoCli[nInd, 3] - nTotRat
				   nAux    += nDif
				   nTotRat += nDif
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava o Credito para o membro do corpo clinico.                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			GravaDebCre(BDP->BDP_OPERDA,aCorpoCli[nInd, 1],BDP->BDP_ANO,BDP->BDP_MES,nAux,"C",cCodLanCre,BDP->BDP_NUMSEQ)
	    EndIf
	Next nInd

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o Debito para a RDA da Guia com o valor total dividido entre  ³
	//³ os membros do corpo clinico.                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GravaDebCre(BDP->BDP_OPERDA,BAU->BAU_CODIGO,BDP->BDP_ANO,BDP->BDP_MES,nTotRat,"D",cCodLanDeb,BDP->BDP_NUMSEQ)
   
    BEQ->(RecLock("BEQ",.T.))
    BEQ->BEQ_FILIAL := xFilial("BEQ")
    BEQ->BEQ_CODRDA := BAU->BAU_CODIGO
    BEQ->BEQ_ANO    := BDP->BDP_ANO
    BEQ->BEQ_MES    := BDP->BDP_MES
    BEQ->BEQ_NUMSEQ := BDP->BDP_NUMSEQ
    BEQ->(MsUnLock())
Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³GravaDebCre ³ Autor ³ Tulio Cesar       ³ Data ³ 28.12.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o debito ou credito                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GravaDebCre(cOpeRda,cCodRda,cAno,cMes,nValor,cTipo,cCodLan,cNumSeq)
//cTipo  "D" Debito
//       "C" Credito
LOCAL cObs
LOCAL cNomRda
LOCAL nOrdBAU := BAU->(IndexOrd())
LOCAL nRecBAU := BAU->(Recno())

cNomRda := BAU->(Posicione("BAU",1,xFilial("BAU")+cCodRda,"BAU_NOME"))

BAU->(DbSetOrder(nOrdBAU))
BAU->(DbGoTo(nRecBAU))

If cTipo == "C"
   cObs := GetNewPar("MV_PLSMSCR",STR0007) //"LANCAMENTO AUTOMATICO CREDITO CORPO CLINICO EM FUNCAO DA DIVISAO DA PRODUCAO"
Else
   cObs := GetNewPar("MV_PLSMSDB",STR0008) //"LANCAMENTO AUTOMATICO DEBITO RDA EM FUNCAO DA DIVISAO DA PRODUCAO"
Endif   

BGQ->(DbSetOrder(4))
If ! BGQ->(DbSeek(xFilial("BGQ")+cOpeRda+cCodRda+cAno+cMes+cCodLan))
   BBB->(DbSetOrder(1))
   BBB->(DbSeek(xFilial("BBB")+cCodLan))

   BGQ->(RecLock("BGQ",.T.))
   BGQ->BGQ_FILIAL := xFilial("BGQ")
   BGQ->BGQ_CODSEQ := GetSX8Num("BGQ","BGQ_CODSEQ")
   BGQ->BGQ_CODIGO := cCodRda
   BGQ->BGQ_NOME   := cNomRda
   BGQ->BGQ_ANO    := cAno
   BGQ->BGQ_MES    := cMes
   BGQ->BGQ_CODLAN := cCodLan
   BGQ->BGQ_VALOR  := nValor
   BGQ->BGQ_TIPO   := BBB->BBB_TIPSER
   BGQ->BGQ_INCIR  := BBB->BBB_INCIR
   BGQ->BGQ_INCINS := BBB->BBB_INCINS
   BGQ->BGQ_INCPIS := BBB->BBB_INCPIS
   BGQ->BGQ_INCCOF := BBB->BBB_INCCOF
   BGQ->BGQ_INCCSL := BBB->BBB_INCCSL
   BGQ->BGQ_CONMFT := BBB->BBB_CONMFT
   BGQ->BGQ_TIPOCT := BBB->BBB_TIPOCT
   BGQ->BGQ_INTERC := "0"
   BGQ->BGQ_CODOPE := cOpeRda
   BGQ->BGQ_OBS    := cObs
   BGQ->BGQ_NUMLOT := ""
   BGQ->BGQ_OPELOT := ""
   BGQ->BGQ_LANAUT := "1"          
   BGQ->BGQ_NUMLAU := ""
   BGQ->BGQ_OPELAU := ""
   BGQ->BGQ_NMSQLA := cNumSeq
   BGQ->(MsUnLock())                               
   ConfirmSX8()
 Else
   BGQ->(RecLock("BGQ",.F.))
   BGQ->BGQ_VALOR  += nValor
   BGQ->(MsUnLock())                               
Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ PLSA126EXC ³ Autor ³ Tulio Cesar       ³ Data ³ 28.12.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exclui um lote de pagamentos divididos                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA126EXC(cAlias,nReg,nOpc)
LOCAL nOpca 
LOCAL cNumSeq
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BDP->BDP_STATUS == "2"
   Help("",1,"PLSA126EXC")
   Return
Endif

cNumSeq := BDP->BDP_NUMSEQ
nOpca   := AxDeleta(cAlias,nReg,K_Visualizar) 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Leitura de todos os debitos...                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BGQ->(DbSetOrder(5))
While BGQ->(DbSeek(xFilial("BGQ")+cNumSeq))
      BGQ->(RecLock("BGQ",.F.))
      BGQ->(DbDelete())
      BGQ->(MsUnLock())
Enddo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Leitura de todos os lancamento de divisoes mensais                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BEQ->(DbSetOrder(2))
While BEQ->(DbSeek(xFilial("BEQ")+cNumSeq))
      BEQ->(RecLock("BEQ",.F.))
      BEQ->(DbDelete())
      BEQ->(MsUnLock())
Enddo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

Static Function CriaBBBPad(cTipo,cCodigo)
//1 debito
//2 credito                   
LOCAL cMsg

If cTipo == "1"
   cMsg := STR0009 //"LANCAMENTO DE DEBITO PARA PAGAMENTOS DIVIDIDOS"
Else
   cMsg := STR0010 //"LANCAMENTO DE CREDITO PARA PAGAMENTOS DIVIDIDOS"
Endif   

BBB->(RecLock("BBB",.T.))
BBB->BBB_FILIAL := xFilial("BBB")
BBB->BBB_CODSER := cCodigo
BBB->BBB_DESCRI := cMsg
BBB->BBB_VLRSER := 0
BBB->BBB_QTDCH  := 0
BBB->BBB_TIPSER := cTipo
BBB->BBB_INCIR  := "1"
BBB->BBB_INCINS := "1"
BBB->BBB_CODANT := ""
BBB->BBB_CONTA  := ""
BBB->BBB_HISTC  := ""
BBB->(MsUnLock())


Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ P126PROCED ³ Autor ³ Sandro Hoffman    ³ Data ³ 05.06.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta array com o Corpo Clinico. Para cada membro do corpo ³±±
±±³          ³ clinico, monta array com os procedimentos/grupos de proce- ³±±
±±³          ³ dimentos que deverao ter o pagamento dividido.             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function P126Proced(aCorpoCli, cCodRDA, cOpeRDA)

    Local nInd
    
	BC1->(DbSetOrder(2))
	BC1->(MsSeek(xFilial("BC1")+cCodRDA+cOpeRDA))
    Do While ! BC1->(Eof()) .And. ;
                 BC1->(BC1_FILIAL+BC1_CODIGO+BC1_CODINT) == xFilial("BC1")+cCodRDA+cOpeRDA
		aAdd(aCorpoCli, { BC1->BC1_CODRDA, BC1->BC1_PERSOC, 0, {} })
	    If BE6->(FieldPos("BE6_PGTDIV")) > 0
			nInd := Len(aCorpoCli)
			BE6->(DbSetOrder(1))
			BE6->(MsSeek(xFilial("BE6")+cCodRDA+BC1->(BC1_CODPRF+BC1_CODLOC+BC1_CODESP)))
			Do While ! BE6->(Eof()) .And. ;
			             BE6->(BE6_FILIAL+BE6_CODIGO+BE6_CODPRF+BE6_CODLOC+BE6_CODESP) == xFilial("BE6")+cCodRDA+BC1->(BC1_CODPRF+BC1_CODLOC+BC1_CODESP)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Somente grava array dos procedimentos/grupos de procedimentos se  ³
				//³ no BE6 estiver informado que o mesmo devera ser dividido.         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			    If BE6->BE6_PGTDIV == "1" // 0-Nao / 1-Sim
			       aAdd(aCorpoCli[nInd, 4], { BE6->BE6_CODTAB, BE6->BE6_CODPAD, BE6->BE6_CODPRO })
			    EndIf
			 	BE6->(DbSkip())
			EndDo
		EndIf
    	BC1->(DbSkip())
	EndDo

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Darcio R. Sporl       ³ Data ³27/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Private aRotina := {	{ STR0001	,'AxPesqui'		,0 ,K_Pesquisar		,0 ,.F.},; //"Pesquisar"
											{ STR0002	,'AxVisual  '	,0 ,K_Visualizar	,0 ,Nil},; //"Visualizar"
											{ STR0003	,'PLSA126Inc'	,0 ,K_Incluir			,0 ,Nil},; //"Incluir"
											{ STR0004	,'plsa126Exc'	,0 ,K_ExcLote			,0 ,Nil}}  //"Excluir"
Return(aRotina)