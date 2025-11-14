#INCLUDE "PROTHEUS.CH" 
#INCLUDE "ACAR150.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณACAR150   บ Autor ณ Fernando Salvatori บ Data ณ 25/11/2004  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio do Censo Q66 ref. a Numero de Cursos, alunos     บฑฑ
ฑฑบ          ณ matriculados e concluintes em curso de Pos-Graduacao       บฑฑ
ฑฑบ          ณ Lato sensu presenciais, por carga horaria, segundo o tipo  บฑฑ
ฑฑบ          ณ de curso.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico - Gestao Educacional                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function ACAR150

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local cDesc1         := STR0001//"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0002//"de acordo com os parametros informados pelo usuario."
Local cDesc3         := STR0003//"Censo - Q66"
Local cPict          := ""
Local titulo         := STR0003//"Censo - Q66"
Local nLin           := 80
Local Cabec1         := ""
Local Cabec2         := ""
Local imprime        := .T.
Local aOrd           := {}
Local cPerg          := "ACR150"

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 80
Private tamanho      := "M"
Private nomeprog     := "ACAR150" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := {STR0004, 1, STR0005, 1, 2, 1, "", 1}//"Zebrado"//"Administracao"
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "ACAR150" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString      := "JAH"

#IFNDEF TOP
	MsgStop(STR0006,STR0007)//"Relat๓rio disponํvel somente para versใo em Top Connect"//"Aten็ใo"
	Return Nil
#ENDIF

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMV_PAR01 -> CURSO DE     ณ
//ณMV_PAR02 -> CURSO ATE    ณ
//ณMV_PAR03 -> UNIDADE DE   ณ
//ณMV_PAR04 -> UNIDADE ATE  ณ
//ณMV_PAR05 -> GRUPO DE     ณ
//ณMV_PAR06 -> GRUPO ATE    ณ
//ณMV_PAR07 -> PERIODO DE   ณ
//ณMV_PAR08 -> PERIODO ATE  ณ
//ณMV_PAR09 -> AREA DE      ณ
//ณMV_PAR10 -> AREA ATE     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

AjustSX1()

Pergunte( cPerg, .F. )

dbSelectArea(cString)
dbSetOrder(1)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return Nil
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return Nil
Endif

nTipo := IIf(aReturn[4]==1,15,18)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. Processa monta janela com a regua de processamento.  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Processa({|| RunQuery() },STR0008)//"Selecionando registros, aguarde..."

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

If Select("TRB1") > 0
	TRB1->( dbCloseArea() )
EndIf

If Select("TRB2") > 0
	TRB2->( dbCloseArea() )
EndIf

If Select("TRB3") > 0
	TRB3->( dbCloseArea() )
EndIf

dbSelectArea("JAH")

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNQUERY  บ Autor ณ Fernando Salvatori บ Data ณ 25/11/2004  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Monta arquivo temporario.                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function RunQuery()
Local cQuery := ""

//------------------------------------------------------------------------//
//                                                                        //
//                       Query para Numero de Cursos                      //
//                                                                        //
//------------------------------------------------------------------------//

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMV_PAR01 -> CURSO DE     ณ
//ณMV_PAR02 -> CURSO ATE    ณ
//ณMV_PAR03 -> UNIDADE DE   ณ
//ณMV_PAR04 -> UNIDADE ATE  ณ
//ณMV_PAR05 -> GRUPO DE     ณ
//ณMV_PAR06 -> GRUPO ATE    ณ
//ณMV_PAR07 -> PERIODO DE   ณ
//ณMV_PAR08 -> PERIODO ATE  ณ
//ณMV_PAR09 -> AREA DE      ณ
//ณMV_PAR10 -> AREA ATE     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

ProcRegua( 6 )

cQuery := "SELECT JAH.JAH_UNIDAD TRB_UNIDAD, JAH.JAH_GRUPO TRB_GRUPO, COUNT(*) QTD, '-' CARGA "

cQuery += "FROM "

cQuery += RetSQLName("JAR")+" JAR, "+RetSQLName("JAH")+" JAH, "+RetSQLName("JAF")+" JAF "

cQuery += "WHERE "

