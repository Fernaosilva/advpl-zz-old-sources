#Include "ctbr570.ch"
#Include "protheus.ch"

//--------------------------------------------------------------------------------------------------
//Criar no CTB.PRW a criacao da consulta padrao (SXB) chamada SX5SL
//--------------------------------------------------------------------------------------------------
//SX5SL - 1 - 01 - RE - SELECAO SALDOS CTB - SELECAO SALDOS CTB - SELECAO SALDOS CTB - SX5
//SX5SL - 2 - 01 - 01 -                    -                    -                    - CTR560SX5(1)
//SX5SL - 5 - 01 -    -                    -                    -                    - cRetSX5SL
//--------------------------------------------------------------------------------------------------

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ Ctbr570	³ Autor ³ Felipe Aurelio de Melo ³ Data ³ 25.09.08 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ DEMONSTRACAO DO VALOR ADICIONADO                            ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Nenhum                                                      ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ Nenhum                                                      ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbR570()

Local lRet        := .T.
Private cRetSX5SL := ""
Private cPerg     := "CTR570"
Private NomeProg  := "CTBR570"
Private wnRel     := "CTBR570"
Private dFinal    := StoD("")
Private dFinalA   := StoD("")
Private aSetOfBook:= {}
Private aCtbMoeda := {} 
Private aSelFil	:= {}
Private cTitulo   := STR0001 //"DEMONSTRACAO DO VALOR ADICIONADO"

//Funcao para criacao das perguntas
Ctr570Sx1()

//chama a tela de perguntas
If lRet .And. !Pergunte(cPerg,.T.)
	lRet := .F.
Else
	aSetOfBook:= CTBSetOf(mv_par02)
	aCtbMoeda := CtbMoeda(mv_par03, aSetOfBook[9])
EndIf

//faz a validacao do livro
If lRet .And. !VdSetOfBook(mv_par02,.T.)
	lRet := .F.
EndIf

// Faz a validacao das filiais
If lRet .And. mv_par22 == 1 .And. Len( aSelFil ) <= 0 
	aSelFil := AdmGetFil()
	If Len( aSelFil ) <= 0
		lRet := .F.
	EndIf 
EndIf 

// verifica existencia da consulta padrao SX5SL
If SXB->(!DbSeek("SX5SL"))
	Help(" ",1,"HELP","",STR0002,3,1)
	lRet := .F.
EndIf

If lRet .And. Empty(aCtbMoeda[1])                       
	Help(" ",1,"NOMOEDA")
	lRet := .F.
Endif

//Se passou pelas perguntas e validacoes chama funcao de impressao do relatorio
If lRet
	CTBR570R3()
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR570R3 ³ Autor³ Felipe Aurelio de Melo³ Data ³ 25.09.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ DEMONSTRACAO DO VALOR ADICIONADO - R3                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR570R3                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function CTBR570R3()

Local cDescMoeda  := AllTrim(aCtbMoeda[3])
Local lMovPeriodo := mv_par06 == 1
local aArea       := GetArea()
Local cDesc       := ""
Private m_pag     := mv_par07 // numeração da pagina

cDesc += OemToAnsi( STR0003 )  			//"Este programa irá imprimir a Demonstração do fluxo de caixa, "
cDesc += OemToAnsi( STR0004 )           //"de acordo com os parâmetros informados pelo usuário."
cTitulo := If(!Empty(aSetOfBook[10]),aSetOfBook[10],cTitulo)                        //"Titulo definido SetOfBook"

If (mv_par21 == 1)
	cTitulo := CTBNomeVis( aSetOfBook[5] )
EndIf

If mv_par09 == 1
	// SE DEVE CONSIDERAR TODO O CALENDARIO
	CTG->(DbSeek(xFilial("CTG")+mv_par01))
	dbSelectArea("CTG")
	dbSetOrder(1)
	MsSeek(xFilial("CTG")+mv_par01,.T.)
	
	If Empty(mv_par08)
		While CTG->CTG_FILIAL = xFilial("CTG") .And. CTG->CTG_CALEND = mv_par01
			dFinal	:= CTG->CTG_DTFIM
			CTG->(DbSkip())
		EndDo
	Else
		dFinal	:= mv_par08
	EndIf
	dFinalA   	:= Ctod(Left(Dtoc(dFinal), 6) + Str(Year(dFinal) - 1, 4))
	mv_par01    := dFinal
