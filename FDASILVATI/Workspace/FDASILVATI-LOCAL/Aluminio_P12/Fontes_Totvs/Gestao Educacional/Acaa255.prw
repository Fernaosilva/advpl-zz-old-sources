#INCLUDE "ACAA255.ch"
#Include "Protheus.ch"
#INCLUDE "AP5MAIL.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA255    ³ Autor ³ Fabiana Leal         ³ Data ³ 22/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite enviar E-mail para notificar os alunos             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAA255()

Private cPerg  := "ACA255"
Private cCadastro
Private aCamposTit := {} 
Private cArqTemp

Private cTitulo := SPACE(50)
Private cDescMsg := SPACE(10)

Private lEnv := .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ mv_par01 - Ra De                                            ³
	//³ mv_par02 - Ra Até                                           ³
	//³ mv_par03 - Curso Padrão De                                  ³
	//³ mv_par04 - Curso Padrão Até                                 ³
	//³ mv_par05 - Período Letivo De                                ³
	//³ mv_par06 - Periodo Letivo Até                               ³
	//³ mv_par07 - Período De                                       ³
	//³ mv_par08 - Periodo Até                                      ³
	//³ mv_par09 - Habilitação De                                   ³
	//³ mv_par10 - Habilitação Até                                  ³
	//³ mv_par11 - Habilitação 2 De                                 ³
	//³ mv_par12 - Habilitação 2 Até                                ³
	//³ mv_par13 - Ano De                                           ³
	//³ mv_par14 - Ano Até                                          ³
	//³ mv_par15 - Unidade De                                       ³
	//³ mv_par16 - Unidade Até                                      ³
	//³ mv_par17 - Turno De                                         ³
	//³ mv_par18 - Turno Até                                        ³
	//³ mv_par19 - Oficio De                                        ³
	//³ mv_par20 - Oficio Ate                                       ³
	//³ mv_par21 - Lote De                                          ³
	//³ mv_par22 - Lote Ate                                         ³
	//³ mv_par23 - Registro De                                      ³
	//³ mv_par24 - Registro Ate                                     ³
	//³ mv_par25 - Dt. Disponível De                                ³
	//³ mv_par26 - Dt. Disponivel Ate                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	AjustaSx1(cPerg)
	
	If !Pergunte(cPerg, .T.)
		Return NIL
	EndIf
		
	cQuery := " SELECT JDU.JDU_ITEM, JDU.JDU_NUMRA, JDU.JDU_CURSO, JA2.JA2_EMAIL, JA2.JA2_NOME "
	cQuery += "	FROM " + RetSqlName("JDU") + " JDU "
	cQuery += "	    INNER JOIN " + RetSqlName("JA2") + " JA2 "	
	cQuery += "	        ON JA2.JA2_NUMRA = JDU.JDU_NUMRA "	
	cQuery += "	    INNER JOIN " + RetSqlName("JAH") + " JAH "
	cQuery += "	        ON JAH.JAH_CURSO = JDU.JDU_CURSO AND JAH.JAH_VERSAO = JDU.JDU_VERSAO "
	cQuery += "	    INNER JOIN " + RetSqlName("JA3") + " JA3 "
	cQuery += "	        ON JA3.JA3_CODLOC = JAH.JAH_UNIDAD "
	cQuery += "	    INNER JOIN " + RetSqlName("SX5") + " X5 "
	cQuery += "	        ON X5.X5_CHAVE = JAH_TURNO AND X5.X5_TABELA = 'F5' "	
	cQuery += "	    INNER JOIN " + RetSqlName("JBE") + " JBE "
	cQuery += "	        ON JBE.JBE_NUMRA = JDU.JDU_NUMRA AND JBE.JBE_CODCUR = JAH.JAH_CODIGO AND JBE.JBE_PERLET = JDU.JDU_PERLET "	
	cQuery += "	    LEFT OUTER JOIN " + RetSqlName("JDK") + " JDK "
	cQuery += "	        ON JDK.JDK_CODIGO = JDU.JDU_HABILI "
	cQuery += "	WHERE "
	cQuery += "	    JDU.JDU_NUMRA BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
	cQuery += "	    AND JDU.JDU_CURSO BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "
	cQuery += "	    AND JDU.JDU_PERLET BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
	cQuery += "	    AND JDU.JDU_PERIOD BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' "
	cQuery += "	    AND JDU.JDU_HABILI BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' "
	cQuery += "	    AND JDU.JDU_HABIL2 BETWEEN '" + mv_par11 + "' AND '" + mv_par12 + "' "
	cQuery += "	    AND JDU.JDU_ANOLET BETWEEN '" + mv_par13 + "' AND '" + mv_par14 + "' "
	cQuery += "	    AND JA3.JA3_CODLOC BETWEEN '" + mv_par15 + "' AND '" + mv_par16 + "'     "
	cQuery += "	    AND X5.X5_CHAVE BETWEEN '" + mv_par17 + "' AND '" + mv_par18 + "' " 	
	cQuery += "	    AND JDU.JDU_OFICIO BETWEEN '" + mv_par19 + "' AND '" + mv_par20 + "' " 	
	cQuery += "	    AND JDU.JDU_LOTE BETWEEN '" + mv_par21 + "' AND '" + mv_par22 + "' " 	
	cQuery += "	    AND JDU.JDU_REGIST BETWEEN '" + mv_par23 + "' AND '" + mv_par24 + "' " 	
	cQuery += "	    AND JDU.JDU_DDISP >= " + ValToSql(mv_par25) + " " 
	cQuery += "	    AND JDU.JDU_DDISP <= " +  ValToSql(mv_par26) + " "
	cQuery += "	    AND JDU.JDU_DDISP <> '' "
	cQuery += "	    AND JBE.JBE_ATIVO = '5' "
	cQuery += "		AND JA2.JA2_EMAIL <> '' "
	cQuery += "   	AND JDU.JDU_FILIAL = '" + xFilial("JDU") + "' "
	cQuery += "   	AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
	cQuery += "   	AND JA3.JA3_FILIAL = '" + xFilial("JA3") + "' "
	cQuery += "   	AND X5.X5_FILIAL = '"   + xFilial("X5")  + "' "   
	cQuery += "   	AND JBE.JBE_FILIAL = '" + xFilial("JBE")  + "' "
	cQuery += "	    AND JDU.D_E_L_E_T_ = ' ' AND JAH.D_E_L_E_T_ = ' ' AND JA3.D_E_L_E_T_ = ' ' AND X5.D_E_L_E_T_ = ' ' AND JBE.D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY JDU.JDU_ITEM, JDU.JDU_NUMRA, JDU.JDU_CURSO "

	cQuery := ChangeQuery(cQuery)	
    
	cArqTemp  := CriaTrab(NIL,.F.)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TMP", .F., .T.)

	DbSelectArea("TMP")
	
	If TMP->(Eof())
		MsgAlert(STR0001) //"Para os parâmetros informados, nenhum e-mail será enviado."
		lEnv := .F.
	Endif	

