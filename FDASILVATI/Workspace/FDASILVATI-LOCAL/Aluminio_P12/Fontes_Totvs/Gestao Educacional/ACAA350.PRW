#INCLUDE "Acaa350.ch" 
#INCLUDE "PROTHEUS.ch"  
#include "ap5mail.ch"  
#Include "Fileio.ch"  
#Include "ACADEF.ch"

Static aPrefixo

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Acaa350  ³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 14/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processamento de Geracao automatica de matricula.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Objetivos ³ Essa rotina gera matricula (JBE e JC7) automaticamente para³±±
±±³          ³ os alunos que ja estao cursando e que foram aprovados na   ³±±
±±³          ³ serie. Se houver mais dependencias que o maximo permitido  ³±±
±±³          ³ gera-se a matricula para a mesma serie, mas somente para as³±±
±±³          ³ disciplinas em dependencias.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Acaa350()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico                                           ³±±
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
Function Acaa350(cBxNumRA, cBxCurso, cBxPerLet, cBxHabili, cBxTurma, lShowLog, nSE1Rec)
Local cAlias	 := If( Empty( Alias() ), "JA2", Alias() )
Local cPath      := __RelDir
Local cNomeArq   := "Ac350Log"
Local cExtArq    := ".##R"
Local cArquivo   := cPath + cNomeArq + cExtArq
Local cPerLetAnt := ""
Local cHabiliAnt := ""
Local nOpc       := 0
Local lPerg      := .F.
Local aSays      := {}
Local aButtons   := {}
Local lOk

Default cBxNumRA  := ""
Default cBxCurso  := ""
Default cBxPerLet := ""
Default cBxHabili := ""
Default cBxTurma  := ""
Default lShowLog  := .T.

Default nSE1Rec	 := 0
                       
Private lPrxTur	:= JBO->( FieldPos("JBO_PRXTUR") ) > 0
Private lNaoCic	:= JAH->( FieldPos("JAH_MANCIC") ) > 0

Private nTitRec  := nSE1Rec

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta a nomenclatura da pergunta "Periodo Letivo" para "Periodo do Ano" ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()

Pergunte("ACA350",.F.)

If Empty( cBxNumRA ) .or. Empty( cBxCurso ) .or. Empty( cBxPerLet ) .or. ( Empty( cBxTurma ) .and. Upper(AllTrim(FunName())) == "ACAA350")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ mv_par01 - Regime                                              ³
	//³ mv_par02 - Ano Letivo                                          ³
	//³ mv_par03 - Periodo do ano                                      ³
	//³ mv_par04 - Curso Vigente de                                    ³
	//³ mv_par05 - Curso Vigente ate                                   ³
	//³ mv_par06 - RA de                                               ³
	//³ mv_par07 - RA ate                                              ³
	//³ mv_par08 - Promoção conforme grade cur.?                       ³
	//³ mv_par09 - Turma de                                            ³
	//³ mv_par10 - Turma ate                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd( aSays, STR0002 ) //"Essa rotina gera a matricula automaticamente para os alunos que "
	aAdd( aSays, STR0003 ) //"ja estao cursando e que foram aprovados na periodo letivo."
	aAdd( aSays, STR0004 ) //"Caso o aluno possua disciplinas em dependencias maior do que o  "
	aAdd( aSays, STR0005 ) //"limite maximo este sera matriculado somente nas dependencias. "

	aAdd( aButtons, { 5, .T., { || lPerg := Pergunte("ACA350",.T.) }})
	aAdd( aButtons, { 1, .T., { || nOpc := If( lPerg .or. Pergunte("ACA350",.T.), 1, 2 ), If( nOpc == 1, FechaBatch(), nil ) }})
	aAdd( aButtons, { 2, .T., { || FechaBatch() }})

	FormBatch(STR0001, aSays, aButtons) //"Geracao automatica de matriculas"

	If nOpc <> 1
		Return
	EndIf
else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem o Periodo Letivo anterior.                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lNaoCic .and. JAH->( xFilial("JAH")+cBxCurso, "JAH_MANCIC" ) == "1" // quando nao ciclico pela
		cPerLetAnt := Posicione("JBE", 3, xFilial("JBE")+"1"+cBxNumra+cBxCurso, "JBE_PERLET")
	else
		cPerLetAnt := StrZero( Val( cBxPerLet ) - 1, 2 )
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo Header do Curso Vigente.                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAH->( dbSetOrder(1) )
	JAH->( dbSeek( xFilial("JAH")+cBxCurso ) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ VerIfica se existe Habilitacao no Periodo Letivo Anterior.     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cHabiliAnt := AcTrazHab(cBxCurso, cPerLetAnt, cBxHabili)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa as variaveis e as perguntas.                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nOpc := 1

	mv_par01 := Posicione("JAF",1,xFilial("JAF") + JAH->JAH_CURSO + JAH->JAH_VERSAO,"JAF_REGIME")	
	If Upper(AllTrim(FunName())) == "ACAA241" .OR. Upper(AllTrim(FunName())) == "ACAA341" // Dossie do Aluno ou Promocao ( Wizard )
		mv_par02 := Posicione("JAR",1,xFilial("JAR") + cBxCurso + cBxPerLet + cBxHabili,"JAR_ANOLET")
		mv_par03 := Posicione("JAR",1,xFilial("JAR") + cBxCurso + cBxPerLet + cBxHabili,"JAR_PERIOD")
	else
		mv_par02 := Posicione("JAR",1,xFilial("JAR") + cBxCurso + cPerLetAnt + cHabiliAnt,"JAR_ANOLET")
		mv_par03 := Posicione("JAR",1,xFilial("JAR") + cBxCurso + cPerLetAnt + cHabiliAnt,"JAR_PERIOD")
	EndIf
	mv_par04 := cBxCurso
	mv_par05 := cBxCurso
	mv_par06 := cBxNumRA
	mv_par07 := cBxNumRA
	mv_par09 := cBxTurma
	mv_par10 := cBxTurma
EndIf

If nOpc == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dispara o Processamento.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa( {|lEnd| lOk := ACA350Proc(cBxNumRA, cArquivo, cBxTurma) }, STR0001,,.T. )  //"Geracao automatica de matriculas"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mostra o arquivo de Log.               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If File( cArquivo ) .and. Upper(AllTrim(FunName())) == "ACAA350"
		If MsgYesNo(STR0027)  // "Visualiza o Arquivo de Log ?"
			OurSpool(cNomeArq)
		EndIf
	EndIf
EndIf

dbSelectArea( cAlias )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ACA350Proc³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 14/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Dispara o processamento da geracao de matricula.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Processa( { |lEnd| A350Proc(ExpC1) })                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Numero do RA                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa350                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca350Proc(cBxNumRA, cArquivo, cBxTurma, lBatch, aMsgs)

Local aCampos        := {}
Local cProxPerLet    := ""
Local cIdentIfica    := ""
Local cQryJBK        := ""
Local cQryJBE        := ""
Local lVaga          := .F.
Local lFimCurso      := .F.
Local lMatricula     := .T.
Local lFoundJBM      := .T.
Local lDepRep		 := .F.
Local lRepNotMin	 := .F.
Local nMaxDP		 := 0
Local aCursoStatus   := {}
Local aRetorno       := {}
Local aCons1         := {}
Local aRetHab        := {}
Local cPrTurma       := GetMV("MV_ACPRTUR")
Local cProCur        := ""
Local lPreMat        
Local nA
Local lErroLog       := .F.
Local lBloqAcJd   	 := GetNewPar( "MV_ACBLOJU", .T. ) 	//Default : bloqueia aluno na matricula automatica
Local cMsgErr     	 := ""
Local cCursoEncer    := ""								//Armazena uma string com os cursos a encerrar
Local lRetBloq    := .F.
Local aDisBloq    := {}
Local lFormado    := .F.               
Local cCriterio   := ""    
Local cProxHabili := ""									//Armazena a habilitacao do proximo periodo letivo
Local nQtdHabili  := 0
Local lTemTurma   := .F.
Local cTurma	  := ""
Local lJAR_VERSAO := JAR->( FieldPos("JAR_VERSAO") ) > 0 //VerIfica se tem o campo JAR_VERSAO na base
Local cVersao	  := ""
Local ProxVersao  := ""
Local cPeriod
Local cAnoLet
Local cSituac
Local cAtivo
Local aBolRet
Local nRecJAR   := 0  
Local lGeraJBE := .T. //-- VerIfica se Gera JBE para aluno que chegou ao fim do curso mas tem DP
Local lAchouJC7:= .F.
Local aCurAlu  := {}                    
Local nPos	   := 0	   
Local cStrCur	:= ""
Local lMSSQL		:= "MSSQL"$Upper(TCGetDB())							//Variaveis para tratamento de Banco de dados
Local lMySQL		:= "MYSQL"$Upper(TCGetDB())							//Variaveis para tratamento de Banco de dados
Local cUnidade	:= ""
Local aTitulo := {}

Private lAc480bre := ExistBlock("AC480BRE")  
Private aPgBolRem := {} 			//-- Array com retorno do Ponto de Entrada AC480BRE

Default lBatch    := .F.  // indica se o processo foi chamado por outra rotina
Default aMsgs     := {}  // armazena mensagens do processamento para outras rotinas
Default cArquivo  := "ACAA350.LOG"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Antes de efetuar o processamento o sistema deverá apagar o arquivo de lote caso exista³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cArquivo) .And. File(cArquivo)
   FErase(cArquivo)
EndIf

JA2->( dbSetOrder(1) )  // JA2_FILIAL+JA2_NUMRA
JAR->( dbSetOrder(1) )  // JAR_FILIAL+JAR_CODCUR+JAR_PERLET
JBK->( dbSetOrder(1) )  // JBK_FILIAL+JBK_CODCUR+JBK_PERLET+JBK_TURMA
JBL->( dbSetOrder(1) )  // JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_TURMA+JBL_CODDIS+JBL_MATPRF
JBE->( dbSetOrder(2) )  // JBE_FILIAL+JBE_CODCUR+JBE_PERLET+JBE_TURMA
JC7->( dbSetOrder(1) )  // JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_TURMA+JC7_CODDIS+JC7_SITDIS
JBO->( dbSetOrder(1) )  // JBO_FILIAL+JBO_CODCUR+JBO_PERLET+JBO_TURMA+JBO_CODLOC+JBO_CODPRE+JBO_ANDAR+JBO_CODSAL
                                        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a estrutura do arquivo de trabalho do JBE.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampos := {{ "TRB_NUMRA"  , "C", TamSX3("JBE_NUMRA")[1] , TamSX3("JBE_NUMRA")[2]  },;
			{ "TRB_CODCUR" , "C", TamSX3("JBE_CODCUR")[1], TamSX3("JBE_CODCUR")[2] },;
			{ "TRB_PERLET" , "C", TamSX3("JBE_PERLET")[1], TamSX3("JBE_PERLET")[2] },;
			{ "TRB_HABILI" , "C", TamSX3("JBE_HABILI")[1], TamSX3("JBE_HABILI")[2] },;
			{ "TRB_TURMA"  , "C", TamSX3("JBE_TURMA")[1] , TamSX3("JBE_TURMA")[2]  },;
			{ "TRB_TIPO"   , "C", TamSX3("JBE_TIPO")[1]  , TamSX3("JBE_TIPO")[2]   },;
			{ "TRB_ANOLET" , "C", TamSX3("JBE_ANOLET")[1], TamSX3("JBE_ANOLET")[2] },;
			{ "TRB_PERIOD" , "C", TamSX3("JBE_PERIOD")[1], TamSX3("JBE_PERIOD")[2] },;
			{ "TRB_SUBTUR" , "C", 4, 0 } }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo de trabalho do JBE.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTRB := CriaTrab(aCampos, .T.)

if Select("TRB_JBE") > 0
	TRB_JBE->( dbCloseArea() )
endif

dbUseArea(.T.,,cArqTRB,"TRB_JBE",.T.,.F.)
IndRegua("TRB_JBE",cArqTRB,"TRB_CODCUR + TRB_PERLET + TRB_HABILI + TRB_TURMA",,,OemtoAnsi("Gerando Arquivo de Trabalho...")) // "Gerando Arquivo de Trabalho..."


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra o Arquivo JBE (Itens da Alocacao do Aluno).                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQryJBE := "select JBE.* "
cQryJBE += "  from " + RetSqlName("JBE") + " JBE, "
cQryJBE +=             RetSqlName("JAH") + " JAH, "
If lJAR_VERSAO
	cQryJBE +=         RetSqlName("JAR") + " JAR, "
EndIf
cQryJBE +=             RetSqlName("JAF") + " JAF "
cQryJBE += " where JBE_FILIAL = '" + xFilial("JBE") + "' "
cQryJBE += "   and JAH_FILIAL = '" + xFilial("JAH") + "' "
cQryJBE += "   and JAF_FILIAL = '" + xFilial("JAF") + "' "
If lJAR_VERSAO
	cQryJBE += "   and JAR_FILIAL = '" + xFilial("JAR") + "' "
EndIf
cQryJBE += "   and JBE_CODCUR between '" + mv_par04 + "' and '" + mv_par05 + "' "
cQryJBE += "   and JBE_ANOLET = '" + mv_par02 + "' "
cQryJBE += "   and JBE_PERIOD = '" + mv_par03 + "' "
cQryJBE += "   and JBE_NUMRA between '" + mv_par06 + "' and '" + mv_par07 + "' "
cQryJBE += "   and JBE_TURMA between '" + mv_par09 + "' and '" + mv_par10 + "' "
cQryJBE += "   and JBE_SITUAC = '2' "
cQryJBE += "   and JBE_CODCUR = JAH_CODIGO "
cQryJBE += "   and JAH_CURSO  = JAF_COD "

If lJAR_VERSAO
	cQryJBE += "   and JAR_CODCUR = JBE_CODCUR "
	cQryJBE += "   and JAR_ANOLET = JBE_ANOLET "
	cQryJBE += "   and JAR_PERIOD = JBE_PERIOD "
	cQryJBE += "   and JAR_VERSAO = JAF_VERSAO "
else
	cQryJBE += "   and JAH_VERSAO = JAF_VERSAO "
EndIf
cQryJBE += "   and JAF_REGIME = '" + mv_par01 + "' "

If !Empty( cBxNumRA )
	cQryJBE += "   and JBE_NUMRA  = '" + cBxNumRA + "' "
else
	cQryJBE += "   and JBE_ATIVO  = '1'"
EndIf

cQryJBE += "   and JBE.D_E_L_E_T_ <> '*' "
cQryJBE += "   and JAH.D_E_L_E_T_ <> '*' "
cQryJBE += "   and JAF.D_E_L_E_T_ <> '*' "
If lJAR_VERSAO
	cQryJBE += "   and JAR.D_E_L_E_T_ <> '*' "
EndIf

cQryJBE += " order by JBE_NUMRA, JBE_ATIVO "

cQryJBE := ChangeQuery(cQryJBE)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryJBE),"QRY_JBE",.T.,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o arquivo de trabalho do JBE.                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nA := 0
QRY_JBE->( dbEval( {|| nA++ } ) )
QRY_JBE->( dbGoTop() )

If ! lBatch
	ProcRegua( nA )
EndIf

While QRY_JBE->( !eof() )
	If ! lBatch
		IncProc(STR0014)  // "Gerando Arquivo de Trabalho..."
	EndIf

	cQryJBE1 := "select * "
	cQryJBE1 += "  from " + RetSqlName("JBE") + ", "
	cQryJBE1 += " where JBE_FILIAL = '" + xFilial("JBE") + "' "
	cQryJBE1 += "   and JBE_CODCUR = '" + QRY_JBE->JBE_CODCUR + "' "
	cQryJBE1 += "   and JBE_PERLET = '" + QRY_JBE->JBE_PERLET + "' "
	cQryJBE1 += "   and JBE_HABILI = '" + QRY_JBE->JBE_HABILI + "' "
	cQryJBE1 += "   and JBE_NUMRA  = '" + QRY_JBE->JBE_NUMRA  + "' "
	cQryJBE1 += "   and D_E_L_E_T_ = ' ' "
	
	cQryJBE1 += " order by JBE_NUMRA, JBE_ATIVO "
	
	cQryJBE1 := ChangeQuery(cQryJBE1)
	if Select("QRY_JBE1") > 0
		QRY_JBE1->( dbCloseArea() )
	endif
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryJBE1),"QRY_JBE1",.T.,.T.)	
	While QRY_JBE1->(!Eof())
		If QRY_JBE1->JBE_TIPO == "2"
			If QRY_JBE1->JBE_ATIVO == "2"
				lgeraJBE := .F.
			Else 
				JC7->( dbSetOrder(1) )
				If JC7->(dbSeek(xFilial("JC7") + QRY_JBE1->(JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA)))
					While xFilial("JC7")+JC7->(JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA) == QRY_JBE1->(JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA)
						If JC7->JC7_SEQ <> QRY_JBE1->JBE_SEQ
							lGeraJBE:= .F. 
						Else 
							lGeraJBE := .T. 
							lAchouJC7:= .T.
							Exit
						EndIf  
						JC7->(DbSkip())
					End
				Else
					lGeraJBE:= .F.
				EndIf
			EndIf
		EndIf
		If lGeraJBE .And. lAchouJC7
			Exit
		EndIf
		QRY_JBE1->(dbSkip())
	End

	If lGeraJBE
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o arquivo de trabalho.                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("TRB_JBE", .T.)
		TRB_JBE->TRB_NUMRA  := QRY_JBE->JBE_NUMRA
		TRB_JBE->TRB_CODCUR := QRY_JBE->JBE_CODCUR
		TRB_JBE->TRB_PERLET := QRY_JBE->JBE_PERLET
		TRB_JBE->TRB_HABILI := QRY_JBE->JBE_HABILI
		TRB_JBE->TRB_TURMA  := QRY_JBE->JBE_TURMA
		TRB_JBE->TRB_TIPO   := QRY_JBE->JBE_TIPO
		TRB_JBE->TRB_ANOLET := QRY_JBE->JBE_ANOLET
		TRB_JBE->TRB_PERIOD := QRY_JBE->JBE_PERIOD
		TRB_JBE->TRB_SUBTUR	:= If( JBE->( FieldPos("JBE_SUBTUR") ) > 0, QRY_JBE->JBE_SUBTUR, "" )
		TRB_JBE->( msUnLock() )

		nPos := Ascan(aCurAlu, { |x| x[1]+x[2]+x[3]  == QRY_JBE->JBE_CODCUR+QRY_JBE->JBE_PERLET+QRY_JBE->JBE_HABILI })
		If nPos == 0	
			aAdd(aCurAlu , {QRY_JBE->JBE_CODCUR,QRY_JBE->JBE_PERLET,QRY_JBE->JBE_HABILI} )
			cStrCur += "'" + QRY_JBE->JBE_CODCUR+QRY_JBE->JBE_PERLET+QRY_JBE->JBE_HABILI + "',"
		EndIf	
	EndIf
	lGeraJBE := .T.
	QRY_JBE->( dbSkip() )
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha o filtro do Arquivo JBE.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QRY_JBE->( dbCloseArea() )   
If Select("QRY_JBE1") > 0
	QRY_JBE1->(dbcloseArea() )
