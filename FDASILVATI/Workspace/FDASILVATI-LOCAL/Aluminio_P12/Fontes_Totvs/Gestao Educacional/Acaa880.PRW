#Include "Protheus.ch"
#Include "Acaa880.ch"
#INCLUDE "ACADEF.CH"

Static aPrefixo

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  Ё Acaa880  Ё Autor Ё Marcos Cesar          Ё Data Ё 18/06/03 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Matricula para os cursos de extensao.                      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Gestao Educacional.                                        Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠Ё ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     Ё╠╠
╠╠цддддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё PROGRAMADOR  Ё DATA   Ё BOPS Ё  MOTIVO DA ALTERACAO                   Ё╠╠
╠╠цддддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё              Ё        Ё      Ё                                        Ё╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function Acaa880()

Local cPerg := "ACA880"
                
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRealiza a Validacao da chave de acesso ao modulo do GE na versao 11Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ACAA999()


If aPrefixo == NIL
	aPrefixo := ACPrefixo()
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas para parametros :                       Ё
//Ё                                                              Ё
//Ё mv_par01  // Curso Padrao de                                 Ё
//Ё mv_par02  // Curso Padrao ate                                Ё
//Ё mv_par03  // Ano Letivo de                                   Ё
//Ё mv_par04  // Ano Letivo ate                                  Ё
//Ё mv_par05  // Periodo do Ano de                               Ё
//Ё mv_par06  // Periodo do Ano ate                              Ё
//Ё mv_par07  // Area de                                         Ё
//Ё mv_par08  // Area ate                                        Ё
//Ё mv_par09  // Unidade de                                      Ё
//Ё mv_par10  // Unidade ate                                     Ё
//Ё mv_par11  // Turno de                                        Ё
//Ё mv_par12  // Turno ate                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Pergunte(cPerg, .T.)
	// Filtra os registros que devem ser processados
	Processa( { || AC880Filtr() } )
	
	// Rotina para matricular os alunos
	Processa( { || AC880Matri() } )
EndIf

Return Nil

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддддддбдддддддбддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    Ё AC880Filtr    Ё Autor Ё Marcos Cesar     Ё Data Ё 07/12/02 Ё╠╠
╠╠цддддддддддедддддддддддддддадддддддаддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Faz a matricula por lote dos alunos selecionados.          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё AC880Filtr()                                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Gestao Educacional                                         Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function AC880Filtr()

Local cOrder  := ""
Local lOracle := "ORACLE" $ TCGetDB()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria Arquivo de Trabalho			       				       	  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cOrder := "CURSO, SITUACAO, ORDEM"

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Query com os alunos que tem vaga reservada no JBM.                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cQuery := "SELECT DISTINCT"
cQuery += " JAH.JAH_CODIGO CURSO, JAH.JAH_DESC DCURPAD, JA2.JA2_NUMRA NUMRA, JA2.JA2_NOME NOME, "
cQuery += " '1' SITUACAO, '1' ORDEM "
cQuery += "From " + RetSQLName("JA2")+ " JA2 , " + RetSQLName("JAH")+ " JAH, "+ RetSQLName("JAR")+ " JAR, "
cQuery += +RetSQLName("JAF")+" JAF, "  + RetSQLName("JBM")+" JBM"

cQuery += " Where "
cQuery += " JA2.JA2_FILIAL  = '" + xFilial("JA2") +"' and"
cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and"
cQuery += " JAR.JAR_FILIAL  = '" + xFilial("JAR") +"' and"
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' and"
cQuery += " JBM.JBM_FILIAL  = '" + xFilial("JBM") +"' and"

cQuery += " JAF.JAF_COD Between '" + mv_par01+ "' and '" + mv_par02 +"'"
cQuery += " and JAR.JAR_ANOLET Between '" + mv_par03+ "' and '" + mv_par04 + "'"
cQuery += " and JAR.JAR_PERIOD Between '" + mv_par05+ "' and '" + mv_par06 + "'"
cQuery += " and JAF.JAF_AREA   Between '" + mv_par07+ "' and '" + mv_par08 +"' and "

