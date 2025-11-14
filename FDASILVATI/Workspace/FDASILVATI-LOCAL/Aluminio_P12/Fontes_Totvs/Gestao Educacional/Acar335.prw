#INCLUDE "ACAR335.ch"
#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAR335   บ Autor ณ THIAGO DOS REIS    บ Data ณ  23/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ LIVRO REGISTRO DE CERTIFICADOS                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MODULO GESTAO EDUCACIONAL                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function ACAR335()
Local cDesc1         := STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3         := STR0003 //"LIVRO REGISTRO DE CERTIFICADOS"
Local cPict          := ""
Local titulo         := STR0003 //"LIVRO REGISTRO DE CERTIFICADOS"
Local nLin           := 80
Local Cabec1         := ""
Local Cabec2         := ""
Local imprime        := .T.
Local aOrd 			 := {} 

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 80
Private tamanho      := "M"
Private nomeprog     := "ACAR335" // nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cPerg        := "ACA335"
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "ACAR335" // nome do arquivo usado para impressao em disco

Private cString := "JDU"

//inclusao do parametros na sx1
PutSx1(cPerg,"01",STR0004," "," ","mv_ch0","C",15,0,0,"G","Vazio() .OR. ExistCpo('JA2')"       ,"JA2",,,"mv_par01") //"Ra de:"
PutSx1(cPerg,"02",STR0005," "," ","mv_ch1","C",15,0,0,"G","'Z' $ MV_PAR02 .OR. ExistCpo('JA2')","JA2",,,"mv_par02") //"Ra ate:"
PutSx1(cPerg,"03",STR0006             ," "," ","mv_ch2","C",06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"       ,"JAF",,,"mv_par03") //"Curso padrao de:"
PutSx1(cPerg,"04",STR0007," "," ","mv_ch3","C",06,0,0,"G","'Z' $ MV_PAR04 .OR. ExistCpo('JAF')","JAF",,,"mv_par04") //"Curso padrao ate:"
PutSx1(cPerg,"05",STR0008," "," ","mv_ch4","C",02,0,0,"G",""	 			                     ,""   ,,,"mv_par05") //"Periodo letivo de:"
PutSx1(cPerg,"06",STR0009," "," ","mv_ch5","C",02,0,0,"G","'Z' $ MV_PAR06 .OR. naovazio()"     ,""   ,,,"mv_par06") //"Periodo letivo ate:"
PutSx1(cPerg,"07",STR0010       ," "," ","mv_ch6","C",02,0,0,"G",""                                   ,""   ,,,"mv_par07") //"Periodo De:"
PutSx1(cPerg,"08",STR0011," "," ","mv_ch7","C",02,0,0,"G","'Z' $ MV_PAR08 .OR. naovazio"       ,""   ,,,"mv_par08") //"Periodo Ate:"
PutSx1(cPerg,"09",STR0012," "," ","mv_ch8","C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"       ,"J50",,,"mv_par09") //"Habilitacao de:"
PutSx1(cPerg,"10",STR0013," "," ","mv_ch9","C",06,0,0,"G","'Z' $ MV_PAR10 .OR. ExistCpo('JDK')","J50",,,"mv_par10") //"Habilitacao ate:"
PutSx1(cPerg,"11",STR0014," "," ","mv_cha","C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"       ,"J50",,,"mv_par11") //"Habilita็ใo 2 De:"
PutSx1(cPerg,"12",STR0015," "," ","mv_chb","C",06,0,0,"G","'Z' $ MV_PAR12 .OR. ExistCpo('JDK')","J50",,,"mv_par12") //"Habilita็ใo 2 Ate:"
PutSx1(cPerg,"13",STR0016," "," ","mv_chc","C",04,0,0,"G",""                                   ,""   ,,,"mv_par13") //"Ano de:"
PutSx1(cPerg,"14",STR0017," "," ","mv_chd","C",04,0,0,"G","'Z' $ MV_PAR14 .OR. NAOVAZIO()"     ,""   ,,,"mv_par14") //"Ano ate:"
PutSx1(cPerg,"15",STR0018," "," ","mv_che","C",06,0,0,"G","Vazio().Or. ExistCpo('JA3')"        ,"JA3",,,"mv_par15") //"Unidade de:"
PutSx1(cPerg,"16",STR0019," "," ","mv_chf","C",06,0,0,"G","'Z' $ MV_PAR16 .OR. ExistCpo('JA3')","JA3",,,"mv_par16") //"Unidade ate:"
PutSx1(cPerg,"17",STR0020," "," ","mv_chg","C",03,0,0,"G",""                                   ,""   ,,,"mv_par17") //"Turno de:"
PutSx1(cPerg,"18",STR0021," "," ","mv_chh","C",03,0,0,"G","'Z' $ MV_PAR18 .OR. NAOVAZIO()"     ,""   ,,,"mv_par18") //"Turno ate:"
PutSx1(cPerg,"19",STR0022," "," ","mv_chi","C",10,0,0,"G","Vazio().Or. ExistCpo('JDV')"        ,"JDV",,,"mv_par19") //"Oficio de:"
PutSx1(cPerg,"20",STR0023," "," ","mv_chj","C",10,0,0,"G","'Z' $ MV_PAR20 .OR. ExistCpo('JDV')","JDV",,,"mv_par20") //"Oficio ate:"
PutSx1(cPerg,"21",STR0024," "," ","mv_chk","C",10,0,0,"G","Vazio() .OR. ExistCpo('JE4')"       ,"JE4",,,"mv_par21") //"Lote de:"
PutSx1(cPerg,"22",STR0025," "," ","mv_chl","C",10,0,0,"G","'Z' $ MV_PAR22 .OR. ExistCpo('JE4')","JE4",,,"mv_par22") //"Lote ate:"
PutSx1(cPerg,"23",STR0026," "," ","mv_chm","C",16,0,0,"G","Vazio()"                            ,""   ,,,"mv_par23") //"Registro de:"
PutSx1(cPerg,"24",STR0027," "," ","mv_chn","C",16,0,0,"G","'Z' $ MV_PAR24 .OR. NAOVAZIO()"     ,""   ,,,"mv_par24") //"Registro ate:"
PutSx1(cPerg,"25",STR0028," "," ","mv_cho","D",08,0,0,"G","naovazio"                           ,""   ,,,"mv_par25") //"Dt. Disponivel de:"
PutSx1(cPerg,"26",STR0029," "," ","mv_chp","D",08,0,0,"G","naovazio"                           ,""   ,,,"mv_par26") //"Dt. Disponivel ate:"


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
ฑฑบFuno    ณRUNREPORT บ Autor ณ Thiago dos Reis    บ Data ณ  24/06/05   บฑฑ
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
Local nI := 0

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
cQuery := "SELECT DISTINCT JDU_LIVRO, JE8_LIVRO, JDU_CURSO, JAF_DESC, JDU_PERLET, JAR_DPERLE, JBL_MATPRF, RA_NOME, JAH_UNIDAD, JA3_DESLOC, JAH_CARGA, JDU_REGIST, JDU_NUMRA, JA2_NOME, JDU_TIPRET, JE8_ALUPAG "
cQuery += "FROM " + RetSqlName("JAF") + " JAF INNER JOIN " + RetSqlName("JDU") + " JDU ON JAF_COD = JDU_CURSO AND JAF_VERSAO = JDU_VERSAO "
cQuery += "INNER JOIN "+RetSqlName("JBE") + " JBE ON JBE_NUMRA = JDU_NUMRA AND JDU_PERLET = JBE_PERLET AND JDU_ANOLET = JBE_ANOLET "
cQuery += "INNER JOIN "+RetSqlName("JAH") + " JAH ON JAH_CODIGO = JBE_CODCUR AND JAH_VERSAO = JDU_VERSAO "
cQuery += "INNER JOIN "+RetSqlName("JA3") + " JA3 ON JA3_CODLOC = JAH_UNIDAD "
cQuery += "INNER JOIN "+RetSqlName("JA2") + " JA2 ON JA2_NUMRA = JDU_NUMRA "
cQuery += "INNER JOIN "+RetSqlName("JE8") + " JE8 ON JE8_CODIGO = JDU_LIVRO "
cQuery += "INNER JOIN "+RetSqlName("JBL") + " JBL ON JBL_CODCUR = JAH_CURSO AND JBL_PERLET = JDU_PERLET "
cQuery += "INNER JOIN "+RetSqlName("SRA") + " RA ON RA_MAT = JBL_MATPRF "   
cQuery += "INNER JOIN "+RetSqlName("JAR") + " JAR ON JAR_CODCUR = JAH_CODIGO AND JAR_PERLET = JDU_PERLET AND JAR_ANOLET = JDU_ANOLET "

cQuery += "WHERE JAF_FILIAL = '" + xFilial("JAF") + "' "
cQuery += "AND JDU_FILIAL = '" + xFilial("JDU") + "' "
cQuery += "AND JBE_FILIAL = '" + xFilial("JBE") + "' "
cQuery += "AND JAH_FILIAL = '" + xFilial("JAH") + "' "
cQuery += "AND JA3_FILIAL = '" + xFilial("JA3") + "' "
cQuery += "AND JA2_FILIAL = '" + xFilial("JA2") + "' " 
cQuery += "AND JE8_FILIAL = '" + xFilial("JE8") + "' " 
cQuery += "AND JBL_FILIAL = '" + xFilial("JBL") + "' " 
cQuery += "AND  RA_FILIAL = '" + xFilial("SRA") + "' "  
cQuery += "AND JAR_FILIAL = '" + xFilial("JAR") + "' " 

cQuery += "AND JAF.D_E_L_E_T_ = '' "
cQuery += "AND JDU.D_E_L_E_T_ = '' "
cQuery += "AND JBE.D_E_L_E_T_ = '' "
cQuery += "AND JAH.D_E_L_E_T_ = '' "
cQuery += "AND JA2.D_E_L_E_T_ = '' "
cQuery += "AND JA3.D_E_L_E_T_ = '' "        
cQuery += "AND JE8.D_E_L_E_T_ = '' "
cQuery += "AND JBL.D_E_L_E_T_ = '' "
cQuery += "AND RA.D_E_L_E_T_ = ' ' "
cQuery += "AND JAR.D_E_L_E_T_ = ' ' "

cQuery += "AND JA2_NUMRA  BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
cQuery += "AND JDU_CURSO  BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' "
cQuery += "AND JDU_PERLET BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' "
cQuery += "AND JDU_PERIOD BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' "
cQuery += "AND JDU_HABILI BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "' "
cQuery += "AND JDU_HABIL2 BETWEEN '" + MV_PAR11 + "' AND '" + MV_PAR12 + "' "
cQuery += "AND JDU_ANOLET BETWEEN '" + MV_PAR13 + "' AND '" + MV_PAR14 + "' "
cQuery += "AND JA3_CODLOC BETWEEN '" + MV_PAR15 + "' AND '" + MV_PAR16 + "' "
cQuery += "AND JAH_TURNO  BETWEEN '" + MV_PAR17 + "' AND '" + MV_PAR18 + "' "
cQuery += "AND JDU_OFICIO BETWEEN '" + MV_PAR19 + "' AND '" + MV_PAR20 + "' "
cQuery += "AND JDU_LOTE   BETWEEN '" + MV_PAR21 + "' AND '" + MV_PAR22 + "' "
cQuery += "AND JDU_REGIST BETWEEN '" + MV_PAR23 + "' AND '" + MV_PAR24 + "' "
cQuery += "AND JDU_DDISP  BETWEEN '" + DTOS(MV_PAR25) + "' AND '" + DTOS(MV_PAR26) + "' "

cQuery += "ORDER BY JDU_LIVRO, JDU_CURSO, JDU_PERLET, JBL_MATPRF, JAH_UNIDAD, JDU_REGIST "

cQuery := ChangeQuery(cQuery)

//memowrite("ACAR335.TXT",cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERY", .F., .T.)

dbSelectArea("QUERY")

SetRegua(QUERY->(RecCount()))

While !QUERY->(EOF())
	
	nI++ //incrementador do contador de numero de alunos por pagina
	
   	//Verifica o cancelamento pelo usuario...
   	If lAbortPrint
      QUERY->(dbCloseArea())	
      @nLin,00 PSAY STR0030 //"*** CANCELADO PELO OPERADOR ***"
      Exit
   	Endif
	
	If cQuebra <> QUERY->JDU_LIVRO+QUERY->JDU_CURSO+QUERY->JDU_PERLET+QUERY->JAR_DPERLE+QUERY->JAH_UNIDAD

		cQuebra := QUERY->JDU_LIVRO+QUERY->JDU_CURSO+QUERY->JDU_PERLET+QUERY->JAR_DPERLE+QUERY->JAH_UNIDAD
		nLin := 80    
		nI:=0
		
	Else                 
	    //Verifica quabra de linha e quebra de aluno por pagina
	   	If nLin >= 55 .or. QUERY->JE8_ALUPAG < nI  
	   	  nI:=1
	      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	      nLin := 6		  
		  @nLin,00 PSAY __PrtCenter(SM0->M0_NOME)
		  nLin += 1		  
		  @nLin,00 PSAY __PrtCenter(STR0031) //"PRO-REITORIA DE EXTENSAO"
		  nLin += 1
		  @nLin,00 PSAY __PrtCenter(STR0032+QUERY->JA3_DESLOC)  //"CAMPUS:"
		  nLin += 4
	   	  @nLin,00 PSAY STR0033+QUERY->JE8_LIVRO //"LIVRO:             "
		  nLin += 1
	   	  @nLin,00 PSAY STR0034+QUERY->JAF_DESC //"CURSO:             "
		  nLin += 1
	   	  @nLin,00 PSAY STR0035+QUERY->JE8_LIVRO //"PERIDO:            "
		  nLin += 1
	   	  @nLin,00 PSAY STR0036+QUERY->RA_NOME //"PROF. MINISTRANTE: "
		  nLin += 1
	   	  @nLin,00 PSAY STR0037+QUERY->JA3_DESLOC //"UNIDADE:           "
		  nLin += 2//    1               17                35                               68             84                 103
		  @nLin,00 PSAY STR0038 //"Registro        | Matricula       | Nome                           | Data         | Tp Retirada      | Assinatura"
		  nLin += 1
		  @nLin,00 PSAY __PrtThinLine()
		  nLin += 1		  
	   	Endif

	    @nLin,00 PSAY QUERY->JDU_REGIST
	    @nLin,18 PSAY QUERY->JDU_NUMRA
		@nLin,36 PSAY substr(ALLTRIM(QUERY->JA2_NOME),1,30)
	    @nLin,69 PSAY "___/___/____"
        If alltrim(QUERY->JDU_TIPRET) <> ""
        	If QUERY->JDU_TIPRET = "1"
			    @nLin,84 PSAY STR0039 //"Ata"
		    Else
			    @nLin,84 PSAY STR0040		     //"Carta Registrada"
		    EndIf
		EndIf       		
	    @nLin,103 PSAY "_________________________"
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