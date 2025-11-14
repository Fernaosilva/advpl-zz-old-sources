#INCLUDE "PROTHEUS.CH"
#INCLUDE "MATR263.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATR263  ³ Autor ³ Bruno Schmidt			³ Data ³ 07/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Registro de Inventario Permanente Valorizado.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³Data    ³ BOPS     ³ Motivo da Alteracao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Jonathan Glz³20/07/15³PCREQ-4256³Se elimina la funcion AjustaSX1() y   ³±±
±±³            ³        ³          ³MTR263CUnf() que hacen modificaciones ³±±
±±³            ³        ³          ³a SX1 por motivo adecuacion a fuentes ³±±
±±³            ³        ³          ³a nuevas estructuras SX para v12.     ³±±
±±³Alf. Medrano³19/11/15³PCREQ-4263³ se realiza merge 12.1.8              ³±±
±±³  Marco A.  ³16/12/16³SERINN001 ³Se aplican los cambios de Ctree en los³±±
±±³            ³        ³-127      ³CriaTrab que crean tablas temporales  ³±±
±±³            ³        ³          ³fisicas. (PER)                        ³±±
±±³Marco A. Glz³08/02/18³DMINA-654 ³Se realizan modificaciones para la    ³±±
±±³            ³        ³          ³correcta impresion de Archivo/Reporte ³±±
±±³            ³        ³          ³Inventario Valorizado. (PER)          ³±±
±±³Oscar Garcia³21/05/18³DMINA-2802³Se eliminan #IFNDEF TOP, #IFNDEF TOP  ³±±
±±³            ³        ³          ³y CriaTrab() por SONARQUBE.           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATR263()

	Local oReport	:= Nil
	Local lImpR4	:= FindFunction("TRepInUse") .And. TRepInUse()

	Private titulo		:= STR0001
	Private nomeprog	:= STR0005
	Private nInd		:= 0
	
	//Determina o uso dos campos _SERIE2 para o Peru
	Private lSerie2 := GetNewPar("MV_LSERIE2",.F.)
	
	If lImpR4
		oReport := ReportDef()
		If Valtype( oReport ) == 'O'
			If ! Empty( oReport:uParam )
				Pergunte( oReport:uParam, .F. )
			EndIf
			oReport:PrintDialog()
		Endif
	Endif

	oReport := Nil

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³Bruno Schmidt		    ³ Data ³ 07/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatorio                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

	Local aOrdem		:= {}
	Local cTamD1Doc		:= TamSX3('D1_DOC')[1]
	Local cPicD1Qt		:= PesqPict("SD1", "D1_QUANT", 18)
	Local cTamD1Qt		:= TamSX3('D1_QUANT')[1]
	Local cPicD1Cust	:= PesqPict("SD1", "D1_CUSTO", 18)
	Local cTamD1Cust	:= TamSX3('D1_CUSTO')[1]
	Local cPicD2Qt		:= PesqPict("SD2", "D2_QUANT", 18)
	Local cTamD2Qt		:= TamSX3('D2_QUANT')[1]
	Local cPicD2Cust	:= PesqPict("SD2", "D2_CUSTO1", 18)
	Local cTamD2Cust	:= TamSX3('D2_CUSTO1')[1]
	Local cPicB2Qt		:= PesqPictQt("B2_QATU", 18)
	Local oSection1		:= Nil
	Local oSection2		:= Nil
	Local oSection3		:= Nil
	Local oReport		:= Nil 
	Local oCell			:= Nil
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se utiliza custo unificado por Empresa/Filial       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local lCusUnif := IIf(FindFunction("A330CusFil"), A330CusFil(), GetMV("MV_CUSFIL", .F.))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criacao do componente de impressao                                      ³
	//³                                                                        ³
	//³TReport():New                                                           ³
	//³ExpC1 : Nome do relatorio                                               ³
	//³ExpC2 : Titulo                                                          ³
	//³ExpC3 : Pergunte                                                        ³
	//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
	//³ExpC5 : Descricao                                                       ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport := TReport():New("MATR263",SubStr(STR0001,1,94),"MTR263",{|oReport| IIf(IIf(Empty(MV_PAR15),.T.,Len(Alltrim(MV_PAR15)) >= 4 .And. Len(Alltrim(MV_PAR15)) < 8) ,ReportPrint(oReport),VerPerg())}, "")// "Formato 13.1: Registro de inventario permanente valorizado – Detalle del inventario valorizado" - validação 4 digitos na pergunta estabelecimento
	oReport:SetLandscape()    
	oReport:SetTotalInLine(.F.)
	oReport:lFooterVisible := .F.	// Não imprime rodapé do protheus

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                     ³
	//³ mv_par01         // Do produto                           ³
	//³ mv_par02         // Ate o produto                        ³
	//³ mv_par03         // Do tipo                              ³
	//³ mv_par04         // Ate o tipo                           ³
	//³ mv_par05         // Da data                              ³
	//³ mv_par06         // Ate a data                           ³
	//³ mv_par07         // Qual Local (almoxarifado)            ³
	//³ mv_par08         // Do  Grupo                            ³
	//³ mv_par09         // Ate o Grupo                          ³
	//³ mv_par10         // Qual moeda imprimir ( 1 a 5 )        ³
	//³ mv_par11         // Qual Custo ? ( Medio / Reposicao )   ³
	//³ mv_par12         // Seq.de Impresao (Digitacao /Calculo )³
	//³ mv_par13         // Metodo de Avaliacao 		         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	Pergunte("MTR263", .F.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definicao da Sessao 1 - Dados do Produto                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSection1 := TRSection():New(oReport, STR0063, {"SB1", "SB2"}) //"Cabecalio"
	oSection1 :SetTotalInLine(.F.)
	oSection1 :SetReadOnly()
	oSection1 :SetLineStyle()
	oSection1 :SetHeaderPage()
	oSection1 :NCOLS := 1

	TRCell():New(oSection1,"CODIGO"	, "   ", STR0071			, /*Picture*/, TAMSX3("B1_COD")[1]	, /*lPixel*/, /*{|| code-block de impressao }*/)	// "CODIGO DE EXISTENCIA"
	TRCell():New(oSection1,"TIPO"	, "   ", STR0058 + STR0028	, /*Picture*/, 30					, /*lPixel*/, /*{|| code-block de impressao }*/)	// "TIPO"  " (TABLA 5)"
	TRCell():New(oSection1,"DESC"	, "   ", STR0072			, /*Picture*/, TAMSX3("B1_DESC")[1]	, /*lPixel*/, /*{|| code-block de impressao }*/)	// "DESCRIPCION"
	TRCell():New(oSection1,"CODUN"	, "   ", STR0073			, /*Picture*/, 30					, /*lPixel*/, /*{|| code-block de impressao }*/)	// "CODIGO DE LA UNIDAD DE MEDIDA (TABLA 6)"
	TRCell():New(oSection1,"METVAL" , "   ", STR0016 			, /*Picture*/, 30,   				, /*lPixel*/, /*{|| code-block de impressao }*/)	// "Método de Valuación
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definicao da Sessao 2 - Cont. dos dados do Produto           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSection2 := TRSection():New(oSection1, STR0064, {"SB1", "SB2"}) //"Produtos (Parte 2)"
	oSection2 :SetTotalInLine(.F.)
	oSection2 :SetReadOnly()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definicao da Sessao 3 - Movimentos                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSection3 := TRSection():New(oSection2, STR0065,{"SD1", "SD2", "SD3"}) //"Movimentação dos Produtos"
	oSection3 :SetTotalInLine(.F.)
	oSection3 :SetTotalText(STR0021) //"T O T A I S  :"
	oSection3 :SetReadOnly()
	
	oSection3 :NCOLS:=1 
	TRCell():New(oSection1," "	,"",SPACE(80),/*Picture*/,80,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1," "	,"",SPACE(80),/*Picture*/,80,/*lPixel*/,/*{|| code-block de impressao }*/) 
	TRCell():New(oSection1," "	,"",Replicate("_",50),/*Picture*/,80,/*lPixel*/,/*{|| code-block de impressao }*/) 
	TRCell():New(oSection1," "	,"",STR0082 + CRLF + STR0083 + CRLF + Replicate("_",50),/*Picture*/,80,/*lPixel*/,/*{|| code-block de impressao }*/) //"DOCUMENTO DE TRASLADO, COMPROBANTE DE PAGO,       :" - "DOCUMENTO INTERNO O SIMILAR                       :"
	oSection3 :NCOLS:=0
	
	TRCell():New(oSection3,"dDtMov"		, "   ", STR0040				,/*Picture*/,13         ,/*lPixel*/,/*{|| code-block de impressao }*/)	//"FECHA"
	TRCell():New(oSection3,"Tipo"		, "   ", STR0058+CRLF+STR0029	,"@!"	,8			,/*lPixel*/,/*{|| code-block de impressao }*/)  // "TIPO" "(TAB.10)"
	TRCell():New(oSection3,"cCF"		, "   ", STR0042				,"@!"		,4/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  // "C.F"
	TRCell():New(oSection3,"SERIE"		, "   ", STR0074				,"@!"		,20			,/*lPixel*/,/*{|| code-block de impressao }*/)	// "SERIE"
	TRCell():New(oSection3,"cDoc"		, "   ", STR0043+CRLF+STR0044,"@!"		,cTamD1Doc	,/*lPixel*/,/*{|| code-block de impressao }*/)	//"DOCUMENTO" "NUMERO"
	TRCell():New(oSection3,"cTraco1"	, "   ", "|"+CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
	TRCell():New(oSection3,"TpOper"		, "   ", STR0041+CRLF+STR0053 ,"@!"		,2			,/*lPixel*/,/*{|| code-block de impressao }*/)   // "TP.OPERAC." "(TABLA 12)"
	TRCell():New(oSection3,"cTraco1"	, "   ", "|"+CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
	TRCell():New(oSection3,"nENTQtd"	, "   ", STR0045+CRLF+STR0046	,cPicD1Qt	,cTamD1Qt	,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection3,"cTraco2"	, "   ", "|"+CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
	TRCell():New(oSection3,"nCusMovEnt"	, "   ", STR0045+CRLF+STR0027	,cPicD1Cust	,cTamD1Cust	,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection3,"cTraco3"	, "   ", "|"+CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
	TRCell():New(oSection3,"nENTCus"	, "   ", STR0045+CRLF+STR0047	,cPicD1Cust	,cTamD1Cust	,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection3,"cTraco4"	, "   ", "|"+CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
	TRCell():New(oSection3,"nSAIQtd"	, "   ", STR0050+CRLF+STR0046	,cPicD2Qt	,cTamD2Qt	,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection3,"cTraco5"	, "   ", "|"+CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
	TRCell():New(oSection3,"nCusMovSai"	, "   ", STR0050+CRLF+STR0027	,cPicD1Cust	,cTamD1Cust	,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection3,"cTraco6"	, "   ", "|"+CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
	TRCell():New(oSection3,"nSAICus"	, "   ", STR0050+CRLF+STR0047	,cPicD2Cust	,cTamD2Cust	,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection3,"cTraco7"	, "   ", "|"+CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
	TRCell():New(oSection3,"nSALDQtd"	, "   ", STR0051+CRLF+STR0046	,cPicD1Qt	,cTamD1Qt	,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection3,"cTraco8"	, "   ", "|"+CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
	TRCell():New(oSection3,"nSALDCus"	, "   ", STR0051+CRLF+STR0027,cPicD1Cust	,cTamD1Cust	,/*lPixel*/,/*{|| code-block de impressao }*/) // "SALDO"###"COSTO UNITARIO"
	TRCell():New(oSection3,"cTraco9"	, "   ", "|"+CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
	TRCell():New(oSection3,"TcusTot"	, "   ", STR0051+CRLF+STR0047	,cPicD1Cust ,cTamD1Cust,/*lPixel*/,/*{|| code-block de impressao }*/) // "SALDO"###"COSTO TOTAL"

	TRFunction():New(oSection3:Cell("nENTQtd"), NIL, "SUM", /*oBreak*/, "", cPicD1Qt	, /*uFormula*/, .T., .F.) 
	TRFunction():New(oSection3:Cell("nENTCus"), NIL, "SUM", /*oBreak*/, "", cPicD1Cust	, /*uFormula*/, .T., .F.) 

	TRFunction():New(oSection3:Cell("nSAIQtd"), NIL, "SUM", /*oBreak*/, "", cPicD2Qt	, /*uFormula*/, .T., .F.) 
	TRFunction():New(oSection3:Cell("nSAICus"), NIL, "SUM", /*oBreak*/, "", cPicD2Cust	, /*uFormula*/, .T., .F.) 

Return (oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Bruno Schmidt	 	    ³ Data ³ 07/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport)

	Local oSection1		:= oReport:Section(1) 
	Local oSection2		:= oReport:Section(1):Section(1)  
	Local oSection3		:= oReport:Section(1):Section(1):Section(1) 
	Local cSelectD1		:= ''
	Local cWhereD1		:= '%%'
	Local cSelectD2		:= '' 
	Local cD2EMISSAO	:= ''
	Local cWhereD2		:= '%%'
	Local cSelectD3		:= ''
	Local cWhereD3		:= '%%'
	Local cWhereRE		:= ''
	Local cAlias		:= ''
	Local cProdAnt		:= ''
	Local cLocalAnt		:= ''
	Local cSeqIni		:= '999999'

	Local CprodAux	:= ''
	Local nTipo		:= 0
	Local nEntrada	:= 0
	Local nSaida	:= 0
	Local nCEntrada	:= 0 
	Local nCSaida	:= 0
	Local nTam		:= 18
	Local cPicB2Qt2	:= PesqPictQt("B2_QTSEGUM" ,nTam)
	Local aSalAtu	:= {0, 0, 0, 0, 0, 0, 0}
	Local lQuery	:= .F.
	Local nTamCod	:= TamSX3("B1_COD")[1]
	Local lUsaD2DIG	:= IIF(FindFunction("UsaD2DTDIG"), UsaD2DTDIG(), .F.)
	Local cDepTrf	:= SuperGetMv("MV_DEPTRANS",.F.,"95")	// Dep.transferencia
	Local aArea		:= GetArea()

	Local cRUC			:= ""
	Local cRAZONSOCIAL	:= "" 
	Local cESTAB		:= ""
	Local cCODIGO		:= ""
	Local lTranSB2		:= SuperGetMv("MV_TRANSB2", .F., .F.)	// Atualiza saldos de transferencia
	Local lLocProc		:= .F.
	Local lOnlyLocP		:= .F.
	Local lInverte		:= .F.
	Local lInverteMov	:= .F.
	Local cTP			:= ""
	Local nSalIni		:= 0
	Local nQtIni		:= 0
	Local nX			:= 0
	Local lSele			:= .F.
	Local cSerKINV		:= SuperGetMv("MV_SERKINV", .F., "")    
	Local cSerKTM		:= SuperGetMv("MV_SERKTM", .F., "")
	
	Local cTmpSD1Fil	:= ""
	Local cTmpSD2Fil	:= ""
	Local cTmpSD3Fil	:= ""
	
	Local lRet		 	:= .T. 
	
	Local cFilialProd := ""
	
	Local cAliasTop := ''

	oReport:SetCustomText({|| Cabec263(oReport)})
	
	Private aSelFil		:= {}
	Private bBloco		:= { |nV,nX| Trim(nV)+IIf(Valtype(nX)='C',"",Str(nX,1)) }
	Private nDecs		:= MsDecimais(mv_par10)
	Private aLocal		:= {}
	Private nTamLocal	:= SB1->(Len(B1_LOCPAD))
	Private aLocalFil	:= {}
	Private aLocalFiR	:= {}
	Private oTmpTable	:= Nil

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³MV_CUSREP - Parametro utilizado para habilitar o calculo do   ³
	//³            Custo de Reposicao.                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private lCusRep  := SuperGetMv("MV_CUSREP", .F., .F.) .And. (FindFunction("MA330AvRep") .And. MA330AvRep())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se utiliza custo unificado por Empresa/Filial       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private lCusUnif := IIf(FindFunction("A330CusFil"),A330CusFil(),GetMV("MV_CUSFIL",.F.))
	lCusUnif :=	lCusUnif .And. mv_par07 == "**"
	If lRet .And. Empty(mv_par15) .And. Len( aSelFil ) <= 0
		aSelFil := AdmGetFil()
		If Len( aSelFil ) <= 0
			lRet := .F.
		EndIf
	Else
		aSelFil := {cFilAnt} 
	EndIf
	
	MV_PAR07	:= SelLocal(ALLTRIM(MV_PAR07),aSelFil)
	lSele		:= .F.
	For nX:=1 To Len(aLocal)
		IF aLocal[nX,1]
			lSele := .T.
			EXIT
		ENDIF
	NEXT       
	IF ! lSele
		MV_PAR07 := "('" + PADR('01', nTamLocal) +  "')"
	ENDIF

	lLocProc  := GetMv("MV_LOCPROC") $ MV_PAR07
	lOnlyLocP := Alltrim(MV_PAR07) == "('"+Alltrim(GetMv("MV_LOCPROC"))+"')"

	oReport:SetTitle(OemToAnsi(STR0008)+OemToAnsi(STR0009) + Iif(lCusUnif,"",OemToAnsi(STR0011)+" "+mv_par07))     // ""Registro de Inventario Permanente Valorizado""###"(SEQUENCIA)"###"ARMAZEM:"
	oReport:SetTitle(oReport:Title()+STR0017+STR0004+STR0018+AllTrim(&("MV_SIMB"+Str(mv_par10,1)))+")") //" (Por "###" ,em "

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Genera segundo arquivo de Trabalho                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SB1")
	dbSetOrder(1) //B1_FILIAL+B1_COD
	Set Softseek On
	dbseek(cFilial+mv_par01)
	Set Softseek Off
	cCond1 := "SB1->B1_COD"
	cCond2 := "mv_par02"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera arquivo de Trabalho                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTamQ := TamSX3("B2_QATU")
	aTamT := TamSX3("B2_VFIM1")
	aTamC := TamSX3("B2_CM1")
	aTamX := TamSX3("F4_CF")
	aTamF := TamSX3("A2_COD")
	aTamL := TamSX3("A2_LOJA")
	aTamP:=TamSX3("B2_FILIAL")

	aCampos := {}
	AADD(aCampos, {"FILIAL"   , "C", aTamP[1],aTamP[2]})
	aAdd(aCampos, {"PRODUTO"  , "C", nTamCod,0})
	aAdd(aCampos, {"EMISSAO"  , "D", 08, 0})
	aAdd(aCampos, {"SEQCALC"  , "C", 14, 0})
	aAdd(aCampos, {"NUMSEQ"   , "C", 14, 0})
	aAdd(aCampos, {"TES"      , "C", 03, 0})
	aAdd(aCampos, {"CF"       , "C", aTamX[1], aTamX[2]})
	aAdd(aCampos, {"TIPODOC"  , "C", 03, 0})
	aAdd(aCampos, {"NUMDOC"   , "C", TamSX3('D1_DOC')[1], 0})
	aAdd(aCampos, {"SERIE"    , "C", 03, 0})
	aAdd(aCampos, {"QUANT"    , "N", aTamQ[1], aTamQ[2]})
	aAdd(aCampos, {"CUSTOTAL" , "N", aTamT[1], aTamT[2]})
	aAdd(aCampos, {"CLIFOR"   , "C", aTamF[1], aTamF[2]})
	aAdd(aCampos, {"LOJA"     , "C", aTamL[1], aTamL[2]})
	AADD(aCampos, {"NODIA"    , "C", 10,0})
	AADD(aCampos, {"CUSFINAL" , "N", aTamT[1],aTamT[2]})
	AADD(aCampos, {"CUSTUNI"  , "N", aTamT[1],aTamT[2]})
	AADD(aCampos, {"CUSTINI"  , "N", aTamT[1],aTamT[2]})
	AADD(aCampos, {"DTDIGIT1" , "D", 08,0})
	AADD(aCampos, {"SERIE2"   , "C", 20,0})
	AADD(aCampos, {"SERIE3"   , "C", 20,0})

	//³Filtragem do relatório

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao SQL                            ³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeSqlExpr(oReport:uParam)

	cAliasTop := "TRC"

	lQuery := .T.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query do relatorio da secao 1                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:Section(1):BeginQuery()	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Complemento do SELECT da tabela SD1                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSelectD1 := "%
	If mv_par10 == 1
		If lCusRep .And. mv_par11 == 2
			cSelectD1 += " sum(D1_CUSRP1) CUSTOTAL,"
		Else
			cSelectD1 += " sum(D1_CUSTO) CUSTOTAL,"
		EndIf	
	Else
		If lCusRep .And. mv_par11 == 2
			cSelectD1 += " sum(D1_CUSRP"+str(mv_par10,1)+") CUSTOTAL,"
		Else
			cSelectD1 += " sum(D1_CUSTO"+str(mv_par10,1)+") CUSTOTAL,"
		EndIf	
	EndIf	
	cSelectD1 += "%"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Complemento do Where da tabela SD1                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cWhereD1 := "%" 
	If !lCusUnif
		cWhereD1 += " SD1.D1_LOCAL IN "+mv_par07+" AND "
	EndIf
	cWhereD1 += " SD1.D1_FILIAL " + GetRngFil( aSelFil, "SD1", .T., @cTmpSD1Fil ) +  " AND "
	
	cWhereD1 += "%" 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Complemento do SELECT da tabela SD2                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lCusRep .And. mv_par11 == 2
		cSelectD2 := "% sum(D2_CUSRP"
		cSelectD2 += Str(mv_par10,1) + ")"// Coloca a Moeda do Custo
	Else
		cSelectD2 := "% sum(D2_CUSTO"
		cSelectD2 += Str(mv_par10,1) + ")" // Coloca a Moeda do Custo
	EndIf
	cSelectD2 += " CUSTOTAL,"
	cSelectD2 += "%"
	// Verifica se usa o campo D2_DTDIGIT ou nao, de acordo com a funcao UsaD2DTDIG
	If lUsaD2DIG
		cD2EMISSAO := "% D2_DTDIGIT EMISSAO,%"
	Else
		cD2EMISSAO := "% D2_EMISSAO EMISSAO,%"
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Complemento do Where da tabela SD2                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cWhereD2 := "%" 
	If !lCusUnif
		cWhereD2 += " SD2.D2_LOCAL IN "+mv_par07+" AND "
	EndIf
	// Verifica se usa o campo D2_DTDIGIT ou nao, de acordo com a funcao UsaD2DTDIG
	If lUsaD2DIG
		cWhereD2 += " SD2.D2_DTDIGIT >= '"+Dtos(mv_par05)+"' AND "
		cWhereD2 += " SD2.D2_DTDIGIT <= '"+Dtos(mv_par06)+"' AND "
	Else
		cWhereD2 += " SD2.D2_EMISSAO >= '"+Dtos(mv_par05)+"' AND "
		cWhereD2 += " SD2.D2_EMISSAO <= '"+Dtos(mv_par06)+"' AND "
	EndIf
	cWhereD2 += " SD2.D2_FILIAL " + GetRngFil( aSelFil, "SD2", .T., @cTmpSD2Fil )+  " AND "
	cWhereD2 += "%"    

	cWhereRE := "%" 
	cWhereRE += " (SD2.D2_REMITO   = '" + Space(TamSx3('D2_REMITO')[1]) + "' OR SD2.D2_TPDCENV IN ('1','A')) "	
	cWhereRE += "%" 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Complemento do SELECT da tabelas SD3                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lCusRep .And. mv_par11 == 2
		cSelectD3 := "% sum(D3_CUSRP"
		cSelectD3 += Str(mv_par10,1)  + ")"// Coloca a Moeda do Custo
	Else
		cSelectD3 := "% sum(D3_CUSTO"
		cSelectD3 += Str(mv_par10,1)  + ")"// Coloca a Moeda do Custo
	EndIf	
	cSelectD3 += " CUSTOTAL, "	
	cSelectD3 += "%"    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Complemento do WHERE da tabela SD3                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cWhereD3 := "%"
	If !lCusUnif
		If lLocProc  
			cWhereD3 += " (SD3.D3_LOCAL IN " + mv_par07 + " OR SD3.D3_CF IN ('RE3','DE3')) AND"
		Else
			cWhereD3 += " SD3.D3_LOCAL IN " + mv_par07 + " AND"
		EndIf
	EndIf
	If !lTranSB2 
		cWhereD3 += " SD3.D3_LOCAL <> '" + cDepTrf + "' AND"
	EndIf
	If SuperGetMV('MV_D3ESTOR', .F., 'N') == 'N'
		cWhereD3 += " SD3.D3_ESTORNO <> 'S' AND"
	EndIf  
	If SuperGetMV('MV_D3SERVI', .F., 'N') == 'N' .And. IntDL()
		cWhereD3 += " ((D3_SERVIC = '   ') OR (D3_SERVIC <> '   ' AND D3_TM <= '500' AND D3_STSERV = '3')) AND"
	EndIf
	cWhereD3 += " SD3.D3_FILIAL " + GetRngFil( aSelFil, "SD3", .T., @cTmpSD3Fil )+  " AND "	      	
	cWhereD3 += "%"
	cOrder := "%"
	If mv_par12 == 1
		If UPPER(TcGetDB()) != "INFORMIX"    
			cOrder += " PRODUTO, EMISSAO, NUMSEQ, TES"
		Else
			cOrder += " 1, 3, 4, 5"
		EndIf
	Else                                 
		If UPPER(TcGetDB()) != "INFORMIX"
			cOrder += " PRODUTO, SEQCALC, TES"
		Else
			cOrder += " 1, 3, 5 "
		EndIf	
	EndIf
	cOrder += "%"

	BeginSql Alias cAliasTop

		SELECT	
				D1_FILIAL FILIAL,
				B1_TIPO TIPO,
				D1_COD PRODUTO,
				D1_SEQCALC SEQCALC,
				D1_NUMSEQ NUMSEQ,
				D1_DTDIGIT EMISSAO,
				D1_TES TES,
				D1_CF CF,
				D1_ESPECIE TIPODOC,
				D1_DOC NUMDOC,
				D1_SERIE SERIE,
				SUM(D1_QUANT) QUANT,
				D1_FORNECE CLIFOR,
				D1_LOJA LOJA,
	            F1_NODIA NODIA,
	            F1_SERIE2 SERIE2,
	            D1_DTDIGIT DTDIGIT1,
				%Exp:cSelectD1%
				F1_YSERIE SERIE3 // Incluido por SISTHEL para localizacion Peru
		FROM %table:SD1% SD1,%table:SF4% SF4,%table:SB1% SB1,%table:SF1% SF1
		WHERE	SD1.D1_COD     >= %Exp:mv_par01% 	AND
				SD1.D1_COD     <= %Exp:mv_par02%	AND          
				%Exp:cWhereD1%
				SD1.D1_DTDIGIT >= %Exp:mv_par05% 	AND
				SD1.D1_DTDIGIT <= %Exp:mv_par06%	AND		
				SD1.D1_ORIGLAN <> 'LF'           	AND
				SD1.D1_REMITO  = ' '             	AND
				SD1.D1_TIPO_NF >= ' '            	AND
				SD1.%NotDel%						AND
				SF4.F4_FILIAL  =  %xFilial:SF4%	AND 	
				SF4.F4_CODIGO  = SD1.D1_TES 		AND
				SF4.F4_ESTOQUE = 'S' 				AND
				SF4.%NotDel%                     	AND      
				SB1.B1_FILIAL  =  %xFilial:SB1%	AND 	
				SB1.B1_COD     = SD1.D1_COD 		AND
				SB1.B1_TIPO    >= %Exp:mv_par03% 	AND
				SB1.B1_TIPO    <= %Exp:mv_par04% 	AND          			  
                SB1.%NotDel% 						AND
                SF1.F1_FILIAL = SD1.D1_FILIAL  AND
				SF1.F1_DOC     = SD1.D1_DOC         AND
				SF1.F1_SERIE   = SD1.D1_SERIE       AND 				
				SF1.F1_FORNECE = SD1.D1_FORNECE     AND 
				SF1.F1_LOJA    = SD1.D1_LOJA        AND   	 		
				SF1.F1_TIPO    = SD1.D1_TIPO        AND     
				SF1.%NotDel%
				
				GROUP BY D1_FILIAL,B1_TIPO,D1_COD,D1_SEQCALC,D1_NUMSEQ,D1_DTDIGIT,D1_TES,D1_CF,D1_ESPECIE,D1_DOC,D1_SERIE,D1_FORNECE,D1_LOJA,D1_DTDIGIT,F1_NODIA,F1_YSERIE,F1_SERIE2                  	         
		UNION
		SELECT	
				D2_FILIAL FILIAL,
				B1_TIPO TIPO,
				D2_COD PRODUTO,
				D2_SEQCALC SEQCALC,
				D2_NUMSEQ NUMSEQ,
				%Exp:cD2EMISSAO%
				D2_TES TES,
				D2_CF CF,
				D2_ESPECIE TIPODOC,
				D2_DOC NUMDOC,
				D2_SERIE SERIE,
				SUM(D2_QUANT) QUANT,
				D2_CLIENTE CLIFOR,
				D2_LOJA LOJA,
		        F2_NODIA NODIA,        
		        F2_SERIE2 SERIE2,
		        D2_DTDIGIT DTDIGIT1,
				%Exp:cSelectD2%	
				F2_YSERIE SERIE3 // Incluido por SISTHEL para localizacion Peru
		FROM %table:SD2% SD2,%table:SF4% SF4,%table:SB1% SB1,%table:SF2% SF2
		WHERE	SD2.D2_COD     >= %Exp:mv_par01% 	AND
				SD2.D2_COD     <= %Exp:mv_par02% AND          
				%Exp:cWhereD2%
				SD2.D2_ORIGLAN <> 'LF'           	AND
				%Exp:cWhereRE%                   	AND
				SD2.%NotDel%						AND
				SF4.F4_FILIAL  =  %xFilial:SF4%	AND 	
				SF4.F4_CODIGO  = SD2.D2_TES 		AND
				SF4.F4_ESTOQUE = 'S' 				AND
				SF4.%NotDel%                     	AND      
				SB1.B1_FILIAL  =  %xFilial:SB1%	AND 	
				SB1.B1_COD     = SD2.D2_COD 		AND
				SB1.B1_TIPO    >= %Exp:mv_par03% 	AND
				SB1.B1_TIPO    <= %Exp:mv_par04% 	AND          			  
				SB1.%NotDel%     					AND
				SF2.F2_FILIAL = SD2.D2_FILIAL  AND
				SF2.F2_DOC     = SD2.D2_DOC         AND  
				SF2.F2_SERIE   = SD2.D2_SERIE       AND 
				SF2.F2_CLIENTE = SD2.D2_CLIENTE     AND 
				SF2.F2_LOJA    = SD2.D2_LOJA        AND 	
				SF2.F2_TIPO    = SD2.D2_TIPO        AND	  
				SF2.%NotDel%
				
				GROUP BY D2_FILIAL,B1_TIPO,D2_COD,D2_SEQCALC,D2_NUMSEQ,D2_EMISSAO,D2_TES,D2_CF,D2_ESPECIE,D2_DOC,D2_SERIE,D2_CLIENTE,D2_LOJA,D2_UM,D2_DTDIGIT,F2_NODIA,F2_YSERIE,F2_SERIE2                	         
		UNION
		SELECT	
				D3_FILIAL FILIAL,
				B1_TIPO TIPO,
				D3_COD PRODUTO,
				D3_SEQCALC SEQCALC,
				D3_NUMSEQ NUMSEQ,
				D3_EMISSAO EMISSAO, 
				D3_TM TES, 
				D3_CF CF, 
				D3_CF TIPODOC,
				D3_DOC NUMDOC,
				' ' SERIE,
				SUM(D3_QUANT) QUANT,
				' ' CLIFOR,
				' ' LOJA,
				D3_NODIA NODIA,		
				' ' SERIE2, 
				D3_EMISSAO DTDIGIT1,
				%Exp:cSelectD3%			
				' ' SERIE3 // Incluido por SISTHEL para localizacion Peru
		FROM	%table:SD3% SD3,%table:SB1% SB1
		WHERE	SD3.D3_COD     >= %Exp:mv_par01% 	AND
				SD3.D3_COD     <= %Exp:mv_par02% AND
				SD3.D3_EMISSAO >= %Exp:mv_par05% 	AND
				SD3.D3_EMISSAO <= %Exp:mv_par06%	AND
				%Exp:cWhereD3%                      
				SD3.%NotDel%						AND
				SB1.B1_FILIAL  =  %xFilial:SB1%	AND 	
				SB1.B1_COD     = SD3.D3_COD 		AND
				SB1.B1_TIPO    >= %Exp:mv_par03% 	AND
				SB1.B1_TIPO    <= %Exp:mv_par04% 	AND          			  
				SB1.%NotDel%
		GROUP BY D3_FILIAL,B1_TIPO,D3_COD,D3_SEQCALC,D3_NUMSEQ,D3_EMISSAO,D3_TM,D3_CF,D3_CF,D3_DOC,D3_UM,D3_EMISSAO,D3_NODIA
		ORDER BY %Exp:cOrder%

	EndSql 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Metodo EndQuery ( Classe TRSection )                                    ³
	//³                                                                        ³
	//³Prepara o relatorio para executar o Embedded SQL.                       ³
	//³                                                                        ³
	//³ExpA1 : Array com os parametros do tipo Range                           ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)

	aEval(aCampos, {|e| IIf(e[2]!= "C", TCSetField("TRC", e[1], e[2],e[3],e[4]),Nil)})
	
	MTR263FillTrb(aCampos)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicio da impressao do fluxo do relatório                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SB1") 
	dbSetOrder(1) //B1_FILIAL+B1_COD
	SB1->(dbSeek(xFilial()+mv_par01,.T.))

	If MV_PAR14 == 1
		M263SemMov()
	EndIf

	dbSelectArea("TRB")
	oReport:SetMeter(TRB->(LastRec()))
	dbGoTop()
	
	DBSelectArea("SX5")
	SX5->(MsSeek(xFilial("SX5")+"P6"+Alltrim( MV_PAR13 )))
	
	If AllTrim(str(MV_PAR16)) $ "2/3"
		While !oReport:Cancel() .And. !("TRB")->(Eof()) 
			oSection3:Cell("nSALDQtd"):SetValue(0)			
			oSection3:Cell("nSALDCus"):SetValue(0)
			oSection3:Cell("TcusTot") :SetValue(0)
			oSection3:Cell("nSAIQTD") :SetValue(0)
			nEntradas := 0
			nSalidas  := 0
			nCEntrada := 0
			nCSalidas := 0
			lImpCabec := .T.
	
			cProduto := TRB->PRODUTO
			
			If TRB->FILIAL <> cFilialProd
				cFilialProd := TRB->FILIAL
				aLocalFiR := LocFilial(mv_par07,TRB->FILIAL)
		    EndIF 
	
			SB1->(MsSeek(xFilial()+TRB->PRODUTO))
			If SB1->B1_GRUPO < MV_PAR08 .Or. SB1->B1_GRUPO > MV_PAR09
				TRB->(dbSkip())
				Loop
			EndIf  
			SB5->(MsSeek(xFilial()+TRB->PRODUTO))
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamento para produtos sem movimentacao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If TRB->NUMDOC == "***SEM-MOV***"
				oSection1:Init()
				oSection1:Cell("CODIGO"):SetValue(SB1->B1_COD)
				oSection1:Cell("TIPO")  :SetValue(fTabla5(SB1->B1_TIPO))
				oSection1:Cell("DESC")  :SetValue(SB1->B1_DESC)
				oSection1:Cell("CODUN") :SetValue(fTabla6(SB1->B1_UM))
				oSection1:Cell("METVAL") :SetValue(Alltrim( MV_PAR13 )+' - '+SUBSTR(TRIM(X5Descri()),1,26))
				oSection1:PrintLine()
				oSection1:Finish()
	
				aSalAtu	:= {0, 0, 0, 0, 0, 0, 0}
				nQtini	:= 0
				nSalIni	:= 0
	
				For nX:=1 To Len(aLocalFiR)
					IF aLocalFiR[nX,1]
						aSalatu1:=CalcEst(SB1->B1_COD,aLocalFiR[nX,2],MV_PAR05,nil)
						nQtIni +=aSalAtu1[1]           // QUANTIDADE 
						nSalIni+=aSalAtu1[MV_PAR10+1]  // VALOR 
					ENDIF
				Next     
	
				aSalAtu[1]			+= nQtIni
				aSalAtu[mv_par10+1]	+= nSalIni
	
				oSection3:Init()
				oSection3:Cell("dDtMov")	:SetValue(MV_PAR05)  // STR0020 "SALDO INICIAL"
				oSection3:Cell("Tipo")   	:SetValue(' ')
				oSection3:Cell("cCF")   	:SetValue(' ')
				oSection3:Cell("SERIE")	    :SetValue(' ')
				oSection3:Cell("cDoc")	    :SetValue(' ')
				oSection3:Cell("cTraco1")	:SetValue(' ')
				oSection3:Cell("TpOper")	:SetValue('16')
				oSection3:Cell("cTraco1")	:SetValue(' ')
				oSection3:Cell("nSALDQtd")	:Hide()
				oSection3:Cell("cTraco2")	:SetValue(' ')
				oSection3:Cell("nCusMovEnt"):Hide()
				oSection3:Cell("cTraco3")	:SetValue(' ')
				oSection3:Cell("TcusTot")	:Hide()
				oSection3:Cell("cTraco4")	:SetValue(' ')
				oSection3:Cell("nSAIQtd")	:Hide()
				oSection3:Cell("cTraco5")	:SetValue(' ')
				oSection3:Cell("nCusMovSai"):Hide()
				oSection3:Cell("cTraco6")	:SetValue(' ')
				oSection3:Cell("nSAICus")	:SetValue(0)
				oSection3:Cell("nSAICus")	:Hide()
				oSection3:Cell("cTraco7")	:SetValue(' ')
				oSection3:Cell("nSALDCus")	:Hide()
				oSection3:Cell("nENTQtd")	:Show()
				oSection3:Cell("nENTQtd")	:SetValue(nQtIni)
				oSection3:Cell("nCusMovEnt")	:Show()
				oSection3:Cell("nENTCus")	:Show()
				oSection3:Cell("nENTCus")	:SetValue(nSalIni)
				oSection3:Cell("nSALDqtd")	:Show()
				oSection3:Cell("nSALDqtd")	:SetValue(nQtIni)
				oSection3:Cell("nSALDCus")	:Show()
				oSection3:Cell("tcusTot")	:Show()
				oSection3:Cell("tcusTot")	:SetValue(nSalIni)
				If nQtIni<>0
					oSection3:Cell("nCusMovEnt")	:SetValue(nSalIni/nQtini)
					oSection3:Cell("nSALDCus")	:SetValue(nSalIni/nQtini)
				Else
					oSection3:Cell("nCusMovEnt")	:SetValue(0)
					oSection3:Cell("nSALDCus")		:SetValue(0)
				EndIf
				oSection3:Cell("cTraco8")	:SetValue(' ')
				oSection3:Cell("cTraco9")	:SetValue(' ')
				oSection3:PrintLine()
				oReport:PrintText(STR0023)	//"NO HUBO MOVIMIENTO PARA ESTE PRODUCTO"
				oSection3:Finish()
				oReport:ThinLine()
	
				TRB->(dbSkip())
				loop
			EndIf
	
			If oReport:Cancel()
				Exit
			EndIf	
			CprodAux := " "
			If !lQuery .Or. (lQuery .And. TRB->PRODUTO == SB1->B1_COD)
				While !Eof() .And. TRB->PRODUTO == cProduto .and. TRB->FILIAL == CFilialProd
	
					If oReport:Cancel()
						Exit
					EndIf				
	
					oReport:IncMeter()  
	
					If CprodAux <> SB1->B1_COD
	
						aSalAtu   := {0,0,0,0,0,0,0}
	
						oSection1:Init()
						oSection1:Cell("CODIGO"):SetValue(SB1->B1_COD)
	
						oSection1:Cell("TIPO")  :SetValue(fTabla5(SB1->B1_TIPO))
						oSection1:Cell("DESC")  :SetValue(SB1->B1_DESC)
						oSection1:Cell("CODUN") :SetValue(fTabla6(SB1->B1_UM))
						oSection1:Cell("METVAL") :SetValue(Alltrim( MV_PAR13 )+' - '+SUBSTR(TRIM(X5Descri()),1,26)) 
						oSection1:PrintLine()
						CprodAux:= SB1->B1_COD
	
						nQtini	:= 0
						nSalIni	:= 0
						
						//repetir impresión de saldos por cada filial que esta en el proceso de generación.
		         		For nX:=1 To Len(aLocalFiR)
		        			IF aLocalFiR[nX,1]
		                  	   aSalatu1 := CalcEst(SB1->B1_COD,aLocalFiR[nX,2],MV_PAR05,TRB->FILIAL)
		                       nQtIni += aSalAtu1[1]           // QUANTIDADE 
		                       nSalIni += aSalAtu1[MV_PAR10+1]  // VALOR 
			                ENDIF
			            Next    
	
						aSalAtu[1]			+= nQtIni
						aSalAtu[mv_par10+1]	+= nSalIni
						
						// Guarda o valor para o arquivo TXT
		                RecLock("TRB",.F.) 
		                CUSTINI := nQtIni	
						TRB->(MsUnlock())
	
						oSection3:Init()
						oSection3:Cell("dDtMov")	:SetValue(MV_PAR05)  // STR0020 "SALDO INICIAL"
						oSection3:Cell("Tipo")   	:SetValue(' ')
						oSection3:Cell("cCF")   	:SetValue(' ')
						oSection3:Cell("SERIE")	    :SetValue(' ')
						oSection3:Cell("cDoc")	    :SetValue(' ')
						oSection3:Cell("cTraco1")	:SetValue(' ')
						oSection3:Cell("TpOper")	:SetValue('16')
						oSection3:Cell("cTraco1")	:SetValue(' ')
						oSection3:Cell("nSALDQtd")	:Hide()
						oSection3:Cell("cTraco2")	:SetValue(' ')
						oSection3:Cell("nCusMovEnt"):Hide()
						oSection3:Cell("cTraco3")	:SetValue(' ')
						oSection3:Cell("TcusTot")	:Hide()
						oSection3:Cell("cTraco4")	:SetValue(' ')
						oSection3:Cell("nSAIQtd")	:Hide()
						oSection3:Cell("cTraco5")	:SetValue(' ')
						oSection3:Cell("nCusMovSai"):Hide()
						oSection3:Cell("cTraco6")	:SetValue(' ')
						oSection3:Cell("nSAICus")	:SetValue(0)
						oSection3:Cell("nSAICus")	:Hide()
						oSection3:Cell("cTraco7")	:SetValue(' ')
						oSection3:Cell("nSALDCus")	:Hide()
	
						oSection3:Cell("nENTQtd")	:Show()
						oSection3:Cell("nENTQtd")	:SetValue(nQtIni)
						oSection3:Cell("nCusMovEnt")	:Show()
						oSection3:Cell("nENTCus")	:Show()
						oSection3:Cell("nENTCus")	:SetValue(nSalIni)
						oSection3:Cell("nSALDqtd")	:Show()
						oSection3:Cell("nSALDqtd")	:SetValue(nQtIni)
						oSection3:Cell("nSALDCus")	:Show()
						oSection3:Cell("tcusTot")	:Show()
						oSection3:Cell("tcusTot")	:SetValue(nSalIni)
						
						IF nQtIni <> 0
							oSection3:Cell("nCusMovEnt")	:SetValue(nSalIni/nQtini)
							oSection3:Cell("nSALDCus")		:SetValue(nSalIni/nQtini)
						ELSE
							oSection3:Cell("nCusMovEnt")	:SetValue(0)
							oSection3:Cell("nSALDCus")		:SetValue(0)
						ENDIF
	
						oSection3:Cell("cTraco8")	:SetValue(' ')
						oSection3:Cell("cTraco9")	:SetValue(' ')
						oSection3:PrintLine()
	
					EndIf
	
					dbSelectArea("TRB")
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica la fecha para productos sin movimientos        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oSection3:Init() 
	
					oSection3:Cell("nSAICus"):SetValue(0)
	
					If lQuery
						If TIPODOC $ "FT/NF"     
							TIPODOC := "FAC"
						EndIf
					EndIf
					If CtoD("  /  /  ") != EMISSAO
	
						oSection3:Cell("dDtMov"):SetValue(EMISSAO)
						If !(Alltrim(CF) $ "DE3|RE3")
							oSection3:Cell("cCF")   :SetValue(TIPODOC)
						EndIf
						// ----------------------------------------------------------------------------------- //
						// Adicionado por SISTHEL para impresion de la serie 3 ( campo customizado )		   //
						// ----------------------------------------------------------------------------------- //
						_cSerieNf := TRB->SERIE
						
						If TRB->TES > "500" // Documentos de Salida
							SFP->( dbSetOrder(5) )	//FP_FILIAL, FP_FILUSO, FP_SERIE, FP_ESPECIE
							If SFP->( dbSeek( xFilial("SFP")+TRB->FILIAL+_cSerieNf+"1" ) )
								If !Empty(SFP->FP_YSERIE)
									_cSerieNf := Alltrim(SFP->FP_YSERIE)
								EndIf
							Else
								If SFP->( dbSeek( xFilial("SFP")+TRB->FILIAL+_cSerieNf+"6" ) )
									If !Empty(SFP->FP_YSERIE)
										_cSerieNf := Alltrim(SFP->FP_YSERIE)
									EndIf
								EndIf
							EndIf
						Else 
							If !Empty(TRB->SERIE3)
								_cSerieNf := Alltrim(TRB->SERIE3)
							EndIf
						EndIf
						
						If !Empty(TRB->SERIE2)
							_cSerieNf := Alltrim(TRB->SERIE2)
						EndIf
						
						If Alltrim(TRB->NUMDOC) $ "INVENT" .AND. Alltrim(TRB->CF) $ "DE0|RE0"
					    	_cSerieNf :=  Alltrim(cSerKINV)
						Elseif Alltrim(TRB->CF) $ "DE0|DE1|DE4|DE6|ER0|PR0|RE0|RE1|RE4|RE6"
							_cSerieNf :=  Alltrim(cSerKTM)
						EndIf
						
						oSection3:Cell("SERIE") :SetValue(_cSerieNf)
						oSection3:Cell("cDoc")  :SetValue(Right(Alltrim(NUMDOC),8))				
	
						// Tratamento para Movimentos do tipo RE3/DE3
						If Alltrim(CF) $ "DE3|RE3"
							If lLocProc .and. !lOnlyLocP .and. !lInverte
								lInverte := .T.
							Else
								lInverte := .F.
							EndIf
							oSection3:Cell("cCF")   :SetValue(TIPODOC)
							If (!lLocProc .and. Alltrim(CF) == "DE3") .or. (lOnlyLocP .and. Alltrim(CF) == "RE3") .or. (lLocProc .and. !lOnlyLocP .and. Alltrim(CF) == "DE3" .and. !lInverte) .or. (lLocProc .and. Alltrim(CF) == "RE3" .and. lInverte)
								oSection3:Cell("nENTQtd"):Show()
								oSection3:Cell("nENTCus"):Show()
								oSection3:Cell("nENTQtd"):SetValue(QUANT)			
								oSection3:Cell("nENTCus"):SetValue(Round(CUSTOTAL,aTamT[2]))					            
	
								nCusto := 0
								If QUANT != 0
									nCusto := Round(CUSTOTAL,aTamT[2])/QUANT
									oSection3:Cell("nCusMovSai"):Hide()
									oSection3:Cell("nCusMovEnt"):Show()
									oSection3:Cell("nCusMovEnt"):SetValue(nCusto)		               
								Else 
									oSection3:Cell("nCusMovSai"):Hide()
									oSection3:Cell("nCusMovEnt"):Hide()
									oSection3:Cell("nCusMovEnt"):SetValue(0)		               	    	        
								EndIf
								oSection3:Cell("nSAIQtd"):Hide()
								oSection3:Cell("nSAICus"):Hide()
								oSection3:Cell("nSAIQtd"):SetValue(0)			
								oSection3:Cell("nSAICus"):SetValue(0)
								If Alltrim(CF) == "RE3"
									oSection3:Cell("cCF")   :SetValue(TIPODOC+"*")
								EndIf
							Else
								nCusto := 0
								If QUANT != 0
									nCusto := Round(CUSTOTAL,aTamT[2])/QUANT
									oSection3:Cell("nCusMovEnt"):Hide()
									oSection3:Cell("nCusMovSai"):Show()
									oSection3:Cell("nCusMovSai"):SetValue(nCusto)		               	        	       
								Else
									oSection3:Cell("nCusMovEnt"):Hide()
									oSection3:Cell("nCusMovSai"):Hide()
									oSection3:Cell("nCusMovSai"):SetValue(0)		               	    	        
								EndIf
	
								If Alltrim(CF) == "DE3"
									oSection3:Cell("cCF")   :SetValue(TIPODOC+"*")
								EndIf
								oSection3:Cell("nSAIQtd"):Show()
								oSection3:Cell("nSAICus"):Show()
								oSection3:Cell("nSAIQtd"):SetValue(QUANT)			
								oSection3:Cell("nSAICus"):SetValue(Round(CUSTOTAL,aTamT[2]))										            
	
								oSection3:Cell("nENTQtd"):Hide()
								oSection3:Cell("nENTCus"):Hide()
								oSection3:Cell("nENTQtd"):SetValue(0)			
								oSection3:Cell("nENTCus"):SetValue(0)
							EndIf
							If (!lLocProc .and. Alltrim(CF) == "DE3") .or. (lOnlyLocP .and. Alltrim(CF) == "RE3") .or. (lLocProc .and. !lOnlyLocP .and. Alltrim(CF) == "DE3" .and. !lInverte) .or. (lLocProc .and. Alltrim(CF) == "RE3" .and. lInverte)
								aSalAtu[1] += QUANT
								aSalAtu[mv_par10+1] += IIF(QUANT >0,( QUANT * nCusto ),Round(CUSTOTAL,aTamT[2]))
								aSalAtu[7] += ConvUm(SB1->B1_COD,QUANT,0,2)
							Else
								aSalAtu[1] -= QUANT
								aSalAtu[mv_par10+1] -= Round(CUSTOTAL,aTamT[2])  
								aSalAtu[7] -= ConvUm(SB1->B1_COD,QUANT,0,2)
							EndIf
						EndIf
	
						// Demais movimentos
						If !(Alltrim(CF) $ "DE3|RE3")
							If TES <= "500"
								oSection3:Cell("nENTQtd"):Show()
								oSection3:Cell("nENTCus"):Show()
								oSection3:Cell("nENTQtd"):SetValue(QUANT)			
								oSection3:Cell("nENTCus"):SetValue(Round(CUSTOTAL,aTamT[2]))					            
	
								nCusto := 0
								If QUANT != 0
									nCusto := Round(CUSTOTAL,aTamT[2])/QUANT
									oSection3:Cell("nCusMovSai"):Hide()
									oSection3:Cell("nCusMovEnt"):Show()
									oSection3:Cell("nCusMovEnt"):SetValue(nCusto)		               
								Else 
									oSection3:Cell("nCusMovSai"):Hide()
									oSection3:Cell("nCusMovEnt"):Hide()
									oSection3:Cell("nCusMovEnt"):SetValue(0)		               	    	        
								EndIf
								oSection3:Cell("nSAIQtd"):Hide()
								oSection3:Cell("nSAICus"):Hide()
								oSection3:Cell("nSAIQtd"):SetValue(0)			
								oSection3:Cell("nSAICus"):SetValue(0)								
							Else                
								nCusto := 0
								If QUANT != 0
									nCusto := Round(CUSTOTAL,aTamT[2])/QUANT
									oSection3:Cell("nCusMovEnt"):Hide()
									oSection3:Cell("nCusMovSai"):Show()
									oSection3:Cell("nCusMovSai"):SetValue(nCusto)		               	        	       
								Else
									oSection3:Cell("nCusMovEnt"):Hide()
									oSection3:Cell("nCusMovSai"):Hide()
									oSection3:Cell("nCusMovSai"):SetValue(0)		               	    	        
								EndIf
	
								oSection3:Cell("nSAIQtd"):Show()
								oSection3:Cell("nSAICus"):Show()
								oSection3:Cell("nSAIQtd"):SetValue(QUANT)			
								oSection3:Cell("nSAICus"):SetValue(Round(CUSTOTAL,aTamT[2]))										            
	
								oSection3:Cell("nENTQtd"):Hide()
								oSection3:Cell("nENTCus"):Hide()
								oSection3:Cell("nENTQtd"):SetValue(0)			
								oSection3:Cell("nENTCus"):SetValue(0)					            					
							EndIf
						EndIf
	
						// Totalizadores
						If !(Alltrim(CF) $ "DE3|RE3")	         
							If TES <= "500"
								aSalAtu[1] += QUANT
								aSalAtu[mv_par10+1] += IIF(QUANT >0,( QUANT * nCusto ),Round(CUSTOTAL,aTamT[2]))
								aSalAtu[7] += ConvUm(SB1->B1_COD,QUANT,0,2)
							Else
								aSalAtu[1] -= QUANT
								aSalAtu[mv_par10+1] -= Round(CUSTOTAL,aTamT[2])  
								aSalAtu[7] -= ConvUm(SB1->B1_COD,QUANT,0,2)
							EndIf
						EndIf
						nSaldoT  := 0
						nTcusTot := 0 
						If aSalAtu[1] != 0
							nSaldoT := (aSalAtu[mv_par10+1]/aSalAtu[1])	
							oSection3:Cell("nSALDQtd"):Show()
							oSection3:Cell("nSALDCus"):Show()
							oSection3:Cell("TcusTot") :Show()
							oSection3:Cell("nSALDQtd"):SetValue(aSalAtu[1])
							oSection3:Cell("nSALDCus"):SetValue(nSaldoT)
							nTcusTot:=Round(aSalAtu[mv_par10+1],aTamT[2])
							oSection3:Cell("TcusTot") :SetValue(nTcusTot)
						Else
							oSection3:Cell("nSALDQtd"):Show()
							oSection3:Cell("nSALDCus"):Show()
							oSection3:Cell("TcusTot") :Show()
							oSection3:Cell("nSALDQtd"):SetValue(0)			
							oSection3:Cell("nSALDCus"):SetValue(0)
							oSection3:Cell("TcusTot") :SetValue(0)		        	
						EndIf
	
			        	// Guarda o valor para o arquivo TXT
						RecLock("TRB",.F.) 
						CUSTUNI  := nSaldoT
						CUSFINAL := nTcusTot
						TRB->(MsUnlock())
						cMovto := ""
	
						If TRB->TES > "500" .And. ALLTRIM(TRB->TIPODOC) $ "REM|NF|FAC"
							cMovto := OemToAnsi(STR0030) //"CLI"
						ElseIf TRB->TES > "500" .And. ALLTRIM(TRB->TIPODOC) $ "RE0|DE0|RE8|DE8|RE3"
							cMovto := OemToAnsi(STR0032) //"CC"
						ElseIf TRB->TES <= "500" .And. ALLTRIM(TRB->TIPODOC) $ "RE6|DE6"
							cMovto := OemToAnsi(STR0034) //"MAN"
						ElseIf TRB->TES <= "500" .And. ALLTRIM(TRB->TIPODOC) $ "RE8|DE8|DE3"
							cMovto := OemToAnsi(STR0032) //"CC"
						ElseIf TRB->TES <= "500" .And. ALLTRIM(TRB->TIPODOC) $ "REM|NF|FAC"
							cMovto := OemToAnsi(STR0031) //"PROV"
						Else
							cMovto := OemToAnsi(STR0033) //"OP"
						EndIf
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Carrega os Tipos de Operacao ref. a tabela 12 da lei    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aArea:=Getarea()
						If ALLTRIM(TRB->TIPODOC) $ "RE4|DE4" 
							cTP:=""
							cTP:="11"
							oSection3:Cell("TpOper"):SetValue(cTP)
						ElseIf ALLTRIM(TRB->TIPODOC) $ "REM|NF|FAC|RCN"
							DbSelectArea("SF4")
							Dbsetorder(1) //F4_FILIAL+F4_CODIGO
							If dbseek(cFilial+TRB->TES)
								If Alltrim(SF4->F4_TPOP) <> ""
									oSection3:Cell("TpOper"):SetValue(SF4->F4_TPOP)
								Else
									cTP:=""
									cTP:="99"
									oSection3:Cell("TpOper"):SetValue(cTP)
								Endif		
							EndIf 
						Else
							cTP:=""
							cTP:="99"
							oSection3:Cell("TpOper"):SetValue(cTP)
						EndIf
						RestArea(aArea)
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Carrega os Tipos de Operacao ref. a tabela 10 da lei    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ALLTRIM(TRB->TIPODOC) $ "NDI" 
							oSection3:Cell("TIPO"):SetValue("07")
			           	ElseIf ALLTRIM(TRB->TIPODOC) $ "FAC" 
			           		oSection3:Cell("TIPO"):SetValue("01")
			           	ElseIf ALLTRIM(TRB->TIPODOC) $ "RCN/RTS/RTE/RCD"
			           		oSection3:Cell("TIPO"):SetValue("09")
			            ElseIf ALLTRIM(TRB->TIPODOC) $ "NCC" 
			           		oSection3:Cell("TIPO"):SetValue("08")
			           	Else
			           		oSection3:Cell("TIPO"):SetValue("00")
			            EndIf
		
						nEntradas += Iif(TES <= "500",QUANT,0)
						nSalidas  += Iif(TES >  "500",QUANT,0)
						nCEntrada += Iif(TES <= "500",Round(CUSTOTAL,aTamT[2]),0)
						nCSalidas += Iif(TES >  "500",Round(CUSTOTAL,aTamT[2]),0) 
	
						oSection3:PrintLine()
						If lInverte
							Loop
						EndIf
					EndIf
					dbSelectArea("TRB")
					dbSkip()
				EndDo
			EndIf
	
			If (nEntradas + nSalidas) > 0
				oSection1:Finish()
				oSection2:Finish()
				oSection3:Finish()
				oReport:ThinLine()		
	
				If lQuery
					SB1->(DbSkip())
				EndIf   
			Else
				SB1->(DbSkip())
			EndIf
		EndDo
	EndIf

	If AllTrim(str(MV_PAR16)) $ "1|3"  // - IMPRESSÃO DO ARQUIVO MAGNETICO
		IF MSGYESNO(STR0084) //"¿Desea generar el Archivo Magnético?"  	   
			If	MV_PAR14 == 1	   			
				MsgAlert(STR0081)  //"Para la emisión del archivo .TXT, es necesario que la pregunta ¿Lista para S/Movim? esté como No. El archivo no seimprimirá"
			Else
				Processa({|| GerArq(AllTrim(MV_PAR17))}, STR0085, STR0086, .T. ) //"Espere..." - "Generando Archivo Magnético..."
			EndIf
		Endif
	EndIf
	dbSelectArea("SB1")
	DbClearFilter()
	dbSetOrder(1)//B1_FILIAL+B1_COD

	dbSelectArea("TRB")
	dbCloseArea()

	If lQuery
		If oTmpTable <> Nil
			oTmpTable:Delete()
			oTmpTable := Nil
		EndIf
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MTR263Dev³ Autor ³ Rodrigo de A. Sartorio³ Data ³ 17/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Avalia se item pertence a uma nota de devolu‡ao             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR263                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MTR263Dev()
	
	Local cAlias	:= Alias()
	Local lRet		:= .F.

	If cAlias == "SD1"
		dbSelectArea("SF1")
		dbSeek(cFilial+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA)
		If SF1->F1_TIPO == "D"
			lRet := .T.
		EndIf
	ElseIf cAlias == "SD2"
		dbSelectArea("SF2")
		dbSeek(cFilial+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
		If SF2->F2_TIPO == "D"
			lRet := .T.
		EndIf
	EndIf
	
	dbSelectArea(cAlias)
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MTR263VAlm ³ Autor ³ Lucas                 ³ Data ³19/02/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida Almoxarifado do KARDEX com relacao a custo unificado ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR263                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MTR263VAlm()
	
	Local lRet		:= .T.
	Local cConteudo	:= &(ReadVar())
	Local nOpc		:= 2
	Local lCusUnif	:= IIf(FindFunction("A330CusFil"),A330CusFil(),GetMV("MV_CUSFIL",.F.)) //Verifica se utiliza custo unificado por Empresa/Filial
	
	If lCusUnif .And. cConteudo != "**"
		nOpc := Aviso(STR0035,STR0036,{STR0037,STR0038})	//"Aten‡„o"###"Ao alterar o almoxarifado o custo medio unificado sera desconsiderado."###"Confirma"###"Abandona"
		If nOpc == 2
			lRet := .F.
		EndIf
	EndIf
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MTR263NFExp ³ Autor ³Lucas				 ³ Data ³18/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega arquivo TRB com resultado da Query                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR263                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MTR263FillTrb(aCampos)

	Local aOrdem	:= {}

	If Select("TRB") > 0
		TRB->(DbCloseArea())
	EndIf
	
	If mv_par12 == 1
		aOrdem := {"FILIAL", "PRODUTO", "EMISSAO", "TES"}
	Else
		aOrdem := {"PRODUTO", "SEQCALC", "TES"}
	Endif
	
	oTmpTable := FWTemporaryTable():New("TRB")
	oTmpTable:SetFields(aCampos)
	oTmpTable:AddIndex("IN1", aOrdem)
	oTmpTable:Create()

	DbSelectArea("TRC")
	DbGoTop()
	While !Eof()
		DbSelectArea("TRB")
		Reclock("TRB",.T.)
		Replace 	FILIAL 		With	TRC->FILIAL
		Replace 	PRODUTO 	With	TRC->PRODUTO
		Replace 	EMISSAO 	With	TRC->EMISSAO
		Replace 	SEQCALC 	With	TRC->SEQCALC
		Replace 	NUMSEQ 		With	TRC->NUMSEQ
		Replace 	TES 		With	TRC->TES
		Replace 	CF 			With	TRC->CF
		Replace 	TIPODOC 	With	If(AllTrim(TRC->TIPODOC) $ "FT|NF","FAC",TRC->TIPODOC)
		Replace 	NUMDOC 		With	TRC->NUMDOC
		Replace 	SERIE 		With	TRC->SERIE
		Replace 	QUANT 		With	TRC->QUANT
		Replace 	CUSTOTAL 	With	TRC->CUSTOTAL
		Replace 	CLIFOR	 	With	TRC->CLIFOR
		Replace 	LOJA		With	TRC->LOJA
		Replace 	NODIA		With	TRC->NODIA
		Replace		SERIE2		With    TRC->SERIE2
		Replace 	DTDIGIT1	With	TRC->DTDIGIT1
		Replace		SERIE3		With    TRC->SERIE3
		MsUnLock()
		DbSelectArea("TRC")
		DbSkip()
	EndDo
	
Return  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Cabec263   ³ Autor ³ Bruno Schmidt       ³ Data ³ 15/06/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±ºDesc.     ³Cria o cabecalio da rotia		                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATR262                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Cabec263( oReport )
	
	Local aArea		:= GetArea()
	Local aCabec	:= {}
	Local cChar		:= chr(160)  // caracter dummy para alinhamento do cabeçalho
	Local cDescrP6	:= ''
	Local cPERIODO	:= ''
	
	SX3->( DbSetOrder(2) )
	SX3->( MsSeek( "A1_CGC" , .T.))

	cPERIODO := dtoC(mv_par05)+" a "+DtoC(mv_par06) 

	If SM0->(Eof())                                
		SM0->( MsSeek( cEmpAnt + cFilAnt , .T. ))
	Endif

	If SX5->(dbSeek(xFilial("SX5")+"P6"+Alltrim( MV_PAR13 )))
		cDescrP6 := SUBSTR(TRIM(X5Descri()),1,26)
	EndIf

	aCabec :=	{"__LOGOEMP__" , cChar + "         " + "         " + cChar + RptFolha +;
	 			TRANSFORM(oReport:Page(),'999999'), cChar + "         " + "         " + cChar, ;
				UPPER(AllTrim(titulo)), STR0054 + cPERIODO, " RUC.: " + SM0->M0_CGC,;
				STR0061 +Trim(SM0->M0_NOMECOM),;   // "Apellidos y nombres, Denominación o razón social: "####" / Filial:" + STR0062 + Trim(SM0->M0_FILIAL)
				"__NOTRANSFORM__"+ STR0015 + SM0->M0_ENDCOB+cChar,; // "Establecimiento(1): "
				STR0016 +Alltrim( MV_PAR13 )+' - '+AllTrim(cDescrP6)+cChar} // "Método de Valuación:"

	RestArea(aArea)

Return aCabec

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SelLocal ³ Autor ³ MicroSiga			    ³ Data ³03.10.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Seleciona armazens										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR263                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SelLocal(cLocal1)  // Seleciona Armazem.

	Local oDlg		:= Nil
	Local cTitulo	:= STR0075 //"Selecione os Armazéns "
	Local oOk		:= LoadBitmap( GetResources(), "CHECKED" )
	Local oNo		:= LoadBitmap( GetResources(), "UNCHECKED" )
	Local oChk1		:= Nil
	Local oChk2		:= Nil
	Local nOpc		:= 0
	Local nX		:= 0
	Local cTmpSB2Fil := ""

	Private oLbx	:= Nil
	Private lMark	:= .F.
	
	//+-----------------------------------------------+
	//| Monta a tela para usuario visualizar consulta |
	//+-----------------------------------------------+
	IF cLocal1 == '**'
		
		cLocal1	:= "("
		aLocal	:= {}

		cSql003:=""
		cSql003+= " SELECT DISTINCT B2_LOCAL LOCAL1  "
		cSql003+= " FROM "+ RetSqlName("SB2") + " SB2"
	    cSql003+= " WHERE SB2.B2_FILIAL " + GetRngFil( aSelFil, "SB2", .T., @cTmpSB2Fil ) 
		cSql003+= " AND SB2.D_E_L_E_T_ = ' ' "
		cSql003+= " AND SB2.B2_LOCAL <> '  '    "
	
		cSql003+= " UNION "
		cSql003+= " SELECT DISTINCT B9_LOCAL LOCAL1  "
		cSql003+= " FROM "+ RetSqlName("SB9") + " SB9"
	    cSql003+= " WHERE SB9.B9_FILIAL " + GetRngFil( aSelFil, "SB9", .T., @cTmpSB2Fil ) 
		cSql003+= " AND SB9.D_E_L_E_T_ = ' ' "
		cSql003+= " AND SB9.B9_LOCAL <> '  '    "
		cAliasTSB2 := GetNextAlias()

		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql003 ), cAliasTSB2,.T.,.T.)
		(cAliasTSB2)->(dBGotop())
		WHILE !EOF()
			aAdd(aLocal, { .F., (cAliasTSB2)->LOCAL1,STR0055+(cAliasTSB2)->LOCAL1}) // 'ARMAZEM '
			DBSKIP()
		ENDDO

		IF Select( cAliasTSB2 ) > 0
			dbSelectArea( cAliasTSB2 )
			dbCloseArea()
		EndIf

		DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,500 PIXEL

		@10,10 LISTBOX oLbx FIELDS HEADER " ", STR0056, STR0057;  // "Codigo"####"Descricao"
			SIZE 230,095 OF oDlg PIXEL ON dblClick(aLocal[oLbx:nAt,1] := !aLocal[oLbx:nAt,1])

		oLbx:SetArray( aLocal )
		oLbx:bLine := {|| {Iif(aLocal[oLbx:nAt,1],oOk,oNo),;
		aLocal[oLbx:nAt,2],;
		aLocal[oLbx:nAt,3]}}

		DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION (nOpc := 1, oDlg:End()) ENABLE OF oDlg
		ACTIVATE MSDIALOG oDlg CENTER

		If nOpc == 1 .And. Len(aLocal) >= 1
			For nX:=1 To Len(aLocal)
				If aLocal[nX,1]
					cLocal1 += "'" + aLocal[nX,2] + "',"
				EndIf
			Next nX
		Endif
		cLocal1 := SUBSTR(cLocal1, 1, len(alltrim(cLocal1)) - 1) + ')'
	ELSE
		aAdd(aLocal, {.T., cLocal1,''})
		cLocal1 := "('" + PADR(cLocal1, nTamLocal) + "')"
	ENDIF
	IF cLocal1 == '(' .OR. EMPTY(cLocal1)
		aAdd(aLocal, {.T., PADR('01', nTamLocal), ''})
		cLocal1 := "('" + PADR('01', nTamLocal) + "')"
	Endif
	
Return (cLocal1)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SelLocal ³ Autor ³ MicroSiga			    ³ Data ³03.10.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Seleciona armazens										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR263                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LocFilial(cLocal1,cFilsel)  // Seleciona Armazem.

Local aAreaSb2  := GetArea()
Local cAliasTSB2 := ""

//+-----------------------------------------------+
//| Monta a tela para usuario visualizar consulta |
//+-----------------------------------------------+

aLocalFiR:={}

cSql003:=""
cSql003+= " SELECT DISTINCT B2_LOCAL LOCAL1  "
cSql003+= " FROM "+ RetSqlName("SB2") + " SB2"
cSql003+= " WHERE SB2.B2_FILIAL = '" + cFilsel +"'"
cSql003+= " AND SB2.D_E_L_E_T_ = ' ' "
cSql003+= " AND SB2.B2_LOCAL IN "+MV_PAR07+"  "
	
cSql003+= " UNION "
cSql003+= " SELECT DISTINCT B9_LOCAL LOCAL1  "
cSql003+= " FROM "+ RetSqlName("SB9") + " SB9"
cSql003+= " WHERE SB9.B9_FILIAL = '" + cFilsel + "'"
cSql003+= " AND SB9.D_E_L_E_T_ = ' ' "
cSql003+= " AND SB9.B9_LOCAL IN "+MV_PAR07+"  "
cAliasTSB2 := GetNextAlias()

dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql003 ), cAliasTSB2,.T.,.T.)
(cAliasTSB2)->(dBGotop())
WHILE ! EOF()
	aAdd(aLocalFiR, { .T., (cAliasTSB2)->LOCAL1,STR0055+(cAliasTSB2)->LOCAL1}) // 'ARMAZEM '
	DBSKIP()
ENDDO

IF Select( cAliasTSB2 ) > 0
	dbSelectArea( cAliasTSB2 )
	dbCloseArea()
EndIf

RestArea( aAreaSb2 )

Return(aLocalFiR)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fTabla5  ³ Autor ³ Ricardo Berti         ³ Data ³12.11.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Obtem cod. SUNAT Tabla 5 - Tipos de Existencia             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC2 := fTabla5(ExpC1)				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1: Tipo de Material Protheus (SX5-Tab.02)			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC2: Tipo de Existencia SUNAT      					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR263                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fTabla5(cTipo)

	Local cTipoS := ""
	Default cTipo := ""

	Do Case
		Case cTipo == "ME" // MERCADERIA
			cTipoS := "01"
		Case cTipo == "PA" // PRODUCTO TERMINADO
			cTipoS := "02"
		Case cTipo $ "MC|MP|PI|PP" // MATERIAS PRIMAS Y AUXILIARES - MATERIALES
			cTipoS := "03"
		Case cTipo == "EM" // ENVASES Y EMBALAJES
			cTipoS := "04"
		Case cTipo == "OI" // SUMINISTROS DIVERSOS
			cTipoS := "05"
		Otherwise // Otros (Especificar)
			// AI BN GG MO PV SL SP
			cTipoS := "99 - " + Trim(Posicione("SX5",1,xFilial("SX5") + "02" + cTipo, "X5_DESCSPA"))
	EndCase
	
Return (cTipoS)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fTabla6  ³ Autor ³ Ricardo Berti         ³ Data ³12.11.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Obtem codigo SUNAT Tabla 6 - Unidades de Medida 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC2 := fTabla6(ExpC1)				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1: Unidade de Medida Protheus (SAH)					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC2: Unidade de Medida SUNAT       					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR263                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fTabla6(cUMedida)

	Local cUM := ""
	Default cUMedida := ""

	Do Case
		Case cUMedida == "KG"	// KILOGRAMOS
			cUM := "01"
		Case cUMedida == "LB"	// LIBRAS
			cUM := "02"
		Case cUMedida == "TL"	// TONELADAS LARGAS
			cUM := "03"
		Case cUMedida == "TM"	// TONELADAS METRICAS
			cUM := "04"
		Case cUMedida == "TC"	// TONELADAS CORTAS
			cUM := "05"
		Case cUMedida == "G "	// GRAMOS
			cUM := "06"
		Case cUMedida == "UN"	// UNIDADES
			cUM := "07"
		Case cUMedida == "L "	// LITROS
			cUM := "08"
		Case cUMedida == "GL"	// GALONES
			cUM := "09"
		Case cUMedida == "BR"	// BARRILES
			cUM := "10"
		Case cUMedida == "LT"	// LATAS
			cUM := "11"
		Case cUMedida == "CX"	// CAJAS
			cUM := "12"
		Case cUMedida == "MI"	// MILLARES
			cUM := "13"
		Case cUMedida == "M3"	// METROS CUBICOS
			cUM := "14"
		Case cUMedida == "MT"	// METROS
			cUM := "15"
		Otherwise	// Otros (Especificar)
			cUM := "99 - "+Trim(POSICIONE("SAH",1,xFilial("SAH")+cUMedida,"AH_DESCES"))
	EndCase
	
Return (cUM)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M263SemMov ³ Autor ³ MicroSiga           ³ Data ³28/04/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tratamento para produtos sem movimento                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M263SemMov()

	Local cQuery := ""
	Local aArea  := GetArea()
	Local cAliPr := GetNextAlias()

	cQuery := "SELECT B1_COD FROM " + RetSqlName("SB1") + " "
	cQuery += "WHERE B1_FILIAL = '" + xFilial("SB1") + "' "
	cQuery += "AND B1_COD >= '" + mv_par01 + "' AND B1_COD <= '" + mv_par02 + "' AND D_E_L_E_T_ = ''"

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cAliPr, .T., .T.)

	While !(cAliPr)->(Eof())
		If !(TRB->(MsSeek((cAliPr)->B1_COD)))
			RecLock("TRB",.T.)
			TRB->PRODUTO := (cAliPr)->B1_COD
			TRB->NUMDOC  := "***SEM-MOV***"
			TRB->(MsUnlock())
		EndIf
		(cAliPr)->(dbSkip())
	EndDo
	(cAliPr)->(DbCloseArea())

	RestArea(aArea)
	
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao     ³ GerArq   ³ Autor ³                     ³ Data ³16.02.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao  ³ Arquivo magnético do Registro de Inventário Valorizado     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cDir - Diretorio de criacao do arquivo.                    ³±±
±±³            ³ cArq - Nome do arquivo com extensao do arquivo.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno    ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Fiscal Peru - Registro de Inventário - Arquivo Magnetico   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GerArq(cDir)

Local cLin     := ""
Local cSep     := "|"
Local nCont    := 0
Local cArq     := ""
Local dDtDigit := CTOD("  /  /  ")
Local cExisten := " "
Local nSecNodia		:= 0
Local cNodiaAnt		:= "XX"
Local nCusIni  := 0
Local cCusInic := 0
Local cSerKINV		:= SuperGetMv("MV_SERKINV", .F., "")
Local cSerKTM		:= SuperGetMv("MV_SERKTM", .F., "")
Local cFilialProd	:= ""
Local cNodia := ""   
Local cNodiaM := ""
Local cNodia1:=""
Local cNodia2:=""
Local nTam1    := 1
Local nCont1    := 0
Local cSerNfRcn := ""
Local cSerieNfR	:= ""
Local lSerie2	:= GetNewPar("MV_LSERIE2",.F.)

Private lUsaCodBar := SuperGetMv("MV_USACBAR" ,.F.,.F.) 
Private lusaTsx5	:= SuperGetMv("MV_USATSX5" ,.F.,.F.) 
Private nHdl		:= 0
Private cQuantT		:= 0
Private cQuantTo	:= 0
Private nCustoTo	:= 0

FOR nCont:=LEN(AllTrim(cDir)) TO 1 STEP -1
	IF SUBSTR(cDir,nCont,1)=='\'
		cDir:=Substr(cDir,1,nCont)
		EXIT
	ENDIF
NEXT

// Nome do arquivo TXT a ser impresso
cArq += "LE"                            // Fixo  'LE'
cArq +=  AllTrim(SM0->M0_CGC)           // Ruc
cArq +=  AllTrim(Str(Year(MV_PAR06)))   // Ano
cArq +=  AllTrim(Strzero(Month(MV_PAR06),2))  // Mes
cArq +=  "00"                            // Fixo '00'
cArq += "130100"                         // Fixo '130100' 
cArq += "00"                             // Fixo '00'
cArq += "1"
cArq += "1"
cArq += "1"
cArq += "1"
cArq += ".TXT" // Extensao

nHdl := fCreate(cDir+cArq)
If nHdl <= 0
	ApMsgStop(STR0087) //"Ha ocurrido un error al generar el archivo, intente nuevamente."
Else
				
	dbSelectArea("TRB")
	TRB->(dbGoTop())
	If TRB->(!EOF()).And. MV_PAR14 == 2
		GenSldIni(TRB->PRODUTO)
	EndIF
	Do While TRB->(!EOF()).And. MV_PAR14 == 2
	
		cLin:=""
		cProduto := TRB->PRODUTO
		If cFilialProd <> TRB->FILIAL	
			cFilialProd := TRB->FILIAL
			cEstmento := IIF(ALLTRIM(MV_PAR05) == "",IIf(SM0->(DbSeek(cEmpAnt+TRB->FILIAL)),IIF(ALLTRIM(SM0->M0_INSC)<>"",ALLTRIM(SM0->M0_INSC),"DEF VACIO"),"FILIAL INVALIDA"),MV_PAR05)
		EndIF		
		nCusto := 0
		dDtDigit := TRB->DTDIGIT1
		nCusIni  := 0
		cNodia:=AllTrim(TRB->NODIA)		
		nCont1++
		cNodiaM := "M"+ Strzero(nCont1,9)   
		//Mudar o Numero do correlativo
		If ExistBlock('MTR263CO')
			cNodia := Execblock('MTR263CO',.F.,.F.,cNodia1)        
			cNodia1:=cNodia
		EndIf    
                                                                                   
		If ExistBlock('MTR263CM')
			cNodiaM := Execblock('MTR263CM',.F.,.F.,cNodia2)     
			cNodia2:=cNodiaM
		EndIf  
		// - 01 Periodo	
		cLin += SubStr(DTOS(Emissao),1,6)+"00"
		cLin += cSep
				
		// - 02 Código Único de la Operación (CUO)										
		cLin += cNodia
		cLin += cSeP
					
		// - 03 correlativo 	
		If !Empty (AllTrim(TRB->NODIA)) .and. cNodiaAnt <> AllTrim(TRB->NODIA)
			cNodiaAnt := AllTrim(TRB->NODIA)
			nSecNodia := 0
			cLin += "M"+StrZero(++nSecNodia,5)
		ElseIf !Empty (AllTrim(TRB->NODIA)) .and. cNodiaAnt == AllTrim(TRB->NODIA)
			cLin += "M"+StrZero(++nSecNodia,5)
		Else
			cLin += ""	
		EndIf
					
		cLin += cSeP
							
		// - 04 Estabelecimento		
		cLin += AllTrim(cEstmento)
		cLin += cSep
						
		// - 05 Código del catálogo utilizado tabela 13 -  USAR 3(EAN) OU 9(OUTROS)	
	 	lCodBar:=.F. 
	 	SB1->(DbSetOrder(1))
		SB1->(MsSeek(xFilial("SB1")+TRB->PRODUTO))
		If SB1->B1_CODBAR <> " " .AND. lUsaCodBar
			lCodBar:=.T.
			cLin += "3"
		Else
			cLin += "9"	
		EndIf	
		cLin += cSep	 
		
		// - 06 Tipo de existencia  - tabela 5, Creado en el UPDEST43		  
		cLin += AllTrim(SB1->B1_TIPOEX)					
		cLin += cSeP  
				  
		// - 07 Código propio de la existencia correspondiente al catálogo señalado en el campo 5. 	  
		If lCodBar
			cLin += AllTrim(SB1->B1_CODBAR)
		Else
			cLin += AllTrim(TRB->PRODUTO)	
		EndIf	
		cLin += cSep
		
		// - 08 Código de la existencia, de acuerdo al Catálogo de Bienes, Servicios y Obras (*) - UPDEST43
		SB5->(DbSetOrder(1)) //B1_FILIAL+B1_COD
		If ALLTRIM(xFilial("SB5")) <> ""
			SB5->(DbSeek(TRB->FILIAL+TRB->PRODUTO))
		Else
			SB5->(DbSeek(xFilial("SB5")+TRB->PRODUTO))											
		EndIF

		cLin += ""
		cLin += cSep
		
		// - 09 Fecha de emisión del documento de traslado, comprobante de pago, documento interno o similar				
		cLin += SubStr(DTOC(Emissao),1,6)+SubStr(DTOS(Emissao),1,4)
		cLin += cSeP    
			
		// - 10 Tipo del documento de traslado, comprobante de pago, documento interno o similar TABELA 10			  
		If AllTrim(TRB->TIPODOC) $ "NDI" 
          cLin +="07"
        ElseIf AllTrim(TRB->TIPODOC) $ "FAC" 
       
			// ----------------------------------------------------------------------------------- //
			// Adicionado por SISTHEL para impresion de la serie 3 ( campo customizado )		   //
			// Adicionada a serie 12 para series de etiquetadoras								   //
			// ----------------------------------------------------------------------------------- //
			If TRB->TES > "500" // Documentos de Salida
		
				SFP->( dbSetOrder(5) )	//FP_FILIAL, FP_FILUSO, FP_SERIE, FP_ESPECIE
				If SFP->( dbSeek( xFilial("SFP")+TRB->FILIAL+TRB->SERIE+"1" ) )
					If Len(Alltrim((SFP->FP_YSERIE))) <= 4
						cLin +="01"
					Else
						cLin +="12"
					EndIf
				Else
					If SFP->( dbSeek( xFilial("SFP")+TRB->FILIAL+TRB->SERIE+"6" ) )
						If Len(Alltrim((SFP->FP_YSERIE))) <= 4
							cLin +="03"
						Else
							cLin +="12"
						EndIf
					Else
						cLin +="01"
					EndIf
				EndIf
				
			Else
				cLin +="01"
			EndIf
          	
        ElseIf AllTrim(TRB->TIPODOC) $ "RCN/RTS/RTE/RCD" 
          cLin +="09"
        ElseIf AllTrim(TRB->TIPODOC) $ "NDC" 
          cLin +="08"		      
        ElseIf AllTrim(TRB->TIPODOC) $ "NCC" 
          cLin +="07"
	    Else	
		  cLin +="00"
	    EndIf	
  					   
		cLin += cSeP 
		  		
		// - 11 Número de serie del documento de traslado, comprobante de pago, documento interno o similar
		// ----------------------------------------------------------------------------------- //
		// Adicionado por SISTHEL para impresion de la serie 3 ( campo customizado )		   //
		// ----------------------------------------------------------------------------------- //
		_cSerieNf := ""

		If TRB->TES > "500" // Documentos de Salida
		
			SFP->( dbSetOrder(5) )	//FP_FILIAL, FP_FILUSO, FP_SERIE, FP_ESPECIE
			If SFP->( dbSeek( xFilial("SFP")+TRB->FILIAL+TRB->SERIE+"1" ) )
				If !Empty(SFP->FP_YSERIE)
					_cSerieNf := Alltrim(SFP->FP_YSERIE)
				EndIf
			Else
				If SFP->( dbSeek( xFilial("SFP")+TRB->FILIAL+TRB->SERIE+"6" ) )
					If !Empty(SFP->FP_YSERIE)
						_cSerieNf := Alltrim(SFP->FP_YSERIE)
					EndIf
				EndIf
			EndIf
		Else 
			_cSerieNf := Alltrim(TRB->SERIE3)
		EndIf

		If Empty(_cSerieNf)
			If lSerie2 .And. !Empty(AllTrim(TRB->SERIE2))
				_cSerieNf := AllTrim(TRB->SERIE2)
			Elseif  !Empty(AllTrim(TRB->SERIE))
				_cSerieNf := AllTrim(TRB->SERIE)
			Else
				_cSerieNf := "0"
			EndIf
		Endif
              
		If Alltrim(TRB->NUMDOC) $ "INVENT" .AND. Alltrim(TRB->CF) $ "DE0|RE0"
	    	_cSerieNf :=  Alltrim(cSerKINV)
		Elseif Alltrim(TRB->CF) $ "DE0|DE1|DE4|DE6|ER0|PR0|RE0|RE1|RE4|RE6"
			_cSerieNf :=  Alltrim(cSerKTM)
		EndIf

		If Len(Alltrim(_cSerieNf))==3
			cLin += "0"+_cSerieNf
		Else
			cLin += _cSerieNf
		EndIf
		cLin += cSeP 
																		  																						  
		// - 12 Número del documento de traslado, comprobante de pago, documento interno o similar 
		If !Empty (AllTrim(TRB->NUMDOC)) 
			cLin += Right(AllTrim(TRB->NUMDOC),8)
		Else
			cLin += "0"	
		EndIf		
		cLin += cSeP					  
								  										  
		// - 13 Tipo de operación efectuada - TABELA 12, Creado en el UPDEST43  				  
		aArea:=Getarea()					
		If AllTrim(TRB->TIPODOC) $ "REM|NF|FAC|RCN"
			dbSelectArea("SF4")
			Dbsetorder(1) //F4_FILIAL+F4_CODIGO
			If dbseek(cFilial+TRB->TES)
				cLin += AllTrim(SF4->F4_TPOP)
			EndIf 
		Else
			cLin +="99"
		EndIf
        RestArea(aArea)					
		cLin += cSeP
		
		// - 14 Descripción de la existencia P7 - Tabela 05 da Existencia, Creado en el UPDEST43  					 				
		SX5->(DBSetOrder(1))
		SX5->(MsSeek(xFilial("SX5")+"P7"+SB1->B1_TIPOEX))

		If lUsaTSX5
			cExisten := IIf(SX5->(Found()),Trim(X5Descri())," ")  
		Else
			cExisten := SUBSTR(SB1->B1_DESC,1,80)
		EndIf
		cLin += cExisten
		
		cLin += cSeP 
		  
		// - 15 Código Unidade de Medida TABELA 6, Creado en el UPDEST43	  													
		cLin += AllTrim(SB5->B5_UNSUNAT)					
		cLin += cSeP 
								
		// - 16 Código del Método de valuación de existencias aplicado - tabela 14	
		cLin += AllTrim(STR(VAL(MV_PAR13)))					
		cLin += cSeP 
	
		// - 17 Cantidad de unidades físicas del bien ingresado
		If AllTrim(TRB->TES) <= "500" 										
			cLin += AllTrim(StrTran(Transform(TRB->QUANT,"@E 9999999999.99"),",","."))			
		Else
			cLin += "0.00"
		Endif	
		cLin += cSeP 
	
		// - 18 Costo unitario del bien ingresado. 1.	Obligatorio si campo 17 <> '0.00' / 2.	Positivo o '0.00'
		SB1->(DbSetOrder(1)) //B1_FILIAL+B1_COD 
		SB1->(MsSeek(xFilial("SB1")+TRB->PRODUTO))				
		If TRB->QUANT != 0 .And. AllTrim(TRB->TES) <= "500"		       	
			nCusto := Round(TRB->CUSTOTAL,aTamT[2])/QUANT
			cLin += AllTrim(StrTran(Transform(nCusto,"@E 99999999.99"),",","."))
		ElseIf TRB->QUANT != 0 .And. AllTrim(TRB->TES) > "500"
			nCusto := Round(TRB->CUSTOTAL,aTamT[2])/TRB->QUANT
			cLin += "0.00"
		Else	
			cLin += "0.00"	
		EndIf	

		cLin += cSeP
		
		// - 19 Costo total del bien ingresado, 2.	Producto del campo 17 y del campo 18
		If AllTrim(TRB->TES) <= "500"
			cLin += AllTrim(StrTran(Transform(TRB->CUSTOTAL,"@E 999999999999.99"),",","."))
		Else
			cLin += "0.00"
		Endif	
		cLin += cSeP
		
		// - 20 Cantidad de unidades físicas del bien retirado. 2.	Negativo o '0.00' // validar se a TES atualiza estouque ou não			
		If AllTrim(TRB->TES) > "500" .And. TRB->QUANT < 0 	
			cLin += (AllTrim(StrTran(Transform(TRB->QUANT,"@E 999999999999.99"),",",".")))					
		Else
			cLin += "0.00"
		Endif	
		cLin += cSeP
		
		// - 21 Costo unitario del bien retirado. 1.	Obligatorio si campo 20 <> '0.00'	
		If AllTrim(TRB->TES) > "500"
			cLin += AllTrim(StrTran(Transform(nCusto,"@E 999999999999.99"),",","."))
		Else
			cLin += "0.00"
		Endif	
		cLin += cSeP

		// - 22 Costo total del bien retirado. 2.	Producto del campo 20 y del campo 21. 3.	Excepcionalmente puede ser positivo
		If AllTrim(TRB->TES) > "500"
			cLin += AllTrim(StrTran(Transform(TRB->CUSTOTAL,"@E 999999999999.99"),",","."))
		Else
			cLin += "0.00"
		Endif	
		cLin += cSeP 
						
		// - 23 Cantidad de unidades físicas del saldo final. Excepcionalmente puede ser negativo		
		If AllTrim(TRB->TES) <= "500"
			cQuantT  := TRB->QUANT
			cCusInic := 0
			cQuantTo += cQuantT += cCusInic
			nCustoTo += round(TRB->CUSTOTAL,aTamT[2])
			cLin += AllTrim(StrTran(Transform(cQuantTo,"@E 999999999999.99"),",","."))
		Else
			cQuantT  := TRB->QUANT
			cCusInic := 0
			cQuantTo -= cQuantT -= cCusInic
			nCustoTo -= round(TRB->CUSTOTAL,aTamT[2])
			cLin += AllTrim(StrTran(Transform(cQuantTo,"@E 999999999999.99"),",","."))
		EndIf	
	 	cLin += cSeP
	 					
	 	// - 24 Costo unitario del saldo final. Obligatorio si campo 23 <> '0.00' . Positivo o '0.00'
		nCustoUniT := round(nCustoTo/cQuantTo,aTamT[2])
		cLin += AllTrim(StrTran(Transform( round(nCustoUniT,aTamT[2]),"@E 99999999.99"),",","."))								 		
	 	cLin += cSeP	
	 				
	 	// - 25 Costo total del saldo final. Producto del campo 23 y del campo 24. Excepcionalmente puede ser negativo
	 	cLin += AllTrim(StrTran(Transform(nCustoTo,"@E 999999999999.99"),",","."))						 	
	 	cLin += cSeP 		
	 		 				  					
		// - 26 Indica el estado de la operación
		//	'1' cuando la operación corresponde al periodo Registrar 
		//	'8' cuando la operación corresponde a un periodo anterior y NO ha sido anotada en dicho periodo 
		//	'9' cuando la operación corresponde a un periodo anterior y SI ha sido anotada en dicho periodo."

		If dDtDigit >= MV_PAR05 .And. dDtDigit <= MV_PAR06 
			cLin += "1"
		Else	
			cLin += "8"
		EndIf
						
		cLin += cSeP 
								
		cLin += chr(13)+chr(10) // QUEBRA LINHA 
		
		fWrite(nHdl,cLin)
		TRB->(DbSkip())
		
		cCusInic := 0			
		If AllTrim(TRB->PRODUTO) <> AllTrim(cProduto)// Zera totalizadores do Custo Total		
			cQuantT := 0
			cQuantTo:= 0	
			cCusInic := 0						 				 	
			nCustoTo := 0
			GenSldIni(TRB->PRODUTO)				 				 	
		EndIf 	
	
	EndDo	
	fClose(nHdl)
	MsgInfo(STR0080, STR0088) //"El archivo de texto, se ha generado correctamente." - "Generación de Archivo Magnético"
EndIf
Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VerPerg  ³ Autor ³                       ³ Data ³12.02.2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar código do estabelecimento                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Fiscal Peru - Registro de Inventário - Arquivo Magnetico   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VerPerg()

Local oReport

Aviso(STR0077,STR0078,{STR0079},2) //"Aviso" - "Código de establecimiento debe tener como mínimo 4 y como máximo 7 dígitos, para ser generado." - "OK"

Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GenSldIni³ Autor ³Cesar Bautista         ³ Data ³12.02.2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Genera el Saldo Inicial por Empresa.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Fiscal Peru - Registro de Inventário - Arquivo Magnetico   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GenSldIni(cCodProd)

Local aAreaSb9	:= GetArea()
Local cFilProd	:= ""
Local cLin		:= ""
Local cSep		:= "|"
Local nX		:= 0
Local ny		:= 0

cQuantTo := 0
nCustoTo := 0

For nX := 1 To Len(aSelFil)

	aSalAtu   := {0,0,0,0,0,0,0}
	nQtini :=0
	nSalIni:=0

    aLocalFiR := LocFilial(mv_par07,aSelFil[nX])
	     
	For ny:=1 To Len(aLocalFiR)
		IF aLocalFiR[ny,1]
		   aSalatu1:=CalcEst(cCodProd,aLocalFiR[ny,2],MV_PAR05,aSelFil[nX])
		   nQtIni +=aSalAtu1[1]           // QUANTIDADE 
		   nSalIni+=aSalAtu1[MV_PAR10+1]  // VALOR 
		ENDIF
	Next     
	
	aSalAtu[1]         +=nQtIni
	aSalAtu[mv_par10+1]+=nSalIni

	If nQtIni <> 0

		cLin:=""
		If cFilProd <> aSelFil[nX]
			cFilProd := aSelFil[nX]
			cEstmento := IIF(ALLTRIM(MV_PAR15) == "",iif(SM0->(DbSeek(cEmpAnt+aSelFil[nX])),IIF(ALLTRIM(SM0->M0_INSC)<>"",ALLTRIM(SM0->M0_INSC),"DEF VACIO"),"FILIAL INVALIDA"),MV_PAR15)
		EndIF	

		nCusto := 0
		nCusIni  := nSalIni
				
		// - 01 Periodo
		cLin += SubStr(DTOS(MV_PAR05),1,6)+"00"
		cLin += cSep
				
		// - 02 Código Único de la Operación (CUO)									
		cLin += AllTrim("SLDINI")
		cLin += cSeP
					
		// - 03 correlativo 				
		cLin += "M"+StrZero(++nInd,5)
			
		cLin += cSeP
					
		// - 04 Estabelecimento		
		cLin += AllTrim(cEstmento)
		cLin += cSep
						
		// - 05 Código del catálogo utilizado tabela 13 -  USAR 3(EAN) OU 9(OUTROS)			 	
	 	lCodBar:=.F. 
	 	SB1->(DbSetOrder(1)) //B1_FILIAL+B1_COD
		SB1->(MsSeek(xFilial("SB1") + cCodProd))
	 	If SB1->B1_CODBAR <> " " .AND. lUsaCodBar
			lCodBar:=.T.
			cLin += "3"
		Else
			cLin += "9"	
		EndIf	
		cLin += cSep	 
		
		// - 06 Tipo de existencia  - tabela 5, Creado en el UPDEST43						  
		cLin += AllTrim(SB1->B1_TIPOEX)					
		cLin += cSeP  
				  
		// - 07 Código propio de la existencia correspondiente al catálogo señalado en el campo 5. 					  
		If lCodBar
			cLin += AllTrim(SB1->B1_CODBAR)
		Else
			cLin += AllTrim(cCodProd)
		EndIf	
		cLin += cSep
		
		// - 08 Código de la existencia, de acuerdo al Catálogo de Bienes, Servicios y Obras (*) - UPDEST43					  
		SB5->(DbSetOrder(1)) //B1_FILIAL+B1_COD
		If ALLTRIM(xFilial("SB5")) <> ""
			SB5->(DbSeek(aSelFil[nX]+cCodProd))
		Else
			SB5->(DbSeek(xFilial("SB5")+cCodProd))										
		EndIF

		cLin += ""
		cLin += cSep
		
		// - 09 Fecha de emisión del documento de traslado, comprobante de pago, documento interno o similar								
		cLin += SubStr(DTOC(MV_PAR05),1,6)+SubStr(DTOS(MV_PAR05),1,4)
		cLin += cSeP    
			
		// - 10 Tipo del documento de traslado, comprobante de pago, documento interno o similar TABELA 10			  			  
		cLin +="00"
 					   
		cLin += cSeP 
		  		
		// - 11 Número de serie del documento de traslado, comprobante de pago, documento interno o similar
		cLin += "0"

		cLin += cSeP 
																				  																						  
		// - 12 Número del documento de traslado, comprobante de pago, documento interno o similar 			
		cLin += "0"	
		cLin += cSeP					  
								  
		// - 13 Tipo de operación efectuada - TABELA 12, Creado en el UPDEST43			  				  
		cLin +="16"
		cLin += cSeP
		
		// - 14 Descripción de la existencia P7 - Tabela 05 da Existencia, Creado en el UPDEST43  						 				
		SX5->(DBSetOrder(1))
		SX5->(MsSeek(xFilial("SX5")+"P7"+SB1->B1_TIPOEX))

		If lusaTsx5
			cExisten := IIf(SX5->(Found()),Trim(X5Descri())," ")  
		Else
			cExisten := SUBSTR(SB1->B1_DESC,1,80)
		EndIf
		cLin += cExisten
		
		cLin += cSeP 
		  
		// - 15 Código Unidade de Medida TABELA 6, Creado en el UPDEST43	  												
		cLin += AllTrim(SB5->B5_UNSUNAT)					
		cLin += cSeP 
								
		// - 16 Código del Método de valuación de existencias aplicado - tabela 14	
		cLin += AllTrim(STR(VAL(MV_PAR13)))					
		cLin += cSeP 
	
		// - 17 Cantidad de unidades físicas del bien ingresado
		If nQtIni <> 0										
			cLin += AllTrim(StrTran(Transform(nQtIni,"@E 99999999.99"),",","."))
		Else
			cLin += "0.00"
		Endif	
		cLin += cSeP 
	
		// - 18 Costo unitario del bien ingresado. 1.	Obligatorio si campo 17 <> '0.00' / 2.	Positivo o '0.00'
		SB1->(DbSetOrder(1)) //B1_FILIAL+B1_COD
		SB1->(MsSeek(xFilial("SB1")+ cCodProd))
		If nQtIni != 0		       	
			nCusto := round(Round(nSalIni,aTamT[2])/nQtIni,aTamT[2])
			cLin += AllTrim(StrTran(Transform(nCusto,"@E 99999999.99"),",","."))
		Else
			cLin += "0.00"	
		EndIf	
		
		cLin += cSeP
		
		// - 19 Costo total del bien ingresado, 2.	Producto del campo 17 y del campo 18
		If nQtIni != 0
			cLin += AllTrim(StrTran(Transform(nSalIni,"@E 99999999.99"),",","."))
		Else
			cLin += "0.00"
		Endif	
		cLin += cSeP
		
		// - 20 Cantidad de unidades físicas del bien retirado. 2.	Negativo o '0.00' // validar se a TES atualiza estouque ou não
		cLin += "0.00"
		cLin += cSeP
		
		// - 21 Costo unitario del bien retirado. 1.	Obligatorio si campo 20 <> '0.00'	
		cLin += "0.00"
		cLin += cSeP

		// - 22 Costo total del bien retirado. 2.	Producto del campo 20 y del campo 21. 3.	Excepcionalmente puede ser positivo
		cLin += "0.00"
		cLin += cSeP 
						
		// - 23 Cantidad de unidades físicas del saldo final. Excepcionalmente puede ser negativo
		cQuantT  := round(nQtIni,aTamT[2])
		cCusInic := round(nSalIni,aTamT[2])
		
		cQuantTo += cQuantT 
		nCustoTo  += cCusInic
		cLin += AllTrim(StrTran(Transform(cQuantTo,"@E 99999999.99"),",","."))
	 	cLin += cSeP
	 					
	 	// - 24 Costo unitario del saldo final. Obligatorio si campo 23 <> '0.00' . Positivo o '0.00'
		nCustoUniT := round(round(nCustoTo,aTamT[2])/cQuantTo,aTamT[2])
	 	cLin += AllTrim(StrTran(Transform( nCustoUniT,"@E 99999999.99"),",","."))			 		
	 	cLin += cSeP	
	 				
	 	// - 25 Costo total del saldo final. Producto del campo 23 y del campo 24. Excepcionalmente puede ser negativo
	 	cLin += AllTrim(StrTran(Transform(nCustoTo,"@E 99999999.99"),",","."))						 	

	 	cLin += cSeP 		
	 		 				  					
		// - 26 Indica el estado de la operación
		//	'1' cuando la operación corresponde al periodo Registrar 
		//	'8' cuando la operación corresponde a un periodo anterior y NO ha sido anotada en dicho periodo 
		//	'9' cuando la operación corresponde a un periodo anterior y SI ha sido anotada en dicho periodo."
		cLin += "1"
		cLin += cSeP 						
		cLin += chr(13)+chr(10) // QUEBRA LINHA 

		fWrite(nHdl,cLin)
    EndIf
Next

RestArea(aAreaSb9)

Return
