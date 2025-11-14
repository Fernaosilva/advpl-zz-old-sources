#INCLUDE "Protheus.ch"  
#INCLUDE "TOPCONN.CH"
#INCLUDE "Acaa480.ch"
#Include "Fileio.ch"
#Include "acadef.ch"
  
Static aNoVaga  := {}
Static aPrefixo

Static lACMSTUR := .f. //Permite Pre-matricular o aluno sem vinculo de turma
Static lACMSCF  := .f. //Permite Pre-matricular o aluno sem calendario financeiro cadastrado
Static lACMSVAG := .f. //Permite Pre-matricular o aluno sem vaga

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA480  ³ Autor ³ Robson Alves          ³ Data ³ 10/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Geracao Pre-Matricula.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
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
Function Acaa480(cBxNumRA, cBxCurso, cBxPerLet, cBxHabili, cBxTurma )

Local aSays     := {}
Local aButtons  := {}
Local nOpca     := 0
Local cCadastro := STR0001 // "Geracao de Pre-Matricula"
           
Default cBxNumRA  := ""
Default cBxCurso  := ""
Default cBxPerLet := ""
Default cBxHabili := ""
Default cBxTurma  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


AjustaSX1()

Pergunte("ACA480", .F.)
                               
If Empty( cBxNumRA ) .or. Empty( cBxCurso ) .or. Empty( cBxPerLet ) .or. ( Empty( cBxTurma ) .and. Upper(AllTrim(FunName())) == "ACAA480")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ mv_par01 - Regime (Anual, Semestral, Bimestral, Outros)        ³
	//³ mv_par02 - Ano Letivo                                          ³
	//³ mv_par03 - Periodo Letivo                                      ³
	//³ mv_par04 - Curso de                                            ³
	//³ mv_par05 - Curso ate                                           ³
	//³ mv_par06 - Unidade de                                          ³
	//³ mv_par07 - Unidade ate                                         ³
	//³ mv_par08 - Ra de                                               ³
	//³ mv_par09 - RA ate                                              ³
	//³ mv_par10 - Promoção conforme grade cur.?                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desenha a tela do programa.                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AADD(aSays,STR0002 ) // "  O objetivo deste programa ‚ o de gerar uma pre-matricula para"
	AADD(aSays,STR0003 ) // "o proximo periodo letivo de todos os alunos dentro dos parametros selecionados"

	AADD(aButtons, { 5,.T.,{|| Pergunte("ACA480", .T. ) } } )
	AADD(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
	AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

	FormBatch( cCadastro, aSays, aButtons )
	
	if nOpca <> 1
		Return
	endif

Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa as variaveis e as perguntas.                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nOpca := 1
                                            
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo Header do Curso Vigente.                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAH->( dbSetOrder(1) ) // JAH_FILIAL+JAH_CODIGO                                                                                                                                           
	JAH->( dbSeek( xFilial("JAH")+cBxCurso ) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ mv_par01 - Regime (Anual, Semestral, Bimestral, Outros)        ³
	//³ mv_par02 - Ano Letivo                                          ³
	//³ mv_par03 - Periodo Letivo                                      ³
	//³ mv_par04 - Curso de                                            ³
	//³ mv_par05 - Curso ate                                           ³
	//³ mv_par06 - Unidade de                                          ³
	//³ mv_par07 - Unidade ate                                         ³
	//³ mv_par08 - Ra de                                               ³
	//³ mv_par09 - RA ate                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	mv_par01 := Posicione("JAF",1,xFilial("JAF") + JAH->JAH_CURSO + JAH->JAH_VERSAO,"JAF_REGIME")
	mv_par02 := Posicione("JAR",1,xFilial("JAR") + cBxCurso + cBxPerLet + cBxHabili,"JAR_ANOLET")
	mv_par03 := Posicione("JAR",1,xFilial("JAR") + cBxCurso + cBxPerLet + cBxHabili,"JAR_PERIOD")
	mv_par04 := cBxCurso
	mv_par05 := cBxCurso
	mv_par06 := JAH->JAH_UNIDAD
	mv_par07 := JAH->JAH_UNIDAD
	mv_par08 := cBxNumRA
	mv_par09 := cBxNumRA
	mv_par11 := cBxTurma
	mv_par12 := cBxTurma
Endif

If nOpca == 1
	Processa( {|| AC480Grava() }, STR0007)// "Gerando a Grade Curricular... Por favor aguarde."
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ac480Grava³ Autor ³Robson Alves           ³ Data ³ 23/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava a grade curricular do aluno para proxima serie.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC480Grava()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ºVOLPIX      ³17/01/07³114308³ CRIADA VALIDACAO NA PARA CHAMADA DA      º±±
±±º            ³        ³      ³ ROTINA AC480GTit VERIFICANDO SE EXISTE   º±±
±±º            ³        ³      ³ O BOLETO DE MATRICULA GERADO PARA O ALUNOº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac480Grava( lBatch, aMsgs, aAlunos )
Local cNewSerie		:= ""
Local cQryJBE		:= ""
Local cArqTRB1		:= ""
Local cTurma		:= ""
Local cMensagem		:= ""
Local lResJBM		:= .F.
Local lAc480GerTit	:= ExistBlock("AC480GERTIT")
Local lDispensado	:= .F.
Local lGerouTit		:= .T.
Local aCampos		:= {}
Local aDisciplinas	:= {}
Local aReservadas	:= {}
Local nA			:= 0
Local cPrTurma		:= GetMV("MV_ACPRTUR")
Local lOk			:= .T.
Local lAC480Fin		:= ExistBlock("AC480Fin")
Local lCobMat		:= .T.
Local nRecJBE		:= 0
Local lLog			:= .F.
Local aTurmas		:= {}
Local lAchou		:= .F.
Local lGrdLivre		:= .F.
Local aTurmasIn		:= {}
Local aTurmasOut	:= {} 
Local aRetHab		:= {}		//Array para retorno das informacoes sobre habilitacao
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para montar o Arquivo de Log.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cPath			:= __RelDir
Local cNomeArq		:= "Ac480Log"
Local cExtArq		:= ".##R"
Local cArquivo		:= cPath + cNomeArq + cExtArq
Local nCurPadrao	:= 0
Local lAc480bre  	:= ExistBlock("AC480BRE")
Local aPgBolRem  	:= {} 			//-- Verifica se aluno pagou o boleto de Rematricula / Mensagens de Log
Local cAnoLet    	:= ""
Local cPeriod    	:= ""
Local aBolRet    	:= {}
Local nRecTRB    	:= 0
Local lAtiva        := .F. // verifica se ativa o aluno, caso o JAH_VALOR = 2 e JAR_COBMAT = "2"
Local lLogGTit      := .F.
Local cPerAtual		:= ""
Local cAuxRA        := "" //  armazena os ra's que serao processados pela rotina - chamada via ac351wiz
Local cAuxCURSO		:= "" //  armazena os cursos que serao processados pela rotina - chamada via ac351wiz 
Local nIndAux       := 0
Local aDisBloq		:= {}
Local lSoDP			:= .F.
Local lDp			:= .F.
Local cSeq
Local cNrDoc		:= '' 
Local aCodCli		:= {}
Local lGeraJBE      := .T.    
Local nMaxDP        := 0
Local nQtdBol		:= 0
Local cQuery        := ""
Local lPulaAlu      := .F. // indica que o aluno sera desconsiderado do processamento quando for .T.
Local lMV_ACMATBX	:= GetNewPar('MV_ACMATBX',.F.)        //Efetiva o aluno somente quando todas os titulos de matricula forem baixados
Local lAberto		:= .F.								  //Falg: Existem titulos de matricula em aberto para o aluno
Local lAllBolBx		:= .T.								  //Flag: Parametro MV_ACMATBX e lABERTO 	
Local lSeek
Local aAreaJC7 		:= JC7->( GetArea() ) 
Local cTipGrd		:= ""
Local cSubtur		:= "" 
Local lPrxTur	:= JBO->( FieldPos("JBO_PRXTUR") ) > 0
Local lNaoCic	:= JAH->( FieldPos("JAH_MANCIC") ) > 0


Default lBatch      := .F. // indica se o processamento foi disparado por outra rotina
Default aMsgs       := {}      
Default aAlunos     := {}

//Apaga o arquivo de log, se existir, para ser recriado.
FErase(cArquivo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a estrutura do arquivo de trabalho 1(Cabecalho Aluno x Grade).      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aCampos, {"TRB1_NUMRA" , "C", TamSX3("JBE_NUMRA")[1] , TamSX3("JBE_NUMRA")[2]})
aAdd(aCampos, {"TRB1_CODCR" , "C", TamSX3("JBE_CODCUR")[1], TamSX3("JBE_CODCUR")[2]})
aAdd(aCampos, {"TRB1_PERLT" , "C", TamSX3("JBE_PERLET")[1], TamSX3("JBE_PERLET")[2]})
aAdd(aCampos, {"TRB1_HABIL" , "C", TamSX3("JBE_HABILI")[1], TamSX3("JBE_HABILI")[2]})
aAdd(aCampos, {"TRB1_TURMA" , "C", TamSX3("JBE_TURMA")[1] , TamSX3("JBE_TURMA")[2]})

If !Empty(JBE->( FieldPos("JBE_SUBTUR") ))
	aAdd(aCampos, {"TRB1_SUBTU" , "C", TamSX3("JBE_SUBTUR")[1], TamSX3("JBE_SUBTUR")[2]})
EndIf

aAdd(aCampos, {"TRB1_TIPO"  , "C", TamSX3("JBE_TIPO")[1]  , TamSX3("JBE_TIPO")[2]})
aAdd(aCampos, {"TRB1_ATIVO" , "C", TamSX3("JBE_ATIVO")[1] , TamSX3("JBE_ATIVO")[2]})
aAdd(aCampos, {"TRB1_SITUA" , "C", TamSX3("JBE_SITUAC")[1], TamSX3("JBE_SITUAC")[2]})
aAdd(aCampos, {"TRB1_PERAN" , "C", TamSX3("JBE_PERLET")[1], TamSX3("JBE_PERLET")[2]})
Aadd(aCampos, {"TRB1_HABAN" , "C", TamSX3("JBE_HABILI")[1], TamSX3("JBE_HABILI")[2]})
aAdd(aCampos, {"TRB1_TPCUR" , "C", TamSX3("JAH_TIPO")[1]  , TamSX3("JAH_TIPO")[2]})
aAdd(aCampos, {"TRB1_ANOLE" , "C", TamSX3("JAR_ANOLET")[1], TamSX3("JAR_ANOLET")[2]})
aAdd(aCampos, {"TRB1_PERIO" , "C", TamSX3("JAR_PERIOD")[1], TamSX3("JAR_PERIOD")[2]})

If !Empty(JBE->( FieldPos("JBE_ORIALU") ))
	Aadd(aCampos, {"TRB1_ORIAL" , "C", TamSX3("JBE_ORIALU")[1], TamSX3("JBE_ORIALU")[2]})
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo de trabalho 1(Cabecalho Aluno x Grade).                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTRB1 := CriaTrab(aCampos, .T.)
if select("TRB1") > 0
	TRB1->( dbCloseArea() )
	dbSelectArea("JA2")
endif
dbUseArea(.T.,,cArqTRB1,"TRB1",.T.,.F.)

cQryJBE := "select JBE.*, JAH.JAH_TIPO "
cQryJBE += "  from " + RetSqlName("JBE") + " JBE, "
cQryJBE +=             RetSqlName("JAH") + " JAH, "
cQryJBE +=             RetSqlName("JAF") + " JAF "
cQryJBE += " where JBE_FILIAL = '" + xFilial("JBE") + "' "
cQryJBE += "   and JAH_FILIAL = '" + xFilial("JAH") + "' "
cQryJBE += "   and JAF_FILIAL = '" + xFilial("JAF") + "' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Range para cursos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if len(aAlunos) == 0
	cQryJBE += "   and JBE_CODCUR between '" + mv_par04 + "' and '" + mv_par05 + "' "
else              
    nIndAux := 0
    for nIndAux := 1 to len(aAlunos)
	    cAuxCURSO += "'" + aAlunos[nIndAux,2] + "',"
    next nIndAux                   
    cAuxCURSO := Substr(cAuxCURSO,1,len(cAuxCURSO)-1)
	cQryJBE += "   and JBE_CODCUR IN( " + cAuxCURSO + " ) "
endif
cQryJBE += "   and JAH_UNIDAD between '" + mv_par06 + "' and '" + mv_par07 + "' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Range para turma ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Upper(AllTrim(FunName())) <> "AC351WIZ"  .or. (Upper(AllTrim(FunName())) == "AC351WIZ" .and. !Empty(mv_par11)) 
	cQryJBE += "   and JBE_TURMA  between '" + mv_par11 + "' and '" + mv_par12 + "' "        
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Range para alunos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if len(aAlunos) == 0
	cQryJBE += "   and JBE_NUMRA  between '" + mv_par08 + "' and '" + mv_par09 + "' "
else
    nIndAux := 0
    for nIndAux := 1 to len(aAlunos)
	    cAuxRA += "'" + aAlunos[nIndAux,1] + "',"
    next nIndRA                   
    cAuxRA := Substr(cAuxRA,1,len(cAuxRA)-1)
	cQryJBE += "   and JBE_NUMRA IN( " + cAuxRA + " ) "
endif                                        
cQryJBE += "   and JBE_ANOLET = '" + mv_par02 + "' "
cQryJBE += "   and JBE_PERIOD = '" + mv_par03 + "' "
cQryJBE += "   and JBE_ATIVO  IN (  '1', '2') "
cQryJBE += "   and JBE_TIPO in ('1','3','4','6') "
cQryJBE += "   and JBE_SITUAC = '2' "
cQryJBE += "   and JBE_CODCUR = JAH_CODIGO "
cQryJBE += "   and JAH_CURSO  = JAF_COD "
cQryJBE += "   and JAH_VERSAO = JAF_VERSAO "
if !Empty(mv_par01)
	cQryJBE += "   and JAF_REGIME = '" + mv_par01 + "' "
endif
cQryJBE += "   and JBE.D_E_L_E_T_ <> '*' "
cQryJBE += "   and JAH.D_E_L_E_T_ <> '*' "
cQryJBE += "   and JAF.D_E_L_E_T_ <> '*' "
cQryJBE += "   and JBE_NUMRA NOT IN ( "
cQryJBE += "   SELECT JBE_NUMRA FROM " + RetSQLName("JBE") + " WHERE "
cQryJBE += "   JBE_FILIAL = '" + xFilial("JBE") + "' "
cQryJBE += "   AND D_E_L_E_T_ =  ' ' "
cQryJBE += "   AND JBE_CODCUR = JBE.JBE_CODCUR  "
cQryJBE += "   AND JBE_TURMA  = JBE.JBE_TURMA  "
cQryJBE += "   AND JBE_NUMRA = JBE.JBE_NUMRA "
cQryJBE += "   AND JBE_PERLET > JBE.JBE_PERLET "
cQryJBE += "   AND JBE_ATIVO IN ('4', '5','6','7') )"
if !lNaoCic
	cQryJBE += "   AND JBE_PERLET < ( "
	cQryJBE += "   SELECT MAX(JAR_PERLET) FROM " + RetSQLName("JAR") + " WHERE "
	cQryJBE += "   JBE_FILIAL = '" + xFilial("JBE") + "' "
	cQryJBE += "   AND D_E_L_E_T_ =  ' ' "
	cQryJBE += "   AND JAR_CODCUR = JBE_CODCUR )"
endif
cQryJBE += " order by JBE_CODCUR, JBE_PERLET "

cQryJBE := ChangeQuery(cQryJBE)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryJBE),"TMP1",.T.,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo de trabalho com o proximo periodo letivo no qual o aluno deve³
//³ ser pre-matriculado.                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nA := 0
TMP1->( dbEval( {|| nA++ } ) )
TMP1->( dbGoTop() )

if ! lBatch
	ProcRegua( nA )
endif

if TMP1->( eof() ) .AND. ! lBatch
	AcaLog(cArquivo, STR0071) //Não foram encontradas informações relativas a Grade de Aulas de destino para processamento na Base de Dados !
endif

While TMP1->( !eof() )

	if ! lBatch
		IncProc(STR0072 + TMP1->JBE_NUMRA)  // Criando arquivo temporário para aluno 
	endif

	//Armazena o periodo atual para a verificacao do campo proxima turma do periodo anterior
	cPerAtual := TMP1->JBE_PERLET
	
	if lNaoCic .and. Posicione("JAH", 1, xFilial("JAH")+TMP1->JBE_CODCUR, "JAH_MANCIC") == "1"
		cNewSerie := A351GetPer(TMP1->JBE_CODCUR,mv_par02, mv_par03) // retorna o proximo periodo de acordo com a data1 e data2 da jar	
	else
		cNewSerie := Soma1(TMP1->JBE_PERLET) // Obtem a proxima serie do aluno.
	endif
    
	JAR->( dbSetOrder(1) ) // JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI                                                                                                                     
	
	if JAR->( dbSeek( xFilial("JAR")+TMP1->JBE_CODCUR+cNewSerie ) )
		lSoDP		:= .F.
		lFormado	:= .F.
		cNewPeriod	:= JAR->JAR_PERIOD
		cNewAno		:= JAR->JAR_ANOLET
	else
		aDisBloq := {}
		AcBloq( TMP1->JBE_NUMRA, TMP1->JBE_CODCUR, TMP1->JBE_PERLET, TMP1->JBE_HABILI, 0, @aDisBloq )
		lFormado	:= Empty(aDisBloq)
		lSoDP		:= !lFormado

		cNewSerie	:= TMP1->JBE_PERLET
		cNewPeriod	:= if( mv_par03 == "02", "01", "02" )
		cNewAno		:= if( cNewPeriod == "01", Soma1( mv_par02 ), mv_par02 )
	endif

	if lFormado
		TMP1->( dbSkip() )
		loop
	endif
	
	//Verifica se a habilitacao do curso foi preenchida
	aRetHab := AcVerHab(TMP1->JBE_NUMRA, TMP1->JBE_CODCUR, TMP1->JBE_PERLET, TMP1->JBE_HABILI, cNewSerie)	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo JAR (Curso Vigente x Periodo Letivo).                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//Se houver habilitacao preenchida, utilizara a mesma para pesquisas	
	if JAR->( dbSeek( xFilial("JAR")+TMP1->JBE_CODCUR+cNewSerie+if( Empty(Alltrim( aRetHab[2] ) ), TMP1->JBE_HABILI, aRetHab[2] ) ) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o arquivo de trabalho.                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ<¿
		//³Verifica se no proximo periodo existe sub-turma.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ<Ù
		If	!Empty(JBE->( FieldPos("JBE_SUBTUR") ))                     
			DbSelectarea("JBE")			
			DbSetorder(1)
			cHabili	:= Iif( Empty(Alltrim( aRetHab[2] ) ) , TMP1->JBE_HABILI, aRetHab[2] )	
			cSubtur	:= TMP1->JBE_SUBTUR    	 			
			If ! JBL->(DbSeek(xfilial()+TMP1->JBE_CODCUR+cNewSerie+cHabili+TMP1->JBE_TURMA+TMP1->JBE_SUBTUR)) 
				cSubtur	:= ""
			Endif
		Endif
		RecLock("TRB1", .T.)
		TRB1->TRB1_NUMRA	:= TMP1->JBE_NUMRA
		TRB1->TRB1_CODCR	:= TMP1->JBE_CODCUR
		TRB1->TRB1_HABIL	:= Iif( Empty(Alltrim( aRetHab[2] ) ) , TMP1->JBE_HABILI, aRetHab[2] )
		TRB1->TRB1_PERLT	:= cNewSerie
		TRB1->TRB1_TURMA	:= TMP1->JBE_TURMA 
		If !Empty(JBE->( FieldPos("JBE_SUBTUR") ))                     
			TRB1->TRB1_SUBTU	:= cSubtur
		Endif 
		TRB1->TRB1_TIPO		:= if( lSoDP, "2", "1" )
		TRB1->TRB1_ATIVO	:= if( AC480Pre( TRB1->TRB1_CODCR, cNewSerie, Iif( Empty(Alltrim( aRetHab[2] ) ) , TMP1->JBE_HABILI, aRetHab[2] ) ), "2", "1" ) // Nao
		TRB1->TRB1_SITUA	:= if( TRB1->TRB1_ATIVO == "2", "1", "2" ) // Pre-Matricula
		TRB1->TRB1_PERAN	:= TMP1->JBE_PERLET
		TRB1->TRB1_HABAN	:= TMP1->JBE_HABILI  
		TRB1->TRB1_TPCUR	:= TMP1->JAH_TIPO
		TRB1->TRB1_ANOLE	:= cNewAno
		TRB1->TRB1_PERIO	:= cNewPeriod
		If !Empty(JBE->( FieldPos("JBE_ORIALU") ))
			TRB1->TRB1_ORIAL  := TMP1->JBE_ORIALU
		Endif
		TRB1->( msUnLock() )
	elseif TMP1->JAH_TIPO == '005'
		JBE->( dbSetOrder(3) ) // JBE_FILIAL+JBE_ATIVO+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA                                                                                       
		if JBE->( !dbSeek( xFilial("JBE")+"2"+TMP1->JBE_NUMRA+TMP1->JBE_CODCUR+'01' ) )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se o curso eh Grade Aberta, faz o ciclo para o primeiro periodo letivo    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("TRB1", .T.)
			TRB1->TRB1_NUMRA	:= TMP1->JBE_NUMRA
			TRB1->TRB1_CODCR	:= TMP1->JBE_CODCUR
			TRB1->TRB1_PERLT	:= '01'
			TRB1->TRB1_TURMA	:= TMP1->JBE_TURMA
			TRB1->TRB1_TIPO		:= if( lSoDP, "2", "1" )
			TRB1->TRB1_ATIVO	:= if( AC480Pre( TRB1->TRB1_CODCR, '01' ), "2", "1" ) // Nao
			TRB1->TRB1_SITUA	:= if( TRB1->TRB1_ATIVO == "2", "1", "2" ) // Pre-Matricula
			TRB1->TRB1_PERAN	:= TMP1->JBE_PERLET
			TRB1->TRB1_TPCUR	:= TMP1->JAH_TIPO
			TRB1->TRB1_ANOLE	:= cNewAno
			TRB1->TRB1_PERIO	:= cNewPeriod
			If !Empty(JBE->( FieldPos("JBE_ORIALU") ))
				TRB1->TRB1_ORIAL  := TMP1->JBE_ORIALU
			Endif
			TRB1->( msUnLock() )
		endif
	endif

	TMP1->( dbSkip() )
End

TMP1->( dbCloseArea() )
dbSelectArea("JA2")

TRB1->( dbGoTop() )

While TRB1->( !eof() )

	lPulaAlu := .F.
	
	Begin Transaction
	
	aBolRet := {}
	aDisciplinas	:= {}
	if ! lBatch
		IncProc( STR0073 + alltrim(TRB1->TRB1_NUMRA)  )  //Analisando disciplinas do aluno
	endif
	
	JBE->( dbSetOrder(1) ) // JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA                                                                                                 
	If TRB1->( !GetJBE( TRB1_NUMRA, TRB1_CODCR, TRB1_PERLT, TRB1_HABIL, cNewAno, cNewPeriod ) ) .and. ( lSoDP .or. ( AC480AcaoJ(TRB1->TRB1_NUMRA, cArquivo) .and. Aca350Fin(TRB1->TRB1_NUMRA, cArquivo, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA, TRB1->TRB1_TIPO, @lLog) ) )
		
		// Controlador para recalculo de vagas
		if aScan( aTurmas, {|x| x[1]+x[2]+x[3]+x[4] == JBE->( JBE_CODCUR+JBE_PERLET+JBE_TURMA+JBE_HABILI ) } ) == 0
			ACM010Rec( JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_TURMA, TRB1->TRB1_HABAN )
			aAdd( aTurmas, { JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_TURMA, TRB1->TRB1_HABAN } )
		endif
		

		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa o campo JBE_MENSAG do Periodo Letivo atual.                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		A480GrvMens(TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA, " ")
		
		aReservadas := {}
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// Ponto de entrada para realizar alguma verificação antes de continuar ou não o  ³
		// processamento                                                                  ³
		// Fabiana Leal Pereira 12/06/2006                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lAc480bre
			cAnoLet := Posicione( "JAR", 1, xFilial("JAR")+TRB1->( TRB1_CODCR+TRB1_PERLT+TRB1_HABIL ), "JAR_ANOLET" )
			cPeriod := JAR->JAR_PERIOD
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Estrutura do array de Retorno (aPgBolRem):                                                           ³
			//³                                                                                                      ³
			//³ aArray[n][1] : (Sim/Não) Se .T. Contina o processamento, se não Aborta                               ³
			//³ aArray[n][2] : Mensagem de Log caso não continue o processamento (Acalog)                            ³
			//³ aArray[n][3] : Mensagem de Log caso não continue o processamento (A480GrvMens                        ³
			//³ aArray[n][4] : Altera primeira posição do JBE_BOLETO para X (pagou a rematricula)                    ³
			//³ aArray[n][5] : Altera JBE_SITUAC (1-Pre/2-Mat) (.T./.F. - Se True, situação = 2, else Verificar)     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aPgBolRem := U_AC480BRE(TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, cAnoLet, cPeriod )
		Else
			//-- Inicializar array caso não tenha ponto de entrada
			aAdd( aPgBolRem, .T.)   //-- Contina o processamento
			aAdd( aPgBolRem, "")    //-- Mensagem de Log (Usado na funcao AcaLog)
			aAdd( aPgBolRem, "")    //-- Mensagem de Log (Usado na funcao A480GrvMens)
			aAdd( aPgBolRem, .F.)   //-- Altera JBE_BOLETO (.T./.F. - Coloca X na primeira posicao (Rematricula Paga))
			aAdd( aPgBolRem, .F.)   //-- Verifica situação (.T./.F. - Se True, situação = 2, else Verificar) (JBE_SITUAC - 1-Pre/2-Mat)
		EndIf
		
		//Ponto de Entrada para nao gerar a JBE para o proximo periodo
		If ExistBlock("AC480GADP")
				lGeraJBE := ExecBlock( "AC480GADP", .F., .F., {TRB1->TRB1_NUMRA,xFilial("JBE"),TRB1->TRB1_CODCR,TRB1->TRB1_PERAN,TRB1->TRB1_HABAN  } )
		EndIf
		  
		If lGeraJBE
		
			If aPgBolRem[1]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se existe alguma disciplina com JC7_SITUAC 1 ou 6 (cursando ou exame), ³
				//³e verifica se o curso padrao esta' configurado como "Promove Cursando" (1=Sim)  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
				
				nCurPadrao := Posicione( "JAH", 1, xFilial("JAH")+TRB1->TRB1_CODCR, "JAH_CURSO" )
				nVerPadrao := Posicione( "JAF", 6, xFilial("JAF")+"1"+nCurPadrao, "JAF_VERSAO" )
				if Posicione( "JAF", 1, xFilial("JAF")+nCurPadrao+nVerPadrao, "JAF_PROCUR" ) == "1" .or. AC480DisCur( TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA ) == 0
					if Empty( ACRepDPRep( TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA ) )
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se será possivel gerar o titulo de matricula. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						if Posicione("JAH", 1, xFilial("JAH")+TRB1->TRB1_CODCR, "JAH_VALOR") == "2" .or. if( lAC480Fin, ExecBlock("AC480Fin",.F.,.F.,{ TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA, cArquivo }), If(aPgBolRem[1] .AND. lAc480bre, .T., AC480GTit(TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, TRB1->TRB1_NUMRA, cArquivo, .F.,@lLog,,@aMsgs,@lLogGTit))) .or. lACMSCF
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Verifica se existe vaga em ralacao ao Periodo Letivo. ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If lACMSVAG .or. lSoDP .or. AcaVerJAR(TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, 4)  // e nao permite matricular sem vaga
								
								cTurma      := ""
								lResJBM		:= .F.
								cCursoPdr1  := posicione("JAH",1,xfilial("JAH")+TRB1->TRB1_CODCR,"JAH_CURSO")
								
								JBM->( dbSetOrder(2) ) // JBM_FILIAL+JBM_CODIDE+JBM_TIPO+JBM_CURSO+JBM_PERLET+JBM_HABILI+JBM_TURMA                                                                                        
								JBO->( dbSetOrder(1) ) // JBO_FILIAL+JBO_CODCUR+JBO_PERLET+JBO_HABILI+JBO_TURMA                                                                                                           
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Verifica se existe ja existe reserva para o aluno em alguma turma do periodo. ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								if lSoDP
									cTurma := TRB1->TRB1_TURMA
								elseif JBM->( dbSeek( xFilial("JBM")+PadR( TRB1->TRB1_NUMRA, TamSX3("JBM_CODIDE")[1] )+"2"+TRB1->TRB1_CODCR+TRB1->TRB1_PERLT+TRB1->TRB1_HABILI ) )
									lResJBM := .T.
									
									if !Empty(JBM->JBM_TURMA)
										cTurma  := JBM->JBM_TURMA
									
									Else
										if lNaoCic .and. Posicione("JAH", 1, xFilial("JAH")+TRB1->TRB1_CODCR, "JAH_MANCIC") == "1" 
											If JBO->( dbSeek( xFilial("JBO")+TRB1->( TRB1_CODCR+cPerAtual+TRB1_HABIL+TRB1_TURMA) ) )
												cTurma := TRB1->TRB1_TURMA
											
												Reclock("JBM",.F.)
												JBM->JBM_TURMA := cTurma
												JBM->( MsUnlock() )
											EndIf	    
											
										EndIf
									endif                                                                                           
									if lNaoCic .and. Posicione("JAH", 1, xFilial("JAH")+TRB1->TRB1_CODCR, "JAH_MANCIC") == "1" 
										//para recalculo das vagas e reservas
										If aScan( aTurmas, {|x| x[1]+x[2]+x[3]+x[4] == TRB1->( TRB1_CODCR+TRB1->TRB1_PERLT+TRB1_TURMA + TRB1_HABIL) } ) == 0
											aAdd( aTurmas, { TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_TURMA, TRB1->TRB1_HABIL } )  
										EndIf	
									EndIf	
									
									
								elseif JBO->( dbSeek( xFilial("JBO")+TRB1->( TRB1_CODCR+cPerAtual+TRB1_HABIL+TRB1_TURMA) ) )
									
									// verifica se o campo proxima turma esta preenchido
									if lPrxTur
										if !Empty(JBO->JBO_PRXTUR)
											cTurma := JBO->JBO_PRXTUR
										else
											//(cPrTurma == "1") Aloca o aluno na mesma turma
											if cPrTurma == "1" .and. AcaVerJBO(TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, TRB1->TRB1_TURMA, 4)
												cTurma := TRB1->TRB1_TURMA
											else //(cPrTurma == "2") Aloca os alunos nas novas turmas disponiveis conforme o numero de alunos promovidos
												//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
												//³ Procura por alguma turma com disponoibilidade de vagas. ³
												//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
												JBO->( dbSeek( xFilial("JBO")+TRB1->( TRB1_CODCR+TRB1_PERLT+TRB1_HABIL ) ) )
												while JBO->( !eof() ) .and. JBO->JBO_FILIAL+JBO->JBO_CODCUR+JBO->JBO_PERLET+JBO->JBO_HABILI == xFilial("JBO")+TRB1->( TRB1_CODCR+TRB1_PERLT+TRB1_HABIL )
													if AcaVerJBO(TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, JBO->JBO_TURMA, 4)
														cTurma    := JBO->JBO_TURMA
														exit
													endif
													JBO->( dbSkip() )
												end
											endif
										endif
									else
										//(cPrTurma == "1") Aloca o aluno na mesma turma
										if cPrTurma == "1" .and. AcaVerJBO(TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, TRB1->TRB1_TURMA, 4)
											cTurma := TRB1->TRB1_TURMA
										else
											//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³ Procura por alguma turma com disponoibilidade de vagas. ³
											//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
											JBO->( dbSeek( xFilial("JBO")+TRB1->( TRB1_CODCR+TRB1_PERLT+TRB1_HABIL ) ) )
											while JBO->( !eof() ) .and. JBO->JBO_FILIAL+JBO->JBO_CODCUR+JBO->JBO_PERLET+JBO->JBO_HABILI == xFilial("JBO")+TRB1->( TRB1_CODCR+TRB1_PERLT+TRB1_HABIL )
												if AcaVerJBO(TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, JBO->JBO_TURMA, 4)
													cTurma    := JBO->JBO_TURMA
													exit
												endif
												JBO->( dbSkip() )
											end
										endif
									endif
									
								elseif lACMSTUR //Se o parametro MV_ACMSTUR estiver ativo pre-matricula os alunos sem vinculo a turma
									// verifica se o campo proxima turma esta preenchido
									if JBO->( dbSeek( xFilial("JBO")+TRB1->( TRB1_CODCR+cPerAtual+TRB1_HABIL+TRB1_TURMA) ) )
										cTurma := if ( lPrxTur .and. !Empty(JBO->JBO_PRXTUR), JBO->JBO_PRXTUR, JBO->JBO_TURMA)
										if !AcaVerJBO(TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, cTurma, 4) .or. !lACMSVAG
											cTurma := ""
										endif
									else
										cTurma := ""
									endif
								elseif cPrTurma == "1" .and. AcaVerJBO(TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, TRB1->TRB1_TURMA, 4)
									cTurma := TRB1->TRB1_TURMA
								else
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Procura por alguma turma com disponoibilidade de vagas. ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									JBO->( dbSeek( xFilial("JBO")+TRB1->( TRB1_CODCR+TRB1_PERLT+TRB1_HABIL ) ) )
									while JBO->( !eof() ) .and. JBO->JBO_FILIAL+JBO->JBO_CODCUR+JBO->JBO_PERLET+JBO->JBO_HABILI == xFilial("JBO")+TRB1->( TRB1_CODCR+TRB1_PERLT+TRB1_HABIL )
										if AcaVerJBO(TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, JBO->JBO_TURMA, 4)
											cTurma    := JBO->JBO_TURMA
											exit
										endif
										JBO->( dbSkip() )
									end
								endif
								
								if !Empty( cTurma ) .or. lACMSTUR
									
									if !lSoDP .and. !lACMSTUR //Soh verifica se tem grade de aulas cadastrada se o parametro MV_ACMSTUR estiver desativado
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Verifica se existe grade de aulas cadastrada para a turma. ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										JBL->( dbSetOrder(1) ) // JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS+JBL_MATPRF                                                                                     
										JBK->( dbSetOrder(1) ) // JBK_FILIAL+JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA                                                                                                           
										lGrdLivre := (TRB1->TRB1_TPCUR == "005")
										If lGrdLivre
											lAchou := JBK->( dbSeek(xFilial("JBK")+TRB1->TRB1_CODCR+TRB1->TRB1_PERLT+TRB1->TRB1_HABIL+cTurma) )
										Else
											lAchou := JBL->( dbSeek(xFilial("JBL")+TRB1->TRB1_CODCR+TRB1->TRB1_PERLT+TRB1->TRB1_HABIL+cTurma) )
										EndIf
									endif
									
									If lSoDP .or. lAchou .or. lACMSTUR
										
										If !lSoDP .and. !lGrdLivre .and. !lACMSTUR .and. !lACMSVAG
											aDisciplinas := A480VerDis(TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, cTurma, TRB1->TRB1_NUMRA, @aReservadas, @lOk, @cMensagem, mv_par10)
	
										    If !Empty(aDisciplina)
												If aDisciplinas[1] == 'F'
											   		lOk:= .F.
	                                        	Endif
											Endif
	
	
										Else
											lOk := .T.
										EndIf
										
										if lOk
											//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³Reserva a vaga no JBM caso ainda nao exista. ³
											//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
											if !lSoDP .and. !lResJBM .and. !lACMSVAG
												
												RecLock("JBM", .T.)
												JBM->JBM_FILIAL := xFilial("JBM")
												JBM->JBM_NUM    := GetSXENum("JBM", "JBM_NUM")
												JBM->JBM_TIPO   := "2"
												JBM->JBM_CODIDE := TRB1->TRB1_NUMRA
												JBM->JBM_DATA   := dDataBase
												JBM->JBM_CURSO  := TRB1->TRB1_CODCR
												JBM->JBM_PERLET := TRB1->TRB1_PERLT
												JBM->JBM_HABILI := TRB1->TRB1_HABIL
												JBM->JBM_TURMA  := cTurma
												JBM->( msUnLock() )
												JBM->( ConfirmSX8() )
												
												AcaVerJAR(TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, 1 )
												AcaVerJBO(TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, cTurma, 1)
											endif
											
											if aScan( aTurmasOut, TRB1->( TRB1_CODCR+TRB1_PERAN+TRB1_HABIL+TRB1_TURMA ) ) == 0
												aAdd( aTurmasOut, TRB1->( TRB1_CODCR+TRB1_PERAN+TRB1_HABIL+TRB1_TURMA ) )
											endif
											
											if !lACMSTUR
												if aScan( aTurmasIn, TRB1->( TRB1_CODCR+TRB1_PERLT+TRB1_HABIL+cTurma ) ) == 0
													aAdd( aTurmasIn, TRB1->( TRB1_CODCR+TRB1_PERLT+TRB1_HABIL+cTurma ) )
												endif
											endif
											
											// Grava o JBE
											// antes de gravar verifica se existe a mesma ocorrencia gravada
											JBE->( dbsetorder(1) ) // JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA                                                                                                 
											If TRB1->( !GetJBE( TRB1_NUMRA, TRB1_CODCR, TRB1_PERLT, TRB1_HABIL, cNewAno, cNewPeriod ) )
												//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
												//³Caso exista boleto pago de rematricula setar o JBE_BOLETO para que a rotina³
												//³nao gera um novo titulo                                                    ³
												//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
												aBolRet := AC480BolPg( TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, TRB1->TRB1_ANOLE, TRB1->TRB1_PERIO )
												
												if lNaoCic .and. Posicione("JAH", 1, xFilial("JAH")+TRB1->TRB1_CODCR, "JAH_MANCIC" ) == "1"
													lAtiva := .T.                                                                          
													If Len(aBolRet) == 0
														lLog := .T.
														AcaLog(cArquivo, STR0065 + STR0004 + TRB1->TRB1_NUMRA + " " + STR0005 + TRB1->TRB1_CODCR + " " + STR0010 + TRB1->TRB1_PERLT + " " + STR0058 + TRB1->TRB1_HABIL + ":" + STR0023 + TRB1->TRB1_CODCR +  STR0024 + TRB1->TRB1_PERLT) // "Nao existem dados financeiros cadastrados para o curso vigente " XX ", Periodo Letivo " XX
														A480GrvMens(TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA, STR0044)
														lPulaAlu := .T.  //Para indicar que este aluno sera desconsiderado no processamento
    												Endif
   												 	if !lPulaAlu
	   												 	JAR->( dbSetOrder(1) )
		   												if JAR->( !dbSeek(xFilial("JAR")+TRB1->TRB1_CODCR+cPerAtual+TRB1->TRB1_HABIL ) )
															JAR->( dbSeek(xFilial("JAR")+TRB1->TRB1_CODCR+cPerAtual) )
	        											EndIf                                       
	        										
	        										   	nMaxDP := JAR->JAR_DPMAX
												    	aDisBloq := {}  
												    	
													    lDp := AcBloq( TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, cPerAtual, TRB1->TRB1_HABIL, JAR->JAR_DPMAX, @aDisBloq ) 
													endif
												else
													lAtiva := JAH->JAH_VALOR == "2" .OR. Posicione("JAR", 1, xFilial("JAR")+TRB1->TRB1_CODCR+TRB1->TRB1_PERLT+TRB1->TRB1_HABIL , "JAR_COBMAT") == '2'
													if ! lAtiva .and. len(aBolRet) > 0 // se nao eh pra ativar, verificar se ja tem boleto pago para o proximo periodo.
												         if aBolRet[1][5] == 0 // boleto do proximo periodo ja esta pago
												            lAtiva := .T. // ativar o proximo periodo do aluno
												            
												            // Posiciona a JAR no periodo letivo anterior
												            JAR->( dbSetOrder(1) )
		   													if JAR->( !dbSeek(xFilial("JAR")+TRB1->TRB1_CODCR+StrZero(Val(TRB1->TRB1_PERLT)-1,2)+TRB1->TRB1_HABIL ) )
															   JAR->( dbSeek(xFilial("JAR")+TRB1->TRB1_CODCR+StrZero(Val(TRB1->TRB1_PERLT)-1,2) ) )
	        												EndIf                                       
	        
												           	nMaxDP := JAR->JAR_DPMAX
												         
												           	aDisBloq := {}
															lDp := AcBloq( TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, JAR->JAR_DPMAX, @aDisBloq ) 
												         endif
													endif
												endif
												
												if !lPulaAlu
													if ! lBatch
														IncProc( STR0074 + alltrim(TRB1->TRB1_NUMRA) + STR0075 )   //Aluno XXXX efetivando sua pré-matricula
													endif
													
													cSeq := ACSequence(TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, cTurma, TRB1->TRB1_HABIL)      
												   
													JBE->( dbSetOrder(1) )
													if JBE->( dbSeek(xFilial("JBE")+TRB1->TRB1_NUMRA+TRB1->TRB1_CODCR+TRB1->TRB1_PERLT+cTurma+TRB1->TRB1_HABIL) )
														RecLock("JBE",.F.)
													else
														RecLock("JBE",.T.)
													endif  
													
												                                             		                                        
		                                            //Verifica se o aluno possui todos os tiulos de matricula ja baixados e Inicializa as variaveis de controle
		                                            lAberto		:= .F.
													lAllBolBx	:= .T.
		                                            cQuery := "SELECT COUNT(*) TOTAL FROM "  + retsqlname('SE1')
		                                            cQuery += " WHERE E1_FILIAL = '" + xFilial('SE1') + "'"
		                                            cQuery += " AND E1_PREFIXO = 'MAT' "
		                                            cQuery += " AND E1_NUMRA = '" + TRB1->TRB1_NUMRA+ "'"
		                                            cQuery += " AND E1_SALDO > 0 " 
		                                            cQuery += " AND E1_NRDOC = '" + TRB1->TRB1_CODCR+TRB1->TRB1_PERLT + "'"
		                                            cQuery += " AND D_E_L_E_T_ <> '*' " 
		                                            TCQuery cQuery NEW ALIAS "TCQ" 
		                                            dbSelectArea('TCQ')
		                                            lAberto := iif(TCQ->TOTAL>0,.T.,.F.) 
		                                            iif(Select('TCQ')>0,TCQ->(dbCloseArea()),.T.)
		                                            //Verifica se pode matricular com titulo de matricula em aberto 
									                if lAberto
														lAllBolBx := iif(lMV_ACMATBX,.F.,.T.)	
									                endif		
									
		//											RecLock("JBE", .T.)
													JBE->JBE_FILIAL := xFilial("JBE")
													JBE->JBE_NUMRA  := TRB1->TRB1_NUMRA
													JBE->JBE_CODCUR := TRB1->TRB1_CODCR
													JBE->JBE_PERLET := TRB1->TRB1_PERLT
													JBE->JBE_HABILI := TRB1->TRB1_HABIL
													JBE->JBE_TURMA  := cTurma
													JBE->JBE_TIPO   := if( lDp, "2", TRB1->TRB1_TIPO )
		
													If JBE->( FieldPos( "JBE_SUBTUR" ) ) > 0
														JBE->JBE_SUBTUR	:= TRB1->TRB1_SUBTU
													EndIf
													
													if !Empty(cTurma) .and. lAllBolBx    
														JBE->JBE_ATIVO  := if( lAtiva, "1", TRB1->TRB1_ATIVO )
														JBE->JBE_SITUAC := if( lAtiva, "2", TRB1->TRB1_SITUA )
													elseif Empty(cTurma) .and. lAllBolBx
														JBE->JBE_ATIVO  := TRB1->TRB1_ATIVO
														JBE->JBE_SITUAC := TRB1->TRB1_SITUA
													elseif JB5->JB5_MATPAG == '2' //Se no calend Finan. mat pag eh igual a nao, entao efetiva o aluno
														JBE->JBE_ATIVO  := '1'
														JBE->JBE_SITUAC := '2'                          													
													elseif !lAllBolBx  //Caso parametro MV_ACMATBX = .T. e exista titulo de matricula em aberto
														JBE->JBE_ATIVO  := '2'
														JBE->JBE_SITUAC := '1'
													endif
		
													
													JBE->JBE_DTMATR := dDataBase
													JBE->JBE_ANOLET := TRB1->TRB1_ANOLE
													JBE->JBE_PERIOD := TRB1->TRB1_PERIO
													If !Empty(JBE->( FieldPos("JBE_ORIALU") ))
														JBE->JBE_ORIALU := TRB1->TRB1_ORIAL
													endif
													//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
													//³Caso exista boleto pago de rematricula, setar o JBE_BOLETO³
													//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
													if len(aBolRet) > 0
														JBE->JBE_BOLETO := "X" + Substr( JBE->JBE_BOLETO, 2 )
													endif
													JBE->JBE_KITMAT := "2"		// Pendente
													if JBE->(FieldPos("JBE_SEQ")) > 0
														JBE->JBE_SEQ    := cSeq
													endif
													//-- Existe o ponto de entrada que verifica se o aluno pagou a rematricula
													//-- Se posição 04 do array estiver .T. - Setar JBE_BOLETO como pago a Rematrícula
													//-- Fabiana Leal Pereira - 12/06/2006
													If aPgBolRem[4]
														JBE->JBE_BOLETO := 'X            '
														JBE->JBE_ATIVO  := "1" //-- Ativo e Matriculado, pois ja pagou o boleto												
													EndIf
		
													If aPgBolRem[5]
														JBE->JBE_SITUAC := "2"
													Endif
																							
													JBE->( msUnLock() )
													If JBE->JBE_ATIVO <> "1"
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
													
													if lNaoCic .and. Posicione("JAH", 1, xFilial("JAH")+JBE->JBE_CODCUR, "JAH_MANCIC") == "1"
														SE1->( dbSetOrder(1) ) // E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO                                                                                                                  
														SE1->( dbSeek(xFilial("SE1")+aBolRet[1,1]+aBolRet[1,2]+aBolRet[1,3]+aBolRet[1,4]))
														RecLock("SE1",.f.)
														SE1->E1_NRDOC := alltrim(SE1->E1_NRDOC)+JBE->JBE_PERLET
														SE1->( msUnlock() )
													endif
												endif
											endif
											
											if !lPulaAlu
												nRecJBE := JBE->( Recno() )
												// Gera os novos vencimentos do Boleto de pagamento
										 		//Query para verificar quantas parcelas foram geradas ate a database
											    cQuery := "SELECT COUNT(QUANT) QUANT FROM ("
												cQuery += "SELECT E1_PARCELA QUANT" 
												cQuery += " FROM "+RetSQLName("SE1")+" SE1"
												cQuery += " WHERE  E1_FILIAL = '"+xFilial("SE1")+"' AND SE1.D_E_L_E_T_ = ' '"
												cQuery += "   AND SE1.E1_NUMRA = '"+TRB1->TRB1_NUMRA +"'"
												cQuery += "   AND SE1.E1_NRDOC = '"+TRB1->(TRB1_CODCR+TRB1_PERLT)+"'"
												cQuery += "   AND SE1.E1_PREFIXO IN('MAT','MES')"
												cQuery += " GROUP BY E1_PARCELA ) QRYTRB "
									            
									            cQuery := ChangeQuery( cQuery )
												dbUseArea( .t., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
												
												nQtdBol := QRYTRB->QUANT
												QRYTRB->( dbCloseArea() )
												If nQtdBol > 0
													RecLock("JBE",.F.)
													JBE->JBE_BOLETO := Replicate( "X", nQtdBol )
	    	                                        JBE->(MsUnLock())
	                                            EndIf
												//-- Deixar o curso anterior como ativo não
												// Grava o JC7
												for nA := 1 to len( aReservadas )
												
													If JC7->( FieldPos( "JC7_SUBTUR" ) ) > 0
														If aReservadas[nA][19] <> " " .And. TRB1->TRB1_SUBTU <> aReservadas[nA][19] 
														   loop
														Endif
													EndIf  
																																														
													//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
													//³ Posiciona tabela de Aproveitamento de Estudo para saber a disciplina ja consta ³
													//³ como dispensada.                                                               ³
													//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ													
													JCO->( dbSetOrder(1) )	// RA + Curso + Perido Letivo + Disciplina
													lDispensado := JCO->( dbSeek(xFilial("JCO")+TRB1->TRB1_NUMRA+TRB1->TRB1_CODCR+TRB1->TRB1_PERLT+TRB1->TRB1_HABIL+aReservadas[nA][1]) )
													
													//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
													//³ Grava os itens da grade curricular do aluno para proxima serie.           ³
													//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     													
													JC7->( dbSetOrder(1) ) // JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DIASEM+JC7_HORA1                      
													lSeek := jc7->( dbseek( xfilial("jc7")+TRB1->TRB1_NUMRA+TRB1->TRB1_CODCR+TRB1->TRB1_PERLT+TRB1->TRB1_HABIL+cTurma+aReservadas[nA][1]+aReservadas[nA][2]+aReservadas[nA][3]+aReservadas[nA][4]+aReservadas[nA][5]+aReservadas[nA][6]+aReservadas[nA][7] ) )
													
													RecLock("JC7", !lSeek)
													JC7->JC7_FILIAL := xFilial("JC7")
													JC7->JC7_NUMRA  := TRB1->TRB1_NUMRA
													JC7->JC7_CODCUR := TRB1->TRB1_CODCR
													JC7->JC7_PERLET := TRB1->TRB1_PERLT
													JC7->JC7_HABILI := TRB1->TRB1_HABIL
													JC7->JC7_TURMA  := cTurma
													JC7->JC7_DISCIP := aReservadas[nA][1]
													JC7->JC7_CODLOC := aReservadas[nA][2]
													JC7->JC7_CODPRE := aReservadas[nA][3]
													JC7->JC7_ANDAR  := aReservadas[nA][4]
													JC7->JC7_CODSAL := aReservadas[nA][5]
													JC7->JC7_SITDIS := Iif(lDispensado, "003", "010")	// 010 = Normal
													JC7->JC7_SITUAC := Iif(lDispensado, "8", "1") // 1 = Cursando; 8 = Dispensado
													JC7->JC7_DIASEM := aReservadas[nA][6]
													JC7->JC7_CODHOR := aReservadas[nA][10]
													JC7->JC7_HORA1  := aReservadas[nA][7]
													JC7->JC7_HORA2  := aReservadas[nA][8]
													JC7->JC7_CODPRF := aReservadas[nA][11]
													JC7->JC7_CODPR2 := aReservadas[nA][12]
													JC7->JC7_CODPR3 := aReservadas[nA][13]
													JC7->JC7_CODPR4 := aReservadas[nA][14]
													JC7->JC7_CODPR5 := aReservadas[nA][15]
													JC7->JC7_CODPR6 := aReservadas[nA][16]
													JC7->JC7_CODPR7 := aReservadas[nA][17]
													JC7->JC7_CODPR8 := aReservadas[nA][18]
																								
													If JC7->( FieldPos( "JC7_SUBTUR" ) ) > 0  
														JC7->JC7_SUBTUR := aReservadas[nA][19]
													EndIf 
												   
													cTipGrd := if( JAF->( FieldPos( "JAF_TIPGRD" ) ) == 0, "1", Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+TRB1->TRB1_CODCR, "JAH_CURSO")+JAH->JAH_VERSAO, "JAF_TIPGRD") ) //Retorno da escolha de Grade
												   
													If cTipGrd == "2" .AND. JC7->( FieldPos( "JC7_AULA" ) ) > 0    
												   		JD2->(dbSetOrder(6))
												   		JD2->(DbSeek(xFilial("JD2")+TRB1->TRB1_CODCR+TRB1->TRB1_PERLT+TRB1->TRB1_HABIL+cTurma+aReservadas[nA][1]+aReservadas[nA][2]+aReservadas[nA][3]+aReservadas[nA][4]+aReservadas[nA][5]+aReservadas[nA][6]+aReservadas[nA][10]+aReservadas[nA][7]+aReservadas[nA][8]))
								                        While !JD2->(EOF()) .AND. JD2->( JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_CODDIS+JD2_CODLOC+JD2_CODPRE+JD2_ANDAR+JD2_CODSAL+JD2_DIASEM+JD2_CODHOR+JD2_HORA1+JD2_HORA2) ==;
								                        							xFilial("JD2")+TRB1->TRB1_CODCR+TRB1->TRB1_PERLT+TRB1->TRB1_HABIL+cTurma+aReservadas[nA][1]+aReservadas[nA][2]+aReservadas[nA][3]+aReservadas[nA][4]+aReservadas[nA][5]+aReservadas[nA][6]+aReservadas[nA][10]+aReservadas[nA][7]+aReservadas[nA][8]
									                        If JC7->( FieldPos( "JC7_SUBTUR" ) ) > 0 
										                        If aReservadas[nA][19] == JD2->JD2_SUBTUR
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
													
												
													if JC7->(FieldPos("JC7_SEQ")) > 0
														JC7->JC7_SEQ    := cSeq
													endif
													
													If lDispensado
														JC7->JC7_MEDFIM := JCO->JCO_MEDFIM
														JC7->JC7_MEDCON := JCO->JCO_MEDCON
														JC7->JC7_CODINS := JCO->JCO_CODINS
														JC7->JC7_ANOINS := JCO->JCO_ANOINS
													EndIf
													
													// verificação de pre-requisito  A350PreReq(cNumRA, cCurAtu, cCurDis, cPerDis, cHabili, cDisciplina)
													aPreReq2 := A350PreReq(TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, aReservadas[nA][1])
													if Len(aPreReq2)>0
														JC7->JC7_SITUAC := "A" // A cursar
														lLog := .T.
														AcaLog(cArquivo, STR0065 + STR0004 + TRB1->TRB1_NUMRA + " " + STR0005 + TRB1->TRB1_CODCR + " " + STR0010 + TRB1->TRB1_PERLT + " " + STR0058 + TRB1->TRB1_HABIL + " " + substr(STR0021,2,Len(STR0021)) + cTurma + " " + substr(STR0053,2,Len(STR0053)) + aReservadas[nA][1])
														A480GrvMens(TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA, STR0065)
														AADD( aMsgs, { TRB1->TRB1_NUMRA, STR0065 } )
													endif
												    
													// verifica se o aluno esta bloqueado por dependencia no periodo
													// e se o mesmo ja pagou o titulo de matricula do proximo periodo
													nMaxDP := Posicione("JAR",1,xfilial("JAR")+TRB1->TRB1_CODCR+TRB1->TRB1_PERAN,"JAR_DPMAX")
													if lDp .and. aBolRet[1][5] == 0      
														JC7->JC7_SITUAC := "A" // A cursar   
													endif	
													
													JC7->( msUnlock() )
																																
												next nA
												
												JB5->( dbSetOrder(1) ) // JB5_FILIAL+JB5_CODCUR+JB5_PERLET+JB5_HABILI+JB5_PARCEL                                                                                                          
												JB5->( dbSeek( xfilial("JB5") + TRB1->TRB1_CODCR + TRB1->TRB1_PERLT + TRB1->TRB1_HABIL ) )
												
												JAR->( dbSetOrder(1) ) // JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI                                                                                                                     
												JAR->( dbSeek( xFilial("JAR") + TRB1->TRB1_CODCR + TRB1->TRB1_PERLT + TRB1->TRB1_HABIL ) )
												
												JAH->( dbSetOrder(1) ) 
												JAH->( dbSeek( xFilial("JAH") + TRB1->TRB1_CODCR  ))
												
											   if JB5->JB5_MATPAG == "2" .Or. JAH->JAH_VALOR == "2"
													// FUNCAO QUE VERIFICA SE O NUMERO DE DPS DEVEM BLOQUEAR O ALUno
													AcBloqAlu(TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, cTurma, JAR->JAR_DPMAX,TRB1->TRB1_PERAN,TRB1->TRB1_HABAN)
											   endif
												
												//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
												//³Permite o processamento de tratamento específicos de quaisquer genero após a promoção do aluno  ³
												//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
												If ExistBlock("AC480Grv")
													ExecBlock( "AC480Grv", .F., .F. )
												Endif
												
												If ExistBlock("ACAtAlu2")
													U_ACAtAlu2("JBE")
												EndIf
												
												//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
												//³Se o curso gera matrícula direta, desativa o registro anterior do JBE ³
												//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
												if TRB1->TRB1_ATIVO == "1" .OR. aPgBolRem[4] .OR. ( lAtiva .AND. !Empty(cTurma) )
													JBE->( dbSetOrder(3) ) // JBE_FILIAL+JBE_ATIVO+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA                                                                                       
													while JBE->( dbSeek( xFilial("JBE")+"1"+TRB1->( TRB1_NUMRA+TRB1_CODCR+TRB1_PERAN+TRB1_HABAN+TRB1_TURMA ) ) )
														If ExistBlock("ACAtAlu1")
															U_ACAtAlu1("JBE")
														EndIf												
														if !SoftLock("JBE") // bloqueia o registro nas rotinas de alteracao e exclusao
															Return
														endif
														
														RecLock( "JBE", .F. )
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
														If ExistBlock("ACAtAlu2")
															U_ACAtAlu2("JBE")
														EndIf
													end
												endif
												
												JBE->( dbGoTo( nRecJBE ) )
												
												JAH->( dbSetOrder(1) ) // JAH_FILIAL+JAH_CODIGO                                                                                                                                           
												If JAH->( dbSeek(xFilial("JAH")+TRB1->TRB1_CODCR) ) .and. JAH->JAH_VALOR == "1"
													//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
													//³ Gera o titulo a receber contra o aluno posicionado.                       ³
													//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
													lCobMat := iif( JAR->( FieldPos("JAR_COBMAT") ) # 0, Posicione( "JAR", 1, xFilial("JAR") + TRB1->(TRB1_CODCR+TRB1_PERLT+TRB1_HABIL), "JAR_COBMAT" ) # "2", .T. )
													
													//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
													//³Atraves do BOPS 143940, foi habilitada a geracao de ao menos 1 titulo³
													//³quando nao existe a cobranca de matricula. - SIGA6439                ³
													//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ													
													if !lCobMat
													     //Gera o primeiro titulo presente no calendario financeiro
													     lGerouTit := AC480GTit(JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, TRB1->TRB1_NUMRA, cArquivo,.T.,@lLog,,@aMsgs,@lLogGTit)
													     
													endif
													
													If Substr( JBE->JBE_BOLETO, 1, 1 ) <> "X" .And. lCobMat
														
														If lAc480GerTit
															lGerouTit := ExecBlock("AC480GERTIT",.f.,.f., { TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, TRB1->TRB1_NUMRA, cArquivo, JBE->JBE_TURMA })
														Else
															lGerouTit := AC480GTit(JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, TRB1->TRB1_NUMRA, cArquivo,.T., @lLog,,@aMsgs,@lLogGTit) .Or. lGrdLivre
														EndIf
														
														// Se nao conseguiu gerar o titulo, estorna tudo.
														if !lGerouTit .and. !lACMSCF
															if !lResJBM
																JBM->( dbSetOrder(2) ) // JBM_FILIAL+JBM_CODIDE+JBM_TIPO+JBM_CURSO+JBM_PERLET+JBM_HABILI+JBM_TURMA                                                                                        
																if JBM->( dbSeek( xFilial("JBM")+PadR( TRB1->TRB1_NUMRA, TamSX3("JBM_CODIDE")[1] )+"2"+TRB1->TRB1_CODCR+TRB1->TRB1_PERLT+TRB1->TRB1_HABIL+cTurma ) )
																	RecLock( "JBM", .F. )
																	JBM->( dbDelete() )
																	JBM->( msUnlock() )
																endif
																
																AcaVerJAR(TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, 2)
																AcaVerJBO(JAR->JAR_CODCUR, JAR->JAR_PERLET, JAR->JAR_HABILI, cTurma, 2)
															endif
															
															if !lACMSTUR
																JC7->( dbSetOrder(1) ) // JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DIASEM+JC7_HORA1                      
																while JC7->( dbSeek( xFilial("JC7")+TRB1->TRB1_NUMRA+TRB1->TRB1_CODCR+TRB1->TRB1_PERLT+TRB1->TRB1_HABIL+cTurma ) )
																	AcaVerJCE(JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_TURMA, JC7->JC7_DISCIP, JC7->JC7_CODLOC, JC7->JC7_CODPRE, JC7->JC7_ANDAR, JC7->JC7_CODSAL, JC7->JC7_DIASEM, JC7->JC7_HORA1, JC7->JC7_HORA2, 2)
																	
																	RecLock( "JC7", .F. )
																	JC7->( dbDelete() )
																	JC7->( msUnlock() )
																end
															endif
															
															JBE->( dbGoTo( nRecJBE ) )
															RecLock( "JBE", .F. )
															JBE->( dbDelete() )
															JBE->( msUnlock() )
															
															//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
															//³Se desativou o periodo anterior, reativa o registro anterior do JBE   ³
															//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
															if TRB1->TRB1_ATIVO == "1" .OR. aPgBolRem[4]
																JBE->( dbSetOrder(3) ) // JBE_FILIAL+JBE_ATIVO+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA                                                                                       
																if JBE->( dbSeek( xFilial("JBE")+"2"+TRB1->( TRB1_NUMRA+TRB1_CODCR+TRB1_PERAN+TRB1_HABAN+TRB1_TURMA ) ) )
																	If ExistBlock("ACAtAlu1")
																		U_ACAtAlu1("JBE")
																	EndIf
																	
																	if !SoftLock("JBE") // bloqueia o registro nas rotinas de alteracao e exclusao
																		Return
																	endif
																	
																	RecLock( "JBE", .F. )
																	JBE->JBE_ATIVO := "1"
																	JBE->( msUnlock() )
																	
																	If ExistBlock("ACAtAlu2")
																		U_ACAtAlu2("JBE")
																	endif
																endif
															endif
														endif
													endif
												endif
											endif
										else
											lLog := .T.
											cMensagem := If( Empty(cMensagem),STR0052,cMensagem ) // "Existem disciplinas na grade curricular sem vaga disponível no próximo período letivo."
											AcaLog(cArquivo, If( Empty(cMensagem), "RA "+TRB1->TRB1_NUMRA+" - ", "" )+cMensagem)
											For nA := 1 to Len( aNoVaga )
												AcaLog( cArquivo, "  - "+aNoVaga[nA] )
											Next nA
											A480GrvMens(TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA, cMensagem)  // "Existem disciplinas na grade curricular sem vaga disponível no próximo período letivo."
											AADD( aMsgs, { TRB1->TRB1_NUMRA, cMensagem } )
										endif
									else
										lLog := .T.
										AcaLog(cArquivo, "RA "+TRB1->TRB1_NUMRA+" - "+STR0019 + TRB1->TRB1_CODCR + STR0020 + TRB1->TRB1_PERLT + STR0058 + TRB1->TRB1_HABIL + STR0021 + cTurma + STR0022) // "A Grade de Aulas do curso vigente " | ", Periodo Letivo " | ", Turma " | " nao esta cadastrada."
										A480GrvMens(TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA, STR0040 + cTurma + STR0041)  // "A Grade de Aulas do proximo Periodo Letivo, na Turma " | ", nao esta cadastrada"
										AADD( aMsgs, { TRB1->TRB1_NUMRA, STR0041 } )
									endif
								else
									lLog := .T.
									AcaLog(cArquivo, "RA "+TRB1->TRB1_NUMRA+" - "+STR0017 + TRB1->TRB1_CODCR + STR0018 + TRB1->TRB1_PERLT + STR0058 + TRB1->TRB1_HABIL)  // "Nao existe vaga disponivel para nenhuma turma do Curso Vigente " | ", Periodo Letivo "
									A480GrvMens(TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA, STR0039)  // "Nao existe vaga disponivel p/ nenhuma turma no proximo Periodo Letivo"
									AADD( aMsgs, { TRB1->TRB1_NUMRA, STR0039 } )
								endif
							else
								lLog := .T.
								AcaLog(cArquivo, "RA "+TRB1->TRB1_NUMRA+" - "+STR0013 + TRB1->TRB1_CODCR + STR0014 + TRB1->TRB1_PERLT + STR0058 + TRB1->TRB1_HABIL) // "Nao existe vaga disponivel para o Curso Vigente " | " Periodo Letivo "
								A480GrvMens(TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA, STR0038)  // "Nao existe vaga disponivel para o proximo Periodo Letivo"
								AADD( aMsgs, { TRB1->TRB1_NUMRA, STR0038 } )
							endif
						endif
					else
						lLog := .T.
						AcaLog(cArquivo, "RA "+TRB1->TRB1_NUMRA+" - "+ STR0064) //"Bloqueado por reprovação. Utilize requerimento de retorno de aluno- reprovação”"
						A480GrvMens(TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA, STR0064)  // "Bloqueado por reprovação. Utilize requerimento de retorno de aluno- reprovação”"
						AADD( aMsgs, { TRB1->TRB1_NUMRA, STR0064 } )
						endif
					else
						lLog := .T.
						AcaLog(cArquivo, "RA "+TRB1->TRB1_NUMRA+" - "+ STR0066) //"Possui disciplinas com status cursando."
						A480GrvMens(TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA, STR0066) //"Possui disciplinas com status cursando."
						AADD( aMsgs, { TRB1->TRB1_NUMRA, STR0066 } )
					endif
				else
					lLog := .T.
					AcaLog(cArquivo, aPgBolRem[2])
					A480GrvMens(TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA, aPgBolRem[3])
					AADD( aMsgs, { TRB1->TRB1_NUMRA,  aPgBolRem[3] } )
				endif
			endif	
		else
		
		if !lPulaAlu
			//Verifica se o curso cobra valor, caso contrário não gera o boleto de matrícula.
			If Posicione("JAH",1,xFilial("JAH")+TRB1->TRB1_CODCR,"JAH_VALOR") == "1"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso já exista pré-matricula, verificar a necessidade de geração de boleto³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JA2->(dbSetOrder(1))
				JA2->(DbSeek(xFilial("JA2")+TRB1->TRB1_NUMRA))
				      
				cNrDoc	:= TRB1->TRB1_CODCR+TRB1->TRB1_PERLT
				cNrDoc 	:= PadR( cNrDoc, TamSX3("E1_NRDOC")[1] )
				
				aCodCli	:= AcCodCliBx( , ,TRB1->TRB1_NUMRA , "MAT", TRB1->TRB1_CODCR)
				 
				SE1->( dbSetOrder(9) ) 	// NumDoc + Prefixo + Cliente + Loja
				If !SE1->(dbSeek(xFilial("SE1")+cNrDoc+"MAT"+JA2->JA2_CLIENTE+JA2->JA2_LOJA)) .and. !SE1->(dbSeek(xFilial("SE1")+cNrDoc+"MAT"+aCodCli[1][1]+aCodCli[1][2]))
					AC480GTit(TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, TRB1->TRB1_NUMRA, cArquivo, .T., @lLog, lBatch, @aMsgs, @lLogGTit )
				Endif
			EndIf
		endif		
	endif
	
	if !lPulaAlu
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso ja tenha titulo de rematricula baixado proceder com a atualizacao do aluno³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nRecTRB := TRB1->( Recno() )
		if len(aBolRet) > 0
			if aBolRet[1][5] == 0 // saldo do titulo igual a zero ? ( titulo baixado )
				ACFina070( aBolRet[1][1], aBolRet[1][2], aBolRet[1][3], aBolRet[1][4], .F. )
				
				If lResJBM
					JBM->( dbSetOrder(2) ) // JBM_FILIAL+JBM_CODIDE+JBM_TIPO+JBM_CURSO+JBM_PERLET+JBM_HABILI+JBM_TURMA                                                                                        
					if JBM->( dbSeek( xFilial("JBM")+PadR( TRB1->TRB1_NUMRA, TamSX3("JBM_CODIDE")[1] )+"2"+TRB1->TRB1_CODCR+TRB1->TRB1_PERLT+TRB1->TRB1_HABIL+cTurma ) )
						RecLock( "JBM", .F. )
						JBM->( dbDelete() )
						JBM->( msUnlock() )
					endif
				EndIf
			endif
		endif
		TRB1->( dbgoto( nRecTRB ) )
		
		if TCCanOpen(RetSQLName("JI6")) //Verifica se existe a tabela na Base - [Componentes Curriculares]
			//Atualiza a situacao dos Componentes do proximo periodo letivo
			AcSitComp( TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERLT, TRB1->TRB1_HABIL, cTurma )
		endif
	endif
	
	End Transaction
	
	TRB1->( dbSkip() )
end


if ! lBatch
	IncProc( STR0076 )  //Totalizando vagas...
endif
// Refaz controladores de vagas das turmas
for nA := 1 to len( aTurmas )
	ACM010Rec( aTurmas[nA,1], aTurmas[nA,2], aTurmas[nA,3], aTurmas[nA,4] )
next nA
     
if ! lBatch
	IncProc( STR0077 )  //Analisando fechamento de grade...
endif
JBK->( dbSetOrder(1) ) // JBK_FILIAL+JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA                                                                                                           
for nA := 1 to len( aTurmasOut )
	if JBK->( dbSeek( xFilial("JBK")+aTurmasOut[nA] ) )
		RecLock("JBK",.F.)
		JBK->JBK_ATIVO := if( Posicione("JAH",1,xFilial("JAH")+JBK->JBK_CODCUR,"JAH_MATSEQ") == "2" .or. JAH->JAH_TIPO == "005", "1", "2" )
		JBK->( msUnLock() )
	endif
next nA

for nA := 1 to len( aTurmasIn )
	if JBK->( dbSeek( xFilial("JBK")+aTurmasIn[nA] ) )
		RecLock("JBK",.F.)
		JBK->JBK_ATIVO := "1"
		JBK->( msUnLock() )
	endif
next nA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra o arquivo de Log.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLog .AND. ! lBatch .AND. Alltrim(Upper(FunName())) == "ACAA480"
	If MsgYesNo(STR0033)  // "Visualiza o Arquivo de Log ?"
		OurSpool(cNomeArq)
		Ferase(cNomeArq)
	Endif
EndIf
RestArea( aAreaJC7 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga o arquivo de trabalho.                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB1->( dbCloseArea() )
Ferase(cArqTRB1 + GetDBExtension())
dbSelectArea("JA2")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC480GTit ³ Autor ³Robson Alves           ³ Data ³ 28/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera titulo referente a Pre-Matricula.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC480GTit(cCodCur, cPerLet, cHabili, cNumRa, cArquivo, lGeraTit, lLog, lBatch, aMsgs, lLogGTit )
Local aAreaJBE	:= JBE->( GetArea() )
Local lGerouTit	:= .T.
Local aTitulo	:= {}
Local lErroJB5	:= .T.
Local lErroJCC	:= .F.
Local cMsg		:= ""
Local cMsg1		:= "" 
Local lNaoCic	:= JAH->( FieldPos("JAH_MANCIC") ) > 0


Default lGeraTit := .T. 
Default lLog     := .F.
Default lBatch   := .F.
Default aMsgs    := {}
Default lLogGTit := .F.

if lACMSCF
	cMsg := STR0078 + cNumRa // - Ainda assim foi permitida a geração do aluno XXXXX
endif

if lNaoCic .and. Posicione("JAH",1 , xFilial("JAH")+cCodCur, "JAH_MANCIC") == "1"
	cQuery := " Select E1_NRDOC from " + RetSqlName("SE1") + " SE1 "
	cQuery += "  where e1_filial = '"+xFilial("SE1")+"' "
	cQuery += "    and se1.d_e_l_e_t_ = ' ' "
	cQuery += "    and e1_nrdoc = '"+cCodCur+"' "
	cQuery += "    and e1_saldo = 0 "
	cQuery += "    and e1_numra = '"+cNumra+"' "    
	cQuery := ChangeQuery( cQuery )
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery ), "TRC",.F., .T. )
	
    if TRC->( !eof() ) .and. !Empty(TRC->E1_NRDOC)
		lGerouTit := .T.
	else
		lGerouTit := .F.
    endif
	TRC->( dbCloseArea() )
	dbSelectArea("JB5")
	
//Se o curso estah configurado com o parcelamento como "Forma de Pagamento" (JAH_TPPARC == "2")
elseif JAH->( FieldPos("JAH_TPPARC") ) > 0 .and. Posicione("JAH", 1, xFilial("JAH")+cCodCur, "JAH_TPPARC") == "2"
	JBE->( RestArea( aAreaJBE ) )
	Return lGerouTit
else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo JB5 (Curriculo x Financeiro).            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JB5->( dbSetOrder(1) ) // JB5_FILIAL+JB5_CODCUR+JB5_PERLET+JB5_HABILI+JB5_PARCEL                                                                                                          
	if JB5->( !dbSeek( xFilial("JB5")+cCodCur+cPerLet+cHabili+"01" )  )
		AcaLog( cArquivo, "RA "+cNumRA+" - "+STR0023 + cCodCur + STR0024 + cPerLet + cMsg ) // "Nao existem dados financeiros cadastrados para o curso vigente " | ", Periodo Letivo "###
		
		A480GrvMens( TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA, STR0042 + cMsg )  // "Nao existe dados financeiros cadastrados para o proximo Periodo Letivo"
		AADD( aMsgs, { TRB1->TRB1_NUMRA, STR0042 + cMsg } )
		
		lLog 		:= .T.
		lLogGTit    := .T.
	
		
	ElseIf Empty( JB5->JB5_VALOR )
		AcaLog( cArquivo, "RA "+cNumRA+" - "+STR0025 + cCodCur + STR0026 + cPerLet + STR0058 + cHabili + cMsg ) // "O curso vigente " | " esta com o valor zerado para o Periodo Letivo "###"habilitação"###
		
		A480GrvMens( TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA, STR0043 + cMsg )  // "O proximo Periodo Letivo esta com o valor zerado"
		AADD( aMsgs, { TRB1->TRB1_NUMRA,  STR0043 + cMsg} )
		
		lLog 		:= .T.       
		lLogGTit    := .T.
		
	ElseIf Empty( JB5->JB5_CODFIN )
		AcaLog( cArquivo, "RA "+cNumRA+" - "+STR0027 + cCodCur + STR0028 + cPerLet + STR0058 + cHabili + cMsg ) // "Nao existe Calendario Financeiro cadastrado para o Curso Vigente " | ", Periodo Letivo "###"habilitação"###
		
		A480GrvMens( TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA, STR0044 + cMsg )  // "Nao existe Calendario Financeiro cadastrado p/ o proximo Periodo Letivo"
		AADD( aMsgs, { TRB1->TRB1_NUMRA,  STR0044 + cMsg } )
		
		lLog 		:= .T.       
		lLogGTit    := .T.
		
	Else
		lErroJB5 := .F.
	
		JA2->( dbSetOrder(1) ) // JA2_FILIAL+JA2_NUMRA                                                                                                                                            
		JA2->( dbSeek( xFilial("JA2")+cNumRA ) )
		
		JCC->( dbSetOrder(4) ) // JCC_FILIAL+JCC_CODFIN+JCC_PARCEL                                                                                                                                
		If JCC->( dbSeek( xFilial("JCC")+JB5->JB5_CODFIN ) )
			
			cJCCParcel := JCC->JCC_PARCEL            // Guarda a parcela eoncontrada(1o Parcela).
			
			While JCC->( !eof() .and. JCC_FILIAL+JCC_CODFIN == xFilial("JCC")+JB5->JB5_CODFIN )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Abandona o processamento se nao for mais a 1o parcela.                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If JCC->JCC_PARCEL <> cJCCParcel
					Exit
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se a data de vencimento da parcela e menor que a   ³
				//³ data base do sistema.                                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				if lGeraTit
	
					aTitulo := Ac680Bolet(JA2->JA2_PROSEL,"010",JA2->JA2_NUMRA,JA2->JA2_NUMRA,cCodCur,cCodCur,Val(cJCCParcel),JBE->JBE_PERLET,JBE->JBE_TURMA, , , , , , , cHabili, @cMsg1 )
					
					If Empty(aTitulo)
						AcaLog( cArquivo,"RA "+ cNumRA+" : "+Chr(13) + Chr(10) + STR0051 + cMsg1)  // " O titulo de matricula para o curso " | " nao foi gerado. Verifique se existe o Valor da Disciplina por Carga Horaria / Situacao."
						A480GrvMens( TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA, STR0051 + cMsg )  // "O titulo de matricula nao foi gerado."
						AADD( aMsgs, { TRB1->TRB1_NUMRA, STR0051 + cMsg } )
	
						lErroJCC 	:= .T.
						lLog 		:= .T.
						lLogGTit    := .T.
						Exit
					EndIf
				else
					lErroJB5 := .F.
					lErroJCC := .F.
				endif
				
				JCC->( dbSkip() )
			end
		else
			AcaLog( cArquivo, "RA "+cNumRA+" - "+STR0029 + JB5->JB5_CODFIN + STR0030 + cMsg ) // "O Calendario Financeiro " | " nao esta cadastrado. "
			A480GrvMens( TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA, STR0029 + JB5->JB5_CODFIN + STR0030 + cMsg )  // "O Calendario Financeiro " | " nao esta cadastrado. "
			lErroJCC := .T.     
			AADD( aMsgs, { TRB1->TRB1_NUMRA, STR0030 + cMsg } )
	                               
			lLog := .T.
		endif
	endif
	lGerouTit := !lErroJB5 .and. !lErroJCC
endif
	
JBE->( RestArea( aAreaJBE ) )

Return lGerouTit

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A480VerDis ³ Autor ³ Marcos Cesar        ³ Data ³ 27/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se a disciplina ja foi cursada. Caso nao foi, efe-³±±
±±³          ³ tua a reserva no Arquivo JCE.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := A480VerDis(ExpC1, ExpC2, ExpC3, ExpC4, ExpN1)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do Curso Vigente.                           ³±±
±±³          ³ ExpC2 = Codigo do Periodo Letivo.                          ³±±
±±³          ³ ExpC3 = Codigo da Turma.                                   ³±±
±±³          ³ ExpC4 = Numero do RA do aluno.                             ³±±
±±³          ³ ExpN1 = Tipo de Operacao na funcao AcaVerJCE.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 = Array com as disciplinas que ja foram cursadas.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico (Sigagac)                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A480VerDis(cCurso, cPerLet, cHabili, cTurma, cNumRA, aReservadas, lOk, cMensagem, lProDisc)

Local aAreaAnt		:= GetArea()
Local aDiscCursada	:= {}
Local lVagaJCE		:= .T.
Local i				:= 0
Local cDiscip
Local cLocal        := ""
Local cPredio       := ""
Local cAndar        := ""
Local cSala         := ""
Local lCursada      := .F.
Local aPreReq       := {}   
Local lAchoDisc     := .F. //Ela sera .T., se o sistema encontrar a disciplina obrigatoria cadastrada na grade de aulas
Local aMsgDisc      := {}  //Utilizada quando a disciplina for obrigatoria e a mesma nao estiver cadastrada na grade de aulas
Local nN			:= 1
Default lProDisc := 2 //-- Promove para todas as disciplinas da grade do curso (1-Sim/2-Nao)
lOk := .T.
cMensagem := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo JAS (Periodo Letivo x Disciplinas).          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBL->( dbSetOrder(1) ) // JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS+JBL_MATPRF                                                                                     
JAS->( dbSetOrder(1) ) // JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI+JAS_ITEM                                                                                                            
JC7->( dbSetOrder(4) ) // JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_DISCIP+JC7_PERLET+JC7_HABILI+JC7_TURMA                                                                                      
JAS->( dbSeek( xFilial("JAS")+cCurso+cPerLet+cHabili ) )

While lVagaJCE .and. JAS->JAS_FILIAL+JAS->JAS_CODCUR+JAS->JAS_PERLET+JAS->JAS_HABILI == xFilial("JAS")+cCurso+cPerLet+cHabili .and. JAS->( !Eof() )

	JBL->( dbSeek( xFilial("JBL")+cCurso ) )

	if nN == 1
		WHILE JAS->JAS_FILIAL+JAS->JAS_CODCUR+JAS->JAS_PERLET+JAS->JAS_HABILI == xFilial("JAS")+cCurso+cPerLet+cHabili .and. JAS->( !Eof())
			JBL->( dbSeek( xFilial("JBL")+cCurso ) )	
			If JAS->JAS_TIPO == '2'
				JAS->(dbSkip())	
			Else
				While JBL->( !eof() )  .And. JBL->JBL_FILIAL == xFilial("JBL") .AND. JBL->JBL_CODCUR == cCurso
					If JAS->JAS_CODDIS == JBL->JBL_CODDIS
						lAchoDisc := .T.
						Exit
					Endif
					JBL->(dbSkip())
			    End
			
				If !lAchoDisc
					cMensagem += STR0004+Alltrim(cNumRA)+" "+STR0079+" "+Alltrim(JAS->JAS_CODDIS)+" "+ STR0080 + Chr(13)+Chr(10)	//R.A.: <NUMRA> A disciplina  obrigatória <CODDIS>  não está cadastrada na grade de aulas. Cadastre-a e tente novamente.
				Endif
				JAS->(dbSkip())	
				lAchoDisc := .F.	
			Endif	
		END
		If !empty(cMensagem)
			AADD(aMsgDisc, 'F')
			AADD(aMsgDisc, cMensagem)
			Return aMsgDisc	    
	   	Endif	

		JAS->( dbSeek( xFilial("JAS")+cCurso+cPerLet+cHabili ) )	
		JBL->( dbSeek( xFilial("JBL")+cCurso ) )	

	Endif

	if (lProDisc == 1 .OR. JAS->JAS_TIPO == "1") .and. JAS->JAS_ESCDIA <> '1' // So verifica vagas para disciplinas obrigatorias que nao tenham escolha de dia.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o aluno ja cursou a disciplina.                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lCursada    := .F.
		JC7->( dbSeek( xFilial("JC7")+cNumRA+JAS->JAS_CODCUR+JAS->JAS_CODDIS ) )
		While  JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_DISCIP) == xFilial("JC7") + cNumRA + JAS->JAS_CODCUR + JAS->JAS_CODDIS .and. ! JC7->(Eof())
			
			IF JC7->JC7_SITUAC$"123456"
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza o array das disciplinas ja cursadas.                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Aadd(aDiscCursada, JAS->JAS_CODDIS)
				lCursada    := .T.
				Exit
			EndIf
			
			JC7->(dbSkip())
			
		EndDo
		
		If ! lCursada
			
			lVagaJCE := .F.
			
			if ! Empty( A350PreReq( cNumRA, cCurso, cCurso, cPerLet, cHabili, JAS->JAS_CODDIS ) )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³*** POSSUI PRE REQUISITOS AINDA NAO CURSADOS ***³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cMensagem := STR0004+Alltrim(cNumRA)+STR0053+Alltrim(JAS->JAS_CODDIS)+STR0055	//"R.A.:"###"A disciplina "###" possui pré-requisitos ainda não cumpridos"
			endif
			
			JBL->(dbSeek(xFilial("JBL")+cCurso+cPerLet+cHabili+cTurma+JAS->JAS_CODDIS))
			While JBL->( !eof() ) .and. xFilial("JBL")+cCurso+cPerLet+cHabili+cTurma+JAS->JAS_CODDIS == JBL->JBL_FILIAL+JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI+JBL->JBL_TURMA+JBL->JBL_CODDIS
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Procura uma sala com vaga para a disciplina obrigatoria, caso esta  ³
				//³ controle vagas. JAE_CONVAG == "1".									³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If AcaVerJCE(JBL->JBL_CODCUR, JBL->JBL_PERLET, JBL->JBL_HABILI, JBL->JBL_TURMA, JBL->JBL_CODDIS, JBL->JBL_CODLOC, JBL->JBL_CODPRE, JBL->JBL_ANDAR, JBL->JBL_CODSAL, JBL->JBL_DIASEM, JBL->JBL_HORA1, JBL->JBL_HORA2, 4)
					If JBL->( FieldPos( "JBL_SUBTUR" ) ) > 0
						aadd(aReservadas,{JBL->JBL_CODDIS, JBL->JBL_CODLOC, JBL->JBL_CODPRE, JBL->JBL_ANDAR , JBL->JBL_CODSAL,;
						JBL->JBL_DIASEM, JBL->JBL_HORA1 , JBL->JBL_HORA2 , .T., JBL->JBL_CODHOR, JBL->JBL_MATPRF,;
						JBL->JBL_MATPR2, JBL->JBL_MATPR3, JBL->JBL_MATPR4, JBL->JBL_MATPR5, JBL->JBL_MATPR6,;
						JBL->JBL_MATPR7, JBL->JBL_MATPR8, JBL->JBL_SUBTUR })
						lVagaJCE := .T.
					Else
						aadd(aReservadas,{JBL->JBL_CODDIS, JBL->JBL_CODLOC, JBL->JBL_CODPRE, JBL->JBL_ANDAR , JBL->JBL_CODSAL,;
						JBL->JBL_DIASEM, JBL->JBL_HORA1 , JBL->JBL_HORA2 , .T., JBL->JBL_CODHOR, JBL->JBL_MATPRF,;
						JBL->JBL_MATPR2, JBL->JBL_MATPR3, JBL->JBL_MATPR4, JBL->JBL_MATPR5, JBL->JBL_MATPR6,;
						JBL->JBL_MATPR7, JBL->JBL_MATPR8 })
						lVagaJCE := .T.
					Endif
				EndIf
				
				JBL->(dbSkip())
			End
			
			If ! lVagaJCE .and. Ascan(aNoVaga,cCurso+" - "+JAS->JAS_CODDIS) == 0
				aadd(aNoVaga,cCurso+" - "+JAS->JAS_CODDIS)
				cMensagem := STR0004+Alltrim(cNumRA)+STR0053+Alltrim(JAS->JAS_CODDIS)+STR0054	//"R.A.:"###"A disciplina "###" não possui vaga disponível para o semestre desejado."
			EndIf
			
		EndIf
		
	endif
	
	JAS->(dbSkip())
	nN++