Else
	// SE DEVE CONSIDERAR O PERIODO CONTABIL
	If Empty(mv_par08)
		MsgInfo( STR0005, STR0006 )//"É necessário informar a data de referência !"#"Parametro Considera igual a Periodo."
		Return .F.
	Endif
	dFinal := mv_par08
	
	CTG->(dbSetOrder(1))
	CTG->(DbSeek(xFilial("CTG")+mv_par01))
	While CTG->CTG_FILIAL == xFilial("CTG") .And. CTG->CTG_CALEND == mv_par01
		If dFinal >= CTG->CTG_DTINI .and. dFinal <= CTG->CTG_DTFIM
			dFinalA		:= CTG->CTG_DTINI
			If lMovPeriodo
				dFinalA		:= dFinalA - 1
			EndIf
			Exit
		Endif
		CTG->(DbSkip())
	EndDo
	
	If Empty(dFinalA)
		MsgInfo( STR0007, STR0008 )//"Data fora do calendário !"#"Data de referência."
		Return .F.
	Endif
EndIf

MsgRun(	STR0009,"",{|| CursorWait(), Ctr500Cfg(@cTitulo, "Ctr570Det", STR0001, .F.) ,CursorArrow()}) //"Gerando relatorio, aguarde..."##"DEMONSTRACAO DO VALOR ADICONADO"

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Ctr570Det ³ Autor ³ Felipe Aurelio de Melo³ Data ³ 25.09.08 ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Detalhe do Relatorio                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctr570Det(ExpO1,ExpN1)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±³          ³ ExpN1 = Contador de paginas                                ³±±
±±³          ³ ParC1 = Titulo do relatorio                                ³±±
±±³          ³ ParC2 = Titulo da caixa do processo                        ³±±
±±³          ³ ParL1 = Indica se imprime em Paisagem (.T.) ou Retrato .F. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACTB                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctr570Det(oPrint,i,cTitulo,cProcesso,lLandScape)

Local cArqTmp
Local nTraco      := 0
Local nColuna		:= 0
Local cCodVis     := Posicione("CTN",1, xFilial("CTN")+MV_PAR02,"CTN_PLAGER")
Local cDescCont   := ""
Local nBegin		:= 0
Local nLinha		:= 0
Local nPosCol		:= 0
Local lFirstPage	:= .T.
Local lin 			:= 3001
Local nTamLin		:= 2349
Local lMovPeriodo := mv_par06 == 1
Local cTpValor		:= GetMV("MV_TPVALOR")
Local cDescMoeda  := AllTrim(aCtbMoeda[3])
Local lImpTrmAux	:= Iif(mv_par10 == 1,.T.,.F.)
Local nDecimais 	:= DecimalCTB(aSetOfBook,mv_par03)
Local cMoedaDesc  := IIf( Empty(mv_par13),mv_par03,mv_par13)
Local cPicture 	:= IIf(!Empty(aSetOfBook[4]) .And. Len(Trans(0, aSetOfBook[4])) > 17,"",aSetOfBook[4])
Local aPosCol		:= { 1740, 2045 }
Local lVlrZerado  := IIf(mv_par12==1,.T.,.F.)
Local cSaldos     := fTrataSlds()
Local nSalVlAdic	:= 0										// Saldo do valor adicionado
Local cCtaSup		:= ""
Local nX					:= 0
Local cFiliais			:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se deve imprimir as colunas com os percentuais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MV_PAR17 == 1
	aPosCol		:= { 1040, 1390, 1740, 2045 }
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
			CTGerPlan(	/*01*/oMeter,;
							/*02*/oText,;
							/*03*/oDlg,;
							/*04*/@lEnd,;
							/*05*/@cArqTmp,;
							/*06*/dFinalA+1,;
							/*07*/dFinal,;
							/*08*/"",;
							/*09*/"",;
							/*10*/"",;
							/*11*/Repl("Z", TamSx3("CT1_CONTA")[1]),;
							/*12*/"",;
							/*13*/Repl("Z", TamSx3("CTT_CUSTO")[1]),;
							/*14*/"",;
							/*15*/Repl("Z", TamSx3("CTD_ITEM")[1]),;
							/*16*/"",;
							/*17*/Repl("Z", TamSx3("CTH_CLVL")[1]),;
							/*18*/mv_par03,;
							/*19*/cSaldos,;
							/*20*/aSetOfBook,;
							/*21*/,;
							/*22*/"",;
							/*23*/Repl("Z", 20),;
							/*24*/,;
							/*25*/,;
							/*26*/,;
							/*27*/,;
							/*28*/,;
							/*29*/mv_par04=1,;
							/*30*/mv_par05,;
							/*31*/,;
							/*32*/lVlrZerado,;
							/*33*/,;
							/*34*/,;
							/*35*/,;
							/*36*/,;
							/*37*/,;
							/*38*/,;
							/*39*/,;
							/*40*/,;
							/*41*/,;
							/*42*/,;
							/*43*/,;
							/*44*/,;
							/*45*/,;
							/*46*/,;
							/*47*/,;
							/*48*/,;
							/*49*/,;
							/*50*/,;
							/*51*/,;
							/*52*/,;
							/*53*/,;
							/*54*/,;
							/*55*/,;
							/*56*/,;
							/*57*/cMoedaDesc,;
							/*58*/lMovPeriodo,;
							/*59*/aSelFil,;
							/*60*/,;
							/*61*/.T.,;
							/*62*/mv_par14=1);
			},STR0010,cProcesso) //"Criando Arquivo Temporario..."

