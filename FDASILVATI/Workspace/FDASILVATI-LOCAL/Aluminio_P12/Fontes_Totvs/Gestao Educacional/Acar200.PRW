#include "Acar200.ch"
#include "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR200	³ Autor ³ Priscila Arruda Prado ³ Data ³ 07/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a listagem de presenca dos alunos.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Priscila Prado³26/10/02³------³Impressao do logo, conforme a unidade   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACAR200(cNomArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private _cArqTmp  := ""
Private cString   := "JA2"
Private aOrd	  := ""
Private nLastKey  := 0
Private m_pag     := 1
Private wnrel	  := cNomArq
Private cDesc1	  := STR0002 //"Emite a lista de presenca dos alunos "
Private cDesc2	  := ""
Private cDesc3    := ""
Private aReturn   := { STR0003, 1,STR0004, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg     := "ACR200"
Private cOrder    := ""
Private nomeprog  := "ACAR200"
Private _cTamanho := "G"
Private titulo    := STR0001 //"Lista de Presenca"
Private lWeb	  := IsBlind()
Private lMVCham   := GetMV( "MV_ACNCHAM" )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

          
//Ajuste Dicionario de Dados
AjustaSx()

wnrel := Iif(wnrel == nil,"ACAR200",wnrel)

If !lWeb // Se não estiver chamando em Job (Sem utilizar objetos de janela)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ mv_par01 Curso Padrao de ?    ³
	//³ mv_par02 Curso Padrao ate ?   ³
	//³ mv_par03 Periodo Letivo de ?  ³
	//³ mv_par04 Periodo Letivo ate ? ³
	//³ mv_par05 Turno de ?           ³
	//³ mv_par06 Turno ate ?   	      ³
	//³ mv_par07 Disciplina de ?      ³
	//³ mv_par08 Disciplina ate ?     ³
	//³ mv_par05 Turno de ?           ³
	//³ mv_par06 Turno ate ?   	      ³
	//³ mv_par09 Professor de  ?      ³
	//³ mv_par10 Professor ate  ?     ³
	//³ mv_par11 Ano Letivo de ?      ³
	//³ mv_par12 Ano Letivo ate ?     ³
	//³ mv_par13 Periodo do Ano de ?  ³
	//³ mv_par14 Periodo do Ano ate ? ³
	//³ mv_par15 Turma de ?           ³
	//³ mv_par16 Turma ate ?    	  ³
	//³ mv_par17 Area de ?            ³
	//³ mv_par18 Area ate ?   	      ³
	//³ mv_par19 Dia da Semana de ?   ³
	//³ mv_par20 Dia da Semana ate ?  ³
	//³ mv_par21 Unidade de ?         ³
	//³ mv_par22 Unidade ate ?        ³
	//³ mv_par23 Status do Aluno:     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte(cPerg,.F.)

Else
	// forca a geracao do relatorio em disco, conforme indicacao do Fernandes
	__AIMPRESS[1]:=1
Endif

// Forcar a variavel para NIL, invertendo processamento na Setprint
__cInternet := NIL

SetPrintEnv(1)

//                  1       2        3     4       5      6      7      8   9    10  11        12  13   14 15 16   17
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,_cTamanho, ,.f., , ,lWeb, .T. )

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString,,lWeb)

If nLastKey == 27
	Set Filter To
	Return
EndIf

// Chamada da rotina de armazenamento de dados...
If !lweb
	Processa({|| ACATRB200() })
Else
	ACATRB200()
Endif

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB200³ Autor ³ Priscila Arruda Prado ³ Data ³ 07/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ Especifico Academico              				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³								            ³ Data ³  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION ACATRB200()

Local cQuery     :=""
Local nDiaInicio := Iif(Empty(mv_par19)                     , 1, Val(mv_par19))
Local nDiaFim    := Iif(Empty(mv_par20) .or. upper(mv_par20) == "Z", 7, Val(mv_par20))
Local lEnd       := .F.

cOrder := "LOC, PREDIO, ANDAR, SALA, DIASEM, AREA, TURNO, ANOLET, PERIODO, CURSO, SERIE, HABILI, TURMA, DISCIPL, PROF, CHAMADA, NOME, MATRICU, CURSOF, SERIEF, HABILIF "

cQuery := "SELECT DISTINCT "
if lMVCham
	cQuery += " JBE_CHAMAD  CHAMADA, "
else
	cQuery += " 'ZZZ'  CHAMADA, "
