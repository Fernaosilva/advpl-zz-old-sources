#Include "ctbr560.ch"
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
±±³Fun‡…o	 ³ Ctbr560	³ Autor ³ Felipe Aurelio de Melo ³ Data ³ 25.09.08 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ DEMONSTRACAO DO FLUXO DE CAIXA                              ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Nenhum                                                      ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ Nenhum                                                      ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbR560()

Local lRet        := .T.
Private cRetSX5SL := ""
Private cPerg     := "CTR560"
Private NomeProg  := "CTBR560"
Private wnRel     := "CTBR560"
Private dFinal    := StoD("")
Private dFinalA   := StoD("")
Private aSetOfBook:= {}
Private aCtbMoeda := {}
Private aSelFil		:= {}
Private cTitulo   := STR0001 //"DEMONSTRACAO DO FLUXO DE CAIXA"

//Funcao para criacao das perguntas
Ctr560Sx1()

// verifica existencia da consulta padrao SX5SL
If SXB->(!DbSeek("SX5SL"))
	Help(" ",1,"HELP","",STR0002,3,1)
	lRet := .F.
EndIf

//chama a tela de perguntas
If lRet .And. !Pergunte(cPerg,.T.)
	lRet := .F.
Else
	aSetOfBook:= CTBSetOf(mv_par02)
	aCtbMoeda := CtbMoeda(mv_par03, aSetOfBook[9])
EndIf

// Faz a validacao das filiais
If lRet .And. mv_par23 == 1 .And. Len( aSelFil ) <= 0 
	aSelFil := AdmGetFil()
	If Len( aSelFil ) <= 0
		lRet := .F.
	EndIf 
EndIf 

//faz a validacao do livro
If lRet .And. !VdSetOfBook(mv_par02,.T.)
	lRet := .F.
EndIf

If lRet .And. Empty(aCtbMoeda[1])                       
	Help(" ",1,"NOMOEDA")
	lRet := .F.
Endif

//Se passou pelas perguntas e validacoes chama funcao de impressao do relatorio
If lRet
	CTBR560R3()
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR560R3 ³ Autor³ Felipe Aurelio de Melo³ Data ³ 25.09.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ DEMONSTRACAO DO FLUXO DE CAIXA - R4                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR560R3                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function CTBR560R3()

Local cDescMoeda  := AllTrim(aCtbMoeda[3])
Local lMovPeriodo := mv_par13 == 1
local aArea       := GetArea()
Local cDesc       := ""
Private m_pag     := mv_par07 // numeração da pagina

cDesc += OemToAnsi( STR0003 )  			//"Este programa irá imprimir a Demonstração do fluxo de caixa, "
cDesc += OemToAnsi( STR0004 )			//"de acordo com os parâmetros informados pelo usuário."
cTitulo := If(!Empty(aSetOfBook[10]),aSetOfBook[10],cTitulo)                        //"Titulo definido SetOfBook"

If (mv_par22 == 1)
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

MsgRun(	STR0009,"",{|| CursorWait(), Ctr500Cfg(@cTitulo, "Ctr560Det", STR0001, .F.) ,CursorArrow()}) //"Gerando relatorio, aguarde..."##"DEMONSTRACAO DO FLUXO DE CAIXA"

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Ctr560Det ³ Autor ³ Felipe Aurelio de Melo³ Data ³ 25.09.08 ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Detalhe do Relatorio                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctr560Det(ExpO1,ExpN1)                                      ³±±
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
Function Ctr560Det(oPrint,i,cTitulo,cProcesso,lLandScape)

Local cArqTmp
Local nTraco      	:= 0
Local nColuna     	:= 0
Local cCodVis     	:= Posicione("CTN",1, xFilial("CTN")+MV_PAR02,"CTN_PLAGER")
Local cDescCont   	:= ""
Local nBegin		:= 0
Local nLinha		:= 0
Local nPosCol		:= 0
Local lFirstPage	:= .T.
Local lin 			:= 3001
Local nTamLin		:= 2349
Local lMovPeriodo 	:= mv_par13 == 1
Local cTpValor		:= GetMV("MV_TPVALOR")
Local cDescMoeda  	:= AllTrim(aCtbMoeda[3])
Local lImpTrmAux	:= Iif(mv_par10 == 1,.T.,.F.)
Local nDecimais 	:= DecimalCTB(aSetOfBook,mv_par03)
Local cMoedaDesc  	:= IIf( Empty(mv_par14),mv_par03,mv_par14)
Local cPicture 		:= IIf(!Empty(aSetOfBook[4]) .And. Len(Trans(0, aSetOfBook[4])) > 17,"",aSetOfBook[4])
Local aPosCol		:= IIf(MV_PAR06 == 1,{ 1435, 1740, 2045 },{ 1740, 2045 })
Local lVlrZerado  	:= IIf(mv_par12==1,.T.,.F.)
Local cSaldos     	:= fTrataSlds()
Local aPosInd		:= {}
Local nSaldoAnt		:= 0
Local nSaldoAtu		:= 0
Local nSaldoVar		:= 0
Local nX					:= 0
Local cFiliais			:= ""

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
							/*62*/mv_par15=1);
			},STR0010,cProcesso) //"Criando Arquivo Temporario..."

