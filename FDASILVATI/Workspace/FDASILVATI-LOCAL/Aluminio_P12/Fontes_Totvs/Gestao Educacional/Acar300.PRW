#Include "ACAR300.CH" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE "MSOLE.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR300	³ Autor ³  Regiane R. Barreira  ³ Data ³ 24/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite o contrato 2002_1 do campus Memorial		 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo Piment³30/09/02³------³ Revisao 								  ³±±
±±³Marco Aurelio ³04/12/02³------³ Inclusao de parametro para saida em    ³±±
±±³              ³        ³      ³ Video ou Impressora.                   ³±±
±±³Priscila P.   ³16/01/03³------³ Contemplar rematricula.                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR300
Local cPerg	  		:= "ACR300"
Local cDir    		:= ""
Local cType   		:= ""
Local cArqTxt 		:= ""
Local cArqDot 		:= ""
Local nDir    		:= 0
Private nLastKey	:= 0
Private _cArqTmp	:= ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros					     ³
//³ mv_par01			  // RA De			              	     ³
//³ mv_par02			  // RA Ate'            	     		 ³
//³ mv_par03			  // Curso De					 	  	 ³
//³ mv_par04			  // Curso Ate'					  		 ³
//³ mv_par05			  // Tipo de Saida				  		 ³
//³ mv_par06			  // Para o ano				  		     ³
//³ mv_par07			  // Para o período				  		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
	cArqTxt := cGetFile(cType, STR0021, 0,cDir, .F.,GETF_LOCALHARD)   //"Selecione arquivo "
	cDir    := { { cArqTxt } }
	
	For nDir := 1 To Len(cDir)
		cArqTxt := cDir[nDir][1]
		
		If !Empty(cArqTxt)
			If File(cArqTxt)
				cArqDot := cArqTxt
			Else
				MsgAlert(STR0022 + cArqTxt)   //"Arquivo nao encontrado "
				Return .F.
			EndIf
		Else
			MsgAlert( STR0024+ cArqTxt)    //"Arquivo nao informado "
			Return .F.
		EndIf
		
	Next nDir
	
	// Chamada da rotina de armazenamento de dados...
	Processa({||ACATRB300() })
	
	// Chamada da rotina de impressao do relat¢rio...
	Processa({||PREL300(mv_par05 ==2,cArqDot) })
ENDIF
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB300³ Autor ³  Regiane R. Barreira  ³ Data ³ 24/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ Especifico Academico 	 	         				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³								 		    ³ Data ³  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB300()

Local cQuery     := ""

cQuery := "SELECT "
cQuery += " JAR.JAR_PERLET PERLET , JAR.JAR_ANOLET ANOLET , JA2.JA2_NOME NOME     , JA2.JA2_RG RG         , JA2.JA2_CPF CPF , "
cQuery += " JC1.JC1_NOME RESP     , JA2.JA2_END ENDER     , JA2.JA2_CEP CEP       , JA2.JA2_BAIRRO BAIRRO , JA2.JA2_PROFIS PROFIS , "
cQuery += " JA2.JA2_CIDADE CIDADE , JA2.JA2_NACION NACION , JA2.JA2_DTNASC DTNASC , JC1.JC1_RG RGRESP     , JA2.JA2_NUMEND NUMERO , "
cQuery += " JA2.JA2_FRESID TEL    , JAH.JAH_TURNO TURNO   , JAH.JAH_DESC CURSO    , JC1.JC1_CPF CPFRESP   , JAR.JAR_PERIOD PERIOD , "
cQuery += " JA2.JA2_NUMRA RA      , JA2.JA2_PRONTU PRONT  , JAH.JAH_CODIGO CODCUR , JAR.JAR_HABILI HABILI "

cQuery += "FROM  "
cQuery += RetSQLName("JBE")+ " JBE, "
cQuery += RetSQLName("JAR")+ " JAR, "
cquery += RetSQLName("JAH")+ " JAH, "
cQuery += RetSQLName("JA2")+ " JA2 LEFT JOIN "
cQuery += RetSQLName("JC1")+ " JC1 ON "

cQuery += " JC1.JC1_FILIAL  = '" + xFilial("JC1") +"' "
cQuery += " AND JA2.JA2_NUMRA  = JC1.JC1_NUMRA "
cQuery += " AND JC1.D_E_L_E_T_ <> '*'"