cQuery += " JAH.JAH_CURSO  = JAF.JAF_COD    and "
cQuery += " JAH.JAH_VERSAO = JAF.JAF_VERSAO and "
cQuery += " JAR.JAR_CODCUR = JAH.JAH_CODIGO and "
cQuery += " JBM.JBM_CURSO = JAH.JAH_CODIGO and "
cQuery += " JBM.JBM_TIPO = '2' and "

If lOracle
	cQuery += " Substr(JBM.JBM_CODIDE,1,15) = JA2.JA2_NUMRA  and "
Else
	cQuery += " Substring(JBM.JBM_CODIDE,1,15) = JA2.JA2_NUMRA  and "

EndIf

cQuery += " JAH.JAH_UNIDAD Between '" + mv_par09+ "' and '" + mv_par10 +"' and "
cQuery += " JAH.JAH_TURNO Between '" + mv_par11+ "' and '" + mv_par12 +"'"

cQuery += " and JBM.D_E_L_E_T_ <> '*'"
cQuery += " and JA2.D_E_L_E_T_ <> '*'"
cQuery += " and JAH.D_E_L_E_T_ <> '*'"
cQuery += " and JAR.D_E_L_E_T_ <> '*'"
cQuery += " and JAF.D_E_L_E_T_ <> '*'"


//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Query com os alunos que estao na Lista de espera.                 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cQuery += " UNION SELECT DISTINCT"
cQuery += " JAH.JAH_CODIGO CURSO, JAH.JAH_DESC DCURSO, JA2.JA2_NUMRA NUMRA, JA2.JA2_NOME NOME, "
cQuery += " '2' SITUACAO, JBB.JBB_SEQUEN ORDEM "
cQuery += "From " + RetSQLName("JA2")+ " JA2 , " + RetSQLName("JAH")+ " JAH, "+ RetSQLName("JAR")+ " JAR, "
cQuery += +RetSQLName("JAF")+" JAF, " + RetSQLName("JBB") + " JBB "

cQuery += " Where "
cQuery += " JA2.JA2_FILIAL  = '" + xFilial("JA2") +"' and"
cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and"
cQuery += " JAR.JAR_FILIAL  = '" + xFilial("JAR") +"' and"
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' and"
cQuery += " JBB.JBB_FILIAL  = '" + xFilial("JBB") +"' and"

cQuery += " JAF.JAF_COD Between '" + mv_par01+ "' and '" + mv_par02 +"'"
cQuery += " and JAR.JAR_ANOLET Between '" + mv_par03+ "' and '" + mv_par04 + "'"
cQuery += " and JAR.JAR_PERIOD Between '" + mv_par05+ "' and '" + mv_par06 + "'"
cQuery += " and JAF.JAF_AREA   Between '" + mv_par07+ "' and '" + mv_par08 +"' and "

cQuery += " JAH.JAH_CURSO  = JAF.JAF_COD    and "
cQuery += " JAH.JAH_VERSAO = JAF.JAF_VERSAO and "
cQuery += " JAR.JAR_CODCUR = JAH.JAH_CODIGO and "
cQuery += " JBB.JBB_CODCUR = JAH.JAH_CODIGO and "
cQuery += " JBB.JBB_NUMRA = JA2.JA2_NUMRA and "
cQuery += " JAH.JAH_UNIDAD Between '" + mv_par09+ "' and '" + mv_par10 +"' and "
cQuery += " JAH.JAH_TURNO Between '" + mv_par11+ "' and '" + mv_par12 +"'"

cQuery += " and JA2.D_E_L_E_T_ <> '*'"
cQuery += " and JAH.D_E_L_E_T_ <> '*'"
cQuery += " and JAR.D_E_L_E_T_ <> '*'"
cQuery += " and JAF.D_E_L_E_T_ <> '*'"
cQuery += " and JBB.D_E_L_E_T_ <> '*'"

