#INCLUDE "acar070.ch" 
#include "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR070  ³ Autor ³ Gustavo Henrique      ³ Data ³ 07/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Bolsas Concedidas							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Gestao Educacional   							          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR070()            	                                  

Local cString:= "JBE"
Local aOrd	 := {}
Local titulo := STR0001 // "Relação de Bolsas Concedidas"
Local cDesc1 := STR0002 // "Emite a relação de alunos com bolsas concecidas, "
Local cDesc2 := STR0003 // "conforme os parâmetros informados."
Local cDesc3 := ""
Local Tamanho:= "G"

Private cArqTmp := ""
Private aReturn := { STR0004, 1, STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administração"
Private cPerg   := "ACR070"
Private wnrel   := "ACAR070"
Private nomeprog:= "ACAR070"
Private nLastKey:= 0
Private m_pag   := 1
Private lTipDes := JC5->( FieldPos( "JC5_TIPDES" ) ) > 0
Private lNRLote := JC5->( FieldPos( "JC5_NRLOTE" ) ) > 0
Private cArqTRB    := ""
Private cInd1TRB   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Unidade De                                   ³
//³ mv_par02	 // Unidade Ate                                  ³
//³ mv_par03	 // Area De                                      ³
//³ mv_par04	 // Area Ate                                     ³
//³ mv_par05	 // Curso Padrao De                              ³
//³ mv_par06	 // Curso Padrao Ate                             ³
//³ mv_par07	 // Ano Letivo De                                ³
//³ mv_par08	 // Periodo do Ano De                            ³
//³ mv_par09	 // Situacao                                     ³
//³ mv_par10	 // Bolsa De		                             ³
//³ mv_par11	 // Bolsa Ate 			                         ³
//³ mv_par12	 // Tipo da Bolsa De                             ³
//³ mv_par13	 // Tipo da Bolsa Ate                            ³
//³ mv_par14	 // Cód do Tipo de Desconto de                   ³
//³ mv_par15	 // Cód do Tipo de Desconto ate                  ³
//³ mv_par16	 // Numero do Lote De                            ³
//³ mv_par17	 // Numero do Lote Ate                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa o ajuste de dicionario de Dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSx()

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho)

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
Processa({||ACATRB070() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL070(@lEnd,titulo,wnRel,tamanho)})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACATRB070 ³ Autor ³ Gustavo Henrique     ³ Data ³ 07/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACATRB070()
Local cArea      := ""
Local cQuery     := ""     
Local aCampoTRb  := {	{ "AREA",    "C",  TamSX3("JAF_AREA")[1]   , 0},;                                                 
						{ "DAREA",   "C",  TamSX3("JAG_DESC")[1]   , 0},;
						{ "UNIDAD",  "C",  TamSX3("JAH_UNIDAD")[1] , 0},;
						{ "DUNIDAD", "C",  TamSX3("JA3_DESLOC")[1] , 0},;
						{ "CURSO",   "C",  TamSX3("JAF_COD")[1]    , 0},;
						{ "DCURSO",  "C",  TamSX3("JAF_DESC")[1]   , 0},;
						{ "ANOLET",  "C",  TamSX3("JBE_ANOLET")[1] , 0},;						
						{ "PERIOD",  "C",  TamSX3("JBE_PERIOD")[1] , 0},;				
						{ "CODCUR",  "C",  TamSX3("JBE_CODCUR")[1] , 0},;
						{ "HABILI",  "C",  TamSX3("JBE_HABILI")[1] , 0},;
						{ "DHABILI", "C",  TamSX3("JDK_DESC")[1]   , 0},;
						{ "DCODCUR", "C",  TamSX3("JAH_DESC")[1]   , 0},;
						{ "PERLET",  "C",  TamSX3("JBE_PERLET")[1] , 0},;
						{ "TURMA",   "C",  TamSX3("JBE_TURMA")[1]  , 0},;
						{ "NUMRA",   "C",  TamSX3("JBE_NUMRA")[1]  , 0},;
						{ "NOME",    "C",  TamSX3("JA2_NOME")[1]   , 0},;     
						{ "PERBOL",  "N",  TamSX3("JC5_PERBOL")[1] , 0},;			
						{ "VLRBOL",  "N",  TamSX3("JC5_VLRBOL")[1] , 0},;
						{ "DTVAL1",  "D",  TamSX3("JC5_DTVAL1")[1] , 0},;
						{ "DTVAL2",  "D",  TamSX3("JC5_DTVAL2")[1] , 0},;
						{ "TIPBOL",  "C",  TamSX3("JC5_TIPBOL")[1] , 0},;
						{ "DTIPBOL", "C",  TamSX3("JC4_DESC")[1]   , 0},;
						{ "VERSAO",  "C",  TamSX3("JC4_VERSAO")[1] , 0},;
						{ "VERBOL",  "C",  TamSX3("JC5_VERBOL")[1] , 0},;
						{ "CMPREL",  "C",  TamSX3("JC4_CMPREL")[1] , 0},;
						{ "SITUAC",  "C",  TamSX3("JBE_SITUAC")[1] , 0}}  
										 