cQuery += " WHERE JA2.JA2_FILIAL = '" + xFilial("JA2") +"' "
cQuery += " AND   JAH.JAH_FILIAL = '" + xFilial("JAH") +"' "
cQuery += " AND   JBE.JBE_FILIAL = '" + xFilial("JBE") +"' "
cQuery += " AND   JAR.JAR_FILIAL = '" + xFilial("JAR") +"' "

cQuery += " AND JBE.JBE_NUMRA   Between '" + mv_par01+ "' AND '" + mv_par02 + "' "
cQuery += " AND JA2.JA2_NUMRA   Between '" + mv_par01+ "' AND '" + mv_par02 + "' "
cQuery += " AND JAH.JAH_CURSO   Between '" + mv_par03+ "' AND '" + mv_par04 + "' "
cQuery += " AND JBE.JBE_ATIVO IN ('1','2') "

cQuery += " AND JBE.JBE_NUMRA  = JA2.JA2_NUMRA "
cQuery += " AND JBE.JBE_CODCUR = JAH.JAH_CODIGO "
cQuery += " AND JBE.JBE_CODCUR = JAR.JAR_CODCUR "
cQuery += " AND JAR.JAR_ANOLET = '" + mv_par06 + "' "
cQuery += " AND JAR.JAR_PERIOD = '" + mv_par07 + "' "

cQuery += " AND JA2.D_E_L_E_T_ <> '*'"
cQuery += " AND JAH.D_E_L_E_T_ <> '*'"
cQuery += " AND JBE.D_E_L_E_T_ <> '*'"
cQuery += " AND JAR.D_E_L_E_T_ <> '*'"

cQuery += " GROUP BY "
cQuery += " JAR.JAR_PERLET , JAR.JAR_ANOLET , JA2.JA2_NOME   , JA2.JA2_RG     , JA2.JA2_CPF    , "
cQuery += " JC1.JC1_NOME   , JA2.JA2_END    , JA2.JA2_CEP    , JA2.JA2_BAIRRO , JA2.JA2_PROFIS ,"
cQuery += " JA2.JA2_CIDADE , JA2.JA2_NACION , JA2.JA2_DTNASC , JC1.JC1_RG     , JA2.JA2_NUMEND , "
cQuery += " JA2.JA2_FRESID , JAH.JAH_TURNO  , JAH.JAH_DESC   , JC1.JC1_CPF    , JAR.JAR_PERIOD , "
cQuery += " JA2.JA2_NUMRA  , JA2.JA2_PRONTU , JAH.JAH_CODIGO , JAR.JAR_HABILI"

