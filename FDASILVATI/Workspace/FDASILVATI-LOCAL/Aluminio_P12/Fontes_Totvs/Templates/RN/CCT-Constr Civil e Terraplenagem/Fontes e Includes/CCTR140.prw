#INCLUDE "CCTR140.ch"
#DEFINE CHRCOMP If(aReturn[4]==1,15,18)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CCTR140  ³ Autor ³ Edson Maricate        ³ Rev. ³ 02.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao da Curva ABC valor previsto do projeto.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTR140()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define Variaveis                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1   := STR0001 //"Este relatorio ira imprimir a curva ABC dos custos previstos para a execucao do projeto de acordo com parametros solicitados."
Local cDesc2   := "" 
Local cDesc3   := ""
Local cString  := "AF8"
Local lDic     := .F.
Local lComp    := .T.
Local lFiltro  := .T.
Local wnrel    := "CCTR140"

Private NomeProg:= "CCTR140"
Private Titulo  := STR0002 //"Curva ABC"
Private Tamanho := "M"   // P/M/G
Private Limite  := 132   // 80/132/220
Private nLi     := 100 // Contador de Linhas
Private aOrdem  := {}//{STR0003,STR0004,STR0012,STR0013,STR0014} //"PROJETO+PRODUTO+DESPESA"###"TAREFA+PRODUTO+DESPESA" //"TAREFA"###"COMPOSICAO"###"SUB-COMPOSICAO"
Private cPerg   := "CCR140"  // Pergunta do Relatorio
Private aReturn := { STR0005, 1, STR0006, 1, 2, 1, "","" }  //"Zebrado"###"Administracao"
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

AjustaSX1CCT()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica as Perguntas Seleciondas                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Projeto   de ?                                              ³
//³ MV_PAR02 : Ate?                                                        ³
//³ MV_PAR03 : Data projeto de                                    		   ³
//³ MV_PAR04 : Data projeto ate                                   		   ³
//³ MV_PAR05 : Versao ?		Branco = Todas, 1-2;3-3;5-5                    ³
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

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	dbClearFilter()
	Return
Endif