dbSelectArea( "cArqTmp" )
dbGoTop()


//Limitado a exibição do titulo em 85 caracteres para que não estoure na exibição das filiais
If Len(aSelFil) > 0            
	For nX := 1 to Len(aSelFil)
		cFiliais += aSelFil[nX] + ","
	Next nX
	
	cFiliais := Left(cFiliais,Len(cFiliais)-1)
	
	//Não exibe as filiais caso nao haja espaco suficiente.
	If Len(cTitulo + STR0019 + cFiliais) <= 85
		cTitulo += STR0019 + cFiliais
	EndIf	
EndIf
	
While cArqTmp->(!Eof())
	If lin > 3000
		If !lFirstPage
			oPrint:Line( ntraco,150,ntraco,nTamLin )//Horizontal
		EndIf
		i++
		oPrint:EndPage()//Finaliza a pagina
		
		CtbCbcDem(oPrint,cTitulo,lLandScape,aSelFil)//Funcao que monta o cabecalho padrao

		lin := 270
		If MV_PAR18 == 2
			Ctr560Ind( oPrint, @lin, nTamLin )
		EndIf

		Ctr560Esp(oPrint,cDescMoeda,aPosCol,nTamLin, lin)
		lin += 50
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
	
	If AllTrim(cArqTmp->DESCCTA ) == "-"
		// Linha horizontal
		oPrint:Line(lin,150,lin,nTamLin)
	Else
		//Linha vertical
		oPrint:Line( lin,150,lin+50,150)
		
		//Negrito caso Sub-Total/Total/Separador (caso tenha descricao) e Igual (Totalizador)
		nColuna := 180+(15*cArqTmp->COLUNA )
		cDescCont := Posicione("CTS",2,xFilial("CTS")+cCodVis+cArqTmp->CONTA,"CTS_DETHCG")
		cDescCont := AllTrim(cArqTmp->DESCCTA)+Rtrim(cDescCont)
		nLinha:= MLCount(cDescCont,74)

		oPrint:Say(lin+15,nColuna,MemoLine(cDescCont,74,1), If(cArqTmp->IDENTIFI $ "3469", oCouNew08N, oFont08))
		//oPrint:Say(lin+15,nColuna,cArqTmp->(DESCCTA), If(cArqTmp->(IDENTIFI) $ "3469", oCouNew08N, oFont08))

		For nPosCol := 1 To Len(aPosCol)
			oPrint:Line(lin,aPosCol[nPosCol],lin+50,aPosCol[nPosCol])	// Separador vertical
			Do Case
				Case nPosCol = 1
					nSaldo		:= cArqTmp->SALDOATU

					If cArqTmp->TIPOCONTA == "1" .AND. Empty( cArqTmp->SUPERIOR ) .AND. cArqTmp->TOTVIS == "1"
						nSaldoAtu 	+= nSaldo
					EndIf
				Case nPosCol = 2
					nSaldo		:= cArqTmp->SALDOANT

					If cArqTmp->TIPOCONTA == "1" .AND. Empty( cArqTmp->SUPERIOR ) .AND. cArqTmp->TOTVIS == "1"
						nSaldoAnt 	+= nSaldo
					EndIf
				Case nPosCol = 3
					nSaldo		:= GetVarEnt(cArqTmp->CONTA,cCodVis,cArqTmp->ORDEM)//cArqTmp->(SALDOATU-SALDOANT)

					If cArqTmp->TIPOCONTA == "1" .AND. Empty( cArqTmp->SUPERIOR ) .AND. cArqTmp->TOTVIS == "1"
						nSaldoVar 	+= nSaldo
					EndIf
			EndCase

	   		If cArqTmp->IDENTIFI < "5"
				ValorCTB(nSaldo,lin+15,aPosCol[nPosCol],15,nDecimais,.T.,cPicture,cArqTmp->NORMAL,cArqTmp->CONTA,.T.,oPrint,cTpValor,IIf(cArqTmp->IDENTIFI $ "4","1",cArqTmp->IDENTIFI))
			EndIf
		Next

		//Separador vertical
		oPrint:Line(lin,nTamLin,lin+50,nTamLin)
		
		//Impressão da continuacao da descricao caso exista
		For nBegin := 2 To nLinha
			lin +=47
			oPrint:Line( lin,150,lin+50,150)	// Separador vertical
			oPrint:Say(lin+15,nColuna,MemoLine(cDescCont,74,nBegin), If(cArqTmp->IDENTIFI $ "3469", oCouNew08N, oFont08))
			For nPosCol := 1 To Len(aPosCol)
				oPrint:Line(lin,aPosCol[nPosCol],lin+50,aPosCol[nPosCol])	// Separador vertical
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³preenche o saldo dos exercicios na caixa de atividades³
//³operacionais usado com o metodo indireto              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MV_PAR18 == 2
	If MV_PAR19 == 2
		nSaldoAtu := MV_PAR20
		nSaldoAnt := MV_PAR21
		nSaldoVar := nSaldoAtu - nSaldoAnt
	EndIf

	If MV_PAR06 == 1
		ValorCTB(nSaldoAnt, 379,  860,15,nDecimais,.T.,cPicture,,,.T.,oPrint,cTpValor,"1")
		ValorCTB(nSaldoAtu, 379, 1440,15,nDecimais,.T.,cPicture,,,.T.,oPrint,cTpValor,"1")
		ValorCTB(nSaldoVar, 379, 2008,15,nDecimais,.T.,cPicture,,,.T.,oPrint,cTpValor,"1")
	Else
		ValorCTB(nSaldoAnt, 379, 1440,15,nDecimais,.T.,cPicture,,,.T.,oPrint,cTpValor,"1")
		ValorCTB(nSaldoAtu, 379, 2008,15,nDecimais,.T.,cPicture,,,.T.,oPrint,cTpValor,"1")
	EndIf
