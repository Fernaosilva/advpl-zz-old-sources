#INCLUDE "CCTR020.ch"
#DEFINE CHRCOMP	If(aReturn[4]==1,15,18)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCTR020   ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 27.09.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do cronograma financeiro dos produtos do projeto  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function CCTR020()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define Variaveis                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1   := "Este relatorio ira imprimir o cronograma financeiro previsto de produtos/recursos dos projeto(s) conforme os parametros solicitados."
Local cDesc2   := ""
Local cDesc3   := ""
Local cString  := "AFA"
Local lDic     := .F.
Local lComp    := .T.
Local lFiltro  := .T.
Local wnrel    := "CCTR020"
Private nomeprog 	:= "CCTR020"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso ultrapasse, utiliza o tamanho grande de Lay-Out                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private Titulo   := "Cronograma Financeiro de Produtos/Recursos"
Private Tamanho := "G"   // P/M/G
Private Limite  := 220 // 80/132/220
Private nli     := 100 // Contador de Linhas
Private aOrdem  := {}  // Ordem do Relatorio
Private cPerg   := "CCR020"  // Pergunta do Relatorio
Private aReturn := { STR0003, 1,STR0004, 1, 2, 1, "",1 } //"Zebrado"###"Administracao"
						//[1] Reservado para Formulario
						//[2] Reservado para N§ de Vias
						//[3] Destinatario
						//[4] Formato => 1-Comprimido 2-Normal
						//[5] Midia   => 1-Disco 2-Impressora
						//[6] Porta ou Arquivo 1-LPT1... 4-COM1...
						//[7] Expressao do Filtro
						//[8] Ordem a ser selecionada
						//[9]..[10]..[n] Campos a Processar (se houver)

Private lEnd    	:= .F.// Controle de cancelamento do relatorio
Private m_pag   	:= 1  // Contador de Paginas
Private nLastKey	:= 0  // Controla o cancelamento da SetPrint e SetDefault

ChkTemplate("CCT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica as Perguntas Seleciondas                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Projeto   de ?                                              ³
//³ MV_PAR02 : Ate?                                                        ³
//³ MV_PAR03 : Data projeto de                                    		   ³
//³ MV_PAR04 : Data projeto ate                                   		   ³
//³ MV_PAR05 : Versao ?		Branco = Todas, 1-2;3-3;5-5                     ³
//³ MV_PAR06 : Tipo Periodo ? 1-Diario 2-Semanal 3-Mensal 4-Anual          ³
//³ MV_PAR07 : Data previsao inicial                               		   ³
//³ MV_PAR08 : Data previsao final                                 		   ³
//³ MV_PAR09 : Produto de ?                                       		   ³
//³ MV_PAR10 : Produto ate ?                                      		   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

T_CCTSx1Revisa(cPerg,"05")

Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Envia para a SetPrint                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,aOrdem,lComp,Tamanho,lFiltro)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	dbClearFilter()
	Return
EndIf

SetDefault(aReturn,cString)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	dbClearFilter()
	Return
EndIf