RptStatus( {|lEnd| CCR140Imp(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

Set Device To Screen
Set Printer To
If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCR140IMP³ Autor ³ Edson Maricate                ³ Data ³19.06.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a impressao do detalhe do relatorio                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CCR140Imp(lEnd,wnRel,cString,nomeprog,Titulo)

Local aABC	   := {}
Local nCusto   := 0
Local nCustoTsk:= 0
Local nX       := 0
Local nPerAcum := 0
Local Cabec1 := ""
Local Cabec2 := ""
Local cGrupo := ""

//Tarefa       Descricao            Tp.     Codigo           Descricao         UM      Quantidade              Valor  %Proj.  %Acum.
//123456789012 12345678901234567890 XXX 123456789012345 1234567890123456789012 12 999999999999.99 999,999,999,999.99 999.99% 999.99%
Cabec1	:= STR0008 //"Tarefa       Descricao            Tp.     Codigo           Descricao         UM      Quantidade              Valor  %Proj.  %Acum."
Cabec2	:= ""
Titulo  := STR0002 //"Curva ABC"
	
PmsNewProc()

dbSelectArea("AF8")
dbSetOrder(1)
MsSeek(xFilial("AF1") + Mv_Par01,.T.)

If (xFilial("AF8") == AF8->AF8_FILIAL)  .And. (AF8->AF8_PROJET >= mv_par01) .And. (AF8->AF8_PROJET <= mv_par02)
	While !Eof() .And. (xFilial("AF8") == AF8->AF8_FILIAL)  .And. (AF8->AF8_PROJET >= mv_par01) .And. (AF8->AF8_PROJET <= mv_par02)

		PmsIncProc()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executa o filtro do usuario.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(aReturn[7]) .And. !&(aReturn[7])
			dbSelectArea("AF8")
			dbSkip()
			Loop
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica a data do projeto.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AF8->AF8_DATA > mv_par04 .Or. AF8->AF8_DATA < mv_par03
			dbSelectArea("AF8")
			dbSkip()
			Loop
		EndIf
    	

		//Versao do Projeto
		Mv_Par05  := If(Empty(Mv_Par05),AF8->AF8_REVISA,Mv_Par05)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrega os valores do projeto.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Ccr140Ini(@aABC,@nCusto)
	
		If (Len(aABC) > 0)
			If nLi > 58
				nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
				nLi++
			EndIf

			@ nLi,00 PSAY __PrtThinLine()
			nLi++

			@ nLi,000 PSAY STR0009 + AF8->AF8_PROJET + " - " + AF8->AF8_DESCRI  //"Projeto :"
			nLi++

			@ nLi,000 PSAY STR0010+ mv_par05 //"Versao  :"
			nLi++
		
			@ nLi,00 PSAY __PrtThinLine()
			nLi++

			For nX:= 1 To Len(aABC)
				If nLi > 58
					nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
					nLi++
				EndIf
		
				If aABC[nx][6] >= mv_par06 .AND. aABC[nx][6] <= mv_par07
				   	IF  cGrupo != aABC[nx][6]
				   		If !Empty(cGrupo)
				       		nLi += 2
				       	  	@ nLi,070 PSAY "Total Grupo "+cGrupo+": "
				       	  	@ nLi,096 PSAY nCustoTsk PICTURE PesqPict("AFA","AFA_CUSTD")
				       	  	nLi++
				       	  	@ nLi,00 PSAY __PrtThinLine()
				       	  	nCustoTsk := 0 
				       	  	nLi += 3
				        Endif
			    		//@ nLi,00 PSAY __PrtThinLine()
			            nLi++
			            AE5->(DbSeek(xFilial("AE5")+aABC[nx][6]))
			            @ nLi,000 PSAY "Grupo: "+Alltrim(aABC[nx][6])+" - "+Alltrim(AE5->AE5_DESCRI)
			            nLi++
			    		//@ nLi,00 PSAY __PrtThinLine()
			    		nLi += 2
			    		cGrupo := aABC[nx][6]
			  	   	EndIf
					
					nCustoTsk+= aABC[nx,5]
					AF9->(dbSetOrder(1))
					AF9->(dbSeek(xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05+aABC[nx,3]))
		
					If aABC[nx,1] == "PRD"
						SB1->(dbSetOrder(1))
						SB1->(dbSeek(xFilial("SB1")+aABC[nx,2]))
					
						@ nLi,000 PSAY AF9->AF9_TAREFA
						@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,19)
						@ nLi,034 PSAY "PRD"
						@ nLi,038 PSAY SB1->B1_COD
						@ nLi,054 PSAY Substr(SB1->B1_DESC,1,20)
						@ nLi,077 PSAY SB1->B1_UM
						@ nLi,080 PSAY aABC[nx,4] PICTURE PesqPict("AFA","AFA_QUANT")
						@ nLi,096 PSAY aABC[nx,5] PICTURE PesqPict("AFA","AFA_CUSTD")
						@ nLi,115 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
		
						nPerAcum += aABC[nx,5]/nCusto*100
						@ nLi,123 PSAY nPerAcum PICTURE "@E 999.99%"
						nLi++
							
					ElseIf aABC[nx,1] == "DSP"
						@ nLi,000 PSAY AF9->AF9_TAREFA
						@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,19)
						@ nLi,034 PSAY "DSP"
						@ nLi,054 PSAY Substr(aABC[nx,2],1,20)
						@ nLi,096 PSAY aABC[nx,5] PICTURE PesqPict("AFA","AFA_CUSTD")
						@ nLi,115 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
					
						nPerAcum += aABC[nx,5]/nCusto*100
						@ nLi,123 PSAY nPerAcum PICTURE "@E 999.99%"
						nLi++
					EndIf	
				EndIf
			Next    

       		nLi += 2
       	  	@ nLi,070 PSAY "Total Grupo "+cGrupo+": "
       	  	@ nLi,096 PSAY nCustoTsk PICTURE PesqPict("AFA","AFA_CUSTD")
			nLi++
			@ nLi,00 PSAY __PrtThinLine()
			nLi++
			@ nLi,075 PSAY STR0011 //"Total....."
			@ nLi,096 PSAY nCusto  PICTURE PesqPict("AFA","AFA_CUSTD")
			nLi+=2
	
		EndIf

		aABC     := {}
		nPerAcum := 0
		nCustoTsk:= 0
		nCusto   := 0

		dbSelectArea("AF8")
		dbSkip()
	End

	Roda(0,"",Tamanho)	
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ CCR140Ini   ³ Autor ³Fabio Rogerio Pereira³ Data ³16.09.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avalia os dados do PROJETO								   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ccr140Ini(aPar1, nPar1)				                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Ccr140Ini(aABC,nCusto)
Local aArea    := GetArea()
Local nPos     := 0
Local nQuantAFA:= 0
Local nValorAFB:= 0
Local cDesc	   := ""	
Local cCompos  := ""
Local nDecCst	:= TamSX3("AF9_CUSTO")[2]

dbSelectArea("AF9")
dbSetOrder(4) //(1)
If MsSeek(xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05) 
	While !Eof() .And. (xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05 == AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA)
		If AF9->AF9_GRPCOM < MV_PAR06 .OR. AF9->AF9_GRPCOM > MV_PAR07
		   AF9->(DbSkip())
		   Loop
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica os produtos do orcamento.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("AFA")
		dbSetOrder(1)
		If MsSeek(xFilial("AFA")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)
			While !Eof() .And. (xFilial("AFA")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA == AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA+AFA->AFA_TAREFA)
				nPos     := aScan(aABC,{|x| x[1] == "PRD" .And. x[2] == AFA->AFA_PRODUT .And. x[3]== AFA->AFA_TAREFA})
				nQuantAFA:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT,AF9->AF9_HDURAC)
				If (nPos > 0)
					aABC[nPos,4]+= nQuantAFA
					aABC[nPos,5]+= xMoeda(NoRound(nQuantAFA * AFA->AFA_CUSTD,nDecCst),AFA->AFA_MOEDA,1)
				Else
					aAdd(aABC,{"PRD",AFA->AFA_PRODUT,AFA->AFA_TAREFA,nQuantAFA,xMoeda(NoRound(nQuantAFA * AFA->AFA_CUSTD,nDecCst),AFA->AFA_MOEDA,1),AF9->AF9_GRPCOM})
				EndIf
					
				nCusto += xMoeda(NoRound(nQuantAFA * AFA->AFA_CUSTD,nDecCst),AFA->AFA_MOEDA,1)
				PmsIncProc()
				dbSelectArea("AFA")
				dbSkip()
			End
		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica as despesa do orcamento. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("AFB")
		dbSetOrder(1)
		If MsSeek(xFilial("AFB")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)
			While !Eof() .And. (xFilial("AFB")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA == AFB->AFB_FILIAL+AFB->AFB_PROJET+AFB->AFB_REVISA+AFB->AFB_TAREFA)
				nPos     := aScan(aABC,{|x| x[1] == "DSP" .And. x[2] == AFB->AFB_DESCRI .And. x[3] == AFB->AFB_TAREFA})
				nValorAFB:= NoRound(PmsAFBValor(AF9->AF9_QUANT,AFB->AFB_VALOR),nDecCst)
				If (nPos > 0)
					aABC[nPos,5]+= xMoeda(nValorAFB,AFB->AFB_MOEDA,1)
				Else
					aAdd(aABC,{"DSP",AFB->AFB_DESCRI,AFB->AFB_TAREFA,0,xMoeda(nValorAFB,AFB->AFB_MOEDA,1)})
				EndIf
				nCusto += xMoeda(nValorAFB,AFB->AFB_MOEDA,1)
					
				PmsIncProc()
				dbSelectArea("AFB")
				dbSkip()
			End
		EndIf
		    
		PmsIncProc()
		dbSelectArea("AF9")
		dbSkip()
	End