endif
cQuery += " JA2_NUMRA   RA, "
cQuery += " JC7_SITDIS  SITUACAO, "
cQuery += " JC7_CODCUR  CURSO, "
cQuery += " JC7_DISCIP  DISCIPL, "
cQuery += " JC7_CODPRF  PROF, "
cQuery += " JAH_TURNO   TURNO, "
cQuery += " JA2_NOME    NOME, "
cQuery += " JAH_DESC    DCURSO, "
cQuery += " JAE_DESC    DESCDISC, "
cQuery += " JC7_TURMA   TURMA, "
cQuery += " JC7_CODLOC  LOC, "
cQuery += " JA3_DESLOC  DESLOC, "
cQuery += " JC7_CODPRE  PREDIO, "
cQuery += " JC7_PERLET  SERIE, "
cQuery += " JC7_HABILI  HABILI, "
cQuery += " JC7_ANDAR   ANDAR, "
cQuery += " JC7_CODSAL  SALA, "
cQuery += " JAF_AREA    AREA, "
cQuery += " JAR_ANOLET  ANOLET, "
cQuery += " JAR_PERIOD  PERIODO, "
cQuery += " JC7_SITUAC  SITALUNO, "
cQuery += " JC7_DIASEM  DIASEM, "
cQuery += " JC7_OUTCUR  OUTCUR, "
cQuery += " JC7_OUTPER  OUTPER, "
cQuery += " JC7_OUTHAB  OUTHAB, "
cQuery += " JAH_UNIDAD  UNIDADE, "
cQuery += " JBE_SITUAC  MATRICU, "
cQuery += " JC7_CODCUR  CURSOF, "
cQuery += " JC7_PERLET  SERIEF, "
cQuery += " JC7_HABILI  HABILIF "

cQuery += "FROM "
cQuery += "	" + RetSQLName("JC7") + " JC7, "
cQuery += "	" + RetSQLName("JA3") + " JA3, "
cQuery += "	" + RetSQLName("JA2") + " JA2, "
cQuery += "	" + RetSQLName("JAF") + " JAF, "
cQuery += "	" + RetSQLName("JAE") + " JAE, "
cQuery += "	" + RetSQLName("JAH") + " JAH, "
cQuery += "	" + RetSQLName("JAR") + " JAR, "
cQuery += "	" + RetSQLName("JBE") + " JBE "

cQuery += "WHERE "
cQuery += "	JC7_FILIAL  = '" + xFilial("JC7") +"' and "
cQuery += " JA3_FILIAL  = '" + xFilial("JA3") +"' and "
cQuery += " JA2_FILIAL  = '" + xFilial("JA2") +"' and "
cQuery += " JAF_FILIAL  = '" + xFilial("JAF") +"' and "
cQuery += " JAE_FILIAL  = '" + xFilial("JAE") +"' and "
cQuery += " JAH_FILIAL  = '" + xFilial("JAH") +"' and "
cQuery += " JAR_FILIAL  = '" + xFilial("JAR") +"' and "
cQuery += " JBE_FILIAL  = '" + xFilial("JBE") +"' "

cQuery += " and JBE_NUMRA  = JA2_NUMRA "
cQuery += " and JA2_NUMRA  = JC7_NUMRA "
cQuery += " and JBE_NUMRA  = JC7_NUMRA "

cQuery += " and JAF_COD    Between '" + mv_par01+ "' and '" + mv_par02 + "'"
cQuery += " and JAH_CURSO  Between '" + mv_par01+ "' and '" + mv_par02 + "'"
cQuery += " and JAH_CURSO  = JAF_COD"
cQuery += " and JAH_VERSAO = JAF_VERSAO"

cQuery += " and JAR_CODCUR = JAH_CODIGO"
cQuery += " and JBE_CODCUR = JAH_CODIGO"
cQuery += " and JC7_CODCUR = JAH_CODIGO"
cQuery += " and JBE_CODCUR = JC7_CODCUR"
cQuery += " and JBE_CODCUR = JAR_CODCUR"
cQuery += " and JC7_CODCUR = JAR_CODCUR"

cQuery += " and JBE_PERLET Between '" + mv_par03+ "' and '" + mv_par04 + "'"
cQuery += " and JC7_PERLET Between '" + mv_par03+ "' and '" + mv_par04 + "'"
cQuery += " and JAR_PERLET Between '" + mv_par03+ "' and '" + mv_par04 + "'"
cQuery += " and JC7_PERLET = JBE_PERLET"
cQuery += " and JC7_PERLET = JAR_PERLET"
cQuery += " and JC7_HABILI = JBE_HABILI"
cQuery += " and JBE_PERLET = JAR_PERLET"
cQuery += " and JBE_HABILI = JAR_HABILI"

cQuery += " and JBE_TURMA  Between '" + mv_par15+ "' and '" + mv_par16 + "'"
cQuery += " and JC7_TURMA  Between '" + mv_par15+ "' and '" + mv_par16 + "'"
cQuery += " and JC7_TURMA  = JBE_TURMA"

