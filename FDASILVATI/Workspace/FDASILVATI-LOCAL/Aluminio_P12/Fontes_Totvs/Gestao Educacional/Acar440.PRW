#INCLUDE "Acar440.ch" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE "MSOLE.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR440	³ Autor ³  Priscila A. Prado    ³ Data ³ 04/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite o calendario financeiro                   			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo Piment³30/09/02³------³ Revisao 								  ³±±
±±³Priscila Prado³19/11/02³------³ Filtragem dos cursos pelo Curso Padrao ³±±
±±³Marco Aurelio ³05/12/02³------³ Inclusao de parametro para saida em    ³±±
±±³              ³        ³      ³ Video ou Impressora.                   ³±±
±±³Priscila P.   ³16/01/03³------³ Contemplar rematricula.                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR440()
Local cPerg			:= "ACR440"
Local cDir          := ""

Local cType         := ""
Local cArqTxt       := ""
Local cArqDot       := ""
Local nDir			:= 0
Private nLastKey	:= 0
Private _cArqTmp	:= ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros		³
//³ mv_par01			  // RA De			    ³
//³ mv_par02			  // RA Ate'            ³
//³ mv_par03			  // Curso Padrao De	³
//³ mv_par04			  // Curso Padrao Ate	³
//³ mv_par05			  // Tipo de Saida		³
//³ mv_par06			  // Para o ano			³
//³ mv_par07			  // Para o período		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
	cArqTxt := cGetFile(cType,STR0017 , 0,cDir, .F.,GETF_LOCALHARD) //"Selecione arquivo "
	cDir    := { { cArqTxt } }
	
	For nDir := 1 To Len(cDir)
		cArqTxt := cDir[nDir][1]
		
		If !Empty(cArqTxt)
			If File(cArqTxt)
				cArqDot := cArqTxt
			Else
				MsgAlert(STR0018 + cArqTxt) //"Arquivo nao encontrado "
				Return .F.
			EndIf
		Else
			MsgAlert(STR0019 + cArqTxt) //"Arquivo nao informado "
			Return .F.
		EndIf
		
	Next nDir
	// Chamada da rotina de armazenamento de dados...
	Processa({||ACATRB440() })
	
	// Chamada da rotina de impressao do relat¢rio...
	Processa({||PREL440(mv_par05 == 2,cArqDot) })
	
	DbSelectArea("JA2")
	RetIndex("JA2")
	DbSelectArea("JCC")
	RetIndex("JCC")
	DbSelectArea("JB5")
	RetIndex("JB5")
	
ENDIF

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB440³ Autor ³  Priscila A. Prado    ³ Data ³ 04/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	 	 ³ Especifico Academico              				      	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³								      	    ³ Data ³  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB440()

Local cQuery     := ""

cQuery := "SELECT "
cQuery += " JB5.JB5_CODCUR CURSO , JCC.JCC_PERLET SEMESTRE , JCC.JCC_ANOLET ANO , JCC.JCC_DATA DATAA "

cQuery += "FROM  "
cQuery += RetSQLName("JB5")+ " JB5, "
cQuery += RetSQLName("JAH")+ " JAH, "
cQuery += RetSQLName("JBE")+ " JBE, "
cQuery += RetSQLName("JCC")+ " JCC, "
cquery += RetSQLName("JAR")+ " JAR "

cQuery += " WHERE JB5.JB5_FILIAL = '" + xFilial("JB5") +"' "
cQuery += " AND   JAH.JAH_FILIAL = '" + xFilial("JAH") +"' "
cQuery += " AND   JBE.JBE_FILIAL = '" + xFilial("JBE") +"' "
cQuery += " AND   JCC.JCC_FILIAL = '" + xFilial("JCC") +"' "
cQuery += " AND   JAR.JAR_FILIAL = '" + xFilial("JAR") +"' "

cQuery += " and JBE.JBE_NUMRA   Between '" + mv_par01 + "' and '" + mv_par02 + "'"
cQuery += " and JAH.JAH_CURSO   Between '" + mv_par03 + "' and '" + mv_par04 + "'"
cQuery += " AND JAR.JAR_ANOLET = '" + mv_par06 + "' "
cQuery += " AND JAR.JAR_PERIOD = '" + mv_par07 + "' "
cQuery += " AND JBE.JBE_ATIVO IN ('1','2') "