ProcRegua(3)
IncProc()
cQuery := "SELECT DISTINCT JAH.JAH_UNIDAD UNIDAD , JA3.JA3_DESLOC DUNIDAD , "
cQuery += "JAF.JAF_COD CURSO     , JAF.JAF_DESC DCURSO   , JBE.JBE_ANOLET ANOLET , JBE.JBE_PERIOD PERIOD  , " 
cQuery += "JBE.JBE_CODCUR CODCUR , JBE.JBE_HABILI HABILI , JAH.JAH_DESC DCODCUR  , "
cQuery += "JBE.JBE_PERLET PERLET , JBE.JBE_TURMA TURMA   , JBE.JBE_NUMRA NUMRA   , JA2.JA2_NOME NOME      , "
cQuery += "JC5.JC5_PERBOL PERBOL , JC5.JC5_VLRBOL VLRBOL , JC5.JC5_DTVAL1 DTVAL1 , JC5.JC5_DTVAL2 DTVAL2  , "
cQuery += "JC5.JC5_TIPBOL TIPBOL , JC4.JC4_DESC DTIPBOL  , JBE.JBE_SITUAC SITUAC  "
cQuery += Iif(JC4->(FieldPos('JC4_VERSAO'))>0,", JC4.JC4_VERSAO VERSAO ","")
cQuery += Iif(JC5->(FieldPos('JC5_VERBOL'))>0," ,JC5.JC5_VERBOL VERBOL ","")
cQuery += Iif(JC4->(FieldPos('JC4_CMPREL'))>0,", JC4.JC4_CMPREL CMPREL ","")
cQuery += " FROM " 
cQuery += RetSqlName('JAH') + " JAH, "
cQuery += RetSqlName('JBE') + " JBE, "
cQuery += RetSqlName('JA3') + " JA3, "
cQuery += RetSqlName('JAF') + " JAF, "
cQuery += RetSqlName('JA2') + " JA2, "
cQuery += RetSqlName('JC5') + " JC5, "
cQuery += RetSqlName('JC4') + " JC4, "
cQuery += RetSqlName('JAR') + " JAR "
cQuery += " WHERE "
cQuery += " 		JAH.JAH_FILIAL = '" + xFilial('JAH') + "'"
cQuery += " 	AND JA3.JA3_FILIAL = '" + xFilial('JA3') + "'"
cQuery += " 	AND JAF.JAF_FILIAL = '" + xFilial('JAF') + "'"
cQuery += " 	AND JBE.JBE_FILIAL = '" + xFilial('JBE') + "'"
cQuery += " 	AND JA2.JA2_FILIAL = '" + xFilial('JA2') + "'"
cQuery += " 	AND JC5.JC5_FILIAL = '" + xFilial('JC5') + "'"
cQuery += " 	AND JC4.JC4_FILIAL = '" + xFilial('JC4') + "'"
cQuery += " 	AND JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
cQuery += " 	AND JAF.JAF_COD = JAH.JAH_CURSO "
cQuery += "     AND JAF.JAF_VERSAO = JAH.JAH_VERSAO "
cQuery += " 	AND JAH.JAH_CODIGO = JBE.JBE_CODCUR "
cQuery += " 	AND JAH.JAH_UNIDAD = JA3.JA3_CODLOC "
cQuery += " 	AND JBE.JBE_NUMRA = JA2.JA2_NUMRA "
cQuery += " 	AND JA2.JA2_NUMRA = JC5.JC5_NUMRA "
cQuery += "		AND JC5.JC5_TIPBOL = JC4.JC4_COD "
cQuery += "		AND JC5.JC5_CURSO = JAH.JAH_CODIGO "
cQuery += "		AND JC5.JC5_VERBOL = JC4.JC4_VERSAO "
cQuery += "		AND JC5.JC5_VERBOL = JC4.JC4_VERSAO "
cQuery += " 	AND JAR.JAR_CODCUR = JBE.JBE_CODCUR "   
cQuery += " 	AND JAR.JAR_ANOLET = JBE.JBE_ANOLET "
cQuery += " 	AND JAR.JAR_PERIOD = JBE.JBE_PERIOD "
cQuery += " 	AND 	((JAR.JAR_DATA1 BETWEEN JC5.JC5_DTVAL1 AND JC5.JC5_DTVAL2) OR "
cQuery += " 			(JAR.JAR_DATA2 BETWEEN JC5.JC5_DTVAL1 AND JC5.JC5_DTVAL2) OR "
cQuery += " 			(JC5.JC5_DTVAL1 BETWEEN JAR.JAR_DATA1 AND JAR.JAR_DATA2) OR  "
cQuery += " 			(JC5.JC5_DTVAL2 BETWEEN JAR.JAR_DATA1 AND JAR.JAR_DATA2)) "
cQuery += "		AND JAF.JAF_AREA BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "'"
cQuery += "		AND JAF.JAF_COD BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
cQuery += "		AND JAH.JAH_CURSO BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
cQuery += "		AND JAH.JAH_UNIDAD BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "'"
cQuery += "		AND JBE.JBE_ANOLET = '" + mv_par07 + "'"
cQuery += "		AND JBE.JBE_PERIOD = '" + mv_par08 + "'"
cQuery += "		AND JBE.JBE_ATIVO IN ('1','2','5') "
cQuery += "		AND JC5.JC5_TIPBOL BETWEEN '" + mv_par10 + "' AND '" + mv_par11 + "'"
cQuery += "		AND JC4.JC4_TPCONV BETWEEN '" + mv_par12 + "' AND '" + mv_par13 + "'"
if mv_par09 # 3
	cQuery += " AND JBE.JBE_SITUAC = '" + AllTrim( Str( mv_par09 ) ) + "' "