cQuery += "    JAH.JAH_FILIAL = '"+xFilial("JAH")+"' "
cQuery += "AND JAH.D_E_L_E_T_ <> '*' "
cQuery += "AND JAH.JAH_CURSO  BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "
cQuery += "AND JAH.JAH_UNIDAD BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
cQuery += "AND JAH.JAH_GRUPO  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "

cQuery += "AND JAR.JAR_FILIAL = '"+xFilial("JAR")+"' "
cQuery += "AND JAR.D_E_L_E_T_ <> '*' "
cQuery += "AND JAR.JAR_CODCUR = JAH.JAH_CODIGO "
cQuery += "AND JAR.JAR_PERIOD BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
cQuery += "AND JAR.JAR_CARGA <= 360 "

cQuery += "AND JAF.JAF_FILIAL = '"+xFilial("JAF")+"' "
cQuery += "AND JAF.D_E_L_E_T_ <> '*' "
cQuery += "AND JAF.JAF_COD =    JAH.JAH_CURSO "
cQuery += "AND JAF.JAF_VERSAO = JAH.JAH_VERSAO "
cQuery += "AND JAF.JAF_AREA   BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "
cQuery += "GROUP BY JAH.JAH_UNIDAD, JAH.JAH_GRUPO "

cQuery += "UNION  "

cQuery += "SELECT JAH.JAH_UNIDAD TRB_UNIDAD, JAH.JAH_GRUPO TRB_GRUPO, COUNT(*) QTD, '+' CARGA "

cQuery += "FROM "

cQuery += RetSQLName("JAR")+" JAR, "+RetSQLName("JAH")+" JAH, "+RetSQLName("JAF")+" JAF "

cQuery += "WHERE "

cQuery += "    JAH.JAH_FILIAL = '"+xFilial("JAH")+"' "
cQuery += "AND JAH.D_E_L_E_T_ <> '*' "
cQuery += "AND JAH.JAH_CURSO  BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "
cQuery += "AND JAH.JAH_UNIDAD BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
cQuery += "AND JAH.JAH_GRUPO  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "

cQuery += "AND JAR.JAR_FILIAL = '"+xFilial("JAR")+"' "
cQuery += "AND JAR.D_E_L_E_T_ <> '*' "
cQuery += "AND JAR.JAR_CODCUR = JAH.JAH_CODIGO "
cQuery += "AND JAR.JAR_PERIOD BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
cQuery += "AND JAR.JAR_CARGA > 360 "

cQuery += "AND JAF.JAF_FILIAL = '"+xFilial("JAF")+"' "
cQuery += "AND JAF.D_E_L_E_T_ <> '*' "
cQuery += "AND JAF.JAF_COD =    JAH.JAH_CURSO "
cQuery += "AND JAF.JAF_VERSAO = JAH.JAH_VERSAO "
cQuery += "AND JAF.JAF_AREA   BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "

cQuery += "GROUP BY JAH.JAH_UNIDAD, JAH.JAH_GRUPO "
cQuery += "ORDER BY TRB_UNIDAD, TRB_GRUPO "

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Executa Query.                                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN", TcGenQRY(,,cQuery),"TRB1", .F., .T.)

IncProc(STR0009); IncProc(STR0009)//"Selecinando Cursos"


//------------------------------------------------------------------------//
//                                                                        //
//                      Query para Alunos Matriculados                    //
//                                                                        //
//------------------------------------------------------------------------//

cQuery := "SELECT JAH.JAH_UNIDAD TRB_UNIDAD, JAH.JAH_GRUPO TRB_GRUPO, COUNT(DISTINCT JBE_NUMRA) QTD, '-' CARGA "

cQuery += "FROM  "

cQuery += RetSQLName("JAR")+" JAR, "+RetSQLName("JAH")+" JAH, "+RetSQLName("JAF")+" JAF, "+RetSQLName("JBE")+" JBE "

cQuery += "WHERE "

cQuery += "    JAH.JAH_FILIAL = '"+xFilial("JAH")+"' "
cQuery += "AND JAH.D_E_L_E_T_ <> '*' "
cQuery += "AND JAH.JAH_CURSO  BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "
cQuery += "AND JAH.JAH_UNIDAD BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
cQuery += "AND JAH.JAH_GRUPO  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "

cQuery += "AND JAR.JAR_FILIAL = '"+xFilial("JAR")+"' "
cQuery += "AND JAR.D_E_L_E_T_ <> '*' "
cQuery += "AND JAR.JAR_CODCUR = JAH.JAH_CODIGO "
cQuery += "AND JAR.JAR_PERIOD BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
cQuery += "AND JAR.JAR_CARGA <= 360 "

