
#INCLUDE "acar770.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"


#define NUMTOT	20

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR770	³ Autor ³Rafael Rodrigues       ³ Data ³ 07/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a estatistica TOTAL dos inscritos por processos      ³±±
±±³          ³ seletivos, local de inscricao, Campus e curso.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 		            		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³                                          ³ Data ³ 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR770()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nLastKey	:= 0
Private cDesc1	:= STR0001 //"Emite a listagem estatistica dos processos seletivos por curso,"
Private cDesc2	:= STR0002 //"conforme os parametros informados"
Private cDesc3	:= ""
Private cPerg		:= "ACR770"
Private titulo	:= STR0003 //"ESTATÍSTICA DE INSCRITOS NO PROCESSO SELETIVO"
Private wnrel		:= "ACAR770"
Private cTamanho	:= "G"
Private cString	:= "JA1"

Private aReturn	:= { STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private nomeprog:= "ACAR770"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

// mv_par01	 // Processo Seletivo De
// mv_par02	 // Processo Seletivo Ate
// mv_par03	 // Unidade
// mv_par04	 // Unidade
// mv_par05  // Curso Vigente De
// mv_par06  // Curso Vigente Ate
// mv_par07	 // Fase De
// mv_par08	 // Fase Ate
// mv_par09	 // Tipo De Inscricao (Treineiro/Normal/Ambos)
// mv_par10	 // Tipo de Candidato (Sem Vinculo/Funcionario/Dependente/Todos)
// mv_par11	 // Tipo de Relatorio (Sintetico/Analitico)
AjustaSx(cPerg)
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,.T.,cTamanho)

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
EndIf

// Chamada da rotina de armazenamento de dados...
Processa({||ACATRBL() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCRELS(@lEnd,titulo,wnRel,cTamanho)})