end   
             

if lVagaJCE
	i := 1
	cDiscip := ""
	cLocal  := ""
	cPredio := ""
	cAndar  := ""
	cSala   := ""
	
	aReservadas := Asort(aReservadas,,, { |x,y| x[1] + x[2] + x[3] + x[4] + x[5] < y[1] + y[2] + y[3] + y[4] + y[5] })
	
	for i := 1 to len( aReservadas )
		if aReservadas[i,9] .and. ( cDiscip <> aReservadas[i,1] .or. cLocal <> aReservadas[i,2] .or. cPredio <> aReservadas[i,3] .or. cAndar <> aReservadas[i,4] .or. cSala <> aReservadas[i,5])
			AcaVerJCE(cCurso, CPerLet, cHabili, cTurma, aReservadas[i,1], aReservadas[i,2], aReservadas[i,3], aReservadas[i,4], aReservadas[i,5], aReservadas[i,6], aReservadas[i,7], aReservadas[i,8], 1)
			cDiscip := aReservadas[i,1]
			cLocal  := aReservadas[i,2]
			cPredio := aReservadas[i,3]
			cAndar  := aReservadas[i,4]
			cSala   := aReservadas[i,5]
		endif
	next i
else
	lOk := .F.
	aReservadas := {}
endif

RestArea(aAreaAnt)