cQuery += "AND JAF.JAF_FILIAL = '"+xFilial("JAF")+"' "
cQuery += "AND JAF.D_E_L_E_T_ <> '*' "
cQuery += "AND JAF.JAF_COD =    JAH.JAH_CURSO "
cQuery += "AND JAF.JAF_VERSAO = JAH.JAH_VERSAO "
cQuery += "AND JAF.JAF_AREA   BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "

cQuery += "AND JBE.JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "AND JBE.D_E_L_E_T_ <> '*' "
cQuery += "AND JBE.JBE_CODCUR = JAR.JAR_CODCUR "
cQuery += "AND JBE.JBE_PERLET = JAR.JAR_PERLET "
cQuery += "AND JBE.JBE_SITUAC = '2' "
cQuery += "AND JBE.JBE_ATIVO = '1' "
cQuery += "GROUP BY JAH.JAH_UNIDAD, JAH.JAH_GRUPO "

cQuery += "UNION "

cQuery += "SELECT JAH.JAH_UNIDAD TRB_UNIDAD, JAH.JAH_GRUPO TRB_GRUPO, COUNT(DISTINCT JBE_NUMRA) QTD, '+' CARGA "

cQuery += "FROM  "

cQuery += RetSQLName("JAR")+" JAR, "+RetSQLName("JAH")+" JAH, "+RetSQLName("JAF")+" JAF, "+RetSQLName("JBE")+" JBE "

cQuery += "WHERE "

cQuery += "    JAH.JAH_FILIAL = '"+xFilial("JAH")+"' "
cQuery += "AND JAH.D_E_L_E_T_ <> '*' "
cQuery += "AND JAH.JAH_CURSO  BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "
cQuery += "AND JAH.JAH_UNIDAD BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
cQuery += "AND JAH.JAH_GRUPO  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "

cQuery += "AND JAR.JAR_FILIAL = '"+xFilial("JAR")+"' "
cQuery += "AND JAR.D_E_L_E_T_ <> '*' "
cQuery += "AND JAR.JAR_CODCUR = JAH.JAH_CODIGO "
cQuery += "AND JAR.JAR_PERIOD BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
cQuery += "AND JAR.JAR_CARGA > 360 "

cQuery += "AND JAF.JAF_FILIAL = '"+xFilial("JAF")+"' "
cQuery += "AND JAF.D_E_L_E_T_ <> '*' "
cQuery += "AND JAF.JAF_COD =    JAH.JAH_CURSO "
cQuery += "AND JAF.JAF_VERSAO = JAH.JAH_VERSAO "
cQuery += "AND JAF.JAF_AREA   BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "

cQuery += "AND JBE.JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "AND JBE.D_E_L_E_T_ <> '*' "
cQuery += "AND JBE.JBE_CODCUR = JAR.JAR_CODCUR "
cQuery += "AND JBE.JBE_PERLET = JAR.JAR_PERLET "
cQuery += "AND JBE.JBE_SITUAC = '2' "
cQuery += "AND JBE.JBE_ATIVO = '1' "

cQuery += "GROUP BY JAH.JAH_UNIDAD, JAH.JAH_GRUPO "
cQuery += "ORDER BY TRB_UNIDAD, TRB_GRUPO "

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Executa Query.                                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN", TcGenQRY(,,cQuery),"TRB2", .F., .T.)

dbSelectArea("TRB2")

IncProc(STR0010); IncProc(STR0010)//"Selecionando Alunos Matriculados"
//------------------------------------------------------------------------//
//                                                                        //
//                           Query para Concluintes                       //
//                                                                        //
//------------------------------------------------------------------------//

cQuery := "SELECT JAH.JAH_UNIDAD TRB_UNIDAD, JAH.JAH_GRUPO TRB_GRUPO, COUNT(DISTINCT JBE_NUMRA) QTD, '-' CARGA "

cQuery += "FROM  "

cQuery += RetSQLName("JAR")+" JAR, "+RetSQLName("JAH")+" JAH, "+RetSQLName("JAF")+" JAF, "+RetSQLName("JBE")+" JBE "

cQuery += "WHERE "