cQuery += " and JC7_DISCIP Between '" + mv_par07+ "' and '" + mv_par08 + "'"
cQuery += " and JAE_CODIGO Between '" + mv_par07+ "' and '" + mv_par08 + "'"
cQuery += " and JC7_DISCIP = JAE_CODIGO "

cQuery += " and JAH_TURNO  Between '" + mv_par05+ "' and '" + mv_par06 + "'"
cQuery += " and JC7_CODPRF Between '" + mv_par09+ "' and '" + mv_par10 + "'"
cQuery += " and JAF_AREA   Between '" + mv_par17+ "' and '" + mv_par18 + "'"
cQuery += " and JAR_ANOLET Between '" + mv_par11+ "' and '" + mv_par12 + "'"
cQuery += " and JAR_PERIOD Between '" + mv_par13+ "' and '" + mv_par14 + "'"
cQuery += " and JAH_UNIDAD Between '" + mv_par21+ "' and '" + mv_par22 + "'"
cQuery += " and JC7_CODLOC Between '" + mv_par21+ "' and '" + mv_par22 + "'"
cQuery += " and JA3_CODLOC Between '" + mv_par21+ "' and '" + mv_par22 + "'"
cQuery += " and JC7_DIASEM Between '" + Str(nDiaInicio,1) + "' and '" + Str(nDiaFim,1) + "'"

//Contempla somente alunos ativos ou todos os alunos
if mv_par23 == 1 
	cQuery += " and JC7_SITUAC not in ('7','8','9','A')"						// 7=Trancado, 8=Dispensado, 9=Cancelado, A=A Cursar
	cQuery += " and JBE_ATIVO in ('1','2','5') "                				//1=Ativo Sim, 5=Formado
else
	cQuery += " and JC7_SITUAC not in ('A')"                                    // A= A Cursar  
	cQuery += " and JBE_ATIVO in ('1','2','5', '7', '4', '3', 'B') "			// 1=Ativo, 2=Inativo, 5=Formado, 7=Desistência, 4=Trancado
endif 

cQuery += " and (JC7_OUTCUR = '"+Space(TamSX3("JC7_OUTCUR")[1])+"'"
cQuery += "  or  JC7_OUTCUR = JAH_CODIGO)"        

cQuery += " and (JC7_OUTPER = '"+Space(TamSX3("JC7_OUTPER")[1])+"'"
cQuery += "  or  JC7_OUTPER Between '" + mv_par03+ "' and '" + mv_par04 + "')"         

cQuery += " and (JC7_OUTHAB = '"+Space(TamSX3("JC7_OUTHAB")[1])+"'"
cQuery += "  or  JC7_OUTHAB = JBE_HABILI)"

cQuery += " and (JC7_OUTTUR = '"+Space(TamSX3("JC7_OUTTUR")[1])+"'"
cQuery += "  or  JC7_OUTTUR Between '" + mv_par15+ "' and '" + mv_par16 + "')"

cQuery += " and JC7_CODLOC = JA3_CODLOC "

cQuery += " and JC7.D_E_L_E_T_ <> '*'"
cQuery += " and JA3.D_E_L_E_T_ <> '*'"
cQuery += " and JA2.D_E_L_E_T_ <> '*'"
cQuery += " and JAE.D_E_L_E_T_ <> '*'"
cQuery += " and JAH.D_E_L_E_T_ <> '*'"
cQuery += " and JAR.D_E_L_E_T_ <> '*'"
cQuery += " and JBE.D_E_L_E_T_ <> '*'"
cQuery += " and JAF.D_E_L_E_T_ <> '*'"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sub Select complementar para pegar os alunos referentes a outros cursos. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cQuery += " UNION "

cQuery += "SELECT DISTINCT "
if lMVCham
	cQuery += " JBE_CHAMAD  CHAMADA, "
else
	cQuery += " 'ZZZ'  CHAMADA, "
