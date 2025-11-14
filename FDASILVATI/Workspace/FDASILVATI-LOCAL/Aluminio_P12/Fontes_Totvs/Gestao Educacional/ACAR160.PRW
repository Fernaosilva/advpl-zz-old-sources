#INCLUDE "PROTHEUS.CH" 
#INCLUDE "ACAR160.CH"

#DEFINE INFANTIL    2
#DEFINE FUNDAMENTAL 3
#DEFINE MEDIO       4
#DEFINE OUTROS      6

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAR160   บ Autor ณ Fernando Salvatori บ Data ณ 03/12/2004  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Codigo gerado pelo AP6 IDE.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function ACAR160

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local cDesc1         := STR0001//"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0002//"de acordo com os parametros informados pelo usuario."
Local cDesc3         := STR0003//"Estatํstica por มrea de conhecimento"
Local cPict          := ""
Local titulo         := ""
Local nLin           := 80
Local Cabec1         := ""
Local Cabec2         := ""
Local imprime        := .T.
Local aOrd           := {}
Local cPerg          := "ACR160"

Private nCount1  := 0           //Contador da primeira query
Private nCount2  := 0           //Contador da segunda query
Private nCount3  := 0           //Contador da terceira query
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 132
Private tamanho      := "M"
Private nomeprog     := "ACAR160" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { STR0004, 1, STR0005, 2, 2, 1, "", 1}//"Zebrado"//"Administracao"
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "ACAR160" // Coloque aqui o nome do arquivo usado para impressao em disco

#IFNDEF TOP
	MsgStop(STR0006,STR0007)//"Relat๓rio disponํvel somente para versใo em Top Connect"//"Aten็ใo"
	Return Nil
#ENDIF

If JA2->( FieldPos("JA2_DOCENT") ) <= 0
	MsgStop(STR0008,STR0009)//"ษ necessแrio a cria็ใo do campo 'JA2_DOCENT' na tabela de alunos (JA2), contate o Administrador do Sistema."//"Aten็ใo"
	Return Nil
EndIf

//Funcao para geraco do arquivo SX1
AjustSX1(cPerg)

dbSelectArea("JAH")
dbSetOrder(1)