Return aDiscCursada

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC480AcaoJ   ³ Autor ³Marco Aurelio       ³ Data ³ 20/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o aluno esta com acao judicial                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC480AcaoJ(ExpC1,ExpC2)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = RA do Aluno                                        ³±±
±±³          ³ ExpC2 = Nome do Arquivo de Log                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AC480AcaoJ(cNumRa, cArquivo)
Local lRet := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona o JA2(Cadastro de Alunos).                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JA2->( dbSetOrder(1) ) // JA2_FILIAL+JA2_NUMRA                                                                                                                                            
if JA2->( dbSeek( xFilial("JA2")+cNumRA ) ) .and. JA2->JA2_ACAOJU == "1"
	AcaLog( cArquivo, "RA "+cNumRA+" - "+STR0034 )  // "Aluno com Acao Judicial "
	A480GrvMens( TRB1->TRB1_NUMRA, TRB1->TRB1_CODCR, TRB1->TRB1_PERAN, TRB1->TRB1_HABAN, TRB1->TRB1_TURMA, STR0045)  // "Aluno com Acao Judicial"
	lRet := .F.
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A480GrvMens   ³ Autor ³ Marcos Cesar     ³ Data ³ 01/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava a mensagem da inconsistencia no Arquivo JBE.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A480GrvMens(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Numero do RA                                       ³±±
±±³          ³ ExpC2 : Codigo do Curso Vigente                            ³±±
±±³          ³ ExpC3 : Periodo Letivo                                     ³±±
±±³          ³ ExpC4 : Turma                                              ³±±
±±³          ³ ExpC5 : Habilitacao                                        ³±±
±±³          ³ ExpC6 : Mensagem                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico (Sigagac)                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A480GrvMens(cNumRA, cCursoVig, cPerLet, cHabili, cTurma, cMensagem)
Local aAreaJBE := JBE->( GetArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo JBE (Header da Alocacao do Aluno).           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBE->( dbSetOrder(1) ) // JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA                                                                                                 
if JBE->( dbSeek( xFilial("JBE")+cNumRA+cCursoVig+cPerLet+cHabili+cTurma ) )
	If ExistBlock("ACAtAlu1")
		U_ACAtAlu1("JBE")
	EndIf
	
	RecLock("JBE", .F.)
	JBE->JBE_MENSAG := cMensagem
	JBE->( msUnLock() )
	
	If ExistBlock("ACAtAlu2")
		U_ACAtAlu2("JBE")
	EndIf
EndIf

JBE->( RestArea( aAreaJBE ) )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC480Pre  ºAutor  ³Rafael Rodrigues    º Data ³  23/Abr/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Informa se o curso vigente passado como parametro deve gerarº±±
±±º          ³matricula direta ou pre-matricula.                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAA480                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC480Pre( cCodCur, cPerLet, cHabili )
Local lRet

lRet := Posicione("JAH", 1, xFilial("JAH")+cCodCur, "JAH_VALOR") == '1' .and. Posicione("JB5", 1, xFilial("JB5")+cCodCur+cPerLet+cHabili, "JB5_MATPAG") == '1'

if lACMSCF // permite matricula sem calendario financeiro
   lRet := Posicione("JAH", 1, xFilial("JAH")+cCodCur, "JAH_VALOR") == '1' .and. Posicione("JAR", 1, xFilial("JAR")+cCodCur+cPerLet+cHabili, "JAR_COBMAT") == '1'
else
   lRet := Posicione("JAH", 1, xFilial("JAH")+cCodCur, "JAH_VALOR") == '1' .and. Posicione("JAR", 1, xFilial("JAR")+cCodCur+cPerLet+cHabili, "JAR_COBMAT") == '1' .and. Posicione("JB5", 1, xFilial("JB5")+cCodCur+cPerLet+cHabili, "JB5_MATPAG") == '1'
endif

if !Upper(AllTrim(FunName())) == "FINA070"
    lRet := if(lACMSTUR, .T., lRet) //Verifica se o parametro que permite matricular o aluno sem vinculo de turma esta ativo
endif

//Verifica se o curso esta configurado como Forma de Pagamentos
if JAH->( FieldPos("JAH_TPPARC") ) > 0 .and. Posicione("JAH", 1, xFilial("JAH")+cCodCur, "JAH_TPPARC") == "2"
	lRet := .T.
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Rafael Rodrigues    º Data ³ 05/FEV/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza SX1 do grupo ACA480, apos melhorias realizadas na  º±±
±±º          ³rotina.                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()
Local nTam := 0    

SX1->( dbSetOrder(1) ) 
nTam:=Len(SX1->X1_GRUPO)

if SX1->( !dbSeek( Padr("ACA480",nTam)+"08" ) )
	SX1->( RecLock("SX1",.T.) )
	SX1->X1_GRUPO   := "ACA480"
	SX1->X1_ORDEM   := "08"
	SX1->X1_PERGUNT := STR0067 //"Aluno de"
	SX1->X1_VARIAVL := "mv_ch8"
	SX1->X1_TIPO    := "C"
	SX1->X1_TAMANHO := 15
	SX1->X1_DECIMAL := 0
	SX1->X1_GSC     := "G"
	SX1->X1_VAR01   := "mv_par08"
	SX1->X1_F3      := "JA2"
	SX1->( msUnlock() )
endif

if SX1->( !dbSeek( Padr("ACA480",nTam)+"09" ) )
	SX1->( RecLock("SX1",.T.) )
	SX1->X1_GRUPO   := "ACA480"
	SX1->X1_ORDEM   := "09"
	SX1->X1_PERGUNT := STR0068 //"Aluno ate"
	SX1->X1_VARIAVL := "mv_ch9"
	SX1->X1_TIPO    := "C"
	SX1->X1_TAMANHO := 15
	SX1->X1_DECIMAL := 0
	SX1->X1_GSC     := "G"
	SX1->X1_VAR01   := "mv_par09"
	SX1->X1_F3      := "JA2"
	SX1->( msUnlock() )
endif

SX6->( dbSetOrder(1) )
   
if SX6->( DbSeek("  MV_ACDTDB1") ) .AND. SX6->X6_TIPO # "D"
   SX6->( Reclock("SX6",.F.) )
   SX6->X6_TIPO := "D"
   SX6->( MsUnlock() )
endif       

if SX6->( DbSeek("  MV_ACDTDB2") ) .AND. SX6->X6_TIPO # "D"
   SX6->( Reclock("SX6",.F.) )
   SX6->X6_TIPO := "D"
   SX6->( MsUnlock() )
endif 

if SX6->( DbSeek("  MV_ACPRTUR") ) .AND. '"'$SX6->X6_CONTEUD
   SX6->( Reclock("SX6",.F.) )
   SX6->X6_CONTEUD := StrTran( SX6->X6_CONTEUD, '"', '') 
   SX6->( MsUnlock() )
endif 

//-- Criação do Parâmetro Associar Disciplina - IBTA 
//-- Fabiana Leal Pereira - 12/06/2006                                                                                                                                             
PutSx1("ACA480","10",STR0070," "," ","mv_cha" ,"N",001,0,0,"C","","",,,"mv_par10","Sim","Sim","Sim","","Nao","Nao","Nao") //Promove para todas disciplinas da grade do curso?

//Cria o grupo de pergunta da turma
PutSx1("ACA480","11","Turma de ?","¿De Grupo ?","From Class ?","mv_chb" ,"C",3,0,0,"G","","",,,"mv_par11","","","","","","","")
PutSx1("ACA480","12","Turma ate ?","¿A Grupo ?","To Class ?"  ,"mv_chc" ,"C",3,0,0,"G","","",,,"mv_par12","","","","","","","")

Return
         
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC480DisCur   ³ Autor ³ Alberto Deviciente ³ Data ³ 01/12/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o aluno tem alguma Disciplina                    ³±±
±±º          ³ com JC7_SITUAC 1 ou 6 (cursando ou exame)                    º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ nTotDisc = Total de disciplinas                              ³±±
±±³          ³ com JC7_SITUAC 1 ou 6 (cursando ou exame)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC480DisCur(cNumRA, cCursoVig, cPerLet, cHabili, cTurma)
Local nTotDisc := 0

JC7->( dbSetOrder(1) ) // JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DIASEM+JC7_HORA1                      
JC7->( dbGoTop() )
if JC7->( dbSeek( xFilial("JC7")+cNumRA+cCursoVig+cPerLet+cHabili+cTurma ) )
	while ( JC7->( !eof() ) .and. ( (xFilial("JC7")+cNumRA+cCursoVig+cPerLet+cHabili+cTurma ) == ( JC7->JC7_FILIAL+JC7->JC7_NUMRA+JC7->JC7_CODCUR+JC7->JC7_PERLET+JC7->JC7_HABILI+JC7->JC7_TURMA ) ) )
		If JC7->JC7_SITUAC == "1" .or. JC7->JC7_SITUAC == "6"
			nTotDisc ++
   		EndIf
		JC7->( dbSkip() )
	Enddo

EndIf

Return nTotDisc


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC480BolPg ºAutor  ³Wilker Valladares   º Data ³  14/07/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³O objetivo da rotina eh verificar se o aluno pagou o boleto  º±±
±±º          ³de rematricula. Para isto, a funcao devera sinalizar a rotinaº±±
±±º          ³origem que solicitou esta pesquisa, para que a mesma, faca   º±±
±±º          ³os procedimentos de atualizacao do seu vinculo na JBE        º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 : Numero do RA                                        º±±
±±º          ³ ExpC2 : Codigo do Curso Vigente                             º±±
±±º          ³ ExpC3 : Periodo Letivo                                      º±±
±±º          ³ ExpC4 : Habilitacao                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpL1 : .T. - pagou o boleto de rematricula                 º±±
±±ºRetorno   ³         .F. - nao pagou o boleto de rematricula             º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa480()						                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/        
Function AC480BolPg( cNumRa, cCodCur, cPerlet, cHabili, cAnoLet, cPeriod, lSoDP )
Local cQuery	:= ""
Local aRet		:= {}
Local cAlias	:= GetNextAlias()
Local dDataAnt	:= ctod(Space(8)) 
Local dData1	:= ctod(Space(8))
Local dData2	:= ctod(Space(8))
Local cPrefix                                                                                                        
Local lMSSQL	:= "MSSQL"$Upper(TCGetDB())							//Variaveis para tratamento de Banco de dados
Local lMySQL	:= "MYSQL"$Upper(TCGetDB())							//Variaveis para tratamento de Banco de dados
Local lNaoCic	:= JAH->( FieldPos("JAH_MANCIC") ) > 0
                    

Default lSoDP	:= .F.

If aPrefixo == nil
	aPrefixo 	:= ACPrefixo()
EndIf

if ExistBlock("ACXFUPRE")
	cPrefix  := "'"+aPrefixo[__MAT]+"', '"+ExecBlock("ACXFUPRE")+"'"
else
	cPrefix  := "'"+aPrefixo[__MAT]+"'"
endif

JAH->( dbSetOrder(1) ) // JAH_FILIAL+JAH_CODIGO                                                                                                                                           
JAH->( dbSeek( xFilial("JAH")+cCodCur ) )

cQuery := "Select Min(JCC_DATA) DATA1, Max(JCC_DATA) DATA2"
cQuery += "  from "+RetSQLName("JAR")+" JAR, "
cQuery += "       "+RetSQLName("JAH")+" JAH, "
cQuery += "       "+RetSQLName("JB5")+" JB5, "
cQuery += "       "+RetSQLName("JCC")+" JCC "
cQuery += " where JAR_FILIAL = '"+xFilial("JAR")+"' and JAR.D_E_L_E_T_ = ' '"
cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' and JAH.D_E_L_E_T_ = ' '"
cQuery += "   and JB5_FILIAL = '"+xFilial("JB5")+"' and JB5.D_E_L_E_T_ = ' '"
cQuery += "   and JCC_FILIAL = '"+xFilial("JCC")+"' and JCC.D_E_L_E_T_ = ' '"
cQuery += "   and JAH_CODIGO = JAR_CODCUR"
cQuery += "   and JB5_CODCUR = JAR_CODCUR"
cQuery += "   and JB5_PERLET = JAR_PERLET"
cQuery += "   and JB5_HABILI = JAR_HABILI"
cQuery += "   and JCC_CODFIN = JB5_CODFIN"
cQuery += "   and JCC_PARCEL = JB5_PARCEL"
cQuery += "   and JAH_CURSO  = '"+JAH->JAH_CURSO+"'"
cQuery += "   and JAH_UNIDAD = '"+JAH->JAH_UNIDAD+"'"
cQuery += "   and JAH_TURNO  = '"+JAH->JAH_TURNO+"'"
cQuery += "   and JAR_ANOLET = '"+cAnoLet+"'"
cQuery += "   and JAR_PERIOD = '"+cPeriod+"'"
cQuery += "   and JAR_PERLET = '"+cPerLet+"'"
cQuery += "   and JAR_HABILI = '"+cHabili+"'"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery ), cAlias, .F., .T. )
TCSetField( cAlias, "DATA1", "D" )
TCSetField( cAlias, "DATA2", "D" )