EndIf
cStrCur := SubStr(cStrCur,1,Len(cStrCur)-1) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra o Arquivo JBK (Header da Grade do Aluno).                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQryJBK := "SELECT DISTINCT JBK_FILIAL, JBK_CODCUR, JBK_PERLET, JBK_HABILI, JBK_TURMA "
cQryJBK += " FROM ( " 
cQryJBK += "select JBK.JBK_FILIAL,JBK.JBK_CODCUR, JBK.JBK_PERLET, JBK.JBK_HABILI, JBK.JBK_TURMA "
cQryJBK += "  from " + RetSqlName("JBK") + " JBK, "
cQryJBK +=             RetSqlName("JAR") + " JAR, "
cQryJBK +=             RetSqlName("JAH") + " JAH, "
cQryJBK +=             RetSqlName("JAF") + " JAF "
cQryJBK += " where JBK_FILIAL = '" + xFilial("JBK") + "' "
cQryJBK += "   and JAR_FILIAL = '" + xFilial("JAR") + "' "
cQryJBK += "   and JAH_FILIAL = '" + xFilial("JAH") + "' "
cQryJBK += "   and JAF_FILIAL = '" + xFilial("JAF") + "' "
cQryJBK += "   and JBK_CODCUR between '" + mv_par04 + "' and '" + mv_par05 + "' "
cQryJBK += "   and JBK_TURMA  between '" + mv_par09 + "' and '" + mv_par10 + "' "
cQryJBK += "   and JBK_CODCUR = JAR_CODCUR "
cQryJBK += "   and JBK_PERLET = JAR_PERLET "
cQryJBK += "   and JBK_HABILI = JAR_HABILI "
cQryJBK += "   and JAR_ANOLET = '" + mv_par02 + "' "
cQryJBK += "   and JAR_PERIOD = '" + mv_par03 + "' "
cQryJBK += "   and JBK_CODCUR = JAH_CODIGO "
cQryJBK += "   and JAH_CURSO  = JAF_COD "
// nao trazer pool de disciplinas
cQryJBK += "   and JAH_TIPO   <> '006'     "
If lJAR_VERSAO
	cQryJBK += "   and JAR_VERSAO = JAF_VERSAO "
else
	cQryJBK += "   and JAH_VERSAO = JAF_VERSAO "
EndIf
cQryJBK += "   and JAF_REGIME = '" + mv_par01 + "' "
cQryJBK += "   and JBK.D_E_L_E_T_ <> '*' "
cQryJBK += "   and JAR.D_E_L_E_T_ <> '*' "
cQryJBK += "   and JAH.D_E_L_E_T_ <> '*' "
cQryJBK += "   and JAF.D_E_L_E_T_ <> '*' "                                      
cQryJBK += "   UNION "
cQryJBK += "select JBK.JBK_FILIAL, JBK.JBK_CODCUR, JBK.JBK_PERLET, JBK.JBK_HABILI, JBK.JBK_TURMA "
cQryJBK += "  from " + RetSqlName("JBK") + " JBK, "
cQryJBK +=             RetSqlName("JAR") + " JAR, "
cQryJBK +=             RetSqlName("JAH") + " JAH, "
cQryJBK +=             RetSqlName("JAF") + " JAF "
cQryJBK += " where JBK_FILIAL = '" + xFilial("JBK") + "' "
cQryJBK += "   and JAR_FILIAL = '" + xFilial("JAR") + "' "
cQryJBK += "   and JAH_FILIAL = '" + xFilial("JAH") + "' "
cQryJBK += "   and JAF_FILIAL = '" + xFilial("JAF") + "' "  
if lMSSQL
	cQryJBK += " and JBK_CODCUR + JBK_PERLET + JBK_HABILI in (" + Iif(Empty(cStrCur),"''",cStrCur) +  ")" 
elseif lMYSQL
	cQryJBK += " and Concat(JBK_CODCUR , JBK_PERLET , JBK_HABILI) in (" + Iif(Empty(cStrCur),"''",cStrCur) +  ")" 
else
	cQryJBK += " and JBK_CODCUR || JBK_PERLET || JBK_HABILI in (" + Iif(Empty(cStrCur),"''",cStrCur) +  ")" 
endif
cQryJBK += "   and JBK_CODCUR = JAR_CODCUR "
cQryJBK += "   and JBK_PERLET = JAR_PERLET "
cQryJBK += "   and JBK_HABILI = JAR_HABILI "
cQryJBK += "   and JBK_CODCUR = JAH_CODIGO "
cQryJBK += "   and JAH_CURSO  = JAF_COD "
// nao trazer pool de disciplinas
cQryJBK += "   and JAH_TIPO   <> '006'     "
If lJAR_VERSAO
	cQryJBK += "   and JAR_VERSAO = JAF_VERSAO "
else
	cQryJBK += "   and JAH_VERSAO = JAF_VERSAO "
EndIf
cQryJBK += "   and JAF_REGIME = '" + mv_par01 + "' "
cQryJBK += "   and JBK.D_E_L_E_T_ <> '*' "
cQryJBK += "   and JAR.D_E_L_E_T_ <> '*' "
cQryJBK += "   and JAH.D_E_L_E_T_ <> '*' "
cQryJBK += "   and JAF.D_E_L_E_T_ <> '*' "                                      
cQryJBK += " ) X"
cQryJBK += " order by JBK_FILIAL, JBK_CODCUR, JBK_PERLET, JBK_TURMA "

cQryJBK := ChangeQuery(cQryJBK)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryJBK),"QRY_JBK",.T.,.T.)


