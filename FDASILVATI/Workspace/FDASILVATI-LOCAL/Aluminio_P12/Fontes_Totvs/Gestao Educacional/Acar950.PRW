#include "Acar950.ch" 
#include "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Acar950  ³ Autor ³ Marcos Cesar          ³ Data ³ 17/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite o relatorio Lista de Espera.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Acar950()

Local cString		:= "JAR"
Local aOrd			:= { STR0001, STR0002 } //"Numero do RA"###"Nome do Aluno"
Local wnrel			:= "ACAR950"
Local cDesc1		:= STR0004 //"Emite a relacao da Lista de espera"
Local cDesc2		:= ""
Local cDesc3		:= ""

Private nLastKey	:= 0
Private Titulo		:= STR0003 //"Lista de Espera"
Private aReturn   := { STR0005, 1, STR0006, 2, 2, 1, "", 1 } //"Zebrado"###"Administracao"
Private cPerg		:= "ACR950"
Private nomeprog	:= "ACAR950"
Private cTamanho	:= "G"
Private cArqTmp	:= ""
                           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros :                       ³
//³                                                              ³
//³ mv_par01  // Curso Padrao de                                 ³
//³ mv_par02  // Curso Padrao ate                                ³
//³ mv_par03  // Ano Letivo de                                   ³
//³ mv_par04  // Ano Letivo ate                                  ³
//³ mv_par05  // Periodo do Ano de                               ³
//³ mv_par06  // Periodo do Ano ate                              ³
//³ mv_par07  // Area de                                         ³
//³ mv_par08  // Area ate                                        ³
//³ mv_par09  // Unidade de                                      ³
//³ mv_par10  // Unidade ate                                     ³
//³ mv_par11  // Turno de                                        ³
//³ mv_par12  // Turno ate                                       ³
//³ mv_par13  // Situacao (Pagos, Nao Pagos, Ambos)              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,cTamanho)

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
Processa( { || AcaTrb950() } )

// Chamada da rotina de impressao do relat¢rio...
RptStatus( { |lEnd| ProcRel950(@lEnd,wnrel,cString) }, Titulo)

dbSelectArea("JBM")
RetIndex("JBM")
dbSelectArea("JA2")
RetIndex("JA2")
dbSelectArea("JAH")
RetIndex("JAH")

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB950³ Autor ³ Marcos Cesar          ³ Data ³ 17/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ Especifico Academico              				              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AcaTrb950()

Local cQuery   := ""
Local cOrder   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       				     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[8] == 1
	cOrder := "CURSO, SITUACAO, NUMRA"