if (cAlias)->( !eof() )
	dData1	:= (cAlias)->DATA1
	dData2	:= (cAlias)->DATA2
endif

//Retorna a menor data do calendario financeiro no periodo anterior, para ser utilizada caso o titulo tenha sido gerado pela rotina ACAA682
dDataAnt := getData(cNumRa, cCodCur, cPerlet, cHabili, cAnoLet, cPeriod)

(cAlias)->( dbCloseArea() )
dbSelectArea("JA2")

if !Empty( dData1 )
	
	cQuery := " SELECT E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_SALDO FROM " + RetSqlName("SE1") + " SE1 "
	cQuery += "  WHERE E1_FILIAL = '"+xFilial("SE1")+"'"
	cQuery += "  AND E1_PREFIXO in ("+cPrefix+")"
	cQuery += "  AND E1_NUMRA    = '"+cNumRa + "'"
	if lNaoCic .and. Posicione("JAH", 1, xFilial("JAH")+cCodCur, "JAH_MANCIC") == "1"
		if lMSSQL .or. lMySQL
			cQuery += "  AND substring(E1_NRDOC,1,6)  = '"+alltrim(cCodCur)+"' "
		else                                       
			cQuery += "  AND substr(E1_NRDOC,1,6)  = '"+alltrim(cCodCur)+"' "
		endif 		
	else
		cQuery += "  AND E1_NRDOC   in ('"+alltrim(cCodCur+cPerlet)+"', '"+alltrim(cCodCur+cPerlet)+"*')"
		cQuery += "  AND ((E1_VENCTO between '"+dtos( dData1 )+"' and '"+dtos( dData2 )+"')" 
		cQuery += "  OR  (E1_ORIGEM = 'ACAA682' AND E1_VENCTO between '"+dtos( dDataAnt )+"' and '"+dtos( dData2 )+"'))" 		

	endif
	cQuery += "  AND D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery ), cAlias,.F., .T. )
	
	while (cAlias)->( !eof() )
	   (cAlias)->( aAdd( aRet, { E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_SALDO } ) )
	   (cAlias)->( dbSkip() )
	end
	
	(cAlias)->( dbclosearea() )
	dbSelectArea("JA2")
