#INCLUDE "Acar390.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "MSOLE.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR390	³ Autor ³  Regiane R. Barreira  ³ Data ³ 06/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a circular 										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Priscila P.   ³12/08/02³------³ Alteracao dos Parametros  			  ³±±
±±³Marcelo Piment³30/09/02³------³ Revisao 								  ³±±
±±³Marco Aurelio ³05/12/02³------³ Inclusao de parametro para saida em    ³±±
±±³              ³        ³      ³ Video ou Impressora.                   ³±±
±±³Priscila P.   ³16/01/03³------³ Contemplar rematricula.                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR390()
Local cPerg			:= "ACR390"
Local cDir          := ""

Local cType			:= ""
Local cArqTxt	    := ""
Local cArqDot	    := ""
Local nDir 			:= ""
Private nLastKey	:= 0
Private _cArqTmp	:= ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas  ³
//³ mv_par01	// Tipo de Saida	    ³
//³ mv_par02	// Para o ano		    ³
//³ mv_par03	// Para o período	    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF Pergunte(cPerg)
	If nLastKey == 27
		Set Filter To
		Return
	EndIf
	
	cType := "Modelos Word (*.DOT) |*.dot|"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Comando para selecionar um arquivo.                          ³
	//³ Parametro: GETF_LOCALFLOPPY - Inclui o floppy drive local.   ³
	//³            GETF_LOCALHARD - Inclui o Harddisk local.         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArqTxt := cGetFile(cType,STR0025 , 0,cDir, .F.,GETF_LOCALHARD) //"Selecione arquivo "
	cDir    := { { cArqTxt } }
	
	For nDir := 1 To Len(cDir)
		cArqTxt := cDir[nDir][1]
		
		If !Empty(cArqTxt)
			If File(cArqTxt)
				cArqDot := cArqTxt
			Else
				MsgAlert(STR0026 + cArqTxt) //"Arquivo nao encontrado "
				Return .F.
			EndIf
		Else
			MsgAlert(STR0027 + cArqTxt) //"Arquivo nao informado "
			Return .F.
		EndIf
		
	Next nDir
	// Chamada da rotina de armazenamento de dados...
	Processa({||ACATRB390() })
	
	// Chamada da rotina de impressao do relat¢rio...
	Processa({||PREL390(mv_par01 == 2,cArqDot) })
	
ENDIF

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB390³ Autor ³  Regiane R. Barreira  ³ Data ³ 24/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ Especifico Academico              				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³						                    ³ Data ³  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB390()

Local cQuery     := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
Endif