dbSelectArea( "JA2" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Le o Arquivo JBK para gerar a matricula.                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nA := 0
QRY_JBK->( dbEval( {|| nA++ } ) )
QRY_JBK->( dbGoTop() )

ProcRegua( nA )

While QRY_JBK->( !eof() )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem o proximo Periodo Letivo.                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lNaoCic .and. Posicione("JAH", 1, xFilial("JAH")+QRY_JBK->JBK_CODCUR, "JAH_MANCIC") == "1"  // quando nao ciclico pela
		cProxPerLet := A351GetPer(QRY_JBK->JBK_CODCUR, mv_par02, mv_par03 )
	else
		cProxPerLet := Soma1(QRY_JBK->JBK_PERLET) // Obtem a proxima serie do aluno.
	EndIf
	cProxHabili := QRY_JBK->JBK_HABILI
	
	JAH->( dbSetOrder(1) )
	JAH->( dbSeek(xFilial("JAH") + QRY_JBK->JBK_CODCUR) )
    cUnidade := JAH->JAH_UNIDADE 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pesquisa a Habilitacao do proximo periodo letivo      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    JAR->( dbSetOrder(1) )
	if JAR->( dbSeek(xFilial("JAR") + QRY_JBK->JBK_CODCUR + cProxPerLet ) )  
		cProxHabili := JAR->JAR_HABILI    
	EndIf
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o proximo Periodo Letivo no Arquivo JAR (Curso Vigente x Periodo ³
	//³ Letivo).                                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	JAR->( dbSetOrder(1) )
	If JAR->( dbSeek(xFilial("JAR") + QRY_JBK->JBK_CODCUR + cProxPerLet + cProxHabili ) )
		lFimCurso := .F.
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ VerIfica se eh curso de grade aberta e encerra o aluno caso nao seja ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If JAH->JAH_TIPO <> '005'
			lFimCurso := .T.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Armazeno os códigos de cursos a encerrar |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If At("'"+QRY_JBK->JBK_CODCUR+"'",cCursoEncer) == 0
				cCursoEncer := If(Empty(cCursoEncer),"'"+QRY_JBK->JBK_CODCUR+"'",cCursoEncer+","+"'"+QRY_JBK->JBK_CODCUR+"'")
			EndIf
		else
			lFimCurso 	:= .F.
			If lNaoCic .and. Posicione("JAH", 1, xFilial("JAH")+QRY_JBK->JBK_CODCUR, "JAH_MANCIC") == "1" // quando nao ciclico pela
				cProxPerLet := A351GetPer(QRY_JBK->JBK_CODCUR, mv_par02, mv_par03)
			else
				cProxPerLet := '01'
			EndIf
		EndIf
	EndIf
	
	cProCur := Posicione("JAF",1,xFilial("JAF")+JAH->JAH_CURSO+JAH->JAH_VERSAO,"JAF_PROCUR")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Periodo Letivo atual no Arquivo JAR (Curso Vigente x Periodo   ³
	//³ Letivo).                                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAR->( dbSeek( xFilial("JAR") + QRY_JBK->JBK_CODCUR+QRY_JBK->JBK_PERLET+QRY_JBK->JBK_HABILI ) )
 	lDepRep := JAR->JAR_DEPREP == "2"
 	
	If lJAR_VERSAO
		cVersao		:= Posicione( "JAR", 1, xFilial( "JAR" ) + QRY_JBK->JBK_CODCUR + QRY_JBK->JBK_PERLET + QRY_JBK->JBK_HABILI, "JAR_VERSAO" )
		cProCur		:= Posicione( "JAF",1,xFilial("JAF")+JAH->JAH_CURSO+cVersao,"JAF_PROCUR" )
		ProxVersao	:= Posicione( "JAR", 1, xFilial( "JAR" ) + QRY_JBK->JBK_CODCUR + cProxPerLet + cProxHabili, "JAR_VERSAO" )
	else
		cProCur 	:= Posicione("JAF",1,xFilial("JAF")+JAH->JAH_CURSO+JAH->JAH_VERSAO,"JAF_PROCUR")
		ProxVersao	:= JAH->JAH_VERSAO
	EndIf
		
	nMaxDP		:= JAR->JAR_DPMAX
	    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa todos os alunos do curso/turma.                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRB_JBE->( dbSeek(QRY_JBK->JBK_CODCUR + QRY_JBK->JBK_PERLET + QRY_JBK->JBK_HABILI + QRY_JBK->JBK_TURMA) )
	while TRB_JBE->( !eof() .and. TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA == QRY_JBK->( JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA ) )

        If ! lBatch
			IncProc(STR0007)  // "Processando Arquivo JBK (Geracao de matricula)..."
		EndIf
       
      	nQtdHabili := 0
        
        //VerIfica se o curso possui mais de uma habilitacao a ser escolhida no proximo periodo letivo 
        JAW->( dbSetOrder(1) ) //ORDEM: JAW_FILIAL+JAW_CURSO+JAW_VERSAO+JAW_PERLET+JAW_HABILI
        
        JAW->( dbSeek( xFilial("JAW") + JAH->JAH_CURSO + ProxVersao + cProxPerLet ) )
        while JAW->( !Eof() ) .and. JAW->( JAW_FILIAL + JAW_CURSO + JAW_VERSAO + JAW_PERLET ) == xFilial("JAW") + JAH->JAH_CURSO + ProxVersao + cProxPerLet
        	nQtdHabili++ //Quantidade de habilitacoes que o curso possui no mesmo periodo
        	JAW->( dbSkip() )
        end
               
        //Se o curso possui mais de uma habilitacao no mesmo periodo, verIfica se o aluno optou por uma habilitacao
        If nQtdHabili > 1 
			//VerIfica se o aluno optou por uma habilitacao.
			aRetHab := AcVerHab(TRB_JBE->TRB_NUMRA, QRY_JBK->JBK_CODCUR, QRY_JBK->JBK_PERLET, QRY_JBK->JBK_HABILI, cProxPerLet)
			
			If !aRetHab[1]
				AcaLog(cArquivo, STR0068 + STR0028 + TRB_JBE->TRB_NUMRA + STR0038 + QRY_JBK->JBK_CODCUR + STR0084+ cUnidade + STR0025 + TRB_JBE->TRB_TURMA + STR0039 + cProxPerLet) // "O aluno " # " deve optar por uma Habilitação no Curso Vigente " # ", Período Letivo "
				If lBatch
				   AADD( aMsgs, { TRB_JBE->TRB_NUMRA , STR0068 + STR0038+ QRY_JBK->JBK_CODCUR + STR0039 + cProxPerLet } ) 
				EndIf
				TRB_JBE->( dbSkip() )
				Loop
			EndIf 
        else
			//Caso o curso possui apenas uma habilitacao 		
			aRetHab := { "", cProxHabili }
		EndIf
					
		// VerIfica se o aluno ja foi promovido
		lPreMat  := .F.
		lErroLog := .F.		
		lFormado := .F.
		
		// verIficacao para grade livre ---
		// caso tenha apenas um periodo, fazer a verIficacao se o aluno cumpriu todas as disciplinas
		JAH->( dbSetOrder(1) )
		if JAH->( dbSeek( xFilial("JAH")+TRB_JBE->TRB_CODCUR ) ) .and. JAH->JAH_TIPO == "005"
			If TRB_JBE->TRB_PERLET == cProxPerLet
				aDisBloq := {}
				lRetBloq := AcBloq(TRB_JBE->TRB_NUMRA,TRB_JBE->TRB_CODCUR,TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, nMaxDP,  @aDisBloq," ",.F.  )
				// caso nao tenha disciplina para cumprir, forma o aluno
				lFormado := len(aDisBloq) == 0
			else // fazer a verIficacao se o aluno passou em periodos anteriores [ grade livre ]
				lFormado := Posicione( "JAH", 1, xFilial("JAH")+TRB_JBE->TRB_CODCUR, "JAH_TIPO" ) == "005" .and. Posicione( "JBE", 3, xFilial("JBE")+"2"+TRB_JBE->TRB_NUMRA+TRB_JBE->TRB_CODCUR+cProxPerLet, "JBE_ATIVO" ) == "2"
			EndIf
		elseIf lFimCurso
			aDisBloq := {}
			lRetBloq := AcBloq(TRB_JBE->TRB_NUMRA,TRB_JBE->TRB_CODCUR,TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, nMaxDP,  @aDisBloq, " ",.F.  )
			// caso nao tenha disciplina para cumprir, forma o aluno
			lFormado := len(aDisBloq) == 0
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa o campo JBE_MENSAG do Periodo Letivo anterior.                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
		A480GrvMens(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA, " ")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// Ponto de entrada para realizar alguma verIficação antes de continuar ou não o  ³
		// processamento                                                                  ³
		// Fabiana Leal Pereira 13/06/2006                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lAc480bre
		
			nRecJAR := JAR->( Recno() )	
			cAnoLet := Posicione( "JAR", 1, xFilial("JAR")+ QRY_JBK->JBK_CODCUR + cProxPerLet + cProxHabili, "JAR_ANOLET" )
			cPeriod := JAR->JAR_PERIOD
			JAR->( dbGoTo( nRecJAR ) )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Estrutura do array de Retorno (aPgBolRem):                                                           ³
			//³                                                                                                      ³
			//³ aArray[n][1] : (Sim/Não) Se .T. Contina o processamento, se não Aborta                               ³
			//³ aArray[n][2] : Mensagem de Log caso não continue o processamento (Acalog)                            ³
			//³ aArray[n][3] : Mensagem de Log caso não continue o processamento (A480GrvMens                        ³
			//³ aArray[n][4] : Altera primeira posição do JBE_BOLETO para X (pagou a rematricula)                    ³
			//³ aArray[n][5] : Altera JBE_SITUAC (1-Pre/2-Mat) (.T./.F. - Se True, situação = 2, else VerIficar)     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aPgBolRem := U_AC480BRE(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, cAnoLet, cPeriod )
            
			If !aPgBolRem[1] .AND. !lFimCurso //-- So verIfica se não for o final do curso
				AcaLog(cArquivo, aPgBolRem[2] + STR0038 + TRB_JBE->TRB_CODCUR + STR0084+ cUnidade + STR0025 + TRB_JBE->TRB_TURMA)
				A480GrvMens(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA, aPgBolRem[3])
			
				TRB_JBE->( dbSkip() )
				Loop
			EndIf
		EndIf
		
		If !lFormado .and. !lFimCurso
			JBE->( dbSetOrder(1) )
			if JBE->( dbSeek( xFilial("JBE")+TRB_JBE->TRB_NUMRA+TRB_JBE->TRB_CODCUR+cProxPerLet+TRB_JBE->TRB_HABILI ) )
				while !lPreMat .and. JBE->( !eof() .and. JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI == xFilial("JBE")+TRB_JBE->TRB_NUMRA+TRB_JBE->TRB_CODCUR+cProxPerLet+TRB_JBE->TRB_HABILI )
					lPreMat := JBE->JBE_SITUAC == "1"
					JBE->( dbSkip() )
				end			
				
				If !lPreMat
					TRB_JBE->( dbSkip() )
					loop
				EndIf
	    	EndIf
		EndIf
					
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de entrada para validacao especIfica.                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("ACCons1")
			aCons1 := U_ACCons1(TRB_JBE->TRB_NUMRA,TRB_JBE->TRB_CODCUR,TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI  ,TRB_JBE->TRB_TURMA,cProxPerLet)
			If !aCons1[1]
				AcaLog(cArquivo, aCons1[2] + STR0038 + TRB_JBE->TRB_CODCUR + STR0084+ cUnidade +STR0025 + TRB_JBE->TRB_TURMA )
				A480GrvMens(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI , TRB_JBE->TRB_TURMA, aCons1[3])  // "Aluno com Acao Judicial"
				If lBatch
				   AADD( aMsgs, { TRB_JBE->TRB_NUMRA , aCons1[3] } ) 
				EndIf

				TRB_JBE->( dbSkip() )
				Loop
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de Entrada para filtro do usuario³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("AC35001") .and. !ExecBlock("AC35001", .F., .F., { TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA, cProxPerLet })
			TRB_JBE->( dbSkip() )
			loop
		EndIf
		ja2->( dbsetorder(1) )
		JA2->( dbSeek( xFilial("JA2") + TRB_JBE->TRB_NUMRA ) )
		
		// Nao permite gerar matricula caso o Aluno esteja bloqueado para cursar somente dependência
		If !lPreMat .and. !lFimCurso .and. TRB_JBE->TRB_TIPO == "2"
			AcaLog(cArquivo, STR0036 + AllTrim(TRB_JBE->TRB_NUMRA)+"-"+JA2->JA2_NOME + STR0038 + TRB_JBE->TRB_CODCUR + STR0084+ cUnidade + STR0025 + TRB_JBE->TRB_TURMA )  // "Aluno bloqueado para cursar somente dependências "
			A480GrvMens(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI , TRB_JBE->TRB_TURMA, STR0036)  // "Aluno bloqueado para cursar somente dependências "
			If lBatch
			   AADD( aMsgs, { TRB_JBE->TRB_NUMRA , STR0036 } ) 
			EndIf
			
			TRB_JBE->( dbSkip() )
			Loop
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³VerIfica se bloqueia o aluno na matricula automatica, caso esteja bloqueado por acao judicial³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If lBloqAcJd
			// Nao permite gerar matricula caso o Aluno esteja com acao judicial
			If !lPreMat .and. JA2->JA2_ACAOJU == "1"
				AcaLog(cArquivo, STR0032 + AllTrim(TRB_JBE->TRB_NUMRA)+"-"+JA2->JA2_NOME + STR0038 + TRB_JBE->TRB_CODCUR + STR0084+ cUnidade + STR0025 + TRB_JBE->TRB_TURMA )  // "Aluno com Acao Judicial: RA "
				A480GrvMens(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA, STR0047)  // "Aluno com Acao Judicial"
				If lBatch
				   AADD( aMsgs, { TRB_JBE->TRB_NUMRA , STR0047 } ) 
				EndIf

				TRB_JBE->( dbSkip() )
				Loop
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ VerIfica se o aluno cumpriu a carga horaria minima de disciplinas optativas, caso exista. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lErroLog .And. (lMatricula .Or. lFormado)
			lCargaOk := A350ChkCarg( TRB_JBE->TRB_CODCUR, cProxPerLet, @cMsgErr, lFormado, TRB_JBE->TRB_NUMRA)

			If !lCargaOk
				lErroLog := .T.
				AcaLog(cArquivo, cMsgErr + STR0038 + TRB_JBE->TRB_CODCUR + STR0084+ cUnidade +STR0025 + TRB_JBE->TRB_TURMA)
				A480GrvMens(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA, cMsgErr)
				If lBatch
				   AADD( aMsgs, { TRB_JBE->TRB_NUMRA , cMsgErr } ) 
				EndIf

				TRB_JBE->( dbSkip() )
				Loop
			EndIf
		EndIf
		
		If !lFormado

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta a variavel com o Numero do RA de acordo com o tamanho do  ³
			//³ campo JBM_CODIDE (Codigo de IdentIficacao).                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cIdentIfica := PadR( TRB_JBE->TRB_NUMRA, TamSX3("JBM_CODIDE")[1] )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ VerIfica se existe reserva para o aluno.                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JBM->( dbSetOrder(2) )
			lFoundJBM := JBM->( dbSeek( xFilial("JBM")+cIdentifica+"2"+QRY_JBK->JBK_CODCUR+cProxPerLet+aRetHab[2]) )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicializa o campo JBE_MENSAG do proximo Periodo Letivo.                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			A480GrvMens(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, cProxPerLet, aRetHab[2], If(lFoundJBM, JBM->JBM_TURMA, TRB_JBE->TRB_TURMA), " ")
	  		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ VerIfica se gera ou nao a matricula para o aluno conforme    ³
			//³ dados financeiros. Para o parametro MV_ACBLQRE:              ³
			//³ 1 - Nao bloqueia a re-matricula se existir titulo vencido    ³
			//³ 2 - Bloqueia a re-matricula se existir mensalidade vencida   ³
			//³ 3 - Bloqueia a re-matricual se existir titulo vencido        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lAc480bre			
				If 	(!lFimCurso .And. !Aca350Fin(TRB_JBE->TRB_NUMRA, cArquivo, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA, TRB_JBE->TRB_TIPO )).Or.;
					(!lFimCurso .And. !Ac350BxTit(TRB_JBE->TRB_NUMRA, cArquivo, TRB_JBE->TRB_CODCUR, cProxPerLet, aRetHab[2], JBM->JBM_TURMA))
					TRB_JBE->( dbSkip() )
					Loop
				EndIf			
			Else
				If 	(!lFimCurso .And. IIf(aPgBolRem[1],.F.,!Aca350Fin(TRB_JBE->TRB_NUMRA, cArquivo, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA, TRB_JBE->TRB_TIPO) )) .Or.;
					(!lFimCurso .And. IIf(aPgBolRem[1],.F.,!Ac350BxTit(TRB_JBE->TRB_NUMRA, cArquivo, TRB_JBE->TRB_CODCUR, cProxPerLet, aRetHab[2], JBM->JBM_TURMA)))
					TRB_JBE->( dbSkip() )
					Loop
				EndIf  
			EndIf
			
			lErroLog   := .F.
			lMatricula := .F.
			lVaga      := .F.

		EndIf		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama o encerramento de notas automatico para encerrar a situação do aluno se necessario,    ³
		//³ antes de verIficar se existem dependencias. Soh executa o encerramento se o curso estiver    ³ 
		//³ configurado para nao promover se o aluno estiver cursando alguma disciplina (JAF_PROCUR="2") ³ 
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cProCur == "2"
			ACEncNota( TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_TURMA )
		Else
			If lFimCurso .And. AC480DisCur( TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA ) > 0
				lErroLog := .T.
				AcaLog(cArquivo, STR0030 + TRB_JBE->TRB_NUMRA + STR0038 + TRB_JBE->TRB_CODCUR + STR0084+ cUnidade +STR0025 + TRB_JBE->TRB_TURMA+ STR0031) // "A matricula para o aluno " | " nao pode ser realizada, pois existem disciplinas com o status cursando."
				A480GrvMens(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA, cMsgErr)
				If lBatch
				   AADD( aMsgs, { TRB_JBE->TRB_NUMRA , cMsgErr } ) 
				EndIf

				TRB_JBE->( dbSkip() )
				Loop
			
			EndIf
			
		EndIf	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ VerIfica as Dependencias.                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRetorno := AcaConsDP(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, lFimCurso,,JAR->JAR_MAXDIS,JAR->JAR_NOTMIN )
		lRepDPRep := !Empty( ACRepDPRep( TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA ) )
        If lFormado
			lFormado := A350Formandos(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_PERLET )
		EndIf
		If !lFormado .and. lDepRep
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicializa o campo JBE_MENSAG do Periodo Letivo anterior.                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
			A480GrvMens(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA, "Bloqueado por reprovacão. Utilize requerimento de retorno de aluno.")
			TRB_JBE->( dbSkip() )
			Loop
         EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ VerIfica se matricula o aluno ou nao.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lFormado .And. !lFimCurso .And. ( Empty(aRetorno[2]) .or. cProCur == "1" ) .and. !lRepDPRep
            
			// Se o aluno esta pre-matriculado, nao verIfica vagas, pois ja possui reserva.
			If Posicione( "JBE", 1, xFilial("JBE")+TRB_JBE->TRB_NUMRA+TRB_JBE->TRB_CODCUR+cProxPerLet+TRB_JBE->TRB_HABILI, "JBE_SITUAC" ) <> "1"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza a reserva no Arquivo JAR (Curriculo x Periodo Letivo).           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !AcaVerJAR( QRY_JBK->JBK_CODCUR, cProxPerLet,cProxHabili ,1)
					lErroLog := .T.
					AcaLog(cArquivo, STR0019 + QRY_JBK->JBK_CODCUR + STR0084+ cUnidade + STR0020 + cProxPerLet + STR0069 + cProxHabili + STR0025 + TRB_JBE->TRB_TURMA + STR0078 + TRB_JBE->TRB_NUMRA) // "Nao existe vaga disponivel para o Curso Vigente " | ", Periodo Letivo "###", Habilitação "###". - RA "###
					A480GrvMens(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA, STR0048)  // "Nao existe vaga disponivel p/ o proximo Periodo Letivo"
					If lBatch
					   AADD( aMsgs, { TRB_JBE->TRB_NUMRA , STR0048 } ) 
					EndIf
					
					TRB_JBE->( dbSkip() )
					Loop
				EndIf
			EndIf
			
			cTurma := ""
			// Efetua reserva de vaga numa turma.
			// . Se ja existe reserva na JBM, utiliza a turma da reserva
			// . Se o parametro MV_ACPRTUR for 1, reserva vaga na mesma turma do periodo anterior
			// . Outras situacoes, procura por uma turma com vagas disponiveis na JBO
			If Empty(cBxTurma) .and. Upper(AllTrim(FunName())) == "ACAA350"
				If lFoundJBM .and. !Empty(JBM->JBM_TURMA)
					
					cTurma := JBM->JBM_TURMA
					lVaga  := .T.
					
				elseIf Posicione( "JBE", 1, xFilial("JBE")+TRB_JBE->TRB_NUMRA+TRB_JBE->TRB_CODCUR+cProxPerLet+aRetHab[2], "JBE_SITUAC" ) == "1" .and. !Empty(JBE->JBE_TURMA)
	
					cTurma := JBE->JBE_TURMA
					lVaga  := .T.
					
				elseIf lPrxTur .and. !Empty( Posicione("JBO",1,xFilial("JBO")+QRY_JBK->JBK_CODCUR+QRY_JBK->JBK_PERLET+QRY_JBK->JBK_HABILI+QRY_JBK->JBK_TURMA, "JBO_PRXTUR" ) )

					cTurma := JBO->JBO_PRXTUR
					lVaga  := .T.
				
				elseIf cPrTurma == "1" .and. AcaVerJBO(QRY_JBK->JBK_CODCUR, cProxPerLet, aRetHab[2], QRY_JBK->JBK_TURMA, 1)
					cTurma := QRY_JBK->JBK_TURMA
					lVaga  := .T.
	
				else
					
					JBO->( dbSetOrder(1) )
					JBO->( dbSeek(xFilial("JBO") + QRY_JBK->JBK_CODCUR + cProxPerLet + aRetHab[2]) )
					
					while !lVaga .and. JBO->JBO_FILIAL == xFilial("JBO") .and. JBO->JBO_CODCUR == QRY_JBK->JBK_CODCUR .and. JBO->JBO_PERLET == cProxPerLet .and. JBO->JBO_HABILI == aRetHab[2] .and. JBO->( !eof() )
						
						lTemTurma := .T.
						lVaga  := AcaVerJBO(QRY_JBK->JBK_CODCUR, cProxPerLet, aRetHab[2], JBO->JBO_TURMA, 1)
						If lVaga
							cTurma := JBO->JBO_TURMA
						EndIf
												
						JBO->( dbSkip() )
					end
					
				EndIf
			elseIf !Empty(cBxTurma)
				lVaga  := .T.
				cTurma := cBxTurma
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetiva a reserva na turma.                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lVaga
				AcaVerJBO(QRY_JBK->JBK_CODCUR, cProxPerLet, aRetHab[2], cTurma, 3)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Efetiva a reserva no Arquivo JAR (Curriculo x Periodo Letivo).            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AcaVerJAR(QRY_JBK->JBK_CODCUR, cProxPerLet, aRetHab[2], 3)
			Else
				lErroLog := .T.
				
				If Empty(cTurma) .and. !lTemTurma
					AcaLog(cArquivo, STR0079 + QRY_JBK->JBK_CODCUR + STR0084+ cUnidade +STR0025 + TRB_JBE->TRB_TURMA + STR0022 + cProxPerLet + STR0078 + TRB_JBE->TRB_NUMRA)  // "Não existe turma cadastrada para o Curso Vigente "###", Periodo Letivo "###". - RA "###
					If lBatch
					   AADD( aMsgs, { TRB_JBE->TRB_NUMRA , STR0079 + QRY_JBK->JBK_CODCUR + STR0022 + cProxPerLet } ) 
					EndIf
				ElseIf Empty( QRY_JBK->JBK_HABILI )
					// "Nao existe vaga disponivel para nenhuma turma do Curso Vigente " | ", Periodo Letivo "
					// ". VerIfique no cadastro de Curso x Salas se as turmas estão cadastradas e com vaga disponível."
					AcaLog(cArquivo, STR0021 + QRY_JBK->JBK_CODCUR + STR0084+ cUnidade +STR0025 + TRB_JBE->TRB_TURMA + STR0022 + cProxPerLet + STR0078 + TRB_JBE->TRB_NUMRA)  // "Nao existe vaga disponivel para nenhuma turma do Curso Vigente " | ", Periodo Letivo "###". - RA "###
					If lBatch
					   AADD( aMsgs, { TRB_JBE->TRB_NUMRA , STR0021 + QRY_JBK->JBK_CODCUR + STR0022 + cProxPerLet } ) 
					EndIf
				Else
					// "Nao existe vaga disponivel para nenhuma turma do Curso Vigente " | ", Periodo Letivo " | ", Habilitação "###". - RA "###
					// ". VerIfique no cadastro de Curso x Salas se as turmas estão cadastradas e com vaga disponível."
					AcaLog(cArquivo, STR0021 + QRY_JBK->JBK_CODCUR + STR0084+ cUnidade + STR0025 + TRB_JBE->TRB_TURMA + STR0022 + cProxPerLet + STR0069 + RTrim(aRetHab[2] + STR0078 + TRB_JBE->TRB_NUMRA))
					If lBatch
					   AADD( aMsgs, { TRB_JBE->TRB_NUMRA , STR0021 + QRY_JBK->JBK_CODCUR + STR0022 + cProxPerLet + STR0069 + RTrim(aRetHab[2]) } ) 
					EndIf
				EndIf
				
				A480GrvMens(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA, STR0049)  // "Nao existe vaga disponivel p/ nenhuma turma no proximo Periodo Letivo"
				If lBatch
				   AADD( aMsgs, { TRB_JBE->TRB_NUMRA , STR0049 } ) 
				EndIf
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Cancela a reserva no Arquivo JAR (Curriculo x Periodo Letivo).            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AcaVerJAR(QRY_JBK->JBK_CODCUR, cProxPerLet, aRetHab[2], 2)
				
				TRB_JBE->( dbSkip() )
				Loop
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava os Arquivos referentes a Grade Curricular.        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lMatricula := Aca350Mat(cProxPerLet,aRetHab[2],TRB_JBE->TRB_NUMRA,TRB_JBE->TRB_CODCUR,cTurma,.T.,,"QRY_JBK",cArquivo,nMaxDp)
			
			If lMatricula
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Exclui a reserva no Arquivo JBM (Movimentacao de Reservas).     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JBM->( dbSetOrder(2) )
				If JBM->( dbSeek( xFilial("JBM") + cIdentifica + "2" + QRY_JBK->JBK_CODCUR + cProxPerLet + aRetHab[2] + cTurma ) )
					
					RecLock("JBM", .F.)
					JBM->( dbDelete() )
					JBM->( MsUnLock() )
				EndIf
			EndIf
		// Aluno chegou ao final do curso mas ainda tem DP's.
		// Neste caso sera gerado um novo JBE para o ano/periodo seguinte
		ElseIf !lFormado .and. lFimCurso .And. Empty(aRetorno[2])
			//Posicione( "JBE", 1, xFilial("JBE")+TRB_JBE->TRB_NUMRA+TRB_JBE->TRB_CODCUR+TRB_JBE->TRB_PERLET+TRB_JBE->TRB_HABILI)
			If JAF->JAF_REGIME == "001"
				cPeriod	:= TRB_JBE->TRB_PERIOD
				cAnoLet	:= Soma1( TRB_JBE->TRB_ANOLET )
			Else
				cPeriod	:= If( TRB_JBE->TRB_PERIOD == "02", "01", "02" )
				cAnoLet	:= If( TRB_JBE->TRB_PERIOD == "02", Soma1( TRB_JBE->TRB_ANOLET ), TRB_JBE->TRB_ANOLET )
			EndIf
			
			if (GetNewPar( "MV_ACTITDP", .T. ) == .T.)
				cSituac	:= if( Posicione("JAH", 1, xFilial("JAH")+TRB_JBE->TRB_CODCUR, "JAH_VALOR") == '1' .and. Posicione("JAR", 1, xFilial("JAR")+TRB_JBE->( TRB_CODCUR+TRB_PERLET+TRB_HABILI ), "JAR_COBMAT") == '1', "1", "2" )
				cAtivo	:= If( cSituac == "2", "1", "2" )
			else
				cSituac	:= "2"           
				cAtivo	:= "1"
			endif
			
			//-- Ponto de Entrada para verIficar se deve ser gerado o JBE para aluno DP
			//-- Usado na IBTA para verIficar se o boleto seria gerado ou não
			//-- Fabiana Leal Pereira 25/08/2006
			
		  /*ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
			ºparamixb[1] JA2.JA2_NUMRA º
			ºparamixb[2] JBE_FILIAL    º
			ºparamixb[3] JBE_CODCUR    º
			ºparamixb[4] JBE_ANOLET    º
			ºparamixb[5] JBE_PERIOD    º
			ºparamixb[6] JBE_PERLET    º
			ºparamixb[7] JBE_HABILI    º
			ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼*/
			
			If ExistBlock("AC350GADP")
				lGeraJBE := ExecBlock( "AC350GADP", .F., .F., {TRB_JBE->TRB_NUMRA,xFilial("JBE"), TRB_JBE->TRB_CODCUR, cAnoLet, cPeriod, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI  } )
			EndIf
		  
			If lGeraJBE
				// Se vai ativar o novo periodo, desativa o anterior
				If cAtivo == "1"
					JBE->( dbSetOrder(3) )
					if JBE->( dbSeek( xFilial("JBE")+"1"+TRB_JBE->TRB_NUMRA+TRB_JBE->TRB_CODCUR ) )
						RecLock("JBE",.F.)
						JBE->JBE_ATIVO := "2"
						JBE->( msUnlock() )
						If TCCanOpen(RetSqlName("JJ2"))
							JJ2->( dbSetOrder( 1 ) )
				   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
				   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
									RecLock( "JJ2", .F. )	
									JJ2->JJ2_ATIVO  := "2"	
					   				JJ2->( MsUnlock() )
					   			   
					   				JJ2->(dbSkip())
					   			End
						    Endif
						Endif
					EndIf
				EndIf
				
				RecLock("JBE", .T.)
				JBE->JBE_FILIAL := xFilial("JBE")
				JBE->JBE_NUMRA  := TRB_JBE->TRB_NUMRA
				JBE->JBE_CODCUR := TRB_JBE->TRB_CODCUR
				JBE->JBE_PERLET := TRB_JBE->TRB_PERLET
				JBE->JBE_HABILI := TRB_JBE->TRB_HABILI
				JBE->JBE_TURMA  := TRB_JBE->TRB_TURMA
				JBE->JBE_TIPO   := "2"
				JBE->JBE_PERIOD := cPeriod
				JBE->JBE_ANOLET := cAnoLet
				JBE->JBE_SITUAC := cSituac
				JBE->JBE_ATIVO  := cAtivo
				JBE->JBE_DTMATR := dDataBase
				JBE->JBE_KITMAT := "2"		// Pendente
				If JBE->(FieldPos("JBE_SEQ")) > 0
					JBE->JBE_SEQ    := ACSequence( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_TURMA, JBE->JBE_HABILI )
				EndIf
				If JBE->( FieldPos( "JBE_SUBTUR" ) ) > 0
					JBE->JBE_SUBTUR	:= TRB_JBE->TRB_SUBTUR
				EndIf
				JBE->( msUnLock() )
				If cAtivo <> "1"
					If TCCanOpen(RetSqlName("JJ2"))
						JJ2->( dbSetOrder( 1 ) )
			   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
			   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
								RecLock( "JJ2", .F. )	
								JJ2->JJ2_ATIVO  := "2"	
				   				JJ2->( MsUnlock() )
				   			   
				   				JJ2->(dbSkip())
				   			End
					    Endif
					Endif 
				Endif
				 
				//-- Ponto de Entrada para execução após gerar JBE de aluno que chegou ao fim do curso mas ainda tem DP
				//-- Usado na IBTA para geração de boletos
				//-- Fabiana Leal Pereira 25/08/2006
				If ExistBlock("AC350BREM")
					ExecBlock( "AC350BREM", .F., .F. )
				EndIf
				If cSituac == "1" 
				   aTitulo := Ac680Bolet("","010",TRB_JBE->TRB_NUMRA,TRB_JBE->TRB_NUMRA,TRB_JBE->TRB_CODCUR,TRB_JBE->TRB_CODCUR,1,TRB_JBE->TRB_PERLET,TRB_JBE->TRB_TURMA, , , , , , , TRB_JBE->TRB_HABILI, "" )
				EndIf
				AcaLog(cArquivo, "Aluno " + Alltrim(TRB_JBE->TRB_NUMRA) + STR0038 + TRB_JBE->TRB_CODCUR + STR0084+ cUnidade + STR0083+STR0025 + TRB_JBE->TRB_TURMA ) // " não pode ser formado, pois existe dependência(s) ou disciplina(s) a serem cursadas"
			Else
				AcaLog(cArquivo, "Aluno " + Alltrim(TRB_JBE->TRB_NUMRA) + STR0038 + TRB_JBE->TRB_CODCUR + STR0084+ cUnidade + STR0083+STR0025 + TRB_JBE->TRB_TURMA ) // " não pode ser formado, pois existe dependência(s) ou disciplina(s) a serem cursadas"
			EndIf
		ElseIf !lFormado .and. !lFimCurso .and. lRepDPRep		// Nro. maximo de disciplinas em Exame
			lErroLog := .T.
			// A matricula para o aluno X nao pode ser realizada, pois houve reprovação no período anterior.
			AcaLog(cArquivo, STR0017 + TRB_JBE->TRB_NUMRA + STR0038 + TRB_JBE->TRB_CODCUR + STR0084+ cUnidade +STR0025 + TRB_JBE->TRB_TURMA+ STR0071 )	//" nao pode ser realizada, pois houve reprovação no período anterior."
			// Houve reprovação no período anterior.
			A480GrvMens(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA, STR0072 )	//"Houve reprovação no período anterior."
			If lBatch
			   AADD( aMsgs, { TRB_JBE->TRB_NUMRA , STR0072 } ) 
			EndIf
		ElseIf (lFormado .or. lFimCurso) .and. lRepDPRep		// Nro. maximo de disciplinas em Exame
			lErroLog := .T.
			// O aluno X nao pode ser formado, pois houve reprovação no período anterior.
			AcaLog(cArquivo, STR0028 + TRB_JBE->TRB_NUMRA + STR0038 + TRB_JBE->TRB_CODCUR + STR0084+ cUnidade +STR0025 + TRB_JBE->TRB_TURMA+ STR0073 )	//" nao pode ser formado, pois houve reprovação no período anterior."
			// Houve reprovação no período anterior.
			A480GrvMens(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA, STR0074 )
			If lBatch
			   AADD( aMsgs, { TRB_JBE->TRB_NUMRA , STR0074 } ) 
			EndIf
		ElseIf !lFormado .and. !lFimCurso .And. !Empty(aRetorno[2])
			lErroLog := .T.
			AcaLog(cArquivo, STR0030 + TRB_JBE->TRB_NUMRA + STR0038 + TRB_JBE->TRB_CODCUR + STR0084+ cUnidade +STR0025 + TRB_JBE->TRB_TURMA+ STR0031) // "A matricula para o aluno " | " nao pode ser realizada, pois existem disciplinas com o status cursando."
			A480GrvMens(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA, STR0051)  // "Existem disciplinas com o status Cursando"
			If lBatch
			   AADD( aMsgs, { TRB_JBE->TRB_NUMRA , STR0051 } ) 
			EndIf
		ElseIf (lFormado .or. lFimCurso) .And. (!Empty(aRetorno[1]) .Or. !Empty(aRetorno[2]))
			lErroLog := .T.
			lFormado := .F.
			If !Empty(aRetorno[1]) 
				AcaLog(cArquivo, STR0028 + TRB_JBE->TRB_NUMRA + STR0038 + TRB_JBE->TRB_CODCUR + STR0084+ cUnidade +STR0025 + TRB_JBE->TRB_TURMA+ STR0029) // "O aluno " | " nao pode ser formado, pois existem dependencias ou disciplinas a serem cursadas."
				A480GrvMens(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA, STR0052)  // "O aluno nao pode ser formado, pois existem dependencias ou disciplinas a serem cursadas"
				If lBatch
				   AADD( aMsgs, { TRB_JBE->TRB_NUMRA , STR0052 } ) 
				EndIf

			ElseIf !Empty(aRetorno[2]) 	
				AcaLog(cArquivo, STR0030 + TRB_JBE->TRB_NUMRA + STR0038 + TRB_JBE->TRB_CODCUR + STR0084+ cUnidade +STR0025 + TRB_JBE->TRB_TURMA+ STR0031) // "A matricula para o aluno " | " nao pode ser realizada, pois existem disciplinas com o status cursando."
				A480GrvMens(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA, STR0051)  // "Existem disciplinas com o status Cursando"
				If lBatch
				   AADD( aMsgs, { TRB_JBE->TRB_NUMRA , STR0051 } ) 
				EndIf
			EndIf
		Else
			//lFormado := A350Formandos(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_PERLET )
			
			If !lFormado
				lErroLog := .T.
				AcaLog(cArquivo, STR0028 + TRB_JBE->TRB_NUMRA + STR0038 + TRB_JBE->TRB_CODCUR + STR0084+ cUnidade +STR0025 + TRB_JBE->TRB_TURMA+ STR0029) // "O aluno " | " nao pode ser formado, pois existem dependencias ou disciplinas a serem cursadas."
				A480GrvMens(TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, TRB_JBE->TRB_PERLET, TRB_JBE->TRB_HABILI, TRB_JBE->TRB_TURMA, STR0052)  // "O aluno nao pode ser formado, pois existem dependencias ou disciplinas a serem cursadas"
				If lBatch
				   AADD( aMsgs, { TRB_JBE->TRB_NUMRA , STR0072 } ) 
				EndIf
			EndIf
			
		EndIf
		
		If !lErroLog .And. (lMatricula .Or. lFormado)
			// Muda os períodos anteriores para Inativo

			If Ascan(aCursoStatus, { |x| x[1]+x[2]+x[3]  == QRY_JBK->JBK_CODCUR + QRY_JBK->JBK_PERLET + QRY_JBK->JBK_HABILI }) == 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza o Array que sera usado para tornar desativar o periodo anterior    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aAdd(aCursoStatus, { QRY_JBK->JBK_CODCUR, QRY_JBK->JBK_PERLET, QRY_JBK->JBK_HABILI, "2" })
			EndIf
			
			If Ascan(aCursoStatus, { |x| x[1]+x[2]+x[3]  == QRY_JBK->JBK_CODCUR + cProxPerLet + cProxHabili }) == 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza o Array que sera usado para tornar Ativo o proximo periodo letivo. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Aadd(aCursoStatus, { QRY_JBK->JBK_CODCUR, cProxPerLet,cProxHabili, "1" })
			EndIf
			
			JBE->( dbSetOrder(1) )  // JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_TURMA
			If JBE->( dbSeek(xFilial("JBE")+TRB_JBE->TRB_NUMRA+TRB_JBE->TRB_CODCUR ) )
				While JBE->( !eof() .and. JBE_FILIAL+JBE_NUMRA+JBE_CODCUR == xFilial("JBE")+TRB_JBE->( TRB_NUMRA+TRB_CODCUR ) .and. JBE_PERLET <= TRB_JBE->TRB_PERLET .and. JBE_ANOLET <= TRB_JBE->TRB_ANOLET )
	               // caso seja o ultimo periodo do aluno, e esteja em condicoes de forma-lo, o criterio da consulta do JBE_ATIVO $ "12"
    	  			cCriterio := iIf( lFormado .AND. JBE->JBE_PERLET == StrZero(Val(cProxPerlet)-1,2) , "12A", "1A")

					If JBE->JBE_ATIVO $ cCriterio
						
						If ExistBlock("ACAtAlu1")
							U_ACAtAlu1("JBE")
						EndIf
						
						RecLock("JBE",.F.)
						JBE->JBE_DTSITU:= IIf(lFormado, Iif(JBE->JBE_ATIVO == "1",dDataBase,JBE->JBE_DTSITU),JBE->JBE_DTSITU) 
						JBE->JBE_ATIVO := IIf(lFormado, Iif(JBE->JBE_ATIVO == "1","5",JBE->JBE_ATIVO), Iif(JBE->JBE_SITUAC=="2","2","1"))   // 5 - Formado  | 2 - Curso nao ativo | 1 - ativo			
						JBE->( MsUnLock() )
						If TCCanOpen(RetSqlName("JJ2"))
							JJ2->( dbSetOrder( 1 ) )
				   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
				   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
									RecLock( "JJ2", .F. )	
									JJ2->JJ2_ATIVO  := "2"	
					   				JJ2->( MsUnlock() )
					   			   
					   				JJ2->(dbSkip())
					   			End
						    Endif
						Endif
						
						If ExistBlock("ACAtAlu2")
							U_ACAtAlu2("JBE")
						EndIf
						
						If ExistBlock("AC35003")
							ExecBlock( "AC35003", .F., .F., {lFormado} )
						EndIf
					EndIf
					JBE->( dbSkip() )
				End
			EndIf
		EndIf
		
		if TCCanOpen(RetSQLName("JI6")) //Verifica se existe a tabela na Base - [Componentes Curriculares]
			//Atualiza a situacao dos Componentes do proximo periodo letivo
			AcSitComp( TRB_JBE->TRB_NUMRA, TRB_JBE->TRB_CODCUR, cProxPerLet, aRetHab[2], cTurma )
		endif
		
		TRB_JBE->( dbSkip() )
		//Recalcula vagas do curso, periodo letivo e turma
		ACM010Rec( QRY_JBK->JBK_CODCUR, cProxPerLet, cTurma, aRetHab[2] )		
	End
	QRY_JBK->( dbSkip() )
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha o Arquivo de Trabalho (TRB).                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QRY_JBK->( dbCloseArea() )
dbSelectArea("JA2")	// depois de um dbCloseArea, a Posicione da problema.

For nA := 1 To Len(aCursoStatus)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Muda o status da turma para Ativo.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !ExistBlock("AC35002") .or. ExecBlock("AC35002", .F., .F., { aCursoStatus[nA][1], aCursoStatus[nA][2] })
		JBK->( dbSetOrder(1) ) // JBK_FILIAL + JBK_CODCUR + JBK_PERLET + JBK_HABILI + JBK_TURMA
		JBK->( dbSeek( xFilial("JBK")+aCursoStatus[nA,1]+aCursoStatus[nA,2]+aCursoStatus[nA,3] ) )
		
		While JBK->( !eof() .and. JBK_FILIAL+JBK_CODCUR+JBK_PERLET+JBK_HABILI == xFilial("JBK")+aCursoStatus[nA][1]+aCursoStatus[nA][2]+aCursoStatus[nA,3] )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o curso nao requer matricula sequencial, mantem a grade sempre ativa.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("JBK",.F.)
			JBK->JBK_ATIVO := If( Posicione("JAH",1,xFilial("JAH")+JBK->JBK_CODCUR,"JAH_MATSEQ") == "2" .or. JAH->JAH_TIPO == "005", "1", aCursoStatus[nA][4] )
			JBK->( msUnLock() )
			JBK->( dbSkip() )
		End
	EndIf
Next nA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Encerramento de status dos cursos processados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cCursoEncer)
   Ac350StCur(cCursoEncer)
EndIf

TRB_JBE->( dbCloseArea() )

Ferase(cArqTRB + GetDBExtension())
Ferase(cArqTRB + OrdBagExt())

dbSelectArea("JA2")

Return !lErroLog .and. lMatricula

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ACA350Mat ³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 15/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera a matricula para o aluno.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA350Mat( ExpC1, ExpC2, ExpC3, ExpC4, ExpL1, ExpA1)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - serie a ser gerado a matricula                     ³±±
±±³          ³ ExpC2 - numero do RA do aluno a ser matriculado            ³±±
±±³          ³ ExpC3 - codigo do curso do aluno                           ³±±
±±³          ³ ExpC4 - codigo da turma do aluno                           ³±±
±±³          ³ ExpL1 - aluno aprovado (.T.) ou dependencia (.F.)          ³±±
±±³          ³ ExpA1 - array com as disciplinas a serem gerada a matricula³±±
±±³          ³         [1] - codigo da disciplina                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa350                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA350Mat(cPerlet,cHabili,cNumRA,cCurso,cTurma,lAprov,aDiscDp,cAliasJBK,cArquivo,nMaxDp)
Local aDisciplinas := {}
Local aReservadas  := {}
Local aPreReq      := {}
Local aNaoJBZ      := {}
Local nTipo        := 3
Local lMatricula   := .f.
Local lDispensado  := .F.
Local lBloq        := .F.
Local lExisteJBE   := .F.
Local nElem        := 0
Local nElemPre     := 0
Local nA           := 0
Local cEscDia      := ""
Local cSerAnt 	   := StrZero(Val(cPerlet)-1,2)
Local cHabAnt      := ""
Local lOk          := .T.
Local cMensagem    := ""
Local cTipo        := ""
Local lSubTurma    := JBE->( FieldPos( "JBE_SUBTUR" ) ) > 0
Local cSubAnt      := ""                  
Local cTipGrd	   := ""
Local lEAD         := Posicione("JAH",1,xfilial("JAH")+cCurso,"JAH_TIPO") == "004"
Local cUnidade     := Posicione("JAH",1,xFilial("JAH")+cCurso,"JAH_UNIDAD")  
Local lNaoCic		:= JAH->( FieldPos("JAH_MANCIC") ) > 0
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a chamada foi efetuada da AcFina070.prw stratando ³
//³a variável.                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Substr(FunName(),1,3) $ "FIN" .OR. ProcName(1) == "ACFINA070"   //se for chamado de alguma baixa do financeiro
	private lAc480bre := ExistBlock("AC480BRE")
	private aPgBolRem := {} 			//-- Array com retorno do Ponto de Entrada AC480BRE
endif	 


cSerAnt := If(lNaoCic .and. Posicione("JAH", 1, xFilial("JAH")+cCurso, "JAH_MANCIC" ) == "1", Posicione("JBE", 3, xFilial("JBE")+"1"+cNumRa+cCurso, "JBE_PERLET" ),If(cSerAnt == "00","01",cSerAnt))
                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca a habilitacao para ser utilizada com a serie anterior ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cHabAnt := A350HabAnt( cNumRA, cCurso, cSerAnt )
                    
JBE->( dbSetOrder(1) )
If JBE->(dbSeek(xFilial("JBE") + cNumRA + cCurso + cSerAnt + cHabAnt +cTurma))
	While JBE->( ! EoF() .And. JBE_FILIAL + JBE_NUMRA + JBE_CODCUR + JBE_PERLET + JBE_HABILI + JBE_TURMA == xFilial("JBE") + cNumRA + cCurso + cSerAnt + cHabAnt + cTurma )
		If JBE->JBE_ATIVO $ "125" // 1=Ativo;2=Inativo;5=Formado
			lExisteJBE := .T.
			If lSubTurma
				cSubAnt := JBE->JBE_SUBTUR
			EndIf
			Exit
		EndIf
		JBE->(dbSkip())
	End
EndIf	

If lSubTurma .And. Empty( cSubAnt )
	cSubAnt := AC350SelSub( cPerlet, cHabili, cTurma, cCurso, cNumRA )
EndIf

If ! lExisteJBE .Or. JBE->JBE_ATIVO # "3" .AND. !lEAD // dIferente de cursos a distancia
	lBloq := AcBloq(cNumRA, cCurso, cSerAnt, cHabAnt, nMaxDp )
EndIf

//VerIfica se a turma para matricular o aluno nao esta em branco
If Empty(cTurma)
	If Upper(AllTrim(FunName())) == "ACAA350" //Se estah sendo executado a partir da rotina (Gera Matric. Aut.), gera a mensagem no arquivo de log
		AcaLog(cArquivo, STR0021 + cCurso + STR0084+ cUnidade + STR0022 + cPerlet + STR0078 + cNumRA)  // "Nao existe vaga disponivel para nenhuma turma do Curso Vigente " | ", Periodo Letivo "###". - RA "###
	EndIf
	If JBE->( dbSeek(xFilial("JBE") + cNumRA + cCurso + cPerlet + cHabili ) )
		JBE->(RecLock("JBE", .F.))
		JBE->JBE_MENSAG := STR0021 + cCurso + STR0022 + cPerlet //"Nao existe vaga disponivel para nenhuma turma do Curso Vigente " | ", Periodo Letivo "###"
		JBE->(MsUnLock())
	EndIf
	Return .F.
EndIf

//VerIfica se tem grade de aulas cadastrada para o curso, periodo letivo e turma em que o aluno sera matriculado
JBK->( dbSetOrder(1) ) //JBK_FILIAL+JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA
if !JBK->( dbSeek(xFilial("JBK") + cCurso + cPerlet + cHabili + cTurma) )
	If Upper(AllTrim(FunName())) == "ACAA350" //Se estah sendo executado a partir da rotina (Gera Matric. Aut.), gera a mensagem no arquivo de log
		AcaLog(cArquivo, STR0023 + cCurso + STR0084+ cUnidade + STR0024 + cPerlet + STR0025 + cTurma + STR0026) //"A Grade de Aulas do curso vigente " | ", Periodo Letivo " | ", Turma " | " nao esta cadastrada."
	EndIf
	if JBE->( dbSeek(xFilial("JBE") + cNumRA + cCurso + cPerlet + cHabili ) )
		JBE->(RecLock("JBE", .F.))
		JBE->JBE_MENSAG := STR0023 + cCurso + STR0024 + cPerlet + STR0025 + cTurma + STR0026 //"A Grade de Aulas do curso vigente " | ", Periodo Letivo " | ", Turma " | " nao esta cadastrada."
		JBE->(MsUnLock())
	EndIf
	Return .F.
EndIf

//VerIfica se existe reserva para o aluno que ainda nao tenha vinculo com turma.
//Caso encontrar reserva sem turma, atualiza a turma em que o aluno tera a reserva
JBM->( dbSetOrder(2) )
if JBM->( dbSeek( xFilial("JBM")+PadR(cNumRA, TamSx3("JBM_CODIDE")[1])+"2"+cCurso+cPerlet+cHabili) ) .and. Empty(JBM->JBM_TURMA)
	JBM->(RecLock("JBM", .F.))
	JBM->JBM_TURMA := cTurma
	JBM->(MsUnLock())
EndIf

//Atualiza a turma na JBE caso ainda esteja em branco
if JBE->( dbSeek(xFilial("JBE") + cNumRA + cCurso + cPerlet + cHabili + Space( TamSX3("JBE_TURMA")[1] ) ) )
	JBE->(RecLock("JBE", .F.))
	JBE->JBE_TURMA := cTurma
	JBE->(MsUnLock())
EndIf

If lAprov
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Aluno aprovado em todas as disciplinas.                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBE->( dbSetOrder(1) ) // JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_TURMA
	
	If JBE->( dbSeek(xFilial("JBE") + cNumRA + cCurso + cPerlet + cHabili + cTurma) ) .and. !lEAD 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Aluno com re-matricula, mudar somente a situacao.            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While JBE->( !eof() .and. JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA == xFilial("JBE")+cNumRA+cCurso+cPerlet+cHabili+cTurma )
			If JBE->JBE_SITUAC != "2"   		// Pre-matricula
				lMatricula := .t.
				If ExistBlock("ACAtAlu1")
					U_ACAtAlu1("JBE")
				EndIf                                                  
				
				If lBloq
					If JBE->JBE_TIPO $ "12"
						cTipo := "2"
					elseIf JBE->JBE_TIPO $ "45"
						cTipo := "5"       
					else
						cTipo := JBE->JBE_TIPO
					EndIf
				else
					If JBE->JBE_TIPO == "2"
						cTipo := "1"
					elseIf JBE->JBE_TIPO == "5"
						cTipo := "4"
					else
						cTipo := JBE->JBE_TIPO
					EndIf	
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Estrutura do array de Retorno (aPgBolRem):                                                           ³
				//³                                                                                                      ³
				//³ aArray[n][1] : (Sim/Não) Se .T. Contina o processamento, se não Aborta                               ³
				//³ aArray[n][2] : Mensagem de Log caso não continue o processamento (Acalog)                            ³
				//³ aArray[n][3] : Mensagem de Log caso não continue o processamento (A480GrvMens                        ³
				//³ aArray[n][4] : Altera primeira posição do JBE_BOLETO para X (pagou a rematricula)                    ³
				//³ aArray[n][5] : Altera JBE_SITUAC (1-Pre/2-Mat) (.T./.F. - Se True, situação = 2, else VerIficar)     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				if ( Substr(FunName(),1,3) $ "FIN" .OR. ProcName(1) == "ACFINA070") .and. lAc480bre
					aPgBolRem := U_AC480BRE(cNumRA, cCurso, JBE->JBE_ANOLET, JBE->JBE_PERIOD )   
				Endif
				RecLock("JBE",.F.)
				JBE->JBE_DTMATR := dDatabase 	// Data de Matricula
				If !lAc480bre 
					JBE->JBE_SITUAC := If( AC480Pre( cCurso, cPerlet, cHabili ) .and. !AC350Pago( cNumRA, cCurso, cPerlet ), "1", "2" ) // Pre-Matricula
				Else
					JBE->JBE_SITUAC := if( aPgBolRem[5], "2", if( AC480Pre( cCurso, cPerlet, cHabili ) .and. !AC350Pago( cNumRA, cCurso, cPerlet ), "1", "2" ))
					If aPgBolRem[4]
						JBE->JBE_BOLETO := 'X' + Substr(JBE->JBE_BOLETO,2,TamSX3("JBE_BOLETO")[1])
					EndIf
				EndIf
				JBE->JBE_ATIVO  := If( JBE->JBE_SITUAC == "2", "1", "2" ) // Sim   
				JBE->JBE_TIPO   := cTipo
				JBE->( MsUnLock() )
				
				If JBE->JBE_ATIVO == "2"
					If TCCanOpen(RetSqlName("JJ2"))
						JJ2->( dbSetOrder( 1 ) )
			   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
			   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
								RecLock( "JJ2", .F. )	
								JJ2->JJ2_ATIVO  := "2"	
				   				JJ2->( MsUnlock() )
				   			   
				   				JJ2->(dbSkip())
				   			End
					    Endif
					Endif
				 Endif 
				JA2->( dbsetorder(1) )	
				JA2->( dbSeek( xFilial("JA2") + JBE->JBE_NUMRA ) )
				RecLock("JA2", .F.)
				JA2->JA2_STATUS := Iif(JBE->JBE_ATIVO =="1", "1", "2")   // 1 SIM 2 PROVISORIO
				JA2->( MsUnLock() )
				
				If ExistBlock("ACAtAlu2")
					U_ACAtAlu2("JBE")
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pesquisa o Arquivo JC7 (Itens da Alocacao do Aluno).         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JC7->( dbSetOrder(1) )
				if JC7->( dbSeek( xFilial("JC7")+cNumRA+cCurso+cPerlet+cHabili+cTurma ) )
					While JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA == xFilial("JC7")+cNumRA+cCurso+cPerlet+cHabili+cTurma )
						
						JAS->( dbSetOrder(2) )  // FILIAL+CODCUR+JBE_PERLET+JBE_TURMA
						If JAS->( dbSeek( xFilial("JAS")+cCurso+cPerlet+cHabili+JC7->JC7_DISCIP ) ) .and. JAS->JAS_ESCDIA <> "1"
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ VerIfica se ja foi analisado o(s) Pre-Requisito(s) da disci- ³
							//³ plina.                                                       ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nElemPre := Ascan(aPreReq, { |x| x[1] == JC7->JC7_DISCIP })
							
							If Empty(nElemPre)
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ VerIfica se a disciplina tem Pre-Requisito, e se a mesma foi ³
								//³ cursada.                                                     ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								aNaoJBZ := A350PreReq(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_DISCIP)
								
								Aadd(aPreReq, { JC7->JC7_DISCIP, Empty(aNaoJBZ) })
								
								nElemPre := Len(aPreReq)
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Atualiza o relatorio de Log com a inconsistencia.            ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								For nA := 1 To Len(aNaoJBZ)
									If Empty(cHabili)
										AcaLog(cArquivo, STR0037 + cNumRA + STR0038 + cCurso + STR0084+ cUnidade + STR0039 + cPerlet + STR0040 + cTurma + STR0041 + aNaoJBZ[nA] + STR0042 + JC7->JC7_DISCIP + STR0043) // "RA : "  | ", Curso Vigente " | ", Periodo Letivo " | ", Turma " | ". O Pre-requisito " | " da Disciplina " | " nao foi cumprido."
									Else
										AcaLog(cArquivo, STR0037 + cNumRA + STR0038 + cCurso + STR0084+ cUnidade + STR0039 + cPerlet + STR0069 + cHabili + STR0040 + cTurma + STR0041 + aNaoJBZ[nA] + STR0042 + JC7->JC7_DISCIP + STR0043) // "RA : "  | ", Curso Vigente " | ", Periodo Letivo " | ", Habilitação " | ", Turma " | ". O Pre-requisito " | " da Disciplina " | " nao foi cumprido."
									EndIf
								Next nA
								
								If !Empty(aNaoJBZ)
									A480GrvMens(cNumRA, cCurso, cPerlet, cHabili, cTurma, STR0053)  // "Existem Pre-requisitos que nao foram cumpridos"
								EndIf
							EndIf
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Atualiza o array com a alocacao do aluno.                    ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nElem := Ascan(aReservadas, { |x| x[1] + x[2] + x[3] + x[4] + x[5] == JC7->JC7_DISCIP + JC7->JC7_CODLOC + JC7->JC7_CODPRE + JC7->JC7_ANDAR + JC7->JC7_CODSAL })
							
							If Empty(nElem)
								Aadd(aReservadas, { JC7->JC7_DISCIP, JC7->JC7_CODLOC, JC7->JC7_CODPRE, JC7->JC7_ANDAR, JC7->JC7_CODSAL, aPreReq[nElemPre][2] })
							EndIf
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Altera a disciplina da alocacao de pre-matricula do aluno,   ³
							//³ caso algum pre-requisito nao tenha sido cumprido.            ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If !aPreReq[nElemPre][2] .or. (lBloq .and. JC7->JC7_SITDIS == "010")
								RecLock("JC7", .F.)
								JC7->JC7_SITUAC := "A" // A cursar
								JC7->(MsUnLock())
							EndIf
						EndIf
						JC7->( dbSkip() )
					End
				else
					//Gera alocacao do aluno na JC7
					Ac350GerJC7(cNumRA, cCurso, cPerlet, cHabili, cTurma, cSerAnt, cHabAnt, lSubTurma, cSubAnt, lBloq)
				EndIf
			EndIf
			JBE->( dbSkip() )
		End
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Retorna as disciplinas que ja foram cursadas e efetua a reserva das que   ³
		//³ nao foram.                                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDisciplinas := A480VerDis(cCurso, cPerlet, cHabili, cTurma, cNumRA, @aReservadas, @lOk, @cMensagem, mv_par08)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estrutura do array de Retorno (aPgBolRem):                                                           ³
		//³                                                                                                      ³
		//³ aArray[n][1] : (Sim/Não) Se .T. Contina o processamento, se não Aborta                               ³
		//³ aArray[n][2] : Mensagem de Log caso não continue o processamento (Acalog)                            ³
		//³ aArray[n][3] : Mensagem de Log caso não continue o processamento (A480GrvMens                        ³
		//³ aArray[n][4] : Altera primeira posição do JBE_BOLETO para X (pagou a rematricula)                    ³
		//³ aArray[n][5] : Altera JBE_SITUAC (1-Pre/2-Mat) (.T./.F. - Se True, situação = 2, else VerIficar)     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if ( Substr(FunName(),1,3) $ "FIN" .OR. ProcName(1) == "ACFINA070")  .and. lAc480bre
			aPgBolRem := U_AC480BRE(cNumRA, cCurso, JBE->JBE_ANOLET, JBE->JBE_PERIOD )   
		Endif
		If lOk
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Aluno sem re-matricula, gera a matricula para as disciplinas.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JBE->( dbSetOrder(1) )
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ<¿
			//³Verifica se no proximo periodo existe sub-turma.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ<Ù
			If	!Empty(JBE->( FieldPos("JBE_SUBTUR") ))                     
				DbSelectarea("JBL")			
				DbSetorder(16)
				cSubtur	:= cSubAnt
				If ! JBL->(DbSeek(xfilial()+cCurso+cPerlet+cHabili+cTurma+cSubtur)) 
					cSubtur	:= ""
				Endif
			Endif								

			If !ACGetJBE( cNumRA, cCurso, cPerlet, cHabili,, {'1','2','5'} )
				lMatricula := .t.
				RecLock("JBE",.T.)
				JBE->JBE_FILIAL := xFilial("JBE")
				JBE->JBE_NUMRA  := cNumRA
				JBE->JBE_CODCUR := cCurso
				JBE->JBE_PERLET := cPerlet
				JBE->JBE_HABILI := cHabili
				JBE->JBE_TURMA  := cTurma  //QRY_JBK->JBK_TURMA
				JBE->JBE_DTMATR := dDataBase
				JBE->JBE_KITMAT := "2"		// Pendente
				JBE->JBE_TIPO	:= "1"		// Normal
				If lSubTurma
					JBE->JBE_SUBTUR := cSubtur
				EndIf
				If JBE->(FieldPos("JBE_SEQ")) > 0
					JBE->JBE_SEQ    := ACSequence( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_TURMA, JBE->JBE_HABILI )
				EndIf
				
			Else
				If ExistBlock("ACAtAlu1")
					U_ACAtAlu1("JBE")
				EndIf
				RecLock("JBE",.F.)
			EndIf
			
			If lBloq
				If JBE->JBE_TIPO $ "12"
					cTipo := "2"
				elseIf JBE->JBE_TIPO $ "45"
					cTipo := "5"       
				else
					cTipo := JBE->JBE_TIPO
				EndIf
			else
				If JBE->JBE_TIPO == "2"
					cTipo := "1"
				elseIf JBE->JBE_TIPO == "5"
					cTipo := "4"
				else
					cTipo := JBE->JBE_TIPO
				EndIf	
			EndIf
			
			//-- Posiciona no JAR do Período de Gravação
			//-- Fabiana Leal Pereira - 26/07/2006
			JAR->( dbSetOrder(1) )
			JAR->( dbSeek( xFilial("JAR") + cCurso + cPerlet + cHabili ) )
			JBE->JBE_ANOLET := JAR->JAR_ANOLET
			JBE->JBE_PERIOD := JAR->JAR_PERIOD
			If !lAc480bre 
				JBE->JBE_SITUAC := If( AC480Pre( cCurso, cPerlet, cHabili ) .and. !AC350Pago( cNumRA, cCurso, cPerlet ), "1", "2" ) // Pre-Matricula
				If AC350Pago( cNumRA, cCurso, cPerlet )
					JBE->JBE_BOLETO := 'X' + Substr(JBE->JBE_BOLETO,2,TamSX3("JBE_BOLETO")[1])
				EndIf	
			Else
				JBE->JBE_SITUAC := IIf (aPgBolRem[5], "2", If( AC480Pre( cCurso, cPerlet, cHabili ) .and. !AC350Pago( cNumRA, cCurso, cPerlet ), "1", "2" ))
				If aPgBolRem[4]
					JBE->JBE_BOLETO := 'X' + Substr(JBE->JBE_BOLETO,2,TamSX3("JBE_BOLETO")[1])
				EndIf
			EndIf
			JBE->JBE_ATIVO  := If( JBE->JBE_SITUAC == "2", "1", "2" ) // Ativo
			JBE->JBE_TIPO   := cTipo
			JBE->( MsUnLock() )
			
			If JBE->JBE_ATIVO == "2"
				If TCCanOpen(RetSqlName("JJ2"))
					JJ2->( dbSetOrder( 1 ) )
		   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
		   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
							RecLock( "JJ2", .F. )	
							JJ2->JJ2_ATIVO  := "2"	
			   				JJ2->( MsUnlock() )
			   			   
			   				JJ2->(dbSkip())
			   			End
				    Endif
				Endif
			 Endif
			ja2->( dbsetorder(1) ) 
			JA2->( dbSeek( xFilial("JA2") + JBE->JBE_NUMRA ) )
			RecLock("JA2", .F.)
			JA2->JA2_STATUS := Iif(JBE->JBE_ATIVO =="1", "1", "2")   // 1 SIM 2 PROVISORIO
			JA2->( MsUnLock() )
			If ExistBlock("ACAtAlu2")
				U_ACAtAlu2("JBE")
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa o Arquivo JBL (Itens da Grade Curricular).                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JBL->( dbSetOrder(1) )
			If JBL->( !dbSeek(xFilial("JBL") + cCurso + cPerlet + cHabili + cTurma) )
				
				nTipo      := 2
				lMatricula := .F.
				
				If Empty(cHabili)
					AcaLog(cArquivo, STR0023 + cCurso + STR0084+ cUnidade + STR0024 + cPerlet + STR0025 + cTurma + STR0026) // "A Grade de Aulas do curso vigente " | ", Periodo Letivo " | ", Turma " | " nao esta cadastrada."
				Else
					AcaLog(cArquivo, STR0023 + cCurso + STR0084+ cUnidade + STR0024 + cPerlet + STR0069 + cHabili + STR0025 + cTurma + STR0026) // "A Grade de Aulas do curso vigente " | ", Periodo Letivo " | ", Habilitação " | ", Turma " | " nao esta cadastrada."
				EndIf
				
				A480GrvMens(cNumRA, cCurso, cPerlet, cHabili, cTurma, STR0054 + cTurma + STR0055)  // "A Grade de Aulas do proximo Periodo Letivo, na turma " | ", nao esta cadastrada"

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Estorna a matricula no Arquivo JAR (Curriculo x Periodo Letivo).          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AcaVerJAR(cCurso, cPerlet, cHabili, 5)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Estorna a matricula da turma.                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AcaVerJBO(cCurso, cPerlet, cHabili, cTurma, 5)
				
				If ExistBlock("ACAtAlu1")
					U_ACAtAlu1("JBE")
				EndIf
				
				RecLock("JBE", .F.)
				JBE->( dbDelete() )
				JBE->( MsUnLock() )
				
				If ExistBlock("ACAtAlu2")
					U_ACAtAlu2("JBE")
				EndIf
				
			Else
				While JBL->( !eof() .and. JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA == xFilial("JBL")+cCurso+cPerlet+cHabili+cTurma )
				
					If lSubTurma .And. !Empty( JBL->JBL_SUBTUR ) .And. JBL->JBL_SUBTUR <> cSubAnt
						JBL->( dbSkip() )
						Loop
					EndIf

					JAH->( dbSetOrder(1) )
					JAH->( dbSeek(xFilial("JAH") + JBL->JBL_CODCUR) )

					JAS->( dbSetOrder(2) )  // FILIAL+CODCUR+JBE_PERLET
					JAS->( dbSeek(xFilial("JAS") + cCurso + cPerlet + cHabili + JBL->JBL_CODDIS) )
					cEscDia := JAS->JAS_ESCDIA
					
					If (JAS->JAS_TIPO == "1" .OR. mv_par08 == 1) // Disciplina obrigatoria
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Posiciona tabela de Aproveitamento de Estudo para saber a disciplina ja consta ³
						//³ como dispensada.                                                               ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						JCO->( dbSetOrder(1) )		// RA + Curso + Perido Letivo + Disciplina
						lDispensado := JCO->( dbSeek(xFilial("JCO")+cNumRA+cCurso+cPerlet+cHabili+JBL->JBL_CODDIS) )
							
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Pesquisa o Arquivo JC7 (Itens da Alocacao do Aluno).                      ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						JC7->( dbSetOrder(1) )
						If JC7->( !dbSeek(xFilial("JC7") + cNumRA + cCurso + cPerlet + cHabili + cTurma + JBL->JBL_CODDIS + JBL->JBL_CODLOC + JBL->JBL_CODPRE + JBL->JBL_ANDAR + JBL->JBL_CODSAL + JBL->JBL_DIASEM + JBL->JBL_HORA1) )
							If cEscdia <> "1" .Or. ( lSubTurma .And. !Empty( JBL->JBL_SUBTUR ) )
								RecLock("JC7",.T.)
								JC7->JC7_FILIAL := xFilial("JC7")
								JC7->JC7_NUMRA  := cNumRA
								JC7->JC7_CODCUR := cCurso
								JC7->JC7_PERLET := cPerlet
								JC7->JC7_HABILI := cHabili
								JC7->JC7_TURMA  := cTurma
								JC7->JC7_DISCIP := JBL->JBL_CODDIS
								JC7->JC7_SITDIS := if(lDispensada, "003", "010")		// Normal
								
								If lSubTurma .And. !Empty( JBL->JBL_SUBTUR )
									JC7->JC7_SUBTUR := JBL->JBL_SUBTUR
								EndIf
							EndIf
						Else
							RecLock("JC7",.F.)
						EndIf
					
   						nElemPre := Ascan(aPreReq, { |x| x[1] == JC7->JC7_DISCIP })
						If Empty(nElemPre)
							aNaoJBZ := A350PreReq(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_DISCIP)
							Aadd(aPreReq, { JC7->JC7_DISCIP, Empty(aNaoJBZ) })
							nElemPre := Len(aPreReq)
						EndIf
					
						JC7->JC7_SITUAC := IIf(lDispensado, "8", If(aPreReq[nElemPre][2] .and. ! lBloq,"1","A"))   // 8 - Dispensado; 1 - Cursando ; A-A cursar
						JC7->JC7_CODHOR := JBL->JBL_CODHOR
						JC7->JC7_DIASEM := JBL->JBL_DIASEM
						JC7->JC7_HORA1  := JBL->JBL_HORA1
						JC7->JC7_HORA2  := JBL->JBL_HORA2
						JC7->JC7_CODPRF := JBL->JBL_MATPRF
						JC7->JC7_CODPR2 := JBL->JBL_MATPR2
						JC7->JC7_CODPR3 := JBL->JBL_MATPR3
						JC7->JC7_CODPR4 := JBL->JBL_MATPR4
						JC7->JC7_CODPR5 := JBL->JBL_MATPR5
						JC7->JC7_CODPR6 := JBL->JBL_MATPR6
						JC7->JC7_CODPR7 := JBL->JBL_MATPR7
						JC7->JC7_CODPR8 := JBL->JBL_MATPR8
						JC7->JC7_CODLOC := JBL->JBL_CODLOC
						JC7->JC7_CODPRE := JBL->JBL_CODPRE
						JC7->JC7_ANDAR  := JBL->JBL_ANDAR
						JC7->JC7_CODSAL := JBL->JBL_CODSAL
						
						If lDispensado
							JC7->JC7_MEDFIM := JCO->JCO_MEDFIM
							JC7->JC7_MEDCON := JCO->JCO_MEDCON
							JC7->JC7_CODINS := JCO->JCO_CODINS
							JC7->JC7_ANOINS := JCO->JCO_ANOINS
						EndIf
						
						If JC7->(FieldPos("JC7_SEQ")) > 0
							JC7->JC7_SEQ    := ACSequence(cNumRA, cCurso, cPerlet, cTurma, cHabili, .F.)
					  	EndIf
						
						If lSubTurma .And. !Empty( JBL->JBL_SUBTUR )
							JC7->JC7_SUBTUR := JBL->JBL_SUBTUR
						EndIf  
						
						cTipGrd := if( JAF->( FieldPos( "JAF_TIPGRD" ) ) == 0, "1", Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+cCurso, "JAH_CURSO")+JAH->JAH_VERSAO, "JAF_TIPGRD") ) //Retorno da escolha de Grade
												   
						If cTipGrd == "2" .AND. JC7->( FieldPos( "JC7_AULA" ) ) > 0    
					   		JD2->(dbSetOrder(6))
					   		JD2->(DbSeek(xFilial("JD2")+cCurso+cPerLet+cHabili+cTurma+JBL->JBL_CODDIS+JBL->JBL_CODLOC+JBL->JBL_CODPRE+JBL->JBL_ANDAR+JBL->JBL_CODSAL+JBL->JBL_DIASEM+JBL->JBL_CODHOR+JBL->JBL_HORA1+JBL->JBL_HORA2))
	                        While !JD2->(EOF()) .AND. JD2->( JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_CODDIS+JD2_CODLOC+JD2_CODPRE+JD2_ANDAR+JD2_CODSAL+JD2_DIASEM+JD2_CODHOR+JD2_HORA1+JD2_HORA2) ==;
	                        							xFilial("JD2")+cCurso+cPerLet+cHabili+cTurma+JBL->JBL_CODDIS+JBL->JBL_CODLOC+JBL->JBL_CODPRE+JBL->JBL_ANDAR+JBL->JBL_CODSAL+JBL->JBL_DIASEM+JBL->JBL_CODHOR+JBL->JBL_HORA1+JBL->JBL_HORA2
		                        If JC7->( FieldPos( "JC7_SUBTUR" ) ) > 0 
			                        If JBL->JBL_SUBTUR == JD2->JD2_SUBTUR
										JC7->JC7_AULA := JD2->JD2_AULA 
										Exit 
									Endif 
								Else
									JC7->JC7_AULA := JD2->JD2_AULA 
									Exit 
								Endif
								JD2->(DbSkip())
							End
						Endif
					
						JC7->( msUnLock() )
					EndIf
					JBL->( dbSkip() )
					
				    JB5->( dbSetOrder(1) )
					JB5->( dbSeek( xfilial("JB5") + cCurso + cPerlet + cHabili ) )
					
					JAR->( dbSetOrder(1) )
					JAR->( dbSeek( xFilial("JAR") + cCurso + cPerlet + cHabili ) )
								
					If JB5->JB5_MATPAG == "2"
						 // FUNCAO QUE VERIfICA SE O NUMERO DE DPS DEVEM BLOQUEAR O ALUno
						AcBloqAlu(cNumRa, cCurso, cPerLet, cHabili, cTurma, JAR->JAR_DPMAX, cSerAnt, cHabAnt)
				 	EndIf 
					
				End
			EndIf
			for nA := 1 to len( aReservadas )
				AcaVerJCE( cCurso, cPerlet, cHabili, cTurma, aReservadas[nA,1], aReservadas[nA,2], aReservadas[nA,3], aReservadas[nA,4], aReservadas[nA,5], aReservadas[nA,6], aReservadas[nA,7], aReservadas[nA,8], nTipo)
			next nA
		else
			AcaLog(cArquivo, cMensagem )
			A480GrvMens(cNumRa, cCurso, cPerLet, cHabili, cTurma, cMensagem )
		EndIf
	EndIf
