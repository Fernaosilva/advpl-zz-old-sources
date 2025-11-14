#Include "Acar680.ch" 
#include "PROTHEUS.CH"


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  Ё Acar680  Ё Autor Ё Marcos Cesar          Ё Data Ё 23/07/02 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Relatorio IQCD (Indice de Qualificacao do Corpo Docente).  Ё╠╠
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
Function Acar680()

Local aSemTit       := {}
Local aTotProfessor := {}
Local cDesc1        := OemtoAnsi(STR0002)
Local cDesc2        := OemtoAnsi(STR0003)
Local cDesc3        := " "
Local cString       := "JBK"
Local cTamanho      := "P"

Private aCampos   := {} 
Private aReturn   := { OemtoAnsi(STR0004), 1, OemtoAnsi(STR0005), 2, 2, 1, "", 1 }
Private cPerg     := "ACR680"
Private cArqTmp   := ""
Private cArqTm1   := ""
Private m_pag     := 1
Private nLastKey  := 0
Private nomeprog  := "ACAR680"
Private titulo    := OemtoAnsi(STR0001)
Private wnrel     := "ACAR680"
Private lTabJH3   := TCCanOpen(RetSqlName('JH3'))	            // Valida Existencia da Tabela JH3 - Cad. de Professores
//Private cTitProf  := IIF( lTabJH3, "JH3_CODTIT", "RA_CODTIT" ) // Utiliza Titulo dependendo da Existencia do JH3

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRealiza a Validacao da chave de acesso ao modulo do GE na versao 11Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ACAA999()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё mv_par01 : Unidade de                                        Ё
//Ё mv_par02 : Unidade ate                                       Ё
//Ё mv_par03 : Area de                                           Ё
//Ё mv_par04 : Area ate                                          Ё
//Ё mv_par05 : Curso Vigente de                                  Ё
//Ё mv_par06 : Curso Vigente ate                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.,,,,cTamanho)

If nLastKey == 27
	Set Filter To

	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To

	Return
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chamada da rotina de processamento.                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Processa( { || Acr680Proc(@aSemTit, @aTotProfessor) })

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chamada da rotina de impressao.                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
RptStatus( { || Acr680Imp(aSemTit, aTotProfessor, cTamanho) })

Return Nil

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    Ё Acr680Proc Ё Autor Ё Marcos Cesar        Ё Data Ё 24/10/01 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Processamento dos dados.                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё Acr680Proc(ExpA1, ExpA2)                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ ExpA1 : Array para armazenar o total de professores sem ti-Ё╠╠
╠╠Ё          Ё         tulacao.                                           Ё╠╠
╠╠Ё          Ё ExpA2 : Array para armazenar o total de professores.       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Acar680                                                    Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддбддддддбдддддддддд╢╠╠
╠╠ЁRevis└o   Ё                                          Ё Data Ё          Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддаддддддадддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Acr680Proc(aSemTit, aTotProfessor)

Local cQuery       := ""
Local cMatPrf      := ""
Local cUnidade     := ""
Local cArea        := ""
Local cDescUnidade := ""
Local cDescArea    := ""
Local cDescCurso   := ""
Local cCurPad      := ""
Local cVersao      := ""
Local cDescPad     := ""

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria Arquivo de Trabalho.                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Aadd(aCampos, { "TRB_UNIDAD", "C", TamSX3("JAH_UNIDAD")[1], 0 })
Aadd(aCampos, { "TRB_DUNID" , "C", TamSX3("JAH_DUNID")[1] , 0 })
Aadd(aCampos, { "TRB_AREA"  , "C", TamSX3("JAF_AREA")[1]  , 0 })
Aadd(aCampos, { "TRB_DAREA" , "C", TamSX3("JAF_DAREA")[1] , 0 })
Aadd(aCampos, { "TRB_CURSO" , "C", TamSX3("JAH_CODIGO")[1], 0 })
Aadd(aCampos, { "TRB_DCURSO", "C", TamSX3("JAH_DESC")[1]  , 0 })
Aadd(aCampos, { "TRB_CODTIT", "C", 2                      , 0 })
Aadd(aCampos, { "TRB_TOTPRF", "N", 5                      , 0 })
Aadd(aCampos, { "TRB_TOTHOR", "N", 8                      , 2 })
Aadd(aCampos, { "TRB_CURPAD", "C", TamSX3("JAF_COD")[1]   , 0 })
Aadd(aCampos, { "TRB_VERSAO", "C", TamSX3("JAF_VERSAO")[1], 0 })
Aadd(aCampos, { "TRB_DCURPA", "C", TamSX3("JAF_DESC")[1]  , 0 })