endif
cQuery += " JA2_NUMRA   RA, "
cQuery += " JC7_SITDIS  SITUACAO, "
cQuery += " JC7_OUTCUR  CURSO, "
cQuery += " JC7_DISCIP  DISCIPL, "
cQuery += " JC7_CODPRF  PROF, "
cQuery += " JAH_TURNO   TURNO, "
cQuery += " JA2_NOME    NOME, "
cQuery += " JAH_DESC    DCURSO, "
cQuery += " JAE_DESC    DESCDISC, "
cQuery += " JC7_OUTTUR  TURMA, "
cQuery += " JC7_CODLOC  LOC, "
cQuery += " JA3_DESLOC  DESLOC, "
cQuery += " JC7_CODPRE  PREDIO, "
cQuery += " JC7_OUTPER  SERIE, "
cQuery += " JC7_OUTHAB  HABILI, "
cQuery += " JC7_ANDAR   ANDAR, "
cQuery += " JC7_CODSAL  SALA, "
cQuery += " JAF_AREA    AREA, "
cQuery += " JAR_ANOLET  ANOLET, "
cQuery += " JAR_PERIOD  PERIODO, "
cQuery += " JC7_SITUAC  SITALUNO, "
cQuery += " JC7_DIASEM  DIASEM, "
cQuery += " JC7_OUTCUR  OUTCUR, "
cQuery += " JC7_OUTPER  OUTPER, "
cQuery += " JC7_OUTHAB  OUTHAB, "
cQuery += " JAH_UNIDAD  UNIDADE, "
cQuery += " JBE_SITUAC  MATRICU, "
cQuery += " JC7_CODCUR  CURSOF, "
cQuery += " JC7_PERLET  SERIEF, "
cQuery += " JC7_HABILI  HABILIF "
                        

cQuery += "FROM "
cQuery += "	" + RetSQLName("JC7") + " JC7, "
cQuery += "	" + RetSQLName("JA3") + " JA3, "
cQuery += "	" + RetSQLName("JA2") + " JA2, "
cQuery += "	" + RetSQLName("JAF") + " JAF, "
cQuery += "	" + RetSQLName("JAE") + " JAE, "
cQuery += "	" + RetSQLName("JAH") + " JAH, "
cQuery += "	" + RetSQLName("JBE") + " JBE, "
cQuery += "	" + RetSQLName("JAR") + " JAR "

cQuery += "WHERE "
cQuery += "	JC7_FILIAL  = '" + xFilial("JC7") +"' and "
cQuery += " JA3_FILIAL  = '" + xFilial("JA3") +"' and "
cQuery += " JA2_FILIAL  = '" + xFilial("JA2") +"' and "
cQuery += " JAF_FILIAL  = '" + xFilial("JAF") +"' and "
cQuery += " JAE_FILIAL  = '" + xFilial("JAE") +"' and "
cQuery += " JAH_FILIAL  = '" + xFilial("JAH") +"' and "
cQuery += " JAR_FILIAL  = '" + xFilial("JAR") +"' and "
cQuery += " JBE_FILIAL  = '" + xFilial("JBE") +"' "

cQuery += " and JBE_NUMRA  = JA2_NUMRA "
cQuery += " and JA2_NUMRA  = JC7_NUMRA "
cQuery += " and JBE_NUMRA  = JC7_NUMRA "

cQuery += " and JAF_COD    Between '" + mv_par01+ "' and '" + mv_par02 + "'"
cQuery += " and JAF_AREA   Between '" + mv_par17+ "' and '" + mv_par18 + "'"
cQuery += " and JAH_CURSO  Between '" + mv_par01+ "' and '" + mv_par02 + "'"
cQuery += " and JAH_CURSO  = JAF_COD"
cQuery += " and JAH_VERSAO = JAF_VERSAO"

cQuery += " and JAR_CODCUR = JAH_CODIGO"
cQuery += " and JC7_OUTCUR = JAH_CODIGO"
cQuery += " and JBE_CODCUR = JC7_CODCUR"
cQuery += " and JC7_OUTCUR = JAR_CODCUR"
cQuery += " and JBE_PERLET = JC7_PERLET"
cQuery += " and JBE_HABILI = JC7_HABILI"

cQuery += " and JAR_PERLET Between '" + mv_par03+ "' and '" + mv_par04 + "'"
cQuery += " and JC7_OUTPER Between '" + mv_par03+ "' and '" + mv_par04 + "'"
cQuery += " and JC7_OUTPER = JAR_PERLET"
cQuery += " and JC7_OUTHAB = JAR_HABILI"

cQuery += " and JC7_OUTTUR Between '" + mv_par15+ "' and '" + mv_par16 + "'"
cQuery += " and JC7_TURMA  = JBE_TURMA"

cQuery += " and JC7_DISCIP Between '" + mv_par07+ "' and '" + mv_par08 + "'"
cQuery += " and JAE_CODIGO Between '" + mv_par07+ "' and '" + mv_par08 + "'"

cQuery += " and JC7_DISCIP = JAE.JAE_CODIGO "

