#INCLUDE "ACAR110.CH"
#include "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ ACAR110  ณ Autor ณ Gustavo Henrique      ณ Data ณ 18/07/03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Relatorio de Documentos Pendentes do Aluno                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso		 ณ Gestao Educacional   							          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ PROGRAMADOR  ณ DATA   ณ BOPS ณ  MOTIVO DA ALTERACAO                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ              ณ        ณ      ณ                                        ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACAR110()

Local cString:= "JC6"
Local aOrd	 := {}
Local titulo := STR0001 // "Rela็ใo de Documentos Pendentes"
Local cDesc1 := STR0002 // "Emite a rela็ใo documentos pendentes do aluno, "
Local cDesc2 := STR0003 // "conforme os parโmetros informados."
Local cDesc3 := ""
Local Tamanho:= "G"

Private cArqTmp := ""
Private aReturn := { STR0004, 1, STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administra็ใo"
Private cPerg   := "ACR110"
Private wnrel   := "ACAR110"
Private nomeprog:= "ACAR110"
Private nLastKey:= 0
Private m_pag   := 1

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ mv_par01	 // Unidade De ?                                 ณ
//ณ mv_par02	 // Unidade Ate ?                                ณ
//ณ mv_par03	 // Curso Padrao De ?                            ณ
//ณ mv_par04	 // Curso Padrao Ate ?                           ณ
//ณ mv_par05	 // Periodo Letivo De ?                          ณ
//ณ mv_par06	 // Periodo Letivo Ate ?                         ณ
//ณ mv_par07	 // Turma De ?                                   ณ
//ณ mv_par08	 // Turma Ate ?                                  ณ
//ณ mv_par09	 // Turno De ?                   				 ณ
//ณ mv_par10	 // Turno Ate ?         						 ณ
//ณ mv_par11	 //	RA De ?                                      ณ
//ณ mv_par12	 //	RA Ate ?                                     ณ
//ณ mv_par13	 //	Ano Letivo ?                                 ณ
//ณ mv_par14	 //	Periodo do Ano ?                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInserir o parโmetro de pesquisa por tipo de documentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AjustaSX1()

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho)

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
Processa({||ACATRB110() })

// Chamada da rotina de impressao do relatขrio...
RptStatus({|lEnd|PROCREL110(@lEnd,titulo,wnRel,tamanho)})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACAR110  บ Autor ณ Gustavo Henrique   บ Data ณ  18/07/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Processa as ocorrencias do aluno, de acordo com os filtros บฑฑ
ฑฑบ          ณ informados no pergunte.                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACATRB110()


Local cQuery     := ""










//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Arquivo de Trabalho	       					         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ProcRegua(3)
	
IncProc()
	
cQuery := "SELECT DISTINCT "
cQuery += "JAH.JAH_UNIDAD UNIDAD , JA3.JA3_DESLOC DUNIDAD , JAF.JAF_COD CURSO     , JAF.JAF_DESC DCURSO   , "
cQuery += "JAR.JAR_ANOLET ANOLET , JAR.JAR_PERIOD PERIOD  , JAH.JAH_CODIGO CODCUR , JAH.JAH_DESC DCODCUR  , "
cQuery += "JAR.JAR_PERLET PERLET , JAR.JAR_HABILI HABILI  , JAH.JAH_TURNO TURNO   , JBE.JBE_TURMA TURMA   , "
cQuery += "JBE.JBE_NUMRA NUMRA   , JA2.JA2_NOME NOME      , JBE.JBE_ATIVO ATIVO   , JBE.JBE_DTMATR DTMATR , "
cQuery += "JA2.JA2_FRESID FRESID , JA2.JA2_EMAIL EMAIL    , JC6.JC6_DOC DOC       , SX5.X5_DESCRI DDOC "
	
cQuery += "FROM "
cQuery += RetSQLName("JAH") + " JAH , " + RetSQLName("JA3") + " JA3 , " + RetSQLName("JAF") + " JAF , "
cQuery += RetSQLName("JAR") + " JAR , " + RetSQLName("JBE") + " JBE , " + RetSQLName("JA2") + " JA2 , "
cQuery += RetSQLName("JC6") + " JC6 , " + RetSQLName("SX5") + " SX5 "