EndIf

Return lMatricula

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ACA350Fin ³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 15/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ VerIfica se deve ou nao gerar a matricula para o aluno.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ACA350Fin( ExpC1 )                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - gera (.T.) ou nao gera (.F.) matricula para o aluno³±±
±±³          ³ ExpC2 - numero do RA do aluno a ser matriculado            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa350                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA350Fin(cNumRA, cArquivo, c480Curso, c480PerLet, c480Habili, c480Turma, cTipo, lLog)
Local aAreaSE1	:= SE1->( GetAreA() )
Local cBlReMatr := AllTrim(GetMV("MV_ACBLQRE"))    // Bloqueio ou nao da re-matricula se houver titulo em atraso.
Local lGeraMatr := .T.
Local nBlVlrMin := GetMv("MV_ACVLMIN")  // Valor minimo para o bloqueio da re-matricula.
Local dDtIniDeb := GetNewPar( "MV_ACDTDB1", ctod("01/01/1900") )
Local dDtFimDeb := GetNewPar( "MV_ACDTDB2", ctod("31/12/2100") )
Local nTotMes	:= 0
Local nTotOut	:= 0
Local lVenRea   := GetNewPar( "MV_ACVCTRE", .F.) // considera parametros dt.ini deb e dt.fim deb no campo E1_VENCREA
Local aCodCli	:= {}