cQuery += " and JAH_TURNO  Between '" + mv_par05+ "' and '" + mv_par06 + "'"
cQuery += " and JC7_CODPRF Between '" + mv_par09+ "' and '" + mv_par10 + "'"
cQuery += " and JAR_ANOLET Between '" + mv_par11+ "' and '" + mv_par12 + "'"
cQuery += " and JAR_PERIOD Between '" + mv_par13+ "' and '" + mv_par14 + "'"
cQuery += " and JAH_UNIDAD Between '" + mv_par21+ "' and '" + mv_par22 + "'"
cQuery += " and JC7_CODLOC Between '" + mv_par21+ "' and '" + mv_par22 + "'"
cQuery += " and JA3_CODLOC Between '" + mv_par21+ "' and '" + mv_par22 + "'"
cQuery += " and JC7_DIASEM Between '" + Str(nDiaInicio,1) + "' and '" + Str(nDiaFim,1) + "'"
//Contempla somente alunos ativos ou todos os alunos
if mv_par23 == 1   
	cQuery += " and JC7_SITUAC not in ('7','8','9','A')"				// 7=Trancado, 8=Dispensado, 9=Cancelado, A=A Cursar
	cQuery += " and JBE_ATIVO in ('1','2','5') "                		// 1=Ativo, 5=Formado
else
	cQuery += " and JC7_SITUAC not in ('A')"                            // A=A Cursar
	cQuery += " and JBE_ATIVO in ('1','2','3','4','5', '7', 'B') "		// 1=Ativo, 2=Inativo, 5=Formado
endif

cQuery += " and JC7_CODLOC = JA3_CODLOC "

cQuery += " and JC7.D_E_L_E_T_ <> '*'"
cQuery += " and JA3.D_E_L_E_T_ <> '*'"
cQuery += " and JA2.D_E_L_E_T_ <> '*'"
cQuery += " and JAE.D_E_L_E_T_ <> '*'"
cQuery += " and JAH.D_E_L_E_T_ <> '*'"
cQuery += " and JBE.D_E_L_E_T_ <> '*'"
cQuery += " and JAF.D_E_L_E_T_ <> '*'"
cQuery += " and JAR.D_E_L_E_T_ <> '*'"

cQuery += "ORDER BY "+ cOrder

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

If !lweb
	// Chamada da rotina de impressao do relat¢rio...
	RptStatus( { |lEnd| ProcRel200(@lEnd,wnrel,cString) }, Titulo)
Else
	ProcRel200(@lEnd,wnrel,cString)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	If !lWeb
		OurSpool(wnrel)
	Endif
Endif

MS_FLUSH()

TRB->( dbCloseArea() )
dbSelectArea("JA2")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL200³ Autor ³ Priscila Arruda Prado ³ Data ³ 07/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ PADRAO												      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL200(lEnd,wnrel,cString)
Local nTipo	     := 0
Local cLocal     := ""
Local cPredio    := ""
Local cSala      := ""
Local cAndar     := ""
Local cCurso     := ""
Local cDiaSemana := ""
Local cDiscip    := ""
Local cTurma     := ""
Local cTurno     := ""
Local cAno		 := ""
Local cArea		 := ""
Local cPeriod	 := ""
Local cSerie	 := ""
Local cHabilitacao := ""
Local nContS     := 0     //Contador de registros
Local nX, nY     := 0     //Variavel auxiliar para exibir o contador de candidatos por sala
Local lRegimeDom := .F.
Local cNome      := ""
Local nCol01     := 0
Local nCol02     := 0
Local cFooter01  := &(AllTrim(GetMv("MV_ACLP01")))
Local cFooter02  := &(AllTrim(GetMv("MV_ACLP02")))
Local nTamRel    := Iif(_cTamanho == "G", 220, Iif(_cTamanho == "P", 80, 132)) / 2
Local aSX3Box    := {}
Local cFolderName:= ""
Local nCount
Local lAcaLogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
Local cNomeProf  := ""
Local cLegenda
Local cSitDis
Local aSitDis    := {}
Local aLegenda   := {}
Local cProf      := ""
Local lNumCham
local aAlunos    := {}

aAdd( aSitDis, {"001", STR0042} )	//"A - Adaptação"
aAdd( aSitDis, {"002", STR0043} )	//"D - Dependência"
aAdd( aSitDis, {"006", STR0044} )	//"U - Tutoria" - T eh confundido com TRANCADO pelos professores.
aAdd( aSitDis, {"010", STR0045} )	//"M - Matriculado"
aAdd( aSitDis, {"004", STR0047} )    //"T - Trancado"
aAdd( aSitDis, {"008", STR0048} )    //"F - Transferido"
aAdd( aSitDis, {"009", STR0049} )    //"C - Cancelado"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a coluna inicial para a impressao do Rodape no relatorio.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nCol01 := Iif(Empty(cFooter01), 0, nTamRel - ( Len(cFooter01) / 2 ))
nCol02 := Iif(Empty(cFooter02), 0, nTamRel - ( Len(cFooter02) / 2 ))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li := 80
cabec1 := " "
cabec2 := " "
cabec3 := " "
*****      XX XXXXXX X 99/99/99 99/99/99 XXXXXXXXXXXXXXXXXX 99999999999,99 99999999999,99 99999999999,99	    XXXXXXXXXXXXXXXXXXXXXXXXXX
*****	   0	   1		 2		   3		 4		   5		 6		   7		 8		   9		10	  11	12		  13		14	  15	16		  17		18	  19	20		  21		20
*****	   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("TRB")
DbGoTop()
count to nCount
DbGoTop()
If !lWeb
	SetRegua(nCount)