cArqTmp := CriaTrab(aCampos,.T.)
dbUseArea( .T.,,cArqTmp, "TRB", .F., .F. )

IndRegua("TRB",cArqTmp,"TRB_UNIDAD + TRB_AREA + TRB_CURPAD + TRB_VERSAO + TRB_CURSO + TRB_CODTIT",,,OemtoAnsi(STR0006))

cAliasTmp := "SQJ"

cQuery := "SELECT " 
cQuery += "JBL.JBL_MATPRF, JBL.JBL_CODCUR, JBL.JBL_HORA1 , "
cQuery += "JBL.JBL_HORA2 , JBL.JBL_FILIAL, JAH.JAH_UNIDAD, "
cQuery += "JAH.JAH_DESC  , JA3.JA3_DESLOC, JAF.JAF_AREA  , "
cQuery += "JAG.JAG_DESC  , JAF.JAF_COD   , JAF.JAF_VERSAO, "
cQuery += "JAF.JAF_DESC "

cQuery += "From  " + RetSQLName("JBL") + " JBL, " + RetSQLName("JAH") + " JAH, " + RetSQLName("JA3") + " JA3, " + RetSQLName("JAF") + " JAF, " + RetSQLName("JAG") + " JAG, " + RetSQLName("JAR") + " JAR"
cQuery += " Where"
cQuery += " JAF.JAF_COD    Between '" + mv_par05 + "' And '" + mv_par06 + "' And"
cQuery += " JAH.JAH_UNIDAD Between '" + mv_par01 + "' And '" + mv_par02 + "' And"
cQuery += " JAH.JAH_TURNO  Between '" + mv_par07 + "' And '" + mv_par08 + "' And"
cQuery += " JAF.JAF_AREA   Between '" + mv_par03 + "' And '" + mv_par04 + "' And"
cQuery += " JAR.JAR_ANOLET Between '" + mv_par09 + "' And '" + mv_par10 + "' And"
cQuery += " JAR.JAR_PERIOD Between '" + mv_par11 + "' And '" + mv_par12 + "' And"

cQuery += " JAH.JAH_CODIGO = JBL.JBL_CODCUR And"
cQuery += " JAR.JAR_CODCUR = JBL.JBL_CODCUR And"
cQuery += " JAR.JAR_PERLET = JBL.JBL_PERLET And"
cQuery += " JAR.JAR_HABILI = JBL.JBL_HABILI And"
cQuery += " JBL.JBL_MATPRF <> '      ' And"
cQuery += " JAH.JAH_CURSO  = JAF.JAF_COD And"
cQuery += " JAH.JAH_VERSAO = JAF.JAF_VERSAO And"
cQuery += " JAH.JAH_UNIDAD = JA3.JA3_CODLOC And"
cQuery += " JAF.JAF_AREA   = JAG.JAG_CODIGO And"
cQuery += " JBL.JBL_FILIAL = '" + xFilial("JBL") + "' And"
cQuery += " JAH.JAH_FILIAL = '" + xFilial("JAH") + "' And"
cQuery += " JA3.JA3_FILIAL = '" + xFilial("JA3") + "' And"
cQuery += " JAF.JAF_FILIAL = '" + xFilial("JAF") + "' And"
cQuery += " JAG.JAG_FILIAL = '" + xFilial("JAG") + "' And"
cQuery += " JAR.JAR_FILIAL = '" + xFilial("JAR") + "' And"
cQuery += " JBL.D_E_L_E_T_ <> '*' And"
cQuery += " JAH.D_E_L_E_T_ <> '*' And"
cQuery += " JA3.D_E_L_E_T_ <> '*' And"
cQuery += " JAF.D_E_L_E_T_ <> '*' And"
cQuery += " JAR.D_E_L_E_T_ <> '*' And"
cQuery += " JAG.D_E_L_E_T_ <> '*'"
cQuery += " Order by JBL.JBL_MATPRF"
cQuery := ChangeQuery(cQuery)                                     

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQJ", .F., .T.)