Default lLog := .F.

If aPrefixo == nil                              
	aPrefixo 	:= ACPrefixo()
EndIf

If cBlReMatr != "1" .and. !( cTipo $ "456" ) // Nao bloqueia re-matricula.
                                                   
	aCodCli := AcCodCliBx( , , cNumRA )

	SE1->( dbSetOrder(8) )	// E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_STATUS+DTOS(E1_VENCREA)
	SE1->( dbSeek( xFilial("SE1")+aCodCli[1][1]+aCodCli[1][2]+"A" ) )
	while SE1->( !eof() .and. E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_STATUS == xFilial("SE1")+aCodCli[1][1]+aCodCli[1][2]+"A" )
		If ( !lVenRea .and. SE1->E1_VENCREA < dDatabase ) .or. ( lVenRea .and. SE1->E1_VENCREA >= dDtIniDeb .and. SE1->E1_VENCREA <= dDtFimDeb )
			If (SE1->E1_PREFIXO == aPrefixo[ __MES ] .or. SE1->E1_PREFIXO == aPrefixo[ __DIS ]).and. !(AllTrim(SE1->E1_TIPO)$"RA|NCC") 
				nTotMes += SE1->E1_SALDO
			elseIf SE1->E1_PREFIXO <> aPrefixo[ __MAT ] .and. !(AllTrim(SE1->E1_TIPO)$"RA|NCC")  // sumarizar apenas titulos que nao sejam MAT
				nTotOut += SE1->E1_SALDO
			EndIf
		EndIf
		SE1->( dbSkip() )
	end

	SE1->( RestArea(aAreaSE1) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada criado por Icaro Queiroz em 20/Outubro/2006      ³
//³ Retorna .T. caso haja excecao para bloqueio do aluno - referente  ³
//³ ao previsto atraves do parametro MV_ACBLQRE, se .F. considerara o ³
//³ parametro na integra.                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If (( cBlReMatr == "2" .and. nTotMes > nBlVlrMin ) .or. ( cBlReMatr == "3" .and. ( nTotMes > 0 .or. nTotOut > nBlVlrMin )) ) ;
	.And. !IIf(ExistBlock("Ac350BLQ"), ExecBlock("Ac350BLQ", .F., .F.,{cNumRA, c480Curso, c480Turma, c480PerLet, c480Habili}), .F.)
		lGeraMatr := .F.
		AcaLog(cArquivo, cNumRA + STR0038 + c480Curso + STR0084+ Posicione("JAH",1, xFilial("JAH")+c480Curso,"JAH_UNIDAD") +STR0025 + c480Turma + " - " + STR0044 ) // "Existem débitos financeiros, de acordo com os parametros MV_ACBLQRE e MV_ACVLMIN."
		lLog := .T.
		A480GrvMens(cNumRA, c480Curso, c480PerLet, c480Habili, c480Turma, STR0044 )  // "Existem débitos financeiros, de acordo com os parametros MV_ACBLQRE e MV_ACVLMIN."
	
	Elseif cBlReMatr == "2"  .And. lVenRea  .And. Empty(dDtIniDeb) .And. Empty(dDtFimDeb )  
		lGeraMatr := .F.
		AcaLog(cArquivo, cNumRA + STR0038 + c480Curso + STR0084+ Posicione("JAH",1, xFilial("JAH")+c480Curso,"JAH_UNIDAD") +STR0025 + c480Turma + " - " + STR0087 ) // "Existem débitos financeiros, de acordo com os parametros MV_ACBLQRE e MV_ACVLMIN."
		lLog := .T.
		A480GrvMens(cNumRA, c480Curso, c480PerLet, c480Habili, c480Turma, STR0087 )  // "Existem débitos financeiros, de acordo com os parametros MV_ACBLQRE e MV_ACVLMIN."	
	EndIf
EndIf

Return lGeraMatr

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Ac350BxTit ³ Autor ³ Marcos Cesar        ³ Data ³ 10/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ VerIfica se o titulo de matricula foi baixado.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := Ac350BxTit(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Numero do RA do aluno                              ³±±
±±³          ³ ExpC2 : Nome do Arquivo de Log                             ³±±
±±³          ³ ExpC3 : Codigo do Curso Vigente                            ³±±
±±³          ³ ExpC4 : Periodo Letivo                                     ³±±
±±³          ³ ExpC5 : Turma                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 : gera (.T.) ou nao gera (.F.) matricula para o aluno³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa350                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac350BxTit(cNumRA, cArquivo, c480Curso, c480PerLet, c480Habili, c480Turma)
Local aAreaSE1  := SE1->(GetArea())
Local aAreaJAH  := JAH->(GetArea())
Local aAreaJB5  := JB5->(GetArea())
Local cNrDoc    := c480Curso + c480PerLet
Local lGeraMatr := .T.
Local lSeekSE1  := .F.
Local cPerAnt   := StrZero( Val(c480PerLet)-1, TamSX3("JBE_PERLET")[1] )
Local aCodCli	:= {}          
Local lSaldo    := .F. // saldo maior que zero

Default cArquivo := "ACAA350.LOG"

If aPrefixo == nil
	aPrefixo 	:= ACPrefixo()
EndIf
	
JAH->( dbSetOrder(1) )
JAH->( dbSeek(xFilial("JAH") + c480Curso) )

If JAH->JAH_VALOR == "1" .and. if(JAH->( FieldPos("JAH_TPPARC") ) > 0, JAH->JAH_TPPARC <> "2", .T.)
	
	// Ponto de Entrada AC480Fin para definir de deve ou não verIficar dados financeiros do curso
	If ExistBlock("AC480Fin")
		lGeraMatr := ExecBlock("AC480Fin",.F.,.F.,{ cNumRA, c480Curso, cPerAnt, c480Turma, cArquivo })
	else
		JB5->(dbSetOrder(1))
		If JB5->(dbSeek(xFilial("JB5") + c480Curso + c480PerLet + c480Habili + "01" ))
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ VerIfica se o curso tem valor e a matricula e vinculada ao   ³
			//³ pagamento e o aluno não tem liminar judicial financeira.     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If JB5->JB5_MATPAG == "1" .And. ! JBE->JBE_TIPO $ "456"
				cNrDoc := PADR(cNrDoc,TamSX3("E1_NRDOC")[1])

				lSaldo	:= .F.
				JA2->( dbSetOrder(1) )
				JA2->( dbSeek( xFilial("JA2") + cNumRA ) )
				
				aCodCli := AcCodCliBx( , , cNumRA )
				
				If GetNewPar( "MV_ACMATBX", .F. )
				    //se T, somente gera matricula se todos estiverem baixados
					cQuery := "SELECT Count(*) CONTA, SUM(E1_SALDO) E1_SALDO FROM "+RetSqlName("SE1")
					cQuery += " WHERE E1_FILIAL  = '"+xFilial("SE1")+"' "
					cQuery += "   AND (E1_CLIENTE = '"+aCodCli[1,1]+"' OR E1_NUMRA = '" + cNumRA +"')"
					cQuery += "   AND E1_LOJA    = '"+aCodCli[1,2]+"' "
					cQuery += "   AND E1_PREFIXO = '"+aPrefixo[ __MAT ]+"' "
					cQuery += "   AND E1_NRDOC   = '"+cNrDoc+"' " 
					cQuery += "   AND D_E_L_E_T_ = ' ' " 
				
					cQuery := ChangeQuery( cQuery )
					dbUseArea( .T., "TOPCONN", TCGenQRY(,,cQuery), "TRF", .F., .F. )
				
					if !Empty(TRF->CONTA)
						lSeekSE1 := .T.
					endif
					If TRF->E1_SALDO > 0
						lSaldo := .T.
					EndIf
				Else
				    //se F,  gera matricula se estiver pelo  menos 1 baixado
					cQuery := "SELECT Count(*) CONTA, MIN(E1_SALDO) E1_SALDO FROM "+RetSqlName("SE1")
					cQuery += " WHERE E1_FILIAL  = '"+xFilial("SE1")+"' "
					cQuery += "   AND (E1_CLIENTE = '"+aCodCli[1,1]+"' OR E1_NUMRA = '" + cNumRA +"')"
					cQuery += "   AND E1_LOJA    = '"+aCodCli[1,2]+"' "
					cQuery += "   AND E1_PREFIXO = '"+aPrefixo[ __MAT ]+"' "
					cQuery += "   AND E1_NRDOC   = '"+cNrDoc+"' " 
					cQuery += "   AND D_E_L_E_T_ = ' ' " 
				
					cQuery := ChangeQuery( cQuery )
					dbUseArea( .T., "TOPCONN", TCGenQRY(,,cQuery), "TRF", .F., .F. )
				
					if !Empty(TRF->CONTA)
						lSeekSE1 := .T.
					endif
					If TRF->E1_SALDO > 0
						lSaldo := .T.
					EndIf
				
				EndIf	

//				SE1->(dbSetOrder(9)) 	// NumDoc + Prefixo + Cliente + Loja
//				lSeekSE1 := SE1->(dbSeek(xFilial("SE1") + cNrDoc + aPrefixo[ __MAT ] + JA2->JA2_CLIENT + JA2->JA2_LOJA))
				
				If lSeekSE1 .And. lSaldo
					lGeraMatr := .F.
					AcaLog(cArquivo,  STR0057 + cNumRA + STR0038 + c480Curso + STR0084+ Posicione("JAH",1, xFilial("JAH")+c480Curso,"JAH_UNIDAD") +STR0025 + c480Turma+ STR0058) // "A matricula para o aluno " | " nao pode ser realizada, pois o titulo de matricula nao foi baixado."
					A480GrvMens(cNumRA, c480Curso, c480PerLet, c480Habili, c480Turma, STR0059)  // "O titulo de matricula nao foi baixado."
				ElseIf ! lSeekSE1
					lGeraMatr := .F.
					AcaLog(cArquivo,  STR0057 + cNumRA + STR0038 + c480Curso + STR0084+ Posicione("JAH",1, xFilial("JAH")+c480Curso,"JAH_UNIDAD") +STR0025 + c480Turma + STR0060) // "A matricula para o aluno " | " nao pode ser realizada, pois nao existe titulo de matricula."
					A480GrvMens(cNumRA, c480Curso, c480PerLet, c480Habili, c480Turma, STR0061)  // "O titulo de matricula nao existe."
				EndIf
			
				TRF->( dbCloseArea() )
				
				SE1->(RestArea(aAreaSE1))
			EndIf
		Else
			lGeraMatr := .F.
			AcaLog(cArquivo,  STR0057 + cNumRA + STR0038 + c480Curso + STR0084+ Posicione("JAH",1, xFilial("JAH")+c480Curso,"JAH_UNIDAD")+STR0025 + c480Turma+ STR0067) // "A matricula para o aluno " | "não pode ser realizada, por não existem dados financeiros cadastrados para o período letivo desejado."
			A480GrvMens(cNumRA, c480Curso, c480PerLet, c480Turma, STR0066)  // "Não existem dados financeiros cadastrados para o período letivo desejado."
		EndIf
		JB5->(RestArea(aAreaJB5))
	EndIf
	JAH->(RestArea(aAreaJAH))
EndIf

Return lGeraMatr

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A350Formandos ³ Autor ³ Marcos Cesar     ³ Data ³ 09/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ VerIfica se o aluno pode ter o status alterado p/ Formando.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := A350Formandos(ExpC1,ExpC2,ExpC3, ExpC4)           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Numero do RA do Aluno                              ³±±
±±³          ³ ExpC2 : Codigo do Curso Vigente                            ³±±
±±³          ³ ExpC3 : Codigo da Habilitacao                              ³±±
±±³          ³ ExpC4 : Codigo Periodo Letivo                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 : Indica se o aluno esta formado (.T.) ou nao (.F.)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico (Sigagac)                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A350Formandos(cNumRA, cCursoVig, cHabili, cPerLet)
Local aAreaAnt		:= GetArea()
Local lFormado		:= .T.
Local lCumpriu		:= .T.
Local nOptat		:= 0
Local cChave		:= ""
Local lJAR_VERSAO	:= JAR->( FieldPos("JAR_VERSAO") ) > 0 //VerIfica se tem o campo JAR_VERSAO na base
Local cVersao		:= ""

JAH->( dbSetOrder(1) )
JAH->( dbSeek( xFilial("JAH")+cCursoVig ) )

If lJAR_VERSAO
	cVersao := Posicione( "JAR", 1, xFilial( "JAR" ) + cCursoVig + cPerLet + cHabili, "JAR_VERSAO" )
	cChave 	:= "JAH->JAH_CURSO + cVersao"
else
	cChave 	:= "JAH->( JAH_CURSO+JAH_VERSAO )"
EndIf

JAW->( dbSetOrder(1) )
JAW->( dbSeek( xFilial("JAW")+&(cChave)+cPerLet+cHabili) )
while JAW->( JAW_FILIAL+JAW_CURSO+JAW_VERSAO+JAW_PERLET+JAW_HABILI ) == xFilial("JAW")+ &(cChave)+cPerLet+cHabili .and. JAW->( !eof() )
	nOptat += JAW->JAW_QTDOPT
	JAW->( dbSkip() )
end

If TCCanOpen(RetSQLName("JI3")) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Percolhe todos os componentes do curso vigente                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JI3->( dbSetOrder(1) )
	JI3->( dbSeek( xFilial("JI3")+JAH->JAH_CODIGO + cPerLet +cHabili ) )
	while lFormado .and. JI3->( JI3_FILIAL + JI3_CODCUR + JI3_PERLET + JI3_HABILI ) == xFilial("JI3") + JAH->JAH_CURSO +  cPerLet + cHabili .and. JI3->( !eof() )
		
		JI6->(dbSetOrder(1))
		JI6->(dbSeek(xFilial("JI6") + cNumRA + cCursoVig + JI3->JI3_COMP))
		
		lCumpriu := .F.
		while !lCumpriu .and. ! JI6->(eof()) .and. JI6->( JI6_FILIAL+JI6_NUMRA+JI6_CODCUR+JI6_COMP ) == xFilial("JI6")+cNumRA+cCursoVig+JI3->JI3_COMP
			lCumpriu := JI6->JI6_SITUAC$"28"
			JI6->(dbSkip())
		end
		
	   If JI3->JI3_TIPO == "1" .and. !lCumpriu // obrigatorio no curso e nao cumpriu
	      lFormado := .F.
		elseIf JI3->JI3_TIPO == "1"	// Obrigatoria
			lFormado := lFormado .and. lCumpriu
		elseIf JI3->JI3_TIPO == "2" .and. lCumpriu	// Optativa
			nOptat--
		EndIf
		                                    	
		JI3->(dbSkip())
	end

Else

	JAY->( dbSetOrder(1) )
//	JAY->( dbSeek( xFilial("JAY")+ &(cChave)+cPerLet+cHabili ) )
	JAY->( dbSeek( xFilial("JAY")+ &(cChave) ) )
	while lFormado .and. JAY->( JAY_FILIAL+JAY_CURSO+JAY_VERSAO ) == xFilial("JAY")+ &(cChave) .and. JAY->( !eof() )
		If !Empty(JAY->JAY_HABILI) .AND. JAY->JAY_HABILI <> cHabili
		   JAY->(dbSkip())
		   Loop
		EndIf
		JC7->(dbSetOrder(3))
		JC7->(dbSeek(xFilial("JC7") + cNumRA + JAY->JAY_CODDIS))
		
		lCumpriu := .F.
		while !lCumpriu .and. ! JC7->(eof()) .and. JC7->( JC7_FILIAL+JC7_NUMRA+JC7_DISCIP ) == xFilial("JC7")+cNumRA+JAY->JAY_CODDIS
			lCumpriu := JC7->JC7_SITUAC$"28" //2=Aprovado; 8=Dispensado
			JC7->(dbSkip())
		end
		
		// Se nao encontrou aprovação, procura por equivalentes.
		lCumpriu := lCumpriu .or. ACEquiv( cNumRA, JAY->JAY_CODDIS )
		
	   If JAY->JAY_STATUS == "1" .and. !lCumpriu // obrigatorio no curso e nao cumpriu
	      lFormado := .F.
		elseIf JAY->JAY_TIPO == "1"	// Obrigatoria
			lFormado := lFormado .and. lCumpriu
		elseIf JAY->JAY_TIPO == "2" .and. lCumpriu	// Optativa
			nOptat--
		EndIf
		
		JAY->(dbSkip())
	end

EndIf

lFormado := lFormado .and. ( nOptat <= 0 )

RestArea(aAreaAnt)

Return lFormado

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A350PreReq    ³ Autor ³ Marcos Cesar     ³ Data ³ 31/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ VerIfica se o(s) Pre-requisito(s) da disciplina foi cursado³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := A350PreReq(ExpC1,ExpC2,ExpC3,ExpC4)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Numero do RA do Aluno                              ³±±
±±³          ³ ExpC2 : Codigo do Curso Atual do Aluno                     ³±±
±±³          ³ ExpC3 : Codido do Curso onde esta a Disciplina             ³±±
±±³          ³ ExpC4 : Periodo Letivo do curso onde esta a Disciplina     ³±±
±±³          ³ ExpC5 : Habilitacao do curso                               ³±±
±±³          ³ ExpC6 : Codigo da Disciplina                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 : Array com os Pre-requisitos que nao foram cursados.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico (Sigagac)                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A350PreReq(cNumRA, cCurAtu, cCurDis, cPerDis, cHabili, cDisciplina)

Local aAreaJAH   	:= JAH->(GetArea())
Local aAreaJBZ   	:= JBZ->(GetArea())
Local aAreaJC7   	:= JC7->(GetArea())
Local aAreaJAE   	:= JAE->(GetArea())
Local aDisPreReq 	:= {}
Local lCursou    	:= .F.
Local i          	:= 0
Local aAreaJI6
Local aAreaJHZ
Local lJAR_VERSAO	:= JAR->( FieldPos("JAR_VERSAO") ) > 0 //VerIfica se tem o campo JAR_VERSAO na base
Local cVersao		:= ""
Local cChave		:= ""

If lJAR_VERSAO
	cVersao := Posicione( "JAR", 1, xFilial( "JAR" ) + cCurDis + cPerDis + cHabili, "JAR_VERSAO" )
	cChave 	:= JAH->JAH_CURSO + cVersao
else
	cChave 	:= JAH->JAH_CURSO + JAH->JAH_VERSAO
EndIf

If TCCanOpen(RetSQLName("JI6")) 
	aAreaJI6   := JI6->(GetArea())
	aAreaJHZ   := JHZ->(GetArea())
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo JAH (Header do Curso Vigente).                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAH->(dbSetOrder(1))
If JAH->(dbSeek(xFilial("JAH") + cCurDis))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo JBZ (Pre-requisitos de disciplina).                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBZ->(dbSetOrder(1))
	JBZ->(dbSeek(xFilial("JBZ") + cChave + cPerDis + cHabili + cDisciplina))
	
	If TCCanOpen(RetSQLName("JI6")) 

		While JBZ->( !eof() .and. JBZ_FILIAL+JBZ_CURSO+JBZ_VERSAO+JBZ_PERLET+JBZ_HABILI+JBZ_CODDIS == xFilial("JBZ")+JAH->( JAH_CURSO+JAH_VERSAO )+cPerDis+cHabili+cDisciplina )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ VerIfica se o pre-requisito esta associada a algum componente e se a  ³
			//³ situacao do aluno nesse componente esta como aprovado ou dispensando  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JHZ->(dbSetOrder(2))
			JHZ->(dbSeek(xFilial("JHZ") + JAH->JAH_CURSO + JAH->JAH_VERSAO + cPerDis + cHabili + JBZ->JBZ_PREREQ ))

			While JHZ->( !eof() .and. JHZ_FILIAL+JHZ_CURSO+JHZ_VERSAO+JHZ_PERLET+JHZ_HABILI+JHZ_CODDIS == xFilial("JHZ")+JAH->( JAH_CURSO+JAH_VERSAO )+cPerDis+cHabili+JBZ->JBZ_PREREQ )

				if JI6->(dbSeek(xFilial("JI6") + cNumRA + cCurAtu + JHZ->JHZ_COMP))
					If JI6->JI6_SITUAC $ "28"
						lCursou := .T.
						Exit
					Else
						Aadd(aDisPreReq, JI6->JI6_COMP)
					EndIf
				EndIf	

				JHZ->(dbSkip())
			Enddo	

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ VerIfica a situacao das disciplinas pais e filhas                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JC7->(dbSetOrder(4))
			JC7->(dbSeek(xFilial("JC7") + cNumRA + cCurAtu ))

			While JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR == xFilial("JC7")+cNumRA+cCurAtu )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ VerIfica se a propria disciplina foi cumprida                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (JC7->JC7_DISCIP == JBZ->JBZ_PREREQ) 
					If !(JC7->JC7_SITUAC $ "28")
						Aadd(aDisPreReq, JBZ->JBZ_PREREQ)
					EndIf
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ VerIfica se as disciplinas filhas foram cumprida                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JAE->(dbSeek(xFilial("JAE")+JC7->JC7_DISCIP))
				If (JAE->JAE_DISPAI == JBZ->JBZ_PREREQ) 
					If !(JC7->JC7_SITUAC $ "28")
						Aadd(aDisPreReq, JC7->JC7_DISCIP)
					EndIf	
				EndIf
				
				JC7->(dbSkip())
			Enddo

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Faz a mesma verIficacao, nos outros cursos que o aluno cursou, dentro do mesmo curso + versao.   ³
			//³Caso o aluno cursou a disciplina e esta aprovado, retirar a informacao do array de pre-requisitos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aCurTrans := A350CvTran( cNumRA, JBZ->JBZ_CURSO )
			
			for i := 1 to len( aCurTrans )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ VerIfica se o pre-requisito esta associada a algum componente e se a  ³
				//³ situacao do aluno nesse componente esta como aprovado ou dispensando  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JHZ->(dbSetOrder(2))
				JHZ->(dbSeek(xFilial("JHZ") + aCurTrans[i] + JAH->JAH_VERSAO + cPerDis + cHabili + JBZ->JBZ_PREREQ ))

				lCursou := .F.
				While JHZ->( !eof() .and. JHZ_FILIAL+JHZ_CURSO+JHZ_VERSAO+JHZ_PERLET+JHZ_HABILI+JHZ_CODDIS == xFilial("JHZ")+aCurTrans[i]+JAH->JAH_VERSAO+cPerDis+cHabili+JBZ->JBZ_PREREQ )
	
					if JI6->(dbSeek(xFilial("JI6") + cNumRA + aCurTrans[i] + JHZ->JHZ_COMP))
						If JI6->JI6_SITUAC $ "28"
							nPos := Ascan( aDisPreReq ,  JBZ->JBZ_PREREQ  )
							If nPos > 0
								aDel( aDisPreReq, nPos )
								aSize( aDisPreReq, len( aDisPreReq ) - 1 )
							EndIf
							Exit
						EndIf
					EndIf	
	
					JHZ->(dbSkip())
				Enddo	

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ VerIfica a situacao das disciplinas pais e filhas                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JC7->(dbSetOrder(4))
				JC7->(dbSeek(xFilial("JC7") + cNumRA + aCurTrans[i] ))
				While JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR == xFilial("JC7")+cNumRA+aCurTrans[i] )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ VerIfica se a propria disciplina foi cumprida                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If (JC7->JC7_DISCIP == JBZ->JBZ_PREREQ) 
						If (JC7->JC7_SITUAC $ "28")
							nPos := Ascan( aDisPreReq ,  JBZ->JBZ_PREREQ  )
							If nPos > 0
								aDel( aDisPreReq, nPos )
								aSize( aDisPreReq, len( aDisPreReq ) - 1 )
							EndIf
						EndIf	
					EndIf
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ VerIfica se as disciplinas filhas foram cumprida                      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JAE->(dbSeek(xFilial("JAE")+JC7->JC7_DISCIP))
					If (JAE->JAE_DISPAI == JBZ->JBZ_PREREQ) 
						If (JC7->JC7_SITUAC $ "28")
							nPos := Ascan( aDisPreReq ,  JBZ->JBZ_PREREQ  )
							If nPos > 0
								aDel( aDisPreReq, nPos )
								aSize( aDisPreReq, len( aDisPreReq ) - 1 )
							EndIf
						EndIf
					EndIf
					JC7->(dbSkip())
				Enddo
				
			next i
			
			
			JBZ->(dbSkip())
		End

	else
	
		While JBZ->( !eof() .and. JBZ_FILIAL+JBZ_CURSO+JBZ_VERSAO+JBZ_PERLET+JBZ_HABILI+JBZ_CODDIS == xFilial("JBZ")+cChave+cPerDis+cHabili+cDisciplina )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa o Arquivo JBZ (Pre-requisitos de disciplina).                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JC7->(dbSetOrder(4))
			JC7->(dbSeek(xFilial("JC7") + cNumRA + cCurAtu + JBZ->JBZ_PREREQ))
			lCursou := .F.
			
			While JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_DISCIP == xFilial("JC7")+cNumRA+cCurAtu+JBZ->JBZ_PREREQ )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ VerIfica se a disciplina nao foi cursada.                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If JC7->JC7_SITUAC $ "28" //2=Aprovado; 8=Dispensado
					lCursou := .T.
					Exit
				EndIf
				JC7->(dbSkip())
			End
			
			If ! lCursou
				Aadd(aDisPreReq, JBZ->JBZ_PREREQ)
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Faz a mesma verIficacao, nos outros cursos que o aluno cursou, dentro do mesmo curso + versao.   ³
			//³Caso o aluno cursou a disciplina e esta aprovado, retirar a informacao do array de pre-requisitos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aCurTrans := A350CvTran( cNumRA, JBZ->JBZ_CURSO )
			
			for i := 1 to len( aCurTrans )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pesquisa o Arquivo JBZ (Pre-requisitos de disciplina).                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JC7->(dbSetOrder(4))
				JC7->(dbSeek(xFilial("JC7") + cNumRA + aCurTrans[i] + JBZ->JBZ_PREREQ))
				lCursou := .F.
				
				While JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_DISCIP == xFilial("JC7")+cNumRA+aCurTrans[i]+JBZ->JBZ_PREREQ )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ VerIfica se a disciplina nao foi cursada.                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If JC7->JC7_SITUAC $ "28" //2=Aprovado; 8=Dispensado
						lCursou := .T.
						Exit
					EndIf
					JC7->(dbSkip())
				End
				
				If lCursou
					nPos := Ascan( aDisPreReq ,  JBZ->JBZ_PREREQ  )
					If nPos > 0
						aDel( aDisPreReq, nPos )
						aSize( aDisPreReq, len( aDisPreReq ) - 1 )
					EndIf
				EndIf
				
			next i
			
			
			JBZ->(dbSkip())
		Enddo

	EndIf