endif

If lTipDes
	cQuery += " AND JC5.JC5_TIPDES BETWEEN '" + mv_par14 + "' AND '" + mv_par15 + "'"
EndIf

If lNRLote
	cQuery += " AND JC5.JC5_NRLOTE BETWEEN '" + mv_par16 + "' AND '" + mv_par17 + "'"
EndIf
cQuery += " 	AND JAH.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JA3.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAF.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JBE.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JA2.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JC5.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JC4.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAR.D_E_L_E_T_ = ' ' "
cQuery += "ORDER BY JAH.JAH_UNIDAD, JAF.JAF_COD"
cQuery := ChangeQuery(cQuery)

IncProc()

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TR1", .F., .T.)
TcSetField("TR1","DTVAL1","D",8,0)
TcSetField("TR1","DTVAL2","D",8,0)
TcSetField("TR1","PERBOL","N",TamSX3("JC5_PERBOL")[1],TamSX3("JC5_PERBOL")[2])
TcSetField("TR1","VLRBOL","N",TamSX3("JC5_VLRBOL")[1],TamSX3("JC5_VLRBOL")[2])

//Ordena o arquivo temporario por 'Area' do curso.
//Implementado devido a remocao dos campos JAF_AREA da clausula ORDER BY
//Cria um arquivo TRB para apoio, utilizando o indice criado abaixo
cArqTRB := CriaTrab(aCampoTRB, .T.)
dbUseArea(.T.,,cArqTRB,"TRB",.F.)	
cInd1TRB := CriaTrab(Nil, .F.)      
IndRegua("TRB",cInd1TRB,"AREA + UNIDAD + CURSO",,,"Indexando Arquivo de Trabalho..")  

           
//Grava no arquivo de trabalho o resultado da query
dbSelectArea('TR1')
TR1->(dbGoTop())
dbSelectArea('TRB')
While TR1->(!Eof())
    //Coleta codigo da area
    cQuery := "SELECT DISTINCT JAF_AREA AREA FROM " + retsqlname('JAF')
    cQuery += " WHERE JAF_FILIAL = '" + xFilial('JAF') + "'"
    cQuery += " AND JAF_COD = '" + alltrim(TR1->CURSO) + "'"
    cQuery += " AND JAF_AREA <> ' ' AND D_E_L_E_T_ <> '*' "                       
    dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYAR", .F., .T.)
    cArea := alltrim(QRYAR->AREA)
    QRYAR->(dbCloseArea())    
  
    RecLock('TRB',.T.)
    TRB->AREA    :=    	cArea
	TRB->DAREA   := 	alltrim(Posicione("JAG",1,xFilial("JAG")+TRB->AREA,"JAG_DESC"))
	TRB->UNIDAD  := 	TR1->UNIDAD
	TRB->DUNIDAD := 	TR1->DUNIDAD
	TRB->CURSO   := 	TR1->CURSO  
	TRB->DCURSO  := 	TR1->DCURSO
	TRB->ANOLET  := 	TR1->ANOLET
	TRB->PERIOD  := 	TR1->PERIOD 
    TRB->CODCUR  :=    	TR1->CODCUR
	TRB->HABILI  :=  	TR1->HABILI 
	TRB->DHABILI :=	    alltrim(Posicione('JDK',1,xFilial('JDK')+TR1->HABILI,'JDK_DESC'))
	TRB->DCODCUR :=	    TR1->DCODCUR
	TRB->PERLET  := 	TR1->PERLET 
	TRB->TURMA   := 	TR1->TURMA 
	TRB->NUMRA   := 	TR1->NUMRA 
	TRB->NOME    := 	TR1->NOME  
	TRB->PERBOL	 := 	TR1->PERBOL	 
	TRB->VLRBOL	 := 	TR1->VLRBOL	 
	TRB->DTVAL1	 := 	TR1->DTVAL1	 
	TRB->DTVAL2	 := 	TR1->DTVAL2	 
	TRB->TIPBOL	 := 	TR1->TIPBOL	 
	TRB->DTIPBOL := 	TR1->DTIPBOL 
	TRB->SITUAC  :=		TR1->SITUAC 
	If JC4->( FieldPos( 'JC4_VERSAO' ) ) > 0
		TRB->VERSAO := TR1->VERSAO
	Endif
	If JC5->( FieldPos( 'JC5_VERBOL' ) ) > 0
		TRB->VERBOL :=	TR1->VERBOL
	Endif
	If JC4->( FieldPos( 'JC4_CMPREL' ) ) > 0
		TRB->CMPREL := 	TR1->CMPREL
	Endif 
	TRB->(msUnlock())     
	TR1->(dbSkip())