dbSelectArea(cAliasTmp)
ProcRegua(LastRec())
dbGoTop()

While !Eof()
	cMatPrf := (cAliasTmp)->JBL_MATPRF

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pesquisa o Arquivo SRA (Funcionarios) ou JH3 (Professores).     Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	if Empty( ACNomeProf( cMatPrf, IIF( lTabJH3, "JH3_CODTIT", "RA_CODTIT" ) ) )
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Atualiza o array de Professores com titulacao nao cadastrada.   Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nElem := Ascan(aSemTit, { |x| x[1] == (cAliasTmp)->JBL_CODCUR .And. x[2] == cMatPrf })

		If Empty(nElem)
			Aadd(aSemTit, { (cAliasTmp)->JBL_CODCUR, cMatPrf, 0 })

			nElem := Len(aSemTit)
		EndIf

		aSemTit[nElem][3] := aSemTit[nElem][3] + SubtHoras(dDataBase, (cAliasTmp)->JBL_HORA1, dDataBase, (cAliasTmp)->JBL_HORA2)

		dbSelectArea(cAliasTmp)
		dbSkip()

		Loop
	EndIf

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Quebra por Matricula do Professor.                              Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea(cAliasTmp)

	While (cAliasTmp)->JBL_FILIAL == xFilial() .And.;
			(cAliasTmp)->JBL_MATPRF == cMatPrf   .And. !Eof()
		IncProc()

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Atualiza o array com o Total de Professores.                    Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nElem := Ascan(aTotProfessor, { |x| x[1] == (cAliasTmp)->JBL_CODCUR .And. x[2] == cMatPrf })

		If Empty(nElem)
			Aadd(aTotProfessor, { (cAliasTmp)->JBL_CODCUR, cMatPrf, SubtHoras(dDataBase, (cAliasTmp)->JBL_HORA1, dDataBase, (cAliasTmp)->JBL_HORA2) })
		Else
			aTotProfessor[nElem][3] := aTotProfessor[nElem][3] + SubtHoras(dDataBase, (cAliasTmp)->JBL_HORA1, dDataBase, (cAliasTmp)->JBL_HORA2)
		EndIf

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Obtem a descricao dos Filtros.                               Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cUnidade     := SQJ->JAH_UNIDAD
		cDescUnidade := SQJ->JA3_DESLOC
		cArea        := SQJ->JAF_AREA
		cDescArea    := SQJ->JAG_DESC
		cDescCurso   := SQJ->JAH_DESC
		cCurPad      := SQJ->JAF_COD
		cVersao      := SQJ->JAF_VERSAO
		cDescPad     := SQJ->JAF_DESC

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Grava o Arquivo de Trabalho.                                 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		dbSelectArea("TRB")
		dbSeek(cUnidade + cArea + cCurPad + cVersao + (cAliasTmp)->JBL_CODCUR + IIF( lTabJH3, JH3->JH3_CODTIT, SRA->RA_CODTIT ) )

		If Found()
			RecLock("TRB", .F.)
		Else
			RecLock("TRB", .T.)

			TRB->TRB_UNIDAD := cUnidade
			TRB->TRB_DUNID  := cDescUnidade
			TRB->TRB_AREA   := cArea
			TRB->TRB_DAREA  := cDescArea
			TRB->TRB_CURSO  := (cAliasTmp)->JBL_CODCUR
			TRB->TRB_DCURSO := cDescCurso
			TRB->TRB_CODTIT := IIF( lTabJH3, JH3->JH3_CODTIT, SRA->RA_CODTIT )
			TRB->TRB_CURPAD := cCurPad
			TRB->TRB_VERSAO := cVersao
			TRB->TRB_DCURPA := cDescPad
		EndIf

		TRB->TRB_TOTPRF := TRB->TRB_TOTPRF + Iif(Empty(nElem), 1, 0)
		TRB->TRB_TOTHOR := TRB->TRB_TOTHOR + SubtHoras(dDataBase, (cAliasTmp)->JBL_HORA1, dDataBase, (cAliasTmp)->JBL_HORA2)

		MsUnlock() 

		dbSelectArea(cAliasTmp)
		dbSkip()
	EndDo

	dbSelectArea(cAliasTmp)