EndIf

lin += 10             

If lImpTrmAux
	If lin > 3000
		If !lFirstPage
			oPrint:Line( ntraco,150,ntraco,nTamLin )   	// horizontal
		EndIf
		i++
		oPrint:EndPage() 	 								// Finaliza a pagina
		CtbCbcDem(oPrint,cTitulo,lLandScape)					// Funcao que monta o cabecalho padrao
		Ctr560Esp(oPrint, cDescMoeda,aPosCol,nTamLin)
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
		cArqTRM := CFGX024( cArqTRM, STR0011 ) // "Responsáveis..."
		__SetSets(aSavSet)
		Set(24,Set(24),.t.)
	Endif

	If cArqTRM#NIL
		ImpTerm(cArqTRM,aVariaveis,"",.T.,{oPrint,oFont08,Lin})
	Endif
Endif

DbSelectArea( "cArqTmp" )
Set Filter To
dbCloseArea()
 
If Select( "cArqTmp" ) == 0
	FErase(cArqTmp+GetDBExtension())
	FErase(cArqTmp+OrdBagExt())
EndIF	

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CTR560ESP ³ Autor ³Felipe Aurelio de Melo ³ Data ³ 25.09.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Cabecalho Especifico do relatorio CTBR041.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTR560ESP(ParO1,ParC1)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±³          ³ ExpC1 = Descricao da moeda sendo impressa                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACTB                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTR560Esp(oPrint,cDescMoeda,aPosCol,nTamLin, lin )

Local nPosCol

// Linhas horizontal
oPrint:Line(lin,150,lin,nTamLin)

// Linhas verticais
oPrint:Line(lin,150,lin+50,150)
oPrint:Line(lin,nTamLin,lin+50,nTamLin)
lin += 10

//Primeira coluna
oPrint:Say(lin,195,"(Em " + cDescMoeda + ")",oArial10)

For nPosCol := 1 To Len(aPosCol)
	Do Case
		//Segunda coluna
		Case nPosCol = 1
			oPrint:Say(lin,aPosCol[nPosCol] ,Padl(DtoC(dFinal),23),oArial10)

		//Terceira coluna
		Case nPosCol = 2
			oPrint:Say(lin,aPosCol[nPosCol] ,Padl(DtoC(dFinalA),23),oArial10)

		//Quarta coluna
		Case nPosCol = 3
			oPrint:Say(lin,aPosCol[nPosCol] ,Padl( STR0012, 21 ),oArial10)
	EndCase
