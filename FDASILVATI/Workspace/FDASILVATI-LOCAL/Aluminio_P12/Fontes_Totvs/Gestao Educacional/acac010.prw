#Include "Protheus.ch"
#Include "ACAC010.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAC010  ³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³  09/12/01   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consulta do historico de alunos.                              ³±±
±±³          ³                                                               ³±±
±±³          ³ Permite consultar os dados do aluno (academico, financeiro    ³±±
±±³          ³ e seus documentos).                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ACAC010(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpL1,ExpL2,ExpL3,ExpL4).³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Numero do RA do aluno a ser consultado.               ³±±
±±³          ³ ExpC2 - Ano inicial da consulta.                              ³±±
±±³          ³ ExpC3 - Ano final da consulta.                                ³±±
±±³          ³ ExpC4 - Periodo letivo inicial da consulta.                   ³±±
±±³          ³ ExpC5 - Periodo letivo final da consulta.                     ³±±
±±³          ³ ExpL1 - Visualiza historico financeiro                        ³±±
±±³          ³ ExpL2 - Visualiza historico de notas                          ³±±
±±³          ³ ExpL3 - Visualiza historico de documentos                     ³±±
±±³          ³ ExpL4 - Visualiza historico de trabalhos concluidos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Carlos A.   ³15/08/05³      ³Customizacoes para o cliente SALGADO DE OLI- ³±±
±±³Queiroz     ³        ³      ³VEIRA (Universo).                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAC010(cNumRA,cAnoDe,cAnoAte,cPerDe,cPerAte,lHistFin,lHistNot,lHistDoc,lHistTrab)

Local nX 		:= 0
Local aSizeAut 	:= MsAdvSize()
Local aObjects	:= {}
Local aInfo 	:= {}
Local aPosObj	:= {}
Local aDadosJBS := {}
Local aDadosJC6 := {}
Local aDadosJCH := {}
Local aDadosJH5 := {}
Local aListColumns := {}
Local aTitulo 	:= {}
Local oList
Local aTitles := {}
Local aCpoJBS := {}
Local nInd    := 0
Local nAux    := 0
Local nFaltas := 0
Local nAbono  := 0

Local cCurso   := ""
Local cPerlet  := ""
Local cHabilitacao := ""
Local cTurma   := ""
Local cDiscip  := ""
Local cDisc    := ""
Local cOutPer  := ""
Local cOutHabi := ""
Local cOutTur  := ""

local aButtons := {}
             
Private nTamNota := TamSX3("JBS_NOTA")[1]
Private nDecNota := TamSX3("JBS_NOTA")[2]                                    

