#INCLUDE "plsa770.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSMGER.CH"
#INCLUDE "TCBROWSE.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA770 ³ Autor ³ Tulio Cesar            ³ Data ³ 14.09.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Tratamento para bloqueio automatico de familias.           ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSA770()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³05.02.2001³      ³ Guilherme   ³ Inclusao do parametro dDatFin         ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³06.02.2001³      ³ Michele     ³ Verifica se o usuario ja estava       ³±±±
±±³          ³      ³             ³ boloqueado                            ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³12.05.2004³      ³ Jota!       ³ reestruturacao da rotina para versao  ³±±±
±±³          ³      ³             ³ 8.11. Agora chama funcao generica.    ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA770(cmv_par01, cmv_par02, cmv_par03, cmv_par04,;
cmv_par05, cmv_par06, cmv_par07, cmv_par08,;
cmv_par09, cmv_par10, cmv_par11, cmv_par12,;
cmv_par13, cmv_par14, cmv_par15, cmv_par16,;
cmv_par17, cmv_par18, cmv_par19,cmv_par20, cmv_par21, cmv_par22,lJob)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis dos parametros...                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cIntDe	:= cmv_par01
Private cIntAte	:= cmv_par02
Private cGruDe	:= cmv_par03
Private cGruAte	:= cmv_par04
Private cMatrDe	:= cmv_par05
Private cMatrAte	:= cmv_par06
Private nBloFin	:= cmv_par07
Private dRefFin	:= cmv_par08
Private cMotFin	:= cmv_par09
Private nBloLim	:= cmv_par10
Private cMotLim	:= cmv_par11
Private nBloMai	:= cmv_par12
Private cMotMai	:= cmv_par13
Private cGrauPa	:= cmv_par14
Private nIdaMai	:= cmv_par15
Private nIdaUni	:= cmv_par16
Private dDatDe	:= cmv_par17
Private dDatAte	:= cmv_par18
Private dDatBlo	:= cmv_par19
Private nAcao		:= cmv_par20
Private nBlqCasa	:= cmv_par21
Private cMotCasa	:= cmv_par22
Private cA770ret := ''
Private INCLUI := .T.

DEFAULT lJob := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca dados dos parametros...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cMv_Par01 == Nil
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta perguntas                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CriaSX1()
	
	If !Pergunte("PLA770",.T.)
		Return(.F.)
	Endif
	
	//Parametros cadastrais.
	cIntDe   := mv_par01
	cIntAte  := mv_par02
	cGruDe   := mv_par03
	cGruAte  := mv_par04
	cMatrDe  := mv_par05
	cMatrAte := mv_par06
	
	// Relativos ao financeiro
	nBloFin  := mv_par07
	dRefFin  := mv_par08
	cMotFin  := mv_par09
	
	// Limete de permanencia no plano apos demissao ou aposentadoria.
	nBloLim  := mv_par10
	cMotLim  := mv_par11
	
	// Relativos a maioridade.
	nBloMai  := mv_par12
	cMotMai  := mv_par13
	cGrauPa  := mv_par14
	nIdaMai  := mv_par15
	nIdaUni  := mv_par16
	dDatDe   := mv_par17
	dDatAte  := mv_par18
	dDatBlo  := mv_par19
	
	If !lJob .And. Empty(nAcao) .And. !Empty(mv_par20)
		nAcao := mv_par20
	EndIf
	nBlqCasa	:= mv_par21
	cMotCasa	:= mv_par22
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa funcao que ira bloquear os contratos...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lJob
	
	A770Blo(cIntDe,cIntAte,cGruDe,cGruAte,cMatrDe,cMatrAte,dDatBlo,cMv_Par15,cMv_Par16,lJob)
Else
	
	Processa( {|| A770Blo(cIntDe,cIntAte,cGruDe,cGruAte,cMatrDe,cMatrAte,dDatBlo,cMv_Par15,cMv_Par16) }, STR0001) //"Processando..."
EndIf

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ A770BLO ³ Autor ³ Tulio Cesar            ³ Data ³ 14.09.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Bloqueia familias automaticamente de acordo com regras.    ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A770Blo(cIntDe,cIntAte,cGruDe,cGruAte,cMatrDe,cMatrAte,dDatBlo,cMv_Par15,cMv_Par16,lJob)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cInd    		:= CriaTrab(nil,.F.)
Local cOrdem    	:= ''
Local cFor			:= ''
Local nQtdMes 		:= 0
Local lBloqFam	 	:= .F.
Local nRecBA3		:= BA3->( Recno() )
Local nRecBA1		:= BA1->( Recno() )
Local cTitular 		:= SuperGetMv("MV_PLCDTIT")
Local nIdade		:= 0
Local aDadUsr		:= {}
Local aPosFin		:= {}
Local __cNivBlq		:= '0'
Local cMotBlo		:= ''
Local aRet			:= {}
Local aLog			:= {}
Local aRetMaior		:= {}
LOCAL cNewFor
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao de variaveis utilizadas no relatorio de emissao do LOG³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel   	:= "PLSA770"			// Nome do Arquivo utilizado no Spool
Local Titulo 	:= STR0002 //"Relatorio de análise de bloqueio de Família/Usuário"
Local cDesc1 	:= STR0003 //"Este programa irá emitir uma relação famílias e usuários encontradas"
Local cDesc2 	:= STR0004 //"no arquivo que atendam as regras dos parametros informados e"
Local cDesc3 	:= STR0005 //"serão posteriormente bloqueados."
Local nomeprog	:= "PLSA770.PRW"		// nome do programa
Local cString 	:= ""					// Alias utilizado na Filtragem
Local lDic    	:= .F. 					// Habilita/Desabilita Dicionario
Local lComp   	:= .F. 					// Habilita/Desabilita o Formato Comprimido/Expandido
Local lFiltro 	:= .F. 					// Habilita/Desabilita o Filtro
Local lGrav		:= .F.
Local nCont
Local cSQL			:= ""
LOCAL cTit
LOCAL cmat
Local nI
Local nReg
Local aFam			:= {}

Private Tamanho := "P"					// P/M/G
Private Limite  := 80					// 80/132/220
Private aReturn := { STR0006,;		//[1] Reservado para Formulario //"Zebrado"
	1,;				//[2] Reservado para N§ de Vias
	STR0007,;	//[3] Destinatario //"Administração"
	2,;				//[4] Formato => 1-Comprimido 2-Normal
	2,;	    		//[5] Midia   => 1-Disco 2-Impressora
	1,;				//[6] Porta ou Arquivo 1-LPT1... 4-COM1...
	"",;				//[7] Expressao do Filtro
	1 } 				//[8] Ordem a ser selecionada
	//[9]..[10]..[n] Campos a Processar (se houver)
Private m_pag   := 1					// Contador de Paginas
Private nLastKey:= 0					// Controla o cancelamento da SetPrint e SetDefault
Private cPerg   := "PLA770"				// Pergunta do Relatorio
Private aOrdem  := {}					// Ordem do Relatorio

DEFAULT lJob	  := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define ordem default no arquivo de contas a receber...              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SE1->(DbSetOrder(GETMV("MV_PLORDE1")))
BA1->( dbSetorder(01) )

If !lJob
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta dados para o IndRegua...                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cOrdem := "BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_MATRIC"
	
	cFor   := " BA3_FILIAL = '"+xFilial("BA3")+"' "
	cFor   += ".And. BA3_CODINT >= '"+cIntDe+"' .And. BA3_CODINT <= '"+cIntAte+"'"
	cFor   += ".And. BA3_CODEMP >= '"+cGruDe+"' .And. BA3_CODEMP <= '"+cGruAte+"'"
	cFor   += ".And. BA3_MATRIC >= '"+cMatrDe+"' .And. BA3_MATRIC <= '"+cMatrAte+"'"
	
	If ! ExistBlock("PLS770BL")
		cFor += " .And. BA3_MOTBLO = '"+Space(Len(BA3->BA3_MOTBLO))+"' "
	Else
		cNewFor := ExecBlock("PLS770BL",.F.,.F.)
		cFor += cNewFor
	Endif
	
	BA3->(IndRegua("BA3",cInd,cOrdem,nil,cFor,nil,.T.))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existem registros selecionados de acordo com parametro..³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BA3->(DbGoTop())
	
	If BA3->(Eof())
		Help("",1,"RECNO")
		BA3->(DbClearFilter())
		BA3->(RetIndex("BA3"))
		Return(.F.)
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seta a quantidade de registros...                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcRegua( BA3->(RecCount()) )
	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Top																	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFor   := "SELECT * FROM " + RetSQLName("BA3")
	cFor   += " WHERE BA3_FILIAL = '"+xFilial("BA3")+"' "
	cFor   += " And BA3_CODINT >= '"+cIntDe+"' And BA3_CODINT <= '"+cIntAte+"'"
	cFor   += " And BA3_CODEMP >= '"+cGruDe+"' And BA3_CODEMP <= '"+cGruAte+"'"
	cFor   += " And BA3_MATRIC >= '"+cMatrDe+"' And BA3_MATRIC <= '"+cMatrAte+"'"
	cFor   += " And BA3_MOTBLO = '"+Space(Len(BA3->BA3_MOTBLO))+"' "
	cFor   += " And D_E_L_E_T_ = ''"
	
	cFor := ChangeQuery(cFor )
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cFor),"TrbDesbl",.F.,.T.)
	
	TrbDesbl->(dbGoTop())
	
	dbSelectArea("BA3")
	dbSetOrder(1)
	dbSeek(xFilial("BA3")+TrbDesbl->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC))
	
	TrbDesbl->(dbCloseArea())