If lEnv	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada - Permite informar Titulo e Descricao da Mensagem ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("AC255PE")
		ExecBlock( "AC255PE", .F., .F.)	
		If lEnv
			DbSelectArea("TMP")
			DbGoTop()
		
			CONNECT SMTP SERVER GetMV( "MV_RELSERV" ) ACCOUNT GetMV( "MV_RELACNT" ) PASSWORD GetMV( "MV_RELPSW"  ) RESULT lConnOk
		
			If lConnOk
				MailAuth( GetMV( "MV_RELACNT" ), GetMV( "MV_RELPSW"  ) ) //realiza a autenticacao no servidor de e-mail.
				
				While !TMP->(Eof())
				SEND MAIL FROM GetMV( "MV_RELACNT" ) TO AllTrim(TMP->JA2_EMAIL) SUBJECT cTitulo BODY cDescMsg RESULT lSendOk
					
					If !lSendOk
						//Trata Erro no envio do email   
						GET MAIL ERROR cError
						AcaLog( "LogMail_ACAA255.txt", TMP->JA2_EMAIL + "->" + cError)
					else
						//Altera data de envio de email conforme dataBase			
						dbSelectArea("JDU")	
						dbSetOrder(1)  //JDU_FILIAL+JDU_ITEM+JDU_CURSO+JDU_NUMRA
						JDU->(DbGoTop())
						If Dbseek(xFilial("JDU")+TMP->JDU_ITEM+TMP->JDU_CURSO+TMP->JDU_NUMRA) //JDU_FILIAL+JDU_ITEM+JDU_CURSO+JDU_NUMRA
							RecLock("JDU", .F.)
								JDU->JDU_DTMAIL := dDataBase
							msUnlock()
						EndIf
					EndIf
					TMP->(DbSkip())
				EndDo
			Else
				GET MAIL ERROR cError
				AcaLog( "LogMail_ACAA255.txt", 'SMTP CONNECT ERROR : '+cError+' Function ACAA255()')
			Endif     
			
			DISCONNECT SMTP SERVER 
		Else
			MsgAlert(STR0002) //"Operação cancelada! Nenhum e-mail será enviado."
		EndIF
	Else
		MsgAlert(STR0003) //"Nenhum e-mail será enviado pois o Ponto de Entrada AC255PE não existe."
	EndIf
End If
		
	DbSelectArea("TMP")
    DbCloseArea()
    
    DbSelectArea("JDU")
    DbCloseArea()          

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1 ³ Autor ³Fabiana Leal           ³ Data ³22/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta perguntas no SX1.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx1(cPerg)