cQuery := "SELECT DISTINCT JAH.JAH_GRUPO  CODGRUPO , JAH.JAH_DESC   CURSO  , "
cQuery += " (SELECT SUM(JB5_VALOR)PARCELA_1 FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='01') PARCELA_1, "
cQuery += " (SELECT SUM(JB5_PERC1)PERC1     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='01') PERC11, "
cQuery += " (SELECT SUM(JB5_PERC2)PERC2     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='01') PERC12, "
cQuery += " (SELECT SUM(JB5_PERC3)PERC3     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='01') PERC13,"
cQuery += " (SELECT SUM(JB5_DESC1)DESC1     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='01') DESC11, "
cQuery += " (SELECT SUM(JB5_DESC2)DESC2     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='01') DESC12, "
cQuery += " (SELECT SUM(JB5_DESC3)DESC3     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='01') DESC13,"
cQuery += " (SELECT SUM(JB5_VALOR)PARCELA_2 FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='02') PARCELA_2,"
cQuery += " (SELECT SUM(JB5_PERC1)PERC1     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='02') PERC21, "
cQuery += " (SELECT SUM(JB5_PERC2)PERC2     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='02') PERC22, "
cQuery += " (SELECT SUM(JB5_PERC3)PERC3     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='02') PERC23, "
cQuery += " (SELECT SUM(JB5_DESC1)DESC1     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='02') DESC21, "
cQuery += " (SELECT SUM(JB5_DESC2)DESC2     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='02') DESC22, "
cQuery += " (SELECT SUM(JB5_DESC3)DESC3     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='02') DESC23, "
cQuery += " (SELECT SUM(JB5_VALOR)PARCELA_3 FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='03') PARCELA_3,"
cQuery += " (SELECT SUM(JB5_PERC1)PERC1     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='03') PERC31,"
cQuery += " (SELECT SUM(JB5_PERC2)PERC2     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='03') PERC32, "
cQuery += " (SELECT SUM(JB5_PERC3)PERC3     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='03') PERC33,"
cQuery += " (SELECT SUM(JB5_DESC1)DESC1     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='03') DESC31, "
cQuery += " (SELECT SUM(JB5_DESC2)DESC2     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='03') DESC32, "
cQuery += " (SELECT SUM(JB5_DESC3)DESC3     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='03') DESC33, "
cQuery += " (SELECT SUM(JB5_VALOR)PARCELA_4 FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='04') PARCELA_4,"
cQuery += " (SELECT SUM(JB5_PERC1)PERC1     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='04') PERC41, "
cQuery += " (SELECT SUM(JB5_PERC2)PERC2     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='04') PERC42, "
cQuery += " (SELECT SUM(JB5_PERC3)PERC3     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='04') PERC43,"
cQuery += " (SELECT SUM(JB5_DESC1)DESC1     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='04') DESC41, "
cQuery += " (SELECT SUM(JB5_DESC2)DESC2     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='04') DESC42,"
cQuery += " (SELECT SUM(JB5_DESC3)DESC3     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='04') DESC43, "
cQuery += " (SELECT SUM(JB5_VALOR)PARCELA_5 FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='05') PARCELA_5,"
cQuery += " (SELECT SUM(JB5_PERC1)PERC1     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='05') PERC51, "
cQuery += " (SELECT SUM(JB5_PERC2)PERC2     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='05') PERC52, "
cQuery += " (SELECT SUM(JB5_PERC3)PERC3     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='05') PERC53,"
cQuery += " (SELECT SUM(JB5_DESC1)DESC1     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='05') DESC51, "
cQuery += " (SELECT SUM(JB5_DESC2)DESC2     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='05') DESC52, "
cQuery += " (SELECT SUM(JB5_DESC3)DESC3     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='05') DESC53, "
cQuery += " (SELECT SUM(JB5_VALOR)PARCELA_6 FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='06') PARCELA_6,"
cQuery += " (SELECT SUM(JB5_PERC1)PERC1     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='06') PERC61,"
cQuery += " (SELECT SUM(JB5_PERC2)PERC2     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='06') PERC62,"
cQuery += " (SELECT SUM(JB5_PERC3)PERC3     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='06') PERC63,"
cQuery += " (SELECT SUM(JB5_DESC1)DESC1     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='06') DESC61,"
cQuery += " (SELECT SUM(JB5_DESC2)DESC2     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='06') DESC62, "
cQuery += " (SELECT SUM(JB5_DESC3)DESC3     FROM " + RetSqlName("JB5") + " JB5 WHERE JB5.JB5_FILIAL= '" + xFilial("JB5") +"' AND JB5.JB5_CODCUR = JAH.JAH_CODIGO AND JB5.JB5_CODCUR = JBE.JBE_CODCUR AND JB5.JB5_CODCUR = JAR.JAR_CODCUR AND JB5.JB5_PERLET = JAR.JAR_PERLET AND  JB5.JB5_HABILI = JAR.JAR_HABILI  AND JB5.D_E_L_E_T_ =' ' AND JB5.JB5_PARCEL ='06') DESC63 "
cQuery += "FROM  "
cQuery += RetSQLName("JAH")+ " JAH, "
cQuery += RetSQLName("JBE")+ " JBE, "
cquery += RetSQLName("JAR")+ " JAR "
cQuery += " WHERE   JAH.JAH_FILIAL = '" + xFilial("JAH") +"' "
cQuery += " AND   JBE.JBE_FILIAL = '" + xFilial("JBE") +"' "
cQuery += " AND   JAR.JAR_FILIAL = '" + xFilial("JAR") +"' "
cQuery += " AND JAR.JAR_ANOLET = '" + mv_par02 + "' "
cQuery += " AND JAR.JAR_PERIOD = '" + mv_par03 + "' "
cQuery += " AND JBE.JBE_ATIVO IN ('1','2') "
cQuery += " AND JBE.JBE_CODCUR = JAR.JAR_CODCUR "
cQuery += " and JAH.JAH_CODIGO = JBE.JBE_CODCUR "
cQuery += " and JAH.JAH_CODIGO = JAR.JAR_CODCUR "    
cQuery += " and JAH.D_E_L_E_T_ <> '*'"
cQuery += " and JBE.D_E_L_E_T_ <> '*'"
cQuery += " and JAR.D_E_L_E_T_ <> '*'"

cQuery += "	Order by JAH_DESC"
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .F.)

