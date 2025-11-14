#INCLUDE "ACAR290.CH" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE "MSOLE.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR290	³ Autor ³  Regiane R. Barreira  ³ Data ³ 24/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite o requerimento do campus Memorial					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo Piment³30/09/02³------³ Revisao 								  ³±±
±±³Marco Aurelio ³05/12/02³------³ Inclusao de parametro para saida em    ³±±
±±³              ³        ³      ³ Video ou Impressora.                   ³±±
±±³Priscila P.   ³16/01/03³------³ Contemplar rematricula.                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR290
Local cPerg			:= "ACR290"
Local cDir  		:= ""

Local cType         := ""
Local cArqtxt       := ""
Local cArqDot		:= ""
Local nDir			:= 0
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
	Processa({||ACATRB290() })
	
	// Chamada da rotina de impressao do relat¢rio...
	Processa({||PREL290(mv_par05 ==2,cArqDot) })
	
ENDIF

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB290³ Autor ³  Regiane R. Barreira  ³ Data ³ 24/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ Especifico Academico                 				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³								            ³ Data ³  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB290()
Local cQuery     := ""
	
cQuery := "SELECT "
cQuery += " JAR.JAR_PERLET PERLET, JAR_ANOLET ANOLET, JAR_HABILI HABILI,  "
cQuery += " JA2_NOME NOME, JA2_RG RG, JA2_CPF CPF, JA2_END ENDER, JA2_CEP CEP, JA2_BAIRRO BAIRRO, "
cQuery += " JA2_CIDADE CIDADE, JA2_NACION NACION, JA2_DTNASC DTNASC, JA2_EST UF, JA2_FRESID TEL, "
cQuery += " JA2_NUMEND NUMERO, JA2_NUMRA NUMRA, JA2_SEXO SEXO, JA2_COMPLE COMPLE, JA2_DTRG DATARG, " 
cQuery += " JA2_ESTRG ESTRG, JA2_TITULO TITULO, JA2_ZONA ZONA, JA2_CIDTIT CIDTIT, JA2_ESTTIT ESTTIT, "
cQuery += " JA2_CMILIT CMILIT, JA2_NATURA NATURA, JA2_PAI PAI, JA2_MAE MAE, JA2_FRESID FRESID, JA2_FCOML FCOML,  " 
cQuery += " JA2_RAMAL RAMAL, JA2_ECIVIL ECIVIL, JA2_PROFIS PROFIS, JA2_EMAIL EMAIL,JA2_PRONTU PRONT , " 
cQuery += " JAH_CODIGO CODCUR, JAH_DESC CURSO, JAH_TURNO TURNO, JAH_UNIDAD UNIDAD, JAH_MATSEQ MATSEQ, "
cQuery += " JC1_NOME RESP, JBE_TURMA TURMA "
cQuery += "FROM  "
cQuery += RetSQLName("JBE")+ " JBE, " + RetSQLName("JAR")+ " JAR, " + RetSQLName("JAH")+ " JAH, " 
cQuery += RetSQLName("JA2")+ " JA2 LEFT JOIN " + RetSQLName("JC1")+ " JC1 ON "
cQuery += "		JA2.JA2_NUMRA = JC1.JC1_NUMRA AND " 
cQuery += "		JC1.JC1_FILIAL  = '" + xFilial("JC1") + "' AND "
cQuery += "		JC1.D_E_L_E_T_ = ' ' " 
cQuery += " WHERE JA2.JA2_FILIAL = '" + xFilial("JA2") +"' "
cQuery += " AND   JAH.JAH_FILIAL = '" + xFilial("JAH") +"' "
cQuery += " AND   JBE.JBE_FILIAL = '" + xFilial("JBE") +"' "
cQuery += " AND   JAR.JAR_FILIAL = '" + xFilial("JAR") +"' "
cQuery += " AND JBE.JBE_NUMRA   BETWEEN '"+ MV_PAR01 +"' AND '"+ MV_PAR02 +"' "
cQuery += " AND JAH.JAH_CURSO   BETWEEN '"+ MV_PAR03+ "' AND '"+ MV_PAR04 +"' "
cQuery += " AND JA2.JA2_NUMRA = JBE.JBE_NUMRA "
cQuery += " AND JBE.JBE_ATIVO IN ('1','2') "
cQuery += " AND JBE.JBE_NUMRA  = JA2.JA2_NUMRA "
cQuery += " AND JBE.JBE_CODCUR = JAH.JAH_CODIGO "
cQuery += " AND JBE.JBE_CODCUR = JAR.JAR_CODCUR "
cQuery += " AND JBE.JBE_PERLET = JAR.JAR_PERLET "
cQuery += " AND JAR.JAR_ANOLET = '"+ MV_PAR06 +"' "
cQuery += " AND JAR.JAR_PERIOD = '"+ MV_PAR07 +"' "
cQuery += " AND JBE.JBE_PERIOD = JAR.JAR_PERIOD "
cQuery += " and JA2.D_E_L_E_T_ = ' '"
cQuery += " and JAH.D_E_L_E_T_ = ' '"
cQuery += " and JBE.D_E_L_E_T_ = ' '"
cQuery += " and JAR.D_E_L_E_T_ = ' '"
cQuery += " GROUP BY "
cQuery += " JAR.JAR_PERLET, JAR_ANOLET, JAR_HABILI,  "
cQuery += " JA2_NOME, JA2_RG, JA2_CPF, JA2_END, JA2_CEP, JA2_BAIRRO, JA2_CIDADE, JA2_NACION, JA2_DTNASC, JA2_EST, "
cQuery += " JA2_FRESID, JA2_NUMEND, JA2_NUMRA, JA2_SEXO, JA2_COMPLE, JA2_DTRG, JA2_ESTRG, JA2_TITULO, JA2_ZONA, " 
cQuery += " JA2_CIDTIT , JA2_ESTTIT, JA2_CMILIT, JA2_NATURA, JA2_PAI, JA2_MAE, JA2_FRESID, JA2_FCOML,  " 
cQuery += " JA2_RAMAL, JA2_ECIVIL, JA2_PROFIS, JA2_EMAIL,JA2_PRONTU, " 
cQuery += " JAH_CODIGO, JAH_DESC, JAH_TURNO, JAH_UNIDAD, JAH_MATSEQ, "
cQuery += " JC1_NOME, JBE_TURMA "
cQuery += "	Order by JA2_NOME "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
TcSetField("TRB","DTNASC","D",8,0)
TcSetField("TRB","DATARG","D",8,0)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PROCREL290³ Autor ³  Regiane R. Barreira  ³ Data ³ 24/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do WORD                  					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ Especifico Academico              				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³								            ³ Data ³  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PREL290(lImprime,cArqDot)
Local cRESP    		:= ''
Local cRGRESP  		:= ''
Local cCPFRESP 		:= ''
Local cESTCIVIL		:= ''
Local nPos     		:= 0
Local cPerAnt		:= ""
Local cHabAnt  		:= ""    
Local cNacionalid 	:= ""  
Local cDescTurn 	:= ""
Local cDescSex 		:= ""
Local cDesUnid 		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criando link de comunicacao com o word ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