cQuery += "WHERE "
cQuery += "JAH.JAH_FILIAL = '"+xFilial("JAH")+"' and "
cQuery += "JAF.JAF_FILIAL = '"+xFilial("JAF")+"' and "
cQuery += "JAR.JAR_FILIAL = '"+xFilial("JAR")+"' and "
cQuery += "JA3.JA3_FILIAL = '"+xFilial("JA3")+"' and "
cQuery += "JBE.JBE_FILIAL = '"+xFilial("JBE")+"' and "
cQuery += "JA2.JA2_FILIAL = '"+xFilial("JA2")+"' and "
cQuery += "JC6.JC6_FILIAL = '"+xFilial("JC6")+"' and "
cQuery += "SX5.X5_FILIAL  = '"+xFilial("SX5")+"' and "
cQuery += "JAF.JAF_COD    between '" + mv_par03 + "' and '" + mv_par04 + "' and "
cQuery += "JAH.JAH_CURSO  between '" + mv_par03 + "' and '" + mv_par04 + "' and "
cQuery += "JAH.JAH_UNIDAD between '" + mv_par01 + "' and '" + mv_par02 + "' and "
cQuery += "JAH.JAH_TURNO  between '" + mv_par09 + "' and '" + mv_par10 + "' and "
cQuery += "JAR.JAR_ANOLET = '" + mv_par13 + "' and "
cQuery += "JAR.JAR_PERIOD = '" + mv_par14 + "' and "
cQuery += "JAR.JAR_PERLET between '" + mv_par05 + "' and '" + mv_par06 + "' and "
cQuery += "JBE.JBE_NUMRA  between '" + mv_par11 + "' and '" + mv_par12 + "' and "
cQuery += "JBE.JBE_PERLET between '" + mv_par05 + "' and '" + mv_par06 + "' and "
cQuery += "JBE.JBE_TURMA  between '" + mv_par07 + "' and '" + mv_par08 + "' and "
cQuery += "JBE.JBE_ANOLET = '" + mv_par13 + "' and "
cQuery += "JBE.JBE_PERIOD = '" + mv_par14 + "' and "
cQuery += "JAH.JAH_CURSO  = JAF.JAF_COD and "
cQuery += "JAH.JAH_VERSAO = JAF.JAF_VERSAO and "
cQuery += "JA3.JA3_CODLOC = JAH.JAH_UNIDAD and "
cQuery += "JAR.JAR_CODCUR = JAH.JAH_CODIGO and "
cQuery += "JBE.JBE_CODCUR = JAR.JAR_CODCUR and "
cQuery += "JBE.JBE_PERLET = JAR.JAR_PERLET and "
cQuery += "JBE.JBE_HABILI = JAR.JAR_HABILI and "
cQuery += "JA2.JA2_NUMRA  = JBE.JBE_NUMRA and "
cQuery += "JC6.JC6_NUMRA  = JBE.JBE_NUMRA and "
cQuery += "JC6.JC6_CODCUR = JBE.JBE_CODCUR and "
cQuery += "JC6.JC6_STATUS = '1' and "	// Somente documentos pendentes
cQuery += "JC6.JC6_DOC between '"+ mv_par15 + "' and '"+ mv_par16 + "' and "
cQuery += "JBE.JBE_ATIVO in ('1','5') and "	// Somente alunos ativos ou formados
cQuery += "SX5.X5_TABELA = 'F0' and "
cQuery += "SX5.X5_CHAVE = JC6.JC6_DOC and "
cQuery += "JAH.D_E_L_E_T_ <> '*' and "
cQuery += "JA3.D_E_L_E_T_ <> '*' and "
cQuery += "JAF.D_E_L_E_T_ <> '*' and "
cQuery += "JAR.D_E_L_E_T_ <> '*' and "
cQuery += "JBE.D_E_L_E_T_ <> '*' and "
cQuery += "JA2.D_E_L_E_T_ <> '*' and "
cQuery += "JC6.D_E_L_E_T_ <> '*' and "
cQuery += "SX5.D_E_L_E_T_ <> '*' "

cQuery += "ORDER BY UNIDAD, CURSO, NUMRA "

IncProc()
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
TcSetField("TRB","DTMATR","D",8,0)
	
IncProc()
	
Return( NIL )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACAR110  บ Autor ณ Gustavo Henrique   บ Data ณ  21/07/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Imprime os documentos pendentes por aluno.                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PROCREL110(lEnd,titulo,wnRel,tamanho)

local aSx3Box    := RetSX3Box( Posicione( "SX3", 2, "JBE_ATIVO", "X3CBox()" ),,, 1 )
local cUnidade   := ""
local cCurso     := ""
local cDesSit    := ""
Local cNumRA     := ""
local li         := 80
local nTotUnid   := 0
local nTotCurso  := 0
local nTotGUnid  := 0
local nTotGCurso := 0
local lACALogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.

Titulo += " - " + STR0011 + RTrim( mv_par13 ) + "/" + RTrim( mv_par14 )

TRB->(DbGoTop())
SetRegua(TRB->(RecCount()))

