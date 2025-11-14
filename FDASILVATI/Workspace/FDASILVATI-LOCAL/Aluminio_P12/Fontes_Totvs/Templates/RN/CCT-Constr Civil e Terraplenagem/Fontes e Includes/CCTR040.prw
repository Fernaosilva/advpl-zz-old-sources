#INCLUDE "CCTR040.ch"
#INCLUDE "topconn.ch"
#DEFINE CHRCOMP If(aReturn[4]==1,15,18)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCTR040   ³ Autor ³ Rodrigo Antonio		³ Rev. ³ 09.06.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao da Curva ABC valor previsto do projeto por frentes³±±
±±³          ³TEMPLATE de CCTR											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTR040()
Local cDesc1   := STR0001 //"Este relatorio ira imprimir a curva ABC dos custos previstos para a execucao do projeto de acordo com parametros solicitados."
Local cDesc2   := "" 
Local cDesc3   := ""
Local cString  := "AF8"
Local lDic     := .F.
Local lComp    := .T.
Local lFiltro  := .T.
Local wnrel    := "CCTR040"

Private NomeProg:= "CCTR040"
Private Titulo  := "Curva ABC por frentes"
Private Tamanho := "M"   // P/M/G
Private Limite  := 132   // 80/132/220
Private nLi     := 100 // Contador de Linhas
Private aOrdem  := {"PROJETO+FRENTE+PRODUTO+DESPESA","PROJETO+FRENTE+TAREFA+PRODUTO+DESPESA"} //"TAREFA"###"COMPOSICAO"###"SUB-COMPOSICAO"
Private cPerg   := "CCT040"  // Pergunta do Relatorio
Private aReturn := { STR0005, 1, STR0006, 1, 2, 1, "",1 }  //"Zebrado"###"Administracao"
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
//³ MV_PAR01 : Projeto   de ?                                              ³
//³ MV_PAR02 : Ate?                                                        ³
//³ MV_PAR03 : Data projeto de                                    		   ³
//³ MV_PAR04 : Data projeto ate                                   		   ³
//³ MV_PAR05 : Versao ?		Branco = Todas, 1-2;3-3;5-5                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()

Pergunte(cPerg,.F.)

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,aOrdem,lComp,Tamanho,lFiltro)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	Set Filter to
	Return
Endif

SetDefault(aReturn,cString)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	Set Filter to
	Return
Endif