Private lExistJH5 := TCCanOpen(RetSqlName("JH5"))
Private lExistJI6 := TCCanOpen(RetSqlName("JI6"))
Private lExistJII := TCCanOpen(RetSqlName("JII"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


If cNumRA == Nil .Or. cAnoDe == Nil .Or. cAnoAte == Nil .Or. ;
	cPerDe == Nil .Or. cPerAte == Nil .Or. lHistFin == Nil .Or. ;
	lHistNot == Nil .Or. lHistDoc == Nil .Or. lHistTrab == Nil     
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ mv_par01 - Numero do RA                                        ³
	//³ mv_par02 - Ano letivo de                                       ³
	//³ mv_par03 - Ano letivo ate                                      ³
	//³ mv_par04 - Periodo letivo de                                   ³
	//³ mv_par05 - Periodo letivo ate                                  ³
	//³ mv_par06 - Historico financeiro: Sim / Nao                     ³
	//³ mv_par07 - Historico de notas: Sim / Nao                       ³
	//³ mv_par08 - Historico de documentos: Sim / Nao                  ³
	//³ mv_par09 - Historico de trabalhos concluidos: Sim / Nao        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Pergunte("ACC010",.T.)
		Return(.F.)
	EndIf
	
	cNumRA   := mv_par01
	cAnoDe   := mv_par02
	cAnoAte  := mv_par03
	cPerDe   := mv_par04
	cPerAte  := mv_par05
	lHistFin := Iif(mv_par06 == 1,.T.,.F.)
	lHistNot := .T.	
	lHistDoc := Iif(mv_par08 == 1,.T.,.F.)
	lHistFal := .T.
	if(lExistJI6) //soh exibe folder de faltas e notas se nao utilizar componentes
		lHistFal := .f.
		lHistNot := .f.
	endif
	if Empty(mv_par09)
		lHistTrab := .T.
	Else
		lHistTrab := Iif(mv_par09 == 1,.T.,.F.)
	Endif
EndIf


Private aHeader 	:= {}
Private aCols 		:= {}
Private aColsF1		:= {}
Private aColsF2		:= {}
Private aColsF3		:= {}
Private aColsF4		:= {}
Private aColsF5		:= {}
Private aHeaderF1	:= {}
Private aHeaderF2	:= {}
Private aHeaderF3	:= {}
Private aHeaderF4	:= {}
Private aHeaderF5	:= {}
Private aRotina     := MenuDef()
nOpc := 2

Private aTela[0][0],aGets[0]

Private cCadastro 	:= OemtoAnsi(STR0004)		//"Historico de Alunos"
Private oGetF1
Private oGetF2
Private oGetF3
Private oGetF4
Private oGetF5
Private oFolder 
Private oDlg
Private oEnch 

Private nLinhaF1	:= 1
Private nLinhaF2	:= 1
Private nLinhaF3	:= 1
Private nLinhaF4	:= 1
Private nLinhaF5	:= 1
Private nEstou		:= 1

Private lRefresh
Private Inclui := .F.
Private Altera := .F.
Private Visual := .T.

nFolder := 0
nDlgFin := 0   // Numero do folder com dados financeiros
nDlgNot := 0   // Numero do folder com dados das notas
nDlgDoc := 0   // Numero do folder com dados dos documentos
nDlgFal := 0   // Numero do folder com dados das faltas
nDlgTrab := 0   // Numero do folder com dados das faltas
nDlgHis  := 0   // Numero do folder com dados de componentes
if(lExistJI6)
	Aadd(aTitles, STR0004 ) //"Histórico de alunos"
	nFolder++
	nDlgHis := nFolder
endif
If lHistFin
	Aadd(aTitles, OemToAnsi(STR0005) ) 	// "Financeiro"
	nFolder++
	nDlgFin := nFolder
EndIf
If lHistNot
	Aadd(aTitles, OemToAnsi(STR0006) )  	// "Notas"
	nFolder++
	nDlgNot := nFolder
EndIf
If lHistDoc
	Aadd(aTitles, OemToAnsi(STR0007) )  	// "Documentos
	nFolder++
	nDlgDoc := nFolder
EndIf

If lHistTrab
	Aadd(aTitles, OemToAnsi(STR0026) ) 	 //"Trabalhos de Conclusão"
	nFolder++
	nDlgTrab := nFolder
EndIf

if(!lExistJI6)
	Aadd(aTitles, OemToAnsi(STR0019) ) //"Faltas"
	nFolder++
	nDlgFal := nFolder
endif

lConfFree	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializacao das variaveis para o gerenciamento das getdados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader 	:= {}
aCols 		:= {}
aColsF1		:= {}
aColsF2		:= {}
aColsF3		:= {}
aColsF4		:= {}
aColsF5		:= {}
aHeaderF1	:= {}
aHeaderF2	:= {}
aHeaderF3	:= {}
aHeaderF4	:= {}
aHeaderF5	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega definicoes de objetos para calculo automatico         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aObjects, { 200, 200, .T., .T. })
aAdd( aObjects, { 130, 130, .T., .T. })

aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects, .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta as variaveis de memoria da enchoice                ³
//³Ao inves de fazer um Loop no SX3 aqui , chamo uma funcao    ³
//³que faz o loop , mas sera util tambem na WEB                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

JA2->(dbSetOrder(1))   // JA2_FILIAL+JA2_NUMRA
If ! JA2->(dbSeek(xFilial("JA2")+cNumRA))
	MsgAlert(STR0001)   //"Este RA nao esta cadastrado."
	Return(.F.)
Endif

SX3->(dbSetOrder(1))
SX3->(dbSeek("JA2"))

While !SX3->(Eof()) .And. (SX3->X3_ARQUIVO == "JA2")
	If X3Uso(SX3->X3_USADO) .And. (cNivel >= SX3->X3_NIVEL)
		M->&(SX3->X3_CAMPO) := JA2->(FieldGet( FieldPos(SX3->X3_CAMPO)))
	Endif
	SX3->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bCampo := {|nCPO| Field(nCPO) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe titulo para o aluno, folder "Financeiro". ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JA2")
dbSetOrder(1)    // JA2_FILIAL+JA2_NUMRA
dbSeek(xFilial("JA2")+cNumRA)
		
dbSelectArea("SE1")
dbSetOrder(2)    // E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
dbSeek(xFilial("SE1")+JA2->JA2_CLIENTD+JA2->JA2_LOJA)
While !Eof() .And. SE1->E1_FILIAL+SE1->E1_CLIENTE+SE1->E1_LOJA == ;
	xFilial("SE1")+JA2->JA2_CLIENT+JA2->JA2_LOJA
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o titulo esta dentro do ano letivo informado.    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Year(SE1->E1_EMISSAO) >= Val(cAnoDe) .And. ;
		Year(SE1->E1_EMISSAO) <= Val(cAnoAte)

		aAdd( aTitulo, { SE1->E1_PREFIXO, ;
		                  SE1->E1_NUM, ;
	    	              SE1->E1_PARCELA, ;
		    	          SE1->E1_EMISSAO, ;
		        	      SE1->E1_VENCTO, ;
		            	  SE1->E1_VALOR, ;
			              SE1->E1_BAIXA, ;
			              SE1->E1_SALDO, ;
			              SE1->E1_TIPO } ) 
	EndIf
	dbSkip()						
Enddo
dbSelectArea("SE1")
dbSetOrder(1)    // E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO

If Empty(aTitulo)
	aAdd(aTitulo, { Space(TamSx3("E1_PREFIXO")[1]),;
	                Space(TamSx3("E1_NUM")[1]),;
	                Space(TamSx3("E1_PARCELA")[1]),;
	                Ctod(Space(8)),;
	                Ctod(Space(8)),;
	                0.00,;
	                Ctod(Space(8)),;
	                0.00,;
	                Space(TamSx3("E1_TIPO")[1]) })
Endif

if(!lExistJI6) //nao utiliza componentes
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alimenta o aCols e aHeader do Folder de "Notas"      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCpoJBS := {}  // Array com os campos a serem apresentados no folder
	Aadd( aCpoJBS, "JBS_CODCUR" )
	Aadd( aCpoJBS, "JAH_DESC" )
	Aadd( aCpoJBS, "JBS_PERLET" )
	Aadd( aCpoJBS, "JBS_HABILI" )
	Aadd( aCpoJBS, "JDK_DESC" )
	Aadd( aCpoJBS, "JBS_TURMA" )
	Aadd( aCpoJBS, "JBS_CODDIS" )
	Aadd( aCpoJBS, "JAE_DESC" )
	Aadd( aCpoJBS, "JBS_MATPRF" )
	Aadd( aCpoJBS, "RA_NOME" )
	Aadd( aCpoJBS, "JBS_CODAVA" )
	Aadd( aCpoJBS, "JBQ_DESC" )
	Aadd( aCpoJBS, "JBS_NOTA" )
	Aadd( aCpoJBS, "JC7_SITUAC" )

	dbSelectArea("SX3")
	dbSetOrder(2)   // X3_CAMPO
	For nInd := 1 To Len(aCpoJBS)
	
		dbSeek(aCpoJBS[nInd])
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Para o campo JBS_NOTA, considera como se fosse caractere, pois nesta coluna       ³
		//³serao exibidas notas e conceitos. Para as notas, a conversao sera feita no momento³
		//³de adicionar o valor ao array.                                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if aCpoJBS[nInd] == "JBS_NOTA"
			aAdd( aHeaderF1, {	Alltrim(X3Titulo()),;
								AllTrim(X3_CAMPO),;
								"",;
								nTamNota,;
								0,;
								"",;
								X3_USADO,;
								"C",;
								X3_ARQUIVO } )
		else
			aAdd( aHeaderF1, {	Alltrim(X3Titulo()),;
								AllTrim(X3_CAMPO),;
								X3_PICTURE,;
								X3_TAMANHO,;
								X3_DECIMAL,;
								X3_VALID,;
								X3_USADO,;
								X3_TIPO,;
								X3_ARQUIVO } )
		endif
		aAdd( aDadosJBS, { AllTrim(X3_CAMPO), X3_CONTEXT } )
	Next
	
	dbSelectArea("SX3")
	dbSetOrder(1)
	
	JAH -> ( dbSetOrder(1) )   // JAH_FILIAL+JAH_CODIGO
	JAR -> ( dbSetOrder(1) )   // JAR_FILIAL+JAR_CODCUR+JAR_PERLET
	
	dbSelectArea("JBS")
	dbSetOrder(2)  // JBS_FILIAL+JBS_NUMRA
	dbSeek(xFilial("JBS")+cNumRA)
	While !Eof() .And. xFilial("JBS")+cNumRA == JBS->JBS_FILIAL+JBS->JBS_NUMRA
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o intervalo do periodo letivo selecionado.        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If JBS->JBS_PERLET < cPerDe .Or. JBS->JBS_PERLET > cPerAte
			dbSelectArea("JBS")
			dbSkip()
			Loop
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o intervalo do ano letivo selecionado.            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JAR -> ( dbSeek( xFilial("JAR")+JBS->JBS_CODCUR+JBS->JBS_PERLET+JBS->JBS_HABILI ) )
		If JAR->JAR_ANOLET < cAnoDe .Or. JAR->JAR_ANOLET > cAnoAte
			
			dbSelectArea("JBS")
			dbSkip()
			Loop
		EndIf
		
		JC7 -> ( dbSeek( xFilial("JC7")+cNumRA+JBS->JBS_CODCUR+JBS->JBS_PERLET+JBS->JBS_HABILI+JBS->JBS_TURMA+JBS->JBS_CODDIS ) )
		
		lOutCur := iif( !Empty(Posicione("JC7",6,xFilial("JC7")+JBS->JBS_CODCUR,"JC7_SITUAC") ),.T.,.F.)
		
		if lOutCur
		  JC7->( dbSetOrder(6) )
		  JC7->( dbSeek( xFilial("JC7")+JBS->JBS_CODCUR ) ) 
		      cOutPer  := PADR( JC7->JC7_OUTPER,  TamSx3("JC7_OUTPER")[1]  )
		      cOutHabi := PADR( JC7->JC7_OUTHABI, TamSx3("JC7_OUTHABI")[1] )
		      cOutTur  := PADR( JC7->JC7_OUTTUR,  TamSx3("JC7_OUTTUR")[1]  )
		      cDisc    := PADR( JBS->JBS_CODDIS,  TamSx3("JBS_CODDIS")[1]  )
		endif
		
		aAdd( aColsF1, Array(Len(aHeaderF1)+1))
		
		For nX := 1 to Len(aColsF1[1])-1
			If aDadosJBS[nX][1] == "JAH_DESC"
				aColsF1[Len(aColsF1)][nX] := Posicione("JAH",1,xFilial("JAH")+JBS->JBS_CODCUR,"JAH_DESC")
			ElseIf aDadosJBS[nX][1] == "JDK_DESC"
				aColsF1[Len(aColsF1)][nX] := Posicione("JDK",1,xFilial("JDK")+JBS->JBS_HABILI,"JDK_DESC")
			ElseIf aDadosJBS[nX][1] == "JAE_DESC"
				aColsF1[Len(aColsF1)][nX] := Posicione("JAE",1,xFilial("JAE")+JBS->JBS_CODDIS,"JAE_DESC")
			ElseIf aDadosJBS[nX][1] == "RA_NOME"
				aColsF1[Len(aColsF1)][nX] := Posicione("SRA",1,xFilial("SRA")+JBS->JBS_MATPRF,"RA_NOME")
			ElseIf aDadosJBS[nX][1] == "JBQ_DESC"
				aColsF1[Len(aColsF1)][nX] := Posicione("JBQ",3,xFilial("JBQ")+JBS->(JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_CODAVA),"JBQ_DESC")
			Elseif aDadosJBS[nX][1] == "JC7_SITUAC"
				if lOutCur
					aColsF1[Len(aColsF1)][nX] := Posicione("JC7",8,xFilial("JC7")+cNumRA+JBS->JBS_CODCUR+cOutPer+cOutHabi+cOutTur+cDisc,"JC7_SITUAC")
				else
					aColsF1[Len(aColsF1)][nX] := Posicione("JC7",1,xFilial("JC7")+cNumRA+JBS->(JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS),"JC7_SITUAC")
				endif
			ElseIf aDadosJBS[nX][1] == "JBS_NOTA"
				aColsF1[Len(aColsF1)][nX] := Iif(!Empty(JBS->JBS_CONCEI),JBS->JBS_CONCEI,Transform(JBS->JBS_NOTA,ACPicture("JBS_NOTA")))
			Else
				aColsF1[Len(aColsF1)][nX] := FieldGet( FieldPos(aDadosJBS[nX][1]) )
			Endif
		Next nX
		aColsF1[Len(aColsF1)][Len(aHeaderF1)+1] := .F.
		dbSkip()
	Enddo
	
	
	JBS -> ( dbSetOrder(2) )
	
	If Empty(aColsF1)
		aColsF1 := Array(1,Len(aHeaderF1)+1)
		For nX:=1 to Len(aHeaderF1)
			aColsF1[1][nX] := CriaVar(aHeaderF1[nX][2])
		Next nX
		aColsF1[1][Len(aHeaderF1)+1] := .F.
	Endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta o aCols e aHeader do Folder de "Documentos"           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSeek("JC6")
While !Eof() .And. (X3_ARQUIVO == "JC6")
	If X3Uso(X3_USADO) .And. cNivel >= X3_NIVEL
		aAdd( aHeaderF2, { Alltrim(X3Titulo()),;
		AllTrim(X3_CAMPO),;
		X3_PICTURE,;
		X3_TAMANHO,;
		X3_DECIMAL,;
		X3_VALID,;
		X3_USADO,;
		X3_TIPO,;
		X3_ARQUIVO } )

		aAdd( aDadosJC6, { AllTrim(X3_CAMPO), X3_CONTEXT } )
	Endif
	dbSkip()
Enddo

dbSelectArea("JC6")
dbSetOrder(1)   // JC6_FILIAL+JC6_NUMRA+JC6_ITEM+JC6_CODCUR+JC6_DOC

dbSeek(xFilial("JC6")+cNumRA)
While !Eof() .And. xFilial("JC6")+cNumRA == JC6->JC6_FILIAL+JC6->JC6_NUMRA
	aAdd( aColsF2, Array(Len(aHeaderF2)+1) )
	For nX := 1 To Len(aColsF2[1])-1
		If aDadosJC6[nX][1] == "JC6_DCURSO"
			aColsF2[Len(aColsF2)][nX] := Posicione("JAR",1,xFilial("JAR")+JC6->JC6_CODCUR,"JAR_DPERLE")
		ElseIf aDadosJC6[nX][1] == "JC6_DDOC"
			aColsF2[Len(aColsF2)][nX] := PadR(Tabela("F0",JC6->JC6_DOC,.F.),TamSx3("JC6_DDOC")[1])
		Else
			aColsF2[Len(aColsF2)][nX] := FieldGet( FieldPos(aDadosJC6[nX][1]) )
		Endif
	Next nX
	aColsF2[Len(aColsF2)][Len(aHeaderF2)+1] := .F.
	dbSkip()
Enddo

If Empty(aColsF2)
	aColsF2 := Array(1,Len(aHeaderF2)+1)	
	For nX:=1 to Len(aHeaderF2)
		aColsF2[1][nX] := CriaVar(aHeaderF2[nX][2])
	Next nX
	aColsF2[1][Len(aHeaderF2)+1] := .F.
Endif

If lExistJH5
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alimenta o aCols e aHeader do Folder de "Trabalho de Conclusao"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX3")
	dbSeek("JH5")
	While !Eof() .And. (X3_ARQUIVO == "JH5")
		If !(Alltrim(X3_CAMPO) $ "JH5_NUMRA") .And. X3Uso(X3_USADO) .And. cNivel >= X3_NIVEL
			aAdd( aHeaderF4, { Alltrim(X3Titulo()),;
			AllTrim(X3_CAMPO),;
			X3_PICTURE,;
			X3_TAMANHO,;
			X3_DECIMAL,;
			X3_VALID,;
			X3_USADO,;
			X3_TIPO,;
			X3_ARQUIVO } )
	
			aAdd( aDadosJH5, { AllTrim(X3_CAMPO), X3_CONTEXT } )
		Endif
		dbSkip()
	Enddo
	
	dbSelectArea("JH5")
	dbSetOrder(1)   // JH5_FILIAL+JH5_NUMRA+JH5_ITEM+JH5_CODCUR+JH5_CODDIS
	
	dbSeek(xFilial("JH5")+cNumRA)
	While !Eof() .And. xFilial("JH5")+cNumRA == JH5->JH5_FILIAL+JH5->JH5_NUMRA
		aAdd( aColsF4, Array(Len(aHeaderF4)+1) )
		For nX := 1 To Len(aColsF4[1])-1
			//**************************
			If AllTrim(aHeaderF4[nX][2]) == "JH5_DESCUR" 
				aColsF4[Len(aColsF4)][nX] := Posicione("JAH",1,xFilial("JAH")+JH5->JH5_CODCUR,"JAH_DESC")
			elseif AllTrim(aHeaderF4[nX][2]) == "JH5_DESDIS" 
				aColsF4[Len(aColsF4)][nX] := Posicione("JAE",1,xFilial("JAE")+JH5->JH5_CODDIS,"JAE_DESC")			        
			else                                            
			    aColsF4[Len(aColsF4)][nX] := FieldGet( FieldPos(aDadosJH5[nX][1]) )
			EndIf
			//**************************
			//			aColsF4[Len(aColsF4)][nX] := FieldGet( FieldPos(aDadosJH5[nX][1]) )
			//		Endif
		Next nX
		aColsF4[Len(aColsF4)][Len(aHeaderF4)+1] := .F.
		dbSkip()
	Enddo
	
	If Empty(aColsF4)
		aColsF4 := Array(1,Len(aHeaderF4)+1)	
		For nX:=1 to Len(aHeaderF4)
			aColsF4[1][nX] := CriaVar(aHeaderF4[nX][2])
		Next nX
		aColsF4[1][Len(aHeaderF4)+1] := .F.
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta o aCols e aHeader do Folder de "Faltas"      	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoJCH := {}  // Array com os campos a serem apresentados no folder
Aadd( aCpoJCH, "JCH_CODCUR" )
Aadd( aCpoJCH, "JAH_DESC" )
Aadd( aCpoJCH, "JCH_PERLET" )
Aadd( aCpoJCH, "JCH_HABILI" )
Aadd( aCpoJCH, "JDK_DESC" )
Aadd( aCpoJCH, "JCH_TURMA" )
Aadd( aCpoJCH, "JCH_DISCIP" )
Aadd( aCpoJCH, "JAE_DESC" )
Aadd( aCpoJCH, "JCH_QTD" )      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abono de Faltas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if JCH->( FieldPos("JCH_ABNQTD") ) > 0    
	Aadd( aCpoJCH, "JCH_ABNQTD" ) 
endif

dbSelectArea("SX3")
dbSetOrder(2)   // X3_CAMPO

For nInd := 1 To Len(aCpoJCH)


   	dbSeek(aCpoJCH[nInd])
	   aAdd( aHeaderF3, { 	Alltrim(X3Titulo()),;
		  					AllTrim(X3_CAMPO),;
							X3_PICTURE,;
					   		X3_TAMANHO,;
							X3_DECIMAL,;
							X3_VALID,;
							X3_USADO,;
							X3_TIPO,;
							X3_ARQUIVO } )
		 
	   aAdd( aDadosJCH, { AllTrim(X3_CAMPO), X3_CONTEXT } )
  
Next

dbSelectArea("SX3")
dbSetOrder(1)

JAH -> ( dbSetOrder(1) )   // JAH_FILIAL+JAH_CODIGO

dbSelectArea("JCH")
dbSetOrder(1)  // JBS_FILIAL+JBS_NUMRA
dbSeek(xFilial("JCH")+cNumRA)
While !Eof() .And. xFilial("JCH")+cNumRA == JCH->JCH_FILIAL+JCH->JCH_NUMRA
    nAux := 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o intervalo do periodo letivo selecionado.        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If JCH->JCH_PERLET < cPerDe .Or. JCH->JCH_PERLET > cPerAte
		dbSelectArea("JCH")
		dbSkip()
		Loop
	EndIf
   cCurso  := JCH->JCH_CODCUR
   cPerlet := JCH->JCH_PERLET
   cHabilitacao := JCH->JCH_HABILI
   cTurma  := JCH->JCH_TURMA
   cDiscip := JCH->JCH_DISCIP
   nFaltas := 0
   nAbono  := 0
	While xFilial("JCH")+cNumRA+cCurso+cPerlet+cHabilitacao+cTurma+cDiscip == JCH->JCH_FILIAL+JCH->JCH_NUMRA+JCH->JCH_CODCUR+JCH->JCH_PERLET+JCH->JCH_HABILI+JCH->JCH_TURMA+JCH->JCH_DISCIP .and. ! JCH->(eof())
       	If ! JCH->JCH_TIPO == "2"
			nFaltas += JCH->JCH_QTD
			if JCH->( FieldPos("JCH_ABNQTD") ) > 0
				nAbono += JCH->JCH_ABNQTD
			endif
		EndIf
		JCH->(DbSkip())
	Enddo
		JCH->(DbSkip(-1))		
		
			aAdd( aColsF3, Array(Len(aHeaderF3)+1))			

		For nX := 1 to Len(aColsF3[1])-1
			If aDadosJCH[nX][1] == "JAH_DESC"
				aColsF3[Len(aColsF3)][nX] := Posicione("JAH",1,xFilial("JAH")+JCH->JCH_CODCUR,"JAH_DESC")
			ElseIf aDadosJCH[nX][1] == "JDK_DESC"
				aColsF3[Len(aColsF3)][nX] := Posicione("JDK",1,xFilial("JDK")+JCH->JCH_HABILI,"JDK_DESC")
			ElseIf aDadosJCH[nX][1] == "JAE_DESC"
				aColsF3[Len(aColsF3)][nX] := Posicione("JAE",1,xFilial("JAE")+JCH->JCH_DISCIP,"JAE_DESC")
			ElseIf aDadosJCH[nX][1] == "JCH_QTD"
				aColsF3[Len(aColsF3)][nX] := nFaltas
			ElseIf aDadosJCH[nX][1] == "JCH_ABNQTD"
				aColsF3[Len(aColsF3)][nX] := nAbono
			Else		
				aColsF3[Len(aColsF3)][nX] := FieldGet( FieldPos(aDadosJCH[nX][1]) )
			Endif
		Next nX
		
		aColsF3[Len(aColsF3)][Len(aHeaderF3)+1] := .F.
 	
 	
		JCH->(DbSkip())
  	
  	
	
Enddo

JCH -> ( dbSetOrder(1) )

If Empty(aColsF3)
	aColsF3 := Array(1,Len(aHeaderF3)+1)
	For nX:=1 to Len(aHeaderF3)
		aColsF3[1][nX] := CriaVar(aHeaderF3[nX][2])
	Next nX
	aColsF3[1][Len(aHeaderF3)+1] := .F.
Endif                   

if(lExistJI6) //utiliza componentes

	dbSelectArea("SX3")
	dbSeek("JI6")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera o aHeader para os campos da GetDados de Componenentes JI6 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !Eof() .And. (X3_ARQUIVO == "JI6")
	
		If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL .or. x3_campo == "JI6_CODCUR"
	
			Aadd(aHeaderF5,{ alltrim( X3Titulo() )	,;
			X3_CAMPO	,;
			X3_PICTURE	,;
			X3_TAMANHO	,;
			X3_DECIMAL	,;
			X3_VALID	,;
			X3_USADO	,;
			X3_TIPO		,;
			X3_ARQUIVO	,;
			X3_CONTEXT } )
	
		EndIf
	
		SX3->( dbSkip() )
	
	Enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Varre tabela para alimentar o aColsF5 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JI6")			// Aluno x Comp. x Curso Vigente
	JI6->( dbSetOrder( 1 ) )	// Ordem: JI6_FILIAL+JI6_NUMRA+JI6_CODCUR+JI6_COMP
	
	if JI6->( dbSeek(xFilial("JI6")+cNumRA,.t.) )
		While !Eof() .And. xFilial("JI6")+cNumRA == JI6->JI6_FILIAL+JI6->JI6_NUMRA
		//While JI6->( !eof() .and. JI6->JI6_FILIAL+JI6->JI6_NUMRA+JI6->JI6_CODCUR == xFilial("JI6")+M->JA2_NUMRA+cCurso )
	
			aAdd( aColsF5, Array( Len(aHeaderF5)+1 ) )
	
			For nInd := 1 To Len(aHeaderF5)
	
				if aHeaderF5[nInd,10] == "V"
	   				aColsF5[Len(aColsF5),nInd] := CriaVar( Alltrim(aHeaderF5[nInd,2]) )
	  			else
					aColsF5[Len(aColsF5),nInd] := JI6->( FieldGet(FieldPos(Alltrim(aHeaderF5[nInd,2]))) )
	   			endif
	
			Next nInd
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atribui .F. para a coluna que determina se alinha do aColsF5 esta deletada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aColsF5[Len(aColsF5),Len(aHeaderF5)+1] := .F.
	
			JI6->( DbSkip() )
		End
	
	Else
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria um linha do aColsF5 em branco³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd( aColsF5, Array( Len(aHeaderF5)+1 ) )  
	
		For nInd := 1 To Len(aHeaderF5)
	       	
	        	aColsF5[Len(aColsF5),nInd] := CriaVar( Alltrim(aHeaderF5[nInd,2]) )
			
		Next nInd
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atribui .F. para a coluna que determina se alinha do aColsF5 esta deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 	aColsF5[Len(aColsF5)][Len(aHeaderF5)+1] := .F. 
	 	
	Endif 
	aCols := aColsF5
	aHeader := aHeaderF5
endif

if(!lExistJI6) //não utiliza componentes
	aAdd( aButtons, { 'PROJETPMS', { || ACC010Atv() }, STR0020 , STR0025 } )	// Notas das atividades. - Nota At.
else
	aAdd( aButtons, { 'PROJETPMS', { || ACC010Nota() }, STR0006 , STR0006 } )	// Notas - Notas
	aAdd( aButtons, { 'PROJETPMS', { || ACC010Fal() }, STR0019 , STR0019 } )	// Faltas - Faltas
	if(lExistJII)
		aAdd( aButtons, { 'PROJETPMS', { || ACC010Ati() }, STR0068 , STR0067 } )	// "Atv.Curriculares" ### "Atv.Cur."
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para adicionar botoes na enchoice.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "ACC010But" )
	aButtons := aClone( ExecBlock( "ACC010But",.F., .F., { aButtons } ) )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta tela de entrada                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] OF oMainWnd PIXEL

oEnch := MsMGet():New("JA2", Recno(), nOpc, , , , , aPosObj[1], , 3, , , , , , .T. )