endif
	
Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetJBE     ºAutor  ³Rafael Rodrigues    º Data ³  14/08/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o aluno ja possui registro na JBE para o proximo º±±
±±º          ³periodo letivo                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa480()						                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetJBE( cNumRA, cCodCur, cPerLet, cHabili, cAnoLet, cPeriod )
Local cQuery	:= ""
Local cAlias	:= GetNextAlias()
Local lRet		:= .F.

cQuery := "Select Min( R_E_C_N_O_ ) REC"
cQuery += "  from "+RetSQLName("JBE")
cQuery += " where JBE_FILIAL = '"+xFilial("JBE")+"'"
cQuery += "   and JBE_NUMRA  = '"+cNumRA+"'"
cQuery += "   and JBE_ATIVO  in ('1','2','5')"
cQuery += "   and JBE_CODCUR = '"+cCodCur+"'"
cQuery += "   and JBE_PERLET = '"+cPerLet+"'"
cQuery += "   and JBE_HABILI = '"+cHabili+"'"
cQuery += "   and JBE_ANOLET = '"+cAnoLet+"'"
cQuery += "   and JBE_PERIOD = '"+cPeriod+"'"
cQuery += "   and D_E_L_E_T_ = ' '"

dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cAlias, .F., .F. )

if (cAlias)->( !eof() ) .and. !Empty( (cAlias)->REC )
	lRet := .T.
	JBE->( dbGoTo( (cAlias)->REC ) )