while ! TRB->(Eof())
	
	if lEnd
		li++
		@ PROW()+1,001 PSAY STR0012 //"CANCELADO PELO OPERADOR"
		Exit
	endif
	
	cUnidade := TRB->UNIDAD
	cCurso   := TRB->CURSO
	
	if li > 50
		Cabec(Titulo,"","",nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,If(lACALogo,U_ACALogo(TRB->UNIDAD),NIL))
		li := 06
	else
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
	endif
	
	// Unidade : 		|| Curso Padrใo :
	@ li,000 PSAY STR0013 + RTrim( TRB->UNIDAD ) + " - " + RTrim( TRB->DUNIDAD )
	@ li,080 PSAY STR0014 + RTrim( TRB->CURSO ) + " - " + RTrim( TRB->DCURSO )
	li++
	
	@ li,000 PSAY __PrtThinLine()
	li++
	
	//Curso Vigente                           Serie  Turma  Turno       Nome                                                        Situa็ใo        Data      Tipo             Motivo
	@ li,000 PSAY STR0015
	li++
	
	@ li,000 PSAY __PrtThinLine()
	li++
	
	while ! TRB->(Eof()) .and. cUnidade == TRB->UNIDAD .and. cCurso == TRB->CURSO
		
		IncRegua()
		
		if li > 50
			exit
		endif
		
		// Descricao da situacao
		if TRB->ATIVO $ "12"
			cDesSit := iif( TRB->ATIVO == '1', STR0020, STR0021 )
		else
			cDesSit := Left( Upper( RTrim(aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->ATIVO } )][3]) ), 15 )
		endif
		
		If cUnidade + cCurso + cNumRA <> TRB->UNIDAD + TRB->CURSO + TRB->NUMRA
			@ li,000 PSAY Left( RTrim( TRB->DCODCUR ), 25 ) + " (" + AllTrim(TRB->CODCUR) + ")"
			@ li,044 PSAY TRB->PERLET			
			@ li,051 PSAY TRB->TURMA			
			@ li,058 PSAY Tabela( "F5", TRB->TURNO, .F. )
			@ li,070 PSAY Left( RTrim( TRB->NOME ), 26 ) + " (" + AllTrim(TRB->NUMRA) + ")"			
			@ li,124 PSAY Iif( Empty( cDesSit ), " ", cDesSit )			
			@ li,138 PSAY TRB->DTMATR
			@ li,148 PSAY TRB->FRESID
			@ li,165 PSAY Left( TRB->EMAIL, 21 )			
		EndIf
		@ li,187 PSAY RTrim( Left( TRB->DDOC, 26 ) ) + "(" + AllTrim( TRB->DOC ) + ")"
		
		li ++
		
		cNumRA   := TRB->NUMRA

		TRB->( dbSkip() )
		
		If cUnidade + cCurso + cNumRA <> TRB->UNIDAD + TRB->CURSO + TRB->NUMRA
			nTotUnid  ++
			nTotCurso ++
		EndIf
		
	end
	
	if cUnidade + cCurso # TRB->( UNIDAD + CURSO )
		
		@ li,000 PSAY __PrtThinLine()
		li++
		
		@ li,000 PSAY STR0016 + AllTrim( Str( nTotUnid ) )		// Total de Alunos por Unidade:
		li ++
		nTotGUnid += nTotUnid
		nTotUnid  := 0
		
		@ li,000 PSAY STR0017 + AllTrim( Str( nTotCurso ) )	// Total de Alunos por Curso:
		li ++
		nTotGCurso += nTotCurso
		nTotCurso  := 0
		
	endif
	
	@ li,000 PSAY __PrtThinLine()
	li++
	
end

@ li,000 PSAY STR0018 + AllTrim( Str( nTotGUnid ) )		// Total Geral de Alunos por Unidade:
li ++
@ li,000 PSAY STR0019 + AllTrim( Str( nTotGCurso ) )		// Total Geral de Alunos por Curso:
li++
@ li,000 PSAY __PrtThinLine()

if Li != 80
	roda(00,Space(10),Tamanho)
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If aReturn[5] == 1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Apaga arquivos tempor rios							         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAJUSTASX1 บAutor  ณWILKER VALLADARES   บ Data ณ  06/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Crie perguntas novas no SX1                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAR911                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSx1()
Local nTam := 0    

DbSelectArea("SX1")
DbSetOrder(1)
nTam:=Len(SX1->X1_GRUPO)

If SX1->(!dbSeek(Padr("ACR110",nTam)+"15"))
	RecLock("SX1",.T.)
	SX1->X1_GRUPO   	:= "ACR110"
	SX1->X1_ORDEM   	:= "15"
	SX1->X1_PERGUNT 	:= STR0022
	SX1->X1_VARIAVL 	:= "MV_CHF"
	SX1->X1_TIPO	 	:= "C"
	SX1->X1_TAMANHO 	:= 5  
	SX1->X1_GSC 		:= "G"
	SX1->X1_VAR01   	:= "mv_par15"
	SX1->X1_F3     		:= "F0"
	MsUnlock()
Endif


If SX1->(!dbSeek(Padr("ACR110",nTam)+"16"))
	RecLock("SX1",.T.)
	SX1->X1_GRUPO   	:= "ACR110"
	SX1->X1_ORDEM   	:= "16"
	SX1->X1_PERGUNT 	:= STR0023
	SX1->X1_VARIAVL 	:= "MV_CHG"
	SX1->X1_TIPO	 	:= "C"
	SX1->X1_TAMANHO 	:= 5  
	SX1->X1_GSC 		:= "G"
	SX1->X1_VAR01   	:= "mv_par16"
	SX1->X1_F3     		:= "F0"
	MsUnlock()
Endif                  
Return