EndIf

BA3->(DbGoTop())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona Area de Vidas (BTS)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbselectArea("BTS")
BTS->(DbSetOrder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a verificacao das familias selecionadas...                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! BA3->(Eof())
	
	If !EMPTY(BA3->BA3_MOTBLO)
		BA3->(DbSkip())
		Loop
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ IncProc																³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lJob
		IncProc( STR0008+Transform((BA3->BA3_CODINT+BA3->BA3_CODEMP+BA3->BA3_MATRIC), __cPictFam) ) //"Analisando familia - "
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona o grupo empresa...                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BG9->(DbSetOrder(1))
	BG9->(DbSeek(xFilial("BG9")+BA3->BA3_CODEMP))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciono o contrato...                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(BA3->BA3_CONEMP)
		BT5->( dbSetorder(01) )
		BT5->( dbSeek(xFilial("BT5")+BA3->BA3_CODINT+BA3->BA3_CODEMP+BA3->BA3_CONEMP+BA3->BA3_VERCON) )
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciono o sub contrato...                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(BA3->BA3_SUBCON)
		BQC->( dbSetorder(01) )
		BQC->( dbSeek(xFilial("BT5")+BA3->BA3_CODINT+BA3->BA3_CODEMP+BA3->BA3_CONEMP+BA3->BA3_VERCON+BA3->BA3_SUBCON+BA3->BA3_VERSUB) )
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trata validade de usuarios demitidos / aposentados...               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nBloLim == 1
		If BA3->( FieldPos("BA3_LIMITE") ) > 0
			If BA3->BA3_TIPOUS == '2'
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se houve desligamento do titular por demissao ou aposentadoria |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(BA3->BA3_LIMITE)
					If (dTos(BA3->BA3_LIMITE) >= dTos(dDatDe) .and.;
						dTos(BA3->BA3_LIMITE) <= dTos(dDatAte))
						
						lBloqFam  := .T.
						__cNivBlq := '1'
					Endif
				Endif
			Endif
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida situacao financeira...                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  nBloFin == 1 .and. !lBloqFam
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona o titular da familia...                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BA1->( dbSeek(xFilial("BA1")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta matriz padrao com os dados do usuario...                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRet := PLSDADUSR(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"1",.F.,dDataBase,nil,nil,nil)
		If aRet[1]
			aDadUsr := PLSGETUSR()
		Else
			BA3->(DbSkip())
			lBloqFam := .F.
			Loop
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Avalia a posicao financeira da familia usando funcao generia.       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aPosFin := PLSVLDFIN(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),dRefFin,'','','',aDadUsr)
		
		If !aPosFin[1]
			// Para indicar o bloqueio
			lBloqFam := .T.
			__cNivBlq := '2'
		Endif
		
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica origem do bloqueio e posiciona o cadastro...               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If __cNivBlq == '1'
		cMotBlo := cMotLim
	Elseif __cNivBlq == '2'
		cMotBlo := cMotFin
	Endif
	BG1->( dbSetorder(01) )
	BG1->( MsSeek(xFilial("BG1")+cMotBlo) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A familia nao foi bloqueada, agora analiza regras individuais       ³
	//³ para ver se algum usuario sera bloqueado...                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If BA3->BA3_TIPOUS == '2' .AND. EMPTY(cTit)
		cTit := BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)
	EndIf
	
	If !lBloqFam
		
		If !EMPTY(BA3->BA3_GRPFAM)
			BA3->( DbSkip() )
			Loop
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa todos os usuarios da familia, exeto Titular.                     |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If BA1->(MsSeek(xFilial("BA1")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)))
			While	 BA1->( !Eof() ) .AND. ;
				BA1->BA1_FILIAL == xFilial("BA1") .AND. ;
				BA1->BA1_CODINT == BA3->BA3_CODINT .AND. ;
				BA1->BA1_CODEMP == BA3->BA3_CODEMP	.AND. ;
				BA1->BA1_MATRIC == BA3->BA3_MATRIC
				If !Empty(BA1->BA1_DATBLO) .OR. !Empty(BA1->BA1_MOTBLO) .OR. ;
					(BTS->(MsSeek(xFilial()+BA1->BA1_MATVID)) .and. BTS->BTS_INVALI = '1')
					BA1->( DbSkip() )
					Loop
				Endif
				
				// Regra 1 - Maioriadade. Caso seja considerado via perguntas.
				If nBloMai == 1
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se deve desconsiderar o bloqueio por maioridade de deficiente físico
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If BTS->BTS_DEFFIS == "1"
						If BQC->(FieldPos("BQC_BQDEFI")) > 0
							If BQC->BQC_BQDEFI == "1"
								BA1->( DbSkip() )
								Loop
							EndIf
						EndIf
					EndIf
					
					// Caso seja um dependente selecionado.
					If BA1->BA1_TIPUSU # cTitular .AND. BA1->BA1_GRAUPA $ cGrauPa
						// Trata a maioridade para universitarios...
						If nIdaUni == 0
							aRetMaior	:= Maioridade()
							nIdaUni		:= aRetMaior[1]
						ELSE
							nIdaUni := nIdaMai
						Endif
						If BA1->BA1_UNIVER == "1" .AND. nIdaUni > 0
							If	nIdaUni >= ( (dDatDe  - BA1->BA1_DATNAS) / 365.25 ) .AND.;
								nIdaUni <= ( (dDatAte - BA1->BA1_DATNAS) / 365.25 )
								
								If Empty(dDatBlo)
									dDatBlo := BA1->BA1_DATNAS + (nIdaMai * 365.25)
									If SubStr(DtoC(dDatBlo),1,5) == "31/12" .OR. CtoD(SubStr(DtoC(dDatBlo),1,6)+"2000") < CtoD(SubStr(DtoC(BA1->BA1_DATNAS),1,6)+"2000")
										dDatBlo+=1
									Else
										dDatBlo-=1
									Endif
									PL260BLOUS("BA1",BA1->( Recno() ),4,.T.,cMotMai,dDatBlo,BG1->BG1_BLOFAT,Nil,nAcao,aLog,@lGrav,.F.) // Efetua o bloqueio, caso nAcao == 2
									If lGrav .And. nAcao == 1		// Analisa e nao bloqueia
										Aadd( aLog, STR0009) //" -----------> BLOQUEIO POR MAIORIDADE UNIVERSITÁRIA"
										Aadd( aLog, STR0010 + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) ) //" Matricula--> "
										Aadd( aLog, STR0011 + BA1->BA1_NOMUSR ) //" Nome-------> "
										Aadd( aLog, STR0012 + cMotMai ) //" Motivo-----> "
										Aadd( aLog, STR0013 + DtoC(BA1->BA1_DATNAS) ) //" Nascimento-> "
										Aadd( aLog, STR0014 + DtoC(dDatBlo) ) //" Bloqueio---> "
										Aadd( aLog, STR0015 + AllTrim(StrZero( INT( (dDataBase - BA1->BA1_DATNAS) / 365.25 ),3)) ) //" Idade Hoje-> "
										Aadd( aLog, STR0016 + AllTrim(StrZero( INT( (dDatBlo   - BA1->BA1_DATNAS) / 365.25 ),3)) ) //" Idade Bloq-> "
										If Len(aRetMaior) > 0
											Aadd( aLog, STR0017 + aRetMaior[2] ) //" Nivel------> "
										Endif
										Aadd( aLog, " ")
									ElseIf lGrav .And. nAcao == 3
										Aadd( aLog, { "BA1", BA1->( Recno() ),cMotMai,dDatBlo,BG1->BG1_BLOFAT } )
									Endif
									dDatBlo := CtoD("//")
								Else
									PL260BLOUS("BA1",BA1->( Recno() ),4,.T.,cMotMai,dDatBlo,BG1->BG1_BLOFAT,Nil,nAcao,aLog,@lGrav,.F.) //Efetua o bloqueio, caso nAcao == 2
									If lGrav .And. nAcao == 1 // Analisa e nao bloqueia
										Aadd( aLog, STR0009)//" -----------> BLOQUEIO POR MAIORIDADE UNIVERSITÁRIA"
										Aadd( aLog, STR0010 + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) )//" Matricula--> "
										Aadd( aLog, STR0011 + BA1->BA1_NOMUSR )//" Nome-------> "
										Aadd( aLog, STR0012 + cMotMai )//" Motivo-----> "
										Aadd( aLog, STR0013 + DtoC(BA1->BA1_DATNAS) )//" Nascimento-> "
										Aadd( aLog, STR0014 + DtoC(dDatBlo) )//" Bloqueio---> "
										Aadd( aLog, STR0015 + AllTrim(StrZero( INT( (dDataBase - BA1->BA1_DATNAS) / 365.25 ),3)) )//" Idade Hoje-> "
										Aadd( aLog, STR0016 + AllTrim(StrZero( INT( (dDatBlo   - BA1->BA1_DATNAS) / 365.25 ),3)) )//" Idade Bloq-> "
										If Len(aRetMaior) > 0
											Aadd( aLog, STR0017 + aRetMaior[2] )//" Nivel------> "
										Endif
										Aadd( aLog, " ")
									ElseIf lGrav .And. nAcao == 3
										Aadd( aLog, { "BA1", BA1->( Recno() ),cMotMai,dDatBlo,BG1->BG1_BLOFAT } )
									Endif
								Endif
							Endif
							nIdaUni := IIF(cMv_Par16==Nil,Mv_Par16,cMv_Par16)
						Endif
						
						// Trata a maioridade quando nao universitarios...
						If nIdaMai == 0
							aRetMaior	:= Maioridade()
							nIdaMai		:= aRetMaior[1]
						Endif
						If BA1->BA1_UNIVER <> "1" .AND. nIdaMai > 0
							If	nIdaMai >= ( (dDatDe  - BA1->BA1_DATNAS) / 365.25 ) .AND.;
								nIdaMai <= ( (dDatAte - BA1->BA1_DATNAS) / 365.25 )
								If Empty(dDatBlo)
									dDatBlo := BA1->BA1_DATNAS + (nIdaMai * 365.25)
									If SubStr(DtoC(dDatBlo),1,5) == "31/12" .OR. CtoD(SubStr(DtoC(dDatBlo),1,6)+"2000") < CtoD(SubStr(DtoC(BA1->BA1_DATNAS),1,6)+"2000")
										dDatBlo+=1
									Else
										dDatBlo-=1
									Endif
									PL260BLOUS("BA1",BA1->( Recno() ),4,.T.,cMotMai,dDatBlo,BG1->BG1_BLOFAT,Nil,nAcao,aLog,@lGrav,.F.) // Efetua o bloqueio, caso nAcao == 2
									If lGrav .And. nAcao == 1		// Analisa e nao bloqueia
										Aadd( aLog, STR0018)//" -----------> BLOQUEIO POR MAIORIDADE"
										Aadd( aLog, STR0010 + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) )//" Matricula--> "
										Aadd( aLog, STR0011 + BA1->BA1_NOMUSR )//" Nome-------> "
										Aadd( aLog, STR0012 + cMotMai )//" Motivo-----> "
										Aadd( aLog, STR0013 + DtoC(BA1->BA1_DATNAS) )//" Nascimento-> "
										Aadd( aLog, STR0014 + DtoC(dDatBlo) )//" Bloqueio---> "
										Aadd( aLog, STR0015 + AllTrim(StrZero( INT( (dDataBase - BA1->BA1_DATNAS) / 365.25 ),3)) )//" Idade Hoje-> "
										Aadd( aLog, STR0016 + AllTrim(StrZero( INT( (dDatBlo   - BA1->BA1_DATNAS) / 365.25 ),3)) )//" Idade Bloq-> "
										If Len(aRetMaior) > 0
											Aadd( aLog, " Nivel------> " + aRetMaior[2] )
										Endif
										Aadd( aLog, " ")
									ElseIf lGrav .And. nAcao == 3
										Aadd( aLog, { "BA1", BA1->( Recno() ),cMotMai,dDatBlo,BG1->BG1_BLOFAT } )
									Endif
									dDatBlo := CtoD("//")
								Else
									PL260BLOUS("BA1",BA1->( Recno() ),4,.T.,cMotMai,dDatBlo,BG1->BG1_BLOFAT,Nil,nAcao,aLog,@lGrav,.F.) // Efetua o bloqueio, caso nAcao == 2
									If lGrav .And. nAcao == 1		// Analisa e nao bloqueia
										Aadd( aLog, STR0018) //" -----------> BLOQUEIO POR MAIORIDADE"
										Aadd( aLog, STR0010 + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) ) //" Matricula--> "
										Aadd( aLog, STR0011 + BA1->BA1_NOMUSR ) //" Nome-------> "
										Aadd( aLog, STR0012 + cMotMai ) //" Motivo-----> "
										Aadd( aLog, STR0013 + DtoC(BA1->BA1_DATNAS) ) //" Nascimento-> "
										Aadd( aLog, STR0014 + DtoC(dDatBlo) ) //" Bloqueio---> "
										Aadd( aLog, STR0015 + AllTrim(StrZero( INT( (dDataBase - BA1->BA1_DATNAS) / 365.25 ),3)) ) //" Idade Hoje-> "
										Aadd( aLog, STR0016 + AllTrim(StrZero( INT( (dDatBlo   - BA1->BA1_DATNAS) / 365.25 ),3)) ) //" Idade Bloq-> "
										If Len(aRetMaior) > 0
											Aadd( aLog, STR0017 + aRetMaior[2] ) //" Nivel------> "
										Endif
										Aadd( aLog, " ")
									ElseIf lGrav .And. nAcao == 3
										Aadd( aLog, { "BA1", BA1->( Recno() ),cMotMai,dDatBlo,BG1->BG1_BLOFAT } )
									Endif
								Endif
							Endif
							nIdaMai := IIF(cMv_Par15==Nil,Mv_Par15,cMv_Par15)
						Endif
					Endif
				ENDIF
				If nBlqCasa == 1	//BLOQUEIO POR CASAMENTO
					If !Empty(BA1->BA1_DATCAS) .AND. BA1->BA1_GRAUPA $ MV_PAR14
						dDatBlo := BA1->BA1_DATCAS
						BG1->( MsSeek(xFilial("BG1")+cMotCasa) )
						PL260BLOUS("BA1",BA1->( Recno() ),4,.T.,cMotCasa,dDatBlo,BG1->BG1_BLOFAT,Nil,nAcao,aLog,@lGrav,.F.) // Efetua o bloqueio, caso nAcao == 2
						If	lGrav .And. nAcao == 1		// Analisa e nao bloqueia
							Aadd( aLog, STR0021) //" -----------> BLOQUEIO POR CASAMENTO"
							Aadd( aLog, STR0010 + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) ) //" Matricula--> "
							Aadd( aLog, STR0011 + BA1->BA1_NOMUSR ) //" Nome-------> "
							Aadd( aLog, STR0012 + cMotCasa ) //" Motivo-----> "
							Aadd( aLog, STR0022 + DtoC(BA1->BA1_DATCAS) ) //" Casamento-> "
							Aadd( aLog, STR0014 + DtoC(dDatBlo) ) //" Bloqueio---> "
							Aadd( aLog, " ")
						ElseIf lGrav .And. nAcao == 3
							Aadd( aLog, { "BA1", BA1->( Recno() ),cMotMai,dDatBlo,BG1->BG1_BLOFAT } )
						EndIf
					EndIf
				Endif
				BA1->( dbSkip() )
			Enddo
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Testa se a familia deve ser bloqueada...                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se a familia fizer parte de grupo familiar não efetua o bloqueio    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !EMPTY(BA3->BA3_GRPFAM)
			BA3->( DbSkip() )
			Loop
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona o titular da familia...                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BA1->( MsSeek(xFilial("BA1")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Para cada familia lida verifico bloqueio...                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(dDatBlo)
			If __cNivBlq == '1'
				dDatBlo := BA3->BA3_LIMITE		// Limite DEMITIDOS / APOSENTADOS
			Elseif __cNivBlq == '2'
				dDatBlo := dDataBase			// Finaneiro
			Endif
			PL260BLOCO("BA3",BA3->(RecNo()),4,.T.,cMotBlo,dDatBlo,BG1->BG1_BLOFAT,nAcao,aLog,@lGrav,.T.,.F.) // Efetua o bloqueio, caso nAcao == 2
			If lGrav .And. nAcao == 1		// Analisa e nao bloqueia
				If __cNivBlq == '1'
					Aadd( aLog, STR0019) //" -----------> BLOQUEIO DA FAMÍLIA POR LIMITE DEMITIDOS/APOSENTADOS"
				Elseif __cNivBlq == '2'
					Aadd( aLog, STR0020) //" -----------> BLOQUEIO DA FAMÍLIA POR MOTIVO FINANCEIRO"
				Endif
				Aadd( aLog, STR0010 + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) ) //" Matricula--> "
				Aadd( aLog, STR0011 + BA1->BA1_NOMUSR ) //" Nome-------> "
				Aadd( aLog, STR0012 + cMotMai ) //" Motivo-----> "
				Aadd( aLog, STR0013 + DtoC(BA1->BA1_DATNAS) ) //" Nascimento-> "
				Aadd( aLog, STR0014 + DtoC(dDatBlo) ) //" Bloqueio---> "
				Aadd( aLog, STR0015 + AllTrim(StrZero( INT( (dDataBase - BA1->BA1_DATNAS) / 365.25 ),3)) ) //" Idade Hoje-> "
				Aadd( aLog, STR0016 + AllTrim(StrZero( INT( (dDatBlo   - BA1->BA1_DATNAS) / 365.25 ),3)) ) //" Idade Bloq-> "
				If Len(aRetMaior) > 0
					Aadd( aLog, STR0017 + aRetMaior[2] ) //" Nivel------> "
				Endif
				Aadd( aLog, " ")
			ElseIf lGrav .And. nAcao == 3
				Aadd( aLog, { "BA1", BA1->( Recno() ),cMotMai,dDatBlo,BG1->BG1_BLOFAT } )
			Endif
			dDatBlo := CtoD("//")
		Else
			PL260BLOCO("BA3",BA3->(RecNo()),4,.T.,cMotBlo,dDatBlo,BG1->BG1_BLOFAT,nAcao,aLog,@lGrav,.T.,.F.) // Efetua o bloqueio, caso nAcao == 2
			If lGrav .And. nAcao == 1		// Analisa e nao bloqueia
				If __cNivBlq == '1'
					Aadd( aLog, STR0019)//" -----------> BLOQUEIO DA FAMÍLIA POR LIMITE DEMITIDOS/APOSENTADOS"
				Elseif __cNivBlq == '2'
					Aadd( aLog, STR0020)//" -----------> BLOQUEIO DA FAMÍLIA POR MOTIVO FINANCEIRO"
				Endif
				Aadd( aLog, STR0010 + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) )//" Matricula--> "
				Aadd( aLog, STR0011 + BA1->BA1_NOMUSR )//" Nome-------> "
				Aadd( aLog, STR0012 + cMotMai )//" Motivo-----> "
				Aadd( aLog, STR0013 + DtoC(BA1->BA1_DATNAS) )//" Nascimento-> "
				Aadd( aLog, STR0014 + DtoC(dDatBlo) )//" Bloqueio---> "
				Aadd( aLog, STR0015 + AllTrim(StrZero( INT( (dDataBase - BA1->BA1_DATNAS) / 365.25 ),3)) )//" Idade Hoje-> "
				Aadd( aLog, STR0016 + AllTrim(StrZero( INT( (dDatBlo   - BA1->BA1_DATNAS) / 365.25 ),3)) )//" Idade Bloq-> "
				If Len(aRetMaior) > 0
					Aadd( aLog, STR0017 + aRetMaior[2] )//" Nivel------> "
				Endif
				Aadd( aLog, " ")
			ElseIf lGrav .And. nAcao == 3
				Aadd( aLog, { "BA1", BA1->( Recno() ),cMotMai,dDatBlo,BG1->BG1_BLOFAT } )
			Endif
		Endif
	Endif
	
	BA3->(DbSkip())
	lBloqFam := .F.
	cTit := ""