If lHistFin .Or. lHistNot .Or. lHistDoc .Or. lHistFal .Or. lHistTrab
	oFolder := TFolder():New(aPosObj[2,1],aPosObj[2,2],aTitles,{},oDlg,,,, .T., .F.,aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1],)

	oFolder:bSetOption := ( {|nNewOption| AcC010Opti( nNewOption ) })
	If lExistJH5
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Dados do quinto folder - "Trabalhos de Conclusao  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nDlgTrab != 0
			aHeader := aClone(aHeaderF4)
			aCols := aClone(aColsF4)
			oGetF4 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, , , , .T., , , , , , , , , oFolder:aDialogs[nDlgTrab] )
			oGetF4:oBrowse:lColDrag := .T.
		EndIf
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do quarto folder - "Faltas"               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nDlgFal != 0
		aHeader := aClone(aHeaderF3)
		aCols := aClone(aColsF3)
		oGetF3 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, , , , .T., , , , , , , , , oFolder:aDialogs[nDlgFal] )
		oGetF3:oBrowse:lColDrag := .T.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do terceiro folder - "Documentos"            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nDlgDoc != 0
		aHeader := aClone(aHeaderF2)
		aCols := aClone(aColsF2)
		oGetF2 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, , , , .T., , , , , , , , , oFolder:aDialogs[nDlgDoc] )
		oGetF2:oBrowse:lColDrag := .T.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dados do quinto folder - "Componentes             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nDlgHis != 0 .and. lExistJI6
		aHeader := aClone(aHeaderF5)
		aCols := aClone(aColsF5)
		oGetF5 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, , , , .T., , , , , , , , , oFolder:aDialogs[nDlgHis] )
		oGetF5:oBrowse:lColDrag := .T.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do segundo folder - "Notas"               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nDlgNot != 0
		aHeader := aClone(aHeaderF1)
		aCols := aClone(aColsF1)
		oGetF1 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, , , , .T., , , , , , , , , oFolder:aDialogs[nDlgNot] )
		oGetF1:oBrowse:lColDrag := .T.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do primeiro folder - "Financeiro" ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nDlgFin != 0
		aListColumns := {}
		Aadd( aListColumns, OemToAnsi(STR0008) )   //"Prefixo"
		Aadd( aListColumns, OemToAnsi(STR0009) )   //"Numero"
		Aadd( aListColumns, OemToAnsi(STR0010) )   //"Parc."
		Aadd( aListColumns, OemToAnsi(STR0011) )   //"Emissao"
		Aadd( aListColumns, OemToAnsi(STR0012) )   //"Vencto."
		Aadd( aListColumns, OemToAnsi(STR0013) )   //"Valor"
		Aadd( aListColumns, OemToAnsi(STR0014) )   //"Dt.Baixa"
		Aadd( aListColumns, OemToAnsi(STR0015) )   //"Saldo"
		Aadd( aListColumns, OemToAnsi(STR0016) )   //"Status"
		oList := TWBrowse():New( 2, 2, aPosObj[2,4]-10, aPosObj[2,3]-aPosObj[2,1]-17,,aListColumns,{35,35,20,35,60,40},oFolder:aDialogs[nDlgFin],,,,,,,,,,,,.F.,,.T.,,.F.,,, ) 

		oList:lAutoEdit	:= .F.
		oList:SetArray(aTitulo)
		oList:bLine := { || AcC010FLin( aTitulo,oList ) }
	EndIf

EndIf

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg, {||nOpc:=1,oDlg:End()}, {||oDlg:End()},, aButtons)

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACC010Opti³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 26/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica a mudanca dos folders para identificar qual aCols ³±±
±±³          ³ deve ser utilizado.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ACC010Opti( ExpN1 )                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 := Retorno da funcao (.T. ou .F.)                    ³±±
±±³          ³ ExpN1 := Determina o folder 1 - responsaveis / 2 - bolsas  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAC010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcC010Opti( nNewOption )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Desabilita os controles ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If oFolder:nOption == nDlgNot
	//aColsF1 	   := aClone(aCols)
	//aHeaderF1 	:= aClone(aHeader)
	nLinhaF1	   := n
	oGetF1:oBrowse:lDisablePaint := .T.
ElseIf oFolder:nOption == nDlgDoc
//	aColsF2 	   := aClone(aCols)
//	aHeaderF2 	:= aClone(aHeader)
	nLinhaF2 	:= n
	oGetF2:oBrowse:lDisablePaint := .T.
ElseIf oFolder:nOption == nDlgFal
//	aColsF3 	   := aClone(aCols)
//	aHeaderF3 	:= aClone(aHeader)
	nLinhaF3 	:= n
	oGetF3:oBrowse:lDisablePaint := .T.
ElseIf oFolder:nOption == nDlgTrab
    If lExistJH5
//		aColsF4 	   := aClone(aCols)
//		aHeaderF4 	:= aClone(aHeader)
		nLinhaF4 	:= n
		oGetF4:oBrowse:lDisablePaint := .T.
	Endif
ElseIf oFolder:nOption == nDlgHis .and. lExistJI6
//	aColsF5 	:= aClone(aCols)
//	aHeaderF5 	:= aClone(aHeader)
	nLinhaF5 	:= n
	oGetF5:oBrowse:lDisablePaint := .T.
Endif

If nNewOption == nDlgNot
	aCols 		:= aClone(aColsF1)
	aHeader 	:= aClone(aHeaderF1)
	n 			:= nLinhaF1
	oGetF1:oBrowse:lDisablePaint := .F.
	oGetF1:ForceRefresh()
ElseIf nNewOption == nDlgDoc
	aCols 		:= aClone(aColsF2)
	aHeader		:= aClone(aHeaderF2)
	n 			:= nLinhaF2
	oGetF2:oBrowse:lDisablePaint := .F.
	oGetF2:ForceRefresh()
ElseIf nNewOption == nDlgFal
	aCols 		:= aClone(aColsF3)
	aHeader		:= aClone(aHeaderF3)
	n 			:= nLinhaF3
	oGetF3:oBrowse:lDisablePaint := .F.
	oGetF3:ForceRefresh()
ElseIf nNewOption == nDlgTrab
	If lExistJH5
		aCols 		:= aClone(aColsF4)
		aHeader		:= aClone(aHeaderF4)
		n 			:= nLinhaF4
		oGetF4:oBrowse:lDisablePaint := .F.
		oGetF4:ForceRefresh()
	Endif
ElseIf nNewOption == nDlgHis .and. lExistJI6
	aCols 		:= aClone(aColsF5)
	aHeader		:= aClone(aHeaderF5)
	n 			:= nLinhaF5
	oGetF5:oBrowse:lDisablePaint := .F.
	oGetF5:ForceRefresh()
Endif
nEstou := nNewOption

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACC010FLin³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 26/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza a linha do ListBox dos Titulos no folder "Finan-  ³±±
±±³          ³ ceiro".                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := ACC010FLin( ExpA2, ExpO1 )                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 := Retorno da funcao com os titulos.                 ³±±
±±³          ³ ExpA2 := Contem os titulos do listbox.                     ³±±
±±³          ³ ExpO1 := objeto ListBox.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAC010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcC010FLin( aTitulo, oList )
Local aRet := {aTitulo[oList:nAt,1],;
				aTitulo[oList:nAt,2],;
				aTitulo[oList:nAt,3],;
				aTitulo[oList:nAt,4],;
				aTitulo[oList:nAt,5],;
				TransForm(aTitulo[oList:nAt,6],PesqPict("SE1","E1_VALOR")),;
				aTitulo[oList:nAt,7],;
				TransForm(aTitulo[oList:nAt,8],PesqPict("SE1","E1_SALDO")),;
		    	If(aTitulo[oList:nAt,8]>0,STR0017,Iif(!Empty(aTitulo[oList:nAt,1]),STR0018,"")) }	//"Aberto"###"Baixado"
		    	
//    			If(!Empty(aTitulo[oList:nAt,8]),STR0017,Iif(!Empty(aTitulo[oList:nAt,1]),STR0018,"")) }	//"Aberto"###"Baixado"
Return aRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ WEBCAlu  ³ Autor ³ Mauro C. PichiliAni   ³ Data ³ 15/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna um array com todos os campos/valores do alias JA2  ³±±
±±³          ³                                                            ³±±       
±±³          ³ 															  ³±±
±±³          ³  														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ aDat:= WCADALU(cNumRa)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aDat= Array multidimentsional de retorno dos dados do aluno|±±
±±³ 		 ³      1§ Posicao: Nome do campo ( SX3->X3_CAMPO )           ³±±
±±³ 		 ³      2§ Posicao: Conteudo do campo                         ³±±
±±³ 		 ³      3§ Posicao:  X3_CONTEXT                               ³±±
±±³ 		 ³ cNumRa =   Numero do RA do Aluno                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP e WEB                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function WEBCAlu(cNumRa)

Local aRet:= {}

JA2->(dbSetOrder(1))   // JA2_FILIAL+JA2_NUMRA
If ! JA2->(dbSeek(xFilial("JA2")+cNumRA))
	Return {}  //"Este RA nao esta cadastrado."
EndIf

SX3->(dbSetOrder(1))
SX3->(dbSeek("JA2"))

While !SX3->(Eof()) .And. (SX3->X3_ARQUIVO == "JA2")
	If X3Uso(SX3->X3_USADO) .And. (cNivel >= SX3->X3_NIVEL)
		if SX3->X3_CONTEXT <> "V"
			JA2->( aAdd( aRet, { SX3->X3_CAMPO, FieldGet( FieldPos(SX3->X3_CAMPO) ), SX3->X3_CONTEXT } ) )
		else
			JA2->( aAdd( aRet, { SX3->X3_CAMPO, CriaVar( SX3->X3_CAMPO ), SX3->X3_CONTEXT } ) )
		endif
	Endif
	SX3->(dbSkip())
Enddo
          
nPosNacion := aScan( aRet, { |x| Alltrim(x[1])=="JA2_NACION" } )
cNaci := Tabela("34",aRet[nPosNacion][2],.F.)
aRet[nPosNacion][2]:=cNaci


Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACC010Atv³ Autor ³ Rafael Rodrigues      ³ Data ³ 03/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe as Notas das atividades do aluno.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACC010Atv()
local aAtivs	:= {}
local cCodCur	:= GDFieldGet("JBS_CODCUR")
local cPerLet	:= GDFieldGet("JBS_PERLET")
local cHabilitacao := GDFieldGet("JBS_HABILI")
local cTurma	:= GDFieldGet("JBS_TURMA")
local cCodDis	:= GDFieldGet("JBS_CODDIS")
local cCodAva	:= GDFieldGet("JBS_CODAVA")

if oFolder:nOption <> nDlgNot
	Aviso( STR0021, STR0022, {"Ok"} )
	Return
endif

if Posicione( "JAS", 2, xFilial("JAS")+cCodCur+cPerLet+cHabilitacao+cCodDis, "JAS_TIPNOT" ) <> "3"
	Aviso( STR0023, STR0024, {"Ok"} )
	Return
endif

JDC->( dbSetOrder(1) )	//JDC_FILIAL+JDC_CODCUR+JDC_PERLET+JDC_TURMA+JDC_CODDIS+JDC_CODAVA+JDC_ATIVID+JDC_NUMRA
JDC->( dbSeek( xFilial("JDC") + cCodCur+cPerlet+cHabilitacao+cTurma+cCodDis+cCodAva ) )

while !JDC->( eof() ) .and. JDC->( JDC_FILIAL+JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS+JDC_CODAVA ) == xFilial("JDC") + cCodCur+cPerlet+cHabilitacao+cTurma+cCodDis+cCodAva

	if JDC->JDC_NUMRA <> M->JA2_NUMRA
		JDC->( dbSkip() )
		loop
	endif

	aAdd( aAtivs, {	JDC->JDC_ATIVID,;
					Posicione("JDA",1,xFilial("JDA")+JDC->( JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS+JDC_CODAVA+JDC_ATIVID ), "JDA_DESC"),;
					Iif(!Empty(JDC->JDC_CONCEI),JDC->JDC_CONCEI,JDC->JDC_NOTA),	;
					Posicione("JDA",1,xFilial("JDA")+JDC->( JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS+JDC_CODAVA+JDC_ATIVID ), "JDA_PESO")} )

	JDC->( dbSkip() )

end
	
if Empty(aAtivs)
	aAtivs := {{"", "", "", ""}}
endif

DEFINE MSDIALOG oDlgOpcao TITLE STR0020 FROM 00,00 TO 250,700 PIXEL  // "Notas das Atividades"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a ListBox com as opcoes de curso.                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		@ 15,05 LISTBOX oListOpcao Fields HEADER "Atividade","Descrição","Nota","Peso" SIZE 340,100 NOSCROLL OF oDlgOpcao PIXEL

		oListOpcao:SetArray(aAtivs)
		oListOpcao:bLine := { || {	aAtivs[oListOpcao:nAt,01],;
									aAtivs[oListOpcao:nAt,02],;
									aAtivs[oListOpcao:nAt,03],;
									aAtivs[oListOpcao:nAt,04] }}

ACTIVATE MSDIALOG oDlgOpcao ON INIT EnchoiceBar(oDlgOpcao, { || oDlgOpcao:End()}, { || oDlgOpcao:End() }) CENTER

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACC010Nota³ Autor ³ Aline Correa do Vale  ³ Data ³ 08/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe as Notas das atividades do aluno.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACC010Nota()
local aNotas	:= {}
local cPerLet
local cHabilitacao
local cTurma
local cNumRa 	:= mv_par01
local cComp		:= GDFieldGet("JI6_COMP")
local cCodCur	:= GDFieldGet("JI6_CODCUR")
local cCodDis

if oFolder:nOption <> nDlgHis
	Aviso( STR0023, STR0073, {"Ok"} )
	Return
endif
JI3->(dbSetOrder(2))
JI3->(msSeek(xFilial("JI3")+cCodCur+cComp))
cPerLet := JI3->JI3_PERLET
cHabilitacao := JI3->JI3_HABILI
JC7->( dbSetOrder(12) )
JC7->(msSeek(xFilial("JC7")+cNumRa+cCodCur+cPerLet+cHabilitacao))
cTurma := JC7->JC7_TURMA

JBS->( dbSetOrder(2) ) //JBS_FILIAL+JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA
JAS->( dbSetOrder(7) ) //JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_COMP+JAS_CODDIS
JAS->(msSeek(xFilial("JAS")+cCodCur+cPerLet+cComp)) //JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_COMP+JAS_CODDIS
while xFilial("JAS")+cCodCur+cPerLet+cComp == JAS->(JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_COMP) .and. JAS->(!eof())
	cCodDis := JAS->JAS_CODDIS
	JBS->( dbSeek( xFilial("JBS") + cNumRa+ cCodCur+cPerlet+cHabilitacao+cTurma+cCodDis ) )
	
	while !JBS->( eof() ) .and. JBS->( JBS_FILIAL+JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS ) == xFilial("JBS") + cNumRa+cCodCur+cPerlet+cHabilitacao+cTurma+cCodDis
	
		aAdd( aNotas, {	JBS->JBS_CODDIS,;
						AllTrim(Posicione("JAE",1,xFilial("JAE")+JBS->JBS_CODDIS, "JAE_DESC")),;
						JBS->JBS_CODAVA,;
						AllTrim(Posicione("JBQ",3,xFilial("JBQ")+JBS->( JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_CODAVA ), "JBQ_DESC")),;
						Iif(!Empty(JBS->JBS_CONCEI),JBS->JBS_CONCEI,JBS->JBS_NOTA),;
						Posicione("JBQ",3,xFilial("JBQ")+JBS->( JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_CODAVA ), "JBQ_PESO")} )
	
		JBS->( dbSkip() )
	
	end
	JAS->( dbSkip() )
enddo
	
if Empty(aNotas)
	aNotas := {{"", "", "", "", "", ""}}
endif