cQuery += "    JAH.JAH_FILIAL = '"+xFilial("JAH")+"' "
cQuery += "AND JAH.D_E_L_E_T_ <> '*' "
cQuery += "AND JAH.JAH_CURSO  BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "
cQuery += "AND JAH.JAH_UNIDAD BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
cQuery += "AND JAH.JAH_GRUPO  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "

cQuery += "AND JAR.JAR_FILIAL = '"+xFilial("JAR")+"' "
cQuery += "AND JAR.D_E_L_E_T_ <> '*' "
cQuery += "AND JAR.JAR_CODCUR = JAH.JAH_CODIGO "
cQuery += "AND JAR.JAR_PERIOD BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
cQuery += "AND JAR.JAR_CARGA <= 360 "

cQuery += "AND JAF.JAF_FILIAL = '"+xFilial("JAF")+"' "
cQuery += "AND JAF.D_E_L_E_T_ <> '*' "
cQuery += "AND JAF.JAF_COD =    JAH.JAH_CURSO "
cQuery += "AND JAF.JAF_VERSAO = JAH.JAH_VERSAO "
cQuery += "AND JAF.JAF_AREA   BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "

cQuery += "AND JBE.JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "AND JBE.D_E_L_E_T_ <> '*' "
cQuery += "AND JBE.JBE_CODCUR = JAR.JAR_CODCUR "
cQuery += "AND JBE.JBE_PERLET = JAR.JAR_PERLET "
cQuery += "AND JBE.JBE_SITUAC = '2' "
cQuery += "AND JBE.JBE_ATIVO = '5' "
cQuery += "GROUP BY JAH.JAH_UNIDAD, JAH.JAH_GRUPO "

cQuery += "UNION "

cQuery += "SELECT JAH.JAH_UNIDAD TRB_UNIDAD, JAH.JAH_GRUPO TRB_GRUPO, COUNT(DISTINCT JBE_NUMRA) QTD, '+' CARGA "

cQuery += "FROM  "

cQuery += RetSQLName("JAR")+" JAR, "+RetSQLName("JAH")+" JAH, "+RetSQLName("JAF")+" JAF, "+RetSQLName("JBE")+" JBE "

cQuery += "WHERE "

cQuery += "    JAH.JAH_FILIAL = '"+xFilial("JAH")+"' "
cQuery += "AND JAH.D_E_L_E_T_ <> '*' "
cQuery += "AND JAH.JAH_CURSO  BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "
cQuery += "AND JAH.JAH_UNIDAD BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
cQuery += "AND JAH.JAH_GRUPO  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "

cQuery += "AND JAR.JAR_FILIAL = '"+xFilial("JAR")+"' "
cQuery += "AND JAR.D_E_L_E_T_ <> '*' "
cQuery += "AND JAR.JAR_CODCUR = JAH.JAH_CODIGO "
cQuery += "AND JAR.JAR_PERIOD BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
cQuery += "AND JAR.JAR_CARGA > 360 "

cQuery += "AND JAF.JAF_FILIAL = '"+xFilial("JAF")+"' "
cQuery += "AND JAF.D_E_L_E_T_ <> '*' "
cQuery += "AND JAF.JAF_COD =    JAH.JAH_CURSO "
cQuery += "AND JAF.JAF_VERSAO = JAH.JAH_VERSAO "
cQuery += "AND JAF.JAF_AREA   BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "

cQuery += "AND JBE.JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "AND JBE.D_E_L_E_T_ <> '*' "
cQuery += "AND JBE.JBE_CODCUR = JAR.JAR_CODCUR "
cQuery += "AND JBE.JBE_PERLET = JAR.JAR_PERLET "
cQuery += "AND JBE.JBE_SITUAC = '2' "
cQuery += "AND JBE.JBE_ATIVO = '5' "

cQuery += "GROUP BY JAH.JAH_UNIDAD, JAH.JAH_GRUPO "
cQuery += "ORDER BY TRB_UNIDAD, TRB_GRUPO "

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Realiza alteracoes necessarias na Query antes de sua execucao           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN", TcGenQRY(,,cQuery),"TRB3", .F., .T.)

IncProc(STR0011); IncProc(STR0011)//"Selecionando Concluintes"

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ Fernando Salvatori บ Data ณ  25/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
Local nCount1  := 0
Local nCount2  := 0
Local nCount3  := 0
Local cChave := ""
Local cGrupo   := ""