Pergunte(cPerg,.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint("JAH",NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return Nil
Endif

SetDefault(aReturn,"JAH")

If nLastKey == 27
	Return Nil
Endif

nTipo := If(aReturn[4]==1,15,18)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Processa({|| RunQuery() },Titulo)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Fechando area temporaria do relatorio.                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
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
ฑฑบFuno    ณRUNQUERY  บ Autor ณ Fernando Salvatori บ Data ณ 03/12/2004  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Geracao do arquivo temporario.                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function RunQuery()
Local cQuery := ""               //Query para o relatorio.

ProcRegua(6)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Query para numero de cursos.                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT DISTINCT "
cQuery += "COUNT(DISTINCT JAH.JAH_CURSO) TRB_NUMCUR, "
cQuery += "JAH.JAH_UNIDAD TRB_UNIDAD, "
cQuery += "JAH.JAH_GRUPO TRB_GRUPO, "
cQuery += "JAF.JAF_AREA TRB_AREA "

cQuery += "FROM "+RetSQLName("JAH")+" JAH, "+RetSQLName("JAF")+" JAF, "+RetSQLName("JAR")+" JAR "

cQuery += "WHERE "

cQuery += "    JAH.JAH_FILIAL = '"+xFilial("JAH")+"' "
cQuery += "AND JAH.D_E_L_E_T_ <> '*' "
cQuery += "AND JAH.JAH_CURSO  BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "
cQuery += "AND JAH.JAH_UNIDAD BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
cQuery += "AND JAH.JAH_GRUPO  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "

cQuery += "AND JAF.JAF_FILIAL = '"+xFilial("JAF")+"' "
cQuery += "AND JAF.D_E_L_E_T_ <> '*' "
cQuery += "AND JAF.JAF_COD    = JAH.JAH_CURSO  "
cQuery += "AND JAF.JAF_VERSAO = JAH.JAH_VERSAO "
cQuery += "AND JAF.JAF_AREA   BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "

cQuery += "AND JAR.JAR_FILIAL = '"+xFilial("JAR")+"' "
cQuery += "AND JAR.D_E_L_E_T_ <> '*' "
cQuery += "AND JAR.JAR_CODCUR = JAH.JAH_CODIGO      "
cQuery += "AND JAR.JAR_PERIOD BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
cQuery += "AND JAR.JAR_ANOLET BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"' "

cQuery += "GROUP BY JAH.JAH_UNIDAD, JAH.JAH_GRUPO, JAF.JAF_AREA "
cQuery += "ORDER BY TRB_UNIDAD, TRB_GRUPO, TRB_AREA "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN", TcGenQRY(,,cQuery),"TRB1", .F., .T.)
IncProc()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Query para Numero de alunos                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT "
cQuery += "JAH.JAH_UNIDAD            TRB_UNIDAD, "
cQuery += "JAH.JAH_GRUPO             TRB_GRUPO,  "
cQuery += "JAF.JAF_AREA              TRB_AREA,   "
cQuery += "COUNT(DISTINCT JBE_NUMRA) TRB_NUMALU, "
cQuery += "JA2.JA2_DOCENT            TRB_DOCENT  "

cQuery += "FROM  "

cQuery += RetSQLName("JAR")+" JAR, "
cQuery += RetSQLName("JAH")+" JAH, "
cQuery += RetSQLName("JAF")+" JAF, "
cQuery += RetSQLName("JBE")+" JBE, "
cQuery += RetSQLName("JA2")+" JA2  "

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
cQuery += "AND JAR.JAR_ANOLET BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"' "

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

cQuery += "AND JA2.JA2_FILIAL = '"+xFilial("JA2")+"' "
cQuery += "AND JA2.D_E_L_E_T_ <> '*' "
cQuery += "AND JA2.JA2_NUMRA = JBE.JBE_NUMRA "
cQuery += "AND JA2.JA2_DOCENT IN ('2','3','4','6') "

cQuery += "GROUP BY JAH.JAH_UNIDAD, JAH.JAH_GRUPO, JAF.JAF_AREA, JA2.JA2_DOCENT "
cQuery += "ORDER BY TRB_UNIDAD, TRB_GRUPO, TRB_AREA, TRB_DOCENT "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN", TcGenQRY(,,cQuery),"TRB2", .F., .T.)

IncProc()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Query para Numero de alunos                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT "
cQuery += "JAH.JAH_UNIDAD            TRB_UNIDAD, "
cQuery += "JAH.JAH_GRUPO             TRB_GRUPO,  "
cQuery += "JAF.JAF_AREA              TRB_AREA,   "
cQuery += "JA2.JA2_DOCENT            TRB_DOCENT, "
cQuery += "JA2.JA2_CPF               TRB_CPF,    "
cQuery += "COUNT(DISTINCT JBE_NUMRA) TRB_NUMALU  "

cQuery += "FROM  "

cQuery += RetSQLName("JAR")+" JAR, "
cQuery += RetSQLName("JAH")+" JAH, "
cQuery += RetSQLName("JAF")+" JAF, "
cQuery += RetSQLName("JBE")+" JBE, "
cQuery += RetSQLName("JA2")+" JA2  "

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
cQuery += "AND JAR.JAR_ANOLET BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"' "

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

cQuery += "AND JA2.JA2_FILIAL = '"+xFilial("JA2")+"' "
cQuery += "AND JA2.D_E_L_E_T_ <> '*' "
cQuery += "AND JA2.JA2_NUMRA = JBE.JBE_NUMRA "
cQuery += "AND JA2.JA2_DOCENT = '5' "

cQuery += "GROUP BY JAH.JAH_UNIDAD, JAH.JAH_GRUPO, JAF.JAF_AREA, JA2.JA2_DOCENT, JA2.JA2_CPF "
cQuery += "ORDER BY TRB_UNIDAD, TRB_GRUPO, TRB_AREA, TRB_DOCENT, TRB_CPF "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN", TcGenQRY(,,cQuery),"TRB3", .F., .T.)
IncProc()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicio contagens dos registros para utilizacao da ProcRegua.            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("TRB3")
dbGotop()
dbEval( {|| nCount3++ } )
dbGotop()

IncProc()

dbSelectArea("TRB2")
dbGotop()
dbEval( {|| nCount2++ } )
dbGotop()

IncProc()

dbSelectArea("TRB1")
dbGotop()
dbEval( {|| nCount1++ } )
dbGotop()

IncProc()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ Fernando Salvatori บ Data ณ 08/12/2004  บฑฑ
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
Local cChave   := ""          //Chave de quebra para curso + grupo
Local cChave2  := ""          //Chave de quebra para curso + grupo + area
Local nTotal   := 0           //Total do relatorio
Local cArea    := ""          //Area de conhecimento

Local nQtdInf  := 0           //Acumulador para ensino infantil
Local nQtdFun  := 0           //Acumulador para ensino fundamental
Local nQtdMed  := 0           //Acumulador para ensino medio
Local nQtdOut  := 0           //Acumulador para ensino outros
Local nQtdPSup := 0           //Acumulador para ensino superior da propria instituicao
Local nQtdOSup := 0           //Acumulador para ensino fundamental

Local nTotInf  := 0           //Ensino infantil
Local nTotFun  := 0           //Ensino fundamental
Local nTotMed  := 0           //Ensino medio.
Local nTotOut  := 0           //Ensino outros
Local nTotPSup := 0           //Superior propria instituicao
Local nTotOSup := 0           //Superior outra instituicao

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciono antecipadamente no indice de CPF                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SRA")
dbSetOrder(5)


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Impressao do numero de cursos.                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("TRB1")
SetRegua( nCount1 )

Do While !Eof()
	
	cChave := TRB_UNIDAD + TRB_GRUPO
	Do While !Eof() .And. cChave == TRB_UNIDAD + TRB_GRUPO
		If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
			Cabec1 := STR0010//"N๚mero de Cursos"
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 8
			
			@nLin,00 PSAY STR0011 + TRB_UNIDAD + " - " + Posicione("JA3", 1, xFilial("JA3") + TRB_UNIDAD, "JA3_DESLOC")//"Unidade: "
			nLin+=1
			
			@nLin,00 PSAY STR0012+TRB_GRUPO+" - " + Posicione("SX5",1,xFilial("SX5")+"FC"+PadR(TRB_GRUPO,6),"X5DESCRI()" )//"Grupo "
			nLin+=1
			
			@nLin,00 PSAY __PrtThinLine()//Linha grafica grifada !
			nLin+=1
			
			@nLin,00 PSAY STR0013//"Area"
			@nLin,40 PSAY STR0014//"Num. de cursos"
			nLin+=1
			
			@nLin,00 PSAY __PrtThinLine()//Linha grafica grifada !
			nLin += 1
		EndIf
		
		@nLin,00 PSAY TRB_AREA + " - "+Posicione("JAG",1,xFilial("JAG")+TRB_AREA,"JAG->JAG_DESC")
		@nLin,40 PSAY PadL(TRB_NUMCUR,14)
		nTotal += TRB_NUMCUR
		nLin   += 1
		
		IncRegua()
		dbSkip()
		
		If cChave != TRB_UNIDAD + TRB_GRUPO
			nLin += 1
			@nLin,00 PSAY STR0015//"Total: "
			@nLin,40 PSAY PadL(nTotal,14)
			nTotal := 0
			nLin   := 80
		EndIf
	EndDo
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Professores de curso basico.                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("TRB2")
SetRegua( nCount2 )

Do While !Eof()
	
	cChave := TRB_UNIDAD + TRB_GRUPO
	Do While !Eof() .And. cChave == TRB_UNIDAD + TRB_GRUPO
		If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
			Cabec1 := STR0016//"Numero de Alunos - Professores da Educa็ใo Basica"
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 8
			
			@nLin,00 PSAY STR0011 + TRB_UNIDAD + " - " + Posicione("JA3", 1, xFilial("JA3") + TRB_UNIDAD, "JA3_DESLOC")//"Unidade: "
			nLin+=1
			
			@nLin,00 PSAY STR0012 + TRB_GRUPO+" - " + Posicione("SX5",1,xFilial("SX5")+"FC"+PadR(TRB_GRUPO,6),"X5DESCRI()" )//"Grupo "
			nLin+=1
			
			@nLin,00 PSAY __PrtThinLine()//Linha grafica grifada !
			nLin+=1
			
			@nLin,000 PSAY STR0013//"Area"
			@nLin,040 PSAY STR0017//"Educa็ใo Infantil"
			@nLin,065 PSAY STR0018//"Educa็ใo Fundamental"
			@nLin,090 PSAY STR0019//"Ensino M้dio"
			@nLin,115 PSAY STR0020//"Outros"
			nLin+=1
			
			@nLin,00 PSAY __PrtThinLine()//Linha grafica grifada !
			nLin += 1
		EndIf
		
		cChave2 :=  TRB_UNIDAD + TRB_GRUPO + TRB_AREA
		Do While !Eof() .And.  cChave2 == TRB_UNIDAD + TRB_GRUPO + TRB_AREA
			
			cArea := TRB_AREA
			
			If TRB_DOCENT == "2"
				nQtdInf := TRB_NUMALU
			ElseIf TRB_DOCENT == "3"
				nQtdFun := TRB_NUMALU
			ElseIf TRB_DOCENT == "4"
				nQtdMed := TRB_NUMALU
			ElseIf TRB_DOCENT == "6"
				nQtdOut := TRB_NUMALU
			EndIf
			
			IncRegua()
			dbSkip()
		EndDo
		
		@nLin,000 PSAY cArea + " - "+Posicione("JAG",1,xFilial("JAG")+cArea,"JAG->JAG_DESC")
		@nLin,040 PSAY PadL(nQtdInf ,17)
		@nLin,065 PSAY PadL(nQtdFun ,20)
		@nLin,090 PSAY PadL(nQtdMed ,12)
		@nLin,115 PSAY PadL(nQtdOut ,06)
		
		nTotInf  += nQtdInf
		nTotFun  += nQtdFun
		nTotMed  += nQtdMed
		nTotOut  += nQtdOut
		
		nQtdInf := 0
		nQtdFun := 0
		nQtdMed := 0
		nQtdOut := 0
		
		nLin   += 1
		
		If cChave != TRB_UNIDAD + TRB_GRUPO
			nLin += 1
			@nLin,00 PSAY STR0021//"Totais: "
			@nLin,040 PSAY PadL(nTotInf ,17)
			@nLin,065 PSAY PadL(nTotFun ,20)
			@nLin,090 PSAY PadL(nTotmed ,12)
			@nLin,115 PSAY PadL(nTotOut ,06)
			
			nTotInf  := 0
			nTotFun  := 0
			nTotMed  := 0
			nTotOut  := 0
			
			nLin   := 80
		EndIf
	EndDo
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Professores de ensino superior.                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("TRB3")
SetRegua( nCount3 )

Do While !Eof()
	
	cChave := TRB_UNIDAD + TRB_GRUPO
	Do While !Eof() .And. cChave == TRB_UNIDAD + TRB_GRUPO
		If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
			Cabec1 := STR0022//"Numero de Alunos - Professores da Educa็ใo Superior"
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 8
			
			@nLin,00 PSAY STR0011 + TRB_UNIDAD + " - " + Posicione("JA3", 1, xFilial("JA3") + TRB_UNIDAD, "JA3_DESLOC")//"Unidade: "
			nLin+=1
			
			@nLin,00 PSAY STR0012 + TRB_GRUPO+" - " + Posicione("SX5",1,xFilial("SX5")+"FC"+PadR(TRB_GRUPO,6),"X5DESCRI()" )//"Grupo "
			nLin+=1
			
			@nLin,00 PSAY __PrtThinLine()//Linha grafica grifada !
			nLin+=1
			
			@nLin,000 PSAY STR0013//"Area"
			@nLin,040 PSAY STR0023//"Da pr๓pria IES"
			@nLin,065 PSAY STR0024//"De outra IES"
			nLin+=1
			
			@nLin,00 PSAY __PrtThinLine()//Linha grafica grifada !
			nLin += 1
		EndIf
		
		cChave2 :=  TRB_UNIDAD + TRB_GRUPO + TRB_AREA
		Do While !Eof() .And.  cChave2 == TRB_UNIDAD + TRB_GRUPO + TRB_AREA
			
			cArea := TRB_AREA
			
			If SRA->( dbSeek( xFilial("SRA") + TRB3->TRB_CPF) )
				nQtdPSup += TRB_NUMALU
			Else
				nQtdOSup += TRB_NUMALU
			EndIf
			
			IncRegua()
			dbSkip()
		EndDo
		
		@nLin,000 PSAY cArea + " - "+Posicione("JAG",1,xFilial("JAG")+cArea,"JAG->JAG_DESC")
		@nLin,040 PSAY PadL(nQtdPSup ,17)
		@nLin,065 PSAY PadL(nQtdOSup ,20)
		
		nTotOSup  += nQtdOSup
		nTotPSup  += nQtdPSup
		
		nQtdMed := 0
		nQtdOut := 0
		
		nLin   += 1
		
		If cChave != TRB_UNIDAD + TRB_GRUPO
			nLin += 1
			@nLin,00 PSAY STR0021//"Totais: "
			@nLin,040 PSAY PadL(nTotPSup ,17)
			@nLin,065 PSAY PadL(nTotOSup ,20)
			
			nTotOSup  := 0
			nTotPSup  := 0
			
			nLin   := 80
		EndIf
	EndDo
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
Static Function AjustSX1(cPerg)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMV_PAR01 -> CURSO DE      ณ
//ณMV_PAR02 -> CURSO ATE     ณ
//ณMV_PAR03 -> UNIDADE DE    ณ
//ณMV_PAR04 -> UNIDADE ATE   ณ
//ณMV_PAR05 -> GRUPO DE      ณ
//ณMV_PAR06 -> GRUPO ATE     ณ
//ณMV_PAR07 -> PERIODO DE    ณ
//ณMV_PAR08 -> PERIODO ATE   ณ
//ณMV_PAR09 -> AREA DE       ณ
//ณMV_PAR10 -> AREA ATE      ณ
//ณMV_PAR11 -> ANO LETIVO DE ณ
//ณMV_PAR12 -> ANO LETIVO ATEณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
PutSx1(cPerg,"01","Curso padrao de?" ,"","","mv_ch1","C",6,0,1,"G","","","","","mv_par01","","",""," ","","","","","","","","","","","","")
PutSx1(cPerg,"02","Curso padrao ate?","","","mv_ch2","C",6,0,1,"G","","","","","mv_par02","","",""," ","","","","","","","","","","","","")

PutSx1(cPerg,"03","Unidade de?" ,"","","mv_ch3","C",6,0,1,"G","","","","","mv_par03","","",""," ","","","","","","","","","","","","")
PutSx1(cPerg,"04","Unidade ate?","","","mv_ch4","C",6,0,1,"G","","","","","mv_par04","","",""," ","","","","","","","","","","","","")

PutSx1(cPerg,"05","Grupo de?" ,"","","mv_ch5","C",3,0,1,"G","","","","","mv_par05","","",""," ","","","","","","","","","","","","")
PutSx1(cPerg,"06","Grupo ate?","","","mv_ch6","C",3,0,1,"G","","","","","mv_par06","","",""," ","","","","","","","","","","","","")

PutSx1(cPerg,"07","Periodo do ano de?" ,"","","mv_ch7","C",2,0,1,"G","","","","","mv_par07","","",""," ","","","","","","","","","","","","")
PutSx1(cPerg,"08","Periodo do ano ate?","","","mv_ch8","C",2,0,1,"G","","","","","mv_par08","","",""," ","","","","","","","","","","","","")

PutSx1(cPerg,"09","Area de?" ,"","","mv_ch9","C",6,0,1,"G","","","","","mv_par09","","",""," ","","","","","","","","","","","","")
PutSx1(cPerg,"10","Area ate?","","","mv_chA","C",6,0,1,"G","","","","","mv_par10","","",""," ","","","","","","","","","","","","")

PutSx1(cPerg,"11","Ano letivo de?" ,"","","mv_chB","C",4,0,1,"G","","","","","mv_par11","","",""," ","","","","","","","","","","","","")
PutSx1(cPerg,"12","Ano letivo at้?","","","mv_chC","C",4,0,1,"G","","","","","mv_par12","","",""," ","","","","","","","","","","","","")

Return Nil