EndDo

Return Nil

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммм╩╠╠
╠╠╨Programa  Ё Acr680Imp  ╨ Autor Ё Marcos Cesar       ╨ Data Ё 23/07/02  ╨╠╠
╠╠лммммммммммьммммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммм╧╠╠
╠╠╨Descricao Ё Impressao do Relatorio.                                    ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Sintaxe   Ё Acr680Imp(ExpA1, ExpA2, ExpC1)                             ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨ParametrosЁ ExpA1 : Array com o total de professores sem titulacao.    ╨╠╠
╠╠╨          Ё ExpA2 : Array com o Total de Professores.                  ╨╠╠
╠╠╨          Ё ExpC1 : Tamanho do relatorio.                              ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Retorno   Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё Acar680                                                    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Acr680Imp(aSemTit, aTotProfessor, cTamanho)

Local aConcIQCD        := {}
Local aConcIDCD        := {}
Local aPercIAT         := {}
Local cUnidade         := ""
Local cArea            := ""
Local cCurso           := ""
Local cCurPad          := ""
Local cVersao          := ""
Local cTitulacao       := ""
Local cConcIQCD        := ""
Local cConcIDCD        := ""
Local nA               := 0
Local nPercTotal       := 0
Local nPercIAT         := 0
Local nSemTitQtd       := 0
Local nSemTitHoras     := 0
Local nPercIQCD        := 0
Local nPercIDCD        := 0
Local nTotGraduado     := 0
Local nTotDoutor       := 0
Local nTotMestrado     := 0
Local nTotEspecialista := 0
Local nTempoInt        := 0
Local nTempoParc       := 0
Local nHorista         := 0
Local nPercInt         := 0
Local nPercParc        := 0
Local nPercHorista     := 0
Local lAcaLogo         := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa os codigos de caracter Comprimido/Normal da impressora.Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local nTipo := Iif(aReturn[4] == 1, 15, 18)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Armazena no array o conteudo da tabela de conceitos do IQCD.      Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SX5")
dbSeek(xFilial() + "FM")

While SX5->X5_FILIAL == xFilial() .And.;
		SX5->X5_TABELA == "FM"      .And. !Eof()
	Aadd(aConcIQCD, { AllTrim(SX5->X5_CHAVE), AllTrim(SX5->X5_DESCRI) })

	dbSkip()
EndDo

Asort(aConcIQCD,,, { |x,y| x[1] > y[1] })

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Armazena no array o conteudo da tabela de conceitos do IDCD.      Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SX5")
dbSeek(xFilial() + "FO")

While SX5->X5_FILIAL == xFilial() .And.;
		SX5->X5_TABELA == "FO"      .And. !Eof()
	Aadd(aConcIDCD, { AllTrim(SX5->X5_CHAVE), AllTrim(SX5->X5_DESCRI) })

	dbSkip()
