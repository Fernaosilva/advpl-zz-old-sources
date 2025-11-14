#INCLUDE "PROTHEUS.CH" 
#INCLUDE "ACAR025.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAR025   บ Autor ณ Fernando Salvatori บ Data ณ 27/01/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Candidatos aprovados por disciplina                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACAR025

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local cDesc1         := STR0001//"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0002//"de acordo com os parametros informados pelo usuario."
Local cDesc3         := STR0003//"Candidatos aprovados por disciplina"
Local cPict          := ""
Local titulo         := STR0004//"Candidatos aprovados"
Local nLin           := 132
Local Cabec1         := ""
Local Cabec2         := ""
Local imprime        := .T.
Local cPerg          := "ACR025"
Local nCount         := 0

Private aOrd             := {STR0005,STR0006}//"Alfab้tica"//"Classifica็ใo"
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 80
Private tamanho      := "M"
Private nomeprog     := "ACAR025" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { STR0007, 1, STR0008, 2, 2, 1, "", 1}//"Zebrado"//"Administracao"
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "ACAR025" // Coloque aqui o nome do arquivo usado para impressao em disco

#IFNDEF TOP
	MsgStop(STR0009,STR0010)//"Este relat๓rio deve ser utilizado somente em versใo Top Connect"//"Aten็ใo"
	Return Nil
#ENDIF

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria grupo de pergunta para este relat๓rio.                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AjustSX1(cPerg)
Pergunte( cPerg, .F. )

dbSelectArea("JA1")
dbSetOrder(1)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint("JA1",NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,"JA1")

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. PROCESSA monta janela com a regua de processamento.  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Processa({|| RunQuery(aReturn[8],@nCount)},Titulo)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin,nCount) },Titulo)

If Select("TRB") > 0
	TRB->( dbCloseArea() )
EndIf

dbSelectArea("JA1")

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRUNQUERY  บAutor  ณFernando & Gustavo  บ Data ณ 27/01/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Processa as informacoes para impressao                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAR025                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RunQuery(nOrdem,nCount)
Local cQuery := ""

ProcRegua( 4 )

cQuery += "SELECT DISTINCT "
cQuery += "  JA1.JA1_PROSEL PROSEL,"
cQuery += "  JA1.JA1_CODINS CODINS,"
cQuery += "  JA1.JA1_NOME   NOME,"
cQuery += "  JA1.JA1_DTNASC DTNASC, "
cQuery += "  JA1.JA1_RG     RG,"
cQuery += "  JAH.JAH_DESC   DESCUR,"
cQuery += "  JAX.JAX_ITEM   OPCAO,"
cQuery += "  JAH.JAH_TURNO  TURNO,"
cQuery += "  JAH.JAH_UNIDAD UNIDAD,"
cQuery += "  JB4.JB4_CODDIS CODDIS,"
cQuery += "  JB4.JB4_PONTUA PONTDIS,"
cQuery += "  JAE.JAE_DESC   DESCDIS,"
cQuery += "  JAV.JAV_PONTUA PONTUA,"
cQuery += "  JAV.JAV_POSICA POSICA,"
cQuery += "  JA8.JA8_PESO   PESO "
 
cQuery += "FROM "
cQuery += "  SIGAQA.JA1010 JA1 ,"
cQuery += "  SIGAQA.JAH010 JAH ,"
cQuery += "  SIGAQA.JAX010 JAX ,"
cQuery += "  SIGAQA.JB4010 JB4 ,"
cQuery += "  SIGAQA.JAC010 JAC ,"
cQuery += "  SIGAQA.JAE010 JAE ,"
cQuery += "  SIGAQA.JAV010 JAV , "
cQuery += "  SIGAQA.JA8010 JA8  "
  
cQuery += "WHERE "
cQuery += "  JA1.JA1_FILIAL = '"+xFilial("JA1")+"' AND "
cQuery += "  JA1.JA1_PROSEL BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' AND  "
cQuery += "  JA1.JA1_STATUS = '"+MV_PAR13+"' AND "
cQuery += "  JA1.JA1_LOCAL BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' AND "
cQuery += "  JA1.D_E_L_E_T_ <> '*' AND "

cQuery += "  JAC.JAC_FILIAL = '"+xFilial("JAC")+"' AND  "
cQuery += "  JAC.JAC_CODIGO = JA1.JA1_PROSEL AND "
cQuery += "  JAC.JAC_CODCHA BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"' AND "
cQuery += "  JAC.D_E_L_E_T_ <> '*' AND  "

cQuery += "  JAV.JAV_FILIAL = '"+xFilial("JAV")+"' AND   "
cQuery += "  JAV.JAV_CODCAN = JA1.JA1_CODINS AND  "
cQuery += "  JAV.JAV_CODPRO = JA1.JA1_PROSEL AND "
cQuery += "  JAV.JAV_CODCUR = JAX.JAX_CODCUR AND  "
cQuery += "  JAV.D_E_L_E_T_ <> '*' AND "