EndDo

BA3->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Bloqueio automático das familias que fazem parte do grupo familiar                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//INICIO

If BA3->(FieldPos("BA3_GRPFAM")) > 0
	
	cFor   := " SELECT * FROM " + RetSQLName("BA3")
	cFor   += " WHERE BA3_FILIAL = '"+xFilial("BA3")+"' "
	cFor   += " And BA3_CODINT >= '"+cIntDe+"' And BA3_CODINT <= '"+cIntAte+"'"
	cFor   += " And BA3_CODEMP >= '"+cGruDe+"' And BA3_CODEMP <= '"+cGruAte+"'"
	cFor   += " And BA3_MATRIC >= '"+cMatrDe+"' And BA3_MATRIC <= '"+cMatrAte+"'"
	cFor   += " And D_E_L_E_T_ = ''"
	cFor   += " ORDER BY BA3_CODEMP"
	cFor := ChangeQuery(cFor )
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cFor),"TrbDe",.F.,.T.)
	
	TrbDe->(dbGotop())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existem registros selecionados de acordo com parametro..³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	While !TrbDe->(EOF())
		AaDd(aFam, TrbDe->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC))
		TrbDe->(dbSkip())
	EndDo
	
	TrbDe->(dbCloseArea())
	
	nReg := LEN(aFam)
	
	For nI := 1 To nReg
		
		cFamPrin := aFam[nI]
		
		cSQL := "SELECT BA3_CODINT,BA3_CODEMP, BA3_MATRIC, BA3_GRPFAM, BA3_BLOFAT,R_E_C_N_O_ FROM " + RetSQLName("BA3")
		
		If AllTrim( TCGetDB() ) == "ORACLE"
			cSQL  += " WHERE SUBSTR(BA3_GRPFAM,1,14) = '" + cFamPrin + "' AND D_E_L_E_T_ = ''"
			cSQL  += " OR BA3_CODINT || BA3_CODEMP || BA3_MATRIC = '"  + cFamPrin + "' AND D_E_L_E_T_ = ''"
		Else
			cSQL  += "  WHERE SUBSTRING(BA3_GRPFAM,1,14) = '" + cFamPrin + "' AND D_E_L_E_T_ = ''"
			cSQL  += " OR BA3_CODINT + BA3_CODEMP + BA3_MATRIC = '"  + cFamPrin + "' AND D_E_L_E_T_ = ''"
		Endif
		
		cSQL := ChangeQuery(cSQL)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbBL",.F.,.T.)
		
		Count To nQuant
		
		If nQuant > 1
			
			TrbBL->(dbGoTop())
			
			While !TrbBL->(EOF())
				If TrbBL->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC) == cFamPrin
					If !EMPTY(TrbBL->BA3_BLOFAT)
						lBloqFam := .T.
						EXIT
					EndIf
				EndIf
				
				TrbBL->(dbSkip())
			EndDo
			
			TrbBL->(dbGoTop())
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ se no bloqueio automático a familia principal do grupo familiar não for bloqueada
			//  será feito o bloqueio por beneficiário de todos os beneficiário que fazem parte
			//  do grupo familiar de acordo com as regras
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lBloqFam
				
				If BG3->(FieldPos("BG3_BQGPFM")) > 0
					
					dbSelectArea("BG3")
					dbSetOrder(1)
					If dbSeek(xFilial("BG3")+cMotMai)
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se este motivo de bloqueio permite bloquear os beneficiários do grupo familiar
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If BG3->BG3_BQGPFM == "1"
							
							For nCont := 1 To nQuant
								
								if BA1->( MsSeek(xFilial("BA1")+TrbBL->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)) )
									While 	BA1->(!Eof() ) .AND.;
										BA1->BA1_FILIAL == xFilial("BA1") .AND.;
										BA1->BA1_CODINT == TrbBL->BA3_CODINT	.AND.;
										BA1->BA1_CODEMP == TrbBL->BA3_CODEMP	.AND.;
										BA1->BA1_MATRIC == TrbBL->BA3_MATRIC
										
										If 	(!Empty(BA1->BA1_DATBLO) .OR. !Empty(BA1->BA1_MOTBLO)) .OR.;
											(BTS->(MsSeek(xFilial()+BA1->BA1_MATVID)) .and. BTS->BTS_INVALI = '1')
											BA1->( DbSkip() )
											Loop
										Endif
										
										// Regra 1 - Maioriadade. Caso seja considerado via perguntas.
										If nBloMai == 1
											
											// Caso seja um dependente selecionado.
											If BA1->BA1_TIPUSU # cTitular .AND. BA1->BA1_GRAUPA $ cGrauPa
												// Trata a maioridade para universitarios...
												If nIdaUni == 0
													aRetMaior	:= Maioridade()
													nIdaUni		:= aRetMaior[1]
												ELSE
													nIdaUni := nIdaMai
												Endif
												
												//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
												//³ Verifica se deve desconsiderar o bloqueio por maioridade de deficiente físico
												//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
												If BTS->BTS_DEFFIS == "1"
													If BQC->(FieldPos("BQC_BQDEFI")) > 0
														If BQC->BQC_BQDEFI == "1"
															BA1->( DbSkip() )
															Loop
														EndIf
													EndIf
												EndIf
												
												If BA1->BA1_UNIVER == "1" .AND. nIdaUni > 0
													If	nIdaUni >= ( (dDatDe  - BA1->BA1_DATNAS) / 365.25 ) .AND.;
														nIdaUni <= ( (dDatAte - BA1->BA1_DATNAS) / 365.25 )
														
														If Empty(dDatBlo)
															dDatBlo := BA1->BA1_DATNAS + (nIdaMai * 365.25)
															If SubStr(DtoC(dDatBlo),1,5) == "31/12" .OR. CtoD(SubStr(DtoC(dDatBlo),1,6)+"2000") < CtoD(SubStr(DtoC(BA1->BA1_DATNAS),1,6)+"2000")
																dDatBlo+=1
															Else
																dDatBlo-=1
															Endif
															PL260BLOUS("BA1",BA1->( Recno() ),4,.T.,cMotMai,dDatBlo,BG1->BG1_BLOFAT,Nil,nAcao,aLog,@lGrav,.F.) // Efetua o bloqueio, caso nAcao == 2
															If lGrav .And. nAcao == 1		// Analisa e nao bloqueia
																Aadd( aLog, STR0009) //" -----------> BLOQUEIO POR MAIORIDADE UNIVERSITÁRIA"
																Aadd( aLog, STR0010 + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) ) //" Matricula--> "
																Aadd( aLog, STR0011 + BA1->BA1_NOMUSR ) //" Nome-------> "
																Aadd( aLog, STR0012 + cMotMai ) //" Motivo-----> "
																Aadd( aLog, STR0013 + DtoC(BA1->BA1_DATNAS) ) //" Nascimento-> "
																Aadd( aLog, STR0014 + DtoC(dDatBlo) ) //" Bloqueio---> "
																Aadd( aLog, STR0015 + AllTrim(StrZero( INT( (dDataBase - BA1->BA1_DATNAS) / 365.25 ),3)) ) //" Idade Hoje-> "
																Aadd( aLog, STR0016 + AllTrim(StrZero( INT( (dDatBlo   - BA1->BA1_DATNAS) / 365.25 ),3)) ) //" Idade Bloq-> "
																If Len(aRetMaior) > 0
																	Aadd( aLog, STR0017 + aRetMaior[2] ) //" Nivel------> "
																Endif
																Aadd( aLog, " ")
															ElseIf lGrav .And. nAcao == 3
																Aadd( aLog, { "BA1", BA1->( Recno() ),cMotMai,dDatBlo,BG1->BG1_BLOFAT } )
															Endif
															dDatBlo := CtoD("//")
														Else
															PL260BLOUS("BA1",BA1->( Recno() ),4,.T.,cMotMai,dDatBlo,BG1->BG1_BLOFAT,Nil,nAcao,aLog,@lGrav,.F.) //Efetua o bloqueio, caso nAcao == 2
															If lGrav .And. nAcao == 1 // Analisa e nao bloqueia
																Aadd( aLog, STR0009)//" -----------> BLOQUEIO POR MAIORIDADE UNIVERSITÁRIA"
																Aadd( aLog, STR0010 + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) )//" Matricula--> "
																Aadd( aLog, STR0011 + BA1->BA1_NOMUSR )//" Nome-------> "
																Aadd( aLog, STR0012 + cMotMai )//" Motivo-----> "
																Aadd( aLog, STR0013 + DtoC(BA1->BA1_DATNAS) )//" Nascimento-> "
																Aadd( aLog, STR0014 + DtoC(dDatBlo) )//" Bloqueio---> "
																Aadd( aLog, STR0015 + AllTrim(StrZero( INT( (dDataBase - BA1->BA1_DATNAS) / 365.25 ),3)) )//" Idade Hoje-> "
																Aadd( aLog, STR0016 + AllTrim(StrZero( INT( (dDatBlo   - BA1->BA1_DATNAS) / 365.25 ),3)) )//" Idade Bloq-> "
																If Len(aRetMaior) > 0
																	Aadd( aLog, STR0017 + aRetMaior[2] )//" Nivel------> "
																Endif
																Aadd( aLog, " ")
															ElseIf lGrav .And. nAcao == 3
																Aadd( aLog, { "BA1", BA1->( Recno() ),cMotMai,dDatBlo,BG1->BG1_BLOFAT } )
															Endif
														Endif
													Endif
													nIdaUni := IIF(cMv_Par16==Nil,Mv_Par16,cMv_Par16)
												Endif
												
												// Trata a maioridade quando nao universitarios...
												If nIdaMai == 0
													aRetMaior	:= Maioridade()
													nIdaMai		:= aRetMaior[1]
												Endif
												If BA1->BA1_UNIVER <> "1" .AND. nIdaMai > 0
													If	nIdaMai >= ( (dDatDe  - BA1->BA1_DATNAS) / 365.25 ) .AND.;
														nIdaMai <= ( (dDatAte - BA1->BA1_DATNAS) / 365.25 )
														
														If Empty(dDatBlo)
															dDatBlo := BA1->BA1_DATNAS + (nIdaMai * 365.25)
															If SubStr(DtoC(dDatBlo),1,5) == "31/12" .OR. CtoD(SubStr(DtoC(dDatBlo),1,6)+"2000") < CtoD(SubStr(DtoC(BA1->BA1_DATNAS),1,6)+"2000")
																dDatBlo+=1
															Else
																dDatBlo-=1
															Endif
															PL260BLOUS("BA1",BA1->( Recno() ),4,.T.,cMotMai,dDatBlo,BG1->BG1_BLOFAT,Nil,nAcao,aLog,@lGrav,.F.) // Efetua o bloqueio, caso nAcao == 2
															If lGrav .And. nAcao == 1		// Analisa e nao bloqueia
																Aadd( aLog, STR0018)//" -----------> BLOQUEIO POR MAIORIDADE"
																Aadd( aLog, STR0010 + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) )//" Matricula--> "
																Aadd( aLog, STR0011 + BA1->BA1_NOMUSR )//" Nome-------> "
																Aadd( aLog, STR0012 + cMotMai )//" Motivo-----> "
																Aadd( aLog, STR0013 + DtoC(BA1->BA1_DATNAS) )//" Nascimento-> "
																Aadd( aLog, STR0014 + DtoC(dDatBlo) )//" Bloqueio---> "
																Aadd( aLog, STR0015 + AllTrim(StrZero( INT( (dDataBase - BA1->BA1_DATNAS) / 365.25 ),3)) )//" Idade Hoje-> "
																Aadd( aLog, STR0016 + AllTrim(StrZero( INT( (dDatBlo   - BA1->BA1_DATNAS) / 365.25 ),3)) )//" Idade Bloq-> "
																If Len(aRetMaior) > 0
																	Aadd( aLog, " Nivel------> " + aRetMaior[2] )
																Endif
																Aadd( aLog, " ")
															ElseIf lGrav .And. nAcao == 3
																Aadd( aLog, { "BA1", BA1->( Recno() ),cMotMai,dDatBlo,BG1->BG1_BLOFAT } )
															Endif
															dDatBlo := CtoD("//")
														Else
															PL260BLOUS("BA1",BA1->( Recno() ),4,.T.,cMotMai,dDatBlo,BG1->BG1_BLOFAT,Nil,nAcao,aLog,@lGrav,.F.) // Efetua o bloqueio, caso nAcao == 2
															
															If lGrav .And. nAcao == 1		// Analisa e nao bloqueia
																Aadd( aLog, STR0018) //" -----------> BLOQUEIO POR MAIORIDADE"
																Aadd( aLog, STR0010 + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) ) //" Matricula--> "
																Aadd( aLog, STR0011 + BA1->BA1_NOMUSR ) //" Nome-------> "
																Aadd( aLog, STR0012 + cMotMai ) //" Motivo-----> "
																Aadd( aLog, STR0013 + DtoC(BA1->BA1_DATNAS) ) //" Nascimento-> "
																Aadd( aLog, STR0014 + DtoC(dDatBlo) ) //" Bloqueio---> "
																Aadd( aLog, STR0015 + AllTrim(StrZero( INT( (dDataBase - BA1->BA1_DATNAS) / 365.25 ),3)) ) //" Idade Hoje-> "
																Aadd( aLog, STR0016 + AllTrim(StrZero( INT( (dDatBlo   - BA1->BA1_DATNAS) / 365.25 ),3)) ) //" Idade Bloq-> "
																If Len(aRetMaior) > 0
																	Aadd( aLog, STR0017 + aRetMaior[2] ) //" Nivel------> "
																Endif
																Aadd( aLog, " ")
															ElseIf lGrav .And. nAcao == 3
																Aadd( aLog, { "BA1", BA1->( Recno() ),cMotMai,dDatBlo,BG1->BG1_BLOFAT } )
															Endif
														Endif
													Endif
													nIdaMai := IIF(cMv_Par15==Nil,Mv_Par15,cMv_Par15)
												Endif
											Endif
											BA1->(dbSkip())
										ENDIF
										If nBlqCasa == 1	//BLOQUEIO POR CASAMENTO
											If !Empty(BA1->BA1_DATCAS) .AND. BA1->BA1_GRAUPA  $ MV_PAR14
												dDatBlo := BA1->BA1_DATCAS
												BG1->( MsSeek(xFilial("BG1")+cMotCasa) )
												PL260BLOUS("BA1",BA1->( Recno() ),4,.T.,cMotCasa,dDatBlo,BG1->BG1_BLOFAT,Nil,nAcao,aLog,@lGrav,.F.) // Efetua o bloqueio, caso nAcao == 2
												If lGrav .And. nAcao == 1		// Analisa e nao bloqueia
													Aadd( aLog, STR0021) //" -----------> BLOQUEIO POR CASAMENTO"
													Aadd( aLog, STR0010 + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) ) //" Matricula--> "
													Aadd( aLog, STR0011 + BA1->BA1_NOMUSR ) //" Nome-------> "
													Aadd( aLog, STR0012 + cMotCasa ) //" Motivo-----> "
													Aadd( aLog, STR0022 + DtoC(BA1->BA1_DATCAS) ) //" Casamento-> "
													Aadd( aLog, STR0014 + DtoC(dDatBlo) ) //" Bloqueio---> "
													Aadd( aLog, " ")
												ElseIf lGrav .And. nAcao == 3
													Aadd( aLog, { "BA1", BA1->( Recno() ),cMotMai,dDatBlo,BG1->BG1_BLOFAT } )
												EndIf
											EndIf
										Endif
									EndDo
									BA1->(dbSkip())
								EndIf
								TrbBL->(dbSkip())
							Next
						EndIf
					EndIf
				EndIf
			Else
				
				If BG3->(FieldPos("BG3_BQGPFM")) > 0
					
					dbSelectArea("BG3")
					dbSetOrder(1)
					If dbSeek(xFilial("BG3")+cMotMai)
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se este motivo de bloqueio permite bloquear os beneficiários do grupo familiar
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If BG1->BG1_BQGPFM == "1"
							
							//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Se a familia principal do grupo familiar for bloqueda no bloqueio automático
							//  todos os os beneficiários de todas as familias que fazem parte do grupo familiar
							//  serão bloqueados
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							BA1->( MsSeek(xFilial("BA1")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)) )
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Para cada familia lida verifico bloqueio...                         ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If Empty(dDatBlo)
								If __cNivBlq == '1'
									dDatBlo := BA3->BA3_LIMITE		// Limite DEMITIDOS / APOSENTADOS
								Elseif __cNivBlq == '2'
									dDatBlo := dDataBase			// Finaneiro
								Endif
								
								PlsGrpFam(.F.,.T.,cFamPrin)
								
								If lGrav .And. nAcao == 1		// Analisa e nao bloqueia
									If __cNivBlq == '1'
										Aadd( aLog, STR0019) //" -----------> BLOQUEIO DA FAMÍLIA POR LIMITE DEMITIDOS/APOSENTADOS"
									Elseif __cNivBlq == '2'
										Aadd( aLog, STR0020) //" -----------> BLOQUEIO DA FAMÍLIA POR MOTIVO FINANCEIRO"
									Endif
									Aadd( aLog, STR0010 + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) ) //" Matricula--> "
									Aadd( aLog, STR0011 + BA1->BA1_NOMUSR ) //" Nome-------> "
									Aadd( aLog, STR0012 + cMotMai ) //" Motivo-----> "
									Aadd( aLog, STR0013 + DtoC(BA1->BA1_DATNAS) ) //" Nascimento-> "
									Aadd( aLog, STR0014 + DtoC(dDatBlo) ) //" Bloqueio---> "
									Aadd( aLog, STR0015 + AllTrim(StrZero( INT( (dDataBase - BA1->BA1_DATNAS) / 365.25 ),3)) ) //" Idade Hoje-> "
									Aadd( aLog, STR0016 + AllTrim(StrZero( INT( (dDatBlo   - BA1->BA1_DATNAS) / 365.25 ),3)) ) //" Idade Bloq-> "
									If Len(aRetMaior) > 0
										Aadd( aLog, STR0017 + aRetMaior[2] ) //" Nivel------> "
									Endif
									Aadd( aLog, " ")
								ElseIf lGrav .And. nAcao == 3
									Aadd( aLog, { "BA1", BA1->( Recno() ),cMotMai,dDatBlo,BG1->BG1_BLOFAT } )
								Endif
								dDatBlo := CtoD("//")
							Else
								
								PlsGrpFam(.F.,.T.,cFamPrin)
								
								If lGrav .And. nAcao == 1		// Analisa e nao bloqueia
									If __cNivBlq == '1'
										Aadd( aLog, STR0019)//" -----------> BLOQUEIO DA FAMÍLIA POR LIMITE DEMITIDOS/APOSENTADOS"
									Elseif __cNivBlq == '2'
										Aadd( aLog, STR0020)//" -----------> BLOQUEIO DA FAMÍLIA POR MOTIVO FINANCEIRO"
									Endif
									Aadd( aLog, STR0010 + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO) )//" Matricula--> "
									Aadd( aLog, STR0011 + BA1->BA1_NOMUSR )//" Nome-------> "
									Aadd( aLog, STR0012 + cMotMai )//" Motivo-----> "
									Aadd( aLog, STR0013 + DtoC(BA1->BA1_DATNAS) )//" Nascimento-> "
									Aadd( aLog, STR0014 + DtoC(dDatBlo) )//" Bloqueio---> "
									Aadd( aLog, STR0015 + AllTrim(StrZero( INT( (dDataBase - BA1->BA1_DATNAS) / 365.25 ),3)) )//" Idade Hoje-> "
									Aadd( aLog, STR0016 + AllTrim(StrZero( INT( (dDatBlo   - BA1->BA1_DATNAS) / 365.25 ),3)) )//" Idade Bloq-> "
									If Len(aRetMaior) > 0
										Aadd( aLog, STR0017 + aRetMaior[2] )//" Nivel------> "
									Endif
									Aadd( aLog, " ")
								ElseIf lGrav .And. nAcao == 3
									Aadd( aLog, { "BA1", BA1->( Recno() ),cMotMai,dDatBlo,BG1->BG1_BLOFAT } )
								Endif
							Endif
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
		
		TRBBL->(dbCloseArea())
		lBloqFam := .F.
	Next