dbSelectArea("cArqTmp")
dbGoTop()

//Limitado a exibição do titulo em 85 caracteres para que não estoure na exibição das filiais
If Len(aSelFil) > 0            
	For nX := 1 to Len(aSelFil)
		If Len(cTitulo + STR0013 + cFiliais) <= 85
			cFiliais += aSelFil[nX] + ","	
		endIf
	Next nX
	cFiliais := Left(cFiliais,Len(cFiliais)-1)
	cTitulo += STR0013 + cFiliais	+ "..."
EndIf

While cArqTmp->(!Eof())
	If lin > 3000
		If !lFirstPage
			oPrint:Line( ntraco,150,ntraco,nTamLin )//Horizontal
		EndIf
		i++
		oPrint:EndPage()//Finaliza a pagina
		CtbCbcDem(oPrint,cTitulo,lLandScape)//Funcao que monta o cabecalho padrao
		Ctr570Esp(oPrint,cDescMoeda,aPosCol,nTamLin)
		lin := 304
		lFirstPage := .F.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³indica se a entidade gerencial sera impressa/visualizada em ³
	//³um relatorio ou consulta apos o processamento da visao      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cArqTmp->VISENT == "2"
		cArqTmp->( DbSkip() )
		Loop
	EndIf
	
	If AllTrim(cArqTmp->DESCCTA) == "-"
		// Linha horizontal
		oPrint:Line(lin,150,lin,nTamLin)
	Else
		//Linha vertical
		oPrint:Line( lin,150,lin+50,150)
		
		//Negrito caso Sub-Total/Total/Separador (caso tenha descricao) e Igual (Totalizador)
		nColuna := 180+(15*cArqTmp->COLUNA)
		cDescCont := Posicione("CTS",2,xFilial("CTS")+cCodVis+cArqTmp->(CONTA),"CTS_DETHCG")
		cDescCont := AllTrim(cArqTmp->DESCCTA)+Rtrim(cDescCont)
		nLinha:= MLCount(cDescCont,74)

		oPrint:Say(lin+15,nColuna,MemoLine(cDescCont,74,1), If(cArqTmp->IDENTIFI $ "3469", oCouNew08N, oFont08))
		//oPrint:Say(lin+15,nColuna,cArqTmp->DESCCTA, If(cArqTmp->IDENTIFI $ "3469", oCouNew08N, oFont08))

		For nPosCol := 1 To Len(aPosCol)
			oPrint:Line(lin,aPosCol[nPosCol],lin+50,aPosCol[nPosCol])	 
			
			If MV_PAR17 == 1
				Do Case
					Case nPosCol = 1
						nSaldo := IIF(mv_par06 == 1, cArqTmp->SALDOATU - cArqTmp->SALDOANT, cArqTmp->SALDOATU ) 
	
					Case nPosCol = 2 // percentual
						nSaldo :=  IIF(mv_par06 == 1, cArqTmp->SALDOATU - cArqTmp->SALDOANT, cArqTmp->SALDOATU ) * 100 / nSalVlAdic
					Case nPosCol = 3
						nSaldo := cArqTmp->SALDOANT
	
					Case nPosCol = 4 // percentual
						nSaldo :=  cArqTmp->SALDOANT * 100 / nSalVlAdic
				EndCase

				If ( nPosCol == 1 .OR. nPosCol == 3 ) .AND. cArqTmp->CONTA == MV_PAR18 .AND. nSalVlAdic == 0
					nSalVlAdic 	:= nSaldo
					cCtaSup		:= cArqTmp->CONTA
				EndIf

				If ( nPosCol == 2 .OR. nPosCol == 4 ) 
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³TITULO:                                                ³
					//³indica que todas as entidades com ordem de impressao   ³
					//³superior a entidade especificada no parametro estao    ³
					//³contidas no segmento "Distribuicao do valor adicionado"³
					//³                                                       ³
					//³TOTAL:                                                 ³
					//³indica que todas as entidades que tem como     		  ³
					//³superior a entidade especificada no parametro estao    ³
					//³contidas no segmento "Distribuicao do valor adicionado"³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If MV_PAR20 == 1						// Titulo
						If cArqTmp->CONTA < MV_PAR19
							nSaldo := 0
						EndIf
					ElseIf MV_PAR20 == 2					// Total
						If cCtaSup <> MV_PAR18
							nSaldo := 0
						EndIf
					EndIf

					// Imprime o percentual
					ValorCTB(nSaldo,lin+15,aPosCol[nPosCol],15,nDecimais,.F.,cPicture,cArqTmp->NORMAL,cArqTmp->CONTA,.T.,oPrint,cTpValor,IIf(cArqTmp->IDENTIFI $ "4","1",cArqTmp->IDENTIFI))
				Else
		    		If cArqTmp->IDENTIFI < "5"
						ValorCTB(nSaldo,lin+15,aPosCol[nPosCol],15,nDecimais,.T.,cPicture,cArqTmp->NORMAL,cArqTmp->CONTA,.T.,oPrint,cTpValor,IIf(cArqTmp->IDENTIFI $ "4","1",cArqTmp->IDENTIFI))
					EndIf
				EndIf
			Else
				Do Case
					Case nPosCol = 1
						nSaldo := IIF(mv_par06 == 1, cArqTmp->SALDOATU - cArqTmp->SALDOANT, cArqTmp->SALDOATU )
					Case nPosCol = 2
						nSaldo := cArqTmp->SALDOANT
				EndCase

	    		If cArqTmp->IDENTIFI < "5"
					ValorCTB(nSaldo,lin+15,aPosCol[nPosCol],15,nDecimais,.T.,cPicture,cArqTmp->NORMAL,cArqTmp->CONTA,.T.,oPrint,cTpValor,IIf(cArqTmp->IDENTIFI $ "4","1",cArqTmp->IDENTIFI))
				EndIf
			EndIf
		Next
		
		//Separador vertical
		oPrint:Line(lin,nTamLin,lin+50,nTamLin)
		
		//Impressão da continuacao da descricao caso exista
		For nBegin := 2 To nLinha
			lin +=47
			oPrint:Line( lin,150,lin+50,150)	 
			oPrint:Say(lin+15,nColuna,MemoLine(cDescCont,74,nBegin), If(cArqTmp->IDENTIFI $ "3469", oCouNew08N, oFont08))
			For nPosCol := 1 To Len(aPosCol)
				oPrint:Line(lin,aPosCol[nPosCol],lin+50,aPosCol[nPosCol])	 
			Next nPosCol
			oPrint:Line(lin,nTamLin,lin+50,nTamLin) ////Separador vertical
		Next nBegin
		
		lin +=47
	Endif
	
	nTraco := lin + 1
	cArqTmp->(DbSkip())