Next

// Linha horizontal
lin += 40
oPrint:Line(lin,150,lin,nTamLin)
lin += 47

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CTR560SX5    ³ Autor ³ Felipe Aurelio de Melo³ Data ³ 29.09.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria lista de opcoes para escolha em parametro                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Siga                                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function CTR560SX5(nModelo)

Local i := 0
Private nTam      := 0
Private aCat      := {}
Private MvRet     := Alltrim(ReadVar())
Private MvPar     := ""
Private cTitulo   := ""
Private MvParDef  := ""

#IFDEF WINDOWS
	oWnd := GetWndDefault()
#ENDIF

//Tratamento para carregar variaveis da lista de opcoes
Do Case 
	Case nModelo = 1
		nTam:=1
		cTitulo := STR0013
		SX5->(DbSetOrder(1))
		SX5->(DbSeek(XFilial("SX5")+"SL"))
		While SX5->(!Eof()) .And. AllTrim(SX5->X5_TABELA) == "SL"
			MvParDef += AllTrim(SX5->X5_CHAVE)
			aAdd(aCat,AllTrim(SX5->X5_CHAVE)+" - "+AllTrim(SX5->X5_DESCRI))
			SX5->(DbSkip())
		End
		 MvPar:= PadR(AllTrim(StrTran(&MvRet,";","")),Len(aCat))
		&MvRet:= PadR(AllTrim(StrTran(&MvRet,";","")),Len(aCat))
EndCase

//Executa funcao que monta tela de opcoes
f_Opcoes(@MvPar,cTitulo,aCat,MvParDef,12,49,.F.,nTam)

//Tratamento para separar retorno com barra "/"
&MvRet := ""
For i:=1 to Len(MvPar)
	If !(SubStr(MvPar,i,1) $ " |*")
		&MvRet  += SubStr(MvPar,i,1) + ";"
	EndIf
Next	

//Trata para tirar o ultimo caracter
&MvRet := SubStr(&MvRet,1,Len(&MvRet)-1)

//Guarda numa variavel private o retorno da função
cRetSX5SL := &MvRet

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTR560SX1 ³ Autor³ Felipe Aurelio de Melo³ Data ³ 25.09.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ CRIA PERGUNTAS DO RELATORIO                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR560R4                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function CTR560SX1()

Local aPergs 		:= {}    
Local nTamCT2Valor	:= TamSX3( "CT2_VALOR" )[1]
Local nDecCT2Valor	:= TamSX3( "CT2_VALOR" )[2]