DEFINE MSDIALOG oDlgOpcao TITLE STR0094 FROM 00,00 TO 250,700 PIXEL  //"Notas das Avaliações"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a ListBox com as opcoes de curso.                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		@ 15,05 LISTBOX oListOpcao Fields HEADER STR0064, STR0065, STR0095, STR0065, STR0006, STR0066 SIZE 340,100 NOSCROLL OF oDlgOpcao PIXEL //"Disciplina","Descrição","Avaliação","Descrição","Notas","Peso"

		oListOpcao:SetArray(aNotas)
		oListOpcao:bLine := { || {	aNotas[oListOpcao:nAt,01],; //"Disciplina"
									aNotas[oListOpcao:nAt,02],; //"Descrição"
									aNotas[oListOpcao:nAt,03],; //"Avaliação"
									aNotas[oListOpcao:nAt,04],; //"Descrição"
									aNotas[oListOpcao:nAt,05],; //"Notas"
									aNotas[oListOpcao:nAt,06] }}//"Peso"

ACTIVATE MSDIALOG oDlgOpcao ON INIT EnchoiceBar(oDlgOpcao, { || oDlgOpcao:End()}, { || oDlgOpcao:End() }) CENTER

Return 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |ACC010Dis ºAutor  ³Alberto Deviciente  º Data ³  21/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Visualiza toda a grade curricular do aluno                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Painel do Aluno                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACC010Dis(cRa,cCurVig,cPerletivo,cHabilitacao,cTurmas,lVisualiza)

Local aArea	  		:= GetArea()
Local cCpoVar 		:= "JBE_NUMRA|JBE_CODCUR|JBE_PERLET|JBE_HABILI|JBE_TURMA"	// Campos para criacao de variaveis de memoria
Local aExibe  		:= {"JBE_CODCUR","JBE_DCURSO","JBE_PERLET","JBE_TURMA","JBE_HABILI","JBE_DHABIL"}  // Campos exibidos na Enchoice()
Local aAltera 		:= {""}				// Campo editavel da Enchoice()
Local nOpca   		:= 0  								// Recebe o valor de saida da DIALOG - Quando "1"
Local nOpc	  		:= 3  
Local lRet          := .T.
Local cAlias  		:= "JBE"
Local nReg    		:= 0
Local cArqTrb 		:= CriaTrab(,.F.)
Local cQuery  		:= ""
Local aRecJBE 		:= {}
Local aAreaAnt   	:= GetArea()
Local aSize        	:= MsAdvSize( .T. )
Local aPosEnch      := {}
Local aObjects     	:= {}
Local aInfo        	:= {}
Local aPosGetD    	:= {}
Local aPosObj		:= {}
Local aButtons 		:= {}
Local cNome 		:= Posicione( "JA2", 1, xFilial( "JA2" ) + cRa, "JA2_NOME" )     //Nome do aluno
Local cCurPad		:= Posicione( "JAH", 1, xFilial( "JAH" ) + cCurVig, "JAH_CURSO" ) //Cod. Curso Padrao
Local cDescCurPad  	:= Posicione( "JAF", 1, xFilial( "JAF" ) + cCurPad, "JAF_DESC" ) //Descr. Curso padrao
Local cVerCurPad  	:= Posicione( "JAF", 1, xFilial( "JAF" ) + cCurPad, "JAF_VERSAO" ) //Versao do Curso padrao
Local cDescCurVig  	:= Posicione( "JAH", 1, xFilial( "JAH" ) + cCurVig, "JAH_DESC" ) //Descr. do Curso Vigente
Local nFaltas 		:= 0
Local cSituac 		:= "" //Armazena a situacao do aluno na Disciplina
Local cDSituac 		:= "" //Armazena a descricao da situacao do aluno na Disciplina
local cSitDisc 		:= "" //Armazena a situacao da disciplina
Local cDSitDisc 	:= "" //Armazena a descricao da situacao da disciplina
Local nCount      	:= 0
Local lMatriculado	:= Space( TamSX3( "JC7_NUMRA" )[1] ) <> Posicione("JC7",13,xFilial("JC7")+cRa,"JC7_NUMRA")
Local aRecJBE2      := {}
Local cNumRa        := ""
Local cCodCur		:= "" 
Local cMarca        := GetMark()   
Local cArqTR3       := ""    
Local cInd1TR3      := "" 
Local lDispenJCO    := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos do Arquivo de Trabalho de Aproveitamento de Estudo      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCampoTR3 := { 	{ "TR3_OK"    , "C",  2						, 0							},;
						{ "TR3_CODCUR", "C",  6						, 0							},;
						{ "TR3_DCURSO", "C",  30					, 0							},;
						{ "TR3_PERLET", "C",  2						, 0							},;
						{ "TR3_HABILI", "C",  TamSX3("JC7_HABILI")[1], 0							},;
						{ "TR3_TURMA" , "C",  TamSX3("JC7_TURMA")[1] , 0							},;
						{ "TR3_DISCIP", "C",  TamSX3("JAE_CODIGO")[1], 0 						},;
						{ "TR3_DDISCI", "C",  TamSX3("JAE_DESC")[1]	, 0 						},;
						{ "TR3_MEDFIM", "N",  TamSX3("JCO_MEDFIM")[1], TamSX3("JCO_MEDFIM")[2] 	},;
						{ "TR3_MEDCON", "C",  TamSX3("JCO_MEDCON")[1], 0 						},;
						{ "TR3_DESMCO", "C",  TamSX3("JCO_DESMCO")[1], 0 						},;
						{ "TR3_CODINS", "C",  6						, 0 						},;
						{ "TR3_NOMINS", "C", 40						, 0 						},;
						{ "TR3_TIPCUR", "C",  3						, 0							},;
						{ "TR3_DTIPCU", "C", 30						, 0							},;
						{ "TR3_MEMO1" , "C",  6						, 0							},;
						{ "TR3_OUTCUR", "C",  TamSX3("JC7_OUTCUR")[1], 0							},; 
						{ "TR3_DOUTCU", "C",  30					, 0							},;
						{ "TR3_OUTPER", "C",  TamSX3("JC7_OUTPER")[1], 0							},;
						{ "TR3_OUTHAB", "C",  TamSX3("JC7_OUTHAB")[1], 0 },;
						{ "TR3_OUTTUR", "C",  TamSX3("JC7_OUTTUR")[1], 0 },;
						{ "TR3_ANOINS", "C",  TamSX3("JC7_ANOINS")[1], 0 } }
//Variaveis Private
Private cDiciplC 	:= ""
Private aDadosCurso := {}
Private aCurric 	:= {}
Private oDlgCur
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica quais Disciplinas sofreram alterações³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aDiscipAlt := {} //cDisciplin

Default lVisualiza := .F.

if Empty(cRa) 
	Aviso(STR0086,STR0087,{"OK"})  //"Aviso"###"Campo RA de preenchimento obrigatório !"
	Return
endif

if !lMatriculado //Verifica se o aluno ja foi matriculado
	Aviso(STR0026, STR0027, {"Ok"})
	Return Nil
endif 

if Select("TR3") > 0 
	DbSelectArea("TR3")
	dbCloseArea()
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o Arquivo de Trabalho de Aproveitamento de Estudo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTR3 := CriaTrab(aCampoTR3, .T.)
dbUseArea(.T.,,cArqTR3,"TR3",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o Indice 1 do Arquivo de Aproveitamento de Estudo.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cInd1TR3 := CriaTrab(Nil, .F.)
IndRegua("TR3",cInd1TR3,"TR3_PERLET+TR3_HABILI+TR3_DISCIP",,,"Indexando Arquivo de Trabalho")
dbClearIndex()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre os indices do Arquivo de Trabalho. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSetIndex(cInd1TR3 + OrdBagExt())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query para retornar as disciplinas que o aluno esta cursando ou ja cursou³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT "
cQuery += "DISTINCT JAR_ANOLET TRB1_ANOLET, "
cQuery += "JAR_PERIOD TRB1_PERIOD, "
cQuery += "JC7_PERLET TRB1_PERLET, "
cQuery += "JC7_DISCIP TRB1_CODDIS, "
cQuery += "JAE_DESC TRB1_DESCDIS, "
cQuery += "JAE_CARGA TRB1_CARGA, "
cQuery += "JC7_MEDFIM TRB1_MEDFIM, "
cQuery += "JC7_SITUAC TRB1_SITUAC, "
cQuery += "JC7_SITDIS TRB1_SITDIS, "
cQuery += "JC7_HABILI TRB1_HABILI, "
cQuery += "JC7_TURMA  TRB1_TURMA "
cQuery += "FROM "
cQuery += RetSQLName("JC7")+" JC7, "
cQuery += RetSQLName("JAE")+" JAE, "
cQuery += RetSQLName("JAR")+" JAR "
cQuery += "WHERE JC7.JC7_FILIAL = '"+xFilial("JC7")+"' AND JC7.D_E_L_E_T_ = ' ' "
cQuery += "  AND JAE.JAE_FILIAL = '"+xFilial("JAE")+"' AND JAE.D_E_L_E_T_ = ' ' "
cQuery += "  AND JAR.JAR_FILIAL = '"+xFilial("JAR")+"' AND JAR.D_E_L_E_T_ = ' ' "
cQuery += "  AND JC7.JC7_NUMRA = '" +cRa+ "' "
cQuery += "  AND JC7.JC7_CODCUR = '" +cCurVig+ "' "
cQuery += "  AND JAE.JAE_CODIGO = JC7.JC7_DISCIP "
cQuery += "  AND JAR.JAR_CODCUR = JC7.JC7_CODCUR "
cQuery += "  AND JAR.JAR_PERLET = JC7.JC7_PERLET "

cQuery := ChangeQuery( cQuery )
If Select("TRB1") > 0
	TRB1->(DbCloseArea())
EndIf
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "TRB1", .F., .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query para retornar as disciplinas que fazem parte do curso mas ainda nao estao sendo cursadas pelo aluno      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT "
cQuery += "DISTINCT JAS.JAS_PERLET TRBDIS_PERLET, "
cQuery += "JAS.JAS_CODDIS TRBDIS_CODDIS, "
cQuery += "JAE.JAE_DESC TRBDIS_DESCDIS, "
cQuery += "JAS.JAS_CARGA TRBDIS_CARGA "
cQuery += "FROM "
cQuery += RetSQLName("JAS")+" JAS, "
cQuery += RetSQLName("JAE")+" JAE "
cQuery += "WHERE JAS.JAS_FILIAL = '"+xFilial("JAS")+"' AND JAS.D_E_L_E_T_ = ' ' "
cQuery += "  AND JAE.JAE_FILIAL = '"+xFilial("JAE")+"' AND JAE.D_E_L_E_T_ = ' ' "
cQuery += "  AND JAS.JAS_CODCUR = '" +cCurVig+ "' "
cQuery += "  AND JAE.JAE_CODIGO = JAS.JAS_CODDIS "
cQuery += "  AND JAS.JAS_CODDIS NOT IN "
cQuery += "  (SELECT DISTINCT JC7.JC7_DISCIP "
cQuery += "  FROM "
cQuery += RetSQLName("JC7")+" JC7 "
cQuery += "WHERE JC7.JC7_FILIAL = '"+xFilial("JC7")+"' AND JC7.D_E_L_E_T_ = ' ' "
cQuery += "  AND JC7.JC7_NUMRA  = '" +cRa+ "' "
cQuery += "  AND JC7.JC7_CODCUR = '" +cCurVig+ "') "

cQuery := ChangeQuery( cQuery )
If Select("TRBDIS") > 0
	TRBDIS->(DbCloseArea())
EndIf
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "TRBDIS", .F., .F. )
//Variáveis utilizadas para montagem da Enchoice
cNumRa      := cRa
cCodCur		:= cCurVig

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as dimensoes dos objetos.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aObjects, { 100, 60,.T.,.T. } )
Aadd(aObjects, { 100,100,.T.,.T.,.T. } )