EndDo
//Linha horizontal
oPrint:Line(lin,150,lin,nTamLin)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³apresenta a linha totalizadora³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MV_PAR17 == 1 .AND. MV_PAR20 == 1
	oPrint:Line( lin,150,lin+50,150)	 
	oPrint:Say( lin+15, nColuna, STR0012, oCouNew08N )
	For nPosCol := 1 To Len(aPosCol)
		oPrint:Line(lin,aPosCol[nPosCol],lin+50,aPosCol[nPosCol])	 
	Next nPosCol
	oPrint:Line(lin,nTamLin,lin+50,nTamLin) ////Separador vertical

	lin += 48

	//Linha horizontal
	oPrint:Line(lin,150,lin,nTamLin)
EndIf

lin += 10             

If lImpTrmAux
	If lin > 3000
		If !lFirstPage
			oPrint:Line( ntraco,150,ntraco,nTamLin )   	// horizontal
		EndIf
		i++
		oPrint:EndPage() 	 								// Finaliza a pagina
		CtbCbcDem(oPrint,titulo,lLandScape)					// Funcao que monta o cabecalho padrao
		Ctr570Esp(oPrint, cDescMoeda,aPosCol,nTamLin)
		lin := 304
		lFirstPage := .F.
	Endif

	cArqTRM 	   := mv_par11
	aVariaveis  := {}

	// Buscando os parâmetros do relatorio (a partir do SX1) para serem impressaos do Termo (arquivos *.TRM)
	SX1->(DbSeek(cPerg+"01"))
	While AllTrim(SX1->X1_GRUPO) == cPerg
		AADD(aVariaveis,{AllTrim(Upper(SX1->X1_VAR01)),&(SX1->X1_VAR01)})
		SX1->(DbSkip())
	End

	If !File(cArqTRM)
		aSavSet:=__SetSets()
		cArqTRM := CFGX024(cArqTRM,STR0011) // "Responsáveis..."
		__SetSets(aSavSet)
		Set(24,Set(24),.t.)
	Endif

	If cArqTRM#NIL
		ImpTerm(cArqTRM,aVariaveis,"",.T.,{oPrint,oFont08,Lin})
	Endif
Endif

DbSelectArea("cArqTmp")
Set Filter To
dbCloseArea()
 
If Select("cArqTmp") == 0
	FErase(cArqTmp+GetDBExtension())
	FErase(cArqTmp+OrdBagExt())