cQuery += " AND JBE.JBE_CODCUR = JAR.JAR_CODCUR "
cQuery += " and JBE.JBE_CODCUR = JB5.JB5_CODCUR "
cQuery += " and JB5.JB5_CODCUR = JAR.JAR_CODCUR "
cQuery += " and JAH.JAH_CODIGO = JBE.JBE_CODCUR "
cQuery += " and JAH.JAH_CODIGO = JB5.JB5_CODCUR "
cQuery += " and JAH.JAH_CODIGO = JAR.JAR_CODCUR "

cQuery += " and JB5.JB5_PERLET = JAR.JAR_PERLET "
cQuery += " and JB5.JB5_HABILI = JAR.JAR_HABILI "
cQuery += " and JB5.JB5_PERLET = JCC.JCC_PERLET "
cQuery += " and JAR.JAR_PERLET = JCC.JCC_PERLET "
cQuery += " and JAR.JAR_ANOLET = JCC.JCC_ANOLET "
cQuery += " and JB5.JB5_CODFIN = JCC.JCC_CODFIN "
cQuery += " and JB5.JB5_PARCEL = JCC.JCC_PARCEL "

cQuery += " and JB5.D_E_L_E_T_ <> '*'"
cQuery += " and JAH.D_E_L_E_T_ <> '*'"
cQuery += " and JBE.D_E_L_E_T_ <> '*'"
cQuery += " and JCC.D_E_L_E_T_ <> '*'"
cQuery += " and JAR.D_E_L_E_T_ <> '*'"

cQuery += " GROUP BY JB5.JB5_CODCUR, JCC.JCC_PERLET, JCC.JCC_ANOLET, JCC.JCC_DATA"

cQuery += "	ORDER BY JCC.JCC_ANOLET, JCC.JCC_PERLET, JB5.JB5_CODCUR, JCC.JCC_DATA"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
TcSetField("TRB","DATAA","D",8,0)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PREL440   ³ Autor ³  Priscila A. Prado    ³ Data ³ 02/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do WORD                       					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	 	 ³ Especifico Academico              				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³								      	    ³ Data ³  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PREL440(lImprime,cArqDot)
Local nPos     := 0
Local cPathDot := ""
Local cCurso := ""
Local nParc := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criando link de comunicacao com o word                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
hWord := OLE_CreateLink()
OLE_SetProperty ( hWord, oleWdVisible, .F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seu Documento Criado no Word A extensao do documento tem que ser .DOT ³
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
If File( cPathEst + cArq )
	Ferase( cPathEst + cArq )
EndIf

CpyS2T(cPathDot,cPathEst,.T.) 	// Copia do Server para o Remote, eh necessario
// para que o wordview e o proprio word possam preparar o arquivo para impressao e
// ou visualizacao .... copia o DOT que esta no ROOTPATH Protheus para o PATH da
// estacao , por exemplo C:\WORDTMP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gerando novo documento do Word na estacao                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
OLE_NewFile( hWord, cPathEst + cArq)

DbSelectArea("TRB")
TRB->(DbGoTop())

While ! TRB->(Eof())

	OLE_SetDocumentVar(hWord, "nAno"         , TRB->ANO)
	OLE_SetDocumentVar(hWord, "NSEMESTRE"    , TRB->SEMESTRE)
	OLE_SetDocumentVar(hWord, "NANO"         , TRB->ANO)
	OLE_SetDocumentVar(hWord, "nDia"         , Day(dDataBase))
	OLE_SetDocumentVar(hWord, "cMes"         , AllTrim(MesExtenso(Month(dDataBase))))
	OLE_SetDocumentVar(hWord, "nAno"         , Year(dDataBase))

	cCurso := TRB->CURSO + TRB->SEMESTRE
	nParc  := 1
	
	While cCurso == TRB->CURSO + TRB->SEMESTRE .and. ! TRB->(EOF())
		
		OLE_SetDocumentVar(hWord, "nMesParc"+AllTrim(Str(nParc))    , Month(TRB->DATAA))
		OLE_SetDocumentVar(hWord, "dVencParc"+AllTrim(Str(nParc))   , TRB->DATAA)
		TRB->(Dbskip())
		nParc ++

	EndDo
	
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
	
	If ! TRB->(Eof())
		OLE_NewFile( hWord, cPathEst + cArq)
	EndIf
	
Enddo


If lImprime
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha Documento Criado no Word                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_CLOSEFILE(hWord)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Encerra link de comunicacao com o word                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_CLOSELINK(hWord)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("TRB")
DbCloseArea()

Return