EndDo
     
TR1->(dbCloseArea())
TRB->(dbSetIndex(cInd1TRB + OrdBagExt()))
TRB->(dbGoTop())
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PROCREL070 ³ Autor ³ Gustavo Henrique    ³ Data ³ 07/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PROCREL070()    										      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR070   	  							                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PROCREL070(lEnd,titulo,wnRel,tamanho)

local aSx3Box    := RetSX3Box( Posicione( "SX3", 2, "JBE_SITUAC", "X3CBox()" ),,, 1 )
local cUnidade   := ""
local cArea      := ""
local cCurso     := ""
local cabec1     := ""
local cabec2     := ""
local cbCont     := ""
local cbTXT      := ""
local nTotUnid   := 0
local nTotArea   := 0
local nTotCurso  := 0
local nTotGUnid  := 0
local nTotGArea  := 0
local nTotGCurso := 0
local li         := 80
local lACALogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
Local cText 	 := ""


/*
0  	      1		    2 		  3		    4	      5		    6		  7		    8		  9		    100       1         2         3         4         5         6         7         8         9         200       1         2         3         4         5         6
012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Area         : XXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
Unidade      : XXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
Curso Padrão : XXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Curso                                   Serie  Habilitacao              Turma  Nome                                   % Bolsa       Valor   Val. De  Val. Ate  Tipo                           Versao   Situacao
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX (999999)    XX  XXXXXXXXXXXXXXX (999999)   XXX  XXXXXXXXXXXXXXXXXXXX (999999999999999)  999,99  999,999.99  99/99/99  99/99/99  XXXXXXXXXXXXXXXXXXXX (XXXXXX)  XXXXXX   XXXXXXXXXXXXXXX
*/
                      