RptStatus({|lEnd| CCR020Det(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

Set Device To Screen
Set Printer To
If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ CCR020Det   ³ Autor ³ Wagner Mobile Costa ³ Data ³27.09.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a impressao do detalhe da estrutura                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCR020Det(cPar1, nPar1, aPar1, lPar1)                    	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cPar1 = Nome do programa chamador                            ³±±
±±³          ³nPar1 = Linha para impressao                                 ³±±
±±³          ³aPar1 = Matriz com a linha atual com informacoes para busca  ³±±
±±³          ³ { { { CODIGO DA EDT/TAREFA, DESCRICAO, RECNO, TABELA } }    ³±±
±±³          ³nPar2 = Indice atual da matriz do projeto                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function CCR020Det(lEnd,wnRel,cString,nomeprog,Titulo)
Local Cabec1    := "	"
Local Cabec2    := ""
Local cRevisa   := ""
Local aCrono    := {}
Local aPeriodos := {}
Local aPerAux   := {}
Local nMaxCol   := 5
Local nPeriodo  := 0
Local nI        := 0
Local lProjeto  := .F.
Local lUsaAJT	:= .F.

Do Case
	Case mv_par11 == 1
		Cabec1    := STR0005	 //"Produto          Descricao                                      |  "

	Case mv_par11 == 2
		Cabec1    := STR0006	 //"Recurso          Descricao                                      |  "

	Case mv_par11 == 3
		Cabec1    := STR0014 //"Despesa          Descricao                                              |  "	
EndCase

/*
PRODUTO                       |           JULHO/2001         |           AGOSTO/2001        |          SETEMBRO/2001      |           OUTUBRO/2001       |         NOVEMBRO/2001       |          DEZEMBRO/2001       |
123456789012345678901234567890|123456789012345678901234567890|123456789012345678901234567890|12345678901234567890123456789|123456789012345678901234567890|12345678901234567890123456789|123456789012345678901234567890|

PRODUTO                       |            MAIO/2001         |           JUNHO/2001        |           JULHO/2001         |           AGOSTO/2001        |          SETEMBRO/2001      |           OUTUBRO/2001       |
123456789012345678901234567890|123456789012345678901234567890|12345678901234567890123456789|123456789012345678901234567890|123456789012345678901234567890|12345678901234567890123456789|123456789012345678901234567890|
					           
PRODUTO X					  |           20					                                                                                                                  						  |

*/


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alterna o titulo do relatorio de acordo com o tipo do periodo selecionado. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par11 == 1
	Titulo+= " - " + STR0007 //"Produtos"
ElseIf mv_par11 == 2
	Titulo+= " - " + STR0008 //"Recursos"
ElseIf mv_par11 == 3
	Titulo+= " - " + STR0009 //"Despesas"
EndIf                 

Do Case
	Case Mv_Par06 == 1 //Diario
		Titulo+= " - " + STR0010 //"Diario"

	Case Mv_Par06 == 2 //Semanal
		Titulo+= " - " + STR0011 //"Semanal"
			
	Case Mv_Par06 == 3 //Mensal
		Titulo+= " - " + STR0012 //"Mensal"

	Case Mv_Par06 == 4 //Anual
		Titulo+= " - " + STR0013 //"Anual"
EndCase



PmsNewProc()


dbSelectArea("AF8")
dbSetOrder(1)
MsSeek(xFilial("AF8") + Mv_Par01,.T.)

If (AF8->AF8_FILIAL == xFilial("AF8")) .And. (AF8->AF8_PROJET >= Mv_Par01)
	While AF8->( !Eof() ) .And. ( AF8->AF8_FILIAL == xFilial("AF8") )

		If (AF8->AF8_PROJET < Mv_Par01) .OR. (AF8->AF8_PROJET > Mv_Par02)
			AF8->( DbSkip() )
			Loop
		EndIf

		If (AF8->AF8_DATA < Mv_Par03) .OR. (AF8->AF8_DATA > Mv_Par04)
			AF8->( DbSkip() )
			Loop
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrega os periodos de impressao.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CCR020Periodo(@aPeriodos)
		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Versao do Projeto.  			  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cRevisa  := If(Empty(Mv_Par05),AF8->AF8_REVISA,Mv_Par05)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³verifica se o projeto usa composicoes unicas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lUsaAJT := AF8ComAJT( AF8->AF8_PROJET )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o cronograma dos produtos do projeto.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CCR020Ini(@aCrono,cRevisa,aPeriodos,lUsaAJT)
	
		If (Len(aCrono) > 0) .And. (Len(aPeriodos) > 0)
			lProjeto:= .T.

			Do Case
				Case mv_par11 == 1
					Cabec1    := STR0005	 //"Produto          Descricao                                      |  "
	
				Case mv_par11 == 2
					Cabec1    := STR0006	 //"Recurso          Descricao                                      |  "
		
				Case mv_par11 == 3
					Cabec1    := STR0014	 //"Despesa          Descricao                                      |  "
			EndCase
			
			aPerAux := {}			
			
			For nI:= 1 To Len(aPeriodos)
				If (nPeriodo == nMaxCol) .Or. (nI == Len(aPeriodos))
					Cabec1+= aPeriodos[nI,2] + "  |  "
					aAdd(aPerAux,aPeriodos[nI,1])

					nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
					nLi++

					//If lProjeto
						@nLi,00 PSAY STR0015 + AF8->AF8_PROJET + " / " + cRevisa + " - " + AF8->AF8_DESCRI //"Projeto / Versao: "
						nLi++
			
						@nLi,00 PSAY __PrtThinLine()
						nLi++
						
						//lProjeto:= .F.
					//EndIf
					
					CCR020ImpDados(aCrono,aPerAux,Titulo,Cabec1,Cabec2,nomeprog,Tamanho,cRevisa)
					
					nPeriodo:= 0

					Do Case
						Case mv_par11 == 1
							Cabec1    := STR0005	 //"Produto          Descricao                                      |  "
		
						Case mv_par11 == 2
							Cabec1    := STR0006	 //"Recurso          Descricao                                      |  "
		
						Case mv_par11 == 3
							Cabec1    := STR0014	 //"Despesa          Descricao                                      |  "
					EndCase
		
					aPerAux := {}			
				Else
					Cabec1+= aPeriodos[nI,2] + "  |  "
					aAdd(aPerAux,aPeriodos[nI,1])
				EndIf
				nPeriodo++
    		Next nI

			Roda(0,"",Tamanho)	
		EndIf
		
		PmsIncProc()
		dbSelectArea("AF8")
		dbSkip()
	End

EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ CCR020Ini   ³ Autor ³Fabio Rogerio Pereira³ Data ³27.09.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Seleciona os periodos e envia para funcao de detalhe        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCR020Ini(aPar1)                    	   					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aPar1 = Matriz para receber o cronograma					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function CCR020Ini(aCrono,cRevisa,aPeriodos,lUsaAJT)
Local nPos     := 0
Local nItem    := 0
Local nQuantAFA:= 0
Local nValorAFB:= 0
Local dData    := 0
Local lContinua:= .T.
Local nU			:=	0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limpa o array com os produtos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCrono:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica os custos da tarefa.		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaAJT
	dbSelectArea( "AF9" )
	AF9->( DbSetOrder( 1 ) )
	If AF9->( DbSeek( xFilial( "AF9" ) + AF8->AF8_PROJET + cRevisa ) )
		While AF9->( !Eof() ) .And. xFilial( "AF9" ) + AF8->AF8_PROJET + cRevisa == AF9->AF9_FILIAL + AF9->AF9_PROJET + AF9->AF9_REVISA

			If MV_PAR11 == 3
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica as despesas.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea( "AJV" )
				AJV->( DbSetOrder( 2 ) )
				If AJV->( DbSeek( xFilial( "AJV" ) + AF9->AF9_PROJET + AF9->AF9_REVISA + AF9->AF9_COMPUN ) )
					While AJV->( !Eof() ) .And. ( xFilial( "AJV" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_COMPUN ) == AJV->( AJV_FILIAL + AJV_PROJET + AJV_REVISA + AJV_COMPUN ) )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³De acordo com o tipo de periodo analisa a data da necessidade da despesa.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For nu := 1 to Len(aPeriodos)
							dData := aPeriodos[nu][1]
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³De acordo com o tipo de periodo analisa a data da necessidade do produto.³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							Do Case
								Case Mv_Par06 == 1//Diario
									dDataI := dData
									dDataF := dData
									
								Case Mv_Par06 == 2 //Semanal
									dDataI := dData
									dDataF := dData+6
								Case Mv_Par06 == 3 //Mensal
									dDataI := dData
									dDataF := LastDay(dData)
						
								Case Mv_Par06 == 4 //Anual
									dDataI := dData
									dDataF := Ctod("31/12/" + Str(Year(AF9->AF9_START),4))
							EndCase

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Verifica o valor da despesa.³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If ExistTemplate("CCTAFBVLR") .And. (GetMV("MV_PMSCCT") == "2")
								nValorAFB := ExecTemplate("CCTAFBVLR",.F.,.F.,{AF9->AF9_QUANT,AJV->AJV_VALOR,.F.})
							Else
								nValorAFB := IIf( GetMV("MV_PMSCUST") == "1", AJV->AJV_VALOR, AF9->AF9_QUANT * AJV->AJV_VALOR )
							EndIf
		
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Pesquisa se ja existe o produto no array.³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nPos:= aScan(aCrono,{|x| x[1] == AJV->AJV_TIPOD + AJV->AJV_DESCRI})
							If (nPos > 0)
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Verifica se ja existe o produto na data no array.³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								nItem    := aScan(aCrono[nPos,2],{|x| x[1] == dData})
								If (nItem > 0)
									aCrono[nPos,2,nItem,2]+= nValorAFB
								Else
									aAdd(aCrono[nPos,2],{dData,nValorAFB})
								EndIf
							Else
								aAdd(aCrono,{AJV->AJV_TIPOD+AJV->AJV_DESCRI,{{dData,nValorAFB}}})
							EndIf
						Next

						AJV->( DbSkip() )
						IncProc()
					End
				EndIf
			Else
				DbSelectArea( "AEL" )
				AEL->( DbSetOrder( 1 ) )
				If AEL->( DbSeek( xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
					While AEL->( !Eof() ) .AND. xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) == AEL->( AEL_FILIAL + AEL_PROJET + AEL_REVISA + AEL_TAREFA )
	
						DbSelectArea( "AJY" )
						AJY->( DbSetOrder( 1 ) )
						If AJY->( DbSeek( xFilial( "AJY" ) + AEL->( AEL_PROJET + AEL_REVISA + AEL_INSUMO ) ) )
							If AJY->AJY_PRODUT >= MV_PAR09 .And. AJY->AJY_PRODUT <= MV_PAR10
								For nu := 1 to Len(aPeriodos)
									dData := aPeriodos[nu][1]
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³De acordo com o tipo de periodo analisa a data da necessidade do produto.³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									Do Case
										Case Mv_Par06 == 1//Diario
											dDataI := dData
											dDataF := dData
											
										Case Mv_Par06 == 2 //Semanal
											dDataI := dData
											dDataF := dData+6
				
										Case Mv_Par06 == 3 //Mensal
											dDataI := dData
											dDataF := LastDay(dData)
								
										Case Mv_Par06 == 4 //Anual
											dDataI := Ctod("01/01/" + dData)
											dDataF := Ctod("31/12/" + Str(Year(AF9->AF9_START),4))
									EndCase
								
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Calcula a quantidade de produtos.³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									nQuantAFA := PmsPrvAEL( AJY->( RecNo() ), dDataI, dDataF, AF9->( RecNo() ), AEL->( RecNo() ) )

									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Pesquisa se ja existe o produto no array.³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									nPos:= aScan(aCrono,{|x| x[1] == AJY->AJY_PRODUT })
									If (nPos > 0)
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Verifica se ja existe o produto na data no array.³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										nItem    := aScan(aCrono[nPos,2],{|x| x[1] == dData})
										If (nItem > 0)
											aCrono[nPos,2,nItem,2]+= nQuantAFA * AJY->AJY_CUSTD
										Else
											aAdd(aCrono[nPos,2],{dData,nQuantAFA * AJY->AJY_CUSTD})
										EndIf
									Else
										aAdd(aCrono,{AJY->AJY_PRODUT,{{dData,nQuantAFA * AJY->AJY_CUSTD}}})
									EndIf
								Next
					        EndIf
                        EndIf

						AEL->( DbSkip() )
      				End
				EndIf
			EndIf
			
			AF9->( DbSkip() )
			IncProc()
		End
    EndIf
Else
	Do Case
	    //PRODUTO ou RECURSO	
		Case mv_par11 == 1 .Or. mv_par11 == 2
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Armazena as quantidades dos produtos em suas datas respectivas.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("AFA")
			dbSetOrder(2)
			If MsSeek(xFilial("AFA") + AF8->AF8_PROJET + cRevisa)
				While !Eof() .And. (xFilial("AFA") + AF8->AF8_PROJET + cRevisa == AFA->AFA_FILIAL + AFA->AFA_PROJET + AFA->AFA_REVISA)
			
					PmsIncProc()
					If !Empty(aReturn[7]) .And. !&( aReturn[7] )
						dbSelectArea("AFA")
						dbSkip()
						Loop
					EndIf
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Valida a data da necessidade do produto.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If AFA->AFA_PRODUT >= mv_par09 .And. AFA->AFA_PRODUT <= mv_par10
						lContinua := .T.
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Valida se e produto/recurso.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If mv_par11 == 1 //PRODUTO 
							If Empty(AFA->AFA_PRODUT)
								lContinua := .F.
							EndIf
							
						ElseIf mv_par11 == 2 //RECURSO
							If Empty(AFA->AFA_RECURS)
								lContinua := .F.
							EndIf
						EndIf
						If lContinua
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Posiciona na tarefa do produto.³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							AF9->(dbSetOrder(1))
							AF9->(MsSeek(xFilial("AF9") + AFA->AFA_PROJET + AFA->AFA_REVISA + AFA->AFA_TAREFA))
							For nu := 1 to Len(aPeriodos)
								dData := aPeriodos[nu][1]
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³De acordo com o tipo de periodo analisa a data da necessidade do produto.³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								Do Case
									Case Mv_Par06 == 1//Diario
										dDataI := dData
										dDataF := dData
										
									Case Mv_Par06 == 2 //Semanal
										dDataI := dData
										dDataF := dData+6
									Case Mv_Par06 == 3 //Mensal
										dDataI := dData
										dDataF := LastDay(dData)
							
									Case Mv_Par06 == 4 //Anual
										dDataI := dData
										dDataF := Ctod("31/12/" + Str(Year(AF9->AF9_START),4))
								EndCase
								
			
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Calcula a quantidade de produtos.³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								nQuantAFA:= PmsPrvAFA(AFA->(RecNo()),dDataI,dDataF,AF9->(RecNo()))
						      
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Pesquisa se ja existe o produto no array.³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								nPos:= aScan(aCrono,{|x| x[1] == If( mv_par11 == 1, AFA->AFA_PRODUT, AFA->AFA_RECURS) })
								If (nPos > 0)
						
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Verifica se ja existe o produto na data no array.³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									nItem    := aScan(aCrono[nPos,2],{|x| x[1] == dData})
									If (nItem > 0)
										aCrono[nPos,2,nItem,2]+= nQuantAFA * AFA->AFA_CUSTD
									Else
										aAdd(aCrono[nPos,2],{dData,nQuantAFA * AFA->AFA_CUSTD})
									EndIf
								Else
										aAdd(aCrono,{If(mv_par11 == 1, AFA->AFA_PRODUT, AFA->AFA_RECURS),{{dData,nQuantAFA * AFA->AFA_CUSTD}}})
								EndIf
							Next
						EndIf
					Endif
					dbSelectArea("AFA")
					dbSkip()
				EndDo
			EndIf
			
		//DESPESA
		Case mv_par11 == 3
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Armazena os valores dos produtos em suas datas respectivas.    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("AFB")
			dbSetOrder(1)
			If MsSeek(xFilial("AFB") + AF8->AF8_PROJET + cRevisa)
				While !Eof() .And. (xFilial("AFB") + AF8->AF8_PROJET + cRevisa == AFB->AFB_FILIAL + AFB->AFB_PROJET + AFB->AFB_REVISA)
					PmsIncProc()
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Posiciona na tarefa da despesa.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					AF9->(dbSetOrder(1))
					AF9->(MsSeek(xFilial("AF9") + AFB->AFB_PROJET + AFB->AFB_REVISA + AFB->AFB_TAREFA))
					
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³De acordo com o tipo de periodo analisa a data da necessidade da despesa.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nu := 1 to Len(aPeriodos)
						dData := aPeriodos[nu][1]
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³De acordo com o tipo de periodo analisa a data da necessidade do produto.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						Do Case
							Case Mv_Par06 == 1//Diario
								dDataI := dData
								dDataF := dData
								
							Case Mv_Par06 == 2 //Semanal
								dDataI := dData
								dDataF := dData+6
							Case Mv_Par06 == 3 //Mensal
								dDataI := dData
								dDataF := LastDay(dData)
					
							Case Mv_Par06 == 4 //Anual
								dDataI := dData
								dDataF := Ctod("31/12/" + Str(Year(AF9->AF9_START),4))
						EndCase
			
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Calcula a quantidade de produtos.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nValorAFB:= PmsPrvAFB(AFB->(RecNo()),dDataI,dDataF,AF9->(RecNo()))[1]
				
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Pesquisa se ja existe o produto no array.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nPos:= aScan(aCrono,{|x| x[1] == AFB->AFB_TIPOD + AFB->AFB_DESCRI})
						If (nPos > 0)
				
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Verifica se ja existe o produto na data no array.³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nItem    := aScan(aCrono[nPos,2],{|x| x[1] == dData})
							If (nItem > 0)
								aCrono[nPos,2,nItem,2]+= nValorAFB
							Else
								aAdd(aCrono[nPos,2],{dData,nValorAFB})
							EndIf
						Else
							aAdd(aCrono,{AFB->AFB_TIPOD+AFB->AFB_DESCRI,{{dData,nValorAFB}}})
						EndIf
			      Next
					dbSelectArea("AFB")
					dbSkip()
				End
			EndIf
	EndCase
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ CCR020ImpDad³ Autor ³Fabio Rogerio Pereira³ Data ³27.09.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime os dados do periodo								   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCR020ImpDados(aPar1,aPar2,nPar1)    	   					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CCR020ImpDados(aCrono,aPerAux,Titulo,Cabec1,Cabec2,nomeprog,Tamanho,cRevisa)
Local nI     := 0
Local nItem  := 0
Local nLeft  := 0
Local cPict  := ""
Local lPrint := .F.

For nI:= 1 To Len(aCrono)
	nLeft  := 73     
	lPrint := .F.
	For nItem:= 1 To Len(aPerAux)
		nPos:= aScan(aCrono[nI,2],{|x| x[1] == aPerAux[nItem]})
		If (nPos > 0)
			If (aCrono[nI,2,nPos,2] > 0)
				If !lPrint
					Do Case
				    	//PRODUTO ou RECURSO	
						Case mv_par11 == 1 .Or. mv_par11 == 2
		    		      cPict:= PesqPict("AFA","AFA_CUSTD")//@E 999,999,999.99
							@nLi,00 PSAY aCrono[nI,1]          //@E 999,999,999.99
							If mv_par11 == 1
								@nLi,17 PSAY PadR(Posicione("SB1",1,xFilial("SB1")+aCrono[nI,1],"B1_DESC"), 30)
		               	@nLi,65 PSAY SB1->B1_UM 
		      			Else
		      				@nLi,17 PSAY Posicione("AE8",1,xFilial("AE8")+aCrono[nI,1],"AE8_DESCRI")
		      			EndIf
				    	//DESPESA
						Case mv_par11 == 3
				         cPict:= PesqPict("AFB","AFB_VALOR")
							@nLi,00 PSAY SubStr(aCrono[nI,1],1,TamSX3("AFB_TIPOD")[1])
							@nLi,17 PSAY SubStr(aCrono[nI,1],TamSX3("AFB_TIPOD")[1]+1,Len(aCrono[nI,1]))
				  	EndCase
					lPrint:= .T.
				EndIf		

				@nLi,nLeft PSAY aCrono[nI,2,nPos,2] PICTURE cPict
			EndIf
		EndIf

		nLeft += 25
	Next nItem

	If lPrint
		nLi++
	EndIf
	
	If nLi == 57
		nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
		nLi++

		@nLi,00 PSAY STR0015 + AF8->AF8_PROJET + " / " + cRevisa + " - " + AF8->AF8_DESCRI //"Projeto / Versao: "
		nLi++

		@nLi,00 PSAY __PrtThinLine()
		nLi++
		
	EndIf
	
Next nI

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CCR020Periodo³ Autor ³Fabio Rogerio Pereira³ Data ³27.09.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Seleciona os periodos e envia para funcao de detalhe        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCR020Periodo(aPar1,nPar1)           	   					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aPar1 = Matriz para receber o cronograma					   ³±±
±±³          ³nPar1 = Numero maximo de colunas							   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CCR020Periodo(aPeriodos)
Local nX	   := 0
Local nPasso   := 0
Local nDias    := 0
Local dIni		:= If(Empty(mv_par07),AF8->AF8_START,mv_par07)
Local dFim		:= If(Empty(mv_par08),AF8->AF8_FINISH,mv_par08)

aPeriodos := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica o tipo de periodo.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case Mv_Par06 == 1 //Diario
		nPasso := 1

	Case Mv_Par06 == 2 //Semanal
		nPasso:= 7
			
	Case Mv_Par06 == 3 //Mensal
		nPasso:= 31

	Case Mv_Par06 == 4 //Anual
		nPasso:= 365
EndCase


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Armazena num array os periodos selecionados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX:= dIni To dFim Step nPasso
	Do Case
		Case Mv_Par06 == 1//Diario
			aAdd(aPeriodos,{nX,CCR020Tit(Dtoc(nX))})
				
		Case Mv_Par06 == 2 //Semanal
			If (Dow(nX) == 1)
				aAdd(aPeriodos,{nX,CCR020Tit(Dtoc(nX))})
			Else
				nDias:= Dow(nX) - 1
				nX   -= nDias
				aAdd(aPeriodos,{nX,CCR020Tit(Dtoc(nX))})
			EndIf	
				                             
		Case Mv_Par06 == 3 //Mensal
			aAdd(aPeriodos,{Ctod("01/" + StrZero(Month(nX),2) + "/" + Str(Year(nX),4)),CCR020Tit(MesExtenso(Month(nX)) + "/" + Str(Year(nX),4))})
	
		Case Mv_Par06 == 4 //Anual
			aAdd(aPeriodos,{Str(Year(nX),4),CCR020Tit(Str(Year(nX),4))})
	EndCase
Next nX

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CCR020Tit    ³ Autor ³Fabio Rogerio Pereira³ Data ³27.09.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta o titulo da data para ficar centralizado             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCR020Tit(cPar1)           	   					   		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cPar1 = Texto para alinhar								   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function CCR020Tit(cTexto)
Local cRet  := ""
Local nSpace:= (20 - Len(Alltrim(cTexto))) / 2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o titulo de cada periodo com 20 posicoes.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRet:= Pad(Space(nSpace) + AllTrim(cTexto) + Space(nSpace),20)
Return(cRet)