RptStatus( {|lEnd| PMR140Imp(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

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
±±³Programa  ³PMR140IMP³ Autor ³ Edson Maricate                ³ Data ³19.06.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a impressao do detalhe do relatorio                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Pmr140Imp(lEnd,wnRel,cString,nomeprog,Titulo)

Local aABC	   := {}
Local nCusto   := 0
Local nCustoTsk:= 0
Local nX       := 0
Local nY       := 0
Local nPerAcum := 0
Local Cabec1 := ""
Local Cabec2 := ""

Local lImpPrd := (mv_par06 == 01 .Or. mv_par06 == 03)
Local lImpRec := (mv_par06 == 02 .Or. mv_par06 == 03)

/* DEFINICAO DO ARRAY aABC
PARA PRODUTOS/DESPESAS
1- TIPO (PRD/DSP)
2- CODIGO PRODUTO/DESCRICAO DESPESA
3- TAREFA   
4- QUANTIDADE PRODUTO
5- VALOR PRODUTO / VALOR DESPESA

PARA TAREFAS
1- TAREFA
2- DESCRICAO TAREFA
3- UNIDADE DE MEDIDA             
4- QUANTIDADE TAREFA
5- CUSTO TAREFA    

PARA COMPOSICAO 
1- COMPOSICAO
2- DESCRICAO
3- UNIDADE DE MEDIDA             
4- QUANTIDADE TAREFA
5- CUSTO TAREFA    

*/

Do Case 
	Case aReturn[8] == 1
						//123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
						//000000000111111111122222222223333333333444444444455555555556666666666777777777788888888889999999999000000000011111111112222222233333333333344444444444
                 //XXX  123456789012345   1234567890123456789012345678901234567890  12    999999999999.99    999,999,999,999.99    999.99%    999.99%
		Cabec1	:= "Grupo : "
		Cabec2	:=	"Tp.      Codigo                  Descricao                       UM         Quantidade                 Valor     %Proj.     %Acum."
		Titulo  := "Curva ABC por frentes"
	Case aReturn[8] == 2
						//123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
						//000000000111111111122222222223333333333444444444455555555556666666666777777777788888888889999999999000000000011111111112222222233333333333344444444444
			   		//123456789012345 123456789012 12345678901234567890 XXX 123456789012345 1234567890123456789012 12 999999999999.99 999,999,999,999.99 999.99% 999.99%
		Cabec1	:=  "Grupo : "
		Cabec2	:=  "Tarefa       Descricao            Tp.     Codigo           Descricao         UM      Quantidade              Valor  %Proj.  %Acum."
		Titulo  := "Curva ABC por frentes x Tarefa "
		
	Case aReturn[8] == 3
						//123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
						//000000000111111111122222222223333333333444444444455555555556666666666777777777788888888889999999999000000000011111111112222222233333333333344444444444
		            //123456789012345 123456789012 123456789012345678901234567890123456789012345678901234567890123 12 999999999999.99 999,999,999,999.99 999.99% 999.99%
		Cabec1	:= "Grupo            "
		Cabec2	:= "Tarefa         Descricao                                                      UM    Quantidade           Custo      %Proj.  %Acum."
		Titulo  := STR0016 //"Curva ABC das Tarefas dos Orcamentos"
EndCase

PmsNewProc()


dbSelectArea("AF8")
dbSetOrder(1)
MsSeek(xFilial("AF8") + Mv_Par01,.T.)

If (xFilial("AF8") == AF8->AF8_FILIAL)  .And. (AF8->AF8_PROJET >= mv_par01) .And. (AF8->AF8_PROJET <= mv_par02)
	While !Eof() .And. (xFilial("AF8") == AF8->AF8_FILIAL)  .And. (AF8->AF8_PROJET >= mv_par01) .And. (AF8->AF8_PROJET <= mv_par02)

		PmsIncProc()

		// executa o filtro do usuario
		If !Empty(aReturn[7]) .And. !&(aReturn[7])
			dbSelectArea("AF8")
			dbSkip()
			Loop
		EndIf

		// verifica a data do projeto
		If AF8->AF8_DATA > mv_par04 .Or. AF8->AF8_DATA < mv_par03
			dbSelectArea("AF8")
			dbSkip()
			Loop
		EndIf
    	

		// versao do Projeto
		Mv_Par05  := If(Empty(Mv_Par05),AF8->AF8_REVISA,Mv_Par05)

		// carrega os valores do projeto
		aFrtAbc	:=	{}
		Pmr140Ini(@aFrtABC,@nCusto)
	
		If (Len(aFrtABC) > 0)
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
			cGrupoAnt	:=	""
			For nY:= 1 To Len(aFrtABC)
				aAbc	:=aFrtABC[nY,3]
				nLi++
				@ nLi,000 PSAY "Frente :"+ aFrtABC[nY,1]+"-"+ GetAdvFVal("LJM","LJM_DESCRI",XFilial("LJM")+ aFrtABC[nY,1] ,1,"")
				@ nLi,112 PSAY aFrtABC[nY,2]/nCusto*100 PICTURE "@E 999.99%"
				nLi++
				For nX	:=	1 To Len(aABC)							
					If nLi > 58
						nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
						nLi++
					EndIf
					Do Case 
						Case aReturn[8] == 1 //Por Orcamento
							If aABC[nx,1]=="PRD"
								If lImpPrd 
									SB1->(dbSetOrder(1))
									SB1->(MsSeek(xFilial("SB1") + aABC[nx,2]))
									@ nLi,000 PSAY "PRD"
									@ nLi,005 PSAY SB1->B1_COD
									@ nLi,023 PSAY Substr(SB1->B1_DESC,1,30)
									@ nLi,065 PSAY SB1->B1_UM
									@ nLi,071 PSAY aABC[nx,4] PICTURE PesqPict("AFA","AFA_QUANT")
									@ nLi,096 PSAY aABC[nx,5] PICTURE PesqPict("AFA","AFA_CUSTD")
									@ nLi,112 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
									nPerAcum += aABC[nx,5]/nCusto*100
									@ nLi,123 PSAY nPerAcum PICTURE "@E 999.99%"
									nLi++
								EndIf
			
							ElseIf aABC[nx,1]=="REC"
								If lImpRec         
									AE8->(dbSetOrder(1))
									AE8->(MsSeek(xFilial("AE8") + aABC[nx,2]))
									
									If AE8->AE8_RECFRT <> '2'
										@ nLi,000 PSAY "REC"
										@ nLi,005 PSAY AE8->AE8_RECURS
										@ nLi,023 PSAY SUBSTR(AE8->AE8_DESCRI,1,30)
										@ nLi,065 PSAY "HR"
										@ nLi,071 PSAY aABC[nx,4] PICTURE PesqPict("AFA","AFA_QUANT")
										@ nLi,096 PSAY aABC[nx,5] PICTURE PesqPict("AFA","AFA_CUSTD")
										@ nLi,112 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
										nPerAcum += aABC[nx,5]/nCusto*100
										@ nLi,123 PSAY nPerAcum PICTURE "@E 999.99%"
										nLi++
									Endif
								EndIf
	
							ElseIf aABC[nx,1]=="DSP"
								@ nLi,000 PSAY "DSP"
								@ nLi,023 PSAY aABC[nx,2]
								@ nLi,096 PSAY aABC[nx,5] PICTURE PesqPict("AFB","AFB_VALOR")
								@ nLi,112 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
								nPerAcum += aABC[nx,5]/nCusto*100				
								@ nLi,123 PSAY nPerAcum PICTURE "@E 999.99%"
								nLi++
							EndIf
	
						Case aReturn[8] == 2 //Por Tarefa
							nCustoTsk+= aABC[nx,5]
							AF9->(dbSetOrder(1))
							AF9->(dbSeek(xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05+aABC[nx,3]))
			
							If aABC[nx,1] == "PRD"
								If lImpPrd
									SB1->(dbSetOrder(1))
									SB1->(dbSeek(xFilial("SB1")+aABC[nx,2]))
									
									@ nLi,000 PSAY AF9->AF9_TAREFA
									
									If Len(AF9->AF9_TAREFA) > 12
										nLi++								
									EndIf
	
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
								EndIf							
							ElseIf aABC[nx,1]=="REC"
								If lImpRec
									AE8->(dbSetOrder(1))
									AE8->(MsSeek(xFilial("AE8") + aABC[nx,2]))
									
									IF AE8->AE8_RECFRT <> '2' 
									
										@ nLi,000 PSAY AF9->AF9_TAREFA
									
										If Len(AF9->AF9_TAREFA) > 12 
											nLi++								
										EndIf
										@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,19)
										@ nLi,034 PSAY "REC"
										@ nLi,038 PSAY AE8->AE8_RECURS
										@ nLi,054 PSAY Substr(AE8->AE8_DESCRI,1,20)
										@ nLi,077 PSAY "HR"
										@ nLi,080 PSAY aABC[nx,4] PICTURE PesqPict("AFA","AFA_QUANT")
										@ nLi,096 PSAY aABC[nx,5] PICTURE PesqPict("AFA","AFA_CUSTD")
										@ nLi,115 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
				
										nPerAcum += aABC[nx,5]/nCusto*100
										@ nLi,123 PSAY nPerAcum PICTURE "@E 999.99%"
										nLi++
									
									ENDIF
									
								EndIf
							ElseIf aABC[nx,1] == "DSP"
								@ nLi,000 PSAY AF9->AF9_TAREFA
								
								If Len(AF9->AF9_TAREFA) > 12
									nLi++
								EndIf
								@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,19)
								@ nLi,034 PSAY "DSP"
								@ nLi,054 PSAY Substr(aABC[nx,2],1,20)
								@ nLi,096 PSAY aABC[nx,5] PICTURE PesqPict("AFA","AFA_CUSTD")
								@ nLi,115 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
								
								nPerAcum += aABC[nx,5]/nCusto*100
								@ nLi,123 PSAY nPerAcum PICTURE "@E 999.99%"
								nLi++
							EndIf	
	
						Case aReturn[8] == 3 //Tarefas
							@ nLi,000 PSAY aABC[nx,1]
							@ nLi,015 PSAY Left(aABC[nx,2],55)
							@ nLi,078 PSAY aABC[nx,3]
							@ nLi,080 PSAY aABC[nx,4] PICTURE PesqPict("AFA","AFA_QUANT")
							@ nLi,096 PSAY aABC[nx,5] PICTURE PesqPict("AFA","AFA_CUSTD")
							@ nLi,115 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
							nPerAcum += aABC[nx,5]/nCusto*100
							@ nLi,123 PSAY nPerAcum PICTURE "@E 999.99%"
							nLi++
	
					EndCase
							
					If aReturn[8] == 2 .And. (Len(aAbc)==nX .Or.aAbc[nX][3] <> aAbc[nX+1][3])	
						@ nLi,075 PSAY STR0011 //"Total....."
						@ nLi,096 PSAY nCustoTsk  PICTURE PesqPict("AFA","AFA_CUSTD")
						nLi++
						nLi++						
						nCustoTsk:= 0
					EndIf
				Next    
			Next	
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
±±³Program   ³ PMR140Ini   ³ Autor ³Fabio Rogerio Pereira³ Data ³16.09.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avalia os dados do PROJETO								   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Pmr140Ini(aPar1, nPar1)				                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Pmr140Ini(aFrtABC,nCusto)
Local aArea    := GetArea()
Local nPos     := 0
Local nQuantAFA:= 0
Local nValorAFB:= 0
Local cCompos  := ""
Local nDecCst	:= TamSX3("AF9_CUSTO")[2]
Local cTrunca	:= "1"
Local nTsk
Local nGrp                                
Local aAbc	:=	{}

/* DEFINICAO DO ARRAY aABC
PARA PRODUTOS/DESPESAS
1- TIPO (PRD/DSP)
2- CODIGO PRODUTO/DESCRICAO DESPESA
3- TAREFA   
4- QUANTIDADE PRODUTO
5- VALOR PRODUTO / VALOR DESPESA
6- GRUPO

PARA TAREFAS
1- TAREFA
2- DESCRICAO TAREFA
3- UNIDADE DE MEDIDA             
4- QUANTIDADE TAREFA
5- CUSTO TAREFA    
6- GRUPO
*/
aFrentes	:=	{}
//Verificar quais Frentes estao envolvidos neste projeto
dbSelectArea("AFA")
dbSetOrder(1)     
#IFDEF TOP
	cQuery	:=	" SELECT LL1_CODFRT, LL1_TAREFA ,LL1_EXEC "             
	cQuery	+=	" FROM " + RetSqlName("LL1") 
	cQuery	+=	" WHERE LL1_FILIAL ='" + xFilial("LL1")+"' " 
	cQuery	+=	" AND LL1_PROJET = '"+AF8->AF8_PROJET+"' "            	
	cQuery	+=	" AND LL1_REVISA = '"+AF8->AF8_REVISA+"' "            	
	cQuery	+=	" AND LL1_CODFRT BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"'"             	
	cQuery	+=	" AND D_E_L_E_T_ <> '*' "            	
	cQuery	+=	" ORDER BY LL1_FILIAL,LL1_PROJET,LL1_REVISA,LL1_TAREFA"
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
#ELSE           
 DbSelectArea("LL1")
 LL1->(DbSetOrder(1)) //LL1_FILIAL, LL1_PROJET, LL1_REVISA, LL1_TAREFA, LL1_CODFRT
 LL1->(DbSeek(xFilial("LL1") + AF8->AF8_PROJET + AF8->AF8_REVISA))
 While LL1->(!Eof() .And. LL1_FILIAL == xFilial("LL1") .And. LL1_PROJET == AF8->AF8_PROJET .AND. LL1_REVISA == AF8->AF8_REVISA)
	PmsIncProc(,,,'Verificando frentes alocadas')
		If (LL1->LL1_CODFRT >= MV_PAR07) .And. (LL1->LL1_CODFRT <=MV_PAR08)
			If (nPosGrp	:=	Ascan(aFrentes,{|x| x[1]==LL1->LL1_CODFRT})) == 0 
				aAdd(aFrentes,{LL1->LL1_CODFRT,{{LL1->LL1_TAREFA,LL1->LL1_EXEC}}})     	
			Else			
				AAdd(aFrentes[nPosGrp,2],{LL1->LL1_TAREFA,LL1->LL1_EXEC})
			Endif
		Endif
		LL1->(DbSkip())
	Enddo                                                      

mSGsTOP("nao pode")
#ENDIF
DbSelectArea("AF8")
If FieldPos("AF8_TRUNCA") > 0
		cTrunca := AF8->AF8_TRUNCA
	Else
		cTrunca := "1"
EndIf


For nGrp	:=	1	To Len(aFrentes)        
	dbSelectArea("AFA")
	dbSetOrder(1)
	dbSeek(xFilial("AFA") + AF8->AF8_PROJET + AF8->AF8_REVISA)
	For nTsk	:=	1	To Len(aFrentes[nGrp][2])
		nPercExec	:=	aFrentes[nGrp,02,nTsk,2]/100
		DbSelectArea('AF9')
		DbSetOrder(1)
		DbSeek(xFilial("AF9") + AF8->AF8_PROJET + AF8->AF8_REVISA + aFrentes[nGrp,02,nTsk,1])
		DbSelectArea('AFA')
		DbSetOrder(1)
		DbSeek(xFilial("AFA") + AF9->AF9_PROJET + AF9->AF9_REVISA + AF9->AF9_TAREFA)
		While !Eof() .And. xFilial("AFA") + AF9->AF9_PROJET + AF9->AF9_REVISA+AF9->AF9_TAREFA   == ;
							AFA->AFA_FILIAL + AFA->AFA_PROJET + AFA->AFA_REVISA+AFA->AFA_TAREFA
/*			AE8->(DbSetOrder(1))
			AE8->(MsSeek(xFilial() + AFA->AFA_RECURS))
			IF AE8->AE8_RECFRT == "2"
	           	DbSkip()
	           	Loop
	   		Endif   */
			If ((AFA->(FieldPos("AFA_RECURS")) > 0 .And. Empty(AFA->AFA_RECURS))) .Or. AFA->(FieldPos("AFA_RECURS")) <= 0
				If aReturn[8] == 1
					nPos     := aScan(aABC,{|x| x[1] == "PRD" .And. x[2] == AFA->AFA_PRODUT .And. x[6] == aFrentes[nGrp][1]})
				Else
					nPos     := aScan(aABC,{|x| x[1] == "PRD" .And. x[2] == AFA->AFA_PRODUT .And. x[3] == AFA->AFA_TAREFA.And. x[6] == aFrentes[nGrp][1]})
				Endif
			Else                                                                         
				If aReturn[8] == 1
					nPos     := aScan(aABC,{|x|  x[1] == "REC" .And. x[2] == AFA->AFA_RECURS  .And. x[6] == aFrentes[nGrp][1]})
				Else
					nPos     := aScan(aABC,{|x| x[1] == "REC" .And. x[2] == AFA->AFA_RECURS .And. x[3] == AFA->AFA_TAREFA .And. x[6] == aFrentes[nGrp][1]})
				Endif
			EndIf
			nQuantAFA:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT,AF9->AF9_HDURAC) * nPercExec
			If (nPos > 0)
				aABC[nPos,4]+= nQuantAFA
				aABC[nPos,5]+= xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
			Else
				If ((AFA->(FieldPos("AFA_RECURS")) > 0 .And. Empty(AFA->AFA_RECURS))) .Or. AFA->(FieldPos("AFA_RECURS")) <= 0
					aAdd(aABC,{"PRD",AFA->AFA_PRODUT,AFA->AFA_TAREFA,nQuantAFA,xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1),aFrentes[nGrp][1]})
				Else                                                                                                                                            
					aAdd(aABC,{"REC",AFA->AFA_RECURS,AFA->AFA_TAREFA,nQuantAFA,xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1),aFrentes[nGrp][1]})
				Endif
			EndIf
					
			nCusto += xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
			PmsIncProc()
			dbSelectArea("AFA")
			dbSkip()
		EndDo
		// verifica as despesa do projeto
		dbSelectArea("AFB")
		dbSetOrder(1)
		If MsSeek(xFilial("AFB")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)
			While !Eof() .And. (xFilial("AFB")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA == AFB->AFB_FILIAL+AFB->AFB_PROJET+AFB->AFB_REVISA+AFB->AFB_TAREFA)
								
				If aReturn[8] == 1 //Por Orcamento
					nPos     := aScan(aABC,{|x| x[1] == "DSP" .And. x[2] == AFB->AFB_DESCRI .And.  x[6] == aFrentes[nGrp][1]})
	
				ElseIf aReturn[8] == 2 //Por Tarefa
					nPos     := aScan(aABC,{|x| x[1] == "DSP" .And. x[2] == AFB->AFB_DESCRI .And. x[3] == AFB->AFB_TAREFA .And. x[6] == aFrentes[nGrp][1]})
				EndIf
	
				nValorAFB:= PmsTrunca(cTrunca,PmsAFBValor(AF9->AF9_QUANT,AFB->AFB_VALOR),nDecCst,AF9->AF9_QUANT)*nPercExec
				If (nPos > 0)
					aABC[nPos,5]+= xMoeda(nValorAFB,AFB->AFB_MOEDA,1)
				Else
					aAdd(aABC,{"DSP",AFB->AFB_DESCRI,AFB->AFB_TAREFA,0,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),aFrentes[nGrp][1]})
				EndIf
					
				nCusto += xMoeda(nValorAFB,AFB->AFB_MOEDA,1)
				
				PmsIncProc()
				dbSelectArea("AFB")
				dbSkip()
			End
		Endif		    
		PmsIncProc()
		dbSelectArea("AF9")
	Next nTsk