Else
	cOrder := "CURSO, SITUACAO, NOME"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query com os alunos que tem vaga reservada no JBM.                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par13 <> 2  // Diferente de Nao Pagos
	cQuery := "SELECT DISTINCT "
	cQuery += " JAF.JAF_COD    CURPAD , JAF.JAF_VERSAO VERSAO , JAF.JAF_DESC   DCURPAD, JAH.JAH_CODIGO CURSO, "
	cQuery += " JAH.JAH_DESC   DCURSO , JA2.JA2_NUMRA  NUMRA  , JA2.JA2_NOME   NOME   , JAR.JAR_ANOLET ANO  , "
	cQuery += " JAR.JAR_PERIOD PERIODO, JAH.JAH_UNIDAD UNIDADE, JA3.JA3_DESLOC DESLOC , JAH.JAH_TURNO  TURNO, "
	cQuery += " JA2.JA2_EMAIL  EMAIL  , JA2.JA2_FRESID FONE   , SE1.E1_EMISSAO DTINSC , SE1.E1_BAIXA   DTPAGTO, "
	cQuery += " '1' SITUACAO "
	cQuery += "From " + RetSQLName("JA2")+ " JA2 , " + RetSQLName("JAH")+ " JAH, "+ RetSQLName("JAR")+ " JAR, "
	cQuery += +RetSQLName("JAF")+" JAF, " +RetSQLName("JA3")+" JA3, " +RetSQLName("SE1")+" SE1, " + RetSQLName("JBM")+" JBM, "+RetSqlName("JB5")+" JB5 "
	
	cQuery += " Where JA3.JA3_FILIAL  = '" + xFilial("JA3") +"' and"
	cQuery += " SE1.E1_FILIAL   = '" + xFilial("SE1") +"' and"
	cQuery += " JA2.JA2_FILIAL  = '" + xFilial("JA2") +"' and"
	cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and"
	cQuery += " JAR.JAR_FILIAL  = '" + xFilial("JAR") +"' and"
	cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' and"
	cQuery += " JBM.JBM_FILIAL  = '" + xFilial("JBM") +"' and" 
	cQuery += " JB5.JB5_FILIAL  = '" + xFilial("JB5") +"' and"
	
	cQuery += " JAF.JAF_COD Between '" + mv_par01+ "' and '" + mv_par02 +"'"
	cQuery += " and JAR.JAR_ANOLET Between '" + mv_par03+ "' and '" + mv_par04 + "'"
	cQuery += " and JAR.JAR_PERIOD Between '" + mv_par05+ "' and '" + mv_par06 + "'"
	cQuery += " and JAF.JAF_AREA   Between '" + mv_par07+ "' and '" + mv_par08 +"' and "
	
	cQuery += " JAH.JAH_CURSO  = JAF.JAF_COD    and "
	cQuery += " JAH.JAH_VERSAO = JAF.JAF_VERSAO and "
	cQuery += " JAR.JAR_CODCUR = JAH.JAH_CODIGO and "
	cQuery += " JBM.JBM_CURSO = JAH.JAH_CODIGO and "
	cQuery += " JBM.JBM_TIPO = '2' and "
	cQuery += " JBM.JBM_CODIDE = JA2.JA2_NUMRA  and "
	cQuery += " SE1.E1_NRDOC = JAH.JAH_CODIGO and "
	cQuery += " SE1.E1_NUMRA = JA2.JA2_NUMRA and "
	cQuery += " JAH.JAH_UNIDAD Between '" + mv_par09+ "' and '" + mv_par10 +"' and "
	cQuery += " JA3.JA3_CODLOC = JAH.JAH_UNIDAD and "
	cQuery += " JAH.JAH_TURNO Between '" + mv_par11+ "' and '" + mv_par12 +"'"
	cQuery += " and  JB5.JB5_CODCUR = JAR.JAR_CODCUR
    cQuery += " and  JB5.JB5_PERLET = JAR.JAR_PERLET
    cQuery += " and  JB5.JB5_PARCEL = '01'
    cQuery += " and  JB5.JB5_MATPAG = '1'
	
	cQuery += " and JBM.D_E_L_E_T_ <> '*'"
	cQuery += " and JA2.D_E_L_E_T_ <> '*'"
	cQuery += " and JAH.D_E_L_E_T_ <> '*'"
	cQuery += " and JAR.D_E_L_E_T_ <> '*'"
	cQuery += " and JAF.D_E_L_E_T_ <> '*'"
	cQuery += " and JA3.D_E_L_E_T_ <> '*'"
	cQuery += " and SE1.D_E_L_E_T_ <> '*'"
	cQuery += " and JB5.D_E_L_E_T_ <> '*'"
	
	cQuery += " UNION "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Query com os alunos que estao na Lista de espera.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery += "SELECT DISTINCT "
	cQuery += " JAF.JAF_COD    CURPAD , JAF.JAF_VERSAO VERSAO , JAF.JAF_DESC   DCURPAD, JAH.JAH_CODIGO CURSO, "
	cQuery += " JAH.JAH_DESC   DCURSO , JA2.JA2_NUMRA  NUMRA  , JA2.JA2_NOME   NOME   , JAR.JAR_ANOLET ANO  , "
	cQuery += " JAR.JAR_PERIOD PERIODO, JAH.JAH_UNIDAD UNIDADE, JA3.JA3_DESLOC DESLOC , JAH.JAH_TURNO  TURNO, "
	cQuery += " JA2.JA2_EMAIL  EMAIL  , JA2.JA2_FRESID FONE   , SE1.E1_EMISSAO DTINSC , SE1.E1_BAIXA   DTPAGTO, "
	cQuery += " '2' SITUACAO "
	cQuery += "From " + RetSQLName("JA2")+ " JA2 , " + RetSQLName("JAH")+ " JAH, "+ RetSQLName("JAR")+ " JAR, "
	cQuery += +RetSQLName("JAF")+" JAF, " +RetSQLName("JA3")+" JA3, " +RetSQLName("SE1")+" SE1, " + RetSQLName("JBB") + " JBB, "+RetSqlName("JB5")+" JB5 "
	
	cQuery += " Where JA3.JA3_FILIAL  = '" + xFilial("JA3") +"' and"
	cQuery += " SE1.E1_FILIAL   = '" + xFilial("SE1") +"' and"
	cQuery += " JA2.JA2_FILIAL  = '" + xFilial("JA2") +"' and"
	cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and"
	cQuery += " JAR.JAR_FILIAL  = '" + xFilial("JAR") +"' and"
	cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' and"
	cQuery += " JBB.JBB_FILIAL  = '" + xFilial("JBB") +"' and"
	cQuery += " JB5.JB5_FILIAL  = '" + xFilial("JB5") +"' and"
	
	cQuery += " JAF.JAF_COD Between '" + mv_par01+ "' and '" + mv_par02 +"'"
	cQuery += " and JAR.JAR_ANOLET Between '" + mv_par03+ "' and '" + mv_par04 + "'"
	cQuery += " and JAR.JAR_PERIOD Between '" + mv_par05+ "' and '" + mv_par06 + "'"
	cQuery += " and JAF.JAF_AREA   Between '" + mv_par07+ "' and '" + mv_par08 +"' and "
	
	cQuery += " JAH.JAH_CURSO  = JAF.JAF_COD    and "
	cQuery += " JAH.JAH_VERSAO = JAF.JAF_VERSAO and "
	cQuery += " JAR.JAR_CODCUR = JAH.JAH_CODIGO and "
	cQuery += " SE1.E1_NRDOC = JAH.JAH_CODIGO and "
	cQuery += " SE1.E1_NUMRA = JA2.JA2_NUMRA and "
	cQuery += " JBB.JBB_CODCUR = JAH.JAH_CODIGO and "
	cQuery += " JBB.JBB_NUMRA = JA2.JA2_NUMRA and "
	cQuery += " JAH.JAH_UNIDAD Between '" + mv_par09+ "' and '" + mv_par10 +"' and "
	cQuery += " JA3.JA3_CODLOC = JAH.JAH_UNIDAD and "
	cQuery += " JAH.JAH_TURNO Between '" + mv_par11+ "' and '" + mv_par12 +"'"
	cQuery += " and  JB5.JB5_CODCUR = JAR.JAR_CODCUR
    cQuery += " and  JB5.JB5_PERLET = JAR.JAR_PERLET
    cQuery += " and  JB5.JB5_PARCEL = '01'
    cQuery += " and  JB5.JB5_MATPAG = '1'
	
	cQuery += " and JA2.D_E_L_E_T_ <> '*'"
	cQuery += " and JAH.D_E_L_E_T_ <> '*'"
	cQuery += " and JAR.D_E_L_E_T_ <> '*'"
	cQuery += " and JAF.D_E_L_E_T_ <> '*'"
	cQuery += " and JA3.D_E_L_E_T_ <> '*'"
	cQuery += " and SE1.D_E_L_E_T_ <> '*'"
	cQuery += " and JBB.D_E_L_E_T_ <> '*'"
	cQuery += " and JB5.D_E_L_E_T_ <> '*'"
	
	If mv_par13 == 3  // Igual a Ambos
		cQuery += " UNION "
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query com os alunos que nao pagaram a inscricao.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par13 <> 1  // Diferente de Pagos
	cQuery += "SELECT "
	cQuery += " JAF.JAF_COD    CURPAD , JAF.JAF_VERSAO VERSAO , JAF.JAF_DESC   DCURPAD, JAH.JAH_CODIGO CURSO, "
	cQuery += " JAH.JAH_DESC   DCURSO , JA2.JA2_NUMRA  NUMRA  , JA2.JA2_NOME   NOME   , JAR.JAR_ANOLET ANO  , "
	cQuery += " JAR.JAR_PERIOD PERIODO, JAH.JAH_UNIDAD UNIDADE, JA3.JA3_DESLOC DESLOC , JAH.JAH_TURNO  TURNO, "
	cQuery += " JA2.JA2_EMAIL  EMAIL  , JA2.JA2_FRESID FONE   , SE1.E1_EMISSAO DTINSC , SE1.E1_BAIXA   DTPAGTO, "
	cQuery += " '3' SITUACAO "
	cQuery += "From " + RetSQLName("JA2")+ " JA2 , " + RetSQLName("JAH")+ " JAH, "+ RetSQLName("JAR")+ " JAR, "
	cQuery += +RetSQLName("JAF")+" JAF, " +RetSQLName("JA3")+" JA3, " +RetSQLName("SE1")+" SE1, "+RetSqlName("JB5")+" JB5 "
	
	cQuery += " Where JA3.JA3_FILIAL  = '" + xFilial("JA3") +"' and"
	cQuery += " SE1.E1_FILIAL   = '" + xFilial("SE1") +"' and"
	cQuery += " JA2.JA2_FILIAL  = '" + xFilial("JA2") +"' and"
	cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and"
	cQuery += " JAR.JAR_FILIAL  = '" + xFilial("JAR") +"' and"
	cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' and"
	cQuery += " JB5.JB5_FILIAL  = '" + xFilial("JB5") +"' and"
	
	cQuery += " JAF.JAF_COD Between '" + mv_par01+ "' and '" + mv_par02 +"'"
	cQuery += " and JAR.JAR_ANOLET Between '" + mv_par03+ "' and '" + mv_par04 + "'"
	cQuery += " and JAR.JAR_PERIOD Between '" + mv_par05+ "' and '" + mv_par06 + "'"
	cQuery += " and JAF.JAF_AREA   Between '" + mv_par07+ "' and '" + mv_par08 +"' and "
	
	cQuery += " JAH.JAH_CURSO  = JAF.JAF_COD    and "
	cQuery += " JAH.JAH_VERSAO = JAF.JAF_VERSAO and "
	cQuery += " JAR.JAR_CODCUR = JAH.JAH_CODIGO and "
	cQuery += " SE1.E1_NRDOC = JAH.JAH_CODIGO and "
	cQuery += " SE1.E1_SALDO > 0 and "
	cQuery += " SE1.E1_NUMRA = JA2.JA2_NUMRA and "
	cQuery += " JAH.JAH_UNIDAD Between '" + mv_par09+ "' and '" + mv_par10 +"' and "
	cQuery += " JA3.JA3_CODLOC = JAH.JAH_UNIDAD and "
	cQuery += " JAH.JAH_TURNO Between '" + mv_par11+ "' and '" + mv_par12 +"'"
	cQuery += " and  JB5.JB5_CODCUR = JAR.JAR_CODCUR
    cQuery += " and  JB5.JB5_PERLET = JAR.JAR_PERLET
    cQuery += " and  JB5.JB5_PARCEL = '01'
    cQuery += " and  JB5.JB5_MATPAG = '1'
	
	cQuery += " and JA2.D_E_L_E_T_ <> '*'"
	cQuery += " and JAH.D_E_L_E_T_ <> '*'"
	cQuery += " and JAR.D_E_L_E_T_ <> '*'"
	cQuery += " and JAF.D_E_L_E_T_ <> '*'"
	cQuery += " and JA3.D_E_L_E_T_ <> '*'"
	cQuery += " and SE1.D_E_L_E_T_ <> '*'"
	cQuery += " and JB5.D_E_L_E_T_ <> '*'"
	
	cQuery += " GROUP BY JAF.JAF_COD, JAF.JAF_VERSAO, JAF.JAF_DESC, JAH.JAH_CODIGO, JAH.JAH_DESC, JA2.JA2_NUMRA, JA2.JA2_NOME, JAR.JAR_ANOLET, JAR.JAR_PERIOD, JAH.JAH_UNIDAD, JA3.JA3_DESLOC, JAH.JAH_TURNO, JA2.JA2_EMAIL, JA2.JA2_FRESID, SE1.E1_EMISSAO, SE1.E1_BAIXA "