cQuery += "  JAH.JAH_FILIAL = '"+xFilial("JAH")+"' AND  "
cQuery += "  JAH.JAH_CODIGO BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' AND  "
cQuery += "  JAH.JAH_UNIDAD BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' AND "
cQuery += "  JAH.D_E_L_E_T_ <> '*'AND  "

cQuery += "  JA8.JA8_FILIAL = '"+xFilial("JA8")+"' AND "
cQuery += "  JA8.JA8_CODIGO = JA1.JA1_PROSEL AND "
cQuery += "  JA8.JA8_FASE   = JAV.JAV_CODFAS AND "
cQuery += "  JA8.JA8_CODCUR = JAX.JAX_CODCUR AND "
cQuery += "  JA8.JA8_CODDIS = JB4.JB4_CODDIS AND "
cQuery += "  JA8.D_E_L_E_T_ <> '*' AND " 

cQuery += "  JAE.JAE_FILIAL = '"+xFilial("JAE")+"' AND "
cQuery += "  JAE.JAE_CODIGO = JB4.JB4_CODDIS AND "
cQuery += "  JAE.D_E_L_E_T_ <> '*' AND " 

cQuery += "  JAX.JAX_FILIAL = '"+xFilial("JAX")+"' AND "
cQuery += "  JAX.JAX_CODCAN = JA1.JA1_CODINS AND "
cQuery += "  JAX.JAX_ITEM BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' AND "
cQuery += "  JAX.JAX_CODCUR = JAH.JAH_CODIGO AND "
cQuery += "  JAX.D_E_L_E_T_ <> '*' AND " 

cQuery += "  JB4.JB4_FILIAL = '"+xFilial("JB4")+"' AND "
cQuery += "  JB4.JB4_PROCES = JA1.JA1_PROSEL AND "
cQuery += "  JB4.JB4_FASE   = JAV.JAV_CODFAS AND " 
cQuery += "  JB4.JB4_CODCAN = JA1.JA1_CODINS AND "
cQuery += "  JB4.JB4_CODCUR = JAH.JAH_CODIGO AND "
cQuery += "  JB4.JB4_CODDIS = JA8.JA8_CODDIS AND "
cQuery += "  JB4.D_E_L_E_T_ <> '*' "

If nOrdem == 1 //Ordem Alfabetica
	cQuery += "ORDER BY NOME"
ElseIf nOrdem == 2 //Ordem de Classificacao
	cQuery += "ORDER BY POSICA, NOME"
EndIf

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

IncProc(); IncProc()

TcSetField("TRB","DTNASC","D",8,0)
TcSetField("TRB","PONTUA" ,"N",TamSX3("JAV_PONTUA")[1],TamSX3("JAV_PONTUA")[2])
TcSetField("TRB","PONTDIS","N",TamSX3("JB4_PONTUA")[1],TamSX3("JAV_PONTUA")[2])
TcSetField("TRB","PESO"   ,"N",TamSX3("JA8_PESO  ")[1],TamSX3("JA8_PESO  ")[2])

dbSelectArea("TRB")
dbGotop()

nCount := 0
dbEval( {|| nCount++ } )

IncProc(); IncProc()

dbGotop()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ Fernando Salvatori บ Data ณ  27/01/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin,nCount)
Local cCodCand := ""

Cabec1 := PadR(STR0011,40)//"Candidato  "
Cabec1 += PadR(STR0012,20)//"Inscri็ใo  "
Cabec1 += PadR(STR0013,20)//"Documento  "
Cabec1 += PadR(STR0014,20)//"Nascimento "
Cabec1 += STR0015//"Nota Final    "
Cabec1 += STR0016//"Classifica็ใo "

Cabec2 := Space(10)
Cabec2 += PadR(STR0017,60)//"Disciplina "
Cabec2 += PadR(STR0018,36)//"Peso "
Cabec2 += PadR(STR0019,15)//"Nota "

SetRegua(nCount)

Do While !Eof()

	IncRegua()
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica o cancelamento pelo usuario...                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If lAbortPrint
		@nLin,00 PSAY STR0020//"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Impressao do cabecalho do relatorio. . .                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If nLin > 55
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin     := 9
	EndIf

	If cCodCand != TRB->CODINS
		nLin += 1
		@nLin,00  PSAY PadR(TRB->NOME,39)
		@nLin,41  PSAY TRB->CODINS
		@nLin,61  PSAY TRB->RG
		@nLin,81  PSAY DtoC(TRB->DTNASC)
		@nLin,101 PSAY TransForm(TRB->PONTUA,PesqPict("JAV","JAV_PONTUA"))
		@nLin,115 PSAY TRB->POSICA
		nLin += 1
		
		cCodCand := TRB->CODINS
	EndIf
	
	@nLin,10  PSAY PadR(TRB->DESCDIS,39)
	@nLin,71  PSAY TransForm(TRB->PESO,PesqPict("JA8","JA8_PESO"))
	@nLin,101 PSAY TransForm(TRB->PONTDIS,PesqPict("JB4","JB4_PONTUA"))
	
	nLin += 1
	
	dbSkip()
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
ฑฑบPrograma  ณAjustSX1  บAutor  ณFernando Salvatori  บ Data ณ 21/01/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria grupo de perguntas para este relatorio.                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAR025                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustSX1(cPerg)
Local aPerg  := {}
Local nInd   := 0
Local nLen   := 0 
Local nTam   := 0