cQuery += "	ORDER BY JA2.JA2_NOME"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
TcSetField("TRB","DTNASC","D",8,0)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³  PREL300 ³ Autor ³  Regiane R. Barreira  ³ Data ³ 24/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do WORD             		    					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	 	 ³ Especifico Academico			                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³								      	  	³ Data ³  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PREL300(lImprime,cArqDot)
Local cMESINI  := ''
Local cMESFIN  := ''
Local cPathDot := ""
Local nPos 	   := 0
Local cHabAnt  := ""
Local hWord

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criando link de comunicacao com o word                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
hWord := OLE_CreateLink()
OLE_SetProperty ( hWord, oleWdVisible, .F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seu Documento Criado no Word                                          ³
//³ A extensao do documento tem que ser .DOT                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


nPos := RAT("\",cArqDot)

If nPos > 0
	cArq:= Substr(cArqDot,nPos+1)
Else
	cArq:= ""
Endif

cPathDot := Alltrim(GetMv("MV_DIRACA")) + cArq // PATH DO ARQUIVO MODELO WORD

Private cPathEst:= Alltrim(GetMv("MV_DIREST")) // PATH DO ARQUIVO A SER ARMAZENADO NA ESTACAO DE TRABALHO
MontaDir(cPathEst)

// Caso encontre arquivo ja gerado na estacao
//com o mesmo nome apaga primeiramente antes de gerar a nova impressao
If File( cPathEst + cArqDot )
	Ferase( cPathEst + cArq )
EndIf

CpyS2T(cPathDot,cPathEst,.T.) // Copia do Server para o Remote, eh necessario
//para que o wordview e o proprio word possam preparar o arquivo para impressao e
// ou visualizacao .... copia o DOT que esta no ROOTPATH Protheus para o PATH da
// estacao , por exemplo C:\WORDTMP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gerando novo documento do Word na estacao                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
OLE_NewFile( hWord, cPathEst + cArq)

JBE->(dbSetOrder(3))

DbSelectArea("TRB")
DbGoTop()
While !TRB->(Eof())

	If ExistBlock("ACR300Fi") .and. !ExecBlock("ACR300Fi", .F., .F., {TRB->RA, TRB->CODCUR} )
		TRB->( dbSkip() )
		loop
	endif
	
	If TRB->PERLET > "01"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Retorna a Habilitacao do Periodo Letivo Anterior. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cHabAnt := AcTrazHab(TRB->CODCUR, StrZero(Val(TRB->PERLET)-1,2), TRB->HABILI)

		If ! JBE->(dbSeek(xFilial("JBE") + "1" + TRB->RA + TRB->CODCUR + StrZero(Val(TRB->PERLET)-1,2) + cHabAnt)) .and.;
		   ! JBE->(dbSeek(xFilial("JBE") + "2" + TRB->RA + TRB->CODCUR + StrZero(Val(TRB->PERLET)-1,2) + cHabAnt))
			TRB->(dbSkip())
			Loop			
		EndIF
	EndIf
	
	cMESINI  := If(TRB->PERLET = "01", STR0011, STR0012) //"janeiro"###"julho"
	cMESFIN  := If(TRB->PERLET = "01", STR0013, STR0014) //"junho"###"dezembro"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gerando variaveis do documento                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_SetDocumentVar(hWord, "cRA"  , TRB->RA)
	OLE_SetDocumentVar(hWord, "cPRONT"  , TRB->PRONT)
	OLE_SetDocumentVar(hWord, "cPerLet"  , TRB->PERLET)
	OLE_SetDocumentVar(hWord, "cAnoLet"  , TRB->ANOLET)
	OLE_SetDocumentVar(hWord, "cNome"    , TRB->NOME)
	OLE_SetDocumentVar(hWord, "cRG"      , TRB->RG)
	OLE_SetDocumentVar(hWord, "cCPF"     , TRB->CPF)
	OLE_SetDocumentVar(hWord, "cResp"    , TRB->RESP)
	OLE_SetDocumentVar(hWord, "cRGResp"  , TRB->RGRESP)
	OLE_SetDocumentVar(hWord, "cCPFResp" , TRB->CPFRESP)
	OLE_SetDocumentVar(hWord, "cEnd"     , TRB->ENDER)
	OLE_SetDocumentVar(hWord, "cCEP"     , TRB->CEP)
	OLE_SetDocumentVar(hWord, "cBairro"  , TRB->BAIRRO)
	OLE_SetDocumentVar(hWord, "cCidade"  , TRB->CIDADE)
	OLE_SetDocumentVar(hWord, "cNacion"  , TRB->NACION)
	OLE_SetDocumentVar(hWord, "cProfis"  , TRB->PROFIS)
	OLE_SetDocumentVar(hWord, "dDtNasc"  , TRB->DTNASC)
	OLE_SetDocumentVar(hWord, "cTel"     , TRB->TEL)
	OLE_SetDocumentVar(hWord, "cTurno"   , TRB->TURNO)
	OLE_SetDocumentVar(hWord, "cCurso"   , TRB->CURSO)
	OLE_SetDocumentVar(hWord, "cMesIni"  , cMESINI)
	OLE_SetDocumentVar(hWord, "cMesFin"  , cMESFIN)
	OLE_SetDocumentVar(hWord, "cSerie"  ,  TRB->PERLET)
	OLE_SetDocumentVar(hWord, "cNumero"  , TRB->NUMERO)
	OLE_SetDocumentVar(hWord, "nDia"     , Day(dDataBase))
	OLE_SetDocumentVar(hWord, "cMes"     , AllTrim(MesExtenso(Month(dDataBase))))
	OLE_SetDocumentVar(hWord, "nAno"     , Year(dDataBase))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando variaveis do documento                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_UpdateFields(hWord)
	
	if lImprime
		OLE_PRINTFILE(hWord)
		Sleep(5000)
		OLE_CLOSEFILE(hWord)
	Else
		OLE_SetProperty( hWord, oleWdVisible, .T. )
		OLE_SetProperty( hWord, oleWdWindowState, "MAX" )
	EndIf
	
	DbSkip()
	
	If !Eof()
		OLE_NewFile( hWord, cPathEst + cArq)
	EndIf
	
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Encerra link de comunicacao com o word ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
OLE_CLOSELINK(hWord, lImprime)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("TRB")
DbCloseArea()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ CurPad   ³ Autor ³ Rafael Rodrigues      ³ Data ³ 29/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Converte curso vigente em curso padrao.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 	     ³ ACAR300.                       				              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CurPad( cCurVig )
Return Posicione("JAH", 1, xFilial("JAH")+cCurVig, "JAH_CURSO")
