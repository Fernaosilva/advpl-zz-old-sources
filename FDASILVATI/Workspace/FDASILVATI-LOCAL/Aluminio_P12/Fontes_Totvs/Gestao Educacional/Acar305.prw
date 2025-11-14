#INCLUDE "ACAR305.ch"
#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAR305   บ Autor ณ THIAGO DOS REIS    บ Data ณ  20/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ RELACAO DE DIPLOMAS REGISTRADOS                            บฑฑ
ฑฑบ          ณ listar certif que possuam registro no campo JDU_REGIST     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MODULO GESTAO EDUCACIONAL                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function ACAR305()
Local cDesc1         := STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3         := STR0003 //"RELACAO DE DIPLOMAS REGISTRADOS"
Local cPict          := ""
Local titulo         := STR0003 //"RELACAO DE DIPLOMAS REGISTRADOS"
Local nLin           := 80
Local Cabec1         := ""
Local Cabec2         := ""
Local imprime        := .T.
Local aOrd 			 := {} 

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 80
Private tamanho      := "P"
Private nomeprog     := "ACAR305" // nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cPerg        := "ACA305"
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "ACAR305" // nome do arquivo usado para impressao em disco

Private cString := "JDU"

//inclusao do parametros na sx1
PutSx1(cPerg,"01",STR0004             ," "," ","mv_ch0","C",15,0,0,"G","Vazio() .OR. ExistCpo('JA2')"       ,"JA2",,,"mv_par01") //"Ra de:"
PutSx1(cPerg,"02",STR0005             ," "," ","mv_ch1","C",15,0,0,"G","'Z' $ MV_PAR02 .OR. ExistCpo('JA2')","JA2",,,"mv_par02") //"Ra ate:"
PutSx1(cPerg,"03",STR0006             ," "," ","mv_ch2","C",06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"       ,"JAF",,,"mv_par03") //"Curso padrao de:"
PutSx1(cPerg,"04",STR0007             ," "," ","mv_ch3","C",06,0,0,"G","'Z' $ MV_PAR04 .OR. ExistCpo('JAF')","JAF",,,"mv_par04") //"Curso padrao ate:"
PutSx1(cPerg,"05",STR0008             ," "," ","mv_ch4","C",02,0,0,"G",""	 			                     ,""   ,,,"mv_par05") //"Periodo letivo de:"
PutSx1(cPerg,"06",STR0009             ," "," ","mv_ch5","C",02,0,0,"G","'Z' $ MV_PAR06 .OR. naovazio()"     ,""   ,,,"mv_par06") //"Periodo letivo ate:"
PutSx1(cPerg,"07",STR0035             ," "," ","mv_ch6","C",02,0,0,"G",""                                   ,""   ,,,"mv_par07") //"Periodo De:"
PutSx1(cPerg,"08",STR0036             ," "," ","mv_ch7","C",02,0,0,"G","'Z' $ MV_PAR08 .OR. naovazio"       ,""   ,,,"mv_par08") //"Periodo Ate:"
PutSx1(cPerg,"09",STR0010             ," "," ","mv_ch8","C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"       ,"J50",,,"mv_par09") //"Habilitacao de:"
PutSx1(cPerg,"10",STR0011             ," "," ","mv_ch9","C",06,0,0,"G","'Z' $ MV_PAR10 .OR. ExistCpo('JDK')","J50",,,"mv_par10") //"Habilitacao ate:"
PutSx1(cPerg,"11",STR0037             ," "," ","mv_cha","C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"       ,"J50",,,"mv_par11") //"Habilita็ใo 2 De:"
PutSx1(cPerg,"12",STR0038             ," "," ","mv_chb","C",06,0,0,"G","'Z' $ MV_PAR12 .OR. ExistCpo('JDK')","J50",,,"mv_par12") //"Habilita็ใo 2 Ate:"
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
ฑฑบFuno    ณRUNREPORT บ Autor ณ Thiago dos Reis    บ Data ณ  20/06/05   บฑฑ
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
Local aTotAno := {}
Local aTotLocal := {}
Local aTotCurso := {}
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
cQuery := "SELECT DISTINCT SUBSTR(JDU_DREGIS,1,4) AS ANO, JA3_CODLOC, JA3_DESLOC, JDU_CURSO, JAF_DESC, JDU_REGIST, JDU_NUMRA, JDU_HABILI, JA2_NOME "
cQuery += "FROM " + RetSqlName("JAF") + " JAF INNER JOIN " + RetSqlName("JDU") + " JDU ON JAF_COD = JDU_CURSO AND JAF_VERSAO = JDU_VERSAO "
cQuery += "INNER JOIN "+RetSqlName("JBE") + " JBE ON JBE_NUMRA = JDU_NUMRA "
cQuery += "INNER JOIN "+RetSqlName("JAH") + " JAH ON JAH_CODIGO = JBE_CODCUR "
cQuery += "INNER JOIN "+RetSqlName("JA3") + " JA3 ON JA3_CODLOC = JAH_UNIDAD "
cQuery += "INNER JOIN "+RetSqlName("JA2") + " JA2 ON JA2_NUMRA = JDU_NUMRA "

cQuery += "WHERE JAF_FILIAL = '" + xFilial("JAF") + "' "
cQuery += "AND JDU_FILIAL = '" + xFilial("JDU") + "' "
cQuery += "AND JBE_FILIAL = '" + xFilial("JBE") + "' "
cQuery += "AND JAH_FILIAL = '" + xFilial("JAH") + "' "
cQuery += "AND JA3_FILIAL = '" + xFilial("JA3") + "' "
cQuery += "AND JA2_FILIAL = '" + xFilial("JA2") + "' " 

cQuery += "AND JAF.D_E_L_E_T_ = '' "
cQuery += "AND JDU.D_E_L_E_T_ = '' "
cQuery += "AND JBE.D_E_L_E_T_ = '' "
cQuery += "AND JAH.D_E_L_E_T_ = '' "
cQuery += "AND JA2.D_E_L_E_T_ = '' "
cQuery += "AND JA3.D_E_L_E_T_ = '' "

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
cQuery += "AND JDU_REGIST <> '' "// pois a regra de Certificados registrados e: listar certificados que possuem registro no campo JDU_REGIST
cQuery += "AND JDU_DDISP  BETWEEN '" + DTOS(MV_PAR25) + "' AND '" + DTOS(MV_PAR26) + "' "

cQuery += " ORDER BY ANO, JA3_CODLOC, JDU_CURSO, JDU_REGIST "

cQuery := ChangeQuery(cQuery)

//memowrite("ACAR305.TXT",cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERY", .F., .T.)

dbSelectArea("QUERY")

SetRegua(QUERY->(RecCount()))


While !QUERY->(EOF())
	nI++

	nPosAno   := aScan( aTotAno,   { |x| x[1] == QUERY->ANO } )
	nPosLocal := aScan( aTotLocal, { |x| x[1] == QUERY->JA3_CODLOC } )
	nPosCurso := aScan( aTotCurso, { |x| x[1] == QUERY->JDU_CURSO } )

	If nPosAno == 0
		aadd( aTotAno, { QUERY->ANO, 1 } )
    Else
		aTotAno[nPosAno][2] := aTotAno[nPosAno][2]+1
	EndIf

	If nPosLocal == 0
		aadd( aTotLocal, { QUERY->JA3_CODLOC, 1 } )
    Else
		aTotLocal[nPosLocal][2] := aTotLocal[nPosLocal][2]+1
	EndIf

	If nPosCurso == 0
		aadd( aTotCurso, { QUERY->JDU_CURSO, 1 } )
    Else
		aTotCurso[nPosCurso][2] := aTotCurso[nPosCurso][2]+1
	EndIf

	QUERY->(dbSkip())
EndDo


QUERY->(dbGoTop())
While !QUERY->(EOF())

   	//Verifica o cancelamento pelo usuario...
   	If lAbortPrint
      QUERY->(dbCloseArea())	
      @nLin,00 PSAY STR0026 //"*** CANCELADO PELO OPERADOR ***"
      Exit
   	Endif
	
	If cQuebra <> QUERY->ANO+QUERY->JA3_CODLOC+QUERY->JDU_CURSO
	
		If cQuebra <> ""
			nPosAno   := aScan( aTotAno,   { |x| x[1] == cAno } )
			nPosLocal := aScan( aTotLocal, { |x| x[1] == cLocal } )
			nPosCurso := aScan( aTotCurso, { |x| x[1] == cCurso } )
		
		   	If nLin > 50 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
		      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		      nLin := 3	
		    Endif
		    nLin += 3
   	  	    @nLin,00 PSAY __PrtThinLine()
		    nLin += 1
		    @nLin,00 PSAY STR0027+str(aTotCurso[nPosCurso][2]) //"TOTAL DE DIPLOMAS NO CURSO:              "
		    nLin += 1
		    @nLin,00 PSAY STR0028+str(aTotLocal[nPosLocal][2]) //"TOTAL DE DILOMAS REGISTRADOS NA UNIDADE: "
		    nLin += 1
	    	@nLin,00 PSAY STR0029+str(aTotAno[nPosAno][2]) //"TOTAL DE DIPLOMAS REGISTRADOS NO ANO:    "
	    	nLin += 1                                                              
	    	@nLin,00 PSAY STR0030+str(nI) //"TOTAL DE DIPLOMAS REGISTRADOS:           "
	    	nLin += 1	    	
		EndIf

		cQuebra := QUERY->ANO+QUERY->JA3_CODLOC+QUERY->JDU_CURSO
		nLin := 80    
		
	Else                 
	
	   	//Impressao do cabecalho do relatorio...
	   	If nLin >= 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
	
	      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	      nLin := 6		  
		  @nLin,00 PSAY STR0031 + QUERY->ANO //"ANO DE REGISTRO: "
		  nLin += 1		  
		  @nLin,00 PSAY STR0032 + QUERY->JA3_DESLOC //"UNIDADE: "
		  nLin += 1
		  @nLin,00 PSAY STR0033 + QUERY->JAF_DESC	  		   //"CURSO: "
		  nLin += 3   
	  	  @nLin,000 PSAY __PrtThinLine()
		  nLin += 1   // 1             15        25              41     48                       
	   	  @nLin,00 PSAY STR0034 //"No. DO REGISTRO         MATRICULA       HAB.   NOME"
		  nLin += 1
	  	  @nLin,000 PSAY __PrtThinLine()
		  nLin += 1	
	   	Endif
	
	 
	    @nLin,00 PSAY QUERY->JDU_REGIST
	    @nLin,24 PSAY QUERY->JDU_NUMRA
	    @nLin,40 PSAY QUERY->JDU_HABILI	    
		@nLin,47 PSAY ALLTRIM(QUERY->JA2_NOME)
		nLin += 1   
		
		cAno   := QUERY->ANO
		cLocal := QUERY->JA3_CODLOC
		cCurso := QUERY->JDU_CURSO

	   QUERY->(dbSkip()) // Avanca o ponteiro do registro no arquivo	
	Endif
EndDo 

If nI > 0
   	If nLin > 50 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 6	
    Endif
    
	nPosAno   := aScan( aTotAno,   { |x| x[1] == cAno } )
	nPosLocal := aScan( aTotLocal, { |x| x[1] == cLocal } )
	nPosCurso := aScan( aTotCurso, { |x| x[1] == cCurso } )		
	
	@nLin,00 PSAY __PrtThinLine()
	nLin += 1
	@nLin,00 PSAY STR0027+str(aTotCurso[nPosCurso][2]) //"TOTAL DE DIPLOMAS NO CURSO:              "
	nLin += 1
	@nLin,00 PSAY STR0028+str(aTotLocal[nPosLocal][2]) //"TOTAL DE DILOMAS REGISTRADOS NA UNIDADE: "
	nLin += 1
	@nLin,00 PSAY STR0029+str(aTotAno[nPosAno][2]) //"TOTAL DE DIPLOMAS REGISTRADOS NO ANO:    "
	nLin += 1                                                              
	@nLin,00 PSAY STR0030+str(nI) //"TOTAL DE DIPLOMAS REGISTRADOS:           "
EndIf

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