EndIF	

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CTR570ESP ³ Autor ³Felipe Aurelio de Melo ³ Data ³ 25.09.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Cabecalho Especifico do relatorio CTBR041.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTR570ESP(ParO1,ParC1)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±³          ³ ExpC1 = Descricao da moeda sendo impressa                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACTB                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTR570Esp(oPrint,cDescMoeda,aPosCol,nTamLin)

Local nPosCol

// Linha vertical
oPrint:Line(250,150,300,150)

//Primeira coluna
oPrint:Say(260,195,"(Em " + cDescMoeda + ")",oArial10)

For nPosCol := 1 To Len(aPosCol)
	If MV_PAR17 == 1
		Do Case
			//Segunda coluna
			Case nPosCol = 1
				oPrint:Say(260,aPosCol[nPosCol] ,Padl(DtoC(dFinal),23),oArial10)
	
			//Terceira coluna (%)
			Case nPosCol = 2
				oPrint:Say(260,aPosCol[nPosCol] ,Padl("%",25),oArial10)
	
			//Quarta coluna
			Case nPosCol = 3
				oPrint:Say(260,aPosCol[nPosCol] ,Padl(DtoC(dFinalA),23),oArial10)
	
			//Quinta coluna (%)
			Case nPosCol = 4
				oPrint:Say(260,aPosCol[nPosCol] ,Padl("%",25),oArial10)
		EndCase
	Else
		Do Case
			Case nPosCol = 1
				oPrint:Say(260,aPosCol[nPosCol] ,Padl(DtoC(dFinal),23),oArial10)
			Case nPosCol = 2
				oPrint:Say(260,aPosCol[nPosCol] ,Padl(DtoC(dFinalA),23),oArial10)
		EndCase
	EndIf
Next

// Linha vertical
oPrint:Line(250,nTamLin,300,nTamLin)

// Linha horizontal
oPrint:Line(300,150,300,nTamLin)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTR570SX1 ³ Autor³ Felipe Aurelio de Melo³ Data ³ 25.09.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ CRIA PERGUNTAS DO RELATORIO                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTR570SX1                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTR570SX1()

Local aPergs 		:= {}    