endif

(cAlias)->( dbCloseArea() )
dbSelectArea("JBE")

Return lRet                          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetData    ºAutor  ³Cristina S.Souza    º Data ³  26/03/2007 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a menor data (JCC_DATA) do calendario financeiro do  º±±
±±º          ³periodo letivo anterior ao atual.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa480()						                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function GetData( cNumRa, cCodCur, cPerlet, cHabili, cAnoLet, cPeriod)

Local dData  	:= ctod(Space(8))
Local cQuery	:= ""
Local cAlias	:= GetNextAlias()    

If cPerLet <> "01"
	
	cPerlet := StrZero(Val(cPerLet)-1,2)
	
	If(cPeriod == "01")
   		cAnolet := cValToChar(Val(cAnolet)-1)
   		cPeriod := "02"
    Else
		cPeriod := "01"        
	Endif
Endif

// Retornando a habilitacao do periodo anterior

JAR->(dbSetOrder(1))   // JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI
JAR->(dbSeek(xFilial("JAR") + cCodCur + cPerLet))

While JAR->JAR_FILIAL == xFilial("JAR") .And. JAR->JAR_CODCUR == cCodCur .And.;
	JAR->JAR_PERLET == cPerLet .And. JAR->(!Eof())
	
	cHabAnt := Iif(!Empty(JAR->JAR_HABILI), JAR->JAR_HABILI, "")
	
	JAR->(dbSkip())