// Chamada da rotina de impressao do resumo geral...
RptStatus({|lEnd| ImpResumo(@lEnd,titulo,wnRel,cTamanho)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

If Select("TRB2") > 0
	TRB2->(DbCloseArea())
EndIf

If Select("TRB3") > 0
	TRB3->(DbCloseArea())
EndIf

If Select("TRB4") > 0
	TRB4->(DbCloseArea())
EndIf

If Select("TRB5") > 0
	TRB5->(DbCloseArea())
EndIf

If Select("TRB6") > 0
	TRB6->(DbCloseArea())
EndIf


Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³	Fun‡„o	 ³ ACATRBL  ³ Autor ³ Luiz Lolo             ³ Data ³ 07/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ Especifico Academico	           	 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³                   				          Data ³   		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION ACATRBL()

Local cQuery	:= ""
//Local lOracle	:= "ORACLE"$Upper(TCGetDB())
//Local lPostgres := "POSTGRES"$Upper(TCGetDB())
Local lMsSQL    := "MSSQL"$Upper(TCGetDB())
Local lMYSQL    := "MYSQL"$Upper(TCGetDB())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       				     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(4)

IncProc(STR0007) //'Selecionando Inscritos..."

cQuery := "SELECT DISTINCT "
cQuery += "JA1.JA1_PROSEL PROCSEL, JA1.JA1_STATUS STATUS1,JA6.JA6_DESC DPROCSEL, JA1.JA1_FASATU FASE, JA6.JA6_PERLET PERLET, JAF.JAF_REGIME REGIME, "
cQuery += "JA6.JA6_ANOLET ANOLET, JAH.JAH_UNIDAD LOCCUR, JA3.JA3_DESLOC DLOCCUR, JA1.JA1_TIPO TIPO, JA1.JA1_TIPCAN TIPCAN, JAX.JAX_CODCUR CODCUR, "
cQuery += "JAH.JAH_DESC DCODCUR, JA1.JA1_CODINS CODINS, JA1.JA1_NOME NOME, JA1.JA1_EMISSA DTEMIS, JA1.JA1_FRESID FONE, JA1.JA1_EMAIL EMAIL, "
cQuery += "JA3b.JA3_DESLOC LOCPROVA, JA1.JA1_DESCON DESCONTO, JA6.JA6_VALOR VALINS,"
cQuery += " ( SELECT JAP_COMPAR FROM "+RetSQLName("JAP")+" WHERE JAP_FILIAL = '"+xFilial("JAP")+"' AND JAP_CODCAN = JA1_CODINS AND D_E_L_E_T_ = ' ' "
cQuery += " UNION "
cQuery += " SELECT JAA_COMPAR FROM "+RetSQLName("JAA")+" WHERE JAA_FILIAL = '"+xFilial("JAA")+"' AND JAA_CODCAN = JA1_CODINS AND JAA_CODIGO = JA1_PROSEL AND JAA_FASE = JA1_FASATU AND D_E_L_E_T_ = ' ' ) COMPAR"
cQuery += "FROM "
cQuery += RetSQLName("JA1") + " JA1 LEFT JOIN "
cQuery += RetSQLName("JAX") + " JAX ON "
cQuery += "JAX.JAX_FILIAL  = '" + xFilial("JAX") + "' AND "
cQuery += "JAX.D_E_L_E_T_ <> '*' AND "
cQuery += "JA1.JA1_CODINS  = JAX.JAX_CODCAN, "
cQuery += RetSQLName("JA6") + " JA6, "
cQuery += RetSQLName("JAH") + " JAH, "
cQuery += RetSQLName("JAF") + " JAF, "
cQuery += RetSQLName("JA3") + " JA3, "
cQuery += RetSQLName("JA3") + " JA3b "

cQuery += "WHERE "
cQuery += "JA1.JA1_FILIAL  = '" + xFilial("JA1") + "' AND "
cQuery += "JA6.JA6_FILIAL  = '" + xFilial("JA6") + "' AND "
cQuery += "JAH.JAH_FILIAL  = '" + xFilial("JAH") + "' AND "
cQuery += "JAF.JAF_FILIAL  = '" + xFilial("JAF") + "' AND "
cQuery += "JA3.JA3_FILIAL  = '" + xFilial("JA3") + "' AND "
cQuery += "JA3b.JA3_FILIAL = '" + xFilial("JA3") + "' AND "
cQuery += "JA1.D_E_L_E_T_  <> '*' AND "
cQuery += "JA6.D_E_L_E_T_  <> '*' AND "
cQuery += "JAH.D_E_L_E_T_  <> '*' AND "
cQuery += "JAF.D_E_L_E_T_  <> '*' AND "
cQuery += "JA3.D_E_L_E_T_  <> '*' AND "
cQuery += "JA3b.D_E_L_E_T_ <> '*' AND "
cQuery += "JA1.JA1_PROSEL  BETWEEN '" + mv_par01+ "' AND '" + mv_par02 + "' AND "
cQuery += "JAH.JAH_UNIDAD  BETWEEN '" + mv_par03+ "' AND '" + mv_par04 + "' AND "
cQuery += "JAH.JAH_CODIGO  BETWEEN '" + mv_par05+ "' AND '" + mv_par06 + "' AND "
cQuery += "JA1.JA1_FASATU  BETWEEN '" + mv_par07+ "' AND '" + mv_par08 + "' AND "

if mv_par09 <> 3 // ambos
	cQuery += "JA1.JA1_TIPO   = '" +Alltrim(Str(mv_par09))+ "' AND "
endif

if mv_par10 <> 4 // todos
	cQuery += "JA1.JA1_TIPCAN = '" +Alltrim(Str(mv_par10))+ "' AND "
endif

cQuery += "JAX.JAX_ITEM = '01' AND "
cQuery += "JAH.JAH_CODIGO  = JAX.JAX_CODCUR AND "
cQuery += "JA1.JA1_CODINS  = JAX.JAX_CODCAN AND "
cQuery += "JA6.JA6_CODIGO  = JA1.JA1_PROSEL AND "
cQuery += "JAF.JAF_COD     = JAH.JAH_CURSO  AND "
cQuery += "JAF.JAF_VERSAO  = JAH.JAH_VERSAO AND "
cQuery += "JA3.JA3_CODLOC  = JAH.JAH_UNIDAD AND "
cQuery += "JA3b.JA3_CODLOC = JA1.JA1_LOCAL "

If ! Empty(aReturn[7])
	cQuery += " AND " + GEParSQL(Upper(aReturn[7]))+ " "
Endif

cQuery += "ORDER BY PROCSEL ASC, FASE ASC, ANOLET ASC, PERLET ASC, DLOCCUR ASC, LOCCUR ASC, DCODCUR ASC, CODCUR ASC, DTEMIS DESC, NOME ASC"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

TCSetField("TRB","DTEMIS","D",8)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³
//³Gera consulta de dados estatisticos.
//³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

IncProc(STR0008) // //"Selecionando Resumo..."

cQuery := "SELECT DISTINCT "
cQuery += "	'1'				TIPTOT, "
cQuery += "	JA1.JA1_CODINS	CODINS, "
cQuery += "	JA3a.JA3_CODLOC	LOCCUR, "
cQuery += "	JA1.JA1_LOCINS	LOCINS, "
cQuery += "	JA3a.JA3_DESLOC	DLOCCUR, "
cQuery += "	JA3b.JA3_DESLOC	DLOCINS "

cQuery += "FROM "
cQuery += RetSQLName("JA1") + " JA1, "
cQuery += RetSQLName("JAH") + " JAH, "
cQuery += RetSQLName("JAX") + " JAX, "
cQuery += RetSQLName("JA3") + " JA3a, "
cQuery += RetSQLName("JA3") + " JA3b "

cQuery += "WHERE "
cQuery += "JA1.JA1_FILIAL  = '" + xFilial("JA1") + "' AND "
cQuery += "JAH.JAH_FILIAL  = '" + xFilial("JAH") + "' AND "
cQuery += "JAX.JAX_FILIAL  = '" + xFilial("JAX") + "' AND "
cQuery += "JA3a.JA3_FILIAL  = '" + xFilial("JA3") + "' AND "
cQuery += "JA3b.JA3_FILIAL  = '" + xFilial("JA3") + "' AND "

cQuery += "JA1.D_E_L_E_T_ <> '*' AND "
cQuery += "JAH.D_E_L_E_T_ <> '*' AND "
cQuery += "JAX.D_E_L_E_T_ <> '*' AND "
cQuery += "JA3a.D_E_L_E_T_ <> '*' AND "
cQuery += "JA3b.D_E_L_E_T_ <> '*' AND "

cQuery += "JA1.JA1_PROSEL  BETWEEN '" + mv_par01+ "' AND '" + mv_par02 + "' AND "
cQuery += "JAH.JAH_UNIDAD  BETWEEN '" + mv_par03+ "' AND '" + mv_par04 + "' AND "
cQuery += "JA3a.JA3_CODLOC BETWEEN '" + mv_par03+ "' AND '" + mv_par04 + "' AND "
cQuery += "JAH.JAH_CODIGO  BETWEEN '" + mv_par05+ "' AND '" + mv_par06 + "' AND "
cQuery += "JAX.JAX_CODCUR  BETWEEN '" + mv_par05+ "' AND '" + mv_par06 + "' AND "
cQuery += "JA1.JA1_FASATU  BETWEEN '" + mv_par07+ "' AND '" + mv_par08 + "' AND "

cQuery += "	JAX.JAX_ITEM = '01' AND "

if mv_par09 <> 3 // ambos
	cQuery += "JA1.JA1_TIPO   = '" +Alltrim(Str(mv_par09))+ "' AND "
endif

if mv_par10 <> 4 // todos
	cQuery += "JA1.JA1_TIPCAN = '" +Alltrim(Str(mv_par10))+ "' AND "
endif

cQuery += "JAH.JAH_CODIGO = JAX.JAX_CODCUR AND "
cQuery += "JA1.JA1_CODINS = JAX.JAX_CODCAN AND "
cQuery += "JA3a.JA3_CODLOC = JAH.JAH_UNIDAD AND "
cQuery += "JA3b.JA3_CODLOC = JA1.JA1_LOCINS "

// TIPO 2
cQuery += "UNION "

cQuery += "SELECT DISTINCT "
cQuery += "	'2'				TIPTOT, "
cQuery += "	JA1.JA1_CODINS	CODINS, "
cQuery += "	JA3a.JA3_CODLOC	LOCCUR, "
cQuery += "	JA1.JA1_LOCINS	LOCINS, "
cQuery += "	JA3a.JA3_DESLOC	DLOCCUR, "
cQuery += "	JA3b.JA3_DESLOC	DLOCINS "

cQuery += "FROM "
cQuery += RetSQLName("JA1") + " JA1, "
cQuery += RetSQLName("JAH") + " JAH, "
cQuery += RetSQLName("JAX") + " JAX, "
cQuery += RetSQLName("JA3") + " JA3a, "
cQuery += RetSQLName("JA3") + " JA3b "

cQuery += "WHERE "
cQuery += "JA1.JA1_FILIAL  = '" + xFilial("JA1") + "' AND "
cQuery += "JAH.JAH_FILIAL  = '" + xFilial("JAH") + "' AND "
cQuery += "JAX.JAX_FILIAL  = '" + xFilial("JAX") + "' AND "
cQuery += "JA3a.JA3_FILIAL  = '" + xFilial("JA3") + "' AND "
cQuery += "JA3b.JA3_FILIAL  = '" + xFilial("JA3") + "' AND "

cQuery += "JA1.D_E_L_E_T_ <> '*' AND "
cQuery += "JAH.D_E_L_E_T_ <> '*' AND "
cQuery += "JAX.D_E_L_E_T_ <> '*' AND "
cQuery += "JA3a.D_E_L_E_T_ <> '*' AND "
cQuery += "JA3b.D_E_L_E_T_ <> '*' AND "

cQuery += "JA1.JA1_PROSEL  BETWEEN '" + mv_par01+ "' AND '" + mv_par02 + "' AND "
cQuery += "JAH.JAH_UNIDAD  BETWEEN '" + mv_par03+ "' AND '" + mv_par04 + "' AND "
cQuery += "JA3a.JA3_CODLOC BETWEEN '" + mv_par03+ "' AND '" + mv_par04 + "' AND "
cQuery += "JAH.JAH_CODIGO  BETWEEN '" + mv_par05+ "' AND '" + mv_par06 + "' AND "
cQuery += "JAX.JAX_CODCUR  BETWEEN '" + mv_par05+ "' AND '" + mv_par06 + "' AND "
cQuery += "JA1.JA1_FASATU  BETWEEN '" + mv_par07+ "' AND '" + mv_par08 + "' AND "

cQuery += "	JAX.JAX_ITEM = '01' AND "

if mv_par09 <> 3 // ambos
	cQuery += "JA1.JA1_TIPO   = '" +Alltrim(Str(mv_par09))+ "' AND "
endif

if mv_par10 <> 4 // todos
	cQuery += "JA1.JA1_TIPCAN = '" +Alltrim(Str(mv_par10))+ "' AND "
endif

cQuery += "JAH.JAH_CODIGO = JAX.JAX_CODCUR AND "
cQuery += "JA1.JA1_CODINS = JAX.JAX_CODCAN AND "
cQuery += "JA3a.JA3_CODLOC = JAH.JAH_UNIDAD AND "
cQuery += "JA3b.JA3_CODLOC = JA1.JA1_LOCINS AND "

cQuery += "	JA1.JA1_STATUS not in ('05', '06')"

// TIPO 3
cQuery += "UNION "

cQuery += "SELECT DISTINCT "
cQuery += "	'3'				TIPTOT, "
cQuery += "	JA1.JA1_CODINS	CODINS, "
cQuery += "	JA3a.JA3_CODLOC	LOCCUR, "
cQuery += "	JA1.JA1_LOCINS	LOCINS, "
cQuery += "	JA3a.JA3_DESLOC	DLOCCUR, "
cQuery += "	JA3b.JA3_DESLOC	DLOCINS "

cQuery += "FROM "
cQuery += RetSQLName("JA1") + " JA1, "
cQuery += RetSQLName("JAH") + " JAH, "
cQuery += RetSQLName("JAX") + " JAX, "
cQuery += RetSQLName("JA3") + " JA3a, "
cQuery += RetSQLName("JA3") + " JA3b "

cQuery += "WHERE "
cQuery += "JA1.JA1_FILIAL  = '" + xFilial("JA1") + "' AND "
cQuery += "JAH.JAH_FILIAL  = '" + xFilial("JAH") + "' AND "
cQuery += "JAX.JAX_FILIAL  = '" + xFilial("JAX") + "' AND "
cQuery += "JA3a.JA3_FILIAL  = '" + xFilial("JA3") + "' AND "
cQuery += "JA3b.JA3_FILIAL  = '" + xFilial("JA3") + "' AND "

cQuery += "JA1.D_E_L_E_T_ <> '*' AND "
cQuery += "JAH.D_E_L_E_T_ <> '*' AND "
cQuery += "JAX.D_E_L_E_T_ <> '*' AND "
cQuery += "JA3a.D_E_L_E_T_ <> '*' AND "
cQuery += "JA3b.D_E_L_E_T_ <> '*' AND "

cQuery += "JA1.JA1_PROSEL  BETWEEN '" + mv_par01+ "' AND '" + mv_par02 + "' AND "
cQuery += "JAH.JAH_UNIDAD  BETWEEN '" + mv_par03+ "' AND '" + mv_par04 + "' AND "
cQuery += "JA3a.JA3_CODLOC BETWEEN '" + mv_par03+ "' AND '" + mv_par04 + "' AND "
cQuery += "JAH.JAH_CODIGO  BETWEEN '" + mv_par05+ "' AND '" + mv_par06 + "' AND "
cQuery += "JAX.JAX_CODCUR  BETWEEN '" + mv_par05+ "' AND '" + mv_par06 + "' AND "
cQuery += "JA1.JA1_FASATU  BETWEEN '" + mv_par07+ "' AND '" + mv_par08 + "' AND "

cQuery += "	JAX.JAX_ITEM = '01' AND "

if mv_par09 <> 3 // ambos
	cQuery += "JA1.JA1_TIPO   = '" +Alltrim(Str(mv_par09))+ "' AND "
endif

if mv_par10 <> 4 // todos
	cQuery += "JA1.JA1_TIPCAN = '" +Alltrim(Str(mv_par10))+ "' AND "
endif

cQuery += "JAH.JAH_CODIGO = JAX.JAX_CODCUR AND "
cQuery += "JA1.JA1_CODINS = JAX.JAX_CODCAN AND "
cQuery += "JA3a.JA3_CODLOC = JAH.JAH_UNIDAD AND "
cQuery += "JA3b.JA3_CODLOC = JA1.JA1_LOCINS AND "

cQuery += "JA1.JA1_STATUS in ('05', '06') "

If ! Empty(aReturn[7])
	cQuery += " AND " + GEParSQL(Upper(aReturn[7]))+ " "
Endif

cQuery += "ORDER BY TIPTOT, LOCCUR, LOCINS"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB2", .F., .T.)

TCSetField("TRB2","QUANT","N",5,0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³
//³Totaliza Boletos Vencidos.
//³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

IncProc(STR0009) // //"Totalizando Boletos Vencidos..."

IF lMsSQL
	cQuery := "SELECT COUNT ( DISTINCT SE1.E1_PREFIXO + SE1.E1_NUM + SE1.E1_PARCELA + SE1.E1_TIPO ) NCOUNT"
ELSEIF lMYSQL
	cQuery := "SELECT COUNT ( DISTINCT CONCAT(SE1.E1_PREFIXO,SE1.E1_NUM,SE1.E1_PARCELA,SE1.E1_TIPO) ) NCOUNT"
ELSE
	cQuery := "SELECT COUNT ( DISTINCT SE1.E1_PREFIXO || SE1.E1_NUM || SE1.E1_PARCELA || SE1.E1_TIPO ) NCOUNT"
endif

cQuery += "FROM "
cQuery += RetSQLName("JA1") + " JA1,  "
cQuery += RetSQLName("JAH") + " JAH,  "
cQuery += RetSQLName("JAX") + " JAX,  "
cQuery += RetSQLName("SE1") + " SE1  "

cQuery += "WHERE "
cQuery += "JA1.JA1_FILIAL  = '" + xFilial("JA1") + "' AND "
cQuery += "JAH.JAH_FILIAL  = '" + xFilial("JAH") + "' AND "
cQuery += "JAX.JAX_FILIAL  = '" + xFilial("JAX") + "' AND "
cQuery += "SE1.E1_FILIAL  = '" + xFilial("SE1") + "' AND "

cQuery += "JA1.D_E_L_E_T_ <> '*' AND "
cQuery += "JAH.D_E_L_E_T_ <> '*' AND "
cQuery += "JAX.D_E_L_E_T_ <> '*' AND "
cQuery += "SE1.D_E_L_E_T_ <> '*' AND "

cQuery += "JA1.JA1_PROSEL  BETWEEN '" + mv_par01+ "' AND '" + mv_par02 + "' AND "
cQuery += "JAH.JAH_UNIDAD  BETWEEN '" + mv_par03+ "' AND '" + mv_par04 + "' AND "
cQuery += "JAH.JAH_CODIGO  BETWEEN '" + mv_par05+ "' AND '" + mv_par06 + "' AND "
cQuery += "JAX.JAX_CODCUR  BETWEEN '" + mv_par05+ "' AND '" + mv_par06 + "' AND "
cQuery += "JA1.JA1_FASATU  BETWEEN '" + mv_par07+ "' AND '" + mv_par08 + "' AND "
cQuery += "	JAX.JAX_ITEM = '01' AND "

if mv_par09 <> 3 // ambos
	cQuery += "JA1.JA1_TIPO   = '" +Alltrim(Str(mv_par09))+ "' AND "
endif

if mv_par10 <> 4 // todos
	cQuery += "JA1.JA1_TIPCAN = '" +Alltrim(Str(mv_par10))+ "' AND "
endif

cQuery += "JA1.JA1_CODINS = JAX.JAX_CODCAN AND "
cQuery += "JAH.JAH_CODIGO = JAX.JAX_CODCUR AND "
cQuery += "JA1.JA1_PRFTIT = SE1.E1_PREFIXO AND "
cQuery += "JA1.JA1_NUMTIT = SE1.E1_NUM AND "
cQuery += "JA1.JA1_PARTIT = SE1.E1_PARCELA AND "
cQuery += "JA1.JA1_TIPTIT = SE1.E1_TIPO AND "

cQuery += "SE1.E1_VENCREA < '"+dtos( dDatabase )+"' AND "

cQuery += "SE1.E1_SALDO > 0 "

If ! Empty(aReturn[7])
	cQuery += " AND " + GEParSQL(Upper(aReturn[7]))+ " "
Endif

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB3", .F., .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³
//³Totaliza Possiveis Confirmacoes.
//³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

IncProc(STR0010) // //"Totalizando Possíveis Confirmações..."

cQuery := "SELECT COUNT( DISTINCT JA1.JA1_CPF ) NCOUNT "

cQuery += "FROM "
cQuery += RetSQLName("JA1") + " JA1,  "
cQuery += RetSQLName("JAH") + " JAH,  "
cQuery += RetSQLName("JAX") + " JAX,  "
cQuery += RetSQLName("SE1") + " SE1  "

cQuery += "WHERE "
cQuery += "JA1.JA1_FILIAL  = '" + xFilial("JA1") + "' AND "
cQuery += "JAH.JAH_FILIAL  = '" + xFilial("JAH") + "' AND "
cQuery += "JAX.JAX_FILIAL  = '" + xFilial("JAX") + "' AND "
cQuery += "SE1.E1_FILIAL  = '" + xFilial("SE1") + "' AND "

cQuery += "JA1.D_E_L_E_T_ <> '*' AND "
cQuery += "JAH.D_E_L_E_T_ <> '*' AND "
cQuery += "JAX.D_E_L_E_T_ <> '*' AND "
cQuery += "SE1.D_E_L_E_T_ <> '*' AND "

cQuery += "JA1.JA1_PROSEL  BETWEEN '" + mv_par01+ "' AND '" + mv_par02 + "' AND "
cQuery += "JAH.JAH_UNIDAD  BETWEEN '" + mv_par03+ "' AND '" + mv_par04 + "' AND "
cQuery += "JAH.JAH_CODIGO  BETWEEN '" + mv_par05+ "' AND '" + mv_par06 + "' AND "
cQuery += "JAX.JAX_CODCUR  BETWEEN '" + mv_par05+ "' AND '" + mv_par06 + "' AND "
cQuery += "JA1.JA1_FASATU  BETWEEN '" + mv_par07+ "' AND '" + mv_par08 + "' AND "
cQuery += "	JAX.JAX_ITEM = '01' AND "

if mv_par09 <> 3 // ambos
	cQuery += "JA1.JA1_TIPO   = '" +Alltrim(Str(mv_par09))+ "' AND "
endif

if mv_par10 <> 4 // todos
	cQuery += "JA1.JA1_TIPCAN = '" +Alltrim(Str(mv_par10))+ "' AND "
endif

cQuery += "JA1.JA1_CODINS = JAX.JAX_CODCAN AND "
cQuery += "JAH.JAH_CODIGO = JAX.JAX_CODCUR AND "
cQuery += "JA1.JA1_PRFTIT = SE1.E1_PREFIXO AND "
cQuery += "JA1.JA1_NUMTIT = SE1.E1_NUM AND "
cQuery += "JA1.JA1_PARTIT = SE1.E1_PARCELA AND "
cQuery += "JA1.JA1_TIPTIT = SE1.E1_TIPO AND "

dDiaUtil := dDatabase
while DataValida( dDatabase ) - DataValida( dDiaUtil ) < 2
	dDiaUtil--
end

cQuery += "SE1.E1_VENCREA > '"+dtos( dDiaUtil )+"' AND "

cQuery += "SE1.E1_SALDO > 0 "

If ! Empty(aReturn[7])
	cQuery += " AND " + GEParSQL(Upper(aReturn[7]))+ " "
Endif

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB4", .F., .T.)
/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³
//³Alteracao : DENIS DIAS DE ALMEIDA
//³DATA      : 04/03/05
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica numero de vagas por Curso
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
cQuery := "  select ja7.ja7_numvag qtd, "
cQuery += "  jah.jah_codigo curso, "
cQuery += "  ja7.ja7_codigo procsel"
cQuery += "  from "+RetSQLName("JA7")+" ja7 , "
cQuery += "  "+RetSqlName("JAH")+" jah "
cQuery += "  where jah.jah_filial = ja7.ja7_filial "
cQuery += "  and ja7.d_e_l_e_t_ <> '*' "
cQuery += "  and jah.d_e_l_e_t_ <> '*' "
cQuery += "  and jah.jah_codigo = ja7.ja7_codcur "
cQuery += "  and jah.jah_codigo between '"+ mv_par05+"' and '"+ mv_par06+"' "
cQuery += "  and ja7.ja7_codigo between '"+ mv_par01+"' and '"+ mv_par02+"' "
cQuery += "  group by "
cQuery += "  ja7.ja7_numvag, "
cQuery += "  jah.jah_codigo, "
cQuery += "  ja7.ja7_codigo "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB5", .F., .T.)



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³QUERY PARA ANALISAR  CURSOS QUE NÃO POSSUEM CANDIDATOS INSCRITOS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cQuery := "SELECT DISTINCT JA7.JA7_CODIGO PROCSEL, JA7.JA7_CODCUR CURSO, COUNT(*) QTDE "
                               
cQuery += "FROM "
cQuery += RetSQLName("JA7") + " JA7 "

cQuery += "INNER JOIN " + RetSQLName("JA6") + " JA6 ON  JA6.JA6_FILIAL = '  ' AND JA6.D_E_L_E_T_  <> '*' AND JA6.JA6_CODIGO = JA7.JA7_CODIGO "
cQuery += "INNER JOIN " + RetSQLName("JAH") + " JAH ON  JAH.JAH_FILIAL = '  ' AND JAH.D_E_L_E_T_  <> '*' AND JAH.JAH_CODIGO = JA7.JA7_CODCUR "
cQuery += "INNER JOIN " + RetSQLName("JAF") + " JAF ON  JAF.JAF_FILIAL = '  ' AND JAF.D_E_L_E_T_  <> '*' AND JAF.JAF_COD    = JAH.JAH_CURSO AND JAF.JAF_VERSAO  = JAH.JAH_VERSAO "
cQuery += "INNER JOIN " + RetSQLName("JAI") + " JAI ON  JAI.JAI_FILIAL = '  ' AND JAI.D_E_L_E_T_  <> '*' AND JAI.JAI_CODIGO = JA6.JA6_CODIGO "
cQuery += "INNER JOIN " + RetSQLName("JA1") + " JA1 ON  JA1.JA1_FILIAL = '  ' AND JA1.D_E_L_E_T_  <> '*' AND JA1.JA1_PROSEL = JA6.JA6_CODIGO "
cQuery += "INNER JOIN " + RetSQLName("JAX") + " JAX ON  JAX.JAX_FILIAL = '  ' AND JAX.D_E_L_E_T_  <> '*' AND JAX.JAX_CODCUR = JA7.JA7_CODCUR AND JAX.JAX_CODCAN = JA1_CODINS "

cQuery += "WHERE "

cQuery += "JA7.JA7_CODIGO  BETWEEN '" + mv_par01+ "' AND '" + mv_par02 + "' "
cQuery += "AND JAH.JAH_UNIDAD  BETWEEN '" + mv_par03+ "' AND '" + mv_par04 + "' "
cQuery += "AND JAH.JAH_CODIGO  BETWEEN '" + mv_par05+ "' AND '" + mv_par06 + "' "
cQuery += "AND JAI.JAI_FASE    BETWEEN '" + mv_par07+ "' AND '" + mv_par08 + "' "
cQuery += "AND JA1.JA1_TIPO   = '" +Alltrim(Str(mv_par09))+ "' "
cQuery += "AND JAX.JAX_ITEM = '01' "

cQuery += "GROUP BY JA7.JA7_CODIGO, JA7.JA7_CODCUR "

cQuery += "UNION "

cQuery += "SELECT DISTINCT JA7.JA7_CODIGO PROCSEL, JA7.JA7_CODCUR CURSO, 0 QTDE "
cQuery += "FROM "
cQuery += RetSQLName("JA7") + " JA7 "
cQuery += "INNER JOIN " + RetSQLName("JA6") + " JA6 ON  JA6.JA6_FILIAL  = '  ' AND JA6.D_E_L_E_T_  <> '*' AND JA6.JA6_CODIGO = JA7.JA7_CODIGO "
cQuery += "INNER JOIN " + RetSQLName("JAH") + " JAH ON  JAH.JAH_FILIAL  = '  ' AND JAH.D_E_L_E_T_  <> '*' AND JAH.JAH_CODIGO  = JA7.JA7_CODCUR "
cQuery += "INNER JOIN " + RetSQLName("JAF") + " JAF ON  JAF.JAF_FILIAL  = '  ' AND JAF.D_E_L_E_T_  <> '*' AND JAF.JAF_COD = JAH.JAH_CURSO AND JAF.JAF_VERSAO  = JAH.JAH_VERSAO  "

cQuery += "LEFT JOIN "  + RetSQLName("JAX") + " JAX ON JAX.JAX_FILIAL  = '  ' AND JAX.D_E_L_E_T_ <> '*' AND JAX.JAX_CODCUR  = JA7.JA7_CODCUR "

cQuery += "WHERE "

cQuery += "JAX.JAX_CODCAN IS NULL  AND "
cQuery += "JA7.JA7_CODIGO  BETWEEN '" + mv_par01+ "' AND '" + mv_par02 + "' "
cQuery += "AND JAH.JAH_UNIDAD  BETWEEN '" + mv_par03+ "' AND '" + mv_par04 + "' "
cQuery += "AND JAH.JAH_CODIGO  BETWEEN '" + mv_par05+ "' AND '" + mv_par06 + "' "

cQuery += "GROUP BY JA7.JA7_CODIGO, JA7.JA7_CODCUR "
cQuery += "ORDER BY PROCSEL, CURSO "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB6", .F., .T.)



Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ PROCRELS	³ Autor ³ LUIZ LOLO             ³ Data ³ 06/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 			  						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 			 ³ PADRAO						   					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION PROCRELS(lEnd,titulo,wnRel,cTamanho)

Local nTipo	    := 0
Local cCurso    := ""
Local cTurno	:= ""
Local cDescurso := ""
Local cLocLogo	:= ""
Local cProSel	:= ""
Local cDesProSel:= ""
Local cLocCur	:= ""
Local cDesLocCur:= ""
Local cFase		:= ""
Local cDesFase	:= ""
Local cAnoLet	:= ""
Local cPerLet	:= ""
Local cDPerLet	:= ""
Local lQuebra	:= .F.
Local CbCont	:= 0
Local cbTxt		:= ""
Local nCount	:= 0
Local iCurso	:= 0
Local nInd		:= 0
Local aCursos	:= {}
Local cabec1	:= ""
Local cabec2	:= ""
Local li		:= 80 		// Contadores de linha e pagina
Local lFirst	:= .T.
Local lj        := 0
Local nPInscr   := 0    // Porcentagem
Local nPInscrp  := 0// Porcentagem
local lCand     := .T. //Verifica se existe candidato para curso



// Descricao do vetor de totais
// aTotal[ 01 ] - Total Inscritos
// aTotal[ 02 ] - Pagantes
// aTotal[ 03 ] - Isentos
// aTotal[ 04 ] - Confirmados
// aTotal[ 05 ] - Nao Confirmados
// aTotal[ 06 ] - Total Presentes
// aTotal[ 07 ] - Pagantes
// aTotal[ 08 ] - Isentos
// aTotal[ 09 ] - Ausentes
// aTotal[ 10 ] - Total Aprovados
// aTotal[ 11 ] - Pagantes
// aTotal[ 12 ] - Isentos
// aTotal[ 13 ] - Nao Aprovados
// aTotal[ 14 ] - Treineiros
// aTotal[ 15 ] - Lista de Espera
// aTotal[ 16 ] - Matriculados
// aTotal[ 17 ] - Pagantes
// aTotal[ 18 ] - Isentos
// aTotal[ 19 ] - Pre-Matriculados
Local aTotal1	:= Array( NUMTOT )	// Total Geral
Local aTotal2	:= Array( NUMTOT )	// Total por Processo Seletivo
Local aTotal3	:= Array( NUMTOT )	// Total por Unidade
Local aTotal4	:= Array( NUMTOT )	// Total por Curso
Local nQTD      := 0
Local aCurqtd   := {}
Local cCurqtd   := ""
Local iCurqtd   := 0
Local nQuantd   := 0
Local nPosQtd   := 0
Local cCursoC   := ""
Private m_pag	:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclui Cursos extraidos da Query em Array  - Denis Dias 07/03/05
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB5->( dbGoTop() )

while TRB5->( ! EoF() )
	AAdd( aCurQtd, { TRB5->CURSO, TRB5->QTD, TRB5->PROCSEL } )
	TRB5->( dbSkip() )
enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

cabec1 := STR0011 + if( mv_par09 == 1, STR0012, if( mv_par09 == 2, STR0013, STR0014 )) //"Quanto ao tipo de inscrição: "###'Somente Treineiros"###'Exceto Treineiros"###'Todos"
cabec2 := STR0015 + if( mv_par10 == 1, STR0016, if( mv_par10 == 2, STR0017, if( mv_par10 == 3, STR0018, STR0014 ))) //"Quanto ao tipo de candidato: "###'Somente sem Vinculo"###'Somente Funcionários"###'Somente Dependentes"###'Todos"
cbTxt		:= Space(10)
cbCont	:= 00

titulo += " - " + if( mv_par11 == 1, STR0019, STR0020 ) //"SINTÉTICO"###"ANALÍTICO"

*****     123456  123456789012345678901234567890123456789012345678901234567890 12345 12345 12345 12345 12345
*****	   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
*****	   0	    1         2		    3		  4		    5		  6		    7		  8		    9		  10	    11	      12		13	      14	    15

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("TRB")
DbGoTop()

count to nCount

dbGoTop()

if nCount == 0
	Return
endif

SetRegua(nCount)

JA2->( dbSetOrder( 4 ) )

lQuebra  := .F.
aTotal1  := AFill( aTotal1, 0 )
cLocLogo := TRB->LOCCUR

While TRB->(!Eof())
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0021 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	cProSel 	:= TRB->PROCSEL
	cDesProsel 	:= AllTrim( TRB->DPROCSEL )
	cFase       := TRB->FASE
	cAnolet     := TRB->ANOLET
	cPerlet     := TRB->PERLET
	aTotal2		:= AFill( aTotal2, 0 )
	
	DO WHILE  cProSel == TRB->PROCSEL .AND. TRB->(!Eof())
		
		cLocCur     := TRB->LOCCUR
		cDesLocCur 	:= AllTrim( TRB->DLOCCUR )
		aTotal3		:= AFill( aTotal3, 0 )
		
		DO WHILE cProsel == TRB->PROCSEL .AND. cLocCur == TRB->LOCCUR .AND. TRB->(!Eof())
			
			cFase 		:= TRB->FASE
			cDesfase 	:= Alltrim(Str(Val(TRB->FASE),2,0)) + STR0022 //'ª Fase"
			while cProsel == TRB->PROCSEL .AND. cLocCur == TRB->LOCCUR .AND. cFase == TRB->FASE .AND. TRB->(!Eof())
				
				cPerlet		:= TRB->PERLET
				cDPerlet 	:= if( TRB->REGIME == "002", Str(Val(TRB->PERLET),1,0) + STR0023, '' ) + TRB->ANOLET //'º Semestre - "
				
				lFirst := mv_par11 == 1
				
				JA7->( dbSetOrder(1) )
				JA7->( dbSeek( xFilial("JA7") + cProSel ) )
				
				aCursos := {}
				
				while JA7->( !eof() ) .and. JA7->JA7_CODIGO == cProSel
					JAH->( dbSetOrder(1) )
					JAH->( dbSeek( xFilial("JAH")+JA7->JA7_CODCUR ) )
					
					aAdd( aCursos, { JA7->JA7_CODCUR, JAH->JAH_DESC, Tabela( "F5", JAH->JAH_TURNO ) } )
					
					JA7->( dbSkip() )
				end
				
				if aScan( aCursos, { |x| x[1] == TRB->CODCUR } ) == 0
					JAH->( dbSetOrder(1) )
					JAH->( dbSeek( xFilial("JAH")+TRB->CODCUR ) )
					
					aAdd( aCursos, { TRB->CODCUR, JAH->JAH_DESC, Tabela( "F5", JAH->JAH_TURNO ) } )
				endif
				
				aCursos := aSort( aCursos,,, { |x,y| x[2]+x[1] < y[2]+y[1] } )
				
				for iCurso := 1 to len( aCursos )
					
					aTotal4 := AFill( aTotal4, 0 )
					lFirst  := lFirst .or. mv_par11 == 2
					
					cCurso    := aCursos[iCurso,1]
					cDesCurso := Alltrim( aCursos[iCurso,2] )
					cTurno    := Alltrim( aCursos[iCurso,3] )
					
					
					If mv_par11 == 2
						DBSELECTAREA("TRB6")
					
						WHILE TRB6->(!EOF())
							If TRB6->CURSO == cCurso .AND. TRB6->PROCSEL == cProsel .AND.  TRB6->QTDE == 0
								lCand := .F.
							Endif
							TRB6->(DBSKIP())
						End
						TRB6->(DBGOTOP())
					
					Endif

					while !lCand .OR.  (cProsel == TRB->PROCSEL .AND. cLocCur == TRB->LOCCUR .AND. cFase == TRB->FASE .AND. cCurso == TRB->CODCUR .and. cPerLet  == TRB->PERLET ) .AND.  TRB->( ! EoF() )
						
						IncRegua()
						
						
						If lCand
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Apura total de Inscritos, Presentes, Aprovados e Matriculados ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							aTotal4[1] ++		// Inscritos
							
							If TRB->STATUS1 $ "05/06"
								
								aTotal4[5] ++				// Nao-Confirmados
								
							Else
								
								aTotal4[4] ++				// Confirmados
								
								If TRB->COMPAR == "1"		// Total de Presentes
									aTotal4[6] ++
								ElseIf TRB->COMPAR == "2"	// Ausentes
									aTotal4[9] ++
								EndIf
								
								If TRB->STATUS1 == "01"		// Total de Aprovados
									aTotal4[10] ++
								ElseIf TRB->STATUS1 == "02"	// Nao aprovados
									aTotal4[13] ++
								ElseIf TRB->STATUS1 == "07"	// Treineiros
									aTotal4[14] ++
								ElseIf TRB->STATUS1 == "09"	// Lista de Espera
									aTotal4[15] ++
								EndIf
								
								If TRB->STATUS1 == "01"
									If JA2->( dbSeek( xFilial( "JA2" ) + TRB->CODINS ) )
										If JA2->JA2_STATUS == "1"		// Matriculados
											aTotal4[16] ++
										ElseIf JA2->JA2_STATUS == "2"	// Pre-Matriculados
											aTotal4[19] ++
										EndIf
									EndIf
								EndIf
								
								// Inscritos: Isentos
								If (TRB->DESCONTO == 100 .or. TRB->VALINS == 0)
									aTotal4[3]	++
									// Presentes: Isentos
									If TRB->COMPAR == "1"
										aTotal4[8] ++
									EndIf
									// Aprovados: Isentos
									If TRB->STATUS1 == "01"
										aTotal4[12] ++
										// Matriculados: Isentos
										If JA2->( dbSeek( xFilial( "JA2" ) + TRB->CODINS ) ) .and. JA2->JA2_STATUS == "1"
											aTotal4[18] ++
										EndIf
									EndIf
								Else
									// Inscritos: Pagantes
									aTotal4[2] ++
									// Presentes: Pagantes
									If TRB->COMPAR == "1"
										aTotal4[7] ++
									EndIf
									// Aprovados: Pagantes
									If TRB->STATUS1 == "01"
										aTotal4[11] ++
										// Matriculados: Pagantes
										If JA2->( dbSeek( xFilial( "JA2" ) + TRB->CODINS ) ) .and. JA2->JA2_STATUS == "1"
											aTotal4[17] ++
										EndIf
									EndIf
								EndIf
								
							EndIf
						Endif
						
						
						If mv_par11 == 2	// Analitico
							
							IF li > 55 .or. lQuebra
								lQuebra := .F.
								lFirst	:= .T.
								
								Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
								
								li := 09
								
								@ li,000 PSAY STR0024 + cDesProSel + " - " + cDesFase + " - " + cDPerlet //"Processo Seletivo  : "
								li++
								@ li,000 PSAY STR0025 + cDesLocCur //"Unidade do Curso : "
								li++
								@ li,000 PSAY __PrtThinLine()
								li++
								
							Endif
							
							if lFirst
								
								@ ++li,000 PSAY STR0026 + Alltrim(cCurso) + ' - ' + cDesCurso + ' (' + cTurno + ')' //'CURSO: "
								@ ++li,000 PSAY __PrtThinLine()
								
								@ ++li,000 PSAY STR0027 //'Código     Nome                                               Pago  Dt.Inscr.  Aprov. Telefone        E-mail                               Local da Prova                  Status                        Presente  Matricula"
								@ ++li,000 PSAY __PrtThinLine()
								
								if !lCand
									@ ++li,000 PSAY STR0056 //NÃO EXISTE INSCRITOS PARA ESSE CURSO
								endif
								li++
								
								lFirst := .F.
								
							endif
							
							if lCand
								// 01    Aprovados
								// 02    Não Aprovados
								// 03    Insc. Paga
								// 04    Insc. Free
								// 05/06 Não Confirmado
								// 07    Treineiros
								// 08    Proxima Fase
								// 09    Lista de Espera
								
								@ li,000 PSAY TRB->CODINS
								@ li,011 PSAY Left( TRB->NOME, 50 )
								@ li,062 PSAY if( TRB->STATUS1 $ "05/06", STR0028, STR0029 ) //"Não"###"Sim"
								@ li,068 PSAY dtoc( TRB->DTEMIS )
								@ li,079 PSAY if( TRB->STATUS1 $ "01/07/08/09", STR0029, STR0028 ) //"Não"###"Sim"
								@ li,086 PSAY Transform( Alltrim(TRB->FONE), "@R (99) 9999-9999" )
								@ li,102 PSAY lower( left( TRB->EMAIL, 35 ) )
								@ li,139 PSAY Left( TRB->LOCPROVA, 30 )
								lj++ // conta numero de alunos inscritos
								
								// Status
								if TRB->STATUS1 == "01"
									@ li,171 PSAY STR0030 //"Aprovado"
								elseif TRB->STATUS1 == "02"
									@ li,171 PSAY STR0031 //"Reprovado"
								elseif TRB->STATUS1 == "03"
									@ li,171 PSAY STR0032 //"Inscrição paga"
								elseif TRB->STATUS1 == "04"
									@ li,171 PSAY STR0033 //"Inscrição free"
								elseif TRB->STATUS1 == "05"
									@ li,171 PSAY STR0034 //"Inscrição não paga"
								elseif TRB->STATUS1 == "06"
									@ li,171 PSAY STR0035 //"Inscrição free não confirmada"
								elseif TRB->STATUS1 == "07"
									@ li,171 PSAY STR0036 //"Treineiro aprovado"
								elseif TRB->STATUS1 == "08"
									@ li,171 PSAY STR0037 //"Aprovado para próxima fase"
								elseif TRB->STATUS1 == "09"
									@ li,171 PSAY STR0038 //"Lista de espera"
								endif
								
								// Presente
								If TRB->COMPAR == "1"
									@ li, 201 PSAY STR0029 //"Sim"
								ElseIf TRB->COMPAR == "2"
									@ li, 201 PSAY STR0028 //"Não"
								Else
									@ li, 201 PSAY "-"
								EndIf
								
								// Matriculado
								If JA2->( dbSeek( xFilial( "JA2" ) + TRB->CODINS ) )
									If JA2->JA2_STATUS == "1"
										@ li, 211 PSAY STR0029 //"Sim"
									ElseIf JA2->JA2_STATUS == "2"
										@ li, 211 PSAY STR0028 //"Não"
									EndIf
								Else
									@ li, 211 PSAY "-"
								EndIf
								
								li++
								
							endif
							
							cLocLogo := TRB->LOCCUR
							
							if lCand
								TRB->( DbSkip() )
							Endif
							
							lCand := .T.
						Else 
							TRB->( DbSkip() )
						Endif
					end
					
					
					
					
					if li > 55 .or. lQuebra
						lQuebra := .F.
						
						Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
						li := 09
						
						@ li,000 PSAY STR0024 + cDesProSel + " - " + cDesFase + " - " + cDPerlet //"Processo Seletivo  : "
						li++
						@ li,000 PSAY STR0025 + '(' + cDesLocCur + ')' //"Unidade do Curso : "
						li++
						@ li,000 PSAY __PrtThinLine()
						li++
						
						if mv_par11 == 1
							@ li,000 PSAY STR0039 //'                                                                          Inscritos                               Presentes                       Aprovados                                       Matriculados"
							li++
							@ li,000 PSAY STR0040 //'CURSO                                                                     TO      PG      IS      CO      NC      TO      PG      IS      AU      TO      PG      IS      NA      TR      LE      TO      PG      IS      PM"
							li++
							@ li,000 PSAY __PrtThinLine()
							li++
						endif
					Endif
					
					
					
					// Total do curso
					if mv_par11	== 1
						@ li, 000 PSAY cCurso
						@ li, 008 PSAY cDesCurso + ' (' + cTurno + ')'
					else
						if li > 8
							@ li,000 PSAY __PrtThinLine()
						endif
						li++
						@ li,000 PSAY STR0039 //'                                                                          Inscritos                               Presentes                       Aprovados                                       Matriculados"
						li++
						@ li,000 PSAY STR0041 //'TOTAIS                                                                    TO      PG      IS      CO      NC      TO      PG      IS      AU      TO      PG      IS      NA      TR      LE      TO      PG      IS      PM"
						li++
						@ li,000 PSAY __PrtThinLine()
						li++
						@ li,000 PSAY Left( STR0042 + '(' + cDesCurso + ')', 65 ) //"Total do Curso "
						lFirst := .T.
					endif
					
					// Inscritos + Treineiros
					
					@ li, 069 PSAY aTotal4[1]   PICTURE '9999999'	// Total Inscritos
					@ li, 077 PSAY aTotal4[2]	PICTURE '9999999'	// Pagantes
					@ li, 085 PSAY aTotal4[3]	PICTURE '9999999'	// Isentos
					@ li, 093 PSAY aTotal4[4]	PICTURE '9999999'	// Confirmados
					@ li, 101 PSAY aTotal4[5]	PICTURE '9999999'	// Nao Confirmados
					@ li, 109 PSAY aTotal4[6]	PICTURE '9999999'	// Total de Presentes
					@ li, 117 PSAY aTotal4[7]	PICTURE '9999999'	// Pagantes
					@ li, 125 PSAY aTotal4[8]	PICTURE '9999999'	// Isentos
					//@ li, 133 PSAY aTotal4[9]   PICTURE '9999999' // Ausentes
					@ li, 133 PSAY aTotal4[10]	PICTURE '9999999'	// Total de Aprovados
					@ li, 141 PSAY aTotal4[11]	PICTURE '9999999'	// Pagantes
					@ li, 149 PSAY aTotal4[12]	PICTURE '9999999'	// Isentos
					@ li, 157 PSAY aTotal4[13]	PICTURE '9999999'	// Nao Aprovados
					@ li, 165 PSAY aTotal4[14]	PICTURE '9999999'	// Treineiros
					@ li, 173 PSAY aTotal4[15]	PICTURE '9999999'	// Lista de Espera
					@ li, 181 PSAY aTotal4[16]	PICTURE '9999999'	// Total Matriculados
					@ li, 189 PSAY aTotal4[17]	PICTURE '9999999'	// Pagantes
					@ li, 197 PSAY aTotal4[18]	PICTURE '9999999'	// Isentos
					@ li, 205 PSAY aTotal4[19]	PICTURE '9999999'	// Pre-Matriculados
					li++
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica numero de vagas por Curso -  Denis Dias 07/03/05
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nPosQtd := aScan( aCurQtd, { |x| x[1]+x[3] == cCurso+cProsel } )
					if nPosQtd # 0
						nQuantd  := aCurQtd[nPosQtd,2]		// numero de vagas por Curso
					endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Pega percentagem em cima dos alunos matriculados e pagantes³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nPInscr  := aTotal4[1]/nQuantd				// Divisao do Numero de inscritos pelo numero de vagas do Curso => Porcentagem %
					nPInscrp := nPInscr *100
					nPInscrp := Transform( nPInscrp, "999.9")			// => Porcentagem %
					if lj!=0
						lj:=0
					endif
					li+=2
					@ li,000 PSAY STR0055 + SPACE(01) + nPInscrp + "%"//'Legenda:    TO - Total    PG - Pagantes    IS - Isentos    CO - Confirmados    NC - Não Confirmados    AU - Ausentes    NA - Não Aprovados    TR - Treineiros    LE - Lista de Espera    PM - Pré-Matriculados"
					li++
					@ li,000 PSAY __PrtThinLine()
					li++
					
					For nInd := 1 to Len( aTotal3 )
						aTotal3[nInd] += aTotal4[nInd]
					Next nInd
					
				next iCurso
			end
		end
		
		if mv_par11	== 1
			@ li,000 PSAY __PrtThinLine()
			li++
		endif
		
		li++
		
		@ li, 000 PSAY Left( STR0043 + '(' + cDesLocCur + ')', 65 ) //'Total da Unidade "
		@ li, 069 PSAY aTotal3[1]	PICTURE '9999999'	// Inscritos + Treineiros
		@ li, 077 PSAY aTotal3[2]	PICTURE '9999999'	// Pagantes
		@ li, 085 PSAY aTotal3[3]	PICTURE '9999999'	// Isentos
		@ li, 093 PSAY aTotal3[4]	PICTURE '9999999'	// Confirmados
		@ li, 101 PSAY aTotal3[5]	PICTURE '9999999'	// Nao confirmados
		@ li, 109 PSAY aTotal3[6]	PICTURE '9999999'	// Total de Presentes
		@ li, 117 PSAY aTotal3[7]	PICTURE '9999999'	// Pagantes
		@ li, 125 PSAY aTotal3[8]	PICTURE '9999999'	// Isentos
		//@ li, 133 PSAY aTotal3[9]	PICTURE '9999999'	// Ausentes
		@ li, 133 PSAY aTotal3[10]	PICTURE '9999999'	// Total de Aprovados
		@ li, 141 PSAY aTotal3[11]	PICTURE '9999999'	// Pagantes
		@ li, 149 PSAY aTotal3[12]	PICTURE '9999999'	// Isentos
		@ li, 157 PSAY aTotal3[13]	PICTURE '9999999'	// Nao Aprovados
		@ li, 165 PSAY aTotal3[14]	PICTURE '9999999'	// Treineiros
		@ li, 173 PSAY aTotal3[15]	PICTURE '9999999'	// Lista de Espera
		@ li, 181 PSAY aTotal3[16]	PICTURE '9999999'	// Total Matriculados
		@ li, 189 PSAY aTotal3[17]	PICTURE '9999999'	// Pagantes
		@ li, 197 PSAY aTotal3[18]	PICTURE '9999999'	// Isentos
		@ li, 205 PSAY aTotal3[19]	PICTURE '9999999'	// Pre-Matriculados
		
		lQuebra := .T.
		
		For nInd := 1 to Len( aTotal2 )
			aTotal2[nInd] += aTotal3[nInd]
		Next nInd
		
	EndDo
	
	li++
	
	@ li, 000 PSAY Left( STR0044 + '(' + cDesProSel + ')', 65) //'Total do Processo Seletivo "
	@ li, 069 PSAY aTotal2[1]	PICTURE '9999999'	// Inscritos + Treineiros
	@ li, 077 PSAY aTotal2[2]	PICTURE '9999999'	// Pagantes
	@ li, 085 PSAY aTotal2[3]	PICTURE '9999999'	// Isentos
	@ li, 093 PSAY aTotal2[4]	PICTURE '9999999'	// Confirmados
	@ li, 101 PSAY aTotal2[5]	PICTURE '9999999'	// Nao Confirmados
	@ li, 109 PSAY aTotal2[6]	PICTURE '9999999'	// Total de Presentes
	@ li, 117 PSAY aTotal2[7]	PICTURE '9999999'	// Pagantes
	@ li, 125 PSAY aTotal2[8]	PICTURE '9999999'	// Isentos
	//@ li, 133 PSAY aTotal2[9]	PICTURE '9999999'	// Ausentes
	@ li, 133 PSAY aTotal2[10]	PICTURE '9999999'	// Total de Aprovados
	@ li, 141 PSAY aTotal2[11]	PICTURE '9999999'	// Pagantes
	@ li, 149 PSAY aTotal2[12]	PICTURE '9999999'	// Isentos
	@ li, 157 PSAY aTotal2[13]	PICTURE '9999999'	// Nao Aprovados
	@ li, 165 PSAY aTotal2[14]	PICTURE '9999999'	// Treineiros
	@ li, 173 PSAY aTotal2[15]	PICTURE '9999999'	// Lista de Espera
	@ li, 181 PSAY aTotal2[16]	PICTURE '9999999'	// Total Matriculados
	@ li, 189 PSAY aTotal2[17]	PICTURE '9999999'	// Pagantes
	@ li, 197 PSAY aTotal2[18]	PICTURE '9999999'	// Isentos
	@ li, 205 PSAY aTotal2[19]	PICTURE '9999999'	// Pre-Matriculados
	//213
	For nInd := 1 to Len( aTotal2 )
		aTotal1[nInd] += aTotal2[nInd]
	Next nInd
	
	lQuebra := .T.
EndDo

li++

@ li, 000 PSAY STR0045 //'TOTAL GERAL"
@ li, 069 PSAY aTotal1[1]	PICTURE '9999999'	// Inscritos + Treineiros
@ li, 077 PSAY aTotal1[2]	PICTURE '9999999'	// Pagantes
@ li, 085 PSAY aTotal1[3]	PICTURE '9999999'	// Isentos
@ li, 093 PSAY aTotal1[4]	PICTURE '9999999'	// Confirmados
@ li, 101 PSAY aTotal1[5]	PICTURE '9999999'	// Nao Confirmados
@ li, 109 PSAY aTotal1[6]	PICTURE '9999999'	// Total de Presentes
@ li, 117 PSAY aTotal1[7]	PICTURE '9999999'	// Pagantes
@ li, 125 PSAY aTotal1[8]	PICTURE '9999999'	// Isentos
//@ li, 133 PSAY aTotal1[9]	PICTURE '9999999'	// Ausentes
@ li, 133 PSAY aTotal1[10]	PICTURE '9999999'	// Total de Aprovados
@ li, 141 PSAY aTotal1[11]	PICTURE '9999999'	// Pagantes
@ li, 149 PSAY aTotal1[12]	PICTURE '9999999'	// Isentos
@ li, 157 PSAY aTotal1[13]	PICTURE '9999999'	// Nao Aprovados
@ li, 165 PSAY aTotal1[14]	PICTURE '9999999'	// Treineiros
@ li, 173 PSAY aTotal1[15]	PICTURE '9999999'	// Lista de Espera
@ li, 181 PSAY aTotal1[16]	PICTURE '9999999'	// Total Matriculados
@ li, 189 PSAY aTotal1[17]	PICTURE '9999999'	// Pagantes
@ li, 197 PSAY aTotal1[18]	PICTURE '9999999'	// Isentos
@ li, 205 PSAY aTotal1[19]	PICTURE '9999999'	// Pre-Matriculados



If li > 55
	Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
	li := 09
	@ li,000 PSAY STR0024 + cDesProSel + " - " + cDesFase + " - " + cDPerlet//"Processo Seletivo  : "
	li++
	@ li,000 PSAY STR0025 + cDesLocCur //"Unidade do Curso : "
	li++
	@ li,000 PSAY __PrtThinLine()
	li++
Endif

li+=2
@ li,000 PSAY __PrtThinLine()
li++
@ li,000 PSAY STR0046 //'Legenda:    TO - Total    PG - Pagantes    IS - Isentos    CO - Confirmados    NC - Não Confirmados    AU - Ausentes    NA - Não Aprovados    TR - Treineiros    LE - Lista de Espera    PM - Pré-Matriculados"
li++
@ li,000 PSAY __PrtThinLine()
li++

If Li != 80
	roda(CbCont,cbtxt,cTamanho)
EnDif

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ ImpResumo³ Autor ³ LUIZ LOLO             ³ Data ³ 09/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 			  						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ PADRAO       						   					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION ImpResumo(lEnd,titulo,wnRel,cTamanho)

Local cLocal    := ""
Local cTipo		:= "#"
Local li		:= 80
Local nCount	:= 0
Local nPos		:= 0
Local i			:= 0
Local j			:= 0
Local k			:= 0
Local aRecs		:= {}
Local aSubs		:= {}
Local aTipos	:= { STR0047, STR0048, STR0049 } //"INSCRIÇÕES REALIZADAS"###"INSCRIÇÕES CONFIRMADAS"###"INSCRIÇÕES NÃO CONFIRMADAS"
Local aLocais	:= {}

Private m_pag	:= 1

titulo := STR0050 //"RESUMO GERAL"

DbSelectArea("TRB2")
DbGoTop()

count to nCount
DbGoTop()

if nCount == 0
	Return
endif

SetRegua(nCount)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta a matriz aLocais com todos os locais possiveis.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JA3->( dbSetOrder(1) )
JA3->( dbSeek( xFilial("JA3") ) )
while JA3->( !eof() ) .and. JA3->JA3_FILIAL == xFilial("JA3")
	
	aAdd( aLocais, { JA3->JA3_CODLOC, JA3->JA3_DESLOC, 0 } )
	
	JA3->( dbSkip() )
	
end

while !TRB2->( eof() )
	
	If lEnd
		li++
		@ prow()+1,001 PSAY STR0021 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	if li > 55
		Cabec(titulo,"","",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
		li := 07
	endif
	
	if cTipo <> TRB2->TIPTOT
		
		cTipo	:= TRB2->TIPTOT
		
		@ li,000 PSAY __PrtThinLine()
		@ ++li,000 psay PadC( aTipos[val(cTipo)], if( cTamanho == "M", 132, 220 ) )
		
		li+= 2
		
	endif
	
	aRecs := {}
	
	while TRB2->( !eof() ) .and. TRB2->TIPTOT == cTipo
		
		cLocal	:= TRB2->LOCCUR
		aSubs	:= {}
		
		aAdd( aRecs, { "1ª OPÇÃO - " + TRB2->DLOCCUR, {} } )
		
		AEval( aLocais, { |x| x[3] := 0 } )
		
		while TRB2->( !eof() ) .and. TRB2->TIPTOT == cTipo .and. TRB2->LOCCUR == cLocal
			
			IncRegua(STR0051) //"Emitindo Resumo Geral..."
			
			nPos := aScan( aLocais, { |x| x[1] == TRB2->LOCINS } )
			aLocais[nPos][3] ++
			
			TRB2->(dbSkip())
			
		end
		
		aRecs[len(aRecs)][2] := aClone( aLocais )
		
	end
	
	AEval( aLocais, { |x| x[3] := 0 } )
	aAdd( aRecs, { STR0052, aClone( aLocais ) } ) //"TOTAL GERAL"
	
	for i := 1 to len(aRecs) - 1
		for j := 1 to len(aRecs[i][2])
			aRecs[len(aRecs)][2][j][3] += aRecs[i][2][j][3]
		next j
	next i
	
	i := 1
	
	while i <= len( aRecs )
		
		for j := i to Min( Len( aRecs ), i + 4 )
			@ li,40*(j-i) psay Left( aRecs[j][1], 35 )
		next j
		@ ++li,000 PSAY __PrtThinLine()
		
		li++
		for k := 1 to len( aRecs[i][2] )
			for j := i to Min( Len( aRecs ), i + 4 )
				@ li,40*(j-i)		psay Left( aRecs[j][2][k][2], 25 )
				@ li,(40*(j-i))+26	psay Transform( aRecs[j][2][k][3], "@E 99,999,999")
			next j
			li++
			
			if li > 55
				Cabec(titulo,"","",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
				li := 07
				
				for j := i to Min( Len( aRecs ), i + 4 )
					@ li,40*(j-i) psay Left( aRecs[j][1], 35 )
				next j
				@ ++li,000 PSAY __PrtThinLine()
				li++
				
			endif
			
		next k
		
		li++
		
		i := Min( Len( aRecs ), i + 4 ) + 1
	end
	
end

if li > 59
	Cabec(titulo,"","",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
	li := 07
endif

li++
@ li,000 PSAY STR0053 + Alltrim( Transform( TRB3->NCOUNT, "@E 999999" ) ) //"TOTAL BOLETOS VENCIDOS: "
@ li,110 PSAY STR0054 + Alltrim( Transform( TRB4->NCOUNT, "@E 999999" ) ) //"POSSÍVEIS CONFIRMAÇÕES: "

If Li != 80
	roda( 0, "" , cTamanho)
EnDif

Return Nil

//Filtra elementos de Fase de e Fase até

Static Function AjustaSx(cPerg)
Local nTam:= 0
SX1->( dbSetOrder(1) )
nTam:=Len(SX1->X1_GRUPO)
if SX1->( dbSeek(Padr(cPerg,nTam)+"07")) .and. SX1->X1_F3<>"F6"
	RecLock("SX1",.F.)
	SX1->X1_F3 := "F6"
	SX1->( MsUnlock() )
	
endif

if SX1->( dbSeek(Padr(cPerg,nTam)+"08")) .and. SX1->X1_F3<>"F6"
	RecLock("SX1",.F.)
	SX1->X1_F3 := "F6"
	SX1->( MsUnlock() )
endif

Return