EndIf	

RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1³ Autor ³ Fabio Jadao Caires            ³ Data ³21.05.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera perguntas no SX1 caso elas nao existam                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1CCT()
Local _sAlias := Alias()
Local aRegs := {}
Local i,j

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)

//          Grupo/Ordem/Pergunta/PerguntaEsp/PerguntaIng/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/DefSpa1/DefEng1/Cnt01/Var02/Def02/DefSpa2/DefEng2/Cnt02/Var03/Def03/DefSpa3/DefEng3/Cnt03/Var04/Def04/DefSpa4/DefEng4/Cnt04/Var05/Def05/DefSpa5/DefEng5/Cnt05/F3/SXG
aAdd(aRegs,{cPerg,"01","Projeto  De        ?","","","mv_ch1","C",10,00,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","AF8",""})
aAdd(aRegs,{cPerg,"02","Projeto Ate        ?","","","mv_ch2","C",10,00,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","AF8",""})
aAdd(aRegs,{cPerg,"03","Data do projeto  De?","","","mv_ch3","D",08,00,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"04","Data do projeto Ate?","","","mv_ch4","D",08,00,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"05","Versao             ?","","","mv_ch5","C",02,00,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"06","Grupo  De          ?","","","mv_ch6","C",05,00,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","AE5",""})
aAdd(aRegs,{cPerg,"07","Grupo Ate          ?","","","mv_ch7","C",05,00,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","AE5",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

dbSelectArea(_sAlias)

Return