/*	For nX:= 1 To Len(aAbc)
		If (nPosTsk	:= Ascan(aTsk,{|x| x[1] == aAbc[nX][3]})) > 0 
			aTsk[nPosTsk][2]	+=	aAbc[nX,5]
			AAdd(aTsk[nPosTsk][2],aAbc[nX])
		Else
			AAdd(aTsk,{aAbc[nX,3],aAbc[nX,5],{aAbc[nX]}})
		Endif	                                       
	Next	
*/
	aABC := aSort(aABC,,,{|x,y| x[5] > y[5]})
	
	nTotCus	:=	0
	aEval(aAbc,{|x| nTotCus+= x[5] })
	AAdd(aFrtAbc,{aFrentes[nGrp][1],nTotCus,aClone(aABC)})
	aAbc	:=	{}

Next nGrp         
aSort(aFrtABC,,,{|x,y| x[2] > y[2]})
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1³ Autor ³ Edson Maricate                ³ Data ³19.06.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz o ajuste das perguntas do SX1                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1()
/*
CCT040	01	Projeto de ?
CCT040	02	Projeto ate ?
CCT040	03	Data do projeto de ?
CCT040	04	Data do projeto ate ?
CCT040	05	Versao ?
CCT040	06	Imprime produto/recurso?
CCT040	07	Frente  de         ?
CCT040	08	Frente  Ate        ?
*/
PutSx1( "CCT040", "07","Frente  de         ?","Frente de         ?","Frente de         ?","mv_ch7","C",15,0,1,"G","","","","",;
	"mv_par07","","","","","","","","","","","","","","","","",,,)

PutSx1( "CCT040", "08","Frente  Ate        ?","Frente   Ate        ?","Frente Ate        ?","mv_ch8","C",15,0,1,"G","","","","",;
	"mv_par08","","","","","","","","","","","","","","","","",,,)

Return