Aadd(aPergs,{"Exercicio Contabil ?          ","¿Ejercicio Contable ?         ","Fiscal Year ?                 ","mv_ch1","C",03,00,00,"G","               ","mv_par01","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","CTG"            ,"","S","","",{},{},{}})
Aadd(aPergs,{"Cod. Config. Livros ?         ","¿Codigo Config Libros ?       ","T.Recs.Conf.Code ?            ","mv_ch2","C",03,00,00,"G","               ","mv_par02","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","CTN"            ,"","S","","",{},{},{}})
Aadd(aPergs,{"Moeda ?                       ","¿Moneda ?                     ","Currency ?                    ","mv_ch3","C",02,00,00,"G","               ","mv_par03","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","CTO"            ,"","S","","",{},{},{}})
Aadd(aPergs,{"Posicao Anterior L/P ?        ","¿Situacion Anterior Gan/Per ? ","P/L Previous Status ?         ","mv_ch4","N",01,00,00,"C","               ","mv_par04","Sim            ","Si             ","Yes            ","","","Nao            ","Nao            ","Nao            ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
Aadd(aPergs,{"Data Lucros/Perdas ?          ","¿Fecha Ganancia/Perdidas ?    ","Profit/Loss Date ?            ","mv_ch5","D",08,00,00,"G","               ","mv_par05","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
Aadd(aPergs,{"Considerar ?                  ","¿Considerar ?                 ","Consider ?                    ","mv_ch6","N",01,00,00,"C","               ","mv_par06","Mov. Periodo   ","Mov. Periodo   ","Period Mov.    ","","","Saldo Acumulado","Saldo Acumulado","Accum. Balance ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
Aadd(aPergs,{"Folha Inicial ?               ","¿Pagina de Inicio ?           ","Initial Payroll ?             ","mv_ch7","N",06,00,00,"G","               ","mv_par07","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
Aadd(aPergs,{"Data de Referencia ?          ","¿Fecha de Referencia ?        ","Date of Reference ?           ","mv_ch8","D",08,00,00,"G","               ","mv_par08","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
Aadd(aPergs,{"Periodo ?                     ","¿Periodo  ?                   ","Period     ?                  ","mv_ch9","N",01,00,00,"C","               ","mv_par09","Calendario     ","Calendario     ","Calendar       ","","","Periodo        ","Periodo        ","Period         ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
Aadd(aPergs,{"Imp.Arq.Termo Aux. ?          ","¿Imp.Acta Auxiliar ?          ","Print Aux. Term      ?        ","mv_cha","N",01,00,00,"C","               ","mv_par10","Sim            ","Si             ","Yes            ","","","Nao            ","Nao            ","Nao            ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
Aadd(aPergs,{"Termo Aux.a ser imp.?         ","¿Acta Aux. para imp?          ","Aux.Term to be printed?       ","mv_chb","C",60,00,00,"G","               ","mv_par11","Sim            ","Si             ","Yes            ","","","Nao            ","Nao            ","Nao            ","","","","","","","","","","","","","","","","","DIR"            ,"","S","","",{},{},{}})
Aadd(aPergs,{"Saldos Zerados ?              ","¿Saldos igual a cero ?        ","Zeroed balances ?             ","mv_chc","N",01,00,00,"C","               ","mv_par12","Sim            ","Si             ","Yes            ","","","Nao            ","Nao            ","Nao            ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
Aadd(aPergs,{"Descricao na Moeda?           ","¿Descripc.en Moneda?          ","Descr.in Currency?            ","mv_chd","C",02,00,00,"G","               ","mv_par13","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","CTO"            ,"","S","","",{},{},{}})
Aadd(aPergs,{"Consolidar Saldo ?            ","¿Consolidar Saldo ?           ","Consolidar Saldo ?            ","mv_che","N",01,00,00,"C","               ","mv_par14","Sim            ","Si             ","Yes            ","","","Nao            ","Nao            ","Nao            ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
Aadd(aPergs,{"Saldo a Consolidar ?          ","¿Saldo a Consolidar ?         ","Saldo a Consolidar ?          ","mv_chf","C",20,00,00,"G","               ","mv_par15","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","SX5SL"          ,"","S","","",{},{},{}})
Aadd(aPergs,{"Tipo de Saldo?                ","¿Tipo de Saldo?               ","Tipo de Saldo?                ","mv_chg","C",01,00,00,"G","               ","mv_par16","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","SLD"            ,"","S","","",{},{},{}})
Aadd(aPergs,{"Demonstra Percentuais?        ","Demonstra Percentuais?        ","Demonstra Percentuais?        ","mv_chh","C",01,00,00,"C","               ","mv_par17","Sim            ","Si             ","Yes            ","","","Nao            ","No             ","No             ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
Aadd(aPergs,{"Vl Adicionado?                ","Vl adicionado?                ","Vl adicionado?                ","mv_chi","C",20,00,00,"G","               ","mv_par18","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","CTS002"         ,"","S","","",{},{},{}})
Aadd(aPergs,{"Distr Vl Adicionado?          ","Distr Vl Adicionado?          ","Distr Vl Adicionado?          ","mv_chj","C",20,00,00,"G","               ","mv_par19","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","CTS002"         ,"","S","","",{},{},{}})
Aadd(aPergs,{"Tipo de Entidade?             ","Tipo de Entidade?             ","Tipo de Entidade?             ","mv_chk","C",01,00,00,"C","               ","mv_par20","Titulo         ","Titulo         ","Titulo         ","","","Total          ","Total          ","Total          ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})

// Relatorios Gerenciais com nome da visao
aHelpPor :=	{	"Informe se deseja utilizar no titulo"    , "do relatorio o nome da visao."}
aHelpEsp := {	"Informe si desea utilizar en el titulo"  , "del informe el nombre de la vision."}
aHelpEng := {	"Confirm if you want to use the vision"   , "name as the report title."}
Aadd(aPergs,{"Titulo como nome da visao ?", "¿Tit como nombre de la vision?", "Title as vision name ?"     ,"mv_chl","N",1,0,2,"C"	,""                     ,"mv_par21","Sim"   ,"Si"   ,"Yes"  ,"","","Nao","No"   ,"No"   ,"","","","","","","","","","","","","","","","","   ","","N","","",aHelpPor,aHelpEng,aHelpEsp})

//Selecao de Filiais
aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aHelpPor,"Escolha Sim se deseja selecionar ")			
Aadd(aHelpPor,"as filiais")			
Aadd(aHelpEng,"Enter Yes if you want to select ")		
Aadd(aHelpEng,"the branches")
Aadd(aHelpSpa,"La opción Sí, permite seleccionar ")
Aadd(aHelpSpa,"las sucursales")
	
Aadd(aPergs,{"Seleciona Filiais?" , "Selecciona sucursales?" , "Select Branches?" ,"MV_CHM","N",1,0,2,"C",,"MV_PAR22","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

AjustaSx1(cPerg,aPergs) 

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informar o calendario referente ao  " )
aAdd(aHelpPor,"exercício contábil para impressao   " )
aAdd(aHelpPor,"do relatório."   )
Aadd(aHelpEng,"Indicate calendar referring to fiscal")
Aadd(aHelpEng,"year to print the report.")
Aadd(aHelpSpa,"Informe el calendario referente al")
Aadd(aHelpSpa,"ejercicio contable para impresion del")
Aadd(aHelpSpa,"informe.")
PutSX1Help("P."+cPerg+"01.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informar a configuração do livro que")
aAdd(aHelpPor,"define forma como o relatório será")
aAdd(aHelpPor,"emitido.")
Aadd(aHelpEng,"Indicate book configuration that")
Aadd(aHelpEng,"defines the way the report will be")
Aadd(aHelpEng,"issued.")
Aadd(aHelpSpa,"Informe la configuracion del libro que")
Aadd(aHelpSpa,"define la forma como se emitira el")
Aadd(aHelpSpa,"informe.")
PutSX1Help("P."+cPerg+"02.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informar a moeda em que será emitido o "   )
aAdd(aHelpPor,"relatório.                             "   )
Aadd(aHelpEng,"Indicate currency in which the report")
Aadd(aHelpEng,"will be issued.")
Aadd(aHelpSpa,"Informe la moneda en que se emitira el")
Aadd(aHelpSpa,"informe.")
PutSX1Help("P."+cPerg+"03.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informar se posição será anterior a  " )
aAdd(aHelpPor,"apuração Lucros/Perdas.")
Aadd(aHelpEng,"Indicate whether position will be prior")
Aadd(aHelpEng,"to Profit/Loss calculation.")
Aadd(aHelpSpa,"Informe si la posicion sera anterior")
Aadd(aHelpSpa,"al calculo Ganancias/Perdidas.")
PutSX1Help("P."+cPerg+"04.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Em caso positivo, informar a data de ")
aAdd(aHelpPor,"fechamento referente a Lucros/Perdas.")
aAdd(aHelpEng,"If yes, indicate closing date referring")
aAdd(aHelpEng,"to Profits/Losses.")
aAdd(aHelpSpa,"En caso positivo, informe la fecha de")
aAdd(aHelpSpa,"cierre referente a Ganancias/Perdidas.")
PutSX1Help("P."+cPerg+"05.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informar se considera saldo acumulado")
aAdd(aHelpPor,"ou saldo do período.")
aAdd(aHelpEng,"Indicate whether it considers retained")
aAdd(aHelpEng,"balance or balance of the period.")
aAdd(aHelpSpa,"Informe si se considera el saldo")
aAdd(aHelpSpa,"acumulado o el saldo del periodo.")
PutSX1Help("P."+cPerg+"06.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informar a folha inicial na impressão ")
aAdd(aHelpPor,"no relatório.")
aAdd(aHelpEng,"Indicate initial page of report print.")
aAdd(aHelpSpa,"Informar la hoja inicial en la")
aAdd(aHelpSpa,"impresion del informe.")
PutSX1Help("P."+cPerg+"07.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informar a data de referência para  ")
aAdd(aHelpPor,"impressão no relatório.")
aAdd(aHelpEng,"Indicate reference date to print the")
aAdd(aHelpEng,"report.")
aAdd(aHelpSpa,"Informe la fecha de referencia para")
aAdd(aHelpSpa,"impresion en el informe.")
PutSX1Help("P."+cPerg+"08.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informar se considera o calendário " )
aAdd(aHelpPor,"todo ou o periodo informado na data ")
aAdd(aHelpPor,"de referência na impressão do ")
aAdd(aHelpPor,"relatório.")
aAdd(aHelpEng,"Indicate whether it considers the")
aAdd(aHelpEng,"entire calendar or indicated period")
aAdd(aHelpEng,"on reference date in report print.")
aAdd(aHelpSpa,"Informe si se considera todo el")
aAdd(aHelpSpa,"calendario o el periodo informado en")
aAdd(aHelpSpa,"la fecha de referencia en la impresion")
aAdd(aHelpSpa,"del informe.")
PutSX1Help("P."+cPerg+"09.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informar se importa arquivo de termo ")
aAdd(aHelpPor,"auxiliar para impressão do relatório.")
aAdd(aHelpEng,"Indicate whether it imports file of")
aAdd(aHelpEng,"auxiliary term to print the report.")
aAdd(aHelpSpa,"Informe si se importa archivo de")
aAdd(aHelpSpa,"termino auxiliar para impresion del")
aAdd(aHelpSpa,"informe.")
PutSX1Help("P."+cPerg+"10.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Em caso positivo informar o nome do")
aAdd(aHelpPor,"arquivo de termo auxiliar para impressão.")
aAdd(aHelpEng,"If yes, indicate file name of auxiliary")
aAdd(aHelpEng,"term for the print.")
aAdd(aHelpSpa,"En caso positivo, informe el nombre del")
aAdd(aHelpSpa,"archivo de termino auxiliar para")
aAdd(aHelpSpa,"impresion.")
PutSX1Help("P."+cPerg+"11.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informar se considera saldos zerados.")
aAdd(aHelpEng,"Indicate whether it considers zeroed")
aAdd(aHelpEng,"balances.")
aAdd(aHelpSpa,"Informe si se considerara saldos con")
aAdd(aHelpSpa,"valor cero.")
PutSX1Help("P."+cPerg+"12.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informar a descrição da moeda a ser ")
aAdd(aHelpPor,"impressa no relatório.")
aAdd(aHelpEng,"Indicate currency description to be")
aAdd(aHelpEng,"printed in the report.")
aAdd(aHelpSpa,"Informe la descripcion de la moneda que")
aAdd(aHelpSpa,"se imprimira en el informe.")
PutSX1Help("P."+cPerg+"13.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informar se consolidará tipos de saldo.")
aAdd(aHelpEng,"indicate whether it consolidates types")
aAdd(aHelpEng,"of balance.")
aAdd(aHelpSpa,"Informe si se consolidaran tipos de")
aAdd(aHelpSpa,"saldo.")
PutSX1Help("P."+cPerg+"14.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Em caso positivo, informar os tipos de ")
aAdd(aHelpPor,"saldo que devem ser consolidados.")
aAdd(aHelpEng,"If yes, indicate balance types that")
aAdd(aHelpEng,"must be consolidated.")
aAdd(aHelpSpa,"En caso positivo, informe los tipos de")
aAdd(aHelpSpa,"saldo que deben consolidarse.")
PutSX1Help("P."+cPerg+"15.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informar o tipo de saldo que deve ser ")
aAdd(aHelpPor,"considerado na impressão do relatório.")
aAdd(aHelpEng,"Indicate balance type that must be")
aAdd(aHelpEng,"considered in report print.")
aAdd(aHelpSpa,"Informe el tipo de saldo que debe")
aAdd(aHelpSpa,"considerarse en la impresion del")
aAdd(aHelpSpa,"informe.")
PutSX1Help("P."+cPerg+"16.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informar se imprime as colunas ")
aAdd(aHelpPor,"que demonstra os percentuais.")
aAdd(aHelpEng,"Indicate whether it prints columns that")
aAdd(aHelpEng,"show percentages.")
aAdd(aHelpSpa,"Informe si se imprimen las columnas que")
aAdd(aHelpSpa,"muestran los porcentajes.")
PutSX1Help("P."+cPerg+"17.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informar a conta gerencial referente")
aAdd(aHelpPor,"ao Valor Adicionado")
aAdd(aHelpEng,"Indicate management account referring")
aAdd(aHelpEng,"to Added Value.")
aAdd(aHelpSpa,"Informe la cuenta de gestion referente")
aAdd(aHelpSpa,"al Valor Agregado.")
PutSX1Help("P."+cPerg+"18.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informar a conta gerencial referente ")
aAdd(aHelpPor,"a distribuicao do Valor Adicionado em")
aAdd(aHelpPor,"segmentos.")
aAdd(aHelpEng,"Indicate management account referring")
aAdd(aHelpEng,"to Added Value in segments.")
aAdd(aHelpSpa,"Informe la cuenta de gestion referente")
aAdd(aHelpSpa,"a la distribucion del Valor Agregado en")
aAdd(aHelpSpa,"segmentos.")
PutSX1Help("P."+cPerg+"19.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informar se o tipo de entidade sera ")
aAdd(aHelpPor,"por titulo ou por total.")
aAdd(aHelpEng,"Indicate whether entity type will be by")
aAdd(aHelpEng,"bill or by total.")
aAdd(aHelpSpa,"Informe si el tipo de ente sera por")
aAdd(aHelpSpa,"titulo o por total.")
PutSX1Help("P."+cPerg+"20.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informe se deseja utilizar no titulo do")
aAdd(aHelpPor,"relatorio o nome da visao.")
aAdd(aHelpEng,"Inform if you wish to use the view name")
aAdd(aHelpEng,"in the report title.")
aAdd(aHelpSpa,"Informe si desea utilizar el nombre de")
aAdd(aHelpSpa,"la visión en el titulo del informe.")
PutSX1Help("P."+cPerg+"21.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
aAdd(aHelpPor,"Informe se deseja selecionar as filiais")
aAdd(aHelpPor,"do sistema.")
aAdd(aHelpEng,"Enter whether you want to select the")
aAdd(aHelpEng,"system branches.")
aAdd(aHelpSpa,"Informe si desea seleccionar las")
aAdd(aHelpSpa,"sucursales del sistema.")

PutSX1Help("P."+cPerg+"22.",aHelpPor,aHelpEng,aHelpSpa,.T. )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ fTrataSlds³ Autor³ Felipe Aurelio de Melo³ Data ³ 14.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tratamento do retorno do parametro                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR560R4                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function fTrataSlds()

Local cRet := ""

If MV_PAR14 = 1
	cRet := MV_PAR15
Else
	cRet := MV_PAR16
EndIf

Return(cRet)