cbTxt  := Space(10)
cbCont := 00

Titulo := Titulo + " - " + STR0023 + RTrim( mv_par07 ) + RTrim( mv_par08 )

                        
DbSelectArea("TRB")

DbGoTop()
SetRegua(RecCount()) 

do while TRB->(!Eof())

	if lEnd
		li++
		@ PROW()+1,001 PSAY STR0012 //"CANCELADO PELO OPERADOR"
		Exit
	endif
	
	cArea    := TRB->AREA
	cUnidade := TRB->UNIDAD
    cCurso   := TRB->CURSO
             
   	if li > 50 
   
		If lACALogo
			Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDAD))
		Else
			Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
		Endif
		
		li := 06
		
	else	

	    li++
		@ li,000 PSAY __PrtThinLine()
		li++		
		
	endif	    
	                                                                 

	
	// Area         :		|| Unidade      : 		|| Curso Padrão :
	@ li,000 PSAY STR0013 + TRB->AREA + " - " + Posicione("JAG",1,xFilial("JAG")+TRB->AREA,"JAG_DESC")
	@ li,060 PSAY STR0014 + TRB->UNIDAD + " - " + RTrim( TRB->DUNIDAD )
	@ li,120 PSAY STR0015 + TRB->CURSO + " - " + TRB->DCURSO
	li++
	
	@ li,000 PSAY __PrtThinLine()
	li++
	
	// Curso                                                       Per. Letivo  Turma  Nome                                                             % Bolsa       Valor  Validade De  Validade Ate  Tipo                                               Situacao	
	@ li,000 PSAY STR0016   
    li++	

	@ li,000 PSAY __PrtThinLine()
	li++

  	do while TRB->( ! eof() .and. cArea + cUnidade + cCurso == AREA + UNIDAD + CURSO )

		IncRegua()
		
	   	if li > 55 

			@ ++li,000 PSAY STR0024	//"Continua..."
	   		
			If lACALogo
				Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDAD))
			Else
				Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
			Endif
			li := 06

			@ li++,000 PSAY STR0025	//"...continuação"
			li++
			// Curso                                                       Per. Letivo  Turma  Nome                                                             % Bolsa       Valor  Validade De  Validade Ate  Tipo                                               Situacao	
			@ li++,000 PSAY STR0016
			@ li++,000 PSAY __PrtThinLine()
		endif
		
		@ li,000 PSAY Left( RTrim( TRB->DCODCUR ), 20 ) + " (" + AllTrim(TRB->CODCUR) + ")"
		@ li,043 PSAY TRB->PERLET
		@ li,047 PSAY Left( RTrim( TRB->DHABILI ), 15 ) + " (" + AllTrim(TRB->HABILI) + ")"
		@ li,074 PSAY AllTrim(TRB->TURMA)
		@ li,079 PSAY Left( RTrim( TRB->NOME ), 20 ) + " (" + AllTrim(TRB->NUMRA) + ")"
		@ li,119 PSAY Transform( TRB->PERBOL, "@E 999.99" )
		@ li,127 PSAY Transform( TRB->VLRBOL, "@E 999,999.99" )
	 	@ li,139 PSAY TRB->DTVAL1
	 	@ li,149 PSAY TRB->DTVAL2
	 	@ li,159 PSAY Left( RTrim( TRB->DTIPBOL ), 20 ) + "(" + TRB->TIPBOL + ")"
		If JC5->( FieldPos( 'JC5_VERBOL' ) ) > 0
		 	@ li,190 PSAY TRB->VERBOL
		Endif
	 	@ li,199 PSAY Pad(Upper( RTrim(aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->SITUAC } )][3]) ), 6) 	// descricao da situacao.
	 	
		If JC4->( FieldPos( 'JC4_CMPREL' ) ) > 0
		 	If !Empty( TRB->CMPREL )
				// Executa o Complemento do relatorio
				cText := Eval( &( "{ ||" + TRB->CMPREL + "}" ) )
				li += 2
				@ li,000 PSAY cText
				li++
			EndIf
		Endif
	 	
	 	nTotUnid  ++
	 	nTotArea  ++
	 	nTotCurso ++

		li++                

    	TRB->( dbSkip() )
		   		
	enddo

	@ li,000 PSAY __PrtThinLine()
	li++
	
	if cArea + cUnidade + cCurso # TRB->( AREA + UNIDAD + CURSO )
		@ li,000 PSAY STR0018 + AllTrim( Str( nTotArea ) )		// Total de Alunos por Area:
	    li ++
		nTotGArea += nTotArea
		nTotArea  := 0

		@ li,000 PSAY STR0017 + AllTrim( Str( nTotUnid ) )		// Total de Alunos por Unidade:
	    li ++
		nTotGUnid += nTotUnid
		nTotUnid  := 0

		@ li,000 PSAY STR0019 + AllTrim( Str( nTotCurso ) )	// Total de Alunos por Curso:
	    li ++
	    nTotGCurso += nTotCurso
		nTotCurso  := 0
	endif

	@ li,000 PSAY __PrtThinLine()
	li++                         