EndIf
//FIM

BA3->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza dados em disco...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA3->( DbCommitAll())
BA3->( dbClearFilter() )
BA3->( dbGoto(nRecBA3) )
BA1->( DbCommitAll())
BA1->( dbGoto(nRecBA1) )
BE7->( DbCommitAll())

If nAcao == 1		// Apenas avaliacao
	Pergunte(cPerg, .F.)
	
	wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,aOrdem,lComp,Tamanho,lFiltro)
	
	If (nLastKey <> 27)
		SetDefault(aReturn,cString)
	Endif
	
	RptStatus( {|lEnd| ImpLog(@lEnd,wnRel,cString,nomeprog,Titulo,aLog) }, Titulo)
Endif

If nAcao == 3		// Executa o rdmake de emissao do relatorio especifico
	If FindFunction("U_PL770REL")
		U_PL770REL( aLog )
	Endif
Endif

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSAVERNIV  ³ Autor ³ Padua             ³ Data ³ 02.09.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta funcao ira tratar o nivel de cobranca do usuario      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodInt - Codigo da Instituicao                            ³±±
±±³          ³ cCodEmp - Codigo da Empresa                                ³±±
±±³          ³ cMat    - Matricula do Usuarios                            ³±±
±±³          ³ cTipCon - F = Fisica, J = Juridica                         ³±±
±±³          ³ cNumCon - Numero do Contrato                               ³±±
±±³          ³ cVerCon - Versao do Contrato                               ³±±
±±³          ³ cSubCon - Sub Contrato                                     ³±±
±±³          ³ cVerSub - Versao do Sub-Contrato                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRet[01] - Codigo do Cliente                               ³±±
±±³          ³ aRet[02] - Loja do Cliente                                 ³±±
±±³          ³ aRet[03] - Nome do Cliente                                 ³±±
±±³          ³ aRet[04] - Endereco 										  ³±±
±±³          ³ aRet[05] - Municipio 		    						  ³±±
±±³          ³ aRet[06] - Estado    			    					  ³±±
±±³          ³ aRet[07] - Natureza 										  ³±±
±±³          ³ aRet[08] - Bairro 										  ³±±
±±³          ³ aRet[09] - Estado 										  ³±±
±±³          ³ aRet[10] - CEP 						    				  ³±±
±±³          ³ aRet[11] - Telefone 										  ³±±
±±³          ³ aRet[12] - CGC 							    			  ³±±
±±³          ³ aRet[13] - Inscricao Estadual  				    		  ³±±
±±³          ³ aRet[14] - Tipo da Cobranca (2 - Aberta,1 - Fechada)		  ³±±
±±³          ³ aRet[15] - Tipo da Empresa  (1 - Fisica,2 - Juridica)	  ³±±
±±³          ³ aRet[16] - Dia do Vencimento                            	  ³±±
±±³          ³ aRet[17] - Tipo (1 - Cliente, 2 - Fornecedor)           	  ³±±
±±³          ³ aRet[18] - Nivel(6/Operadora(Intercambio)5Usuario/4Familia ³±±
±±³          ³                  /3SubCon/2Contr/1Empresa)                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS770NIV(cCodInt,cCodEmp,cMat,cTipCon,cNumCon,cVerCon,cSubCon,cVerSub,_nTipFam,lHelp)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Locais...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCliFor := {{	"ZZZZZZ",	"ZZ","","",	"",	"",	"",	"",	"",	"",	"",	"",	"",	" "," ", 0, "1", 	"1", " "}}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define se e uma cobranca que vai ate o nivel de usuario...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT  lHelp    := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz as Verificacoes de Niveis de acordo com o tipo de contrato...   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if cTipCon $ "F,1"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso a cobranca esteja no nivel da Familia...                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BA3->BA3_COBNIV == "1"  .And. (!Empty(BA3->BA3_CODCLI) .OR. !Empty(BA3->BA3_CODFOR)) // Familia
		if !Empty(BA3->BA3_CODCLI)
			aCliFor := PLSAPGEND(BA3->BA3_CODCLI,BA3->BA3_LOJA,"2",BG9->BG9_TIPO,BA3->BA3_VENCTO,"4")
		Else
			aCliFor := PLSARCEND(BA3->BA3_CODFOR,BA3->BA3_LOJFOR,"2",BG9->BG9_TIPO,BA3->BA3_VENCTO,"4")
		Endif
	Else
		//If lHelp
		//Help("",1,"PLSVNPFI")
		//Endif
		Return(aCliFor)
	Endif
	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso a cobranca esteja no nivel da Familia...                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BA3->BA3_COBNIV == "1"  .And. (!Empty(BA3->BA3_CODCLI) .Or. !Empty(BA3->BA3_CODFOR)) // Familia
		if !Empty(BA3->BA3_CODCLI)
			aCliFor := PLSAPGEND(BA3->BA3_CODCLI,BA3->BA3_LOJA,"1",BG9->BG9_TIPO,BA3->BA3_VENCTO,"4",BQC->BQC_GRATUI)
		Else
			aCliFor := PLSARCEND(BA3->BA3_CODFOR,BA3->BA3_LOJFOR,"1",BG9->BG9_TIPO,BA3->BA3_VENCTO,"4",BQC->BQC_GRATUI)
		Endif
	Elseif BQC->BQC_COBNIV == "1"  .And. (!Empty(BQC->BQC_CODCLI) .OR. !Empty(BQC->BQC_CODFOR)) //Sub-Conbtrato
		if !Empty(BQC->BQC_CODCLI)
			aCliFor := PLSAPGEND(BQC->BQC_CODCLI,BQC->BQC_LOJA,'',BG9->BG9_TIPO,BQC->BQC_VENCTO,"3",BQC->BQC_GRATUI)
		Else
			aCliFor := PLSARCEND(BQC->BQC_CODFOR,BQC->BQC_LOJFOR,'',BG9->BG9_TIPO,BQC->BQC_VENCTO,"3",BQC->BQC_GRATUI)
		Endif
	Elseif BT5->BT5_COBNIV == "1" .And. (!Empty(BT5->BT5_CODCLI) .Or. !Empty(BT5->BT5_CODFOR)) //Contrato
		if !Empty(BT5->BT5_CODCLI)
			aCliFor := PLSAPGEND(BT5->BT5_CODCLI,BT5->BT5_LOJA,'',BG9->BG9_TIPO,BT5->BT5_VENCTO,"2",BQC->BQC_GRATUI)
		Else
			aCliFor := PLSARCEND(BT5->BT5_CODFOR,BT5->BT5_LOJFOR,'',BG9->BG9_TIPO,BT5->BT5_VENCTO,"2",BQC->BQC_GRATUI)
		Endif
	Elseif (!Empty(BG9->BG9_CODCLI) .Or. !Empty(BG9->BG9_CODFOR))   //Empresa
		if !Empty(BG9->BG9_CODCLI)
			aCliFor := PLSAPGEND(BG9->BG9_CODCLI,BG9->BG9_LOJA,'',BG9->BG9_TIPO,BG9->BG9_VENCTO,"1",BQC->BQC_GRATUI)
		Else
			aCliFor := PLSARCEND(BG9->BG9_CODFOR,BG9->BG9_LOJA,'',BG9->BG9_TIPO,BG9->BG9_VENCTO,"1",BQC->BQC_GRATUI)
		Endif
	Endif