aInfo    := { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
aPosObj  := MsObjSize( aInfo, aObjects,.T. )
aPosGetD := { 5, 5, aPosObj[ 2, 4 ] - 18, aPosObj[ 2, 3 ] - 8 }    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com os dados do curso, como Descricao do Curso e do Perio-³
//³ do Letivo, que serao mostrados na tela. Estrutura :             ³
//³                                                                 ³
//³ aArray[1] : Descricao do Curso                                  ³
//³ aArray[2] : Descricao do Periodo Letivo                         ³
//³ aArray[3] : Codigo do Turno                                     ³
//³ aArray[4] : Descricao do Turno                                  ³
//³ aArray[5] : Unidade                                             ³
//³ aArray[6] : Descricao da Unidade                                ³
//³ aArray[7] : Descricao da Habilitacao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
INCLUI := .T.         //Deixa em ponto de 7

if Empty(cRa) .or. Empty(cCurVig) .or. Empty(cPerletivo)
	MsgAlert(STR0090) //"Identificação do Aluno / Curso / Período não informados ! Não será possível prosseguir !"
	lRet := .F.
endif
//retirado botoes de alocação, qualquer alteração deve ser feita pela movimentacao
//aAdd( aButtons, { 'PROCESSA' , { || if(!lVisualiza,ACC010Sit(oDlgCur,aCurric,cRa,cCurVig),Aviso(STR0086,STR0091,{"OK"}))}, STR0028, STR0029 }	) //"Alteração da Situação da Disciplina" //"Aviso"###"Nao é permitida a Alteração/Inclusão/Exclusão, pois sua permissão somente é de Visualização !"
//aAdd( aButtons, { 'PEDIDO'	 , { || if(!lVisualiza,AC060APCURS(cMarca,"Alterar",cCurVig,cPerletivo,cHabilitacao,.T.),Aviso(STR0086,STR0091,{"OK"})) }, STR0093 , STR0092 	} )	//"Aproveitamento de Estudos" //"Aviso"###"Nao é permitida a Alteração/Inclusão/Exclusão, pois sua permissão somente é de Visualização !"###"Aprov.Est." //"Aproveitamento de Estudos"

if lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de entrada para adicionar botoes na enchoice.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock( "ACC010Bot" )
		aButtons := aClone( ExecBlock( "ACC010Bot",.F., .F., { aButtons } ) )
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna o ponteiro dos arquivos.                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	// Seleciona disciplinas existentes na JC7 para posterior inclusção na tabela JHU
	cQuery := "Select JBE_CODCUR, JBE_NUMRA,Max( R_E_C_N_O_ ) REC "
	cQuery += "  from "+RetSQLName("JBE")
	cQuery += " where JBE_FILIAL  = '"+xFilial("JBE")+"' and D_E_L_E_T_ = ' ' "
	cQuery += "   and JBE_NUMRA   = '"+cRa+"' "
	cQuery += "   and JBE_CODCUR  = '"+cCurVig+"' "
	cQuery += "   and JBE_PERLET  = '"+cPerletivo+"' "
	cQuery += "   and JBE_HABILI  = '"+cHabilitacao+"' "
	cQuery += "   and JBE_TURMA   = '"+cTurmas+"' "
	cQuery += "   and JBE_ATIVO   = '1' "
	cQuery += "   and JBE_SITUAC  = '2' "
	cQuery += "   group by JBE_CODCUR,JBE_NUMRA "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
	
	while (cArqTrb)->( !eof() )
		if !Empty( (cArqTrb)->JBE_CODCUR )
			aAdd( aRecJBE2, { (cArqTrb)->REC, (cArqTrb)->JBE_CODCUR, (cArqTrb)->JBE_NUMRA } )
		endif
		(cArqTrb)->( dbSkip() )
	end
	(cArqTrb)->( dbCloseArea() )
	dbSelectArea("JBE")
	//Ordena o Array conforme valores passados
	aRecJBE2 := aSort( aRecJBE2,,, {|x,y| x[2]+x[3] > y[2]+y[3]} )
	
	if Len(aRecJBE2) > 0
		nReg    := aRecJBE2[1,1]
	endif
	
	DbSelectArea("JBE")
	JBE->( dbGoTo( nReg ) )
	JBE->( Recno() )
	
	//Variáveis de Memória
	AcaMemory(cAlias,cCpoVar)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta tela com todas as Disciplinas do Curso     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlgCur TITLE STR0030 FROM 00,00 TO aSize[6],aSize[5] PIXEL
	ACMontEnch(oDlgCur)	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alimenta o ListBox com as diciplinas que o aluno esta cursando ou ja cursadas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JCO->(dbSetOrder(1)) 
	
	TRB1->(dbGoTop())
	While TRB1->(!Eof())				
		lDispenJCO   := JCO->(dbSeek(xFilial("JCO")+cRa+cCurVig+TRB1->TRB1_PERLET+TRB1->TRB1_HABILI+TRB1->TRB1_CODDIS))
		nFaltas  	 := Posicione("JCH",2,xFilial("JCH")+cRa+cCurVig+TRB1->TRB1_PERLET+TRB1->TRB1_HABILI+TRB1->TRB1_TURMA+TRB1->TRB1_CODDIS,"JCH_QTD") //Total de Faltas
		cSituac 	 := Posicione("JC7",4,xFilial("JC7")+cRa+cCurVig+TRB1->TRB1_CODDIS+TRB1->TRB1_PERLET,"JC7_SITUAC") //Situacao do Aluno na Disciplina
		cDSituac	 := AcaX3Combo("JC7_SITUAC",cSituac) //Obtem a descricao da Situacao do Aluno na disciplina
		cSitDisc     := TRB1->TRB1_SITDIS //Situacao da Disciplina
		cDSitDisc    := Left(Tabela("F3",cSitDisc,.F.),40)
		
		AAdd (aCurric,{	TRB1->TRB1_ANOLET,; //Ano Letivo
		TRB1->TRB1_PERIOD,; //Periodo do Ano
		TRB1->TRB1_PERLET,; //Periodo Letivo
		TRB1->TRB1_CODDIS,; //Codigo Disciplina
		TRB1->TRB1_DESCDIS,;//Descr. Disciplina
		TRB1->TRB1_CARGA,;  //CH (Carga Horaria)
		iif(lDispenJCO,JCO->JCO_MEDFIM,TRB1->TRB1_MEDFIM),; //Media Final
		nFaltas,;			//Total de Faltas
		iif(lDispenJCO,"DISPENSADO",cDSituac),;			//Resultado Final (Descricao da Situacao do Aluno na Disciplina)
		iif(lDispenJCO,"DISPENSADO",cDSitDisc) })        //Resultado da Disc.(Descricao da Situacao da Disciplina)
		
		TRB1->( DbSkip() )
		
	Enddo
	
	TRBDIS->(dbGoTop())
	TRBDIS->( dbEval( {|| nCount++ } ) )
	TRBDIS->(dbGoTop())
	if nCount > 0 //Se tiver disciplinas para o(s) proximo(s) periodos letivos, alimenta o ListBox com as diciplinas
		
		While TRBDIS->(!Eof())
			lDispenJCO   := JCO->(dbSeek(xFilial("JCO")+cRa+cCurVig+TRBDIS->TRBDIS_PERLET+Space(Tamsx3("JBE_HABILI")[1])+TRBDIS->TRBDIS_CODDIS))
			AAdd (aCurric,{ "",; 					//Ano Letivo
			"",; 					//Periodo do Ano
			TRBDIS->TRBDIS_PERLET,; //Periodo Letivo
			TRBDIS->TRBDIS_CODDIS,; //Codigo Disciplina
			TRBDIS->TRBDIS_DESCDIS,;//Descr. Disciplina
			TRBDIS->TRBDIS_CARGA,;  //CH (Carga Horaria)
			iif(lDispenJCO,JCO->JCO_MEDFIM,""),; 					//Media Final
			iif(lDispenJCO,0,""),;								//Total de Faltas
			iif(lDispenJCO,"DISPENSADO",""),;	   				//Resultado Final (Descricao da Situacao do Aluno na Disciplina)
			iif(lDispenJCO,"DISPENSADO","") })       			//Resultado da Disc.(Descricao da Situacao da Disciplina)
			
			TRBDIS->( DbSkip() )
			
		Enddo
		
	endif
	
	@ 80,2 LISTBOX oCurr FIELDS HEADER STR0031, STR0032, STR0033, STR0034, STR0035, STR0036, STR0037, STR0038, STR0039, STR0040 SIZE aSize[3]-2,aSize[6]/3.35 NOSCROLL OF oDlgCur PIXEL
	
	if len(aCurric) > 0
		oCurr:SetArray(aCurric)
		oCurr:bChange	:= { || ACPosFiltr(aCurric[oCurr:nAt][4]) } //Pega valor no change da Disciplina em foco
		oCurr:bLine		:= { ||{aCurric[oCurr:nAt][1],;
		aCurric[oCurr:nAt][2],;
		aCurric[oCurr:nAt][3],;
		aCurric[oCurr:nAt][4],;
		aCurric[oCurr:nAt][5],;
		aCurric[oCurr:nAt][6],;
		aCurric[oCurr:nAt][7],;
		aCurric[oCurr:nAt][8],;
		aCurric[oCurr:nAt][9],;
		aCurric[oCurr:nAt][10]}}
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chama a função recursivamente para efetuar primeira interação³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ACPosFiltr(aCurric[oCurr:nAt][4])
	endif
	
	M->JBE_NUMRA  := cNumra
	M->JBE_CODCUR := cCodCur
	M->JBE_DCURSO := Posicione("JAH",1,xFilial("JAH")+cCodCur,"JAH_DESC")
	M->JBE_PERLET := cPerletivo
	M->JBE_HABILI := cHabilitacao
	M->JBE_DHABIL := Posicione("JDK",1,xFilial("JDK")+cHabilitacao,"JDK_DESC")
	M->JBE_TURMA  := cTurmas
	
	ACTIVATE MSDIALOG oDlgCur CENTERED ON INIT EnchoiceBar(oDlgCur, {|| nOpca:=1, oDlgCur:End()},{|| oDlgCur:End() },,aButtons)
	
	if nOpca == 1
		Begin Transaction
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetua a Gravação das Disciplinas Externas cadastradas durante validação para o Aluno³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		If Select("TR5") > 0
			ACGrvDisEx( cNumra, cCodCur, cPerletivo, cHabilitacao, cTurmas )
		endif
		
		End Transaction
	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga arquivos tempor rios  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Select("TRB1") > 0
		TRB1->(DbCloseArea())
	EndIf
	
	If Select("TRBDIS") > 0
		TRBDIS->(DbCloseArea())
	EndIf
	
endif

RestArea(aAreaAnt)

Return Nil    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |ACC010Sit ºAutor  ³Alberto Deviciente  º Data ³  27/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Altera a Situacao do aluno em determinada disciplina       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Painel do Aluno                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACC010Sit(oDlgCur,aCurric,cRa,cCurVig,cMarca,lAproveit)

Local aArea       	:= GetArea()
Local nOpca       	:= 0
Local oDlgSitDis
Local nInd 			:= 0
Local oSay
Local oCombo
Local cItemCbox 	:= ""
Local cDescDisc 	:= Posicione("JAE",1,xFilial("JAE")+cDiciplC,"JAE_DESC") //Descricao da disciplina
Local lAltDisc
Local cDSitDis 		:= aCurric[oCurr:nAt][9] //Descricao da situacao do aluno na Disciplina
Local aSitCombo 	:= {} //Armazena as situacoes que poderao ser escolhidas no Combo dependendo da situacao que se encontra atualmente a disciplina
Local cCodSituac 	:= ""
Local cCodSitDis 	:= ""
Local cHabili 		:= ""
Local cTurma 		:= ""
Local cPerlet 		:= ""
Local lTemFaltas 	:= .F.
Local lTemNotas		:= .F.
Local cCodIns       := Space(6)
Local cNomIns       := ""
Local cConceito     := Space(TamSX3("JCO_MEDCON")[1])
Local cAno          := Space(TamSX3("JC7_ANOINS")[1])
Local nNota         := 0
Local lNota			:= .T.	// Nota
Local lConceito		:= .F.	// Conceito
Local lRet          := .T.	// Conteudo de retorno
Local lDispensa		:= .T.	// Dispensa a disciplina
Local cDesMCo 		:= ""
Local cTipCur      	:= Space(3)
Local cDTipCu     	:= Space(30)
Local nOper        	:= 0
Local cJustif	   	:= Space(80)
Local cArqTR5     	:= ""  // Disciplinas Externas - Aproveitamento de Estudos
Local cInd1TR5      := ""  // Disciplinas Externas - Aproveitamento de Estudos
Local aSituacoes	:={	{"1", STR0041, "010", STR0042},; //Array utilizada para armazenar as situacoes do aluno e da disciplina para poder atualizar o ListBox com a Descricao da Situacao apos ser escolhida no Combo
{"7", STR0043, "004", STR0043},;
{"8", STR0044, "003", STR0044},;
{"9", STR0045, "009", STR0045},;
{"A", STR0046, "010", STR0042},;
{"D", STR0041, "002", STR0047}}
Local cPerAtu       := ""
Local cTurAtu       := ""
Local nPosDiscip    := 0
Local lGeraConfl 	:= .F.
//Aproveitamento de Estudos
Default cMarca      := ""
Default lAproveit   := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao de aRotina pois havia a necessidade para posterior Montagem de GetDados no Sistema            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina  	:= {	{ "", "AxPesqui" , 0, 1 },; 	// "Pesquisar"
{ "", "", 0, 2 },;  			// "Visualizar"
{ "", "", 0, 3 },;  			// "Incluir"
{ "", "", 0, 4 },;  			// "Alterar"
{ "", "", 0, 5 },;  			// "Excluir"
{ "", "", 0, 6 } }  			// "Legenda"

Private aHeader := {}
Private aCols   := {}
Private aGets   := {}
Private aTela   := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos do Arquivo de Trabalho das Disciplinas equivalentes de  ³
//³ outras Instituicoes. Disciplinas Externas                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aCampoTR5 := {  { "JD1_ITEM", "C", 2, 0 },;
{ "JD1_NUMRA", "C", 15, 0 },;
{ "JD1_CODCUR", "C", TamSX3("JD1_CODCUR")[1], 0 },;
{ "JD1_PERLET", "C", TamSX3("JD1_PERLET")[1], 0 },;
{ "JD1_HABILI", "C", TamSX3("JD1_HABILI")[1], 0 },;
{ "JD1_DISCIP", "C", TamSX3("JD1_DISCIP")[1], 0 },;
{ "JD1_DISEXT", "C", TamSX3("JD1_DISEXT")[1], 0 },;
{ "JD1_CARGA" , "N", TamSX3("JD1_CARGA")[1] , TamSX3("JD1_CARGA")[2] },;
{ "JD1_NOTA"  , "N", TamSX3("JD1_NOTA")[1]  , TamSX3("JD1_NOTA")[2]  },;
{ "JD1_CONCEI", "C", TamSX3("JD1_CONCEI")[1], 0 },;
{ "JD1_CODINS", "C", TamSX3("JD1_CODINS")[1], 0 },;
{ "JD1_NOMINS", "C", TamSX3("JD1_NOMINS")[1], 0 },;
{ "JD1_DELET", "C", 1, 0 } }
// Disciplinas cursadas em outras Instituições de Ensino
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o Arquivo de Trabalho relacionado as Disciplinas Externas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TR5") > 0
	dbSelectArea("TR5")
	dbCloseArea()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o Arquivo de Trabalho das disciplinas equivalentes de outras instituicoes. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTR5 := CriaTrab(aCampoTR5, .T.)