PutSx1(cPerg,"01",STR0007 	," "," ","mv_ch1" ,"C",15,0,0,"G","Vazio() .OR. ExistCpo('JA2')"         ,"JA2" ,,,"mv_par01")  //"Ra De"
PutSx1(cPerg,"02",STR0008 	," "," ","mv_ch2" ,"C",15,0,0,"G","'Z' $ MV_PAR02 .OR. ExistCpo('JA2')"  ,"JA2" ,,,"mv_par02")    //"Ra Até"
PutSx1(cPerg,"03",STR0009 	," "," ","mv_ch3" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"         ,"JAF" ,,,"mv_par03")  //"Curso Padrão De"
PutSx1(cPerg,"04",STR0010 	," "," ","mv_ch4" ,"C",06,0,0,"G","'Z' $ MV_PAR04 .OR. ExistCpo('JAF')"  ,"JAF" ,,,"mv_par04")    //"Curso Padrão Até"
PutSx1(cPerg,"05",STR0011 	," "," ","mv_ch5" ,"C",02,0,0,"G",""                                     ,""    ,,,"mv_par05")  //"Período Letivo De"
PutSx1(cPerg,"06",STR0012 	," "," ","mv_ch6" ,"C",02,0,0,"G","'Z' $ MV_PAR06 .OR. naovazio"         ,""    ,,,"mv_par06")  //"Periodo Letivo Até"
PutSx1(cPerg,"07",STR0013 	," "," ","mv_ch7" ,"C",02,0,0,"G",""                                     ,""    ,,,"mv_par07")  //"Período De"
PutSx1(cPerg,"08",STR0014 	," "," ","mv_ch8" ,"C",02,0,0,"G","'Z' $ MV_PAR08 .OR. naovazio"         ,""    ,,,"mv_par08")  //"Periodo Até"
PutSx1(cPerg,"09",STR0015 	," "," ","mv_ch9" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"         ,"J50" ,,,"mv_par09")  //"Habilitação De"
PutSx1(cPerg,"10",STR0016 	," "," ","mv_cha" ,"C",06,0,0,"G","'Z' $ MV_PAR10 .OR. ExistCpo('JDK')"  ,"J50" ,,,"mv_par10")  //"Habilitação Até"
PutSx1(cPerg,"11",STR0017 	," "," ","mv_chb" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"         ,"J50" ,,,"mv_par11")  //"Habilitação 2 De"
PutSx1(cPerg,"12",STR0018 	," "," ","mv_chc" ,"C",06,0,0,"G","'Z' $ MV_PAR12 .OR. ExistCpo('JDK')"  ,"J50" ,,,"mv_par12")  //"Habilitação 2 Até"
PutSx1(cPerg,"13",STR0005 	," "," ","mv_chd" ,"C",04,0,0,"G",""                                     ,""    ,,,"mv_par13")  //"Ano De"
PutSx1(cPerg,"14",STR0006 	," "," ","mv_che" ,"C",04,0,0,"G","'Z' $ MV_PAR14 .OR. naovazio"         ,""    ,,,"mv_par14") //"Ano Até"
PutSx1(cPerg,"15",STR0019 	," "," ","mv_chf" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JA3')"         ,"JA3" ,,,"mv_par15")  //"Unidade De"
PutSx1(cPerg,"16",STR0020 	," "," ","mv_chg" ,"C",06,0,0,"G","'Z' $ MV_PAR16 .OR. ExistCpo('JA3')"  ,"JA3" ,,,"mv_par16") //"Unidade Até"
PutSx1(cPerg,"17",STR0021 	," "," ","mv_chh" ,"C",03,0,0,"G",""                                     ,""    ,,,"mv_par17")  //"Turno De"
PutSx1(cPerg,"18",STR0022 	," "," ","mv_chi" ,"C",03,0,0,"G","'Z' $ MV_PAR18 .OR. naovazio"         ,""    ,,,"mv_par18")  //"Turno Até"
PutSx1(cPerg,"19",STR0023 	," "," ","mv_chj" ,"C",10,0,0,"G","Vazio() .OR. ExistCpo('JDV')"         ,"JDV" ,,,"mv_par19")  //"Ofício De"
PutSx1(cPerg,"20",STR0024 	," "," ","mv_chk" ,"C",10,0,0,"G","'Z' $ MV_PAR20 .OR. naovazio"         ,"JDV" ,,,"mv_par20")  //"Ofício Até"
PutSx1(cPerg,"21",STR0025 	," "," ","mv_chl" ,"C",13,0,0,"G","Vazio() .OR. ExistCpo('JE4')"         ,"JE4" ,,,"mv_par21")  //"Lote De"
PutSx1(cPerg,"22",STR0026 	," "," ","mv_chm" ,"C",13,0,0,"G","'Z' $ MV_PAR22 .OR. naovazio"         ,"JE4" ,,,"mv_par22")  //"Lote Até"
PutSx1(cPerg,"23",STR0027 	," "," ","mv_chn" ,"C",16,0,0,"G",""                                     ,""    ,,,"mv_par23")  //"Registro De"
PutSx1(cPerg,"24",STR0028 	," "," ","mv_cho" ,"C",16,0,0,"G","'Z' $ MV_PAR24 .OR. naovazio"         ,""    ,,,"mv_par24") //"Registro Até"
PutSx1(cPerg,"25",STR0029 	," "," ","mv_chp" ,"D",08,0,0,"G","naovazio"                             ,""    ,,,"mv_par25") //"Dt. Disponível De"
PutSx1(cPerg,"26",STR0004 	," "," ","mv_chq" ,"D",08,0,0,"G","naovazio"                             ,""    ,,,"mv_par26") //"Dt. Disponível Até"
	
Return
