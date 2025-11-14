#INCLUDE "ACAR295.ch"
#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAR295   บ Autor ณ THIAGO DOS REIS    บ Data ณ  17/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ RELACAO DE ALUNOS COM DESCONTO                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MODULO GESTAO EDUCACIONAL                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function ACAR295()
Local cDesc1         := STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3         := STR0003 //"RELACAO DE ALUNOS COM DESCONTO"
Local cPict          := ""
Local titulo         := STR0003 //"RELACAO DE ALUNOS COM DESCONTO"
Local nLin           := 80
Local Cabec1         := ""
Local Cabec2         := ""
Local imprime        := .T.
Local aOrd 			 := {} 

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 80
Private tamanho      := "P"
Private nomeprog     := "ACAR295" // nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cPerg        := "ACA295"
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "ACAR295" // nome do arquivo usado para impressao em disco

Private cString := "JE5"

//inclusao do parametros na sx1
PutSx1(cPerg,"01",STR0004             ," "," ","mv_ch0","C",15,0,0,"G","Vazio() .OR. ExistCpo('JA2')"       ,"JA2",,,"mv_par01") //"Ra de:"
PutSx1(cPerg,"02",STR0005             ," "," ","mv_ch1","C",15,0,0,"G","'Z' $ MV_PAR02 .OR. ExistCpo('JA2')","JA2",,,"mv_par02") //"Ra ate:"
PutSx1(cPerg,"03",STR0006             ," "," ","mv_ch2","C",06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"       ,"JAF",,,"mv_par03") //"Curso padrao de:"
PutSx1(cPerg,"04",STR0007             ," "," ","mv_ch3","C",06,0,0,"G","'Z' $ MV_PAR04 .OR. ExistCpo('JAF')","JAF",,,"mv_par04") //"Curso padrao ate:"
PutSx1(cPerg,"05",STR0008             ," "," ","mv_ch4","C",02,0,0,"G",""	 			                     ,""   ,,,"mv_par05") //"Periodo letivo de:"
PutSx1(cPerg,"06",STR0009             ," "," ","mv_ch5","C",02,0,0,"G","'Z' $ MV_PAR06 .OR. naovazio()"     ,""   ,,,"mv_par06") //"Periodo letivo ate:"
PutSx1(cPerg,"07",STR0031             ," "," ","mv_ch6","C",02,0,0,"G",""                                   ,""   ,,,"mv_par07") //"Perํodo De:"
PutSx1(cPerg,"08",STR0032             ," "," ","mv_ch7","C",02,0,0,"G","'Z' $ MV_PAR08 .OR. naovazio"       ,""   ,,,"mv_par08") //"Perํodo Ate:"
PutSx1(cPerg,"09",STR0010             ," "," ","mv_ch8","C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"       ,"J50",,,"mv_par09") //"Habilitacao de:"
PutSx1(cPerg,"10",STR0011             ," "," ","mv_ch9","C",06,0,0,"G","'Z' $ MV_PAR10 .OR. ExistCpo('JDK')","J50",,,"mv_par10") //"Habilitacao ate:"
PutSx1(cPerg,"11",STR0033             ," "," ","mv_cha","C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"       ,"J50",,,"mv_par11") //"Habilita็ใo 2 De:"
PutSx1(cPerg,"12",STR0034             ," "," ","mv_chb","C",06,0,0,"G","'Z' $ MV_PAR12 .OR. ExistCpo('JDK')","J50",,,"mv_par12") //"Habilita็ใo 2 Ate:"
PutSx1(cPerg,"13",STR0012             ," "," ","mv_chc","C",04,0,0,"G",""                                   ,""   ,,,"mv_par13") //"Ano de:"
PutSx1(cPerg,"14",STR0013             ," "," ","mv_chd","C",04,0,0,"G","'Z' $ MV_PAR14 .OR. NAOVAZIO()"     ,""   ,,,"mv_par14") //"Ano ate:"
PutSx1(cPerg,"15",STR0014             ," "," ","mv_che","C",06,0,0,"G","Vazio().Or. ExistCpo('JA3')"        ,"JA3",,,"mv_par15") //"Unidade de:"
PutSx1(cPerg,"16",STR0015             ," "," ","mv_chf","C",06,0,0,"G","'Z' $ MV_PAR16 .OR. ExistCpo('JA3')","JA3",,,"mv_par16") //"Unidade ate:"
PutSx1(cPerg,"17",STR0016             ," "," ","mv_chg","C",03,0,0,"G",""                                   ,""   ,,,"mv_par17") //"Turno de:"
PutSx1(cPerg,"18",STR0017             ," "," ","mv_chh","C",03,0,0,"G","'Z' $ MV_PAR18 .OR. NAOVAZIO()"     ,""   ,,,"mv_par18") //"Turno ate:"
PutSx1(cPerg,"19",STR0018             ," "," ","mv_chi","C",10,0,0,"G","Vazio().Or. ExistCpo('JDV')"        ,"JDV",,,"mv_par19") //"Oficio de:"
PutSx1(cPerg,"20",STR0019             ," "," ","mv_chj","C",10,0,0,"G","'Z' $ MV_PAR20 .OR. ExistCpo('JDV')","JDV",,,"mv_par20") //"Oficio ate:"
PutSx1(cPerg,"21",STR0020             ," "," ","mv_chk","C",10,0,0,"G","Vazio() .OR. ExistCpo('JE4')"       ,"JE4",,,"mv_par21") //"Lote de:"
PutSx1(cPerg,"22",STR0021             ," "," ","mv_chl","C",10,0,0,"G","'Z' $ MV_PAR22 .OR. ExistCpo('JE4')","JE4",,,"mv_par22") //"Lote ate:"
PutSx1(cPerg,"23",STR0022             ," "," ","mv_chm","C",16,0,0,"G","Vazio()"                            ,""   ,,,"mv_par23") //"Registro de:"
PutSx1(cPerg,"24",STR0023             ," "," ","mv_chn","C",16,0,0,"G","'Z' $ MV_PAR24 .OR. NAOVAZIO()"     ,""   ,,,"mv_par24") //"Registro ate:"
PutSx1(cPerg,"25",STR0024             ," "," ","mv_cho","D",08,0,0,"G","naovazio"                           ,""   ,,,"mv_par25") //"Dt. Disponivel de:"
PutSx1(cPerg,"26",STR0025             ," "," ","mv_chp","D",08,0,0,"G","naovazio"                           ,""   ,,,"mv_par26") //"Dt. Disponivel ate:"

If !Pergunte(cPerg, .T.)
	Return NIL
EndIf    

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  17/06/05   บฑฑ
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
Local cQuebra := ""
Local cQuery  := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ mv_par01 - Ra de             ?                               ณ
//ณ mv_par02 - Ra ate            ?                               ณ
//ณ mv_par03 - Curso padrao de   ?                               ณ
//ณ mv_par04 - Curso padrao ate  ?                               ณ
//ณ mv_par05 - Periodo letivo de ?                               ณ
//ณ mv_par06 - Periodo letivo ate?                               ณ
//ณ mv_par07 - Periodo de        ?                               ณ
//ณ mv_par08 - Periodo ate       ?                               ณ
//ณ mv_par09 - Habilitacao de    ?                               ณ
//ณ mv_par10 - Habilitacao ate   ?                               ณ
//ณ mv_par11 - Habilitacao 2 de  ?                               ณ
//ณ mv_par12 - Habilitacao 2 ate ?                               ณ
//ณ mv_par13 - Ano de            ?                               ณ
//ณ mv_par14 - Ano ate           ?                               ณ
//ณ mv_par15 - Unidade de        ?                               ณ
//ณ mv_par16 - Unidade ate       ?                               ณ
//ณ mv_par17 - Turno de          ?                               ณ
//ณ mv_par18 - Turno ate         ?                               ณ
//ณ mv_par19 - Oficio de         ?                               ณ
//ณ mv_par20 - Oficio ate        ?                               ณ
//ณ mv_par21 - Lote de           ?                               ณ
//ณ mv_par22 - Lote ate          ?                               ณ
//ณ mv_par23 - Registro de       ?                               ณ
//ณ mv_par24 - Registro ate      ?                               ณ
//ณ mv_par25 - Dt. Disponivel de ?                               ณ
//ณ mv_par26 - Dt. Disponivel ate?                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู


//monta a query de select com os parametros
cQuery := "SELECT DISTINCT JA3_CODLOC, JE5_ANOLET, JE5_CODCUR, JA3_DESLOC, JAF_DESC, JE5_NUMRA, JA2_NOME, JE7_PERC "
cQuery += "FROM " + RetSqlName("JA2") + " JA2, " + RetSqlName("JAR") + " JAR, " + RetSqlName("JA3") + " JA3, " 
cQuery += RetSqlName("JAF") + " JAF, " + RetSqlName("JE5") + " JE5, " + RetSqlName("JBT") + " JBT, " 
cQuery += RetSqlName("JE7") + " JE7, " + RetSqlName("JBE") + " JBE, " + RetSqlName("JAH") + " JAH, " 
cQuery += RetSqlName("JDU") + " JDU "

cQuery += "WHERE JA2_FILIAL = '" + xFilial("JA2") + "' "
cQuery += "AND JAR_FILIAL = '" + xFilial("JDU") + "' "
cQuery += "AND JA3_FILIAL = '" + xFilial("JBE") + "' "
cQuery += "AND JAF_FILIAL = '" + xFilial("JAH") + "' "
cQuery += "AND JE5_FILIAL = '" + xFilial("JA3") + "' "
cQuery += "AND JBT_FILIAL = '" + xFilial("JAF") + "' " 
cQuery += "AND JE7_FILIAL = '" + xFilial("JAF") + "' " 
cQuery += "AND JBE_FILIAL = '" + xFilial("JAF") + "' " 
cQuery += "AND JAH_FILIAL = '" + xFilial("JAF") + "' " 
cQuery += "AND JDU_FILIAL = '" + xFilial("JAF") + "' " 

cQuery += "AND JA2.D_E_L_E_T_ = '' "
cQuery += "AND JAR.D_E_L_E_T_ = '' "
cQuery += "AND JA3.D_E_L_E_T_ = '' "
cQuery += "AND JAF.D_E_L_E_T_ = '' "
cQuery += "AND JE5.D_E_L_E_T_ = '' "
cQuery += "AND JBT.D_E_L_E_T_ = '' "
cQuery += "AND JE7.D_E_L_E_T_ = '' "
cQuery += "AND JBE.D_E_L_E_T_ = '' "
cQuery += "AND JAH.D_E_L_E_T_ = '' "
cQuery += "AND JDU.D_E_L_E_T_ = '' "

cQuery += "AND JE5_NUMRA = JA2_NUMRA "
cQuery += "AND JE5_CODCUR = JAF_COD "
cQuery += "AND JE5_UNIDAD = JA3_CODLOC "
cQuery += "AND JE5_UNIDAD = JBT_UNIDAD "
cQuery += "AND JE5_ANOLET = JBT_ANOLET "
cQuery += "AND JE5_CODCUR = JBT_CODCUR "
cQuery += "AND JE5_TIPO = JBT_TIPO "
cQuery += "AND JBT_EQUIV = JE7_CODIGO "
cQuery += "AND JE5_NOTA BETWEEN JE7_NOTINI AND JE7_NOTFIM "
cQuery += "AND JE5_NUMRA = JBE_NUMRA "
cQuery += "AND JBE_CODCUR = JAR_CODCUR "
cQuery += "AND JBE_CODCUR = JAH_CODIGO "
cQuery += "AND JDU_NUMRA = JE5_NUMRA AND JDU_VERSAO = JAF_VERSAO AND JDU_CURSO = JAH_CURSO AND JDU_ANOLET = JE5_ANOLET "

cQuery += "AND JA2_NUMRA  BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
cQuery += "AND JE5_CODCUR BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' "
cQuery += "AND JAR_PERIOD BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' "
cQuery += "AND JDU_PERIOD BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' "
cQuery += "AND JAR_HABILI BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "' "
cQuery += "AND JDU_HABIL2 BETWEEN '" + MV_PAR11 + "' AND '" + MV_PAR12 + "' "
cQuery += "AND JAR_ANOLET BETWEEN '" + MV_PAR13 + "' AND '" + MV_PAR14 + "' "
cQuery += "AND JA3_CODLOC BETWEEN '" + MV_PAR15 + "' AND '" + MV_PAR16 + "' "
cQuery += "AND JAH_TURNO  BETWEEN '" + MV_PAR17 + "' AND '" + MV_PAR18 + "' "
cQuery += "AND JDU_OFICIO BETWEEN '" + MV_PAR19 + "' AND '" + MV_PAR20 + "' "
cQuery += "AND JDU_LOTE   BETWEEN '" + MV_PAR21 + "' AND '" + MV_PAR22 + "' "
cQuery += "AND JDU_REGIST BETWEEN '" + MV_PAR23 + "' AND '" + MV_PAR24 + "' "
cQuery += "AND JDU_DDISP  BETWEEN '" + DTOS(MV_PAR25) + "' AND '" + DTOS(MV_PAR26) + "' "

cQuery += " ORDER BY JA3_CODLOC, JE5_ANOLET, JE5_CODCUR, JE5_NUMRA "

cQuery := ChangeQuery(cQuery)

//memowrite("ACAR295.TXT",cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERY", .F., .T.)

dbSelectArea("QUERY")

SetRegua(QUERY->(RecCount()))

While !QUERY->(EOF())

   	//Verifica o cancelamento pelo usuario...
   	If lAbortPrint
      QUERY->(dbCloseArea())	
      @nLin,00 PSAY STR0026 //"*** CANCELADO PELO OPERADOR ***"
      Exit
   	Endif
	
	If cQuebra <> QUERY->JA3_CODLOC+QUERY->JE5_ANOLET+QUERY->JE5_CODCUR
		cQuebra := QUERY->JA3_CODLOC+QUERY->JE5_ANOLET+QUERY->JE5_CODCUR
		nLin := 80
	Else
	   	//Impressao do cabecalho do relatorio...
	   	If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
	
	      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	      nLin := 6		  
		  @nLin,00 PSAY STR0027 + QUERY->JA3_DESLOC //"UNIDADE: "
		  nLin += 1		  
		  @nLin,00 PSAY STR0028 + QUERY->JE5_ANOLET //"ANO: "
		  nLin += 1
		  @nLin,00 PSAY STR0029 + QUERY->JAF_DESC	  		   //"CURSO: "
		  nLin += 3   
	  	  @nLin,000 PSAY __PrtThinLine()
		  nLin += 1   // 1             15    20                       25                43
	   	  @nLin,00 PSAY STR0030 //"MATRICULA           NOME                                       %DESCONTO"
		  nLin += 1
	  	  @nLin,000 PSAY __PrtThinLine()
		  nLin += 1	
	   	Endif
	
	 
	    @nLin,00 PSAY QUERY->JE5_NUMRA
	    @nLin,20 PSAY Substr(alltrim(QUERY->JA2_NOME),1,20)
		@nLin,63 PSAY ALLTRIM(STR(QUERY->JE7_PERC)) + "%"
		nLin += 1

	   QUERY->(dbSkip()) // Avanca o ponteiro do registro no arquivo	
	Endif
EndDo 

QUERY->(dbCloseArea())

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

Return