EndIf

If TCCanOpen(RetSQLName("JI6"))
	JI6->(RestArea(aAreaJI6))
	JHZ->(RestArea(aAreaJHZ))
EndIf

JAH->(RestArea(aAreaJAH))
JBZ->(RestArea(aAreaJBZ))
JC7->(RestArea(aAreaJC7))
JAE->(RestArea(aAreaJAE))

Return aDisPreReq

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC350Pago ºAutor  ³Rafael Rodrigues    º Data ³ 12/JAN/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³VerIfica se o aluno possui matricula paga.                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC350Pago( cNumRA, cCurso, cPerlet )
Local lRet   := .F.
Local cQuery := ""
Local lNaoCic	:= JAH->( FieldPos("JAH_MANCIC") ) > 0

If aPrefixo == nil
	aPrefixo 	:= ACPrefixo()
EndIf

cQuery += "Select R_E_C_N_O_ REC "
cQuery += "  From "
cQuery += RetSQLName("SE1")+" SE1 "
cQuery += " Where E1_FILIAL  = '"+xFilial("SE1")+"' "
cQuery += "   and E1_NUMRA   = '"+cNumRA+"' " 
if lNaoCic .and. Posicione("JAH", 1, xFilial("JAH")+cCurso, "JAH_MANCIC" ) == "1"
	cQuery += "   and E1_NRDOC   = '"+cCurso+"' "