TcSetField("TRB","PARCELA_1","N",12,2)
TcSetField("TRB","PERC11","N",12,2)
TcSetField("TRB","PERC12","N",12,2)
TcSetField("TRB","PERC13","N",12,2)
TcSetField("TRB","DESC11","N",12,2)
TcSetField("TRB","DESC12","N",12,2)
TcSetField("TRB","DESC13","N",12,2)
TcSetField("TRB","PARCELA_2","N",12,2)
TcSetField("TRB","PERC21","N",12,2)
TcSetField("TRB","PERC22","N",12,2)
TcSetField("TRB","PERC23","N",12,2)
TcSetField("TRB","DESC21","N",12,2)
TcSetField("TRB","DESC22","N",12,2)
TcSetField("TRB","DESC23","N",12,2)
TcSetField("TRB","PARCELA_3","N",12,2)
TcSetField("TRB","PERC31","N",12,2)
TcSetField("TRB","PERC32","N",12,2)
TcSetField("TRB","PERC33","N",12,2)
TcSetField("TRB","DESC31","N",12,2)
TcSetField("TRB","DESC32","N",12,2)
TcSetField("TRB","DESC33","N",12,2)
TcSetField("TRB","PARCELA_4","N",12,2)
TcSetField("TRB","PERC41","N",12,2)
TcSetField("TRB","PERC42","N",12,2)
TcSetField("TRB","PERC43","N",12,2)
TcSetField("TRB","DESC41","N",12,2)
TcSetField("TRB","DESC42","N",12,2)
TcSetField("TRB","DESC43","N",12,2)
TcSetField("TRB","PARCELA_5","N",12,2)
TcSetField("TRB","PERC51","N",12,2)
TcSetField("TRB","PERC52","N",12,2)
TcSetField("TRB","PERC53","N",12,2)
TcSetField("TRB","DESC51","N",12,2)
TcSetField("TRB","DESC52","N",12,2)
TcSetField("TRB","DESC53","N",12,2)
TcSetField("TRB","PARCELA_6","N",12,2)
TcSetField("TRB","PERC61","N",12,2)
TcSetField("TRB","PERC62","N",12,2)
TcSetField("TRB","PERC63","N",12,2)
TcSetField("TRB","DESC61","N",12,2)
TcSetField("TRB","DESC62","N",12,2)
TcSetField("TRB","DESC63","N",12,2)

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³  PREL390 ³ Autor ³  Regiane R. Barreira  ³ Data ³ 06/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do WORD                       					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR090()                     				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³						                    ³ Data ³  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PREL390(lImprime,cArqDot)
Local cFirstGrupo	:= ''
Local cCodGrupo	:= ''
Local nVALPAGTO1	:= 0
Local nVALPAGTO2	:= 0
Local nVALPAGTO3	:= 0
Local cGRUPO		:= ''
Local nCntFor		:= 0
Local nCntFo1		:= 0
Local cArq          := ""
Local nPos          := 0
Local cPathDot      := ""