enddo

li++
@ li,000 PSAY __PrtThinLine()
li++                         
@ li,000 PSAY STR0021 + AllTrim( Str( nTotGArea ) )		// Total Geral de Alunos por Area:
li ++	
@ li,000 PSAY STR0020 + AllTrim( Str( nTotGUnid ) )		// Total Geral de Alunos por Unidade:
li ++	
@ li,000 PSAY STR0022 + AllTrim( Str( nTotGCurso ) )		// Total Geral de Alunos por Curso:
li++
@ li,000 PSAY __PrtThinLine()

if Li != 80
	roda(CbCont,cbtxt,Tamanho)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
iif(Select('TRB')>0,TRB->(dbCloseArea()),Nil)
Iif(File(cArqTRB + GetDBExtension()),FErase(cArqTRB  + GetDBExtension()) ,Nil)
Iif(File(cInd1TRB + OrdBagExt())     ,FErase(cInd1TRB  + OrdBagExt()     ) ,Nil)  

Return( NIL )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Cesar A. Bianchi    º Data ³  22/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza o ajuste do dicionario de dados.                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso 	 ³ ACAR070   	  							                  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSx()
Local aCampos := {}
Local nI

// -- Adiciona novas perguntas do relatorio  -- Rodrigo Gomes - 22/12/05
PutSx1(cPerg,"12",STR0026  ," "," ","mv_chc" ,"C",TamSX3("JC4_TPCONV")[1],0,0,"G",'',"",,,"mv_par12",,,,,,,,,,,,,,,,,,,,".ACA515.") //"Tipo da bolsa de"
PutSx1(cPerg,"13",STR0027 ," "," ","mv_chd" ,"C",TamSX3("JC4_TPCONV")[1],0,0,"G",'',"",,,"mv_par13",,,,,,,,,,,,,,,,,,,,".ACA515.") //"Tipo da bolsa até"

If lTipDes
	PutSx1(cPerg,"14",STR0028  ," "," ","mv_che" ,"C",TamSX3("JGY_TIPDES")[1],0,0,"G","Vazio() .or. ExistCpo('JGY')","JGY" ,,,"mv_par14") //"Cód do Tipo de Desconto de"
	PutSx1(cPerg,"15",STR0029 ," "," ","mv_chf" ,"C",TamSX3("JGY_TIPDES")[1],0,0,"G","'Z' $ MV_PAR15 .OR. ExistCpo('JGY')","JGY" ,,,"mv_par15") //"Cód do Tipo de Desconto até"
EndIf

If lNRLote
	PutSx1(cPerg,"16",STR0030  ," "," ","mv_chg" ,"C",TamSX3("JGW_NRLOTE")[1],0,0,"G","Vazio() .or. ExistCpo('JGY')","JGW001" ,,,"mv_par16") //"Número do Lote de"
	PutSx1(cPerg,"17",STR0031 ," "," ","mv_chh" ,"C",TamSX3("JGW_NRLOTE")[1],0,0,"G","'Z' $ MV_PAR17 .OR. ExistCpo('JGW')","JGW001" ,,,"mv_par17") //"Número do Lote ate"
EndIf