EndDo

// Inicio da pesquisa

cQuery := "Select Min(JCC_DATA) DATA0 "
cQuery += "  from "+RetSQLName("JAR")+" JAR, "
cQuery += "       "+RetSQLName("JAH")+" JAH, "
cQuery += "       "+RetSQLName("JB5")+" JB5, "
cQuery += "       "+RetSQLName("JCC")+" JCC "
cQuery += " where JAR_FILIAL = '"+xFilial("JAR")+"' and JAR.D_E_L_E_T_ = ' '"
cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' and JAH.D_E_L_E_T_ = ' '"
cQuery += "   and JB5_FILIAL = '"+xFilial("JB5")+"' and JB5.D_E_L_E_T_ = ' '"
cQuery += "   and JCC_FILIAL = '"+xFilial("JCC")+"' and JCC.D_E_L_E_T_ = ' '"
cQuery += "   and JAH_CODIGO = JAR_CODCUR"
cQuery += "   and JB5_CODCUR = JAR_CODCUR"
cQuery += "   and JB5_PERLET = JAR_PERLET"
cQuery += "   and JB5_HABILI = JAR_HABILI"
cQuery += "   and JCC_CODFIN = JB5_CODFIN"
cQuery += "   and JCC_PARCEL = JB5_PARCEL"
cQuery += "   and JAH_CURSO  = '"+JAH->JAH_CURSO +"'"
cQuery += "   and JAH_UNIDAD = '"+JAH->JAH_UNIDAD+"'"
cQuery += "   and JAH_TURNO  = '"+JAH->JAH_TURNO +"'"
cQuery += "   and JAR_ANOLET = '"+cAnoLet+"'"
cQuery += "   and JAR_PERIOD = '"+cPeriod+"'"
cQuery += "   and JAR_PERLET = '"+cPerLet+"'"
cQuery += "   and JAR_HABILI = '"+cHabAnt+"'"

// Verificar se a habilitacao do periodo anterior existe, e se existir ela deve assumir o lugar da variavel cHabili

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery ), cAlias, .F., .T. )
TCSetField( cAlias, "DATA0", "D" )

if (cAlias)->( !eof() )
	dData	:= (cAlias)->DATA0
endif

(cAlias)->( dbCloseArea() )       
dbSelectArea("JA2")

Return dData