aAdd(aPergs,{"Exercicio Contabil ?          ","¿Ejercicio Contable ?         ","Fiscal Year ?                 ","mv_ch1","C",03,00,00,"G","               ","mv_par01","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","CTG"            ,"","S","","",{},{},{}})
aAdd(aPergs,{"Cod. Config. Livros ?         ","¿Codigo Config Libros ?       ","T.Recs.Conf.Code ?            ","mv_ch2","C",03,00,00,"G","               ","mv_par02","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","CTN"            ,"","S","","",{},{},{}})
aAdd(aPergs,{"Moeda ?                       ","¿Moneda ?                     ","Currency ?                    ","mv_ch3","C",02,00,00,"G","               ","mv_par03","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","CTO"            ,"","S","","",{},{},{}})
aAdd(aPergs,{"Posicao Anterior L/P ?        ","¿Situacion Anterior Gan/Per ? ","P/L Previous Status ?         ","mv_ch4","N",01,00,00,"C","               ","mv_par04","Sim            ","Si             ","Yes            ","","","Nao            ","Nao            ","Nao            ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
aAdd(aPergs,{"Data Lucros/Perdas ?          ","¿Fecha Ganancia/Perdidas ?    ","Profit/Loss Date ?            ","mv_ch5","D",08,00,00,"G","               ","mv_par05","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
aAdd(aPergs,{"Dem. Variação ?               ","¿Dem. Variação ?              ","Dem. Variação ?               ","mv_ch6","N",01,00,00,"C","               ","mv_par06","Sim            ","Si             ","Yes            ","","","Nao            ","Nao            ","Nao            ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
aAdd(aPergs,{"Folha Inicial ?               ","¿Pagina de Inicio ?           ","Initial Payroll ?             ","mv_ch7","N",06,00,00,"G","               ","mv_par07","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
aAdd(aPergs,{"Data de Referencia ?          ","¿Fecha de Referencia ?        ","Date of Reference ?           ","mv_ch8","D",08,00,00,"G","               ","mv_par08","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
aAdd(aPergs,{"Periodo ?                     ","¿Periodo  ?                   ","Period     ?                  ","mv_ch9","N",01,00,00,"C","               ","mv_par09","Calendario     ","Calendario     ","Calendar       ","","","Periodo        ","Periodo        ","Period         ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
aAdd(aPergs,{"Imp.Arq.Termo Aux. ?          ","¿Imp.Acta Auxiliar ?          ","Print Aux. Term      ?        ","mv_cha","N",01,00,00,"C","               ","mv_par10","Sim            ","Si             ","Yes            ","","","Nao            ","Nao            ","Nao            ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
aAdd(aPergs,{"Termo Aux.a ser imp.?         ","¿Acta Aux. para imp?          ","Aux.Term to be printed?       ","mv_chb","C",60,00,00,"G","               ","mv_par11","Sim            ","Si             ","Yes            ","","","Nao            ","Nao            ","Nao            ","","","","","","","","","","","","","","","","","DIR"            ,"","S","","",{},{},{}})
aAdd(aPergs,{"Saldos Zerados ?              ","¿Saldos igual a cero ?        ","Zeroed balances ?             ","mv_chc","N",01,00,00,"C","               ","mv_par12","Sim            ","Si             ","Yes            ","","","Nao            ","Nao            ","Nao            ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
aAdd(aPergs,{"Considerar ?                  ","¿Considerar ?                 ","Consider ?                    ","mv_chd","N",01,00,00,"C","               ","mv_par13","Mov. Periodo   ","Mov. Periodo   ","Period Mov.    ","","","Saldo Acumulado","Saldo Acumulado","Accum. Balance ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
aAdd(aPergs,{"Descricao na Moeda?           ","¿Descripc.en Moneda?          ","Descr.in Currency?            ","mv_che","C",02,00,00,"G","               ","mv_par14","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","CTO"            ,"","S","","",{},{},{}})
aAdd(aPergs,{"Consolidar Saldo ?            ","¿Consolidar Saldo ?           ","Consolidar Saldo ?            ","mv_chf","N",01,00,00,"C","               ","mv_par15","Sim            ","Si             ","Yes            ","","","Nao            ","Nao            ","Nao            ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
aAdd(aPergs,{"Saldo a Consolidar ?          ","¿Saldo a Consolidar ?         ","Saldo a Consolidar ?          ","mv_chg","C",20,00,00,"G","               ","mv_par16","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","SX5SL"          ,"","S","","",{},{},{}})
aAdd(aPergs,{"Tipo de Saldo?                ","¿Tipo de Saldo?               ","Tipo de Saldo?                ","mv_chh","C",01,00,00,"G","               ","mv_par17","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","SLD"            ,"","S","","",{},{},{}})

aAdd(aPergs,{"Metodo?                       ","Metodo                        ","Metodo                        ","mv_chi","C",01,00,00,"C","               ","mv_par18","Direto         ","Direto         ","Direto         ","","","Indireto       ","Indireto       ","Indireto       ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
aAdd(aPergs,{"Resultado do Exercicio?       ","Resultado do Exercicio?       ","Resultado do Exercicio?       ","mv_chj","C",01,00,00,"C","               ","mv_par19","Composto       ","Composto       ","Composto       ","","","Informado      ","Informado      ","Informado      ","","","","","","","","","","","","","","","","",""               ,"","S","","",{},{},{}})
aAdd(aPergs,{"Saldo do Exercicio?           ","Saldo do Exercicio?           ","Saldo do Exercicio?           ","mv_chk","N",nTamCT2Valor,nDecCT2Valor,00,"G","               ","mv_par20","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","SLD"            ,"","S","","",{},{},{}})
aAdd(aPergs,{"Saldo do Exercicio Anterior?  ","Saldo do Exercicio Anterior?  ","Saldo do Exercicio Anterior?  ","mv_chl","N",nTamCT2Valor,nDecCT2Valor,00,"G","               ","mv_par21","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","SLD"            ,"","S","","",{},{},{}})

// Relatorios Gerenciais com nome da visao
aHelpPor :=	{	"Informe se deseja utilizar no titulo"    , "do relatorio o nome da visao."}
aHelpEsp := {	"Informe si desea utilizar en el titulo"  , "del informe el nombre de la vision."}
aHelpEng := {	"Confirm if you want to use the vision"   , "name as the report title."}
Aadd(aPergs,{"Titulo como nome da visao ?", "¿Tit como nombre de la vision?", "Title as vision name ?"     ,"mv_chm","N",1,0,2,"C"	,""                     ,"mv_par22","Sim"   ,"Si"   ,"Yes"  ,"","","Nao","No"   ,"No"   ,"","","","","","","","","","","","","","","","","   ","","N","","",aHelpPor,aHelpEng,aHelpEsp})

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
	
Aadd(aPergs,{"Seleciona Filiais?" , "Selecciona sucursales?" , "Select Branches?" ,"MV_CHN","N",1,0,2,"C",,"MV_PAR23","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

AjustaSx1(cPerg,aPergs) 

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Informar o calendario referente ao  " )
aAdd(aHelpPor,"exercício contábil para impressao   " )
aAdd(aHelpPor,"do relatório."   )
aAdd(aHelpSpa,"Informar el calendario referente al " )
aAdd(aHelpSpa,"ejercicio contable para la impresion " )
aAdd(aHelpSpa,"del informe."   )
aAdd(aHelpEng,"Indicate calendar referring to fiscal  " )
aAdd(aHelpEng,"year to print the report. " )
PutSX1Help("P."+cPerg+"01.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Informar a configuração do livro que"   )
aAdd(aHelpPor,"define forma como orelatório será   "   )
aAdd(aHelpPor,"emitido.   "   )
aAdd(aHelpSpa,"Informar la configuracion del libro "   )
aAdd(aHelpSpa,"que define la forma como se emitira "   )
aAdd(aHelpSpa,"el informe.    "   )
aAdd(aHelpEng,"Indicate the configuration of the book "   )
aAdd(aHelpEng,"that defines the way the report will   "   )
aAdd(aHelpEng,"be issued.   "   )
PutSX1Help("P."+cPerg+"02.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Informar a moeda em que será emitido o "   )
aAdd(aHelpPor,"relatório.                             "   )
aAdd(aHelpSpa,"Informar la moneda en la que se emitira "   )
aAdd(aHelpSpa,"el informe.                             "   )
aAdd(aHelpEng,"Indicate currency the report will issue."   )
PutSX1Help("P."+cPerg+"03.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Informar se posição será anterior a  " )
aAdd(aHelpPor,"apuração Lucros/Perdas.")
aAdd(aHelpSpa,"Informar si la posicion sera anterior " )
aAdd(aHelpSpa,"al calculo Ganancias/Perdidas.")
aAdd(aHelpEng,"Indicate if the position will be before "  )
aAdd(aHelpEng,"Profit/Loss calculation.")
PutSX1Help("P."+cPerg+"04.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Em caso positivo, informar a data de ")
aAdd(aHelpPor,"fechamento referente a Lucros/Perdas.")
aAdd(aHelpSpa,"En caso positivo, informar la fecha  ")
aAdd(aHelpSpa,"del cierre referente a ")
aAdd(aHelpSpa,"Ganancias/Perdidas. ")
aAdd(aHelpEng,"If positive, indicate closing date ")
aAdd(aHelpEng,"referring to Profits/Losses. ")
PutSX1Help("P."+cPerg+"05.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Informe se será necessarios emitir no ")
aAdd(aHelpPor,"relatório o demonstrativo da variação.")
aAdd(aHelpSpa,"Informe si sera necesarios emitir en  ")
aAdd(aHelpSpa,"el informe el estado de la variacion. ")
aAdd(aHelpEng,"Indicate if issuing variation statement ")
aAdd(aHelpEng," in the report will be necessary. ")
PutSX1Help("P."+cPerg+"06.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Informar a folha inicial na impressão ")
aAdd(aHelpPor,"no relatório.")                              
aAdd(aHelpSpa,"Informar la hoja inicial en la ")
aAdd(aHelpSpa,"impresion del informe.")                       
aAdd(aHelpEng,"Indicate print initial page in the ")
aAdd(aHelpEng,"report.")                       
PutSX1Help("P."+cPerg+"07.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Informar a data de referência para  ")
aAdd(aHelpPor,"impressão no relatório.")
aAdd(aHelpSpa,"Informar la fecha de referencia para ")
aAdd(aHelpSpa,"impresion en el informe. ")
aAdd(aHelpEng,"Indicate reference date to print in ")
aAdd(aHelpEng,"the report. ")
PutSX1Help("P."+cPerg+"08.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Informar se considera o calendário " )
aAdd(aHelpPor,"todo ou o periodo informado na data ")
aAdd(aHelpPor,"de referência na impressão do ")
aAdd(aHelpPor,"relatório.")
aAdd(aHelpSpa,"Informar si se considera el " )
aAdd(aHelpSpa,"calendario todo o el periodo ")
aAdd(aHelpSpa,"informado en la fecha de referencia ")
aAdd(aHelpSpa,"en la  impresion del informe. ")
aAdd(aHelpEng,"Indicate if it considers the entire " )
aAdd(aHelpEng,"calendar or period indicated in ")
aAdd(aHelpEng,"reference date in report print. ")
PutSX1Help("P."+cPerg+"09.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Informar se importa arquivo de termo ")
aAdd(aHelpPor,"auxiliar para impressão do relatório.")
aAdd(aHelpSpa,"Informar si se importa el archivo de  ")
aAdd(aHelpSpa,"termino auxiliar para la impresion ")
aAdd(aHelpSpa,"del informe. ")
aAdd(aHelpEng,"Indicate if it imports auxiliary term ")
aAdd(aHelpEng,"file to print the report. ")
PutSX1Help("P."+cPerg+"10.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Em caso positivo informar o nome do")
aAdd(aHelpPor,"arquivo de termo auxiliar para impressão.")
aAdd(aHelpSpa,"En caso positivo informe el nombre del ")
aAdd(aHelpSpa,"archivo de termino auxiliar para ")
aAdd(aHelpSpa,"impresion. ")
aAdd(aHelpEng,"If positive, indicate name of auxiliary ")
aAdd(aHelpEng,"term file to print. ")
PutSX1Help("P."+cPerg+"11.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Informar se considera saldos zerados.")
aAdd(aHelpSpa,"Informar si se consideran saldos con ")
aAdd(aHelpSpa,"valor cero. ")
aAdd(aHelpEng,"Indicate if it considers zeroed ")
aAdd(aHelpEng,"balances. ")
PutSX1Help("P."+cPerg+"12.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Informar se considera saldo acumulado")
aAdd(aHelpPor,"ou saldo do período.")
aAdd(aHelpSpa,"Informar si se considera saldo ")
aAdd(aHelpSpa,"acumulado o saldo del periodo. ")
aAdd(aHelpEng,"Indicate if it considers retained ")
aAdd(aHelpEng,"balance or period balance. ")
PutSX1Help("P."+cPerg+"13.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Informar a descrição da moeda a ser ")
aAdd(aHelpPor,"impressa no relatório.")
aAdd(aHelpSpa,"Informar la descripcion de la moneda ")
aAdd(aHelpSpa,"que se imprimira en el informe. ")
aAdd(aHelpEng,"Enter description of currency to be ")
aAdd(aHelpEng,"printed in the report. ")
PutSX1Help("P."+cPerg+"14.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Informar se consolidará tipos de saldo.")
aAdd(aHelpSpa,"Informar si se consolidaran tipos de ")
aAdd(aHelpSpa,"saldo. ")
aAdd(aHelpEng,"Indicate if consolidates types of ")
aAdd(aHelpEng,"balance. ")
PutSX1Help("P."+cPerg+"15.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Em caso positivo, informar os tipos de ")
aAdd(aHelpPor,"saldo que devem ser consolidados.")      
aAdd(aHelpSpa,"En caso positivo, informar los tipos ")
aAdd(aHelpSpa,"de saldo que deben consolidarse. ")
aAdd(aHelpEng,"If positive, indicate types of balance ")
aAdd(aHelpEng,"that must be consolidated. ")
PutSX1Help("P."+cPerg+"16.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Informar o tipo de saldo que deve ser ")
aAdd(aHelpPor,"considerado na impressão do relatório.")
aAdd(aHelpSpa,"Informar el tipo de saldo que debe  ")
aAdd(aHelpSpa,"considerarse en la impresion del ")
aAdd(aHelpSpa,"informe. ")
aAdd(aHelpEng,"Indicate type of balance to be ")
aAdd(aHelpEng,"considered to print the report.")
PutSX1Help("P."+cPerg+"17.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Informar o metodo a ser considerado na")
aAdd(aHelpPor,"impressão do relatório.Pode ser direto")
aAdd(aHelpPor,"ou indireto.")
aAdd(aHelpSpa,"Informar el metodo que se considerara ")
aAdd(aHelpSpa,"en la impresion del informe. Puede ser ")
aAdd(aHelpSpa,"directo o indirecto. ")
aAdd(aHelpEng,"Indicate the method to be considered ")
aAdd(aHelpEng,"to print the report.It can be direct ")
aAdd(aHelpEng,"or indirect.")
PutSX1Help("P."+cPerg+"18.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Indique se o Resultado do Exercicio será")
aAdd(aHelpPor,"composto ou informado na impressão do ")
aAdd(aHelpPor,"relatório.")
aAdd(aHelpSpa,"Indique si el Resultado del Ejercicio ")
aAdd(aHelpSpa,"se compondra o informara en la ")
aAdd(aHelpSpa,"impresion del informe.")
aAdd(aHelpEng,"Indicate if the Income for the Year ")
aAdd(aHelpEng,"will be composed or informed in report ")
aAdd(aHelpEng,"printing. ")
PutSX1Help("P."+cPerg+"19.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Caso seja informado o Resultado do ")
aAdd(aHelpPor,"Exercicio digite o valor correspondente.")
aAdd(aHelpSpa,"Si se informara ek Resultado del ")
aAdd(aHelpSpa,"Ejercicio digite el valor ")
aAdd(aHelpSpa,"correspondiente. ")
aAdd(aHelpEng,"If the Income for the Year is informed, ")
aAdd(aHelpEng,"enter the corresponding value. ")
PutSX1Help("P."+cPerg+"20.",aHelpPor,aHelpEng,aHelpSpa,.T. )

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
aAdd(aHelpPor,"Caso seja informado o Resultado do ")
aAdd(aHelpPor,"Exercicio, digite o valor ")
aAdd(aHelpPor,"correspondente ao exercício anterior.")
aAdd(aHelpSpa,"Si se informara el Resultado del ")
aAdd(aHelpSpa,"Ejercicio, digite el valor ")
aAdd(aHelpSpa,"correspondiente al ejercicio anterior.")
aAdd(aHelpEng,"If the Income for the Year is ")
aAdd(aHelpEng,"informed, enter the value ")
aAdd(aHelpEng,"corresponding to previous year.")
PutSX1Help("P."+cPerg+"21.",aHelpPor,aHelpEng,aHelpSpa,.T. )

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

If MV_PAR15 = 1
	cRet := MV_PAR16
Else
	cRet := MV_PAR17
EndIf

Return(cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctr560Ind ³ Autor³ Totvs                 ³ Data ³ 11/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ apresenta o quadro de atividades operacionais quando usar  ³±±
±±³          ³ metodo indireto.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR560R4                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ctr560Ind( oPrint, lin, nTamLin )
	Local aPosInd	:= IIf( MV_PAR06 == 1, { 625, 1190, 1730 }, { 1190, 1730 } )
	Local nCol		:= 0

	// Cabecalho
	oPrint:Line(lin,150,lin,nTamLin)
	oPrint:Line(lin,150,lin+50,150)

	If MV_PAR06 == 1
		oPrint:Say(lin+15,  860, STR0014, 	oCouNew08N )
		oPrint:Say(lin+15, 1440, STR0015, 	oCouNew08N )
		oPrint:Say(lin+15, 2005, STR0016,	oCouNew08N )
	Else
		oPrint:Say(lin+15, 1410, STR0014, 	oCouNew08N )
		oPrint:Say(lin+15, 2025, STR0015, 	oCouNew08N )
	EndIf

	// Separador vertical
	For nCol := 1 To Len( aPosInd )
		oPrint:Line( lin, aPosInd[nCol], lin+50, aPosInd[nCol] )
	Next

	oPrint:Line( lin, nTamLin, lin+50, nTamLin )
	lin += 47
	

// ORIZIO criar arquivo .CH com os textos usados no relatorio

	// Linha 1
	oPrint:Line(lin,150,lin,nTamLin)
	oPrint:Line(lin,150,lin+50,150)
	oPrint:Say(lin+15,  180, STR0017, oCouNew08N )

	// Separador vertical
	For nCol := 1 To Len( aPosInd )
		oPrint:Line( lin, aPosInd[nCol], lin+50, aPosInd[nCol] )
	Next

	oPrint:Line(lin,nTamLin,lin+50,nTamLin)
	lin += 47

	// Linha 2
	oPrint:Line(lin,150,lin,nTamLin)
	oPrint:Line(lin,150,lin+50,150)
	oPrint:Say(lin+15,  180, STR0018, oCouNew08N )
                                 
	// Separador vertical
	For nCol := 1 To Len( aPosInd )
		oPrint:Line( lin, aPosInd[nCol], lin+50, aPosInd[nCol] )
	Next

	oPrint:Line(lin,nTamLin,lin+50,nTamLin)
	lin += 47

	oPrint:Line(lin,150,lin,nTamLin)
	lin += 20

Return