EndIf

cQuery += "	Order by "+ cOrder
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)


TcSetField("TRB", "DTINSC" , "D", 8, 0)
TcSetField("TRB", "DTPAGTO", "D", 8, 0)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL950³ Autor ³ Marcos Cesar          ³ Data ³ 17/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ PADRAO												                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcRel950(lEnd,wnrel,cString)

Local nTipo		  := 0       
Local cCurso	  := ""
Local cPerLet    := "01"
Local cSituacao  := ""
Local Cabec1	  := ""
Local Cabec2	  := ""
Local CbCont
Local lAcaLogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
Local nVagas     := 0
Local nReservado := 0
Local nEspera    := 0
Local nSaldo     := 0
Local nNaoPagas  := 0
Local aImpressos := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := Iif(aReturn[4] == 1, 15, 18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li     := 80
m_pag  := 1
cbTxt  := Space(10)
cbCont := 0

//           1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

//                                                                                                                                            Data       Data
// RA                                                                             E-mail                                   Telefone           Inscricao  Pagto      Situacao
// XXXXXXXXXXXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX (XX)XXXXXXXXX-XXXX 99/99/9999 99/99/9999 XXXXXXXXXXXXXXXXXXXX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->(dbGoTop())
TRB->(SetRegua(RecCount()))

While TRB->(!Eof())
	cCurso     := TRB->CURSO
	nVagas     := 0
	nReservado := 0
	nEspera    := 0
	nSaldo     := 0
	nNaoPagas  := 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Soma o total de vagas do curso.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBO->(dbSetOrder(1))
	JBO->(dbSeek(xFilial("JBO") + cCurso + cPerLet))

	While JBO->JBO_FILIAL == xFilial("JBO") .And.;
			JBO->JBO_CODCUR == cCurso         .And.;
			JBO->JBO_PERLET == cPerLet        .And. JBO->(!Eof())
		nVagas += JBO->JBO_LIVRE

		JBO->(dbSkip())
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do cabecalho.                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAcaLogo
		Cabec(Titulo,cabec1,cabec2,nomeprog,cTamanho,Iif(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
	Else
		Cabec(Titulo,cabec1,cabec2,nomeprog,cTamanho,Iif(aReturn[4]==1,15,18))
	EndIf

	li := 07
	@ li,000 PSAY STR0007 + TRB->CURPAD + "/" + TRB->VERSAO + " - " + TRB->DCURPAD  // "Curso Padrão/Versão : "

	li++
	@ li,000 PSAY STR0008 + TRB->CURSO + " - " + TRB->DCURSO  // "Curso Vigente       : "
	
	li++
	@ li,000 PSAY STR0009 + TRB->PERIODO + "/" + TRB->ANO  // "Período/Ano         : "

	li++
	@ li,000 PSAY STR0010 + TRB->UNIDADE + " - " + AllTrim(TRB->DESLOC) + Space(5) + STR0011 + Tabela("F5", TRB->TURNO, .F.)  // "Unidade             : "###"Turno : "

	li++
	@ li,000 PSAY __PrtThinLine()

	li += 2
	@ li,000 PSAY STR0012  // "                                                                                                                                           Data       Data"
	
	li++
	@ li,000 PSAY STR0013  // "RA                                                                             E-mail                                   Telefone           Inscricao  Pagto      Situacao"

	li += 2

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quebra por Curso Vigente.                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While TRB->CURSO == cCurso .And. TRB->(!Eof())
		IncRegua()

		If lEnd
			@Prow()+1,001 PSAY STR0022  // "Cancelado pelo operador"
			Exit
		EndIf

		// ignora alunos ja impressos.
		if aScan( aImpressos, TRB->NUMRA ) > 0
			TRB->( dbSkip() )
			loop
		else
			aAdd( aImpressos, TRB->NUMRA )
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao do cabecalho.                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  	If li > 60
			If lAcaLogo
				Cabec(Titulo,cabec1,cabec2,nomeprog,cTamanho,Iif(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
			Else
				Cabec(Titulo,cabec1,cabec2,nomeprog,cTamanho,Iif(aReturn[4]==1,15,18))
			EndIf

			li := 7
			@ li,000 PSAY STR0012  // "                                                                                                                                           Data       Data"
	
			li++
			@ li,000 PSAY STR0013  // "RA                                                                             E-mail                                   Telefone           Inscricao  Pagto      Situacao"

			li += 2
	   EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Define a situacao do aluno e atualiza as variaveis de total.      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If     TRB->SITUACAO == "1"
			cSituacao := STR0014  // "Reservado"
			nReservado++

		ElseIf TRB->SITUACAO == "2"
			cSituacao := STR0015  // "Lista de Espera"
			nEspera++
		Else
			cSituacao := STR0016  // "Inscrição não paga"
			nNaoPagas++
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao dos dados do aluno.                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   	@ li,000 PSAY Left( TRB->NUMRA + " - " + TRB->NOME, 77 )
		@ li,079 PSAY Left( TRB->EMAIL, 39 )
		@ li,120 PSAY TRB->FONE Picture "@R (99)9999-9999"
		@ li,139 PSAY TRB->DTINSC
		@ li,150 PSAY TRB->DTPAGTO
		@ li,161 PSAY cSituacao
		li++      

		TRB->(dbskip())
	EndDo

	If lEnd
		Exit
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula o saldo de vagas.                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nSaldo := nVagas - nReservado - nEspera

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao dos totais.                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	li++
	@ li,000 PSAY __PrtThinLine()

	li++
  	@ li,000 PSAY STR0017 + Transform(nVagas, "@E 9,999")      // "Vagas                : "

	li++
  	@ li,000 PSAY STR0018 + Transform(nReservado, "@E 9,999")  // "Reservado            : "

	li++
  	@ li,000 PSAY STR0019 + Transform(nEspera, "@E 9,999")     // "Lista de Espera      : "

	li++
  	@ li,000 PSAY STR0020 + Transform(nSaldo, "@E 9,999")      // "Saldo                : "

	If mv_par13 <> 1  // Diferente de Pagos
		li++
  		@ li,000 PSAY STR0021 + Transform(nNaoPagas, "@E 9,999")   // "Inscrições não pagas : "
	EndIf

	li++
	@ li,000 PSAY __PrtThinLine()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do rodape.                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If li != 80
	Roda(CbCont,cbtxt,cTamanho)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	dbCommitAll()
	Set Printer To
	OurSpool(wnrel)
EndIf

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectarea("TRB")
dbCloseArea()

Return Nil