hWord := OLE_CreateLink()
OLE_SetProperty ( hWord, oleWdVisible, .F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ	ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seu Documento Criado no Word A extensao do documento tem que ser .DOT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nPos := RAT("\",cArqDot)

If nPos > 0
	cArq:= Substr(cArqDot,nPos+1)
Else
	cArq:= ""
Endif

cPathDot := Alltrim(GetMv("MV_DIRACA")) + cArq 	// PATH DO ARQUIVO MODELO WORD


//Local HandleWord
Private cPathEst:= Alltrim(GetMv("MV_DIREST")) 		// PATH DO ARQUIVO A SER ARMAZENADO NA ESTACAO DE TRABALHO

MontaDir(cPathEst)

// Caso encontre arquivo ja gerado na estacao
// com o mesmo nome apaga primeiramente antes de gerar a nova impressao
If File( cPathEst + cArq )
	Ferase( cPathEst + cArq )
EndIf

CpyS2T(cPathDot,cPathEst,.T.) 	// Copia do Server para o Remote, eh necessario
// para que o wordview e o proprio word possam preparar o arquivo para impressao e
// ou visualizacao .... copia o DOT que esta no ROOTPATH Protheus para o PATH da
// estacao , por exemplo C:\WORDTMP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gerando novo documento do Word na estacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
OLE_NewFile( hWord, cPathEst + cArq)     
OLE_SetProperty( hWord, oleWdVisible, .F. )
OLE_SetProperty( hWord, oleWdPrintBack, .F. )

JBE->(dBSetOrder(3))
DbSelectArea("TRB")
DbGoTop()

While !Eof()
	If ExistBlock("ACR290Fi") .and. !ExecBlock("ACR290Fi", .F., .F., {TRB->NUMRA, TRB->CODCUR} )
		TRB->( dbSkip() )
		loop
	endif
	// quando o perlet for maior que dois o campo matricula sequencia for = nao verifica a JBE
	// caso contrario imprime o relatório
	If TRB->PERLET > "01" .and. TRB->MATSEQ <> "2"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Retorna a Habilitacao do Periodo Letivo Anterior. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cPerAnt := StrZero(Val(TRB->PERLET)-1,2)
		cHabAnt := AcTrazHab(TRB->CODCUR, cPerAnt, TRB->HABILI)
		If !JBE->(dbSeek(xFilial("JBE")+"1"+TRB->NUMRA+TRB->CODCUR+cPerAnt+cHabAnt)) .or.;
	 	   !JBE->(dbSeek(xFilial("JBE")+"2"+TRB->NUMRA+TRB->CODCUR+cPerAnt+cHabAnt))
			TRB->(dbSkip())
		  	Loop			
		endif
	EndIf

	cRESP    	:= TRB->RESP
	cRGRESP  	:= TRB->RG
	cCPFRESP 	:= TRB->CPF
	cESTCIVIL	:= Tabela("33",TRB->ECIVIL,.F.)   
	cNacionalid := Tabela("34",TRB->NACION)
	cDescTurn 	:= Tabela("F5",TRB->TURNO)
	cDescSex 	:= if(TRB->SEXO == "1", STR0012, STR0011)//"Masculino"###"Feminino" 
	cDesUnid 	:= Posicione("JA3",1,xFilial("JA3")+TRB->UNIDAD,"JA3_DESLOC")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gerando variaveis do document	o ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_SetDocumentVar(hWord, "cPerLet"     , TRB->PERLET)
	OLE_SetDocumentVar(hWord, "cAnoLet"     , TRB->ANOLET)
	OLE_SetDocumentVar(hWord, "cNome"       , TRB->NOME)
	OLE_SetDocumentVar(hWord, "cRG"         , TRB->RG)
	OLE_SetDocumentVar(hWord, "cCPF"        , TRB->CPF)
	OLE_SetDocumentVar(hWord, "cResp"       , cRESP)
	OLE_SetDocumentVar(hWord, "cRGResp"     , cRGRESP)
	OLE_SetDocumentVar(hWord, "cCPFResp"    , cCPFRESP)
	OLE_SetDocumentVar(hWord, "cEnder"      , TRB->ENDER)
	OLE_SetDocumentVar(hWord, "cCEP"        , TRB->CEP)
	OLE_SetDocumentVar(hWord, "cBairro"     , TRB->BAIRRO)
	OLE_SetDocumentVar(hWord, "cCidade"     , TRB->CIDADE)
	OLE_SetDocumentVar(hWord, "cEst"        , TRB->UF)
	OLE_SetDocumentVar(hWord, "cNacion"     , cNacionalid)
	OLE_SetDocumentVar(hWord, "cProfis"     , TRB->PROFIS)
	OLE_SetDocumentVar(hWord, "dDtNasc"     , TRB->DTNASC)
	OLE_SetDocumentVar(hWord, "cTel"        , TRB->TEL)
	OLE_SetDocumentVar(hWord, "cTurno"      , cDescTurn)
	OLE_SetDocumentVar(hWord, "cCurso"      , TRB->CURSO)
	OLE_SetDocumentVar(hWord, "cRA"         , TRB->NUMRA)
	OLE_SetDocumentVar(hWord, "cTurma"      , TRB->TURMA)
	OLE_SetDocumentVar(hWord, "cSexo"       , cDescSex)
	OLE_SetDocumentVar(hWord, "dDtRG"       , TRB->DATARG)
	OLE_SetDocumentVar(hWord, "cEstRG"      , TRB->ESTRG)
	OLE_SetDocumentVar(hWord, "cTitulo"     , TRB->TITULO)
	OLE_SetDocumentVar(hWord, "cZona"       , TRB->ZONA)
	OLE_SetDocumentVar(hWord, "cCidTitulo"  , TRB->CIDTIT)
	OLE_SetDocumentVar(hWord, "cEstTitulo"  , TRB->ESTTIT)
	OLE_SetDocumentVar(hWord, "cCertMilitar", TRB->CMILIT)
	OLE_SetDocumentVar(hWord, "cNatura"     , TRB->NATURA)
	OLE_SetDocumentVar(hWord, "cPai"        , TRB->PAI)
	OLE_SetDocumentVar(hWord, "cMae"        , TRB->MAE)
	OLE_SetDocumentVar(hWord, "cTelRes"     , TRB->FRESID)
	OLE_SetDocumentVar(hWord, "cTelCom"     , TRB->FCOML)
	OLE_SetDocumentVar(hWord, "cRamal"      , TRB->RAMAL)
	OLE_SetDocumentVar(hWord, "cEstCivil"   , cEstCIVIL)
	OLE_SetDocumentVar(hWord, "cNumero"     , TRB->NUMERO)
	OLE_SetDocumentVar(hWord, "cComplemento", TRB->COMPLE)
	OLE_SetDocumentVar(hWord, "nAno"        , Year(dDataBase))
	OLE_SetDocumentVar(hWord, "cPRONT"      , TRB->PRONT)
	OLE_SetDocumentVar(hWord, "cEMAIL"      , TRB->EMAIL)
	OLE_SetDocumentVar(hWord, "cUnid"       , cDesUnid)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando variaveis do documento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

OLE_CloseLink( hWord , .F. )
	



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
±±³Uso 	     ³ ACAR290.                       				              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A290CurPad( cCurVig )            
Return Posicione("JAH", 1, xFilial("JAH")+cCurVig, "JAH_CURSO")
