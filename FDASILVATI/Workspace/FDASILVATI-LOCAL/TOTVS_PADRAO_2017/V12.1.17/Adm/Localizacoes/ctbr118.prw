#Include "CTBR118.Ch"
#Include "PROTHEUS.Ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CTBR118  ³ Autor ³ Patricia Ikari        ³ Data ³ 28/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Diario Geral                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTBR118(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³Data    ³ BOPS     ³ Motivo da Alteracao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Jonathan Glz³25/06/15³PCREQ-4256³Se elimina la funcion AjustaSX1() que ³±±
±±³            ³        ³          ³que modifica la tabla SX1 por motivo  ³±±
±±³            ³        ³          ³de adecuacion a fuentes para nuevas   ³±±
±±³            ³        ³          ³estructuras SX para Version 12.       ³±±
±±³            ³        ³          ³                                      ³±±
±±³Jonathan Glz³09/10/15³PCREQ-4261³Merge v12.1.8                         ³±±
±±³  Marco A.  ³12/02/18³ DMINA-772³Se replican modificaciones al Libro   ³±±
±±³            ³        ³          ³Mayor, de acuerdo al issue. (PER)     ³±±
±±³  Marco A.  ³08/02/18³DMINA-2136³Se modifica de posicion, la funcion   ³±±
±±³            ³        ³          ³utilizada para la eliminacion del     ³±±
±±³            ³        ³          ³objeto de FWTemporaryTable. (PER)     ³±±
±±³  Marco A.  ³15/05/18³DMINA-2607³Modificaciones para pais Peru que con-³±±
±±³            ³        ³          ³sisten en re-estructuracion y mod. de ³±±
±±³            ³        ³          ³orden de preguntas CTR118. (PER)      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBR118()

	Private Titulo		:= ""

	Private nomeprog	:= "CTBR118"
	Private cPerg	 	:= "CTR118"
	Private l1StQb		:= .T.
	Private nTransC		:= 0
	Private nTransD		:= 0
	Private aSelFil		:= {}
	Private oTmpTable	:= Nil

	If FindFunction("TRepInUse") .And. TRepInUse()
		CTBR118R4()
	EndIf
	
	If oTmpTable <> Nil
		oTmpTable:Delete()
		oTmpTable := Nil
	EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR118R4 ³ Autor³ Patricia Ikari    	³ Data ³ 28/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Diario Geral - R4                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR118R4												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                    				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTBR118R4()
	Private oReport

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                         ³
	//³ mv_par01  	      	// Data Inicial                          ³
	//³ mv_par02            // Data Final                            ³
	//³ mv_par03            // Moeda?                                ³
	//³ mv_par04			// Set Of Books			    		     ³
	//³ mv_par05			// Tipo Lcto? Real / Orcad / Gerenc / Pre³
	//³ mv_par06  	      	// Pagina Inicial                        ³
	//³ mv_par07         	// Pagina Final                          ³
	//³ mv_par08         	// Pagina ao Reiniciar                   ³
	//³ mv_par09         	// So Livro/Livro e Termos/So Termos     ³
	//³ mv_par10         	// Imprime Balancete                     ³
	//³ mv_par11         	// Imprime Plano de contas               ³
	//³ mv_par12         	// Imprime Valor 0.00	                 ³
	//³ mv_par13         	// Impr Cod(Normal/Reduz/Cod.Impressao)  ³
	//³ mv_par14            // Num.linhas p/ o diario?				 ³
	//| mv_par15            // Salta linha entre contas?             |
	//|      Si es Peru, las siguientes preguntas quedan como:       |
	//| mv_par16            // Balancete Modelo?					 |
	//| mv_par17            // Seleciona Filiais?					 |
	//| mv_par18            // Genera Reporte/Archivo/Ambos?	     |
	//| mv_par19            // Directorio?					         |
	//|     Si no es Peru, las siguientes preguntas quedan como:     |
	//| mv_par16            // Descricao na Moeda?                   |
	//| mv_par17            // Balancete Modelo?					 |
	//| mv_par18            // Seleciona Filiais?					 |
	//| mv_par19            // Genera Reporte/Archivo/Ambos?	     |
	//| mv_par20            // Directorio?					         |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport := ReportDef()

	IF Valtype( oReport ) == 'O'
		If !Empty( oReport:uParam )
			Pergunte( oReport:uParam, .F. )
		EndIf
		If !EMPTY(MV_PAR01) .AND. !EMPTY(MV_PAR02)
			oReport:PrintDialog()
		Else
			MsgInfo(STR0026, STR0026)//"TOTVS" - "Parámetros de Fecha Inicial y Fecha Final, están vacíos."
		EndIf
	Endif

	oReport := Nil

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Patricia Ikari    	³ Data ³ 28/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Esta funcao tem como objetivo definir as secoes, celulas,   ³±±
±±³          ³totalizadores do relatorio que poderao ser configurados     ³±±
±±³          ³pelo relatorio.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                    				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

	Local aArea	   		:= GetArea()
	Local CREPORT		:= "CTBR118"
	Local CTITULO		:= OemToAnsi(STR0006)										// Emissao do Livro Diario Geral
	Local CDESC			:= OemToAnsi(STR0001)+OemToAnsi(STR0002)+OemToAnsi(STR0003)	// "Este programa ir  imprimir o Livro Di rio Geral"
	Local cPerg		   	:= "CTR118"
	Local cSeparador    := ""
	Local cMoeda		:= ""
	Local aCtbMoeda		:= {}
	Local lRet		 	:= .T.
	Local cQuery
	Local cFilCt1		:= ""
	Local cFilCt2		:= ""
	Public cMascara		:= ""
	Public cDescMoeda 	:= ""
	Public cPicture		:= ""
	Public nDecimais	:= 0
	Public aTamVal		:= TAMSX3("CT2_VALOR")
	Public nTamQuebra	:= 0
	Public nTamConta	:= 25
	Private TMP

	DEFAULT aSelFil		:= {}

	If !Pergunte( 'CTR118' , .T. )
		lRet := .F.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
	//³ Gerencial -> montagem especifica para impressao)		     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	// faz a validação do livro
	if lRet .And. !Empty( mv_par04 )
		if ! VdSetOfBook( mv_par04 , .F. )
			lRet := .F.
		endif
	Endif

	IF lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seta o Livro  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSetOfBook := CTBSetOf(mv_par04)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seta a Moeda    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCtbMoeda	:= CtbMoeda(mv_par03)
		If Empty(aCtbMoeda[1])
			Help(" ",1,"NOMOEDA")
			lRet := .F.
		EndIf
	Endif

	If lRet .And. IIf(cPaisLoc <> "PER", mv_par18 == 1, mv_par17 == 1) .And. Len( aSelFil ) <= 0
		aSelFil := AdmGetFil()
		If Len( aSelFil ) <= 0
			lRet := .F.
		EndIf
	Else
		aSelFil := {cFilAnt}
	EndIf

	If !lRet
		Set Filter To
		Return
	EndIf

	cMoeda		:= mv_par03
	cDescMoeda 	:= aCtbMoeda[2]
	nDecimais 	:= DecimalCTB(aSetOfBook,cMoeda)

	If Empty(aSetOfBook[2])
		cMascara := GetMv("MV_MASCARA")
	Else
		cMascara := RetMasCtb(aSetOfBook[2],@cSeparador)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mascara do valor ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPicture 	:= aSetOfBook[4]
	If Empty( cPicture ) .Or. cPicture == Nil
		cPicture := "@E " + TmContab(CT2->CT2_VALOR,aTamVal[1],nDecimais)
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criacao do componente de impressao                                      ³
	//³                                                                        ³
	//³TReport():New                                                           ³
	//³ExpC1 : Nome do relatorio                                               ³
	//³ExpC2 : Titulo                                                          ³
	//³ExpC3 : Pergunte                                                        ³
	//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
	//³ExpC5 : Descricao                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//"Este programa tem o objetivo de emitir o Cadastro de Itens Classe de Valor "
	//"Sera impresso de acordo com os parametros solicitados pelo"
	//"usuario"
	oReport	:= TReport():New( CREPORT,CTITULO,, { |oReport| ReportPrint( oReport, cPicture, nDecimais, cMascara, cSeparador, cDescMoeda ) }, CDESC )
	oReport:SetTotalInLine(.F.)
	oReport:EndPage(.T.)
	oReport:SetLandScape(.T.)
	oReport:DisableOrientation(.T.)

	If cPaisLoc == "PER"
		oReport:SetLandscape()       //Modo Paisagem
		oReport:DisableOrientation() //Desabilita Alteração de Orientação
	Else
		oReport:SetPortrait(.T.)     //Modo Retrato
		// Habilita opcao de personalizacao do R4, a personalizacao deve estar sempre habilitada independentemente do valor do parametro MV_CTBPOFF
		oReport:SetEdit(.T.)
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criacao da secao utilizada pelo relatorio                               ³
	//³                                                                        ³
	//³TRSection():New                                                         ³
	//³ExpO1 : Objeto TReport que a secao pertence                             ³
	//³ExpC2 : Descricao da seçao                                              ³
	//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
	//³        sera considerada como principal para a seção.                   ³
	//³ExpA4 : Array com as Ordens do relatório                                ³
	//³ExpL5 : Carrega campos do SX3 como celulas                              ³
	//³        Default : False                                                 ³
	//³ExpL6 : Carrega ordens do Sindex                                        ³
	//³        Default : False                                                 ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If cPaisLoc == "PER"
		nTamQuebra := 178
	Else
		nTamQuebra := (TamSX3("CT2_DATA")[1]+TamSX3("CT1_CONTA")[1]+TamSX3("CT1_DESC01")[1])
	EndIf

	oSection1  := TRSection():New( oReport, STR0007, {"TMP"},,.F.,.F.,,,,,,,,,,.T./*AutoAjuste*/,)    //"Totalizadores Data / Geral"
	TRCell():New( oSection1, "DATA"    		,/*Alias*/, /*Titulo*/,/*Picture*/,nTamQuebra)
	TRCell():New( oSection1, "CDEBITO"		,/*Alias*/,/*STR0022*/,/*Picture*/,20,/*lPixel*/,/*CodeBlock*/,"CENTER",,"RIGHT")	//"Vlr.Debito"
	TRCell():New( oSection1, "CCREDITO"		,/*Alias*/,/*STR0023*/,/*Picture*/,20,/*lPixel*/,/*CodeBlock*/,"CENTER",,"RIGHT")	//"Vlr.Credito"

	oSection1:Cell("CDEBITO"):lHeaderSize	:= .F.
	oSection1:Cell("CCREDITO"):lHeaderSize	:= .F.
	oSection1:SetHeaderSection(.F.)

	If cPaisLoc == "PER"
		oSection2  := TRSection():New( oReport, STR0008 , {"TMP"},, .F., .F.,,,,,,,,,,.F./*AutoAjuste*/, )    //"Lancamentos Contabeis"
		TRCell():New( oSection2, "DOCTO"    	, "", STR0028 + CRLF + STR0029 + CRLF + STR0030 + CRLF + STR0031 + CRLF + STR0032 + CRLF +  STR0033	, /*Picture*/, 15, /*lPixel*/, /*CodeBlock*/, "CENTER"	,		, "CENTER"	) //"Número" - "Correlativo" - "del Asiento" - "o código" - "único de la" - "operación"  
		TRCell():New( oSection2, "DATA"	  		, "", STR0034 + CRLF + STR0035 + CRLF + STR0033														, /*Picture*/, 12, /*lPixel*/, /*CodeBlock*/, "CENTER"	,		, "CENTER"	) //"Fecha" - "de la " - "operación"
		TRCell():New( oSection2, "DESCOP"	  	, "", STR0036																						, /*Picture*/, 40, /*lPixel*/, /*CodeBlock*/, "LEFT"	, .T.	, "LEFT"	) //"Glosa o descripcion de la operacion " 
		TRCell():New( oSection2, "CODLIBRO"		, "", STR0037 + CRLF + STR0038 + CRLF + STR0039														, /*Picture*/, 12, /*lPixel*/, /*CodeBlock*/, "CENTER" 	,		, "CENTER"	) //"Codigo del"- " libro " - "o registro"
		TRCell():New( oSection2, "CORREL"	  	, "", STR0028 + CRLF + STR0029																		, /*Picture*/, 14, /*lPixel*/, /*CodeBlock*/, "CENTER"	,		, "CENTER"	) //"Numero" - "correlativo"
		TRCell():New( oSection2, "DOCUM"    	, "", STR0040 + CRLF + STR0041 + CRLF + STR0042														, /*Picture*/, 17, /*lPixel*/, /*CodeBlock*/, "CENTER" 	,		, "CENTER"	) //"Número del " - "documento" - "sustentario"
		TRCell():New( oSection2, "CONTA"		, "", STR0043																						, /*Picture*/, 20, /*lPixel*/, /*CodeBlock*/, "CENTER" 	,  	 	, "CENTER"	) //"Código"
		TRCell():New( oSection2, "DESC01"		, "", STR0044																						, /*Picture*/, 40, /*lPixel*/, /*CodeBlock*/, "LEFT"	, .T.	, "CENTER"	) //"Denominación"
		TRCell():New( oSection2, "CVALDEB"		, "", STR0045																						, /*Picture*/, 20, /*lPixel*/, /*CodeBlock*/, "CENTER"	,  		, "CENTER"	) //"Debe"
		TRCell():New( oSection2, "CVALCRED"		, "", STR0046																						, /*Picture*/, 20, /*lPixel*/, /*CodeBlock*/, "CENTER"	,		, "CENTER"	) //"Haber"

		oSection2:Cell("DOCTO"):lHeaderSize  	:= .F.
		oSection2:Cell("DATA"):lHeaderSize  	:= .F.
		oSection2:Cell("DESCOP"):lHeaderSize  	:= .F.
		oSection2:Cell("CODLIBRO"):lHeaderSize 	:= .F.
		oSection2:Cell("CORREL"):lHeaderSize  	:= .F.
		oSection2:Cell("DOCUM"):lHeaderSize  	:= .F.
		oSection2:Cell("CONTA"):lHeaderSize 	:= .F.
		oSection2:Cell("DESC01"):lHeaderSize 	:= .F.
		oSection2:Cell("CVALDEB"):lHeaderSize  	:= .F.
		oSection2:Cell("CVALCRED"):lHeaderSize 	:= .F.
		oSection2:SetLinesBefore(0)
	Else
		oSection2  := TRSection():New( oReport, STR0008 , {"TMP"},, .F., .F.,,,,,,,,,,.T./*AutoAjuste*/, ) //"Lancamentos Contabeis"
		TRCell():New( oSection2, "DOCTO"	, "", STR0047, /*Picture*/, TamSX3("CT2_SEGOFI")[1]	,	/*lPixel*/, /*CodeBlock*/, /*"LEFT"*/, , "LEFT") //"COD UNICO"
		TRCell():New( oSection2, "DATA"		, "", STR0048, /*Picture*/, TamSX3("CT2_DATA")[1]	,	/*lPixel*/, /*CodeBlock*/, /*"LEFT"*/, , "LEFT") //"FECHA OPER"
		TRCell():New( oSection2, "DESCOP"	, "", STR0049, /*Picture*/, TamSX3("CT2_HIST")[1]	,	/*lPixel*/, /*CodeBlock*/, /*"LEFT"*/, , "LEFT") //"GLOSA O DESCRIPCION DE LA OPERACION"
		TRCell():New( oSection2, "CONTA"	, "", STR0050, /*Picture*/, TamSX3("CT1_CONTA")[1]) //"CUENTA CONTABLE"
		TRCell():New( oSection2, "DESC01"	, "", STR0051, /*Picture*/, TamSX3("CT1_DESC01")[1]	, /*lPixel*/, /*CodeBlock*/, /*"LEFT"*/		, .t.	, "LEFT"	) //"DESC. CUENTA"
		TRCell():New( oSection2, "CVALDEB"	, "", STR0052, /*Picture*/, aTamVal[1]				, /*lPixel*/, /*CodeBlock*/, /*"RIGHT"*/	, 		, "CENTER"	) //"DEBE"
		TRCell():New( oSection2, "CVALCRED"	, "", STR0053, /*Picture*/, aTamVal[1]				, /*lPixel*/, /*CodeBlock*/, /*"RIGHT"*/	, 		, "CENTER"	) //"HABER"

		oSection2:Cell("DATA"):lHeaderSize  	:= .F.
		oSection2:Cell("CONTA"):lHeaderSize 	:= .F.
		oSection2:Cell("DESC01"):lHeaderSize 	:= .F.
		oSection2:Cell("CVALDEB"):lHeaderSize  	:= .F.
		oSection2:Cell("CVALCRED"):lHeaderSize 	:= .F.
		oSection2:SetReadOnly()
	EndIf

	oSection3  :=  TRSection():New( oReport, STR0023 , {"TMP"},, .F., .F.,,,,,,,,,,.F./*AutoAjuste*/, )    //"Cabeçalho dos itens"	
	TRCell():New( oSection3, " "		,		,		,/*Picture*/,76,/*lPixel*/,/*CodeBlock*/,"RIGHT",,"")
	TRCell():New( oSection3, "TIT1"		,		,STR0023,/*Picture*/,45,/*lPixel*/,/*CodeBlock*/,"RIGHT",,"")
	TRCell():New( oSection3, "TIT2"		,		,STR0024,/*Picture*/,70,/*lPixel*/,/*CodeBlock*/,"RIGHT",,"")
	TRCell():New( oSection3, "TIT3"		,		,STR0025,/*Picture*/,51,/*lPixel*/,/*CodeBlock*/,"RIGHT",,"") 

Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³ Patricia Ikari   	³ Data ³ 28/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime o relatorio definido pelo usuario de acordo com as  ³±±
±±³          ³secoes/celulas criadas na funcao ReportDef definida acima.  ³±±
±±³          ³Nesta funcao deve ser criada a query das secoes se SQL ou   ³±±
±±³          ³definido o relacionamento e filtros das tabelas em CodeBase.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportPrint(oReport)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³EXPO1: Objeto do relatório                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint( oReport, cPicture, nDecimais, cMascara, cSeparador, cDescMoeda )

	Local oSection1 	:= oReport:Section(1)
	Local oSection2 	:= oReport:Section(2)
	Local oSection3 	:= oReport:Section(3)  

	Local lImpLivro		:= .t.
	Local lImpTermos	:= .f.
	Local i				:= 0
	Local nLinReport	:= 8
	Local nMaxLin		:= mv_par14
	Local lResetPag		:= .T.
	Local m_pag			:= 1 // controle de numeração de pagina
	Local l1StQb		:= .T.
	Local nPagIni		:= mv_par06
	Local nPagFim		:= mv_par07
	Local nReinicia		:= mv_par08
	Local nBloco		:= 0
	Local nBlCount		:= 1
	Local lNovoDoc		:= .T.
	Local nToDocC		:= 0
	Local nToDocD		:= 0
	Local nGeralC		:= 0
	Local nGeralD		:= 0
	Local lFim			:= .F.
	Local nK			:= 0
	Local cFilOld	    := cFilAnt
	Local aArea			:= GetArea()
	Local aAreaSM0		:= SM0->(GetArea())
	Local dDt			:= ''
	Local cTmpCT1Fil	:= ""
	Local cTmpCT2Fil	:= ""
	Local cTmpCV3Fil	:= ""
	Local nContAux		:= 0
	Local cSql01		:= ""
	Local cTmpTri		:= "QRYCV3"
	Local aCposCV3		:= {}
	Local aIndex		:= {}

	Public lPrintZero	:= Iif(mv_par12 == 1,.T.,.F.)

	cSql01 := " SELECT CV3_RECDES,CV3_RECORI,CV3_TABORI,CV3_KEY  "
	cSql01 += " FROM "+ RetSqlName("CV3") + " CV3 "
	cSql01 += " WHERE CV3_DTSEQ BETWEEN '" + DTOS( mv_par01 ) + "' AND '" + DTOS ( mv_par02 ) + "' AND CV3.D_E_L_E_T_ ='' "
	cSql01 += " AND CV3_FILIAL  " + GetRngFil( aSelFil, "CV3", .T., @cTmpCV3Fil )

	AADD(aCposCV3,{ "CV3_RECORI", "C", TamSX3("CV3_RECORI")[1], TamSX3("CV3_RECORI")[2] })
	AADD(aCposCV3,{ "CV3_TABORI", "C", TamSX3("CV3_TABORI")[1], TamSX3("CV3_TABORI")[2] })
	AADD(aCposCV3,{ "CV3_RECDES", "C", TamSX3("CV3_RECDES")[1], TamSX3("CV3_RECDES")[2] })

	aIndex := {"CV3_RECDES", "CV3_TABORI", "CV3_RECORI"}

	oTmpTable := FWTemporaryTable():New(cTmpTri)
	oTmpTable:SetFields(aCposCV3)
	oTmpTable:AddIndex("I1", aIndex)
	oTmpTable:Create()

	SqlToTrb(cSql01, aCposCV3, cTmpTri)
	DBSelectArea(cTmpTri)
	(cTmpTri)->(DBGoTop())

	TMP := GetNextAlias()

	cFilCt1  := " CT1_FILIAL " + GetRngFil( aSelFil, "CT1", .T., @cTmpCT1Fil )
	cFilCt2  := " CT2_FILIAL " + GetRngFil( aSelFil, "CT2", .T., @cTmpCT2Fil )

	cQuery := " SELECT CT2_FILIAL"
	cQuery += "      , CT2_DATA"
	cQuery += "      , CT2_LOTE"
	cQuery += "      , CT2_SBLOTE"
	cQuery += "      , CT2_DOC"
	cQuery += "      , CT2_LINHA"
	cQuery += "      , CT2_DC"
	cQuery += "      , CT2_VALOR"
	cQuery += "      , CT2_DIACTB"
	cQuery += "      , CT2_SEGOFI"
	cQuery += "      , CT2_NODIA"
	cQuery += "      , CT2_ROTINA"
	cQuery += "      , CT1_CONTA"
	cQuery += "      , CT2_DEBITO"
	cQuery += "      , CT2_CREDIT"
	cQuery += "      , CT1_DESC01"
	cQuery += "      , CVL_CTBCLA"
	cQuery += "      , CVL_DESCR"
	cQuery += "      , CT2_HIST"
	cQuery += "      , CT2_MOEDLC"
	cQuery += "      , CT2.R_E_C_N_O_"
	cQuery += "   FROM " + RetSqlName('CT2') + " CT2"
	cQuery += "        JOIN " + RetSqlName('CT1') + " CT1 ON " + cFilCT1 + " AND ( CT1_CONTA = CT2.CT2_DEBITO OR  CT1_CONTA = CT2.CT2_CREDIT ) AND CT1.D_E_L_E_T_ = ' ' "
	cQuery += "   LEFT JOIN " + RetSqlName('CVL') + " CVL ON CVL.CVL_FILIAL = CT2.CT2_FILIAL AND CVL.CVL_COD = CT2.CT2_DIACTB"
	cQuery += "  WHERE " + cFilCT2
	cQuery += "    AND CT2_DATA BETWEEN '" + DTOS( mv_par01 ) + "' AND '" + DTOS ( mv_par02 ) + "' "
	cQuery += "    AND CT2_MOEDLC = '" + mv_par03 + "' "
	cQuery += "    AND CT2_TPSALD = '" + mv_par05 + "' "
	cQuery += "    AND CT2_VALOR <> 0 "
	cQuery += "    AND CT2.D_E_L_E_T_ = ' ' "
	cQuery += "  ORDER BY CT2_DATA "

	cQuery := ChangeQuery(cQuery)

	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), 'TMP', .T., .F. )

	DbSelectArea('TMP')

	TcSetField("TMP","CT2_DATA" ,"D")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao de Termo / Livro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do Case
		Case mv_par09 == 1 ; lImpLivro := .T. ; lImpTermos := .F.
		Case mv_par09 == 2 ; lImpLivro := .T. ; lImpTermos := .T.
		Case mv_par09 == 3 ; lImpLivro := .F. ; lImpTermos := .T.
	EndCase

	aSetOfBook := CTBSetOf(mv_par04)
	cPicture 	:= aSetOfBook[4]
	If Empty( cPicture ) .Or. cPicture == Nil
		cPicture := "@E " + TmContab(CT2->CT2_VALOR,aTamVal[1],nDecimais)
	Endif
	If AllTrim(Str(IIf(cPaisLoc <> "PER", MV_PAR19, MV_PAR18))) $ "1|3"
		For nK := 1 to Len(aSelFil)
			cFilAnt := aSelFil[nK]
			SM0->(DbSeek(cEmpAnt+cFilAnt))

			If lImpLivro
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//| titulo do relatorio  |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Titulo := OemToAnsi(STR0013) + DTOC(mv_par01) + OemToAnsi(STR0014) + DTOC(mv_par02) + OemToAnsi(STR0015) + cDescMoeda + CtbTitSaldo(mv_par05)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//| cabeçalho do relatorio  |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cPaisLoc == "PER" .and. FindFunction("CabRelPer")
					Titulo := STR0020	// ##'FORMATO 5.1: "LIBRO DIARIO"'
					oReport:SetCustomText( {|| (Pergunte("CTR118",.F.),CabRelPer( ,,,,,mv_par02,oReport:Title(),,,,,oReport,.T.,@lResetPag,@nPagIni,@nPagFim,@nReinicia,@m_pag,@nBloco,@nBlCount,@l1StQb,mv_par01,Titulo)) } )
				Else
					oReport:SetCustomText( {|| (Pergunte("CTR118",.F.),CtCGCCabTR(,,,,,mv_par02,Titulo,,,,,oReport,.T.,@lResetPag,@nPagIni,@nPagFim,@nReinicia,@m_pag,@nBloco,@nBlCount,@l1StQb)) } )
				EndIf

				oReport:SetMeter( RecCount() )

				oSection1:OnPrintLine( {|| CTR118Maxl( nMaxLin, @nLinReport, cPicture )} )

				oSection2:Cell("DOCTO"):SetBlock( { || TMP->CT2_SEGOFI})

				oSection2:Cell("DATA"):SetBlock( { || TMP->CT2_DATA } )
				oSection2:Cell("DESCOP"):SetBlock( { || (StrTran(StrTran(StrTran(TMP->CT2_HIST,"/"," "),"\"," "),"|"," ")) } )
				oSection2:Cell("CODLIBRO"):SetBlock( { || (TMP->CT2_DIACTB) })
				oSection2:Cell("CORREL"):SetBlock( { || ("M"+ TMP->CT2_LINHA) })
				oSection2:Cell("DOCUM"):SetBlock( { || (TMP->CT2_LOTE+TMP->CT2_SBLOTE+TMP->CT2_DOC) })
				oSection2:Cell("CONTA" ):SetBlock( { || EntidadeCTB(TMP->CT1_CONTA,0,0,nTamConta,.F.,cMascara,cSeparador,,,,,.F.) } )
				oSection2:Cell("DESC01"):SetBlock( { || TMP->CT1_DESC01 })
				oSection2:Cell("CVALDEB" ):SetBlock( { || ValorCTB( if( TMP->CT1_CONTA == TMP->CT2_DEBITO,TMP->CT2_VALOR , 0 ) ,,,aTamVal[1],nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.)})
				oSection2:Cell("CVALCRED"):SetBlock( { || ValorCTB( if( TMP->CT1_CONTA == TMP->CT2_CREDITO,TMP->CT2_VALOR ,0 ) ,,,aTamVal[1],nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.)})

				oSection1:Cell("DATA"):SetBlock( { || Iif( lFim, STR0016, Iif (lNovoDoc, STR0017 + DTOC(TMP->CT2_DATA)  , STR0018))})
				oSection1:Cell("CDEBITO"):SetBlock( { || Iif( lFim, ValorCTB( nGeralD,,,aTamVal[1],nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.), Iif(lNovoDoc, nil,;
				ValorCTB( nToDocD,,,aTamVal[1],nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.)))})

				oSection1:Cell("CCREDITO"):SetBlock( { || Iif( lFim, ValorCTB( nGeralC,,,aTamVal[1],nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.), Iif(lNovoDoc, nil,;
				ValorCTB( nToDocC,,,aTamVal[1],nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.)))})

				While TMP->(!Eof())
					dDt := TMP->CT2_DATA
					lNovoDoc := .T.
					nToDocC  := 0
					nToDocD  := 0
					nTransC  := 0
					nTransD  := 0

					oSection1:Init()
					oSection1:PrintLine()
					oSection1:Finish()

					oSection3:Init()   
					oSection3:PrintLine() 
					oSection3:Finish()
					oSection2:Init()

					While TMP->CT2_DATA == dDt
						If oReport:Cancel()
							Exit
						EndIf
						nContAux++
						lNovoDoc := .F.
						oSection2:PrintLine()
						oReport:IncMeter()

						If TMP->CT1_CONTA == TMP->CT2_DEBITO
							nToDocD += TMP->CT2_VALOR
							nTransD += TMP->CT2_VALOR
							nGeralD += TMP->CT2_VALOR
						EndIf

						If TMP->CT1_CONTA == TMP->CT2_CREDITO
							nToDocC += TMP->CT2_VALOR
							nTransC += TMP->CT2_VALOR
							nGeralC += TMP->CT2_VALOR
						EndIf
						TMP->(dbSkip())
					EndDo
					oSection2:Finish()
					oSection1:Init()
					oSection1:PrintLine()
					oSection1:Finish()
					nLinReport := nLinReport + 1
				EndDo

				lFim := .T.
				oSection1:Init()
				oSection1:PrintLine()
				oSection1:Finish()

			Endif
			oReport:EndPage()
		Next


		nGeralD := 0
		nGeralC	:= 0
		lFim := .F.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressão do Balancete Modelo 1     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par10 == 1
			If IIf(cPaisLoc <> "PER", MV_PAR17 == 1, MV_PAR16 == 1)
				Ctbr040R4()
			ElseIf	IIf(cPaisLoc <> "PER", MV_PAR17 == 2, MV_PAR16 == 2)
				Ctbr043R4()
			EndIf
			Pergunte( "CTR118" , .F. )
		EndIf

	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressão do Plano de Contas   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dDataIni := MV_PAR01
	dDataFim := MV_PAR02
	If MV_PAR11 == 1 .And. alltrim(STR(IIf(cPaisLoc <> "PER", MV_PAR19, MV_PAR18))) $ "1|3"
		Ctbr010R4( mv_par03 )	
		GerArqL1(AllTrim(IIf(cPaisLoc <> "PER", MV_PAR20, MV_PAR19)))	
	ElseIf MV_PAR11 == 1		
		Ctbr010R4( mv_par03 )	
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera arquivo TXT   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If alltrim(STR(IIf(cPaisLoc <> "PER", MV_PAR19, MV_PAR18))) $ "2|3"
		GerArq(AllTrim(IIf(cPaisLoc <> "PER", MV_PAR20, MV_PAR19)))
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao dos Termos  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lImpTermos
		oReport:HideHeader()
		oSection2:Hide()

		Pergunte( "CTR118", .F. )

		cArqAbert:=GetMv("MV_LDIARAB")
		cArqEncer:=GetMv("MV_LDIAREN")

		dbSelectArea("SM0")
		aVariaveis:={}

		For i:=1 to FCount()
			If FieldName(i)=="M0_CGC"
				AADD(aVariaveis,{FieldName(i),Transform(FieldGet(i),"@R 99.999.999/9999-99")})
			Else
				If FieldName(i)=="M0_NOME"
					Loop
				EndIf
				AADD(aVariaveis,{FieldName(i),FieldGet(i)})
			Endif
		Next

		dbSelectArea("SX1")
		dbSeek( padr( "CTR118" , Len( X1_GRUPO ) , ' ' ) + "01" )

		While ! Eof() .And. SX1->X1_GRUPO  == padr( "CTR118" , Len( X1_GRUPO ) , ' ' )
			AADD(aVariaveis,{Rtrim(Upper(X1_VAR01)),&(X1_VAR01)})
			dbSkip()
		End

		If AliasIndic( "CVB" )
			dbSelectArea( "CVB" )
			CVB->(dbSeek( xFilial( "CVB" ) ))
			For i:=1 to FCount()
				If FieldName(i)=="CVB_CGC"
					AADD(aVariaveis,{FieldName(i),Transform(FieldGet(i),"@R 99.999.999/9999-99")})
				ElseIf FieldName(i)=="CVB_CPF"
					AADD(aVariaveis,{FieldName(i),Transform(FieldGet(i),"@R 999.999.999-99")})
				Else
					AADD(aVariaveis,{FieldName(i),FieldGet(i)})
				Endif
			Next
		EndIf

		AADD(aVariaveis,{"M_DIA",StrZero(Day(dDataBase),2)})
		AADD(aVariaveis,{"M_MES",MesExtenso()})
		AADD(aVariaveis,{"M_ANO",StrZero(Year(dDataBase),4)})

		If !File(cArqAbert)
			aSavSet:=__SetSets()
			cArqAbert:=CFGX024(,STR0054) // Editor de Termos de Livros - "Diario Geral."
			__SetSets(aSavSet)
			Set(24,Set(24),.t.)
		Endif

		If !File(cArqEncer)
			aSavSet:=__SetSets()
			cArqEncer:=CFGX024(,STR0054) // Editor de Termos de Livros - "Diario Geral."
			__SetSets(aSavSet)
			Set(24,Set(24),.t.)
		Endif

		If cArqAbert#NIL
			oReport:EndPage()
			ImpTerm2(cArqAbert,aVariaveis,,,,oReport)
		Endif

		If cArqEncer#NIL
			oReport:EndPage()
			ImpTerm2(cArqEncer,aVariaveis,,,,oReport)
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| Cabeçalho do Relatorio     |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oReport:EndPage()
		oReport:ShowHeader()
		oSection2:Show()

	Endif

	cFilAnt := cFilOld
	RestArea(aAreaSM0)
	RestArea(aArea)
	TMP->(DbCloseArea())
	CtbTmpErase(cTmpCT1Fil)
	CtbTmpErase(cTmpCT2Fil)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |CTR118MaxL    ºAutor ³ Renato F. Campos º Data ³ 01/03/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Faz a quebra de pagina de acordo com o parametro passado   º±±
±±º          ³ no relatorio.                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPL1 - Numero maximo de linhas definido no relatorio      º±±
±±º          ³ EXPL2 - Contador de linhas impressas no relatorio          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ nil                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Diario Geral                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTR118MaxL(nMaxLin,nLinReport, cPicture )
	Local oSection1 	:= oReport:Section(1)
	Local oSection2 	:= oReport:Section(2)
	Local oSection3 	:= oReport:Section(3)

	Local nMaxLin1

	nMaxLin1 := nMaxLin

	If oSection1:Printing()
		nLinReport += 2
	Else
		nLinReport++
	Endif

	If nLinReport > nMaxLin1 - 2
		If nTransC > 0 .OR. nTransD > 0
			oSection3:Init()
			oSection3:Printline() 
			oSection3:Finish()
			oSection2:Init()
			oSection2:Printline()
			oSection2:Finish()

			oReport:EndPage()
			nLinReport := 11
			oSection3:Init()
			oSection3:Printline() 
			oSection3:Finish()
			oSection2:Init()
			oSection2:Printline()
			oSection2:Finish()
			oReport:Skipline()
		Else
			nLinReport := 9
			oReport:EndPage()
		EndIf
	Else
	EndIf

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTB118CabLºAutor  ³Felipe Cunha        ºFecha ³  25/06/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime o cabecalho padrao para os livros                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTB118CabL(oReport,titulo,dDataIni,dDataFim)
	Local aCabec	:= {}
	Local cChar		:= chr(160)  // caracter dummy para alinhamento do cabeçalho

	Default titulo		:= ""
	dDataIni	:= DTOC(mv_par01)
	dDataFim	:= DTOC(mv_par02)

	Aadd(aCabec,"__LOGOEMP__")
	Aadd(aCabec,cChar)
	Aadd(aCabec,titulo)
	Aadd(aCabec,OemToAnsi(STR0021) + cChar + DTOC(dDataIni) + OemToAnsi(STR0014) + DTOC(dDataFim)) //"Periodo: "
	Aadd(aCabec, OemToAnsi(STR0022) + cChar + Alltrim(SM0->M0_CGC)) //"RUC: "
	Aadd(aCabec,AllTrim( SM0->M0_NOMECOM ))
	Aadd(aCabec,Alltrim(RptFolha) + cChar + AllTrim(Transform(oReport:Page(),'999999')))
	Return(Aclone(aCabec))

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ImpEntCont³ Autor ³ Marcio Menon		    ³ Data ³ 16/10/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a impressao do código da Entidade Contabil, conforme   ³±±
±±³          ³a opção do parametro mv_par13.							  ³±±
±±³          ³						                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB         	                           				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpEntCont(cMascara, cSeparador , lDeb )
	Local cRet := ""

	DEFAULT cMascara   := GetMv("MV_MASCARA")
	DEFAULT cSeparador := ''

	If lDeb
		If !Empty(CT2->CT2_DEBITO)					/// Se a Conta a Debito estiver preenchida
			dbSelectArea("CT1")
			dbSetOrder(1)
			If MsSeek(xFilial("CT1")+CT2->CT2_DEBITO,.F.)	/// e existir no plano de contas
				If mv_par13 == 2							/// Impressao do Codigo Reduzido
					cRet := EntidadeCTB(CT1->CT1_RES,0 ,00,nTamConta,.F.,cMascara,cSeparador,,,,,.F.)
				ElseIf mv_par13 == 3 			 	/// Impressao do Codigo de Impressao (se o campo existir)
					cRet := EntidadeCTB(CT1->CT1_CODIMP,0,0,nTamConta,.F.,cMascara,cSeparador,,,,,.F.)
				Else										/// Impressao do Codigo Normal
					cRet := EntidadeCTB(CT2->CT2_DEBITO,0,0,nTamConta,.F.,cMascara,cSeparador,,,,,.F.)
				Endif
			Else
				cRet := EntidadeCTB(CT2->CT2_DEBITO,0,0,nTamConta,.F.,cMascara,cSeparador,,,,,.F.)
			Endif
		Endif
	Else
		If !Empty(CT2->CT2_CREDIT)
			dbSelectArea("CT1")
			dbSetOrder(1)
			If MsSeek(xFilial("CT1")+CT2->CT2_CREDIT,.F.)
				If mv_par13 == 2							/// Impressao do Codigo Reduzido
					cRet := EntidadeCTB(CT1->CT1_RES,0,0,nTamConta,.F.,cMascara,cSeparador,,,,,.F.)
				ElseIf mv_par13 == 3 						/// Impressao do Codigo de Impressao (se o campo existir)
					cRet := EntidadeCTB(CT1->CT1_CODIMP,0,0,nTamConta,.F.,cMascara,cSeparador,,,,,.F.)
				Else										/// Impressao do Codigo Normal
					cRet := EntidadeCTB(CT2->CT2_CREDIT,0,0,nTamConta,.F.,cMascara,cSeparador,,,,,.F.)
				Endif
			Else
				cRet := EntidadeCTB(CT2->CT2_CREDIT,0,0,nTamConta,.F.,cMascara,cSeparador,,,,,.F.)
			Endif
		Endif
	EndIf

	dbSelectArea("CT2")
Return cRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FCabR011  ³ Autor ³ Rodrigo M. Pontes     ³ Data | 30/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cabeçalho do relatorio.								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FCabR011(ExpC1,ExpN1)        				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Objeto tReport                                      ³±±
±±³          ³ExpN1 = Posição da coluna de impressão                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      |FisR011                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function FLinR011(olReport,nCol,nlTotReg,nReg,lRet)

	If nlTotReg <= nReg - 1
		olReport:SkipLine(1.2)
		If nlTotReg < nReg //- 1
			If lRet
				olReport:Box(olReport:Row()-005,olReport:Col()-0005,olReport:Row()-005,olReport:Col()+4850,)
			Endif
			olReport:Box(olReport:Row()-005	,olReport:Col()-0005,olReport:Row()+030,olReport:Col()-0005,)
			olReport:Box(olReport:Row()-005	,olReport:Col()+4850,olReport:Row()+030,olReport:Col()+4850,)
			olReport:Box(olReport:Row()-005	,olReport:Col()+0215,olReport:Row()+030,olReport:Col()+0215,)
			olReport:Box(olReport:Row()-005,olReport:Col()+0425,olReport:Row()+030,olReport:Col()+0425,)
			olReport:Box(olReport:Row()-005,olReport:Col()+0610,olReport:Row()+030,olReport:Col()+0610,)
			olReport:Box(olReport:Row()-005,olReport:Col()+0690,olReport:Row()+030,olReport:Col()+0690,)
			olReport:Box(olReport:Row()-005,olReport:Col()+1000,olReport:Row()+030,olReport:Col()+1000,)
			olReport:Box(olReport:Row()-005,olReport:Col()+1210,olReport:Row()+030,olReport:Col()+1210,)
			olReport:Box(olReport:Row()-005,olReport:Col()+1375,olReport:Row()+030,olReport:Col()+1375,)
			olReport:Box(olReport:Row()-005,olReport:Col()+1625,olReport:Row()+030,olReport:Col()+1625,)
			olReport:Box(olReport:Row()-005,olReport:Col()+2210,olReport:Row()+030,olReport:Col()+2210,)
			olReport:Box(olReport:Row()-005,olReport:Col()+2415,olReport:Row()+030,olReport:Col()+2415,)
			olReport:Box(olReport:Row()-005,olReport:Col()+2620,olReport:Row()+030,olReport:Col()+2620,)
			olReport:Box(olReport:Row()-005,olReport:Col()+2825,olReport:Row()+030,olReport:Col()+2825,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3040,olReport:Row()+030,olReport:Col()+3040,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3245,olReport:Row()+030,olReport:Col()+3245,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3465,olReport:Row()+030,olReport:Col()+3465,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3700,olReport:Row()+030,olReport:Col()+3700,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3940,olReport:Row()+030,olReport:Col()+3940,)
			olReport:Box(olReport:Row()-005,olReport:Col()+4120,olReport:Row()+030,olReport:Col()+4120,)
			olReport:Box(olReport:Row()-005,olReport:Col()+4295,olReport:Row()+030,olReport:Col()+4295,)
			olReport:Box(olReport:Row()-005,olReport:Col()+4400,olReport:Row()+030,olReport:Col()+4400,)
			olReport:Box(olReport:Row()-005,olReport:Col()+4500,olReport:Row()+030,olReport:Col()+4500,)
		Elseif nlTotReg == nReg - 1
			olReport:Box(olReport:Row()-005	,olReport:Col()-0005,olReport:Row()+030,olReport:Col()-0005,)
			olReport:Box(olReport:Row()-005	,olReport:Col()+0215,olReport:Row()+030,olReport:Col()+0215,)
			olReport:Box(olReport:Row()-005,olReport:Col()+0425,olReport:Row()+030,olReport:Col()+0425,)
			olReport:Box(olReport:Row()-005,olReport:Col()+0610,olReport:Row()+030,olReport:Col()+0610,)
			olReport:Box(olReport:Row()-005,olReport:Col()+0690,olReport:Row()+030,olReport:Col()+0690,)
			olReport:Box(olReport:Row()-005,olReport:Col()+1000,olReport:Row()+030,olReport:Col()+1000,)
			olReport:Box(olReport:Row()-005,olReport:Col()+1210,olReport:Row()+030,olReport:Col()+1210,)
			olReport:Box(olReport:Row()-005,olReport:Col()+1375,olReport:Row()+030,olReport:Col()+1375,)
			olReport:Box(olReport:Row()-005,olReport:Col()+1625,olReport:Row()+030,olReport:Col()+1625,)
			olReport:Box(olReport:Row()-005,olReport:Col()+2210,olReport:Row()+030,olReport:Col()+2210,)
			olReport:Box(olReport:Row()-005,olReport:Col()+2415,olReport:Row()+030,olReport:Col()+2415,)
			olReport:Box(olReport:Row()-005,olReport:Col()+2620,olReport:Row()+030,olReport:Col()+2620,)
			olReport:Box(olReport:Row()-005,olReport:Col()+2825,olReport:Row()+030,olReport:Col()+2825,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3040,olReport:Row()+030,olReport:Col()+3040,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3245,olReport:Row()+030,olReport:Col()+3245,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3465,olReport:Row()+030,olReport:Col()+3465,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3700,olReport:Row()+030,olReport:Col()+3700,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3940,olReport:Row()+030,olReport:Col()+3940,)
			olReport:Box(olReport:Row()-005,olReport:Col()+4120,olReport:Row()+030,olReport:Col()+4120,)
			olReport:Box(olReport:Row()-005,olReport:Col()+4295,olReport:Row()+030,olReport:Col()+4295,)
			olReport:Box(olReport:Row()-005,olReport:Col()+4400,olReport:Row()+030,olReport:Col()+4400,)
			olReport:Box(olReport:Row()-005,olReport:Col()+4500,olReport:Row()+030,olReport:Col()+4500,)
			olReport:Box(olReport:Row()-005	,olReport:Col()+4850,olReport:Row()+030,olReport:Col()+4850,)
		Endif
	Endif
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao     ³ GerArq   ³ Autor ³ Marivaldo           ³ Data ³ 23.04.2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao  ³ Gera o arquivo magnético do Diario contabil                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cDir - Diretorio de criacao do arquivo.                    ³±±
±±³            ³ cArq - Nome do arquivo com extensao do arquivo.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno    ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Fiscal Peru - Diario contabil - Arquivo Magnetico          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GerArq(cDir)

	Local nHdl		:= 0
	Local cLin		:= ""
	Local cSep		:= "|"
	Local cArq		:= ""
	Local cCredito	:= ""
	Local cDebito	:= ""
	Local nCont		:= 0
	Local cLetra	:= " "
	Local nContAux	:= 0 
	Local cSerNf	:= ""
	Local nT1		:= 1
	Local cHist		:= ""
	Local _lF2		:= .f.
	Local cEspSFP	:= ""
	Local cFilSYF	:= xFilial("SYF")
	Local cFilSFP	:= xFilial("SFP")
	
	Private _cF1F2Especie := ""
	Private ctipDoc := ""
	Private cSerieN :=""

	FOR nCont:=LEN(ALLTRIM(cDir)) TO 1 STEP -1
		IF SUBSTR(cDir,nCont,1)=='\'
			cDir:=Substr(cDir,1,nCont)
			EXIT
		ENDIF
	NEXT

	// Alteração realizada em 11/02/13 para atender OAS - Regiane
	//Nome do arquivo TXT conforme layout (7_2Nombres) - SUNAT
	cArq += "LE"                            // Fixo  'LE'
	cArq +=  AllTrim(SM0->M0_CGC)           // Ruc
	cArq +=  AllTrim(Str(Year(dDataIni)))   // Ano
	cArq +=  AllTrim(Strzero(Month(dDataIni),2))  // Mes
	cArq +=  "00"                            // Fixo '00'
	cArq += "050100"                         // Fixo '060100'
	cArq += "00"                             // Fixo '00'
	cArq += "1"

	If TMP->(!EOF())		
		cArq += "1"
	Else          
		cArq += "0"
	EndIf

	cArq += "1"
	cArq += "1"
	cArq += ".TXT" // Extensao

	nHdl := fCreate(cDir+UPPER(cArq),Nil,Nil,.F.)
	If nHdl <= 0
		ApMsgStop(STR0055) //"Ha ocurrido un error durante la generación del archivo. Intente nuevamente." 
	Else
		DBSELECTAREA('TMP')
		DBGOTOP()
		DBSelectArea("SYF")
		SYF->(DBSetOrder(1)) //YF_FILIAL+YF_MOEDA
		While ! TMP->(Eof())
			cDebito  :=TMP->CT2_DEBITO
			cCredito :=TMP->CT2_CREDITO
			IF TMP->CT2_VALOR > 0
				IF  cDebito==cCredito
					nContAux++

					cLetra:='D'
					cLin:=""
					//01 - Periodo
					cLin += SubStr(DTOS(dDataIni),1,6)+"00"
					cLin += cSep

					//02 - Num correlativo
					cLin += AllTrim(TMP->CT2_SEGOFI)
					cLin += cSep

					//03 - M+Num correlativo
					cLin += "M"+ TMP->CT2_LINHA
					cLin += cSep

					//04 - Codigo da conta contabil
					cLin += AllTrim(TMP->CT1_CONTA)
					cLin += cSep

					//05 - Código de la Unidad de Operación, de la Unidad Económica Administrativa, de la Unidad de Negocio, de la Unidad de Producción
					cLin += ""
					cLin += cSep

					//06 - Código del Centro de Costos, Centro de Utilidades o Centro de Inversión, de corresponder
					cLin += ""
					cLin += cSep

					//07 - Tipo de Moneda de origen (TABLA 4)											
					If SYF->(Dbseek(cFilSYF+(SuperGetMV("MV_SIMB"+AllTrim(STR(VAL(TMP->CT2_MOEDLC))))))) .And. !Empty(AllTrim(SYF->YF_ISO))			
						cLin += AllTrim(SYF->YF_ISO)
					EndIf
					cLin += cSep

					//08 - tipo de documento de identidad del emisor
					cLin += ""
					cLin += cSep

					//09 - numero de documento de identidad del emisor
					cLin += ""
					cLin += cSep

					//10 - Tipo de Comprobante de Pago o Documento asociada a la operación, de corresponder				
					cRecCT2 := ""
					cRecCT2 := ALLTRIM(STR(INT((TMP->R_E_C_N_O_))))

					nRecOri := int(val(CV3->CV3_RECORI))									  
					ctipDoc:="00"
					_lF2 := .f.
					cEspSFP := ""
					cSerieN := ""
					_cF1F2Especie := ""
					cDocSF2SF1 := ""
					DbSelectArea("QRYCV3")
					QRYCV3->(DbSetOrder(1))
					IF QRYCV3->(DbSeek(cRecCT2))
						dbSelectArea(QRYCV3->CV3_TABORI)  			
						nRecOri := int(val(QRYCV3->CV3_RECORI))
						If QRYCV3->CV3_TABORI $ "SD1|SD2|SF1|SF2"
							If QRYCV3->CV3_TABORI $ "SD1|SF1"
								If QRYCV3->CV3_TABORI == "SD1"
									SD1->(dbGoTo(nRecOri))
									SF1->(DBSELECTAREA("SF1"))
									SF1->(DBSETORDER(1))
									If SF1->(DBSEEK(SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA))
										nRecOri := SF1->(recno())
									Else
										nRecOri := 0
									EndIF
								EndIf
								
								SF1->(dbGoTo(nRecOri))
								If SF1->(Recno())==nRecOri
									ctipDoc:= SF1->F1_TPDOC
									_cF1F2Especie := SF1->F1_ESPECIE
									cDocSF2SF1 := SF1->F1_DOC				
									If !Empty(SF1->F1_YSERIE)	// Adicionado por SISTHEL para impresion de la serie 3 ( campo customizado )		   //
										cSerieN:= SF1->F1_YSERIE
									Else
										If EMPTY(SF1->F1_SERIE)	
											cSerieN:= SF1->F1_SERIE2
										Else
											cSerieN:= SF1->F1_SERIE	
										EndIf
									EndIf
								Else
									cSerieN:= ""	
								EndIf
							Else
								If QRYCV3->CV3_TABORI == "SD2"
									SD2->(dbGoTo(nRecOri))
									SF2->(DBSELECTAREA("SF2"))
									SF2->(DBSETORDER(1))
									If SF2->(DBSEEK(SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA))
										nRecOri := SF2->(recno())
									Else
										nRecOri := 0
									EndIF
								EndIf

								SF2->(dbGoTo(nRecOri))
								If SF2->(Recno())==nRecOri
									ctipDoc:= SF2->F2_TPDOC
									cDocSF2SF1 := SF2->F2_DOC
									If EMPTY(SF2->F2_SERIE)
										cSerieN:= SF2->F2_SERIE2
									Else
										cSerieN:= SF2->F2_SERIE
									EndIf

									_lF2 := .t.
									_cF1F2Especie := SF2->F2_ESPECIE

									SFP->(dbSetOrder(5))	//FP_FILIAL, FP_FILUSO, FP_SERIE, FP_ESPECIE
									If SFP->( dbSeek( cFilSFP+SF2->F2_FILIAL+cSerieN+cEspSFP ) )
										cSerieN := Iif (!Empty(SFP->FP_YSERIE),Alltrim(SFP->FP_YSERIE),iif(!Empty(SFP->FP_SERIE2),Alltrim(SFP->FP_SERIE2),Alltrim(SFP->FP_SERIE)))
									EndIf

								Else
									cSerieN:= ""
								EndIf
							EndIF
						EndIF			
					EndIF	

					If Alltrim(_cF1F2Especie)$"RTS/RCN/RTE/RCD/RET/RFD"
						cLin += "09"
						cTipDoc := "09"

					Else
						If _lF2
							If Len(cSerieN)>4
								cLin += "12"
							Else
								cLin += AllTrim(cTipDoc)
							EndIf
						Else
							cLin += AllTrim(cTipDoc)
						EndIf
					EndIf
					cLin += cSep

					//11 - Número de serie del comprobante de pago o documento asociada a la operación, de corresponder							
					cSerNf := Alltrim(cSerieN)	
					nT1:=Len(cSerNf)+1
					cTipDoc:=Alltrim(cTipDoc)
					cSerieNf:=cSerNf

					If !(cTipDoc $ "00|50|05")
						If Len(cSerNf)<=3
							cSerieNf := Replicate("0",4-Len(cSerieNf))+cSerieNf
						EndIf
					EndIf

					If cTipDoc == "00"														
						cLin += ""
					Else
						cLin += AllTrim(cSerieNf)
					EndIf
					cLin += cSep

					//12 - Número del comprobante de pago o documento asociada a la operación
					If (cTipDoc $ "01|03|04|05|06|07|08|09|11|12|13|14|15|16|17|18|19|20|21|23|24|25|26|27|28|29|30|31|32|33|34|35|36|37|40|41|43|44|45|48|49|55|56|87|88")

						If (Alltrim(_cF1F2Especie) $ "NF|NDP" .AND. QRYCV3->CV3_TABORI $ "SD1|SF1") .OR. (Alltrim(_cF1F2Especie) $ "NCP" .AND. QRYCV3->CV3_TABORI $ "SD2|SF2")
							cLin += Alltrim(cDocSF2SF1)
						Else
							If AllTrim(cTipDoc) $ "01|03|04|06|07|08|36|09"
								cLin += Right(AllTrim(cDocSF2SF1),8)
							elseIf AllTrim(cTipDoc) $ "12|13|14|15|16|17|18|19|21|24|26|27|28|29|30|32|37|43|44|45|49|87|88"
								cLin += Right(AllTrim(cDocSF2SF1),20)
							elseIf AllTrim(cTipDoc) $ "05|55|56|"
								cLin += Right(AllTrim(cDocSF2SF1),11)
							elseIf AllTrim(cTipDoc) $ "11"
								cLin += Right(AllTrim(cDocSF2SF1),15)
							elseIf AllTrim(cTipDoc) $ "23|25|34|35|48"
								cLin += Right(AllTrim(cDocSF2SF1),7)
							Else
								cLin += AllTrim(cDocSF2SF1)
							EndIF
						EndIF
					else
						cLin += iif(!empty(cDocSF2SF1),AllTrim(cDocSF2SF1),AllTrim(TMP->CT2_DOC))
					endIf
					
					cLin += cSep

					//13 - Fecha contable
					cLin += ""
					cLin += cSep

					//14 - Fecha de vencimiento
					cLin += ""
					cLin += cSep	

					//15  - Data da contabilizacao Fecha de la operación o emisión				
					cLin += SubStr(DTOC(TMP->CT2_DATA),1,6)+SubStr(DTOS(TMP->CT2_DATA),1,4)	
					cLin += cSep

					//16 - Historico. Glosa o descripción de la naturaleza de la operación registrada, de ser el caso.
					cHist := StrTran(StrTran(StrTran(AllTrim(TMP->CT2_HIST),"/"," "),"\"," "),"|"," ")

					If (EMPTY(_cF1F2Especie)) .AND. QRYCV3->CV3_TABORI $ "SD1|SF1|SD2|SF2" .AND. EMPTY(cDocSF2SF1) 
						cLin += "Doc Anulado" + AllTrim(cHist) 
					Else
						cLin += AllTrim(cHist) 
					EndIF

					cLin += cSep

					//17 - Glosa referencial, de ser el caso
					cLin += ""
					cLin += cSep

					//18  - Conta Debito
					cLin +=ALLTRIM(STR(TMP->CT2_VALOR,17,2))
					cLin += cSep

					//19 - Conta Credito
					cLin +='0.00'
					cLin += cSep

					//20 - Dato Estructurado: Código del libro, campo 1, campo 2 y campo 3 del Registro de Ventas e Ingresos o del Registro de Compras, 
					//separados con el carácter "&", de corresponder.
					cLin += ""
					cLin += cSep

					//21 - Indica el estado de la operación
					cLin += '1'
					cLin += cSep

					cLin += chr(13)+chr(10)
					fWrite(nHdl,cLin)
					cLin:=""

					cLetra:='H'
					cLin:=""
					//01 - Periodo
					cLin += SubStr(DTOS(TMP->CT2_DATA),1,6)+"00"
					cLin += cSep

					//02 - Num correlativo
					cLin += AllTrim(TMP->CT2_SEGOFI)
					cLin += cSep

					//03 - M+Num correlativo
					cLin += "M"+ TMP->CT2_LINHA
					cLin += cSep

					//04 - Codigo da conta contabil
					cLin += AllTrim(TMP->CT1_CONTA)
					cLin += cSep

					//05 - Código de la Unidad de Operación, de la Unidad Económica Administrativa, de la Unidad de Negocio, de la Unidad de Producción
					cLin += ""
					cLin += cSep

					//06 - Código del Centro de Costos, Centro de Utilidades o Centro de Inversión, de corresponder
					cLin += ""
					cLin += cSep

					//07 - Tipo de Moneda de origen (TABLA 4)											
					If SYF->(Dbseek(cFilSYF+(SuperGetMV("MV_SIMB"+AllTrim(STR(VAL(TMP->CT2_MOEDLC))))))) .And. !Empty(AllTrim(SYF->YF_ISO))			
						cLin += AllTrim(SYF->YF_ISO)
					EndIf
					cLin += cSep

					//08 - tipo de documento de identidad del emisor
					cLin += ""
					cLin += cSep

					//09 - numero de documento de identidad del emisor
					cLin += ""
					cLin += cSep

					//10 - Tipo de Comprobante de Pago o Documento asociada a la operación, de corresponder				
					cRecCT2 := ""
					cRecCT2 := ALLTRIM(STR(INT((TMP->R_E_C_N_O_))))

					ctipDoc:="00"
					_lF2 := .f.

					cSerieN := ""
					_cF1F2Especie := ""
					cDocSF2SF1 := ""
					DbSelectArea("QRYCV3")
					QRYCV3->(DbSetOrder(1))
					IF QRYCV3->(DbSeek(cRecCT2))
						dbSelectArea(QRYCV3->CV3_TABORI)  			
						nRecOri := int(val(QRYCV3->CV3_RECORI))
						If QRYCV3->CV3_TABORI $ "SD1|SD2|SF1|SF2"
							If QRYCV3->CV3_TABORI $ "SD1|SF1"
								If QRYCV3->CV3_TABORI == "SD1"
									SD1->(dbGoTo(nRecOri))
									SF1->(DBSELECTAREA("SF1"))
									SF1->(DBSETORDER(1))
									If SF1->(DBSEEK(SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA))
										nRecOri := SF1->(recno())
									Else
										nRecOri := 0
									EndIF
								EndIf
								
								SF1->(dbGoTo(nRecOri))
								If SF1->(Recno())==nRecOri
									ctipDoc:= SF1->F1_TPDOC
									_cF1F2Especie := SF1->F1_ESPECIE
									cDocSF2SF1 := SF1->F1_DOC				
									If !Empty(SF1->F1_YSERIE)	// Adicionado por SISTHEL para impresion de la serie 3 ( campo customizado )		   //
										cSerieN:= SF1->F1_YSERIE
									Else
										If EMPTY(SF1->F1_SERIE)	
											cSerieN:= SF1->F1_SERIE2
										Else
											cSerieN:= SF1->F1_SERIE	
										EndIf
									EndIf
								Else
									cSerieN:= ""	
								EndIf
							Else
								If QRYCV3->CV3_TABORI == "SD2"
									SD2->(dbGoTo(nRecOri))
									SF2->(DBSELECTAREA("SF2"))
									SF2->(DBSETORDER(1))
									If SF2->(DBSEEK(SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA))
										nRecOri := SF2->(recno())
									Else
										nRecOri := 0
									EndIF
								EndIf

								SF2->(dbGoTo(nRecOri))
								If SF2->(Recno())==nRecOri
									ctipDoc:= SF2->F2_TPDOC
									cDocSF2SF1 := SF2->F2_DOC
									If EMPTY(SF2->F2_SERIE)
										cSerieN:= SF2->F2_SERIE2
									Else
										cSerieN:= SF2->F2_SERIE
									EndIf

									_lF2 := .t.
									_cF1F2Especie := SF2->F2_ESPECIE

									SFP->(dbSetOrder(5))	//FP_FILIAL, FP_FILUSO, FP_SERIE, FP_ESPECIE
									If SFP->( dbSeek( cFilSFP+SF2->F2_FILIAL+cSerieN+cEspSFP ) )
										cSerieN := Iif (!Empty(SFP->FP_YSERIE),Alltrim(SFP->FP_YSERIE),iif(!Empty(SFP->FP_SERIE2),Alltrim(SFP->FP_SERIE2),Alltrim(SFP->FP_SERIE)))
									EndIf

								Else
									cSerieN:= ""
								EndIf
							EndIF
						EndIF			
					EndIF	

					If Alltrim(_cF1F2Especie)$"RTS/RCN/RTE/RCD/RET/RFD"
						cLin += "09"
						cTipDoc := "09"
					Else
						If _lF2
							If Len(cSerieN)>4
								cLin += "12"
							Else
								cLin += AllTrim(cTipDoc)
							EndIf
						Else
							cLin += AllTrim(cTipDoc)
						EndIf
					EndIf
					cLin += cSep

					//11 - Número de serie del comprobante de pago o documento asociada a la operación, de corresponder							
					cSerNf := Alltrim(cSerieN)	
					nT1:=Len(cSerNf)+1
					cTipDoc:=Alltrim(cTipDoc)	
					cSerieNf:=cSerNf

					If !(cTipDoc $ "50|05")
						If (Alltrim(_cF1F2Especie) $ "NF|NDC" .AND. QRYCV3->CV3_TABORI $ "SD2|SF2") .OR. (Alltrim(_cF1F2Especie) $ "NCC" .AND. QRYCV3->CV3_TABORI $ "SD1|SF1")
							If Len(cSerNf)<=3
								cSerieNf := Replicate("0",4-Len(cSerieNf))+cSerieNf
							EndIf
						EndIF
					EndIf

					If cTipDoc == "00"														
						cLin += ""
					Else
						cLin += AllTrim(cSerieNf)
					EndIf
					cLin += cSep

					//12 - Número del comprobante de pago o documento asociada a la operación
					If (cTipDoc $ "01|03|04|05|06|07|08|09|11|12|13|14|15|16|17|18|19|20|21|23|24|25|26|27|28|29|30|31|32|33|34|35|36|37|40|41|43|44|45|48|49|55|56|87|88")

						If (Alltrim(_cF1F2Especie) $ "NF|NDP" .AND. QRYCV3->CV3_TABORI $ "SD1|SF1") .OR. (Alltrim(_cF1F2Especie) $ "NCP" .AND. QRYCV3->CV3_TABORI $ "SD2|SF2")
							cLin += Alltrim(cDocSF2SF1)
						Else
							If AllTrim(cTipDoc) $ "01|03|04|06|07|08|36|09"
								cLin += Right(AllTrim(cDocSF2SF1),8)
							elseIf AllTrim(cTipDoc) $ "12|13|14|15|16|17|18|19|21|24|26|27|28|29|30|32|37|43|44|45|49|87|88"
								cLin += Right(AllTrim(cDocSF2SF1),20)
							elseIf AllTrim(cTipDoc) $ "05|55|56|"
								cLin += Right(AllTrim(cDocSF2SF1),11)
							elseIf AllTrim(cTipDoc) $ "11"
								cLin += Right(AllTrim(cDocSF2SF1),15)
							elseIf AllTrim(cTipDoc) $ "23|25|34|35|48"
								cLin += Right(AllTrim(cDocSF2SF1),7)
							Else
								cLin += AllTrim(cDocSF2SF1)
							EndIF
						EndIF
					else
						cLin += iif(!empty(cDocSF2SF1),AllTrim(cDocSF2SF1),AllTrim(TMP->CT2_DOC))
					endIf

					cLin += cSep

					//13 - Fecha contable
					cLin += ""
					cLin += cSep

					//14 - Fecha de vencimiento
					cLin += ""
					cLin += cSep	

					//15  - Data da contabilizacao Fecha de la operación o emisión
					cLin += SubStr(DTOC(TMP->CT2_DATA),1,6)+SubStr(DTOS(TMP->CT2_DATA),1,4)
					cLin += cSep

					//16 - Historico. Glosa o descripción de la naturaleza de la operación registrada, de ser el caso.
					cHist := StrTran(StrTran(StrTran(AllTrim(TMP->CT2_HIST),"/"," "),"\"," "),"|"," ") 

					If ( EMPTY(_cF1F2Especie)) .AND. QRYCV3->CV3_TABORI $ "SD1|SF1|SD2|SF2" .AND. EMPTY(cDocSF2SF1) 
						cLin += STR0056 + AllTrim(cHist) //"Doc Anulado"
					Else
						cLin += AllTrim(cHist) 
					EndIF

					cLin += cSep

					//17 - Glosa referencial, de ser el caso
					cLin += ""
					cLin += cSep

					//18  - Conta Debito
					cLin +='0.00'
					cLin += cSep

					//19 - Conta Credito
					cLin +=ALLTRIM(STR(TMP->CT2_VALOR,17,2))
					cLin += cSep

					//20 - Dato Estructurado: Código del libro, campo 1, campo 2 y campo 3 del Registro de Ventas e Ingresos o del Registro de Compras, 
					//separados con el carácter "&", de corresponder.				
					cLin += ""
					cLin += cSep

					//21 - Indica el estado de la operación
					cLin += '1'
					cLin += cSep

					cLin += chr(13)+chr(10)
					fWrite(nHdl,cLin)
					cLin:=""

				ELSE
					nContAux++

					cLetra :=IIF( TMP->CT1_CONTA == cDebito,'D','H')
					cLin:=""
					//01 - Periodo
					cLin += SubStr(DTOS(TMP->CT2_DATA),1,6)+"00"
					cLin += cSep

					//02 - Num correlativo
					cLin += AllTrim(TMP->CT2_SEGOFI)
					cLin += cSep

					//03 - M+Num correlativo
					cLin += "M"+ TMP->CT2_LINHA
					cLin += cSep

					//04 - Codigo da conta contabil
					cLin += AllTrim(TMP->CT1_CONTA)
					cLin += cSep

					//05 - Código de la Unidad de Operación, de la Unidad Económica Administrativa, de la Unidad de Negocio, de la Unidad de Producción
					cLin += ""
					cLin += cSep

					//06 - Código del Centro de Costos, Centro de Utilidades o Centro de Inversión, de corresponder
					cLin += ""
					cLin += cSep

					//07 - Tipo de Moneda de origen (TABLA 4)											
					If SYF->(Dbseek(cFilSYF+(SuperGetMV("MV_SIMB"+AllTrim(STR(VAL(TMP->CT2_MOEDLC))))))) .And. !Empty(AllTrim(SYF->YF_ISO))			
						cLin += AllTrim(SYF->YF_ISO)
					EndIf					   				       
					cLin += cSep 					

					//08 - tipo de documento de identidad del emisor
					cLin += ""
					cLin += cSep

					//09 - numero de documento de identidad del emisor
					cLin += ""
					cLin += cSep

					//10 - Tipo de Comprobante de Pago o Documento asociada a la operación, de corresponder				
					cRecCT2 := ""
					cRecCT2 := ALLTRIM(STR(INT((TMP->R_E_C_N_O_))))

					ctipDoc:="00"
					_lF2 := .f.
					cEspSFP := ""
					cSerieN := ""
					_cF1F2Especie := ""
					cDocSF2SF1 := ""
					DbSelectArea("QRYCV3")
					QRYCV3->(DbSetOrder(1))
					IF QRYCV3->(DbSeek(cRecCT2))
						dbSelectArea(QRYCV3->CV3_TABORI)  			
						nRecOri := int(val(QRYCV3->CV3_RECORI))
						If QRYCV3->CV3_TABORI $ "SD1|SD2|SF1|SF2"
							If QRYCV3->CV3_TABORI $ "SD1|SF1"

								If QRYCV3->CV3_TABORI == "SD1"
									SD1->(dbGoTo(nRecOri))
									SF1->(DBSELECTAREA("SF1"))
									SF1->(DBSETORDER(1))
									If SF1->(DBSEEK(SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA))
										nRecOri := SF1->(recno())
									Else
										nRecOri := 0
									EndIF
								EndIf

								SF1->(dbGoTo(nRecOri)) 
								If SF1->(Recno())==nRecOri 
									SF1->(DBSELECTAREA("SF1"))
									SF1->(DBSETORDER(1))
									If SF1->(DBSEEK(SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA))

										ctipDoc:= SF1->F1_TPDOC
										_cF1F2Especie := SF1->F1_ESPECIE
										cDocSF2SF1 := SF1->F1_DOC				
										If !Empty(SF1->F1_YSERIE)	// Adicionado por SISTHEL para impresion de la serie 3 ( campo customizado )		   //
											cSerieN:= SF1->F1_YSERIE
										Else
											If EMPTY(SF1->F1_SERIE)	
												cSerieN:= SF1->F1_SERIE2
											Else
												cSerieN:= SF1->F1_SERIE	
											EndIf
										EndIf
									EndIf
								Else
									cSerieN:= ""	
								EndIf
							Else
								If QRYCV3->CV3_TABORI == "SD2"
									SD2->(dbGoTo(nRecOri))
									SF2->(DBSELECTAREA("SF2"))
									SF2->(DBSETORDER(1))
									If SF2->(DBSEEK(SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA))
										nRecOri := SF2->(recno())
									Else
										nRecOri := 0
									EndIF
								EndIf

								SF2->(dbGoTo(nRecOri))
								If SF2->(Recno())==nRecOri
									ctipDoc:= SF2->F2_TPDOC
									cDocSF2SF1 := SF2->F2_DOC
									If EMPTY(SF2->F2_SERIE)
										cSerieN:= SF2->F2_SERIE2
									Else
										cSerieN:= SF2->F2_SERIE
									EndIf

									_lF2 := .t.
									_cF1F2Especie := SF2->F2_ESPECIE

									SFP->(dbSetOrder(5))	//FP_FILIAL, FP_FILUSO, FP_SERIE, FP_ESPECIE
									If SFP->( dbSeek( cFilSFP+SF2->F2_FILIAL+cSerieN+cEspSFP ) )
										cSerieN := Iif (!Empty(SFP->FP_YSERIE),Alltrim(SFP->FP_YSERIE),iif(!Empty(SFP->FP_SERIE2),Alltrim(SFP->FP_SERIE2),Alltrim(SFP->FP_SERIE)))
									EndIf

								Else
									cSerieN:= ""
								EndIf
							EndIF
						EndIF			
					EndIF	

					If Alltrim(_cF1F2Especie)$"RTS/RCN/RTE/RCD/RET/RFD"
						cLin += "09"
						cTipDoc := "09"
					Else
						If _lF2
							If Len(cSerieN)>4
								cLin += "12"
							Else
								cLin += AllTrim(cTipDoc)
							EndIf
						Else
							cLin += AllTrim(cTipDoc)
						EndIf
					EndIf
					cLin += cSep

					//11 - Número de serie del comprobante de pago o documento asociada a la operación, de corresponder							
					cSerNf := Alltrim(cSerieN)	
					nT1:=Len(cSerNf)+1
					cTipDoc:=Alltrim(cTipDoc)	
					cSerieNf:=cSerNf

					If !(cTipDoc $ "50|05")
						If cTipDoc == "09" .OR. (Alltrim(_cF1F2Especie) $ "NF|NDC|NCP" .AND. QRYCV3->CV3_TABORI $ "SD2|SF2") .OR. (Alltrim(_cF1F2Especie) $ "NCC|NF|NDP" .AND. QRYCV3->CV3_TABORI $ "SD1|SF1")
							If Len(cSerieNf)<=3
								cSerieNf := Replicate("0",4-Len(cSerieNf))+cSerieNf
							EndIf
						EndIf
					EndIf

					If cTipDoc == "00"														
						cLin += ""
					Else
						cLin += AllTrim(cSerieNf)
					EndIf
					cLin += cSep

					//12 - Número del comprobante de pago o documento asociada a la operación
					If (cTipDoc $ "01|03|04|05|06|07|08|09|11|12|13|14|15|16|17|18|19|20|21|23|24|25|26|27|28|29|30|31|32|33|34|35|36|37|40|41|43|44|45|48|49|55|56|87|88")

						If (Alltrim(_cF1F2Especie) $ "NF|NDP" .AND. QRYCV3->CV3_TABORI $ "SD1|SF1") .OR. (Alltrim(_cF1F2Especie) $ "NCP" .AND. QRYCV3->CV3_TABORI $ "SD2|SF2")
							cLin += Alltrim(cDocSF2SF1)
						Else
							If AllTrim(cTipDoc) $ "01|03|04|06|07|08|36|09"
								cLin += Right(AllTrim(cDocSF2SF1),8)
							elseIf AllTrim(cTipDoc) $ "12|13|14|15|16|17|18|19|21|24|26|27|28|29|30|32|37|43|44|45|49|87|88"
								cLin += Right(AllTrim(cDocSF2SF1),20)
							elseIf AllTrim(cTipDoc) $ "05|55|56|"
								cLin += Right(AllTrim(cDocSF2SF1),11)
							elseIf AllTrim(cTipDoc) $ "11"
								cLin += Right(AllTrim(cDocSF2SF1),15)
							elseIf AllTrim(cTipDoc) $ "23|25|34|35|48"
								cLin += Right(AllTrim(cDocSF2SF1),7)
							Else
								cLin += AllTrim(cDocSF2SF1)
							EndIF
						EndIF
					else
						cLin += iif(!empty(cDocSF2SF1),AllTrim(cDocSF2SF1),AllTrim(TMP->CT2_DOC))
					endIf

					cLin += cSep

					//13 - Fecha contable
					cLin += ""
					cLin += cSep

					//14 - Fecha de vencimiento
					cLin += ""
					cLin += cSep	

					//15  - Data da contabilizacao Fecha de la operación o emisión
					cLin += SubStr(DTOC(TMP->CT2_DATA),1,6)+SubStr(DTOS(TMP->CT2_DATA),1,4)
					cLin += cSep

					//16 - Historico. Glosa o descripción de la naturaleza de la operación registrada, de ser el caso.
					cHist := StrTran(StrTran(StrTran(AllTrim(TMP->CT2_HIST),"/"," "),"\"," "),"|"," ") 

					If (EMPTY(_cF1F2Especie)) .AND. QRYCV3->CV3_TABORI $ "SD1|SF1|SD2|SF2" .AND. EMPTY(cDocSF2SF1) 
						cLin += STR0056 + AllTrim(cHist) //"Doc Anulado"
					Else
						cLin += AllTrim(cHist) 
					EndIF

					cLin += cSep

					//17 - Glosa referencial, de ser el caso
					cLin += ""
					cLin += cSep

					//18  - Conta Debito
					cLin +=IIF( TMP->CT1_CONTA == cDebito,ALLTRIM(STR(TMP->CT2_VALOR,17,2)) ,'0.00' )
					cLin += cSep

					//19 - Conta Credito
					cLin +=IIF( TMP->CT1_CONTA == cCredito,ALLTRIM(STR(TMP->CT2_VALOR,17,2)) , '0.00'  )
					cLin += cSep

					//20 - Dato Estructurado: Código del libro, campo 1, campo 2 y campo 3 del Registro de Ventas e Ingresos o del Registro de Compras, 
					//separados con el carácter "&", de corresponder.
					cLin += ""
					cLin += cSep

					//21 - Indica el estado de la operación
					cLin += '1'
					cLin += cSep

					cLin += chr(13)+chr(10)
					IF TMP->CT2_VALOR>0
						fWrite(nHdl,cLin)
					Endif
					cLin:=""
				ENDIF
			ENDIF
			TMP->(dbSkip())
		EndDo
		fClose(nHdl)
	EndIf

Return Nil

/*/
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao     ³ GerArqL1 ³ Autor ³                     ³ Data ³ 07.03.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao  ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cDir - Diretorio de criacao do arquivo.                    ³±±
±±³            ³ cArqL1 - Nome do arquivo com extensao do arquivo.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno    ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Fiscal Peru - Livro Diario 5.3 detalhe plano de contas     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
/*/
Static Function GerArqL1(cDir)

	Local nHdl    := 0
	Local cLin    := ""
	Local cSep    := "|"
	Local cArq    := ""
	Local nCont   := 0
	Local cTMPFil

	cArq += "LE"                            // Fixo  'LE'
	cArq +=  AllTrim(SM0->M0_CGC)           // Ruc
	cArq +=  AllTrim(Str(Year(dDataFim)))   // Ano
	cArq +=  AllTrim(Strzero(Month(dDataFim),2))  // Mes
	cArq +=  "00"                            // Fixo '00'
	cArq += "050300"                         // Fixo '050300'
	cArq += "00"                             // Fixo '00'
	cArq += "1"
	If TMP->(!EOF())		
		cArq += "1"
	Else          
		cArq += "0"
	EndIf
	cArq += "1"
	cArq += "1"
	cArq += ".TXT" // Extensao

	FOR nCont:=LEN(AllTrim(cDir)) TO 1 STEP -1
		IF SUBSTR(cDir,nCont,1)=='\' 
			cDir:=Substr(cDir,1,nCont)
			EXIT
		ENDIF   
	NEXT 

	Pergunte("CTR010",.F.) // utilizando pergunte da rotina ctbr010
	nHdl := fCreate(cDir+cArq)
	If nHdl <= 0
		ApMsgStop(STR0055) //"Ha ocurrido un error durante la generación del archivo. Intente nuevamente." 
	Else

		TMP1 := GetNextAlias()

		cFilCt1  := " CT1_FILIAL " + GetRngFil( aSelFil, "CT1", .T., @cTMPFil )

		cQuery := " SELECT CT1_FILIAL"
		cQuery += "       , CT1_CONTA"
		cQuery += "       , CT1_DESC01"
		cQuery += "   FROM " + RetSqlName('CT1') + " CT1"
		cQuery += "  WHERE " + cFilCT1
		cQuery += "		AND CT1_CONTA  >= '" + mv_par01 + "'"
		cQuery += "     AND CT1_CONTA  <= '" + mv_par02 + "'"
		If cPaisLoc <> "PER"
			If mv_par03 == 2
				cQuery += "		AND CT1_NCUSTO = 0"
			EndIf
		EndIf
		cQuery += "		AND CT1_CLASSE = '2'" 
		If mv_par07 == 2
			cQuery += "		AND CT1_BLOQ = '2'" 
		EndIf
		cQuery += "		AND CT1.D_E_L_E_T_ = ' ' "
		cQuery += "  ORDER BY CT1_CONTA "

		ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), 'TMP1', .T., .F. )  
		DbSelectArea('TMP1')

		dbSelectArea("TMP1")
		TMP1 ->(dbGoTop())
		Do While TMP1->(!EOF())

			cLin:=""	
			//01 - Periodo
			cLin += SubStr(DTOS(dDataFim),1,8)
			cLin += cSep

			//02 - Código de la Cuenta Contable desagregada hasta el nivel máximo de dígitos utilizado
			cLin += AllTrim(TMP1->CT1_CONTA)
			cLin += cSep

			//03 - Descripción de la Cuenta Contable desagregada al nivel máximo de dígitos utilizado
			cLin += AllTrim(TMP1->CT1_DESC01)
			cLin += cSep

			//04 - Código del Plan de Cuentas utilizado por el deudor tributario - TABELA 17					
			cLin += SuperGetMv("MV_PLANREF",,'01')
			cLin += cSep

			//05 - Descripción del Plan de Cuentas utilizado por el deudor tributario - TABELA17
			If AllTrim(SuperGetMv("MV_PLANREF")) $ "01" 
				cLin += STR0057 + STR0058 //"PLAN CONTABLE GENERAL " - "EMPRESARIAL"
			ElseIf AllTrim(SuperGetMv("MV_PLANREF")) $ "02" 
				cLin += STR0057 + STR0058 // "PLAN CONTABLE GENERAL " - "REVISADO"
			ElseIf AllTrim(SuperGetMv("MV_PLANREF")) $ "03" 
				cLin += STR0060 + STR0061 //"PLAN DE CUENTAS PARA " - "EMPRESAS DEL SISTEMA FINANCIERO" 
			ElseIf AllTrim(SuperGetMv("MV_PLANREF")) $ "04" 
				cLin += STR0060 + STR0062 //"PLAN DE CUENTAS PARA " - "ENTIDADES PRESTADORAS DE SALUD"
			ElseIf AllTrim(SuperGetMv("MV_PLANREF")) $ "05" 
				cLin += STR0060 + STR0063 //"PLAN DE CUENTAS PARA " - "EMPRESAS DEL SISTEMA ASEGURADOR"	          
			ElseIf AllTrim(SuperGetMv("MV_PLANREF")) $ "06" 
				cLin += STR0064 //"PLAN DE CUENTAS, ADMIN. PRIVADAS DE FONDOS DE PENSIONES"		          		    
			ElseIf AllTrim(SuperGetMv("MV_PLANREF")) $ "07" 
				cLin += STR0065 //"PLAN CONTABLE GUBERNAMENTAL"      	          		         		          		          	      
			ElseIf AllTrim(SuperGetMv("MV_PLANREF")) $ "99"
				cLin += STR0066 //"OTROS"
			Else 	
				cLin += STR0066 //"OTROS"
			EndIf	          					   
			cLin += cSep 			

			//06 - Código de la Cuenta Contable Corporativa desagregada hasta el nivel máximo de dígitos utilizadoo
			cLin += ""
			cLin += cSep	

			//07 - Descripción de la Cuenta Contable Corporativa desagregada al nivel máximo de dígitos utilizado
			cLin += ""
			cLin += cSep	

			//08 - Indica el estado de la operación
			If dDataFim >= dDataIni
				cLin += '1'
			Else
				cLin += '9'
			EndIf	
			cLin += cSep

			cLin += chr(13)+chr(10)

			fWrite(nHdl,cLin)
			TMP1->(dbSkip())
		EndDo
		fClose(nHdl)
		Pergunte("CTR118",.F.) // Devolve pergunte Original
	EndIf	

	TMP1->(DbCloseArea()) 
	CtbTmpErase(cTMPFil)

Return Nil