EndDo

Asort(aConcIDCD,,, { |x,y| x[1] > y[1] })

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Armazena no array o conteudo da tabela de Percentual de IAT do IQCD. Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SX5")
dbSeek(xFilial() + "FN")

While SX5->X5_FILIAL == xFilial() .And.;
		SX5->X5_TABELA == "FN"      .And. !Eof()
	Aadd(aPercIAT, { AllTrim(SX5->X5_CHAVE), Val(AllTrim(SX5->X5_DESCRI)) })

	dbSkip()
EndDo

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Contadores de linha e pagina.                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cabec1 := ""
cabec2 := ""

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Lay-out do relatorio IQCD.                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
// 0         1         2         3         4         5         6         7         8         9        10        11        12        13
// 0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
// Titulacao                         Quantidade      IAT   % do Total   Total Horas

// xx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx      9.999   999,99       999,99     99.999,99

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Lay-out do relatorio IDCD.                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
// 0         1         2         3         4         5         6         7         8         9        10        11        12        13
// 0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
//                                  Horas
// Regime                         Semanais  Quantidade  % do Total

// xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx xxxxxxxx      999         999,99

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Le o Arquivo de Trabalho para impressao do IQCD (Indice de   Ё
//Ё Qualificacao do Corpo Docente).                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("TRB")
dbGoTop()
SetRegua(LastRec())

While !Eof()
	cUnidade      := TRB->TRB_UNIDAD
	cArea         := TRB->TRB_AREA
	cCurPad       := TRB->TRB_CURPAD
	cVersao       := TRB->TRB_VERSAO
	cCurso        := TRB->TRB_CURSO
	li            := 80
	nGeralProf    := 0
	nGeralPerc    := 0
	nGeralHoras   := 0
	nSemTitQtd    := 0
	nSemTitHoras  := 0
	nTempoInt     := 0
	nTempoParc    := 0
	nHorista      := 0
	nTotProfessor := 0

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Soma a quantidade de professores no Curso.                   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Aeval(aTotProfessor, { |x| nTotProfessor := nTotProfessor + Iif(x[1] == cCurso, 1, 0) })

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Quebra por Unidade + Area + Curso.                           Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("TRB")

	While TRB->TRB_UNIDAD == cUnidade .And.;
			TRB->TRB_AREA   == cArea    .And.;
			TRB->TRB_CURPAD == cCurPad  .And.;
			TRB->TRB_VERSAO == cVersao  .And.;
			TRB->TRB_CURSO  == cCurso   .And. !Eof()
		IncRegua()

		cTitulacao := TRB->TRB_CODTIT
		nPercIAT   := aPercIAT[ Ascan(aPercIAT, { |x| x[1] == cTitulacao }) ][2]

		If li > 55
			If lAcaLogo
				Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,nTipo,,,U_ACALogo(TRB->TRB_UNIDAD))
			Else
				Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,nTipo)
			EndIf

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Impressao dos dados dos parametros.                          Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			@ li,000 PSAY OemtoAnsi(STR0008)  // "Instituicao         : "
			@ li,022 PSAY TRB->TRB_UNIDAD + " - " + TRB->TRB_DUNID
			li++

			@ li,000 PSAY OemtoAnsi(STR0009)  // "Area                : "
			@ li,022 PSAY TRB->TRB_AREA + " - " + TRB->TRB_DAREA
			li++

			@ li,000 PSAY OemtoAnsi(STR0026)  // "Curso Padrao/Versao : "
			@ li,022 PSAY TRB->TRB_CURPAD + "/" + TRB->TRB_VERSAO + " - " + TRB->TRB_DCURPA
			li++

			@ li,000 PSAY OemtoAnsi(STR0010)  // "Curso Vigente       : "
			@ li,022 PSAY TRB->TRB_CURSO + " - " + TRB->TRB_DCURSO
			li := li + 2

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Cabecalho do Relatorio de IQCD.                              Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			@ li,000 PSAY __PrtThinLine()
			li++

			@ li,020 PSAY OemtoAnsi(STR0011)  // "IQCD (Indice de Qualificacao do Corpo Docente)"
			li++

			@ li,000 PSAY __PrtThinLine()
			li++

			@ li,030 PSAY OemtoAnsi(STR0012)  // "Relatorio Sintetico"
			li := li + 2

			@ li,000 PSAY OemtoAnsi(STR0007)  // "Titulacao                         Quantidade    % IAT   % do Total   Total Horas"
			li := li + 2
		EndIf

		nPercTotal := (TRB->TRB_TOTPRF / nTotProfessor) * 100

		@ li,000 PSAY cTitulacao + " " + Left(Tabela("FF", cTitulacao, .F.), 30)
		@ li,039 PSAY TRB->TRB_TOTPRF Picture "@E 9,999"
		@ li,047 PSAY nPercIAT        Picture "@E 999.99"
		@ li,060 PSAY nPercTotal      Picture "@E 999.99"
		@ li,071 PSAY TRB->TRB_TOTHOR Picture "@E 99,999.99"
		li++

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Variaveis de totalizacao.                                    Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nGeralProf  := nGeralProf  + TRB->TRB_TOTPRF
		nGeralPerc  := nGeralPerc  + nPercTotal
		nGeralHoras := nGeralHoras + TRB->TRB_TOTHOR

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Atualiza as variaveis relativas ao calculo do % de IQCD.     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nTotGraduado     := Iif(cTitulacao == "01", TRB->TRB_TOTPRF, nTotGraduado)
		nTotEspecialista := Iif(cTitulacao == "02", TRB->TRB_TOTPRF, nTotEspecialista)
		nTotDoutor       := Iif(cTitulacao == "03", TRB->TRB_TOTPRF, nTotDoutor)
		nTotMestrado     := Iif(cTitulacao == "04", TRB->TRB_TOTPRF, nTotMestrado)

		dbSelectArea("TRB")
		dbSkip()
	EndDo

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Impressao do Total Geral.                                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ li,000 PSAY OemtoAnsi(STR0013)  // "Geral"
	@ li,039 PSAY nGeralProf  Picture "@E 9,999"
	@ li,050 PSAY "-"
	@ li,060 PSAY nGeralPerc  Picture "@E 999.99"
	@ li,071 PSAY nGeralHoras Picture "@E 99,999.99"
	li++    

	@ li,000 PSAY __PrtThinLine()
	li := li + 2

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Soma o numero de professores com a titulacao nao cadastrada eЁ
	//Ё o total de horas.                                            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Aeval(aSemTit, { |x| nSemTitQtd   := nSemTitQtd   + Iif(x[1] == cCurso,    1, 0) })
	Aeval(aSemTit, { |x| nSemTitHoras := nSemTitHoras + Iif(x[1] == cCurso, x[3], 0) })

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Impressao dos Professores com Titulacao nao Cadastrada.      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ li,000 PSAY __PrtThinLine()
	li++

	@ li,020 PSAY OemtoAnsi(STR0014)  // "Professores com Titulacao nao Cadastrada"
	li := li + 2

	@ li,020 PSAY OemtoAnsi(STR0015)  // "Quantidade                Total de Horas"
	li := li + 2

	@ li,025 PSAY nSemTitQtd   Picture "@E 9,999"
	@ li,051 PSAY nSemTitHoras Picture "@E 99,999.99"
	li++

	@ li,000 PSAY __PrtThinLine()
	li := li + 2

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Calcula o percentual de IQCD.                                Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nPercIQCD := (0 * nTotGraduado) + (1 * nTotEspecialista) + (2 * nTotMestrado) + (3 * nTotDoutor)
	nPercIQCD := nPercIQCD / 7

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Calcula o Conceito do IQCD.                                  Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nA := 1 To Len(aConcIQCD)
		If AllTrim(Transform(nPercIQCD, "999.99")) >= aConcIQCD[nA][1]
			cConcIQCD := aConcIQCD[nA][2]
			
			Exit
		EndIf
	Next nA

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Impressao do percentual e do Conceito de IQCD.               Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ li,000 PSAY __PrtThinLine()
	li++

	@ li,010 PSAY OemtoAnsi(STR0016)  // "IQCD : "
	@ li,017 PSAY nPercIQCD Picture "@E 999.99"
	@ li,030 PSAY OemtoAnsi(STR0017)  // "Conceito : "
	@ li,041 PSAY cConcIQCD
	li++

	@ li,000 PSAY __PrtThinLine()
	li := li + 2

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Impressao do Cabecalho do Relatorio de IDCD.                 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If li > 55
		If lAcaLogo
			Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,nTipo,,,U_ACALogo(cUnidade))
		Else
			Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,nTipo)
		EndIf
	EndIf

	@ li,000 PSAY __PrtThinLine()
	li++

	@ li,020 PSAY OemtoAnsi(STR0018)  // "IDCD (Indice de Dedicacao do Corpo Docente)"
	li++

	@ li,000 PSAY __PrtThinLine()
	li++

	@ li,030 PSAY OemtoAnsi(STR0012)  // "Relatorio Sintetico"
	li := li + 2

	@ li,000 PSAY OemtoAnsi(STR0019)  // "                                 Horas"
	li++

	@ li,000 PSAY OemtoAnsi(STR0020)  // "Regime                         Semanais  Quantidade  % do Total"
	li := li + 2

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Soma a quantidade de professores de acordo com o regime.     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Aeval(aTotProfessor, { |x| nTempoInt  := nTempoInt  + Iif(x[1] == cCurso .And. x[3] >= 40                , 1, 0) })
	Aeval(aTotProfessor, { |x| nTempoParc := nTempoParc + Iif(x[1] == cCurso .And. x[3] >= 20 .And. x[3] < 40, 1, 0) })
	Aeval(aTotProfessor, { |x| nHorista   := nHorista   + Iif(x[1] == cCurso .And. x[3] <= 19                , 1, 0) })
	Aeval(aSemTit      , { |x| nTempoInt  := nTempoInt  + Iif(x[1] == cCurso .And. x[3] >= 40                , 1, 0) })
	Aeval(aSemTit      , { |x| nTempoParc := nTempoParc + Iif(x[1] == cCurso .And. x[3] >= 20 .And. x[3] < 40, 1, 0) })
	Aeval(aSemTit      , { |x| nHorista   := nHorista   + Iif(x[1] == cCurso .And. x[3] <= 19                , 1, 0) })

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Variavel com o total de professores, inclusive os sem titulacao. Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nTotProfessor := nTempoInt + nTempoParc + nHorista

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Calcula o percentual de cada Regime sobre o total de professores. Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nPercInt     := ( nTempoInt  / nTotProfessor ) * 100
	nPercParc    := ( nTempoParc / nTotProfessor ) * 100
	nPercHorista := ( nHorista   / nTotProfessor ) * 100

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Impressao do IDCD (Indice de Dedicacao do Corpo Docente).    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ li,000 PSAY OemToAnsi(STR0021)  // "Tempo Integral"
	@ li,034 PSAY "40"
	@ li,045 PSAY nTempoInt Picture "999"
	@ li,057 PSAY nPercInt  Picture "@E 999.99"
	li++

	@ li,000 PSAY OemToAnsi(STR0022)  // "Tempo Parcial"
	@ li,034 PSAY "20"
	@ li,045 PSAY nTempoParc Picture "999"
	@ li,057 PSAY nPercParc  Picture "@E 999.99"
	li++

	@ li,000 PSAY OemToAnsi(STR0023)  // "Horista"
	@ li,032 PSAY "0 - 19"
	@ li,045 PSAY nHorista     Picture "999"
	@ li,057 PSAY nPercHorista Picture "@E 999.99"
	li++

	@ li,000 PSAY OemToAnsi(STR0024)  // "Total"
	@ li,035 PSAY "-"
	@ li,045 PSAY nTotProfessor Picture "999"
	@ li,057 PSAY nPercInt + nPercParc + nPercHorista Picture "@E 999.99"
	li++

	@ li,000 PSAY __PrtThinLine()
	li := li + 2

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Calcula o percentual de IDCD.                                Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nPercIDCD := (3 * nTempoInt) + (2 * nTempoParc) + (1 * nHorista)
	nPercIDCD := nPercIDCD / (nTempoInt + nTempoParc + nHorista)

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Calcula o Conceito do IDCD.                                  Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nA := 1 To Len(aConcIDCD)
		If AllTrim(Transform(nPercIDCD, "999.99")) >= aConcIDCD[nA][1]
			cConcIDCD := aConcIDCD[nA][2]

			Exit
		EndIf
	Next nA

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Impressao do percentual e do Conceito de IDCD.               Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ li,000 PSAY __PrtThinLine()
	li++

	@ li,010 PSAY OemtoAnsi(STR0025)  // "IDCD : "
	@ li,017 PSAY nPercIDCD Picture "@E 999.99"
	@ li,030 PSAY OemtoAnsi(STR0017)  // "Conceito : "
	@ li,041 PSAY cConcIDCD
	li++

	@ li,000 PSAY __PrtThinLine()
	li := li + 2

	dbSelectArea("TRB")