AAdd(aPerg,{"01","Processo Selet. de?"  ,"C",TamSX3("JA1_PROSEL") [1],TamSX3("JA1_PROSEL") [2],"G","","","","","","",""})
AAdd(aPerg,{"02","Processo Selet. ate?" ,"C",TamSX3("JA1_PROSEL") [1],TamSX3("JA1_PROSEL") [2],"G","","","","","","",""})
AAdd(aPerg,{"03","Curso Vigente de?"    ,"C",TamSX3("JAX_CODCUR") [1],TamSX3("JAX_CODCUR") [2],"G","","","","","","","JAH"})
AAdd(aPerg,{"04","Curso Vigente ate?"   ,"C",TamSX3("JAX_CODCUR") [1],TamSX3("JAX_CODCUR") [2],"G","","","","","","","JAH"})
AAdd(aPerg,{"05","Op็ใo de Curso de?"   ,"C",TamSX3("JAX_ITEM")   [1],TamSX3("JAX_ITEM")   [2],"G","","","","","","",""})
AAdd(aPerg,{"06","Op็ใo de Curso at้?"  ,"C",TamSX3("JAX_ITEM")   [1],TamSX3("JAX_ITEM")   [2],"G","","","","","","",""})
AAdd(aPerg,{"07","Unidade de?"          ,"C",TamSX3("JAH_UNIDAD") [1],TamSX3("JAH_UNIDAD") [2],"G","","","","","","",""})
AAdd(aPerg,{"08","Unidade ate?"         ,"C",TamSX3("JAH_UNIDAD") [1],TamSX3("JAH_UNIDAD") [2],"G","","","","","","",""})
AAdd(aPerg,{"09","Local da Prova de?"   ,"C",TamSX3("JA1_LOCAL")  [1],TamSX3("JA1_LOCAL")  [2],"G","","","","","","",""})
AAdd(aPerg,{"10","Local da Prova ate?"  ,"C",TamSX3("JA1_LOCAL")  [1],TamSX3("JA1_LOCAL")  [2],"G","","","","","","",""})
AAdd(aPerg,{"11","Chamada Process. de?" ,"C",TamSX3("JAC_CODCHA ")[1],TamSX3("JAC_CODCHA ")[2],"G","","","","","","",""})
AAdd(aPerg,{"12","Chamada Process. at้?","C",TamSX3("JAC_CODCHA ")[1],TamSX3("JAC_CODCHA ")[2],"G","","","","","","",""})
AAdd(aPerg,{"13","Status do Candidato:" ,"C",TamSX3("JA1_STATUS") [1],TamSX3("JA1_STATUS") [2],"G","","","","","","",""})

nLen := Len( aPerg )

SX1->( dbSetOrder(1) ) 
nTam:=Len(SX1->X1_GRUPO)

For nInd := 1 to nLen
	If SX1->( !dbSeek( padr(cPerg,nTam) + aPerg[nInd,1], .F. ) )
		RecLock( "SX1", .T. )
		SX1->X1_GRUPO	:= cPerg
		SX1->X1_ORDEM	:= aPerg[nInd,1]
		SX1->X1_PERGUNT	:= aPerg[nInd,2]
		SX1->X1_VARIAVL	:= "mv_ch" + IIf( Val(aPerg[nInd,1]) < 10, Str(Val(aPerg[nInd,1]),1), Lower(chr(55+Val(aPerg[nInd,1]))) )
		SX1->X1_TIPO	:= aPerg[nInd,3]
		SX1->X1_TAMANHO	:= aPerg[nInd,4]
		SX1->X1_DECIMAL	:= aPerg[nInd,5]
		SX1->X1_GSC		:= aPerg[nInd,6]
		SX1->X1_VAR01	:= "mv_par" + aPerg[nInd,1]
		SX1->X1_DEF01	:= aPerg[nInd,7]
		SX1->X1_CNT01	:= aPerg[nInd,8]
		SX1->X1_DEF02	:= aPerg[nInd,9]
		SX1->X1_DEF03	:= aPerg[nInd,10]
		SX1->X1_DEF04	:= aPerg[nInd,11]
		SX1->X1_DEF05	:= aPerg[nInd,12]
		SX1->X1_F3		:= aPerg[nInd,13]
		SX1->( MsUnlock() )
	Endif
Next nInd

Return Nil
