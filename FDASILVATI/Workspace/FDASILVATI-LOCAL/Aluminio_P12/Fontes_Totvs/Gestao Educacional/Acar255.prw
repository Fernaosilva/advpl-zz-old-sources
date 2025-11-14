#INCLUDE "ACAR255.ch"
#INCLUDE "Protheus.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAR255   บ Autor ณ THIAGO DOS REIS    บ Data ณ  27/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relacao da Emissao de Diplomas e Certificados              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACAR255()

Local cDesc1         := STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3         := STR0003 //"RELACAO DE EMISSAO DE DIPLOMAS E CERTIFICADOS"
Local cPict          := ""
Local titulo         := STR0003 //"RELACAO DE EMISSAO DE DIPLOMAS E CERTIFICADOS"
Local nLin           := 80
Local Cabec1         := ""
Local Cabec2         := ""
Local imprime        := .T.
Local aOrd 			 := {} 

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 80
Private tamanho      := "M"
Private nomeprog     := "ACAR255"  
Private nTipo        := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cPerg        := "ACR255"
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "ACAR255" 
Private cString := "JDU"

PutSx1(cPerg,"01",STR0004," "," ","mv_ch0","C",15,0,0,"G","Vazio() .OR. ExistCpo('JA2')"       ,"JA2",,,"mv_par01") //"Ra de:"
PutSx1(cPerg,"02",STR0005," "," ","mv_ch1","C",15,0,0,"G","'Z' $ MV_PAR02 .OR. ExistCpo('JA2')","JA2",,,"mv_par02") //"Ra ate:"
PutSx1(cPerg,"03",STR0047," "," ","mv_ch2","C",06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"       ,"JAF",,,"mv_par03") //"Curso padrao de:"
PutSx1(cPerg,"04",STR0006," "," ","mv_ch3","C",06,0,0,"G","'Z' $ MV_PAR04 .OR. ExistCpo('JAF')","JAF",,,"mv_par04") //"Curso padrao ate:"
PutSx1(cPerg,"05",STR0007 ," "," ","mv_ch4","C",02,0,0,"G",""	 			                     ,""   ,,,"mv_par05") //"Periodo letivo de:"
PutSx1(cPerg,"06",STR0008," "," ","mv_ch5","C",02,0,0,"G","'Z' $ MV_PAR06 .OR. naovazio()"     ,""   ,,,"mv_par06") //"Periodo letivo ate:"
PutSx1(cPerg,"07",STR0009," "," ","mv_ch6","C",02,0,0,"G",""                                   ,""   ,,,"mv_par07") //"Periodo De:"
PutSx1(cPerg,"08",STR0010," "," ","mv_ch7","C",02,0,0,"G","'Z' $ MV_PAR08 .OR. naovazio"       ,""   ,,,"mv_par08") //"Periodo Ate:"
PutSx1(cPerg,"09",STR0011," "," ","mv_ch8","C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"       ,"J50",,,"mv_par09") //"Habilitacao de:"
PutSx1(cPerg,"10",STR0012  ," "," ","mv_ch9","C",06,0,0,"G","'Z' $ MV_PAR10 .OR. ExistCpo('JDK')","J50",,,"mv_par10") //"Habilitacao ate:"
PutSx1(cPerg,"11",STR0013 ," "," ","mv_cha","C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"       ,"J50",,,"mv_par11") //"Habilita็ใo 2 De:"
PutSx1(cPerg,"12",STR0014," "," ","mv_chb","C",06,0,0,"G","'Z' $ MV_PAR12 .OR. ExistCpo('JDK')","J50",,,"mv_par12") //"Habilita็ใo 2 Ate:"
PutSx1(cPerg,"13",STR0015," "," ","mv_chc","C",04,0,0,"G",""                                   ,""   ,,,"mv_par13") //"Ano de:"
PutSx1(cPerg,"14",STR0016," "," ","mv_chd","C",04,0,0,"G","'Z' $ MV_PAR14 .OR. NAOVAZIO()"     ,""   ,,,"mv_par14") //"Ano ate:"
PutSx1(cPerg,"15",STR0017," "," ","mv_che","C",06,0,0,"G","Vazio().Or. ExistCpo('JA3')"        ,"JA3",,,"mv_par15") //"Unidade de:"
PutSx1(cPerg,"16",STR0018," "," ","mv_chf","C",06,0,0,"G","'Z' $ MV_PAR16 .OR. ExistCpo('JA3')","JA3",,,"mv_par16") //"Unidade ate:"
PutSx1(cPerg,"17",STR0019," "," ","mv_chg","C",03,0,0,"G",""                                   ,""   ,,,"mv_par17") //"Turno de:"
PutSx1(cPerg,"18",STR0020," "," ","mv_chh","C",03,0,0,"G","'Z' $ MV_PAR18 .OR. NAOVAZIO()"     ,""   ,,,"mv_par18") //"Turno ate:"
PutSx1(cPerg,"19",STR0021," "," ","mv_chi","C",10,0,0,"G","Vazio().Or. ExistCpo('JDV')"        ,"JDV",,,"mv_par19") //"Oficio de:"
PutSx1(cPerg,"20",STR0022," "," ","mv_chj","C",10,0,0,"G","'Z' $ MV_PAR20 .OR. ExistCpo('JDV')","JDV",,,"mv_par20") //"Oficio ate:"
PutSx1(cPerg,"21",STR0023," "," ","mv_chk","C",10,0,0,"G","Vazio() .OR. ExistCpo('JE4')"       ,"JE4",,,"mv_par21") //"Lote de:"
PutSx1(cPerg,"22",STR0024," "," ","mv_chl","C",10,0,0,"G","'Z' $ MV_PAR22 .OR. ExistCpo('JE4')","JE4",,,"mv_par22") //"Lote ate:"
PutSx1(cPerg,"23",STR0025," "," ","mv_chm","C",16,0,0,"G","Vazio()"                            ,""   ,,,"mv_par23") //"Registro de:"
PutSx1(cPerg,"24",STR0026," "," ","mv_chn","C",16,0,0,"G","'Z' $ MV_PAR24 .OR. NAOVAZIO()"     ,""   ,,,"mv_par24") //"Registro ate:"
PutSx1(cPerg,"25",STR0027," "," ","mv_cho","D",08,0,0,"G","naovazio"                           ,""   ,,,"mv_par25") //"Dt. Disponivel de:"
PutSx1(cPerg,"26",STR0028," "," ","mv_chp","D",08,0,0,"G","naovazio"                           ,""   ,,,"mv_par26") //"Dt. Disponivel ate:"
PutSx1(cPerg,"27",STR0029," "," ","mv_chq","C",01,0,0,"C","naovazio"                           ,""   ,,,"mv_par27",STR0030,STR0030,STR0030,"",STR0031,STR0031,STR0031) //"Analitico/Sintetico?"###"Analitico"###"Analitico"###"Analitico"###"Sintetico"###"Sintetico"###"Sintetico"

If !Pergunte(cPerg, .T.)
	Return Nil
EndIf    

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return Nil
Endif

nTipo := If(aReturn[4]==1,15,18)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ Thiago dos Reis    บ Data ณ  27/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAR255 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local cQuebra 	 := ""
Local cQuebra2 	 := ""
Local cQuery  	 := ""  
Local aTotOficio := {}
Local cOfico	 := ""
Local cContrato	 := ""
Local cVerOfi	 := ""
Local nI 		 := 0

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
//ณ mv_par27 - Analitico/Sintetico?                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู


//monta a query de select com os parametros 
cQuery := "SELECT DISTINCT JDV_OFICIO, JDU_CURSO, JAF_DESC, JDU_NUMRA, A2_NOME, JDT_CODCON, JDT_DTINIC, JDT_QTDCON, JDT_QTDUT, JDV_DEMIS, JA2_NOME, JDU_DRECEB, JDU_DENTR "
cQuery += "FROM " + RetSqlName("JDU") + " JDU INNER JOIN " + RetSqlName("JDV") + " JDV ON JDU_OFICIO = JDV_OFICIO "
cQuery += "INNER JOIN "+RetSqlName("JDT") + " JDT ON JDT_CODCON = JDV_CODCON "
cQuery += "INNER JOIN "+RetSqlName("SA2") + " SA2 ON A2_COD = JDT_FORNEC AND A2_LOJA = JDT_LOJA "
cQuery += "INNER JOIN "+RetSqlName("JA2") + " JA2 ON JDU_NUMRA = JA2_NUMRA "
cQuery += "INNER JOIN "+RetSqlName("JAH") + " JAH ON JDU_CURSO = JAH_CURSO AND JDU_VERSAO = JAH_VERSAO "
cQuery += "INNER JOIN "+RetSqlName("JAF") + " JAF ON JDU_CURSO = JAF_COD AND JDU_VERSAO = JAF_VERSAO "

cQuery += "WHERE JDU_FILIAL = '" + xFilial("JDU") + "' "
cQuery += "AND JDT_FILIAL = '" + xFilial("JDT") + "' " 
cQuery += "AND A2_FILIAL  = '" + xFilial("SA2") + "' " 
cQuery += "AND JA2_FILIAL = '" + xFilial("JA2") + "' " 
cQuery += "AND JAH_FILIAL = '" + xFilial("JAH") + "' " 
cQuery += "AND JAF_FILIAL = '" + xFilial("JAF") + "' " 

cQuery += "AND JDU.D_E_L_E_T_ = '' "
cQuery += "AND JDT.D_E_L_E_T_ = '' "
cQuery += "AND SA2.D_E_L_E_T_ = '' "
cQuery += "AND JA2.D_E_L_E_T_ = '' "
cQuery += "AND JAH.D_E_L_E_T_ = '' "
cQuery += "AND JAF.D_E_L_E_T_ = '' "

cQuery += "AND JDU_NUMRA  BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
cQuery += "AND JDU_CURSO  BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' "
cQuery += "AND JDU_PERLET BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' "
cQuery += "AND JDU_PERIOD BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' "
cQuery += "AND JDU_HABILI BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "' "
cQuery += "AND JDU_HABIL2 BETWEEN '" + MV_PAR11 + "' AND '" + MV_PAR12 + "' "
cQuery += "AND JDU_ANOLET BETWEEN '" + MV_PAR13 + "' AND '" + MV_PAR14 + "' "
cQuery += "AND JAH_UNIDAD BETWEEN '" + MV_PAR15 + "' AND '" + MV_PAR16 + "' "
cQuery += "AND JAH_TURNO  BETWEEN '" + MV_PAR17 + "' AND '" + MV_PAR18 + "' "
cQuery += "AND JDU_OFICIO BETWEEN '" + MV_PAR19 + "' AND '" + MV_PAR20 + "' "
cQuery += "AND JDU_LOTE   BETWEEN '" + MV_PAR21 + "' AND '" + MV_PAR22 + "' "
cQuery += "AND JDU_REGIST BETWEEN '" + MV_PAR23 + "' AND '" + MV_PAR24 + "' "
cQuery += "AND JDU_DDISP  BETWEEN '" + DTOS(MV_PAR25) + "' AND '" + DTOS(MV_PAR26) + "' " 
cQuery += "AND JDU_DRECEB <> '' AND JDU_DENTR <> '' "//Regra definida pela Flavia em 28/06/05 - Nใo consta no Projeto logico

If MV_PAR27 = 1//Analitico
	cQuery += "ORDER BY JDV_OFICIO, JDU_CURSO, JDU_NUMRA "
Else //Sintetico
	cQuery += "ORDER BY JDT_CODCON, JDV_OFICIO, JDU_CURSO "
Endif

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERY", .F., .T.)

//Conversao dos campos de String para Date
TcSetField("QUERY","JDU_DRECEB","D",8,0)
TcSetField("QUERY","JDU_DENTR","D",8,0)  
TcSetField("QUERY","JDT_DTINIC","D",8,0)  
TcSetField("QUERY","JDV_DEMIS","D",8,0)    

dbSelectArea("QUERY")

SetRegua(QUERY->(RecCount()))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//|posicoes nos arrays totalizadores           |
//| array[nI][1] = codigo do contrato          |
//| array[nI][2] = codigo do oficio            |
//| array[nI][3] = codigo do curso             |
//| array[nI][4] = quatidade                   |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If MV_PAR27 = 2 //Sintetico

	//Loop de Totalizador
	While !QUERY->(EOF())
		nPosOficio := aScan( aTotOficio,   { |x| x[1] == QUERY->JDT_CODCON .AND. x[2] == QUERY->JDV_OFICIO .AND. x[3] == QUERY->JDU_CURSO } )
					
		If nPosOficio == 0
			aadd( aTotOficio, { QUERY->JDT_CODCON, QUERY->JDV_OFICIO, QUERY->JDU_CURSO, 1} )
	    Else
			aTotOficio[nPosOficio][4] := aTotOficio[nPosOficio][4]+1
		EndIf
	
		QUERY->(dbSkip())
	EndDo
	QUERY->(dbGoTop())

EndIf

While !QUERY->(EOF())
	
   	//Verifica o cancelamento pelo usuario
   	If lAbortPrint
      QUERY->(dbCloseArea())	
      @nLin,00 PSAY STR0032 //"*** CANCELADO PELO OPERADOR ***"
      Exit
   	Endif
	
	//definicao de quebra
	If MV_PAR27 = 1//analitico
		cQuebra:=QUERY->JDV_OFICIO
	Else//sintetico
		cQuebra:=QUERY->JDT_CODCON
	EndIf             
	

	If cQuebra2 <> cQuebra

		//Imprime o total no final da pagina	
	    If cQuebra2 <> "" 
	    	@nLin,00 PSAY __PrtThinLine()
	    	nLin++
	    	@nLin,00 PSAY STR0033+IIF(MV_PAR27 = 1,STR0034,STR0035)+STR0036+IIF(MV_PAR27 = 1,cOfico,cContrato)+" -> "+alltrim(str(nI)) //"TOTAL DO "###"OFICIO"###"CONTRATO"###" NUMERO "
	    EndIf

		cQuebra2 := cQuebra
		cVerOfi := ""
		nLin := 80    
		nI:=0

	Else                 

	    //Verifica quebra de linha e quebra de aluno por pagina
	   	If nLin >= 53 //-2 pois tem a impressao do TOTAL
	      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	      nLin := 6		  
		  @nLin,00 PSAY STR0037+substr(QUERY->A2_NOME,1,40) //"NOME DA EMPRESA:  "
	      @nLin,60 PSAY STR0038+QUERY->JDT_CODCON //"N CONTRATO:  "
		  nLin += 2
		  @nLin,00 PSAY STR0039 //"DATA DO CONTRATO: "
		  @nLin,19 PSAY QUERY->JDT_DTINIC
	   	  @nLin,56 PSAY STR0040+Alltrim(str(QUERY->JDT_QTDCON)) //"QTD CONTRATADA:  "
		  nLin ++
	   	  @nLin,56 PSAY STR0041+Alltrim(str(QUERY->JDT_QTDUT)) //"   QTD ENVIADA:  "
		  nLin ++
	   	  @nLin,56 PSAY STR0042+Alltrim(str(QUERY->JDT_QTDCON-QUERY->JDT_QTDUT)) //"         SALDO:  "
		  If MV_PAR27 = 1//ANALITICO
			  nLin ++
		   	  @nLin,00 PSAY STR0043+QUERY->JDV_OFICIO //"N OFICIO: "
		   	  @nLin,35 PSAY STR0044 //"EMISSAO EM: "
		   	  @nLin,48 PSAY QUERY->JDV_DEMIS   
			  nLin += 3//    0    5    10     17      25        35         46  50            64  68     75       84         95      101   106    113   120                           
			  @nLin,00 PSAY STR0045 //"Nome do Curso                               | Matricula       | Nome                                   | DT.RECEB   | DT.ENTREGA "
		  Else
			  nLin += 3//    0    5    10     17      25        35         46  50            64  68     75       84         95      101   106    113   120                           
			  @nLin,00 PSAY STR0046		   //"N Oficio       | Emissao    | Curso                                                                    | Quantidade"
		  EndIf
		  nLin ++
		  @nLin,00 PSAY __PrtThinLine()
		  nLin ++
	   	Endif 
	   	
	   	//mantem historico para exibir o total depois do Skip
	   	cOfico:=QUERY->JDV_OFICIO
		cContrato:=QUERY->JDT_CODCON

	    If MV_PAR27 = 1 //analitico
			nI++ //incrementador do contador de numero de Oficios - Analitico
		    @nLin,000 PSAY substr(ALLTRIM(QUERY->JAF_DESC),1,40)
		    @nLin,046 PSAY QUERY->JDU_NUMRA
		    @nLin,064 PSAY substr(ALLTRIM(QUERY->JA2_NOME),1,35)
			@nLin,105 PSAY QUERY->JDU_DRECEB
			@nLin,118 PSAY QUERY->JDU_DENTR
		    QUERY->(dbSkip()) // Avanca o ponteiro do registro no arquivo	
		Else //sintetico	
			nPosOficio := aScan( aTotOficio,   { |x| x[1] == QUERY->JDT_CODCON .AND. x[2] == QUERY->JDV_OFICIO .AND. x[3] == QUERY->JDU_CURSO } )
			If QUERY->JDV_OFICIO <> cVerOfi
			    @nLin,000 PSAY QUERY->JDV_OFICIO
			    cVerOfi := QUERY->JDV_OFICIO
			EndiF
		    @nLin,017 PSAY QUERY->JDV_DEMIS
		    @nLin,029 PSAY substr(ALLTRIM(QUERY->JAF_DESC),1,60)
			@nLin,105 PSAY aTotOficio[nPosOficio][4]
			nI:=nI+aTotOficio[nPosOficio][4] //incrementador do contador de numero de Contratos - Sintetico
		    QUERY->(dbSkip(aTotOficio[nPosOficio][4])) // Avanca o ponteiro onde o Cod do Contrato, Oficio e Curso sao iguais
		EndIf
		nLin ++      
	Endif
EndDo 

//Impressao do totalizador na ultima pagina
If nI > 0
   	@nLin,00 PSAY __PrtThinLine()
   	nLin++	
	@nLin,00 PSAY STR0033+IIF(MV_PAR27 = 1,STR0034,STR0035)+STR0036+IIF(MV_PAR27 = 1,cOfico,cContrato)+" -> "+alltrim(str(nI)) //"TOTAL DO "###"OFICIO"###"CONTRATO"###" NUMERO "
EndIf	

QUERY->(dbCloseArea())

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SET DEVICE TO SCREEN

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return Nil