Local nValMenos := 0
Local nValMais  := 0

dbSelectArea("TRB2")
dbGotop()
dbEval( {|| nCount2++ } )
dbGotop()

dbSelectArea("TRB3")
dbGotop()
dbEval( {|| nCount3++ } )
dbGotop()

dbSelectArea("TRB1")
dbGotop()
dbEval( {|| nCount1++ } )
dbGotop()

SetRegua( nCount1 )
Do While !Eof()
	
	cChave := TRB_UNIDAD + TRB_GRUPO
	Do While !Eof() .And. cChave == TRB_UNIDAD + TRB_GRUPO
		If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
			Cabec1 := STR0012//"N๚mero de Cursos"
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 8
			
			@nLin,00 PSAY STR0013 + TRB_UNIDAD + " - " + Posicione("JA3", 1, xFilial("JA3") + TRB_UNIDAD, "JA3_DESLOC")//"Unidade: "
			nLin+=1
			@nLin,00 PSAY __PrtThinLine()//Linha grafica grifada !
			nLin+=1
			@nLin,00 PSAY PadR(STR0014,34) + STR0015//"Grupo de Curso"//"At้ 360 Horas     Mais de 360 Horas"
			nLin+=1
			@nLin,00 PSAY __PrtThinLine()//Linha grafica grifada !
			nLin += 1
		EndIf
		
		cGrupo := PadR(TRB_GRUPO + " - " + Posicione("SX5",1,xFilial("SX5")+"FC"+PadR(TRB_GRUPO,6),"X5DESCRI()" ),34)
		If CARGA == "+"
			nValMais  := QTD
		Else
			nValMenos := QTD
		EndIf
		
		IncRegua(STR0016)//"Imprimindo N๚mero de Cursos"
		dbSkip()
	EndDo
	
	@nLin,00 PSAY cGrupo
	@nLin,35 PSAY AllTrim(Str(nValMenos))
	@nLin,52 PSAY AllTrim(Str(nValMais))
	nLin += 1
	nValMenos := 0
	nValMais  := 0
	
	If SubStr(cChave,1,TamSX3("JAH_UNIDAD")[1]) != TRB_UNIDAD
		nLin := 80
	EndIf
EndDo

dbSelectArea("TRB2")
SetRegua( nCount2 )
Do While !Eof()
	
	cChave := TRB_UNIDAD + TRB_GRUPO
	Do While !Eof() .And. cChave == TRB_UNIDAD + TRB_GRUPO
		If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
			Cabec1 := STR0017//"Alunos Matriculados"
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 8
			
			@nLin,00 PSAY STR0013 + TRB_UNIDAD + " - " + Posicione("JA3", 1, xFilial("JA3") + TRB_UNIDAD, "JA3_DESLOC")//"Unidade: "
			nLin+=1
			@nLin,00 PSAY __PrtThinLine()//Linha grafica grifada !
			nLin+=1
			@nLin,00 PSAY PadR(STR0014,34) + STR0015//"Grupo de Curso"//"At้ 360 Horas     Mais de 360 Horas"
			nLin+=1
			@nLin,00 PSAY __PrtThinLine()//Linha grafica grifada !
			nLin += 1
		EndIf
		
		cGrupo := PadR(TRB_GRUPO + " - " + Posicione("SX5",1,xFilial("SX5")+"FC"+PadR(TRB_GRUPO,6),"X5DESCRI()" ),34)
		If CARGA == "+"
			nValMais  := QTD
		Else
			nValMenos := QTD
		EndIf
		
		IncRegua(STR0018)//"Imprimindo Alunos Matriculados"
		dbSkip()
	EndDo
	
	@nLin,00 PSAY cGrupo
	@nLin,35 PSAY AllTrim(Str(nValMenos))
	@nLin,52 PSAY AllTrim(Str(nValMais))
	nLin += 1
	nValMenos := 0
	nValMais  := 0
	
	If SubStr(cChave,1,TamSX3("JAH_UNIDAD")[1]) != TRB_UNIDAD
		nLin := 80
	EndIf
EndDo