//Corrige a descricao do campo "Bolsa de" e "Bolsa Ate"
dbSelectArea('SX1')
SX1->(dbSetOrder(1))
if SX1->(dbSeek('ACR070    10')) .and. alltrim(SX1->X1_PERGUNT) != 'Bolsa De:'
	RecLock('SX1',.F.)
	SX1->X1_PERGUNT := 'Bolsa De:'
	SX1->(msUnlock())
Endif
if SX1->(dbSeek('ACR070    11')) .and. alltrim(SX1->X1_PERGUNT) != 'Bolsa Ate:'
	RecLock('SX1',.F.)
	SX1->X1_PERGUNT := 'Bolsa Ate:'
	SX1->(msUnlock())
Endif

//Limpa o valid do MV_PAR12 e MV_PAR13
if SX1->(dbSeek('ACR070    12')) .and. !Empty(SX1->X1_VALID)
	RecLock('SX1',.F.)
	SX1->X1_VALID := ''
	SX1->(msUnlock())
Endif
if SX1->(dbSeek('ACR070    13')) .and. !Empty(SX1->X1_VALID)
	RecLock('SX1',.F.)
	SX1->X1_VALID := ''
	SX1->(msUnlock())
Endif

//Corrige a consulta padrao dos campos "Bolsa de" e "Bolsa Ate"
dbSelectArea('SX1')
SX1->(dbSetOrder(1))
if SX1->(dbSeek('ACR070    10')) .and. alltrim(SX1->X1_F3) != 'JC4002'
	RecLock('SX1',.F.)
	SX1->X1_F3 := 'JC4002'
	SX1->(msUnlock())
Endif
if SX1->(dbSeek('ACR070    11')) .and. alltrim(SX1->X1_F3) != 'JC4002'
	RecLock('SX1',.F.)
	SX1->X1_F3 := 'JC4002'
	SX1->(msUnlock())
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a consulta padrao JAI002³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SXB')
SXB->(dbSetOrder(1))
if SXB->(!dbSeek('JC4002'))
	aCampos := {}
	aAdd( aCampos, {"JC4002","1","01","DB","Bolsas"       		   ,"Bolsas"               ,"Bolsas"               	,"JC4"           ," "} )
	aAdd( aCampos, {"JC4002","2","01","01","Codigo Bolsa" 		   ,"Codigo Beca" 		   ,"Schol. Code"  			,"   "           ," "} )
	aAdd( aCampos, {"JC4002","2","02","02","Desc. Bolsa" 		   ,"Desc. Beca" 		   ,"Schlrshpdesc"  		,"   "           ," "} )                                                                                                                                            
	aAdd( aCampos, {"JC4002","4","01","01","Codigo Bolsa" 		   ,"Codigo Beca" 		   ,"Schol. Code"          	,"JC4_COD"   	 ," "} )
	aAdd( aCampos, {"JC4002","4","01","02","Desc. Bolsa" 		   ,"Desc. Beca" 		   ,"Schlrshpdesc"         	,"JC4_DESC"      ," "} )                                                                                                                                       
	aAdd( aCampos, {"JC4002","4","02","01","Codigo Bolsa" 		   ,"Codigo Beca" 		   ,"Schol. Code"          	,"JC4_COD"   	 ," "} )
	aAdd( aCampos, {"JC4002","4","02","02","Desc. Bolsa" 		   ,"Desc. Beca" 		   ,"Schlrshpdesc"         	,"JC4_DESC"      ," "} )		
	aAdd( aCampos, {"JC4002","5","01","  "," "                    ," "                    ," "                    	,"JC4->JC4_COD"  ," "} )   
	
	For nI := 1 to len(aCampos)
		SXB->( Reclock("SXB", .T.) )
		SXB->XB_ALIAS   := aCampos[nI, 1]
		SXB->XB_TIPO    := aCampos[nI, 2]
		SXB->XB_SEQ     := aCampos[nI, 3]
		SXB->XB_COLUNA  := aCampos[nI, 4]
		SXB->XB_DESCRI  := aCampos[nI, 5]
		SXB->XB_DESCSPA := aCampos[nI, 6]
		SXB->XB_DESCENG := aCampos[nI, 7]
		SXB->XB_CONTEM  := aCampos[nI, 8]
		SXB->XB_WCONTEM := aCampos[nI, 9]
		SXB->( MsUnlock() )
	next nI
endif 



Return