nPos := RAT("\",cArqDot)

If nPos > 0
	cArq:= Substr(cArqDot,nPos+1)
Else
	cArq:= ""
Endif

cPathDot := Alltrim(GetMv("MV_DIRACA")) + cArq 	// PATH DO ARQUIVO MODELO WORD

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seu Documento Criado no Word A extensao do documento tem que ser .DOT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cPathDot := Alltrim(GetMv("MV_DIRACA")) + cArq // PATH DO ARQUIVO MODELO WORD

Private cPathEst:= Alltrim(GetMv("MV_DIREST")) // PATH DO ARQUIVO A SER ARMAZENADO NA ESTACAO DE TRABALHO
MontaDir(cPathEst)

// Caso encontre arquivo ja gerado na estacao
//com o mesmo nome apaga primeiramente antes de gerar a nova impressao
If File( cPathEst + cArq )
	Ferase( cPathEst + cArq )
EndIf

CpyS2T(cPathDot,cPathEst,.T.) // Copia do Server para o Remote, eh necessario
//para que o wordview e o proprio word possam preparar o arquivo para impressao e
// ou visualizacao .... copia o DOT que esta no ROOTPATH Protheus para o PATH da
// estacao , por exemplo C:\WORDTMP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criando link de comunicacao com o word                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
hWord := OLE_CreateLink()
OLE_SetProperty ( hWord, oleWdVisible, .F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gerando novo documento do Word na estacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
OLE_NewFile( hWord, cPathEst + cArq)

DbSelectArea("TRB")
DbGoTop()

nCntFor     := 0
cFirstGrupo := TRB->CodGrupo
cCodGrupo   := TRB->CodGrupo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gerando variaveis do documento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par03 == "01"
	OLE_SetDocumentVar(hWord, "cSemestre" , STR0005)
	OLE_SetDocumentVar(hWord, "cMesIni"   , STR0006)
	OLE_SetDocumentVar(hWord, "cMes2"     , STR0007)
	OLE_SetDocumentVar(hWord, "cMes3"     , STR0008)
	OLE_SetDocumentVar(hWord, "cMes4"     , STR0009)
	OLE_SetDocumentVar(hWord, "cMes5"     , STR0010)
	OLE_SetDocumentVar(hWord, "cMes6"     , STR0011)
Else
	OLE_SetDocumentVar(hWord, "cSemestre" , STR0012)
	OLE_SetDocumentVar(hWord, "cMesIni"   , STR0013)
	OLE_SetDocumentVar(hWord, "cMes2"     , STR0014)
	OLE_SetDocumentVar(hWord, "cMes3"     , STR0015)
	OLE_SetDocumentVar(hWord, "cMes4"     , STR0016)
	OLE_SetDocumentVar(hWord, "cMes5"     , STR0017)
	OLE_SetDocumentVar(hWord, "cMes6"     , STR0018)
Endif

OLE_SetDocumentVar(hWord, "cPagto1"  , "")
OLE_SetDocumentVar(hWord, "cPagto2"  , "")//TRB->PAGTO2
OLE_SetDocumentVar(hWord, "cPagto3"  , "")//TRB->PAGTO3

OLE_SetDocumentVar(hWord, "nDia"     , Day(dDataBase))
OLE_SetDocumentVar(hWord, "cMes"     , AllTrim(MesExtenso(Month(dDataBase))))
OLE_SetDocumentVar(hWord, "nAno"     , Year(dDataBase))

While !Eof() .AND. TRB->CodGrupo == cCodGrupo
	
	nVALPAGTO1 := TRB->PARCELA_1 - ((TRB->PARCELA_1 * TRB->PERC11) / 100) - TRB->DESC11
	nVALPAGTO2 := TRB->PARCELA_1 - ((TRB->PARCELA_1 * TRB->PERC12) / 100) - TRB->DESC12
	nVALPAGTO3 := TRB->PARCELA_1 - ((TRB->PARCELA_1 * TRB->PERC13) / 100) - TRB->DESC13
	
	nCntFor	+= 1
	nCntFo1	:= 1
	cGrupo 	:= Tabela("FC",TRB->CODGRUPO,.F.)
	
	OLE_SetDocumentVar(hWord, "cGrupo"   , cGRUPO)
	OLE_SetDocumentVar(hWord, "cCurso"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->CURSO)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValor"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_1)
	nCntFo1 += 1
	

	OLE_SetDocumentVar(hWord, "nValPagto1"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), nVALPAGTO1)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto2"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), nVALPAGTO2)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto3"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), nVALPAGTO3)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto1"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_2 - ((TRB->PARCELA_2 * TRB->PERC21) / 100) - TRB->DESC21)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto2"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)),TRB->PARCELA_2 - ((TRB->PARCELA_2 * TRB->PERC22) / 100) - TRB->DESC22)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto3"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_2 - ((TRB->PARCELA_2 * TRB->PERC23) / 100) - TRB->DESC23)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto1"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_3 - ((TRB->PARCELA_3 * TRB->PERC31) / 100) - TRB->DESC31)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto2"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_3 - ((TRB->PARCELA_3 * TRB->PERC32) / 100) - TRB->DESC32)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto3"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_3 - ((TRB->PARCELA_3 * TRB->PERC33) / 100) - TRB->DESC33)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto1"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_4 - ((TRB->PARCELA_4 * TRB->PERC41) / 100) - TRB->DESC41)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto2"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_4 - ((TRB->PARCELA_4 * TRB->PERC42) / 100) - TRB->DESC42)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto3"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_4 - ((TRB->PARCELA_4 * TRB->PERC43) / 100) - TRB->DESC43)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto1"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_5 - ((TRB->PARCELA_5 * TRB->PERC51) / 100) - TRB->DESC51)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto2"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_5 - ((TRB->PARCELA_5 * TRB->PERC52) / 100) - TRB->DESC52)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto3"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_5 - ((TRB->PARCELA_5 * TRB->PERC53) / 100) - TRB->DESC53)

	DbSkip()