dbSelectArea("TRB3")
SetRegua( nCount3 )
Do While !Eof()
	
	cChave := TRB_UNIDAD + TRB_GRUPO
	Do While !Eof() .And. cChave == TRB_UNIDAD + TRB_GRUPO
		If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
			Cabec1 := STR0019//"Concluintes"
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 8
			
			@nLin,00 PSAY STR0013 + TRB_UNIDAD + " - " + Posicione("JA3", 1, xFilial("JA3") + TRB_UNIDAD, "JA3_DESLOC")//"Unidade: "
			nLin+=1
			@nLin,00 PSAY __PrtThinLine()//Linha grafica grifada !
			nLin+=1
			@nLin,00 PSAY PadR(STR0014,34) + STR0015//"Grupo de Curso"//"At้ 360 Horas     Mais de 360 Horas"
			nLin+=1
			@nLin,00 PSAY __PrtThinLine()//Linha grafica grifada !
			nLin += 1
		EndIf
		
		cGrupo := PadR(TRB_GRUPO + " - " + Posicione("SX5",1,xFilial("SX5")+"FC"+PadR(TRB_GRUPO,6),"X5DESCRI()" ),34)
		If CARGA == "+"
			nValMais  := QTD
		Else
			nValMenos := QTD
		EndIf
		
		IncRegua(STR0019)//"Imprimindo Concluintes"
		dbSkip()
	EndDo
	
	@nLin,00 PSAY cGrupo
	@nLin,35 PSAY AllTrim(Str(nValMenos))
	@nLin,52 PSAY AllTrim(Str(nValMais))
	nLin += 1
	nValMenos := 0
	nValMais  := 0
	
	If SubStr(cChave,1,TamSX3("JAH_UNIDAD")[1]) != TRB_UNIDAD
		nLin := 80
	EndIf
EndDo
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SET DEVICE TO SCREEN

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustSX1  บAutor  ณFernando Salvatori  บ Data ณ 02/12/2004  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ajuste de grupo de perguntas para este relatorio           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AjustSX1                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustSX1()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMV_PAR01 -> CURSO DE     ณ
//ณMV_PAR02 -> CURSO ATE    ณ
//ณMV_PAR03 -> UNIDADE DE   ณ
//ณMV_PAR04 -> UNIDADE ATE  ณ
//ณMV_PAR05 -> GRUPO DE     ณ
//ณMV_PAR06 -> GRUPO ATE    ณ
//ณMV_PAR07 -> PERIODO DE   ณ
//ณMV_PAR08 -> PERIODO ATE  ณ
//ณMV_PAR09 -> AREA DE      ณ
//ณMV_PAR10 -> AREA ATE     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
PutSx1("ACR150","01","Curso padrao de?" ,"","","mv_ch1","C",6,0,1,"G","","","","","mv_par01","","",""," ","","","","","","","","","","","","")
PutSx1("ACR150","02","Curso padrao ate?","","","mv_ch2","C",6,0,1,"G","","","","","mv_par02","","",""," ","","","","","","","","","","","","")

PutSx1("ACR150","03","Unidade de?" ,"","","mv_ch3","C",6,0,1,"G","","","","","mv_par03","","",""," ","","","","","","","","","","","","")
PutSx1("ACR150","04","Unidade ate?","","","mv_ch4","C",6,0,1,"G","","","","","mv_par04","","",""," ","","","","","","","","","","","","")

PutSx1("ACR150","05","Grupo de?" ,"","","mv_ch5","C",3,0,1,"G","","","","","mv_par05","","",""," ","","","","","","","","","","","","")
PutSx1("ACR150","06","Grupo ate?","","","mv_ch6","C",3,0,1,"G","","","","","mv_par06","","",""," ","","","","","","","","","","","","")

PutSx1("ACR150","07","Periodo do ano de?" ,"","","mv_ch7","C",2,0,1,"G","","","","","mv_par07","","",""," ","","","","","","","","","","","","")
PutSx1("ACR150","08","Periodo do ano ate?","","","mv_ch8","C",2,0,1,"G","","","","","mv_par08","","",""," ","","","","","","","","","","","","")

PutSx1("ACR150","09","Area de?" ,"","","mv_ch9","C",6,0,1,"G","","","","","mv_par09","","",""," ","","","","","","","","","","","","")
PutSx1("ACR150","10","Area ate?","","","mv_chA","C",6,0,1,"G","","","","","mv_par10","","",""," ","","","","","","","","","","","","")

Return Nil