dbUseArea(.T.,,cArqTR5,"TR5",.F.,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice 1 do Arquivo de Trabalho.                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cInd1TR5 := CriaTrab(Nil, .F.)
IndRegua("TR5",cInd1TR5,"JD1_NUMRA + JD1_CODCUR + JD1_PERLET + JD1_HABILI + JD1_DISCIP + JD1_ITEM",,,STR0074)  // "Criando indice do Arquivo de Trabalho" //"Criando indice do Arquivo de Trabalho"
dbClearIndex()

dbSetIndex(cInd1TR5 + OrdBagExt()) // Disciplinas Externas - Outras Instituições de Ensino
//Verifica se chamada foi efetuada pela rotina de lançamento de Aproveitamento de Estudos
if !lAproveit
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o aluno ja esta matriculado no periodo letivo e na disciplina selecionada no ListBox³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JC7->( dbSetOrder(4) )
	lAltDisc := JC7->( dbSeek( xFilial( "JC7" ) + cRa + cCurVig + cDiciplC ) )
	
	if !lAltDisc
		Aviso(STR0026, STR0048, {"Ok"})
		Return Nil
	endif
	
	cCodSituac 	:= JC7->JC7_SITUAC //Cod. da Situacao do Aluno na disciplina
	cCodSitDis 	:= JC7->JC7_SITDIS //Cod. da Situacao da disciplina
	cHabili 	:= JC7->JC7_HABILI //Habilitacao
	cTurma 		:= JC7->JC7_TURMA  //Turma
	cPerlet 	:= JC7->JC7_PERLET //Periodo Letivo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o aluno ja possui apontamento de Faltas        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JCH->( dbSetOrder(2) )
	lTemFaltas := JCH->( dbSeek( xFilial( "JCH" ) + cRa + cCurVig + cPerlet + cHabili + cTurma + cDiciplC ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o aluno ja possui apontamento de Notas         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBS->( dbSetOrder(2) )
	lTemNotas := JBS->( dbSeek( xFilial( "JBS" ) + cRa + cCurVig + cPerlet + cHabili + cTurma + cDiciplC ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Condicoes em que a situacao pode ser alterada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³*REGRA: Se situacao da disciplina for "010=MATRICULADO" e situacao do aluno       ³
	//³for "2=Aprovado" ou "3=Reprov.Nota" ou "4=Reprov.Falta" ou "5=Reprov.Exame",		 ³
	//³*ACAO: Nao pode alterar a situacao                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if cCodSitDis == "010" .and. cCodSituac $ "2|3|4|5"
		if cCodSituac$"3|4|5"
			Aviso(STR0026, STR0049, {"Ok"})
			Return Nil
		else
			Aviso(STR0026, STR0050, {"Ok"})
			Return Nil
		endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³*REGRA: Se situacao da disciplina for "003=DISPENSADO" e situacao do aluno        ³
		//³for "8=Dispensado 								 								 ³
		//³*ACAO: Pode alterar a situacao para "1=Cursando" ou "9=Cancelado ou "A=A Cursar"  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif cCodSitDis == "003" .and. cCodSituac == "8" .and. !lTemFaltas .and. !lTemNotas //Se nao tiver apontamento de faltas e notas
		Aadd(aSitCombo, STR0051) //Opcoes que estarao disponiveis no Combo
		Aadd(aSitCombo, STR0052)
		Aadd(aSitCombo, STR0053)
		Aadd(aSitCombo, STR0054)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³*REGRA: Se situacao da disciplina for "010=MATRICULADO" e situacao do aluno       ³
		//³for "1=Cursando e se nao houver notas e faltas 									 ³
		//³*ACAO: Pode alterar a situacao para "A cursar" ou ""Dispensado"                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif cCodSitDis == "010" .and. cCodSituac == "1" .and. !lTemFaltas .and. !lTemNotas //Se nao tiver apontamento de faltas e notas
		Aadd(aSitCombo, STR0053) 	//Opcoes que estarao disponiveis no Combo
		Aadd(aSitCombo, STR0055)
		Aadd(aSitCombo, STR0056)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³*REGRA: Se situacao da disciplina for "010=MATRICULADO" e situacao do aluno       ³
		//³for "1=Cursando                              									 ³
		//³*ACAO: Pode alterar a situacao para "7=Trancado"                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif cCodSitDis == "010" .and. cCodSituac == "1"
		Aadd(aSitCombo, STR0056) 	//Opcao que estara disponivel no Combo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³*REGRA: Se situacao da disciplina for "010=MATRICULADO" e situacao do aluno       ³
		//³for "A=A cursar"																	 ³
		//³*ACAO: Pode alterar a situacao para "Dependencia" ou "Dispensado"                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif cCodSitDis == "010" .and. cCodSituac == "A"
		Aadd(aSitCombo, STR0054)//Opcoes que estarao disponiveis no Combo
		Aadd(aSitCombo, STR0055)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³*REGRA: Se situacao da disciplina for "002=DEPENDENCIA" e situacao do aluno            ³
		//³for "1=Cursando"																          ³
		//³*ACAO: Nao pode alterar a situacao se houver notas, faltas e o aluno estiver reprovado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif cCodSitDis == "002" .and. cCodSituac == "1" .and. (lTemFaltas .or. lTemNotas .or. cCodSituac$"3|4|5") //Se tiver apontamento de faltas, notas e estiver reprovado nao deixa alterar situacao
		if cCodSituac$"3|4|5"
			Aviso(STR0026, STR0049, {"Ok"})
			Return Nil
		else
			Aviso(STR0026, STR0057, {"Ok"})
			Return Nil
		endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³*REGRA: Se situacao da disciplina for "002=DEPENDENCIA" e situacao do aluno        		    ³
		//³for "1=Cursando"																  		        ³
		//³*ACAO: Pode alterar a situacao para "A Cursar" ou "Cursando", se nao houver notas e faltas	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif cCodSitDis == "002" .and. cCodSituac == "1" .and. !lTemFaltas .and. !lTemNotas //Se nao tiver apontamento de faltas e notas
		Aadd(aSitCombo, STR0053) //Opcao que estara disponivel no Combo
		Aadd(aSitCombo, STR0051)
	elseif lTemFaltas .or. lTemNotas
		Aviso(STR0026, STR0057, {"Ok"})
		Return Nil
	else
		Aviso(STR0026, STR0050, {"Ok"})
		Return Nil
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dialog da Alteracao da Situacao da Disciplina. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlgSitDis TITLE STR0058 FROM 00,00 TO 152,488 PIXEL  //"Alteração da Situação"
	@ 15,05 TO 73,242 LABEL "" OF oDlgSitDis PIXEL
	
	//Disciplina
	@ 024,010 SAY STR0059 SIZE  50,07 OF oDlgSitDis PIXEL
	@ 022,065 MSGET cDescDisc   SIZE  170,07 OF oDlgSitDis PIXEL WHEN .F.
	
	//Situação Atual
	@ 037,010 SAY STR0060 SIZE  50,07 OF oDlgSitDis PIXEL
	@ 035,065 MSGET cDSitDis     SIZE  77,07 OF oDlgSitDis PIXEL WHEN .F.
	
	//Combo
	oSay := TSay():Create(oDlgSitDis)
	oSay:cName := "oSay"
	oSay:cCaption := STR0061
	oSay:nLeft := 19
	oSay:nTop := 113
	oSay:nWidth := 160
	oSay:nHeight := 17
	oSay:lShowHint := .F.
	oSay:lReadOnly := .F.
	oSay:Align := 0
	oSay:lVisibleControl := .T.
	oSay:lWordWrap := .F.
	oSay:lTransparent := .F.
	
	oCombo := TComboBox():Create(oDlgSitDis)
	oCombo:cName := "oCombo"
	oCombo:cCaption := ""
	oCombo:nLeft := 130
	oCombo:nTop := 110
	oCombo:nWidth := 150
	oCombo:nHeight := 21
	oCombo:lShowHint := .F.
	oCombo:lReadOnly := .F.
	oCombo:Align := 0
	oCombo:cVariable := "cItemCbox"
	oCombo:bSetGet := {|u| If(PCount()>0,cItemCbox:=u,cItemCBox) }
	oCombo:lVisibleControl := .T.
	oCombo:aItems := Aclone(aSitCombo)
	oCombo:nAt := aScan( oCombo:aItems, {|x| Left(x,1) == cItemCBox } )
	
	ACTIVATE MSDIALOG oDlgSitDis ON INIT EnchoiceBar(oDlgSitDis, { || nOpca := 1, oDlgSitDis:End() }, { || nOpca := 0, oDlgSitDis:End() }) CENTER
	
	If nOpca == 1 // Operacao de alteracao confirmada
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o Array com a nova situacao selecionada no Combo para atualizacao do ListBox                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nInd:=1 To Len(aSituacoes)
			if Left( cItemCbox, 1 ) == aSituacoes[nInd][1]
				if Left( cItemCbox, 1 ) == "7" //Se opcao selecionada no combo for (7=Trancado)
					if lTemFaltas //Aluno tem faltas apontadas
						If !MsgYesNo(STR0062, STR0026 )
							Return
						Endif
					elseif lTemNotas //Aluno tem notas apontadas
						If !MsgYesNo(STR0063, STR0026 )
							Return
						Endif
					endif
				elseif Left( cItemCbox, 1 ) == "8"
					cCodIns	   	:= JC7->JC7_CODINS //Codigo da instituicao
					cNomIns    	:= Posicione("JCL",1,xFilial("JCL")+cCodIns,"JCL_NOME") //Nome da Instituicao
					cConceito  	:= If(JC7->JC7_SITUAC == "8", JC7->JC7_MEDCON,Space(TamSX3("JCO_MEDCON")[1])) //Conceito
					cAno       	:= If(JC7->JC7_SITUAC == "8", JC7->JC7_ANOINS,Space(TamSX3("JC7_ANOINS")[1])) //Ano
					nNota      	:= If(JC7->JC7_SITUAC == "8", JC7->JC7_MEDFIM, 0) //Nota
					lNota      	:= Empty(JC7->JC7_MEDCON)
					lConceito  	:= ! Empty(JC7->JC7_MEDCON)
					cDesMCo    	:= If(JC7->JC7_SITUAC == "8", JC7->JC7_DESMCO,Space(TamSX3("JCO_DESMCO")[1]))
					cTipCur    	:= If(JC7->JC7_SITUAC == "8", JC7->JC7_TIPCUR,Space(3))
					nOper 		:= If( !Empty(cCodIns), 2, 1)
					lAproveitamento := (nOper == 2)
					
					cPerAtu := Posicione("JBE",3,xFilial("JBE") + "1" + cRa + cCurVig,"JBE_PERLET")
					cTurAtu := Posicione("JBE",3,xFilial("JBE") + "1" + cRa + cCurVig,"JBE_TURMA")
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Disponibiliza dialogo de dispensa de disciplina                 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					ACDlgDisp( @cCodIns, cNomIns, @cConceito, @cAno, cDescDisc, @nNota, lNota, lConceito, @lRet, @lDispensa, @cDesMCo, @cTipCur, @cDTipCu, lGeraConfl, @nOper, @cJustif, @lAproveitamento,.T.,cDiciplC,cRa,cCurVig,cPerAtu,cHabili )
				endif
				
				if lRet
					aCurric[oCurr:nAt][9]  := aSituacoes[nInd][2] //Descrição da Situacao do Aluno na Disciplina
					aCurric[oCurr:nAt][10] := aSituacoes[nInd][4] //Descrição da Situacao da Disciplina
					
					oDlgCur:Refresh()  //Atualiza o ListBox
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza na tabela JC7 (JC7_SITDIS, JC7_SITUAC) de acordo com a opcao escolhida no Combo³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JC7->( dbSetOrder(4) )
					JC7->( dbSeek( xFilial( "JC7" ) + cRa + cCurVig + cDiciplC ) )
					
					RecLock("JC7",.F.)
					if aSituacoes[nInd][1] == "D" //Se situacao escolhida no combo for "Dependencia" entao grava staus "1=Cursando" no campo "JC7_SITUAC"
						JC7->JC7_SITUAC := "1" //Cod. da Situacao do Aluno na Disciplina
					else
						JC7->JC7_SITUAC := aSituacoes[nInd][1]
					endif
					JC7->JC7_SITDIS := aSituacoes[nInd][3] //Cod. da Situacao da Disciplina
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Nos casos onde existe a Dispensa de Disciplinas Simples ou por Aproveitamento de Estudos.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					if lDispensa
						if lConceito
							JC7->JC7_MEDCON := cConceito
							JC7->JC7_CODINS := cCodIns
							JC7->JC7_ANOINS := cAno
							JC7->JC7_DESMCO := cDesMCo
							JC7->JC7_TIPCUR := cTipCur
						else
							JC7->JC7_MEDFIM := nNota
							JC7->JC7_CODINS := cCodIns
							JC7->JC7_ANOINS := cAno
							JC7->JC7_DESMCO := cDesMCo
							JC7->JC7_TIPCUR := cTipCur
						endif
					endif
					JC7->( MsUnLock() )
				endif
				
			endif
		Next nInd
		
	EndIf
else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Lançamento específico de Aproveitamento de Estudos para o Aluno³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if TR3->TR3_OK <> cMarca
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o aluno ja esta matriculado no periodo letivo e na disciplina selecionada no ListBox³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JC7->( dbSetOrder(4) )
		lAltDisc := JC7->( dbSeek( xFilial( "JC7" ) + cRa + cCurVig + TR3->TR3_DISCIP ) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Permite o lançamento de Aproveitamento de Estudos para       ³
		//³Semestres anteriores e posteriores ao cursado atualmente pelo³
		//³Aluno.                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if lAltDisc .and. ( JC7->JC7_PERLET == Posicione("JBE",3,xFilial("JBE")+"1"+cRa+cCurVig,"JBE_PERLET") )
			Aviso(STR0086,STR0088,{"OK"}) //"Aviso"###"O lançamento de Dispensa para Disciplinas que encontram-se ministradas no Semestre Ativo do Curso Vigente deve ser efetuado diretamente pelo botão Situação na Tela anterior!"
			lRet := .F.
		endif
				
		if lRet
			lConceito  := !Empty(TR3->TR3_MEDCON)
			lNota      := Empty(TR3->TR3_MEDCON)
			cCodDis    := TR3->TR3_DISCIP
			nNota      := TR3->TR3_MEDFIM
			cCodIns    := TR3->TR3_CODINS
			cConceito  := TR3->TR3_MEDCON
			cDesMCo    := TR3->TR3_DESMCO
			cTipCur    := TR3->TR3_TIPCUR
			cDTipCu    := TR3->TR3_DTIPCU
			cAno       := TR3->TR3_ANOINS			
			cNomIns    := Posicione("JCL",1,xFilial("JCL")+cCodIns,"JCL_NOME")
			cNomDis    := Posicione("JAE",1,xFilial("JAE")+cCodDis,"JAE_DESC")
			nOper 	   := If( !Empty(cCodIns), 2, 1)
			lAproveitamento := (nOper == 2)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Disponibiliza dialogo de dispensa de disciplina                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ACDlgDisp( @cCodIns, cNomIns, @cConceito, @cAno, cNomDis, @nNota, lNota, lConceito, @lRet, @lDispensa, @cDesMCo, @cTipCur, @cDTipCu, lGeraConfl, @nOper, @cJustif, @lAproveitamento, .T., cCodDis, cRa, TR3->TR3_CODCUR, TR3->TR3_PERLET, TR3->TR3_HABILI )
			
			If lRet 				
				TR3->(dbSetOrder(1))							
				RecLock("TR3", .F. )
				TR3->TR3_OK := If(lDispensa,cMarca," ")
				TR3->TR3_MEDFIM := nNota
				TR3->TR3_MEDCON := cConceito
				TR3->TR3_DESMCO := cDesMCo
				TR3->TR3_CODINS := cCodIns
				TR3->TR3_ANOINS := cAno
				TR3->TR3_NOMINS := cNomIns
				TR3->TR3_TIPCUR := cTipCur
				TR3->TR3_DTIPCU := cDTipCu				
				TR3->(MsUnlock())
				If Type("oMarkDis") == "O"
					oMarkDis:oBrowse:Refresh()
				EndIF
				//Procura por Ocorrência de Disciplina com situação alterada no ListBox do Currículo para
				//posterior atualização
				nPosDiscip := aScan( aCurric, { |x| Alltrim(x[4]) == Alltrim(cCodDis) } )	
				if nPosDiscip > 0
					aCurric[nPosDiscip][7]  := TR3->TR3_MEDFIM 
					aCurric[nPosDiscip][8]  := Posicione("JCH",2,xFilial("JCH") + cRa + TR3->TR3_CODCUR + TR3->TR3_PERLET + TR3->TR3_HABILI + TR3->TR3_TURMA + cCodDis,"JCH_QTD")
					aCurric[nPosDiscip][9]  := "DISPENSADO" //Descrição da Situacao do Aluno na Disciplina
					aCurric[nPosDiscip][10] := "DISPENSADO" //Descrição da Situacao da Disciplina
				endif
				oDlgCur:Refresh()  //Atualiza o ListBox  
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza a tabela de Dispensa de Disciplinas gerando informações³
				//³para semestres anteriores e posteriores.                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JCO->(dbSetOrder(1))		// RA + Curso + Perido Letivo + Disciplina
				If !JCO->(dbSeek(xFilial("JCO")+cRa+TR3->TR3_CODCUR+TR3->TR3_PERLET+TR3->TR3_HABILI+TR3->TR3_DISCIP))
					RecLock("JCO",.T.)
					JCO->JCO_FILIAL := xFilial("JCO")
	   				JCO->JCO_NUMRA  := cRa
					JCO->JCO_CODCUR := TR3->TR3_CODCUR
					JCO->JCO_PERLET := TR3->TR3_PERLET
					JCO->JCO_HABILI := TR3->TR3_HABILI
					JCO->JCO_DISCIP := TR3->TR3_DISCIP
					JCO->JCO_MEDFIM := TR3->TR3_MEDFIM
					JCO->JCO_MEDCON := TR3->TR3_MEDCON
					JCO->JCO_DESMCO := TR3->TR3_DESMCO
					JCO->JCO_CODINS := TR3->TR3_CODINS
					JCO->JCO_ANOINS := TR3->TR3_ANOINS
					if JCO->( FieldPos( "JCO_TIPCUR" ) ) > 0
						JCO->JCO_TIPCUR := TR3->TR3_TIPCUR
					endif					
					JCO->(MsUnLock())
				else	
					RecLock("JCO",.F.)
					JCO->JCO_FILIAL := xFilial("JCO")
	   				JCO->JCO_NUMRA  := cRa
					JCO->JCO_CODCUR := TR3->TR3_CODCUR
					JCO->JCO_PERLET := TR3->TR3_PERLET
					JCO->JCO_HABILI := TR3->TR3_HABILI
					JCO->JCO_DISCIP := TR3->TR3_DISCIP
					JCO->JCO_MEDFIM := TR3->TR3_MEDFIM
					JCO->JCO_MEDCON := TR3->TR3_MEDCON
					JCO->JCO_DESMCO := TR3->TR3_DESMCO
					JCO->JCO_CODINS := TR3->TR3_CODINS
					JCO->JCO_ANOINS := TR3->TR3_ANOINS
					if JCO->( FieldPos( "JCO_TIPCUR" ) ) > 0
						JCO->JCO_TIPCUR := TR3->TR3_TIPCUR
					endif					
					JCO->(MsUnLock())
				endif			    
			Endif
		endif
	endif
endif
RestArea(aArea)

Return Nil






/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACPosFiltrºAutor  ³Alberto Deviciente  º Data ³  28/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Pega o valor no change da Disciplina em foco               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Painel do Aluno                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACPosFiltr(cDiscipAt)
Local lRet := .T.

cDiciplC := cDiscipAt //Codigo da disciplina conforme foco

Return lRet   


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060DiExt    ³ Autor ³ Denis Dias       ³ Data ³ 01/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite ao usuario informar as disciplinas de outras uni-  ³±±
±±³          ³ versidades que sao equivalentes as disciplinas dispensadas.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAC010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Function AC010DiExt(cCodIns, cNomIns, cConceito, cAno, cNomDis, nNota, lNota, lConceito, lRet, lDispensa, cDesMCo, cTipCur, cDTipCu, lGeraConfl, nOper, cJustif, lAproveitamento, lMoviment, cCodDiscip, cNumra, cCurso, cPerlet, cHabili, cOper)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao de variaveis Locais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea           := GetArea()
Local cSituacao       := ""
Local cDisciplina     := ""
Local cCargaH         := ""
Local cNomeDisciplina := ""
Local cAlias          := "JD1"
Local nOpcA           := 0
Local nOpc            := 3
Local lExclui         := Iif(nOpc == 3, .T., .F.)
Local nA              := 0
Local nX              := 0
Local nY              := 0
Local oDlgExt
Local cDiscip         := ""
Local cAluno          := ""
Local cLinhaOk        := ""
Local cTudoOk         := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados relacionados para posterior tratamento de Dispensa de Disciplinas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aHeaderAnt      := {}
Local aColsAnt        := {}
Local oGetExt

Local aInfo     	  := {}
Local aPosObj         := {}
Local aObjects        := {}
Local aSizeAut        := MsAdvSize()
Local aRotAnt         := {}

Local aGetsAnt   	  := {}
Local aTelaAnt   	  := {}

lDispensa := If( cOper == STR0075 .or. cOper == STR0076, .T., .F. ) //Dispensa Simples ou Dispensa por Aproveitamento de Estudos //"Dispensa Simples"###"Dispensa por Aproveitamento de Estudos"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega definicoes de objetos para calculo automatico         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aObjects, { 200, 200, .T., .T. })
Aadd(aObjects, { 130, 130, .T., .T. })

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects, .T. )

if (JD1->(FieldPos("JD1_ITEM") ) > 0 .or. JD1->(FieldPos("JD1_NUMRA") ) > 0 )
	
	if lDispensa     // So gera em casos de Dispensa de Disciplinas
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Zera valores relacionados ao aRotina salvando-os em um array Temporário³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRotAnt := aClone(aRotina)
		aRotina := {}
		aRotina := {{ STR0002, "", 0, 3 },;  // O Array aRotina foi redeclarado pois, a GetDados pega o Array aRotina
		{ STR0003, "", 0, 3 },;              // para montagem de permissão de digitação, caso contrário, a GetDados
		{ STR0003, "", 0, 3 },;              // só permitiria a visualização.
		{ STR0003, "", 0, 3 },;
		{ STR0003, "", 0, 3 },;
		{ STR0003, "", 0, 3 } }
		
		cLinhaOk := "Ac060LinEx()"   // Validacao da Linha da GetDados
		cTudoOk  := "Ac060LinEx()"
		
		cDisciplina     := cCodDiscip
		cNomeDisciplina := cNomDis
		cCargaH         := Posicione("JAE",1,xFilial("JAE")+cDisciplina,"JAE_CARGA")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Salva o aHeader e o aCols.                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aHeaderAnt := Aclone(aHeader)
		aColsAnt   := Aclone(aCols)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa o aHeader e o aCols.                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aHeader := {}
		aCols   := {}
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o aHeader do Arquivo JD1.                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SX3")
		DbSetOrder(1)
		dBSeek("JD1")
		
		While !Eof() .And. SX3->X3_ARQUIVO == "JD1"
			If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
				Aadd(aHeader,{ alltrim( X3Titulo() ),;
				AllTrim(SX3->X3_CAMPO),;
				iif(Upper(Substr(SX3->X3_PICTVAR,1,2))=="U_",Eval({||&(SX3->X3_PICTVAR)}),SX3->X3_PICTURE)	,;				
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID,;
				SX3->X3_USADO,;
				SX3->X3_TIPO,;
				SX3->X3_ARQUIVO,;
				SX3->X3_CONTEXT } )
			EndIf
			
			dbSelectArea("SX3")
			dbSkip()
		EndDo
		cAluno := Left(cNumra,TamSX3("JBE_NUMRA")[1])
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o aCols do Arquivo JD1.                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo de Trabalho.                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("TR5")  // Arquivo de Trabalho JD1 - Disciplinas Externas
		dbSeek(cAluno + cCurso + cPerlet + Padr(cHabili,TamSX3("JBE_HABILI")[1]) + cDisciplina)
		
		If Found()
			While TR5->JD1_NUMRA == cAluno .And.;
				TR5->JD1_CODCUR == cCurso  .And.;
				TR5->JD1_PERLET == cPerlet .And.;
				TR5->JD1_HABILI == Padr(cHabili,TamSX3("JBE_HABILI")[1]) .And.;
				TR5->JD1_DISCIP == cDisciplina   .And. !Eof()
				Aadd(aCols, Array(Len(aHeader) + 1))
				For nX := 1 To Len(aHeader)
					if Alltrim(aHeader[nX][2]) == "TR5_ITEM" // Tratamento do novo campo Item na tabela JD1
						aCols[Len(aCols)][nX] := "01"
					ElseIf !Empty(FieldPos(aHeader[nX][2]))
						aCols[Len(aCols)][nX] := FieldGet(FieldPos(aHeader[nX][2]))
					EndIf
				Next nX
				aCols[Len(aCols)][Len(aHeader) + 1] := .F.
				dbSelectArea("TR5")
				dbSkip()
			EndDo
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa o Arquivo JD1.                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea(cAlias)
			dbSetOrder(2)
			dbSeek(xFilial(cAlias) + cAluno + cCurso + cPerlet + Padr(cHabili,TamSX3("JBE_HABILI")[1]) + cDisciplina)
			
			If Found()
				While JD1->JD1_FILIAL == xFilial()     .And.;
					JD1->JD1_NUMRA  == cAluno .And.;
					JD1->JD1_CODCUR == cCurso  .And.;
					JD1->JD1_PERLET == cPerlet .And.;
					JD1->JD1_HABILI == Padr(cHabili,TamSX3("JBE_HABILI")[1]) .And.;
					JD1->JD1_DISCIP == cDisciplina   .And. !Eof()
					Aadd(aCols, Array(Len(aHeader) + 1))
					For nX := 1 To Len(aHeader)
						If aHeader[nX][10] <> "V"
							aCols[Len(aCols)][nX] := FieldGet(FieldPos(aHeader[nX][2]))
						Elseif Alltrim(aHeader[nX][2]) == "JD1_ITEM" // Tratamento do novo campo Item na tabela JD1
							aCols[Len(aCols)][nX] := "01"
						Else
							aCols[Len(aCols)][nX] := CriaVar(AllTrim(aHeader[nX][2]))
						EndIf
					Next nX
					aCols[Len(aCols)][Len(aHeader) + 1] := .F.
					dbSelectArea(cAlias)
					dbSkip()
				EndDo
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicia o aCols, caso esteja em branco.                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(aCols)
			Aadd(aCols, Array(Len(aHeader) + 1))
			
			For nY := 1 To Len(aHeader)
				if Alltrim(aHeader[nY][2]) == "JD1_ITEM" // Tratamento do novo campo Item na tabela JD1
					aCols[Len(aCols)][nY] := "01"
				Else
					aCols[1][nY] := CriaVar(aHeader[nY][2])
				Endif
			Next nY
			
			aCols[1][Len(aHeader) + 1] := .F.
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Dialog principal da Grade Curricular.                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE MSDIALOG oDlgExt TITLE STR0077 FROM aSizeAut[7],0 TO (aSizeAut[6]-120),(aSizeAut[5]-215) OF oMainWnd PIXEL // "Disciplinas equivalentes de outras instituicoes" //"Disciplinas equivalentes de outras instituicoes"
		@ 15,05 TO 85,392 LABEL "" OF oDlgExt PIXEL
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Codigo e Descricao do Curso.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 025,008 SAY STR0089 SIZE  50,07 OF oDlgExt PIXEL  			// "Curso" //"Curso"
		@ 023,050 MSGET cCurso     SIZE  50,10 OF oDlgExt PIXEL WHEN .F.
		@ 023,100 MSGET Posicione("JAH",1,xFilial("JAH")+cCurso,"JAH_DESC") SIZE 287,10 OF oDlgExt PIXEL WHEN .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Codigo e Descricao da Disciplina. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 040,008 SAY STR0064 SIZE  50,07 OF oDlgExt PIXEL  			// "Disciplina" //"Disciplina"
		@ 038,050 MSGET cDisciplina      SIZE  50,10 OF oDlgExt PIXEL WHEN .F.
		@ 038,100 MSGET cNomeDisciplina  SIZE 287,10 OF oDlgExt PIXEL WHEN .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carga horaria da Disciplina. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 055,008 SAY STR0078    SIZE  50,07 OF oDlgExt PIXEL  			// "Carga Horaria" //"Carga Horária"
		@ 053,050 MSGET cCargaH          SIZE  50,10 OF oDlgExt PIXEL WHEN .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ GetDados para o usuario informar as disciplinas de outras instituicoes.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oGetExt := MsGetDados():New(90,5,205,390,Iif(nOpc == 4,3,nOpc),"Ac060LinEx","Ac060LinEx","+JD1_ITEM",lExclui)
		
		ACTIVATE MSDIALOG oDlgExt ON INIT EnchoiceBar(oDlgExt, { || If(Obrigatorio(aGets,aTela) .And. oGetExt:TudoOk(), (nOpcA := 1, oDlgExt:End()), nOpcA := 0) }, { || oDlgExt:End() }) CENTERED
		
		If nOpcA == 1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa o Arquivo de Trabalho.                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TR5->( dbSetOrder(1) )
			TR5->( dbSeek(cAluno + cCurso + cPerlet + Padr(cHabili,TamSX3("JBE_HABILI")[1]) + cDisciplina) )
			
			While TR5->JD1_NUMRA == cAluno .And.;
				TR5->JD1_CODCUR == cCurso  .And.;
				TR5->JD1_PERLET == cPerlet .And.;
				TR5->JD1_HABILI == Padr(cHabili,TamSX3("JBE_HABILI")[1]) .And.;
				TR5->JD1_DISCIP == cDisciplina   .And. !Eof()
				RecLock("TR5", .F.)
				dbDelete()
				MsUnLock()
				
				dbSelectArea("TR5")
				dbSkip()
			EndDo
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava o Arquivo de Trabalho.                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nA := 1 To Len(aCols)
				
				If aCols[nA][Len(aHeader) + 1]
					RecLock("TR5", .T.)
					TR5->JD1_NUMRA  := cAluno
					TR5->JD1_CODCUR := cCurso
					TR5->JD1_PERLET := cPerlet
					TR5->JD1_HABILI := Padr(cHabili,TamSX3("JBE_HABILI")[1])
					TR5->JD1_DISCIP := cDisciplina
					
					For nX := 1 To Len(aHeader)
						if Alltrim(aHeader[nX,2]) == "JD1_ITEM"
							TR5->JD1_ITEM := aCols[nA][nX] // Adiciona campo Item para composicao da chave unica
						elseif aHeader[nX,10] <> "V"
							TR5->( FieldPut(FieldPos(aHeader[nX][2]), aCols[nA][nX]) )
						endif
					Next nX
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Item deletado no aCols				  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TR5->JD1_DELET := "D"
					
					TR5->( MsUnLock() )
					Loop
				EndIf
				
				RecLock("TR5", .T.)
				TR5->JD1_NUMRA  := cAluno
				TR5->JD1_CODCUR := cCurso
				TR5->JD1_PERLET := cPerlet
				TR5->JD1_HABILI := Padr(cHabili,TamSX3("JBE_HABILI")[1])
				TR5->JD1_DISCIP := cDisciplina
				
				For nX := 1 To Len(aHeader)
					if Alltrim(aHeader[nX,2]) == "JD1_ITEM"
						TR5->JD1_ITEM := aCols[nA][nX] // Adiciona campo Item para composicao da chave unica
					elseif aHeader[nX,10] <> "V"
						TR5->( FieldPut(FieldPos(aHeader[nX][2]), aCols[nA][nX]) )
					endif
				Next nX
				
				TR5->( MsUnLock() )
				
			Next nA
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Retorna o aHeader e o aCols anterior.                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aHeader := Aclone(aHeaderAnt)
			aCols   := Aclone(aColsAnt)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Retorna valor relativo ao aRotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRotina := aClone(aRotAnt)
			lRet := .T.
		EndIf
	else
		Aviso(STR0079, STR0080, {"OK"}) // Atencao # A disciplina nao foi dispensada ! //"Atenção"###"A disciplina nao foi dispensada !"
		lRet := .F.
	endif
endif

JD1->( dbCloseArea() )
dbSelectArea("JBE")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a area de trabalho anterior.                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACGrvDisExºAutor  ³Denis D. Almeida    º Data ³  01/03/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua Gravaçaio das Disciplinas Externas para o Aluno      º±±
±±º          ³Conforme atualização do Currículo                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACGrvDisEx( cNumra, cCodCur, cPerletivo, cHabilitacao, cTurmas )

Local nItem   := 0
Local lSeek
Local cRepeat := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cadastro de Disciplinas Externas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TR5")
TR5->(dbSetOrder(1))
TR5->(dbGoTop())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao de dados referentes ao Arquivo de trabalho das Disciplinas Externas para o Aluno em questao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TR5->( dbSeek(cNumra+cCodCur+cPerletivo+cHabilitacao) )	// Verifica se o registro existe

While TR5->JD1_NUMRA == cNumra .And.;
	TR5->JD1_CODCUR == cCodCur  .And.;
	TR5->JD1_PERLET == cPerletivo .And.;
	TR5->JD1_HABILI == Padr(cHabilitacao,TamSX3("JBE_HABILI")[1]) .And. !Eof()
	nItem++
	JD1->( dbSetOrder(2) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se exite registro na tabela JD1 (Diisciplinas Cursadas em outras Instituições)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lSeek := JD1->(dbSeek(xFilial("JD1")+cNumra+cCodCur+TR5->JD1_PERLET+TR5->JD1_HABILI+TR5->JD1_DISCIP+TR5->JD1_ITEM))
	
	if TR5->JD1_DELET == "D"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclsao dos registros marcados como Deletados³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Reclock("JD1",.F.)
		JD1->( dbDelete() )
		JD1->( MsUnlock() )
	else
		// Gravacao dos dados referenciados no arquivo de trabalho TR5
		Reclock("JD1",!lSeek)
		JD1->JD1_FILIAL := xFilial("JD1")
		JD1->JD1_ITEM   := TR5->JD1_ITEM // Para posterior composicao de chave unica no Database
		JD1->JD1_NUMREQ	:= Space(TamSX3("JD1_NUMREQ")[1])
		JD1->JD1_NUMRA	:= TR5->JD1_NUMRA
		JD1->JD1_DISCIP	:= TR5->JD1_DISCIP
		JD1->JD1_CODCUR	:= TR5->JD1_CODCUR
		JD1->JD1_DISEXT	:= TR5->JD1_DISEXT
		JD1->JD1_PERLET	:= TR5->JD1_PERLET
		JD1->JD1_CARGA	:= TR5->JD1_CARGA
		JD1->JD1_HABILI	:= TR5->JD1_HABILI
		JD1->JD1_NOTA	:= TR5->JD1_NOTA
		JD1->JD1_CONCEI	:= TR5->JD1_CONCEI
		JD1->JD1_CODINS	:= TR5->JD1_CODINS 
		JD1->JD1_CURPAD	:= Posicione("JAH",1,xFilial("JAH")+TR5->JD1_CODCUR,"JAH_CURSO") 
		JD1->( MsUnlock() )
	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza dados de Dispensa de Disciplina na tabela JCO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cRepeat <> TR5->JD1_NUMRA+TR5->JD1_CODCUR+TR5->JD1_PERLET+TR5->JD1_HABILI+TR5->JD1_DISCIP
		JCO->(dbSetOrder(1))		// RA + Curso + Perido Letivo + Disciplina
		If JCO->(dbSeek(xFilial("JCO")+TR5->JD1_NUMRA+TR5->JD1_CODCUR+TR5->JD1_PERLET+TR5->JD1_HABILI+TR5->JD1_DISCIP))
			RecLock("JCO",.F.)
			lAtuDados := .T.
		Else
			RecLock("JCO",.T.)
			lAtuDados := .T.
		EndIf
		
		If lAtuDados
			JCO->JCO_FILIAL := xFilial("JCO")
			JCO->JCO_NUMRA  := TR5->JD1_NUMRA
			JCO->JCO_CODCUR := TR5->JD1_CODCUR
			JCO->JCO_PERLET := TR5->JD1_PERLET
			JCO->JCO_HABILI := TR5->JD1_HABILI
			JCO->JCO_DISCIP := TR5->JD1_DISCIP
			JCO->JCO_MEDFIM := Posicione("JC7",4,xFilial("JC7")+TR5->JD1_NUMRA+TR5->JD1_CODCUR+TR5->JD1_DISCIP,"JC7_MEDFIM")
			JCO->JCO_MEDCON := Posicione("JC7",4,xFilial("JC7")+TR5->JD1_NUMRA+TR5->JD1_CODCUR+TR5->JD1_DISCIP,"JC7_MEDCON")
			JCO->JCO_DESMCO := Posicione("JC7",4,xFilial("JC7")+TR5->JD1_NUMRA+TR5->JD1_CODCUR+TR5->JD1_DISCIP,"JC7_DESMCO")
			JCO->JCO_CODINS := Posicione("JC7",4,xFilial("JC7")+TR5->JD1_NUMRA+TR5->JD1_CODCUR+TR5->JD1_DISCIP,"JC7_CODINS")
			JCO->JCO_ANOINS := Posicione("JC7",4,xFilial("JC7")+TR5->JD1_NUMRA+TR5->JD1_CODCUR+TR5->JD1_DISCIP,"JC7_ANOINS")
			if JCO->( FieldPos( "JCO_TIPCUR" ) ) > 0
				JCO->JCO_TIPCUR := Posicione("JC7",4,xFilial("JC7")+TR5->JD1_NUMRA+TR5->JD1_CODCUR+TR5->JD1_DISCIP,"JC7_TIPCUR")
			endif
			JCO->(MsUnLock())
		EndIf
		cRepeat := TR5->JD1_NUMRA+TR5->JD1_CODCUR+TR5->JD1_PERLET+TR5->JD1_HABILI+TR5->JD1_DISCIP
	Endif
	
	dbSelectArea("TR5")
	dbSkip()
EndDo

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACC010Fal³ Autor ³ Aline Correa do Vale  ³ Data ³ 10/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe as Faltas dos alunos no modelo de componentes        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACC010Fal()
local aAtivs	:= {}
local cPerLet	:= ""
local cHabilitacao := ""
local cTurma	:= ""
local cNumRa 	:= mv_par01
local cComp		:= GDFieldGet("JI6_COMP")
local cCodCur	:= GDFieldGet("JI6_CODCUR")
local cCodDis
local cCodAva

if oFolder:nOption <> nDlgHis
	Aviso( STR0023, STR0073, {"Ok"} )
	Return
endif
JI3->(dbSetOrder(2))
JI3->(msSeek(xFilial("JI3")+cCodCur+cComp))

cPerLet := JI3->JI3_PERLET
cHabilitacao := JI3->JI3_HABILI
JC7->( dbSetOrder(12) )
JC7->(msSeek(xFilial("JC7")+cNumRa+cCodCur+cPerLet+cHabilitacao))
cTurma := JC7->JC7_TURMA

JCH->( dbSetOrder(2) ) //JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+JCH_DISCIP
JAS->( dbSetOrder(7) ) //JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_COMP+JAS_CODDIS
JAS->(msSeek(xFilial("JAS")+cCodCur+cPerLet+cComp))
while xFilial("JAS")+cCodCur+cPerLet+cComp == JAS->(JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_COMP) .and. JAS->(!eof())
	cCodDis := JAS->JAS_CODDIS
	JCH->( dbSeek( xFilial("JCH") + cNumRa+ cCodCur+cPerlet+cHabilitacao+cTurma+cCodDis ) )

	while !JCH->( eof() ) .and. JCH->( JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+JCH_DISCIP ) == xFilial("JCH") + cNumRa+cCodCur+cPerlet+cHabilitacao+cTurma+cCodDis
	
		aAdd( aAtivs, {	JCH->JCH_DISCIP,;
						Posicione("JAE",1,xFilial("JAE")+JCH->JCH_DISCIP, "JAE_DESC"),;
						JCH->JCH_QTD} )
	
		JCH->( dbSkip() )
	
	end
	JAS->( dbSkip() )
enddo
	
if Empty(aAtivs)
	aAtivs := {{"", "", "", ""}}
endif

DEFINE MSDIALOG oDlgOpcao TITLE STR0019 FROM 00,00 TO 250,700 PIXEL  // "Faltas"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a ListBox com as opcoes de curso.                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		@ 15,05 LISTBOX oListOpcao Fields HEADER STR0064, STR0065, STR0019 SIZE 340,100 NOSCROLL OF oDlgOpcao PIXEL //"Disciplina","Descrição","Faltas"

		oListOpcao:SetArray(aAtivs)
		oListOpcao:bLine := { || {	aAtivs[oListOpcao:nAt,01],;
									aAtivs[oListOpcao:nAt,02],;
									aAtivs[oListOpcao:nAt,03] }}

ACTIVATE MSDIALOG oDlgOpcao ON INIT EnchoiceBar(oDlgOpcao, { || oDlgOpcao:End()}, { || oDlgOpcao:End() }) CENTER

Return 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACC010Ati³ Autor ³ Aline Correa do Vale  ³ Data ³ 14/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe as Atividades dos alunos no modelo de componentes    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACC010Ati()
local aAtivs	:= {}
local cPerLet	:= ""
local cHabilitacao := ""
local cTurma	:= ""
local cNumRa 	:= mv_par01
local cComp		:= GDFieldGet("JI6_COMP")
local cCodCur	:= GDFieldGet("JI6_CODCUR")
Local cCodDis       := "" 
Local cCodAva       := ""
Local oFontMens		
Local aTotais		:= {0,0,0,0,0,0}

DEFINE FONT oFontMens NAME "Arial" SIZE 07,17 BOLD

if oFolder:nOption <> nDlgHis
	Aviso( STR0023, STR0073, {"Ok"} )
	Return
endif
JI3->(dbSetOrder(2))
JI3->(msSeek(xFilial("JI3")+cCodCur+cComp))

cPerLet := JI3->JI3_PERLET
cHabilitacao := JI3->JI3_HABILI
JC7->( dbSetOrder(12) )
JC7->(msSeek(xFilial("JC7")+cNumRa+cCodCur+cPerLet+cHabilitacao))
cTurma := JC7->JC7_TURMA

JII->( dbSetOrder(1) ) //JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_COMP+JAS_CODDIS
JII->(msSeek(xFilial("JII")+cNumRa+cCodCur+cPerLet+cHabilitacao+cTurma+cComp))
JHY->( dbSetOrder(1) )
while xFilial("JII")+cNumRa+cCodCur+cPerLet+cHabilitacao+cTurma+cComp == JII->(JII_FILIAL+JII_NUMRA+JII_CODCUR+JII_PERLET+JII_HABILI+JII_TURMA+JII_COMP) .and. JII->(!eof())
	Aadd( aAtivs, { JII->JII_CODGRP, ;
		JII->JII_ATIVID,;
		Posicione("JHY", 1 , xFilial("JII") + JII->JII_CODGRP + JII->JII_ATIVID, "JHY_DESC" ), ;
		JII->JII_CARGA,;
		JII->JII_CREDIT,;
		If(!Empty(JII->JII_SITUAC), AcaX3Combo("JII_SITUAC",JII->JII_SITUAC), " ") }  )

	JII->( dbSkip() )
enddo
	
if Empty(aAtivs)
	aAtivs := {{"", "", "", "", "", ""}}
endif

//Chamada da função de 
aTotais := aClone(ACC010CTot(cCodCur,cPerLet,cHabilitacao,cTurma,cNumRa,cComp))

DEFINE MSDIALOG oDlgOpcao TITLE STR0068 FROM 00,00 TO 400,700 PIXEL  	// "Grupo de Atividades"

@ 015,002 SAY STR0085 SIZE 080,09 FONT oFontMens COLOR CLR_GRAY OF oDlgOpcao PIXEL	// "Totais do Componente"
@ 022,003 TO 078,347 PIXEL

@ 028,005 SAY STR0081 		SIZE 060,09 OF oDlgOpcao PIXEL					// "Créditos cumpridos: "
@ 028,065 MSGET aTotais[4] 	SIZE 040,07 PICTURE "@E 999999" OF oDlgOpcao PIXEL WHEN .F.

@ 040,005 SAY STR0082 		SIZE 060,09 OF oDlgOpcao PIXEL					// "Créditos pendentes: "
@ 040,065 MSGET aTotais[6]	SIZE 040,07 PICTURE "@E 999999" OF oDlgOpcao PIXEL WHEN .F.

@ 052,005 SAY STR0083 		SIZE 060,09 OF oDlgOpcao PIXEL					// "Carga horária cumpida: "
@ 052,065 MSGET aTotais[3] 	SIZE 040,07 PICTURE "@E 999999" OF oDlgOpcao PIXEL WHEN .F.

@ 064,005 SAY STR0084 		SIZE 060,09 OF oDlgOpcao PIXEL					// "Carga horária pendente: "
@ 064,065 MSGET aTotais[5]	SIZE 040,07 PICTURE "@E 999999" OF oDlgOpcao PIXEL WHEN .F.

// "Grupo","Atividade",  "Descrição","Carga Horaria", "Créditos", "Situação"
@ 82,04 LISTBOX oListOpcao Fields HEADER STR0072, STR0071, STR0065, STR0070, STR0069, STR0029 SIZE 343,115 NOSCROLL OF oDlgOpcao PIXEL

		oListOpcao:SetArray(aAtivs)
		oListOpcao:bLine := { || {	aAtivs[oListOpcao:nAt,01],;
									aAtivs[oListOpcao:nAt,02],;
									aAtivs[oListOpcao:nAt,03],;
									aAtivs[oListOpcao:nAt,04],;
									aAtivs[oListOpcao:nAt,05],;
									aAtivs[oListOpcao:nAt,06] }}

ACTIVATE MSDIALOG oDlgOpcao ON INIT EnchoiceBar(oDlgOpcao, { || oDlgOpcao:End()}, { || oDlgOpcao:End() }) CENTER

Return 
/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACC010CTot³ Autora³ Solange Zanardi       ³ Data ³ 20/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Totaliza creditos e cargas horarias para os componentes     ³±±
±±³          ³do curso                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACC010CTot()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACC010CTot(cCodCur,cPerLet,cHabili,cTurma,cRa,cComp) 
Local cQuery    	:= ""					// Query para execução
Local cArqTrb 		:= CriaTrab(,.F.)		// Nome do arquivo de trabalho
Local aTotais		:= {0,0,0,0,0,0}		// Array com os totais de crédito e carga horaria
Local cCodMod 		:= Posicione("JI3", 1, xFilial("JI3")+cCodCur+cPerLet+cHabili+cComp, "JI3_CODMOD")
Local cItsMod   	:= ""

Default cCodCur		:= ""
Default cPerLet		:= ""
Default cHabili		:= ""
Default cRa			:= ""
Default cComp 		:= ""

CursorWait()

//Busca os itens do modelo curricular associado ao componente que possuem o controle por atividade
dbSelectArea("JHW")
JHW->( dbSetOrder(1) ) //JHW_FILIAL+JHW_CODMOD+JHW_ITEMOD
if JHW->( dbSeek( xFilial("JHW")+cCodMod ) )
	while JHW->( !EoF() .and. JHW_FILIAL+JHW_CODMOD == xFilial("JHW")+cCodMod )
		if JHW->JHW_TPCONT == "2" //Se o tipo de controle for por atividade
			if empty(cItsMod)
				cItsMod += "'"+JHW_ITEMOD+"'"
			else
				cItsMod += ", '"+JHW_ITEMOD+"'"
			endif
		endif
		JHW->( dbSkip() )
	end
endif

//Busca os creditos e cargas das atividades do componente
If !Empty(cCodCur+cPerLet+cHabili)
	cQuery := " SELECT SUM(JI4_CARMIN) CARTOT, SUM(JI4_CREMIN) CRETOT "
	cQuery += " FROM "
	cQuery += " " + RetSQLName("JI4") + " JI4 "
	cQuery += " WHERE "
	cQuery += " JI4_FILIAL = '" + xFilial("JI4") + "' AND "
	cQuery += "	JI4_CODCUR = '" + cCodCur + "' AND "
	cQuery += "	JI4_PERLET = '" + cPerLet + "' AND "
	cQuery += "	JI4_HABILI = '" + cHabili + "' AND "
	cQuery += "	JI4_COMP   = '" + cComp + "' AND "
	if !empty(cItsMod)
		cQuery += "	JI4_ITEMOD IN (" + cItsMod + ") AND "
	endif
	cQuery += " JI4.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	DbUseArea( .T. , "TopConn" , TCGenQry( , , cQuery) , cArqTrb , .F. , .F. )
	If (cArqTrb)->( !eof() )
		aTotais[1] := (cArqTrb)->CARTOT
		aTotais[2] := (cArqTrb)->CRETOT
	EndIf
	(cArqTrb)->( DbCloseArea() )
EndIf

//Busca os creditos e cargas das atividades cumpridas pelo aluno
If !Empty(cCodCur+cPerLet+cHabili+cTurma+cRa)
	cQuery := " SELECT SUM(JII_CARGA) CARENT, SUM(JII_CREDIT) CREENT "
	cQuery += " FROM "
	cQuery += " " + RetSQLName("JII") + " JII "
	cQuery += " WHERE "
	cQuery += " JII_FILIAL = '" + xFilial("JII") + "' AND "
	cQuery += "	JII_NUMRA  = '" + cRa	  + "' AND "
	cQuery += "	JII_CODCUR = '" + cCodCur + "' AND "
	cQuery += "	JII_PERLET = '" + cPerLet + "' AND "
	cQuery += "	JII_HABILI = '" + cHabili + "' AND "
	cQuery += "	JII_TURMA  = '" + cTurma  + "' AND "
	cQuery += "	JII_COMP   = '" + cComp + "' AND "
	cQuery += " JII.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	DbUseArea( .T. , "TopConn" , TCGenQry( , , cQuery) , cArqTrb , .F. , .F. )
	If (cArqTrb)->( !eof() )
		aTotais[3] := (cArqTrb)->CARENT
		aTotais[4] := (cArqTrb)->CREENT
		aTotais[5] := If( (aTotais[1]-(cArqTrb)->CARENT) < 0 , 0 , (aTotais[1]-(cArqTrb)->CARENT) )
		aTotais[6] := If( (aTotais[2]-(cArqTrb)->CREENT) < 0 , 0 , (aTotais[2]-(cArqTrb)->CREENT) )
	EndIf
	(cArqTrb)->( DbCloseArea() )
EndIf
	
CursorArrow()

Return(aTotais)
                                                                      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MenuDEF  º Autor ³Karen Honda         º Data ³05/05/2009   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Implementa menu funcional                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Menus                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   aRotina  	:= {	{ OemtoAnsi(STR0002),"AxPesqui",  0 , 1},;	//"Pesquisar"
							{ OemtoAnsi(STR0003),"AcC010Man", 0 , 2} }	//"Visualizar"


Return aRotina