Enddo

If nCntFor > 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nr. de linhas da Tabela a ser utilizada na matriz do Word ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_SetDocumentVar(hWord,'Adv_Grad',Str(nCntFor))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa macro do Word ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_ExecuteMacro(hWord,"GRAD")
	
EndIf

cCodGrupo	:= TRB->CodGrupo
nCntFor		:= 0
cGrupo		:= Iif(!Empty(cCodGrupo),Tabela("FC",TRB->CODGRUPO,.F.)," ")

OLE_SetDocumentVar(hWord, "cGrupoE"   , cGRUPO)

While !Eof() .AND. cCodGrupo == TRB->CodGrupo .And. cGrupo <> " "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gerando variaveis do documento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(TRB->CODGRUPO)

		nVALPAGTO1 := TRB->PARCELA_1 - ((TRB->PARCELA_1 * TRB->PERC11) / 100) - TRB->DESC11
		nVALPAGTO2 := TRB->PARCELA_1 - ((TRB->PARCELA_1 * TRB->PERC12) / 100) - TRB->DESC12
		nVALPAGTO3 := TRB->PARCELA_1 - ((TRB->PARCELA_1 * TRB->PERC13) / 100) - TRB->DESC13

	
		nCntFor	+= 1
		nCntFo1	:= 1
		cGrupo	:= Tabela("FC",TRB->CODGRUPO,.F.)
		
		OLE_SetDocumentVar(hWord, "cGrupoE"   , cGRUPO)
		OLE_SetDocumentVar(hWord, "cCursoE"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->CURSO)
		nCntFo1 += 1
		OLE_SetDocumentVar(hWord, "nValorE"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->VALOR)
		nCntFo1 += 1
		
	OLE_SetDocumentVar(hWord, "nValPagto1"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), nVALPAGTO1)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto2"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), nVALPAGTO2)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto3"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), nVALPAGTO3)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto1"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_2 - ((TRB->PARCELA_2 * TRB->PERC21) / 100) - TRB->DESC21)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto2"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)),TRB->PARCELA_2 - ((TRB->PARCELA_2 * TRB->PERC22) / 100) - TRB->DESC22)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto3"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_2 - ((TRB->PARCELA_2 * TRB->PERC23) / 100) - TRB->DESC23)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto1"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_3 - ((TRB->PARCELA_3 * TRB->PERC31) / 100) - TRB->DESC31)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto2"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_3 - ((TRB->PARCELA_3 * TRB->PERC32) / 100) - TRB->DESC32)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto3"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_3 - ((TRB->PARCELA_3 * TRB->PERC33) / 100) - TRB->DESC33)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto1"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_4 - ((TRB->PARCELA_4 * TRB->PERC41) / 100) - TRB->DESC41)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto2"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_4 - ((TRB->PARCELA_4 * TRB->PERC42) / 100) - TRB->DESC42)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto3"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_4 - ((TRB->PARCELA_4 * TRB->PERC43) / 100) - TRB->DESC43)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto1"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_5 - ((TRB->PARCELA_5 * TRB->PERC51) / 100) - TRB->DESC51)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto2"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_5 - ((TRB->PARCELA_5 * TRB->PERC52) / 100) - TRB->DESC52)
	nCntFo1 += 1
	OLE_SetDocumentVar(hWord, "nValPagto3"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_5 - ((TRB->PARCELA_5 * TRB->PERC53) / 100) - TRB->DESC53)
		
	Endif
	DbSkip()
ENDDO

If nCntFor > 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nr. de linhas da Tabela a ser utilizada na matriz do Word ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_SetDocumentVar(hWord,'Adv_Espe',Str(nCntFor))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa macro do Word ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_ExecuteMacro(hWord,"ESPE")
	
EndIf

cCodGrupo	:= TRB->CodGrupo
nCntFor		:= 0
cGrupo		:= Iif(!Empty(cCodGrupo),Tabela("FC",TRB->CODGRUPO,.F.)," ")

OLE_SetDocumentVar(hWord, "cGrupoT"   , cGRUPO)