else	
	cQuery += "   and E1_NRDOC   = '"+cCurso+cPerlet+"' "
endIf
cQuery += "   and E1_PREFIXO = '"+aPrefixo[__MAT]+"' "
cQuery += "   and D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery( cQuery )
if Select("TRB350") > 0
	TRB350->( dbCloseArea() )
endif
dbUseArea( .T., "TOPCONN", TCGenQRY(,,cQuery), "TRB350", .F., .F. )

if TRB350->(!Eof())
	While TRB350->(!Eof())
		SE1->(DbGoto(TRB350->REC))
		If SE1->E1_SALDO == 0
			lRet := .T.
			Exit
		EndIf
		TRB350->(dbSkip())
	End
elseif !Empty(nTitRec) 
	SE1->(dbGoto(nTitRec))
	if SE1->E1_SALDO == 0 .and. SE1->E1_PREFIXO == aPrefixo[__MAT]
		lRet := .T.
	endif
endif

TRB350->( dbCloseArea() )

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AjustaSX1 º Autor ³ Gustavo Henrique  º Data ³  14/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ajusta a pergunta chamada "Periodo Letivo" para "Periodo"  º±±
±±º          ³ do ano".                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()
local cPergunt := ""
local cPerSpa  := ""     
local cPerEng  := ""
Local nTam := 0    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca as descricoes em portugues, espanhol e ingles da pergunta "Periodo do Ano" ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX1->( dbSetOrder( 1 ) )
nTam:=Len(SX1->X1_GRUPO)
SX1->( dbSeek( Padr("ACA860",nTam) + "09" ) )

cPergunt := SX1->X1_PERGUNT
cPerSpa  := SX1->X1_PERSPA
cPerEng  := SX1->X1_PERENG

SX1->( dbSeek( Padr("ACA350",nTam) + "03" ) )
             
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso nao seja a pergunta de "Periodo do Ano", atualiza o dicionario SX1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPergunt # SX1->X1_PERGUNT
	RecLock( "SX1", .F. )
	SX1->X1_PERGUNT := cPergunt
	SX1->X1_PERSPA  := cPerSpa
	SX1->X1_PERENG  := cPerEng
	SX1->( msUnlock() )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³inserir o parametro numero do ra no grupo de perguntas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX1->( ! dbSeek( Padr("ACA350",nTam) +"06" )  )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACA350"
	SX1->X1_ORDEM   		:= "06"
	SX1->X1_PERGUNT 		:= "RA de ?"
	SX1->X1_VARIAVL     	:= "mv_ch6" 
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JA2_NUMRA")[1]			  
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par06"
	SX1->X1_F3				:= "JA2"                                  
    SX1->X1_CNT01           := Replicate(" ",TamSX3("JA2_NUMRA")[1]) 
	
	SX1->( msUnlock() )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³inserir o parametro numero do ra no grupo de perguntas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX1->( ! dbSeek( Padr("ACA350",nTam) + "07" ) )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACA350"
	SX1->X1_ORDEM   		:= "07"
	SX1->X1_PERGUNT 		:= "RA até ?"
	SX1->X1_VARIAVL     	:= "mv_ch7" 
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JA2_NUMRA")[1]			  
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par07"
	SX1->X1_F3				:= "JA2"
	SX1->X1_CNT01           := Replicate("z",TamSX3("JA2_NUMRA")[1]) 
	
	SX1->( msUnlock() )
EndIf

SX6->( dbSetOrder(1) )
   
if SX6->( DbSeek("  MV_ACDTDB1") ) .AND. SX6->X6_TIPO # "D"
   SX6->( Reclock("SX6",.F.) )
   SX6->X6_TIPO := "D"
   SX6->( MsUnlock() )
EndIf       

if SX6->( DbSeek("  MV_ACDTDB2") ) .AND. SX6->X6_TIPO # "D"
   SX6->( Reclock("SX6",.F.) )
   SX6->X6_TIPO := "D"
   SX6->( MsUnlock() )
EndIf 

//-- Criação do Parâmetro Associar Disciplina - IBTA 
//-- Fabiana Leal Pereira - 13/06/2006
PutSx1("ACA350","08",STR0082," "," ","mv_ch8" ,"N",001,0,0,"C",""        ,"",,,"mv_par08","Sim","Sim","Sim","","Nao","Nao","Nao")

//Cria o grupo de pergunta da turma
PutSx1("ACA350","09","Turma de ?","¿De Grupo ?","From Class ?","mv_ch9" ,"C",3,0,0,"G","","",,,"mv_par09","","","","","","","")
PutSx1("ACA350","10","Turma ate ?","¿A Grupo ?","To Class ?"  ,"mv_cha" ,"C",3,0,0,"G","","",,,"mv_par10","","","","","","","")

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A350ChkCar³ Autor ³ Robson Alves          ³ Data ³ 10/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Confronta a carga horaria minima optativa com a carga      ³±±
±±³          ³horaria cursada.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAA210Whe()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE - Gestao Educacional                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A350ChkCarg( cCursoVig, cProxPerLet, cMsgErr, lFormado, cNumRA )
Local aEstIni := GetArea()
Local lRet      := .T.
Local nOptatDis := 0
Local nOptatMin := 0
Local cAlias    := GetNextAlias()
Local lExecVld  := JAW->( FieldPos("JAW_CHOPT") ) > 0 //-- VerIfica se o campo existe na base.