Endif

Return(aCliFor)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CriaSX1   ºAutor  ³Armando M. Tessaroliº Data ³  09/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Manutencao das perguntas do arquivo SX1.                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaSX1()

Local aRegs	:=	{}
Local cPerg	:=	'PLA770'

Aadd(aRegs, { cPerg,"01","Operadora De        ","","","mv_ch1","C",04,0,0,"G","",                     "mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",If(PlsGetVersao() >= 8,'B89PLS','B89'),"","",""})
Aadd(aRegs, { cPerg,"02","Operadora Ate       ","","","mv_ch2","C",04,0,0,"G","",                     "mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",If(PlsGetVersao() >= 8,'B89PLS','B89'),"","",""})
Aadd(aRegs, { cPerg,"03","Grupo/Empresa De    ","","","mv_ch3","C",04,0,0,"G","",                     "mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",If(PlsGetVersao() >= 8,'BJLPLS','BJL'),"","",""})
Aadd(aRegs, { cPerg,"04","Grupo/Empresa Ate   ","","","mv_ch4","C",04,0,0,"G","",                     "mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",If(PlsGetVersao() >= 8,'BJLPLS','BJL'),"","",""})
Aadd(aRegs, { cPerg,"05","Matricula De        ","","","mv_ch5","C",06,0,0,"G","",                     "mv_par05","","","","","","","","","","","","","","","","","","","","","","","","",If(PlsGetVersao() >= 8,'B92PLS','B92'),"","",""})
Aadd(aRegs, { cPerg,"06","Matricula Ate       ","","","mv_ch6","C",06,0,0,"G","",                     "mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",If(PlsGetVersao() >= 8,'B92PLS','B92'),"","",""})
Aadd(aRegs, { cPerg,"07","Bloqueia financeiro ","","","mv_ch7","N",01,0,0,"C","",                     "mv_par07","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs, { cPerg,"08","Data ref. financeiro","","","mv_ch8","D",08,0,0,"G","",                     "mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs, { cPerg,"09","Mot. bloq.financeiro","","","mv_ch9","C",03,0,0,"G","",                     "mv_par09","","","","","","","","","","","","","","","","","","","","","","","","",If(PlsGetVersao() >= 8,'BAEPLS','BAE'),"","",""})
Aadd(aRegs, { cPerg,"10","Consid. Data Limite ","","","mv_cha","N",01,0,0,"C","",                     "mv_par10","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs, { cPerg,"11","Mot. bloq. Limite   ","","","mv_chb","C",03,0,0,"G","",                     "mv_par11","","","","","","","","","","","","","","","","","","","","","","","","",If(PlsGetVersao() >= 8,'BAEPLS','BAE'),"","",""})
Aadd(aRegs, { cPerg,"12","Bloq.por Maioridade ","","","mv_chc","N",01,0,0,"C","",                     "mv_par12","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs, { cPerg,"13","Mot. bloq. Maiori   ","","","mv_chd","C",03,0,0,"G","",                     "mv_par13","","","","","","","","","","","","","","","","","","","","","","","","",If(PlsGetVersao() >= 8,'BAEPLS','BAE'),"","",""})
Aadd(aRegs, { cPerg,"14","Parentesco Consider ","","","mv_che","C",20,0,0,"G","PL770F3GRP(@cA770ret)","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs, { cPerg,"15","<Idade Maioridade>  ","","","mv_chf","N",02,0,0,"G","",                     "mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs, { cPerg,"16","<Idade Universit.>  ","","","mv_chg","N",02,0,0,"G","",                     "mv_par16","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs, { cPerg,"17","Data Ini, Lim/Maior ","","","mv_chh","D",08,0,0,"G","",                     "mv_par17","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs, { cPerg,"18","Data Fim, Lim/Maior ","","","mv_chi","D",08,0,0,"G","",                     "mv_par18","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs, { cPerg,"19","<Data Bloq. Geral>  ","","","mv_chj","D",08,0,0,"G","",                     "mv_par19","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs, { cPerg,"20","Ação do Programa    ","","","mv_chk","N",01,0,1,"C","",                     "mv_par20","Analisa","","","","","Bloqueia","","","","","Relatório","","","","","","","","","","","","","","","","",""})
Aadd(aRegs, { cPerg,"21","Bloq. por Casamento ","","","mv_chl","N",01,0,0,"C","",                     "mv_par21","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs, { cPerg,"22","Mot. bloq. Casamento","","","mv_chm","C",03,0,0,"G","If(MV_PAR21 == 1,NaoVazio() .AND. ExistCpo('BG3'),.T.)","mv_par22","","","","","","","","","","","","","","","","","","","","","","","","",If(PlsGetVersao() >= 8,'BAEPLS','BAE'),"","",""})
PlsVldPerg( aRegs )

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PL770F3GRPºAutor  ³Geraldo Felix Juniorº Data ³  05/24/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina F3 com markbrowse para selecionar os tipo de depend.º±±
±±º          ³ que serao considerados no bloq. por maioridade.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PL770F3GRP(cString)

Local aDados 	:= {}
Local nCnt
Local oDlgMar
Local oDados
Local bOk		:= {|| nOpca := 1, oDlgMar:End() }
Local bCancel	:= {|| nOpca := 2, oDlgMar:End() }
Local nOpca		:= 0

Default cString := ''

BRP->( dbSetorder(01) )
BRP->( MsSeek(xFilial("BRP")) )
BRP->( dbEval({|| Aadd(aDados, {.F., BRP_CODIGO, BRP_DESCRI, BRP_SEXO})},,;
{|| BRP_FILIAL == xFilial("BRP")}) )

DEFINE MSDIALOG oDlgMar TITLE STR0023 FROM 018,005 TO 28, 100

oDados := TcBrowse():New( 013, 002, 372, 062,,,, oDlgMar,,,,,,,,,,,, .F.,, .T.,, .F., )
ADD COLUMN TO oDados BITMAP DATA IF(!aDados[oDados:nAt,1],LoadBitmap( GetResources(), "LBNO" ),;
LoadBitmap( GetResources(), "LBOK" )) TITLE "" WIDTH 015 NOHILITE

oDados:AddColumn(TcColumn():New("Grau Parentesto",nil,;
nil,nil,nil,nil,075,.F.,.F.,nil,nil,nil,.F.,nil))
oDados:ACOLUMNS[2]:BDATA     := {|| aDados[oDados:nAt,2] }

oDados:AddColumn(TcColumn():New("Descricao",nil,;
nil,nil,nil,nil,115,.F.,.F.,nil,nil,nil,.F.,nil))
oDados:ACOLUMNS[3]:BDATA     := {|| aDados[oDados:nAt,3] }

oDados:AddColumn(TcColumn():New("Sexo",nil,;
nil,nil,nil,nil,050,.F.,.F.,nil,nil,nil,.F.,nil))
oDados:ACOLUMNS[4]:BDATA     := {|| X3COMBO("BRP_SEXO",aDados[oDados:nAt,4]) }

oDados:BLDBLCLICK := {|| (aDados[oDados:nAt][1] := Iif(aDados[oDados:nAt][1], .F., .T.),;
oDados:SetArray(aDados),;
oDados:Refresh()) }
oDados:SetArray(aDados)
oDados:Refresh()

ACTIVATE MSDIALOG oDlgMar CENTER ON INIT Eval({||EnChoiceBar(oDlgMar,{||Eval(bOk)},{||Eval(bCancel)},.F.)} )

If nOpca == K_OK
	For nCnt := 1 To Len(aDados)
		If aDados[nCnt][1]
			cString += Alltrim(aDados[nCnt][2])+','
		Endif
	Next
	cString := Substr(cString, 1, (Len(Alltrim(cString))-1))
Endif

MV_PAR14 := cString
lRefresh := .T.

Return(cString)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MaioridadeºAutor  ³Armando M. Tessaroliº Data ³  09/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a idade limite de maioridade definida nos niveis dosº±±
±±º          ³sub-contratos, contratos e grupo/empresa, obedecebdo esta orº±±
±±º          ³dem de avaliacao.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Maioridade()

// SubContrato
If BQC->( FieldPos("BQC_MAIORI") ) > 0
	BQC->( DbSetOrder(1) )		// BQC_FILIAL + BQC_CODIGO + BQC_NUMCON + BQC_VERCON + BQC_SUBCON + BQC_VERSUB
	BQC->( MsSeek(xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)) )
	If BQC->BQC_MAIORI <> 0		// Zero
		Return( {BQC->BQC_MAIORI, "BQC"} )
	Endif
Endif

// Contrato
If BT5->( FieldPos("BT5_MAIORI") ) > 0
	BT5->( DbSetOrder(1) )		// BT5_FILIAL + BT5_CODINT + BT5_CODIGO + BT5_NUMCON + BT5_VERSAO
	BT5->( MsSeek(xFilial("BT5")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)) )
	If BT5->BT5_MAIORI <> 0		// Zero
		Return( {BT5->BT5_MAIORI, "BT5"} )
	Endif
Endif

// Grupo/Empresa
If BG9->( FieldPos("BG9_MAIORI") ) > 0
	BG9->( DbSetOrder(1) )		// BG9_FILIAL + BG9_CODINT + BG9_CODIGO + BG9_TIPO
	BG9->( MsSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)) )
	If BG9->BG9_MAIORI <> 0		// Zero
		Return( {BG9->BG9_MAIORI, "BG9"} )
	Endif
Endif

Return( {0, "Não parametrizado..."} )		// Zero
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpLog    ºAutor  ³Armando M. Tessaroliº Data ³  10/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que ira imprimir o arquivo de LOG.                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Unimed CI.                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpLog(lEnd,wnrel,cString,nomeprog,Titulo,aLog)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao Do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local nLi		:= 0			// Linha a ser impressa
Local nMax		:= 58			// Maximo de linhas suportada pelo relatorio
Local cbCont	:= 0			// Numero de Registros Processados
Local cbText	:= SPACE(10)	// Mensagem do Rodape
Local cCabec1	:= "" 			// Label dos itens
Local cCabec2	:= "" 			// Label dos itens

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao de variaveis especificas para este relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nI		:= 0			// Controle de laco

cCabec1 := STR0002 //"Relatório de análise do bloqueio de família e usuário"

SetRegua( Len(aLog) )

For nI := 1 To Len(aLog)
	
	IncRegua()
	
	If lEnd
		@Prow()+1,000 PSay "CANCELADO PELO OPERADOR..."
		Exit
	Endif
	
	IncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000 PSay aLog[nI]
	
Next nI

If nLi == 0
	IncLine(@nLi,nMax+1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi+1,000 PSay "Não há informações para imprimir este relatório"
Endif

Roda(cbCont,cbText,Tamanho)

Set Device To Screen
If ( aReturn[5] = 1 )
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IncLine   ºAutor  ³Armando M. Tessaroliº Data ³  06/02/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³   Incrementa o contador de linhas para impressão nos relatoº±±
±±º          ³rios e verifica se uma nova pagina sera iniciada.           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ nLi      - Numero da linha em que sera impresso            º±±
±±º          ³ nInc     - Quantidade de linhas a serem incrementadas      º±±
±±º          ³ nMax     - Numero maximo de linhas por pagina              º±±
±±º          ³ Titulo   - Titulo do cabecalho do relatorio                º±±
±±º          ³ cCabec1  - Primeira linha do lalbel do relatorio           º±±
±±º          ³ cCabec2  - Segunda linha do label do relatorio             º±±
±±º          ³ NomeProg - Nome do programa que sera impresso no cabecalho º±±
±±º          ³ Tamanho  - Tamanho de colunas do relatorio                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Call Center                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IncLine(	nLi,		nInc,		nMax,		Titulo, cCabec1,	cCabec2,	NomeProg,	Tamanho)

Local nChrComp	:= IIF(aReturn[4]==1,15,18)		// Define se o caracter sera comprimido ou normal

nLi+=nInc
If nLi > nMax .or. nLi < 5
	nLi := Cabec(titulo,cCabec1,cCabec2,nomeprog,tamanho,nChrComp)
	nLi++
Endif

Return(.T.)