Endif

While !Eof()
	If !lWeb
		IncRegua()
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Somente considera alunos matriculados ou pre-matriculados ³
	//³ cujo curso usado como OUTCUR for especial de ferias.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If 	( TRB->MATRICU == "2") .or.; // 2=Matriculado, 1=Pre-matriculado
		( TRB->MATRICU == "1" .and. AcFerias(TRB->CURSOF, TRB->SERIEF, TRB->HABILIF, TRB->OUTCUR, TRB->OUTPER, TRB->OUTHAB ) )

		If lEnd
			@Prow()+1,001 PSAY STR0041		
			Exit
		EndIf

		If aScan( aAlunos, { |x| x == TRB->( LOC+DIASEM+AREA+TURNO+ANOLET+PERIODO+CURSO+SERIE+HABILI+TURMA+DISCIPL+PROF+RA )}) == 0
			aAdd( aAlunos, TRB->( LOC+DIASEM+AREA+TURNO+ANOLET+PERIODO+CURSO+SERIE+HABILI+TURMA+DISCIPL+PROF+RA ) )
		Else
			TRB->(Dbskip())	
			loop
		Endif
		
		If  li > 50 .or. cLocal+cDiaSemana+cArea+cTurno+cAno+cPeriod+cCurso+cSerie+cHabilitacao+cTurma+cDiscip+cProf <> TRB->( LOC+DIASEM+AREA+TURNO+ANOLET+PERIODO+CURSO+SERIE+HABILI+TURMA+DISCIPL+PROF )
			if ! li > 50
				nContS     := 0
			endif

			If nX == 1
			
				//
				// Monta a legenda para esta pagina

				//
				cLegenda := STR0021	//"SIT.: "
				aSort( aLegenda )
				
				for nY := 1 to len( aLegenda )
					if aScan( aSitDis, {|x| x[1] == aLegenda[nY]} ) > 0
						cLegenda += aSitDis[ aScan( aSitDis, {|x| x[1] == aLegenda[nY]} ),2] + " / "
					endif
				next nY
				
				cLegenda := left( cLegenda, len( cLegenda ) - 3 )
				
				aLegenda := {}
				   
				li+=2
				@li,000 PSAY __PrtThinLine()
				li++
				@ li,000 PSAY cLegenda
				li++

				@li,000 PSAY __PrtThinLine()
				
				If !Empty(cFooter01) .Or. !Empty(cFooter02)
					If li > 60
						Titulo  := STR0001 + AllTrim(SM0->M0_NOME) + " - " + TRB->DESLOC  //"Lista de Presenca"
						NewHead := STR0001 + AllTrim(SM0->M0_NOME) + " - " + TRB->DESLOC  //"Lista de Presenca"
						If lACALogo
							Cabec(Titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
						Else
							Cabec(Titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
						Endif
						li := 06
					EndIf
					
					li := li + 2
					@li++,000 PSAY __PrtThinLine()
					@li++,nCol01 PSAY cFooter01
					@li++,nCol02 PSAY cFooter02
					@li++,000 PSAY __PrtThinLine()
				EndIf
				
				li := 57
			Endif
			
			If li > 50
				Titulo  := STR0001 + AllTrim(SM0->M0_NOME) + " - " + TRB->DESLOC // "Lista de Presenca"
				NewHead := STR0001 + AllTrim(SM0->M0_NOME) + " - " + TRB->DESLOC // "Lista de Presenca"
				aSx3Box     := RetSx3Box( Posicione("SX3", 2, "JBL_DIASEM", "X3CBox()" ),,, 1 )
				cFolderName := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->DIASEM } )][3] ))
				cFolderName := cFolderName + Iif(TRB->DIASEM $ "17", "", STR0030)
				
				cNomeProf := AcNomeProf(TRB->PROF)
				
				If lACALogo
					Cabec(Titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
				Else
					Cabec(Titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
				Endif
				
				lNumCham := lMVCham .and. AC890Gera( TRB->CURSO, TRB->SERIE, TRB->HABILI ,TRB->TURMA, .T., .F. )
				
				li := 06
				@ li++,0 PSAY Space(1)
				@ li,000 PSAY Left( STR0013 + Alltrim( TRB->CURSO ) + " - " + Alltrim( TRB->DCURSO ), 78 ) //"Curso:         "
				@ li,080 PSAY STR0016 + Alltrim( TRB->DISCIPL ) + " - " + Alltrim( TRB->DESCDISC ) 		 //"Disciplina:"
				li++
				
				@ li,000 PSAY Left( STR0014 + TRB->SERIE + " / " + TRB->TURMA, 38 )						 //"Periodo letivo / Turma: "
				@ li,040 PSAY Left( STR0015 + Tabela("F5",TRB->TURNO,.F.), 38 )							 //"Turno: "
				@ li,080 PSAY Left( STR0017 + Alltrim( TRB->PROF ) + " - " + Alltrim( if(!Empty(cNomeProf), cNomeProf, STR0027) ), 58 )  // "Professor: "###"Sem professor definido"
				@ li,140 PSAY STR0031 + cFolderName  														 //"DIA DA SEMANA:"
				li++
				If !Empty(TRB->HABILI)
					@ li,000 PSAY STR0046 + TRB->HABILI + " " + Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC")  // "Habilitação:"
					li++
				EndIf
				
				@ li,000 PSAY STR0029 + TRB->ANOLET + "/" + TRB->PERIODO   //"Ano/Periodo:   "
				@ li,080 PSAY STR0018 + TRB->PREDIO 						//"Predio:        "
				@ li,108 PSAY STR0019 + TRB->ANDAR 							//"Andar: "
				@ li,120 PSAY STR0020 + TRB->SALA 							//"Sala:  "
				li++
				
				@ li,000 PSAY STR0028 + Alltrim( TRB->AREA ) + " - " + Alltrim( Posicione("JAG",1,xFilial() + TRB->AREA,"JAG_DESC") )//"Area:"
				li+=2
				
				@ li,000 PSAY STR0039 //"                                                                                          DATA                        DATA                        DATA                    DATA                      DATA"
				li+=2
	
				@ li,000 PSAY STR0022 //" N      RA               NOME DO ALUNO                                              SIT"
				li++
				@li,000 PSAY __PrtThinLine()
				li+=2
			Endif
		
			cLocal     := TRB->LOC
			cPredio    := TRB->PREDIO
			cAndar     := TRB->ANDAR
			cSala      := TRB->SALA
			
			cDiaSemana	:= TRB->DIASEM
			cDiscip		:= TRB->DISCIPL
			cProf		:= TRB->PROF
			cTurma		:= TRB->TURMA
			cTurno		:= TRB->TURNO
			cCurso		:= TRB->CURSO
			cAno		:= TRB->ANOLET
			cArea		:= TRB->AREA
			cPeriod		:= TRB->PERIODO
			cSerie		:= TRB->SERIE
			cHabilitacao:= TRB->HABILI
			
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o aluno esta em Regime Domiciliar.               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lRegimeDom := AcaRegiDom(TRB->RA, Date())
		cNome      := AllTrim(TRB->NOME) + Iif(lRegimeDom, STR0040, "")
		cSitDis    := if( aScan( aSitDis, {|x| x[1] == TRB->SITUACAO} ) > 0, Left( aSitDis[aScan( aSitDis, {|x| x[1] == TRB->SITUACAO} ),2],1 ), " " )
		if aScan( aLegenda, TRB->SITUACAO ) == 0
			aAdd( aLegenda, TRB->SITUACAO )
		endif
		
		nContS++
		
		if lNumCham
			@ li,000 PSAY Posicione("JBE",1,xFilial("JBE")+TRB->(RA+CURSO+SERIE+HABILI+TURMA),"JBE_CHAMAD") Picture "999"
		else
			@ li,000 PSAY Substr(StrZero(nContS,3,0),1,3) Picture "999"
		endif
		@ li,005 PSAY TRB->RA
		@ li,024 PSAY Substr(cNome,1,60)
		@ li,084 PSAY cSitDis
		@ li,089 PSAY REPLICATE("-",12)
		@ li,102 PSAY REPLICATE("-",12)
		@ li,116 PSAY REPLICATE("-",12)
		@ li,129 PSAY REPLICATE("-",12)
		@ li,142 PSAY REPLICATE("-",12)
		@ li,155 PSAY REPLICATE("-",12)
		@ li,168 PSAY REPLICATE("-",12)
		@ li,181 PSAY REPLICATE("-",12)
		@ li,195 PSAY REPLICATE("-",12)
		@ li,208 PSAY REPLICATE("-",12)
		
		li+=2
		nX := 1

	EndIf
			
	TRB->(Dbskip())
	
Enddo

if li <> 80
	//
	// Monta a legenda para a ultima pagina
	//
	cLegenda := STR0021	//"SIT.: "
	aSort( aLegenda )
	
	for nY := 1 to len( aLegenda )
		if aScan( aSitDis, {|x| x[1] == aLegenda[nY]} ) > 0
			cLegenda += aSitDis[ aScan( aSitDis, {|x| x[1] == aLegenda[nY]} ),2] + " / "
		endif
	next nY

	cLegenda := left( cLegenda, len( cLegenda ) - 3 )
	
	li+=2
	@li,000 PSAY __PrtThinLine()
	li++
	@ li,000 PSAY cLegenda
	li++
	@li,000 PSAY __PrtThinLine()
endif

If !Empty(cFooter01) .Or. !Empty(cFooter02)
	If li > 60
		Titulo := STR0001+ AllTrim(SM0->M0_NOME) + " - " + Alltrim(SM0->M0_FILIAL)  //"Lista de Presenca"
		If lACALogo
			Cabec(Titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
		Else
			Cabec(Titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
		Endif
		
		li := 06
	EndIf
	
	li := li + 2
	@li++,000    PSAY __PrtThinLine()
	@li++,nCol01 PSAY cFooter01
	@li++,nCol02 PSAY cFooter02
	@li++,000    PSAY __PrtThinLine()
EndIf

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³AcaRegiDom º Autor ³ Marcos Cesar       º Data ³ 08/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Verifica se existe Regime Domiciliar para o aluno.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico - Academico                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ExpL1 := AcaRegiDom(ExpC1, ExpD1)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 : RA do Aluno                                        º±±
±±º          ³ ExpD1 : Data                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ .T. (Com Regime Domiciliar) ou .F. (Sem Regime Domiciliar) º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcaRegiDom(cNumRA, dData)

Local aAreaAnt   := GetArea()
Local lRegimeDom := .F.

dbSelectArea("JCM")
dbSetOrder(1)
dbSeek(xFilial() + cNumRA)

While JCM->JCM_FILIAL == xFilial() .And.;
	JCM->JCM_NUMRA  == cNumRA    .And. !Eof()
	lRegimeDom := Iif(dData >= JCM->JCM_DATA1 .And. dData <= JCM->JCM_DATA2, .T., lRegimeDom)
	
	dbSelectArea("JCM")
	dbSkip()
EndDo

RestArea(aAreaAnt)

Return lRegimeDom

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ Acr200DiaSem º Autor ³ Marcos Cesar    º Data ³ 28/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Consistencia do dia da semana de/ate informado no SX1.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ExpL1 := Acr200DiaSem(ExpC1)                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 : 1 = Dia da Semana de / 2 = Dia da Semana ate       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ .T. (Ok) ou .F. (Nao Ok)                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Acr200DiaSem(cPergunta)

Local aAreaAnt := GetArea()
Local lRet     := .F.

If (cPergunta == "1" .And. mv_par19 $ "1234567 ") .Or.;
	(cPergunta == "2" .And. mv_par20 $ "1234567Z" .And. mv_par20 >= mv_par19)
	lRet := .T.
EndIf

RestArea(aAreaAnt)

Return lRet        


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Cesar A. Bianchi    º Data ³  02/18/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza o Ajuste dos dicionarios de dados                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP-8.11                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AjustaSx()
Local nTam := 0

//Ajusta o grupo de Perguntas SX1, adiconando a MV_PAR023 - "Status do Aluno" 
dbSelectArea('SX1')
SX1->(dbSetOrder(1))   
nTam:=Len(SX1->X1_GRUPO)
if !dbSeek(padr('ACR200',nTam) + '23')
 	RecLock('SX1',.T.) 
 	SX1->X1_GRUPO   := "ACR200"
 	SX1->X1_ORDEM   := "23"
 	SX1->X1_PERGUNT := "Status do Aluno?"
 	SX1->X1_VARIAVL := "mv_chn"
 	SX1->X1_TIPO    := "N"
 	SX1->X1_TAMANHO :=  1
 	SX1->X1_DECIMAL :=  0
 	SX1->X1_PRESEL  :=  1
 	SX1->X1_GSC     :=  "C"
 	SX1->X1_VALID   :=  ""
 	SX1->X1_VAR01   :=  "mv_par23"
 	SX1->X1_PYME    :=  "S"
 	SX1->X1_DEF01   :=  "Ativo"
 	SX1->X1_DEF02   :=  "Todos"
 	SX1->(MsUnlock())
endif 
      
Return