cQuery += "	Order by "+ cOrder
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return Nil

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддддддбдддддддбддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    Ё AC880Matri    Ё Autor Ё Marcos Cesar     Ё Data Ё 07/12/02 Ё╠╠
╠╠цддддддддддедддддддддддддддадддддддаддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Faz a matricula dos alunos.                                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё AC880Matri()                                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Gestao Educacional                                         Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function AC880Matri()
Local cPath		:= __RelDir
Local cArquivo	:= 'Ac880log'
Local cExt		:= '.##R'
Local cArq		:= cPath + cArquivo + cExt
Local cRet		:= ""
Local lLog		:= .F.

TRB->(ProcRegua(LastRec()))
TRB->(dbGoTop())

While TRB->(!Eof())
	cRet := AC880Grava( TRB->NUMRA, TRB->CURSO, TRB->SITUACAO, cArq )
	
	if !Empty( cRet )
		AcaLog( cArq, cRet )
		lLog := .T.
	endif
	
	TRB->(dbSkip())
EndDo

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Mostra o Arquivo de Log, caso seja necessario.                            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lLog
	If MsgYesNo(STR0005)  // "Visualiza arquivo de Log ?"
		OurSpool(cArquivo)
	EndIf
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Apaga arquivos tempor═rios							              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectarea("TRB")
dbCloseArea()

dbSelectArea("JA2")	// depois de um dbCloseArea, sempre ative outra area para nao gerar erros na GetArea()

#IFNDEF TOP
	Ferase(cArqTmp + GetDbExtension())
	Ferase(cArqTmp + OrdBagExt())
#ENDIF

Return Nil

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддддддбдддддддбддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    Ё AC880Grava    Ё Autor Ё Marcos Cesar     Ё Data Ё 07/12/02 Ё╠╠
╠╠цддддддддддедддддддддддддддадддддддаддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Faz a matricula individual de cada aluno.                  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё A880Filtro()                                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Gestao Educacional                                         Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function AC880Grava( cNumRA, cCurso, cSituacao, cArq, lVerif, lGrJBE )
Local aDiscip	:= {}
Local cTurma	:= ""
Local lSemVaga	:= .F.
Local cRet		:= ""
Local cCodIde	:= ""
Local nElem		:= 0
Local nA		:= 0
Local cPerLet	:= "01"
Local cHabili   := Space(TamSX3("JBE_HABILI")[1])
Local lLog		:= cArq <> nil
Local lReserva  := Posicione("JAH",1, xFilial("JAH")+cCurso, "JAH_VALOR") == "1" .and. Posicione("JB5",1,xFilial("JB5")+cCurso,"JB5_MATPAG") == "1"
Local cTipCur   := ""
Local lSubtur	:= JBE->( FieldPos( "JBE_SUBTUR" ) ) > 0 
Local cSubtur	:= ""

Default cSituacao 	:= "0"
Default lGrJBE 		:= .T.
Default lVerif    := .F. // verifica apenas se existe vagas
JAH->( dbSetOrder( 1 ) )
JAH->( dbSeek( xFilial("JAH")+ cCurso ) )

lReserva := ( JAH->JAH_VALOR == "1" .And. Posicione("JB5",1,xFilial("JB5")+cCurso,"JB5_MATPAG") == "1" )
cTipCur  := JAH->JAH_TIPO
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se o aluno ja foi matriculado.                 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
JBE->(dbSetOrder(1))
if JBE->(dbSeek(xFilial("JBE") + cNumRA + cCurso))
	cRet := STR0006 + cNumRA + STR0007 + cCurso	// "O aluno "###" jА estА matriculado no Curso Vigente "
elseif cSituacao <> "1" .And. !AcaVerJAR(cCurso, cPerLet, cHabili,if( lVerif, 4, if( lReserva, 1, 6)) )
	cRet := STR0009 + cCurso  // "NЦo existe vaga disponМvel no Curso Vigente "