EndDo

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
EndIf

MS_FLUSH()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Apaga os arquivos temporarios.                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SQJ")
dbCloseArea()
dbSelectarea("TRB")
dbCloseArea()

Return Nil

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    Ё Acr680Filtro Ё Autor Ё Marcos Cesar      Ё Data Ё 23/07/02 Ё╠╠
╠╠цддддддддддеддддддддддддддадддддддадддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Filtra o curso vigente atraves da Area de Conhecimento.    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё ExpL1 := Acr680Filtro()                                    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё ExpL1 = .T. (Condicao Ok) ou .F.                           Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Modulo Academico (Sigagac)                                 Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function Acr680Filtro()

Local aAreaAnt := GetArea()
Local lRet     := .F.

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pesquisa o Arquivo JAH (Header do Curso Vigente).               Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("JAH")
dbSetOrder(1)
MsSeek(xFilial() + JBL->JBL_CODCUR)

If Found() .And. JAH->JAH_UNIDAD >= mv_par01 .And. JAH->JAH_UNIDAD <= mv_par02 .And.;
						JAH->JAH_CURSO >= mv_par05 .And. JAH->JAH_CURSO  <= mv_par06 .And.;
						JAH->JAH_TURNO >= mv_par07 .And. JAH->JAH_TURNO  <= mv_par08
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pesquisa o Arquivo JAR (Curso Vigente x Periodo Letivo).        Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("JAR")
	dbSetOrder(1)
	MsSeek(xFilial() + JBL->JBL_CODCUR + JBL->JBL_PERLET + JBL->JBL_HABILI)

	If Found() .And.  JAR->JAR_ANOLET >= mv_par09 .And. JAR->JAR_ANOLET <= mv_par10 .And.;
							JAR->JAR_PERIOD >= mv_par11 .And. JAR->JAR_PERIOD <= mv_par12
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Pesquisa o Arquivo JAF (Header do Curso Padrao).                Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		dbSelectArea("JAF")
		dbSetOrder(1)
		MsSeek(xFilial() + JAH->JAH_CURSO + JAH->JAH_VERSAO)

		lRet := Iif(Found() .And. JAF->JAF_AREA >= mv_par03 .And. JAF->JAF_AREA <= mv_par04, .T., .F.)
	EndIf
EndIf

RestArea(aAreaAnt)

Return lRet