If lExecVld
	//-- Soma a carga horaria minima para os periodos anteriores do Curso Vigente.
	cQueryJAW := " SELECT SUM(JAW_CHOPT) JAW_CHOPT FROM " + RetSqlName("JAW")
	cQueryJAW += " WHERE JAW_FILIAL = '" + xFilial("JAW") + "' AND"
	cQueryJAW += " JAW_CURSO = '" + JAH->JAH_CURSO + "' AND"
	cQueryJAW += " JAW_VERSAO = '" + JAH->JAH_VERSAO + "' AND"
	cQueryJAW += " JAW_PERLET <= '" + cProxPerLet + "' AND"
	cQueryJAW += " D_E_L_E_T_ = ' '"
	
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQueryJAW), cAlias, .T., .T. )
	
	TCSetField( cAlias, "JAW_CHOPT", "N", TamSX3("JAW_CHOPT")[1], TamSX3("JAW_CHOPT")[2] )
	
	If (cAlias)->( !Eof() )
		nOptatMin := (cAlias)->JAW_CHOPT
	EndIf
	
	(cAlias)->( dbCloseArea() )

	//-- Obtem as disciplinas optativas
	cQueryJAY := " SELECT DISTINCT JAY_CODDIS, JAY_CARGA FROM " + RetSqlName("JAY")
	cQueryJAY += " WHERE JAY_FILIAL = '" + xFilial("JAY") + "' AND"
	cQueryJAY += " JAY_CURSO = '" + JAH->JAH_CURSO + "' AND"
	cQueryJAY += " JAY_VERSAO = '" + JAH->JAH_VERSAO + "' AND"
	cQueryJAY += " JAY_TIPO = '2' AND" //-- Disciplina Optativa
	cQueryJAY += " D_E_L_E_T_ = ' '"
	
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQueryJAY), cAlias, .T., .T. )
	
	TCSetField( cAlias, "JAY_CARGA", "N", TamSX3("JAY_CARGA")[1], TamSX3("JAY_CARGA")[2] )

	//-- Pesquisa a Alocacao do Aluno para verIficar quais as disciplinas optativas que foram cursadas.
	(cAlias)->(dbGoTop())

	While (cAlias)->(!Eof())
		JC7->(dbSetOrder(4))
		JC7->(dbSeek(xFilial("JC7") + cNumRA + cCursoVig + (cAlias)->JAY_CODDIS))
	
		If JC7->(Found())
			nOptatDis += (cAlias)->JAY_CARGA
		EndIf
		
		(cAlias)->(dbSkip())
	EndDo

	(cAlias)->( dbCloseArea() )

	//-- A carga horaria minima optativa nao pode ser menor que a carga horaria cursada.
	If !( lRet := nOptatDis >= nOptatMin )
		cMsgErr := OemToAnsi( "Carga Horária de optativas cumprida pelo aluno : "		+;
		                       Transform( nOptatDis, "@E 9,999" )	+;
		                       ", foi menor que a carga horária mínima: "					+;
		                       Transform( nOptatMin, "@E 9,999" ) )
	EndIf
EndIf

RestArea(aEstIni)

Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC350StCurºAutora ³Solange Zanardi     º Data ³ 30/Mai/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua o encerramento dos cursos processados que possuirem  º±±
±±º          ³no minimo um aluno formado.                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAA350                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC350StCur(cCursoEncer)
Local cQuery := ""		//String da Query

cQuery += " Select JBE_CODCUR, count(*) QUANT "
cQuery += " From "
cQuery += RetSQLName("JBE")+" JBE "
cQuery += " Where JBE_FILIAL  = '"+xFilial("JBE")+"' "
cQuery += " And JBE_CODCUR IN ("+cCursoEncer+") "
cQuery += " And JBE_ATIVO = '5' "
cQuery += " And D_E_L_E_T_ <> '*' "
cQuery += " Group By JBE_CODCUR "
	
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGenQRY(,,cQuery), "TRB350", .F., .F. )
	
While TRB350->( !Eof() )
	If TRB350->QUANT > 0
		JAH->( dbSetOrder(1) )
		JAH->( dbSeek(xFilial("JAH") + TRB350->JBE_CODCUR ) )
        If JAH->(!Eof())
			JAH->( RecLock("JAH",.F.) )
			JAH->JAH_STATUS := "2"	//Encerrado
			JAH->( MsUnLock() )
		EndIf			
	EndIf	
	TRB350->( dbSkip() )
End
		
TRB350->( dbCloseArea() )
	
Return(Nil)
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC350SelSu³ Autor ³ Robson Alves          ³ Data ³ 02/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite a selecao de sub-turmas, caso esse conceito esteja ³±±
±±³          ³em uso.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico - Sigagac                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC350SelSub( cPerlet, cHabilitacao, cTurma, cCurso, cNumRA )
Local cRet       := " "
Local cQuery     := ""
Local cAlias     := GetNextAlias()
Local aSubTurmas := {}
Local aHList     := {}
Local oNoMarked  := LoadBitmap( GetResources(),'LBNO'			)
Local oMarked	  := LoadBitmap( GetResources(),'LBOK'			)
Local nOpca      := 0
Local nA         := 0
Local oLbxSub, oDlg
Local lClose     := .F.
Local aArea      := GetArea()

//-- Header do ListBox de Sub-Turmas.
Aadd( aHList, "" )
Aadd( aHList, Posicione('SX3', 2, 'JBL_SUBTUR', 'X3Titulo()') )

cQuery := "SELECT DISTINCT JBL_SUBTUR FROM " + RetSqlName("JBL")
cQuery += " WHERE JBL_FILIAL = '" + xFilial("JBL") + "' AND"
cQuery += " JBL_CODCUR = '" + cCurso + "' AND"
cQuery += " JBL_PERLET = '" + cPerLet + "' AND"
cQuery += " JBL_HABILI = '" + cHabilitacao + "' AND"
cQuery += " JBL_TURMA = '" + cTurma + "' AND"
cQuery += " JBL_SUBTUR <> ' ' AND"
cQuery += " D_E_L_E_T_ = ' '"
cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

If (cAlias)->( !Eof() )
	While (cAlias)->( !Eof() )
		Aadd( aSubTurmas, { .F., (cAlias)->JBL_SUBTUR } )
		(cAlias)->( dbSkip() )
	EndDo
	
	DEFINE MSDIALOG oDlg TITLE Iif( !Empty(cNumRA), STR0086 + STR0078 + AllTrim( Posicione( "JA2", 1, xFilial("JA2") + cNumRA, "JA2_NOME" ) ), STR0086 + STR0038 + cCurso + STR0024 + cPerlet + STR0040 + cTurma) FROM 132,69 TO 456,710 OF oMainWnd PIXEL
		@ 20,010 TO 155,310 LABEL STR0085 OF oDlg PIXEL
		@ 27,015 LISTBOX oLbxSub VAR cLbx1 FIELDS HEADER aHList[1],aHList[2] SIZE 289, 123 OF oDlg PIXEL ON DBLCLICK ( AC350Mark( @aSubTurmas, oLbxSub, @lClose ) )
		oLbxSub:SetArray( aSubTurmas )
		oLbxSub:bLine := { || {	IIf(aSubTurmas[oLbxSub:nAT,1 ], oMarked, oNoMarked ),;
			                            aSubTurmas[oLbxSub:nAT,2 ] } }
	ACTIVATE MSDIALOG oDlg  ON INIT EnchoiceBar(oDlg,{|| If( AC350Ok( aSubTurmas ), ( nOpca:=1, oDlg:End() ), nOpca:=0 ) }, {|| nOpca:=0 } ) CENTERED VALID lClose
	
	For nA := 1 To Len( aSubTurmas )
		If aSubTurmas[nA, 1]
			cRet := aSubTurmas[nA, 2]
			Exit
		EndIf
	Next nA
EndIf

(cAlias)->( dbCloseArea() )

RestArea( aArea )

Return( cRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC350Mark  Autor ³ Robson Alves          ³ Data ³ 02/07/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca\Desmarca as sub-turmas.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico - Sigagac                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßÜÜßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC350Mark( aArrayLbx, oLbx, lClose )
Local nA    := 0
Local lMark := !aArrayLbx[oLbx:nAT, 1]

For nA := 1 To Len( aArrayLbx )
	If aArrayLbx[nA, 1]
		aArrayLbx[nA, 1] := .F.
	EndIf
Next nA

If lMark
	aArrayLbx[oLbx:nAT, 1] := .T.
EndIf

lClose := lMark

oLbx:Refresh()

Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC350Ok     Autor ³ Robson Alves          ³ Data ³ 02/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao na confirmacao da tela de sub-turmas.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico - Sigagac                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AC350Ok( aSubTurmas )
Local lRet    := .T.
Local nA      := 0
Local nNoMark := 0

For nA := 1 To Len( aSubTurmas )
	If !aSubTurmas[nA, 1]
		nNoMark++
	EndIf
Next nA

If nNoMark == Len( aSubTurmas )
	MsgStop( 'Selecione uma Sub-Turma.' )
	lRet := .F.
EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A350CvTran    ³ Autor ³ WILKER VALLADARES³ Data ³ 08/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ VerIfica quais os cursos que o aluno passou                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := A350cvtran(ExpC1)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Numero do RA do Aluno                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 : Array com os cursos que o aluno passou             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico (Sigage)                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A350CvTran( cNumRA, cCurso )
Local aArea  := GetArea()
Local aRet   := {}
Local cQuery := ""

cQuery := "  SELECT DISTINCT JBE_CODCUR FROM " + RetSqlName("JBE")+" JBE, "+ RetSqlName("JAH")+" JAH "
cQuery += "	   WHERE JBE_FILIAL = '"+xFilial("JBE")+"'"
cQuery += "   	  AND JBE_NUMRA = '"+ cNumra + "'"
cQuery += "		  AND JBE_ATIVO = '3' "
cQuery += "		  AND JBE.D_E_L_E_T_ = ' ' "
cQuery += "		  AND JAH_FILIAL = '"+xFilial("JAH")+"'"
cQuery += "		  AND JAH_CODIGO = JBE_CODCUR "
cQuery += "		  AND JAH_CURSO = '"+ cCurso + "'"
cQuery += "		  AND JAH.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYCUR", .F., .F. )

// guarda todos os cursos que o aluno passou e foi transferido
While QRYCUR->( ! Eof() )
	AADD( aRet, QRYCUR->JBE_CODCUR )
	QRYCUR->( dbskip() )
End                  

QRYCUR->( dbclosearea() )
RestArea( aArea )
Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A350HabAntº Autor ³ Gustavo Henrique   º Data ³  10/04/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Retorna a habilitacao do periodo letivo anterior jah        º±±
±±º          ³cursado pelo aluno.                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACA350Mat()                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A350HabAnt( cNumRA, cCurso, cPerAnt )
               
Local cAreaJBE := JBE->( GetArea() )

JBE->( dbSetOrder( 1 ) )
JBE->( dbSeek( xFilial("JBE") + cNumRA + cCurso + cPerAnt ) )

cRetorno := JBE->JBE_HABILI

RestArea( cAreaJBE )

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac350GerJC7ºAutor  ³Alberto Deviciente  º Data ³  07/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera o aluno na JC7 quando possuir registro na JBE e nao    º±±
±±º          ³ tiver ainda registro na JC7                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACA350Mat e ACFina070                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac350GerJC7(cNumRA, cCurso, cPerlet, cHabili, cTurma, cSerAnt, cHabAnt, lSubTurma, cSubAnt, lBloq)
Local aArea			:= GetArea()
Local cEscDia		:= ""
Local lDispensado	:= .F.
Local nElemPre		:= 0
Local nElem			:= 0
Local aPreReq		:= {}
Local aNaoJBZ		:= {}
Local aDiscip	:= {}

Default cSerAnt		:= ""
Default cHabAnt		:= ""
Default lSubTurma	:= JC7->( FieldPos( "JC7_SUBTUR" ) ) > 0 .and. JBL->( FieldPos( "JBL_SUBTUR" ) ) > 0
Default cSubAnt		:= ""
Default lBloq		:= .F.

JBL->( dbSetOrder(1) )
JBL->( dbSeek(xFilial("JBL") + cCurso + cPerlet + cHabili + cTurma) )

While JBL->( !eof() .and. JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA == xFilial("JBL")+cCurso+cPerlet+cHabili+cTurma )

	If !Empty(cSerAnt) //Se existir periodo letivo anterior
		If lSubTurma .And. !Empty( JBL->JBL_SUBTUR ) .And. JBL->JBL_SUBTUR <> cSubAnt
			JBL->( dbSkip() )
			Loop
		EndIf
	EndIf

	JAH->( dbSetOrder(1) )
	JAH->( dbSeek(xFilial("JAH") + JBL->JBL_CODCUR) )

	JAS->( dbSetOrder(2) )  // FILIAL+CODCUR+JBE_PERLET
	JAS->( dbSeek(xFilial("JAS") + cCurso + cPerlet + cHabili + JBL->JBL_CODDIS) )
	cEscDia := JAS->JAS_ESCDIA
	
	If JAS->JAS_TIPO == "1" // Disciplina obrigatoria
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona tabela de Aproveitamento de Estudo para saber a disciplina ja consta ³
		//³ como dispensada.                                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JCO->( dbSetOrder(1) )		// RA + Curso + Perido Letivo + Disciplina
		lDispensado := JCO->( dbSeek(xFilial("JCO")+cNumRA+cCurso+cPerlet+cHabili+JBL->JBL_CODDIS) )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo JC7 (Itens da Alocacao do Aluno).                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JC7->( dbSetOrder(1) )
		If JC7->( !dbSeek(xFilial("JC7") + cNumRA + cCurso + cPerlet + cHabili + cTurma + JBL->JBL_CODDIS + JBL->JBL_CODLOC + JBL->JBL_CODPRE + JBL->JBL_ANDAR + JBL->JBL_CODSAL + JBL->JBL_DIASEM + JBL->JBL_HORA1) )
			
			If cEscdia <> "1"
			
				RecLock("JC7",.T.)
				JC7->JC7_FILIAL := xFilial("JC7")
				JC7->JC7_NUMRA  := cNumRA
				JC7->JC7_CODCUR := cCurso
				JC7->JC7_PERLET := cPerlet
				JC7->JC7_HABILI := cHabili
				JC7->JC7_TURMA  := cTurma
				JC7->JC7_DISCIP := JBL->JBL_CODDIS
				JC7->JC7_SITDIS := if(lDispensada, "003", "010")		// Normal
	  			If !Empty(cSerAnt)
		  			nElemPre := Ascan(aPreReq, { |x| x[1] == JC7->JC7_DISCIP })
					If Empty(nElemPre)
						aNaoJBZ := A350PreReq(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_DISCIP)
						Aadd(aPreReq, { JC7->JC7_DISCIP, Empty(aNaoJBZ) })
						nElemPre := Len(aPreReq)
					EndIf
				EndIf
				JC7->JC7_SITUAC := IIf(lDispensado, "8", If(Empty(cSerAnt),"1",If(aPreReq[nElemPre][2] .and. ! lBloq,"1","A")))   // 8 - Dispensado; 1 - Cursando ; A-A cursar
				JC7->JC7_CODHOR := JBL->JBL_CODHOR
				JC7->JC7_DIASEM := JBL->JBL_DIASEM
				JC7->JC7_HORA1  := JBL->JBL_HORA1
				JC7->JC7_HORA2  := JBL->JBL_HORA2
				JC7->JC7_CODPRF := JBL->JBL_MATPRF
				JC7->JC7_CODPR2 := JBL->JBL_MATPR2
				JC7->JC7_CODPR3 := JBL->JBL_MATPR3
				JC7->JC7_CODPR4 := JBL->JBL_MATPR4
				JC7->JC7_CODPR5 := JBL->JBL_MATPR5
				JC7->JC7_CODPR6 := JBL->JBL_MATPR6
				JC7->JC7_CODPR7 := JBL->JBL_MATPR7
				JC7->JC7_CODPR8 := JBL->JBL_MATPR8
				JC7->JC7_CODLOC := JBL->JBL_CODLOC
				JC7->JC7_CODPRE := JBL->JBL_CODPRE
				JC7->JC7_ANDAR  := JBL->JBL_ANDAR
				JC7->JC7_CODSAL := JBL->JBL_CODSAL
				
				If lDispensado
					JC7->JC7_MEDFIM := JCO->JCO_MEDFIM
					JC7->JC7_MEDCON := JCO->JCO_MEDCON
					JC7->JC7_CODINS := JCO->JCO_CODINS
					JC7->JC7_ANOINS := JCO->JCO_ANOINS
				EndIf
	  
				If JC7->(FieldPos("JC7_SEQ")) > 0
					JC7->JC7_SEQ    := ACSequence(cNumRA, cCurso, cPerlet, cTurma, cHabili, .F.)
			  	EndIf
						
				If lSubTurma .And. !Empty( JBL->JBL_SUBTUR )
					JC7->JC7_SUBTUR := JBL->JBL_SUBTUR
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Altera a disciplina da alocacao de pre-matricula do aluno,   ³
				//³ caso algum pre-requisito nao tenha sido cumprido.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(cSerAnt) .and. !aPreReq[nElemPre][2] .or. (lBloq .and. JC7->JC7_SITDIS == "010")
					JC7->JC7_SITUAC := "A" // A cursar
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Faz a reserva da disciplina na sala de aula.                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nElem := Ascan(aDiscip, { |x| x[1] + x[2] + x[3] + x[4] + x[5] + x[6] + x[7] + x[8] == JC7->JC7_DISCIP + JC7->JC7_CODLOC + JC7->JC7_CODPRE + JC7->JC7_ANDAR + JC7->JC7_CODSAL + JC7->JC7_DIASEM + JC7->JC7_HORA1 + JC7->JC7_HORA2 })
											
				If Empty(nElem)
					AcaVerJCE( JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_TURMA, JC7->JC7_DISCIP, JC7->JC7_CODLOC, JC7->JC7_CODPRE, JC7->JC7_ANDAR, JC7->JC7_CODSAL, JC7->JC7_DIASEM, JC7->JC7_HORA1, JC7->JC7_HORA2, 3 )
					aadd(aDiscip, { JC7->JC7_DISCIP, JC7->JC7_CODLOC, JC7->JC7_CODPRE, JC7->JC7_ANDAR, JC7->JC7_CODSAL, JC7->JC7_DIASEM, JC7->JC7_HORA1, JC7->JC7_HORA2 })
				EndIf
				
				JC7->( msUnLock() )
			
			EndIf
			
		EndIf
		
	EndIf
	JBL->( dbSkip() )

    JB5->( dbSetOrder(1) )
	JB5->( dbSeek( xfilial("JB5") + cCurso + cPerlet + cHabili ) )

	JAR->( dbSetOrder(1) )
	JAR->( dbSeek( xFilial("JAR") + cCurso + cPerlet + cHabili ) )

	If JB5->JB5_MATPAG == "2" .and. !Empty(cSerAnt)
		// Funcao que verIfica se o numero de DPs devem bloquear o aluno
		AcBloqAlu(cNumRa, cCurso, cPerLet, cHabili, cTurma, JAR->JAR_DPMAX, cSerAnt, cHabAnt)
 	EndIf 

End

RestArea( aArea )

Return