While !Eof() .AND. cCodGrupo == TRB->CodGrupo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gerando variaveis do documento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(TRB->CODGRUPO)

		nVALPAGTO1 := TRB->PARCELA_1 - ((TRB->PARCELA_1 * TRB->PERC11) / 100) - TRB->DESC11
		nVALPAGTO2 := TRB->PARCELA_1 - ((TRB->PARCELA_1 * TRB->PERC12) / 100) - TRB->DESC12
		nVALPAGTO3 := TRB->PARCELA_1 - ((TRB->PARCELA_1 * TRB->PERC13) / 100) - TRB->DESC13
		
		nCntFor	+= 1
		nCntFo1	:= 1
		cGrupo	:= Tabela("FC",TRB->CODGRUPO,.F.)
		
		OLE_SetDocumentVar(hWord, "cGrupoT"   , cGRUPO)
		OLE_SetDocumentVar(hWord, "cCursoT"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->CURSO)
		nCntFo1 += 1
		OLE_SetDocumentVar(hWord, "nValorT"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->VALOR)
		nCntFo1 += 1
		
		OLE_SetDocumentVar(hWord, "nValPagto1"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), nVALPAGTO1)
		nCntFo1 += 1
		OLE_SetDocumentVar(hWord, "nValPagto2"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), nVALPAGTO2)
		nCntFo1 += 1
		OLE_SetDocumentVar(hWord, "nValPagto3"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), nVALPAGTO3)
		nCntFo1 += 1
		OLE_SetDocumentVar(hWord, "nValPagto1"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_2 - ((TRB->PARCELA_2 * TRB->PERC21) / 100) - TRB->DESC21)
		nCntFo1 += 1
		OLE_SetDocumentVar(hWord, "nValPagto2"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)),TRB->PARCELA_2 - ((TRB->PARCELA_2 * TRB->PERC22) / 100) - TRB->DESC22)
		nCntFo1 += 1
		OLE_SetDocumentVar(hWord, "nValPagto3"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_2 - ((TRB->PARCELA_2 * TRB->PERC23) / 100) - TRB->DESC23)
		nCntFo1 += 1
		OLE_SetDocumentVar(hWord, "nValPagto1"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_3 - ((TRB->PARCELA_3 * TRB->PERC31) / 100) - TRB->DESC31)
		nCntFo1 += 1
		OLE_SetDocumentVar(hWord, "nValPagto2"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_3 - ((TRB->PARCELA_3 * TRB->PERC32) / 100) - TRB->DESC32)
		nCntFo1 += 1
		OLE_SetDocumentVar(hWord, "nValPagto3"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_3 - ((TRB->PARCELA_3 * TRB->PERC33) / 100) - TRB->DESC33)
		nCntFo1 += 1
		OLE_SetDocumentVar(hWord, "nValPagto1"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_4 - ((TRB->PARCELA_4 * TRB->PERC41) / 100) - TRB->DESC41)
		nCntFo1 += 1
		OLE_SetDocumentVar(hWord, "nValPagto2"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_4 - ((TRB->PARCELA_4 * TRB->PERC42) / 100) - TRB->DESC42)
		nCntFo1 += 1
		OLE_SetDocumentVar(hWord, "nValPagto3"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_4 - ((TRB->PARCELA_4 * TRB->PERC43) / 100) - TRB->DESC43)
		nCntFo1 += 1
		OLE_SetDocumentVar(hWord, "nValPagto1"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_5 - ((TRB->PARCELA_5 * TRB->PERC51) / 100) - TRB->DESC51)
		nCntFo1 += 1
		OLE_SetDocumentVar(hWord, "nValPagto2"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_5 - ((TRB->PARCELA_5 * TRB->PERC52) / 100) - TRB->DESC52)
		nCntFo1 += 1
		OLE_SetDocumentVar(hWord, "nValPagto3"+AllTrim(Str(nCntFor))+AllTrim(Str(nCntFo1)), TRB->PARCELA_5 - ((TRB->PARCELA_5 * TRB->PERC53) / 100) - TRB->DESC53)
		
	Endif
	DbSkip()
ENDDO

If nCntFor > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nr. de linhas da Tabela a ser utilizada na matriz do Word ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_SetDocumentVar(hWord,'Adv_Tecn',Str(nCntFor))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa macro do Word ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_ExecuteMacro(hWord,"TECN")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizando variaveis do documento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
OLE_UpdateFields(hWord)

if lImprime
	
	OLE_PRINTFILE(hWord)
	Sleep(5000)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha Documento Criado no Word ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_CLOSEFILE(hWord)
	
Else
	OLE_SetProperty( hWord, oleWdVisible, .T. )
	OLE_SetProperty( hWord, oleWdWindowState, "MAX" )
EndIf

If lImprime
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Encerra link de comunicacao com o word ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_CLOSELINK(hWord)
	
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
Endif

Return