else
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Procura por alguma turma com disponibilidade de vagas.  Ё
	//юддддддддддддддддддддддддддддддддддддддддд дддддддддддддддды
	JBO->( dbSeek(xFilial("JBO") + cCurso + cPerLet + cHabili) )
	
	While JBO->( JBO_FILIAL+JBO_CODCUR+JBO_PERLET+JBO_HABILI ) == xFilial("JBO")+cCurso+cPerLet+cHabili .And. JBO->(!Eof())
		If AcaVerJBO(cCurso, cPerLet, JBO->JBO_HABILI, JBO->JBO_TURMA, if( lVerif, 4, if( lReserva, 1, 6)) )
			cTurma := JBO->JBO_TURMA
			Exit
		EndIf
		
		JBO->( dbSkip() )
	EndDo
	
	If Empty(cTurma)
		cRet := STR0001 + cCurso  // "NЦo existe vaga disponМvel para nenhuma turma do Curso Vigente "
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Cancela a reserva no Arquivo JAR.                       Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		AcaVerJAR(cCurso, cPerLet, cHabili, 2)
	else
		
		If cTipCur == "005"
			JBK->( dbSetOrder(1) )
			if JBK->( !dbSeek( xFilial("JBK") + cCurso + cPerLet + cTurma) )
				cRet := STR0008 + cCurso + STR0004 + cTurma  // "NЦo existe grade de aulas para o Curso Vigente "###", Turma "
				lSemVaga := .T.
			endif
		Else
			JBL->(dbSetOrder(1))
			if JBL->(dbSeek(xFilial("JBL") + cCurso + cPerLet + cHabili + cTurma))
				While !lSemVaga .and. JBL->( JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA ) == xFilial("JBL")+cCurso+cPerLet+cHabili+cTurma .And. JBL->(!Eof())
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Verifica se a disciplina ja foi processada.                     Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					nElem := Ascan(aDiscip, { |x| X[1] + X[2] + X[3] + x[4] + x[5] == JBL->JBL_CODDIS + JBL->JBL_CODLOC + JBL->JBL_CODPRE + JBL->JBL_ANDAR + JBL->JBL_CODSAL })
					
					If Empty(nElem)
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Pesquisa o Arquivo JAS.                                         Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						JAS->(dbSetOrder(2))
						JAS->(dbSeek(xFilial("JAS") + cCurso + cPerLet + cHabili + JBL->JBL_CODDIS))
						
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Realiza a matricula no Arquivo JCE quando a disciplina for obri-Ё
						//Ё gatoria e nao escolhe dia.                                      Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If JAS->JAS_TIPO == "1" .And. JAS->JAS_ESCDIA <> "1"
							If AcaVerJCE(JBL->JBL_CODCUR, JBL->JBL_PERLET, JBL->JBL_HABILI, JBL->JBL_TURMA, JBL->JBL_CODDIS, JBL->JBL_CODLOC, JBL->JBL_CODPRE, JBL->JBL_ANDAR, JBL->JBL_CODSAL, JBL->JBL_DIASEM, JBL->JBL_HORA1, JBL->JBL_HORA2, if( lVerif, 4, if( lReserva, 1, 6)) )
								Aadd(aDiscip, { JBL->JBL_CODDIS, JBL->JBL_CODLOC, JBL->JBL_CODPRE, JBL->JBL_ANDAR, JBL->JBL_CODSAL, JBL->JBL_DIASEM, JBL->JBL_HORA1, JBL->JBL_HORA2 })
							Else
								if lLog
									AcaLog( cArq, STR0002 + JBL->JBL_CODDIS + STR0003 + cCurso + STR0004 + cTurma )  // "NЦo existe vaga disponМvel na disciplina "###" do Curso Vigente "###", Turma "
								Else
									cRet := STR0002 + JBL->JBL_CODDIS + STR0003 + cCurso + STR0004 + cTurma
								endif
								
								lSemVaga := .T.
							EndIf
						EndIf
					EndIf
					
					JBL->(dbSkip())
				EndDo
			Else
				cRet := STR0008 + cCurso + STR0004 + cTurma  // "NЦo existe grade de aulas para o Curso Vigente "###", Turma "
				
				lSemVaga := .T.
			EndIf
		Endif
		
		If lSemVaga
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Cancela a matricula no Arquivo JCE.                             Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			For nA := 1 To Len(aDiscip)
				AcaVerJCE(cCurso, cPerLet, cHabili, cTurma, aDiscip[nA][1], aDiscip[nA][2], aDiscip[nA][3], aDiscip[nA][4], aDiscip[nA][5], aDiscip[nA][6], aDiscip[nA][7], aDiscip[nA][8], 5)
			Next nA
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Cancela a reserva no Arquivo JAR.                       Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			AcaVerJAR(cCurso, cPerLet, cHabili, 2)
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Cancela a matricula no Arquivo JBO.                             Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			AcaVerJBO(cCurso, cPerLet, cHabili, cTurma, 5)
			
		ElseIf !lVerif  .And. lGrJBE
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Grava o Header da Alocacao do Aluno.                                      Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			JBE->(RecLock("JBE", .T.))
			
			JBE->JBE_FILIAL := xFilial("JBE")
			JBE->JBE_NUMRA  := cNumRA
			JBE->JBE_CODCUR := cCurso
			JBE->JBE_PERLET := cPerLet
			JBE->JBE_HABILI := cHabili
			JBE->JBE_TURMA  := cTurma
			JBE->JBE_TIPO   := "1"  // 1=SИrie Normal
			JBE->JBE_ATIVO  := "1"  // 1=Sim;2=Nao
			JBE->JBE_SITUAC := "2"  // 1=Pre-matricula;2=Matricula
			JBE->JBE_DTMATR := dDataBase
			JBE->JBE_ANOLET := Posicione("JAR",1,xFilial("JAR") + cCurso + cPerLet + cHabili, "JAR_ANOLET")
			JBE->JBE_PERIOD := Posicione("JAR",1,xFilial("JAR") + cCurso + cPerLet + cHabili, "JAR_PERIOD")
			JBE->JBE_BOLETO := if( cSituacao$"12", "X", "" )
			JBE->JBE_KITMAT := "2"	// Pendente
			If JBE->( FieldPos( "JBE_ORIALU" ) ) > 0
				JBE->JBE_ORIALU := Posicione("JA2",1,xFilial("JA2") + cNumRa, "JA2_ORIALU")
			Endif
			JBE->(MsUnLock())
			
			If ExistBlock("ACAtAlu2")
				U_ACAtAlu2("JBE")
			EndIf
			
			If lSubtur
				JBL->(dbSetOrder(16))
			Else
				JBL->(dbSetOrder(1))
			Endif
			JBL->(dbSeek(xFilial("JBL") + cCurso + cPerLet + cHabili + cTurma))
			
			If lSubtur
	            cSubTur	:= JBL->JBL_SUBTUR 
			Endif		
			While JBL->( JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA ) == xFilial("JBL")+cCurso+cPerLet+cHabili+cTurma;
				 .And. iif(lSubtur,cSubtur == JBL->JBL_SUBTUR,.T.) .AND. JBL->(!Eof()) 
				JAS->(dbSetOrder(2))
				JAS->(dbSeek(xFilial("JAS") + cCurso + cPerLet + cHabili + JBL->JBL_CODDIS))
				
				If JAS->JAS_TIPO == "1" .And. JAS->JAS_ESCDIA <> "1"
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Grava os Itens da Alocacao do Aluno.                                      Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					JC7->(RecLock("JC7", .T.))
					
					JC7->JC7_FILIAL := xFilial("JC7")
					JC7->JC7_NUMRA  := JBE->JBE_NUMRA
					JC7->JC7_CODCUR := JBE->JBE_CODCUR
					JC7->JC7_PERLET := JBE->JBE_PERLET
					JC7->JC7_HABILI := JBE->JBE_HABILI
					JC7->JC7_TURMA  := JBE->JBE_TURMA
					JC7->JC7_SITDIS := "010"
					JC7->JC7_SITUAC := "1"
					JC7->JC7_DIASEM := JBL->JBL_DIASEM
					JC7->JC7_HORA1  := JBL->JBL_HORA1
					JC7->JC7_HORA2  := JBL->JBL_HORA2
					JC7->JC7_DISCIP := JBL->JBL_CODDIS
					JC7->JC7_CODPRF := JBL->JBL_MATPRF
					JC7->JC7_CODLOC := JBL->JBL_CODLOC
					JC7->JC7_CODPRE := JBL->JBL_CODPRE
					JC7->JC7_ANDAR  := JBL->JBL_ANDAR
					JC7->JC7_CODSAL := JBL->JBL_CODSAL
					JC7->JC7_CODHOR := JBL->JBL_CODHOR
					JC7->JC7_CODPR2 := JBL->JBL_MATPR2
					JC7->JC7_CODPR3 := JBL->JBL_MATPR3
					JC7->JC7_CODPR4 := JBL->JBL_MATPR4
					JC7->JC7_CODPR5 := JBL->JBL_MATPR5
					JC7->JC7_CODPR6 := JBL->JBL_MATPR6
					JC7->JC7_CODPR7 := JBL->JBL_MATPR7
					JC7->JC7_CODPR8 := JBL->JBL_MATPR8
					
					MsUnLock()
				EndIf
				
				JBL->(dbSkip())
			EndDo
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Exclui a reserva no Arquivo JBM (Movimentacao de Reservas) ou a Ё
			//Ё Lista de Espera no Arquivo JBB.                                 Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If cSituacao == "1"
				cCodIde := cNumRA + Space(TamSX3("JBM_CODIDE")[1] - Len(cNumRA))
				
				JBM->(dbSetOrder(2))
				JBM->(dbSeek(xFilial("JBM") + cCodIde + "2" + cCurso))
				
				If JBM->(Found())
					JBM->(RecLock("JBM", .F.))
					JBM->(dbDelete())
					JBM->(MsUnLock())
				EndIf
			ElseIf cSituacao == "2"
				JBB->(dbSetOrder(3))
				JBB->(dbSeek(xFilial("JBB") + cNumRA + cCurso))
				
				If JBB->(Found())
					JBB->(RecLock("JBB", .F.))
					JBB->(dbDelete())
					JBB->(MsUnLock())
				EndIf
			EndIf
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Altera o status do aluno, transformando-o de Provisorio em Efetivo.   Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			JA2->(dbSetOrder(1))
			JA2->(dbSeek(xFilial("JA2") + cNumRA))
			If ExistBlock("ACAtAlu1")
				U_ACAtAlu1("JA2")
			EndIf
			
			JA2->(RecLock("JA2", .F.))
			
			JA2->JA2_STATUS := "1"  // 1=Efetivo
			
			JA2->(MsUnLock())
			
			If ExistBlock("ACAtAlu2")
				U_ACAtAlu2("JA2")
			EndIf
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁAtualiza o E1_NRDOC do titulo de matricula com o periodo letivo do     Ё
			//Ёaluno, para que a amarracao deste titulo com o curso fique transparenteЁ
			//Ёpara o resto do sistema                                                Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			if !Empty( JBE->JBE_BOLETO )
				SE1->( dbSetOrder(9) )	//E1_FILIAL+E1_NRDOC+E1_PREFIXO+E1_CLIENTE+E1_LOJA
				if SE1->( dbSeek( xFilial("SE1")+PadR(cCurso, TamSX3("E1_NRDOC")[1])+aPrefixo[__MAT]+JA2->JA2_CLIENT+JA2->JA2_LOJA ) )
					RecLock( "SE1", .F. )
					SE1->E1_NRDOC := cCurso+cPerLet+cHabili
					SE1->( msUnlock() )
				endif
			endif
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Efetiva a reserva do aluno no Arquivo JAR.                      Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If lReserva
				AcaVerJAR(cCurso, cPerLet, cHabili,  3)
			Endif
		EndIf
	endif
endif

Return cRet
