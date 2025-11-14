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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATR263()        
Local oReport   := Nil
Local lOk		:= .T.
Local lImpR4	:= FindFunction( "TRepInUse" ) .And. TRepInUse()

Private titulo		:= STR0001
Private nomeprog	:= STR0005

//Determina o uso dos campos _SERIE2 para o Peru
Private lSerie2 := SF1->(FieldPos("F1_SERIE2")) > 0 .and.;
                   SF2->(FieldPos("F2_SERIE2")) > 0 .and.;
                   SF3->(FieldPos("F3_SERIE2")) > 0 .and.;
                   GetNewPar("MV_LSERIE2",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta Sx1 / SX5 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()
AjustaSX5()

If lOk .And. lImpR4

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
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

Local aOrdem    := {}
Local cTamD1Doc := TamSX3('D1_DOC')[1]
Local cPicD1Qt  := PesqPict("SD1","D1_QUANT" ,18)
Local cTamD1Qt  := TamSX3('D1_QUANT')[1]
Local cPicD1Cust:= PesqPict("SD1","D1_CUSTO",18)
Local cTamD1Cust:= TamSX3('D1_CUSTO')[1]
Local cPicD2Qt  := PesqPict("SD2","D2_QUANT" ,18)
Local cTamD2Qt  := TamSX3('D2_QUANT')[1]
Local cPicD2Cust:= PesqPict("SD2","D2_CUSTO1",18)
Local cTamD2Cust:= TamSX3('D2_CUSTO1')[1]
Local cPicB2Qt  := PesqPictQt("B2_QATU",18)
Local oSection1
Local oSection2
Local oSection3
Local oReport 
Local oCell        
Local cDesc1 := ""
Local cDesc2 := ""
Local cDesc3 := "" 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se utiliza custo unificado por Empresa/Filial       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lCusUnif := IIf(FindFunction("A330CusFil"),A330CusFil(),GetMV("MV_CUSFIL",.F.))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta perguntas no SX1 a fim de preparar o relatorio p/     ³
//³ custo unificado por empresa                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCusUnif
	MTR263CUnf(lCusUnif)
EndIf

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
oReport:=TReport():New("MATR263",substr(STR0001,1,94),"MTR263",{|oReport| IIf (Len(Alltrim(MV_PAR15)) >= 4 .And. Len(Alltrim(MV_PAR15)) < 8 ,ReportPrint(oReport),VerPerg())},cDesc1+cDesc2+cDesc3)//validação 4 digitos na pergunta estabelecimento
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

Pergunte("MTR263",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao da Sessao 1 - Dados do Produto                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1 := TRSection():New(oReport,STR0063,{"SB1","SB2"}) //"Cabecalio"
oSection1 :SetTotalInLine(.F.)
oSection1 :SetReadOnly()
oSection1 :SetLineStyle()
oSection1 :SetHeaderPage()
oSection1 :NCOLS:=1

TRCell():New(oSection1,"CODIGO"		 ,"   ",STR0071	,/*Picture*/,TAMSX3("B1_COD")[1],/*lPixel*/,/*{|| code-block de impressao }*/)		// "CODIGO DE EXISTENCIA"
TRCell():New(oSection1,"TIPO"		 ,"   ",STR0058+STR0028,/*Picture*/,30         		,/*lPixel*/,/*{|| code-block de impressao }*/)	// "TIPO"  " (TABLA 5)"
TRCell():New(oSection1,"DESC"		 ,"   ",STR0072	,/*Picture*/,TAMSX3("B1_DESC")[1],/*lPixel*/,/*{|| code-block de impressao }*/)	// "DESCRIPCION"
TRCell():New(oSection1,"CODUN"       ,"   ",STR0073	,/*Picture*/,30         		,/*lPixel*/,/*{|| code-block de impressao }*/)		// "CODIGO DE LA UNIDAD DE MEDIDA (TABLA 6)"
TRCell():New(oSection1,"METVAL"      ,"   ",STR0016 ,/*Picture*/,30,   				,/*lPixel*/,/*{|| code-block de impressao }*/)		// "Método de Valuación

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao da Sessao 2 - Cont. dos dados do Produto           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection2 := TRSection():New(oSection1,STR0064,{"SB1","SB2"}) //"Produtos (Parte 2)"
oSection2 :SetTotalInLine(.F.)
oSection2 :SetReadOnly()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao da Sessao 3 - Movimentos                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection3 := TRSection():New(oSection2,STR0065,{"SD1","SD2","SD3"}) //"Movimentação dos Produtos"
oSection3 :SetTotalInLine(.F.)
oSection3 :SetTotalText(STR0021) //"T O T A I S  :"
oSection3 :SetReadOnly()

oSection3 :NCOLS:=1 
TRCell():New(oSection1," "	,"",SPACE(80),/*Picture*/,80,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1," "	,"",SPACE(80),/*Picture*/,80,/*lPixel*/,/*{|| code-block de impressao }*/) 
TRCell():New(oSection1," "	,"",Replicate("_",50),/*Picture*/,80,/*lPixel*/,/*{|| code-block de impressao }*/) 
TRCell():New(oSection1," "	,"","DOCUMENTO DE TRASLADO, COMPROBANTE DE PAGO,       :"+CRLF+"DOCUMENTO INTERNO O SIMILAR                       :"+CRLF+Replicate("_",50),/*Picture*/,80,/*lPixel*/,/*{|| code-block de impressao }*/)
oSection3 :NCOLS:=0

TRCell():New(oSection3,"dDtMov"		,"   ",STR0040				,/*Picture*/,13         ,/*lPixel*/,/*{|| code-block de impressao }*/)	//"FECHA"
TRCell():New(oSection3,"Tipo"		,"   ",STR0058+CRLF+STR0029	,"@!"	,8			,/*lPixel*/,/*{|| code-block de impressao }*/)  // "TIPO" "(TAB.10)"
TRCell():New(oSection3,"cCF"		,"   "," "					,"@!"		,4/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  // "C.F"
TRCell():New(oSection3,"SERIE"		,"   ",STR0074				,"@!"		,3			,/*lPixel*/,/*{|| code-block de impressao }*/)	// "SERIE"
TRCell():New(oSection3,"cDoc"		,"   ",STR0044				,"@!"		,cTamD1Doc	,/*lPixel*/,/*{|| code-block de impressao }*/)	//"DOCUMENTO" "NUMERO"
TRCell():New(oSection3,"cTraco1"	,"   ","|"+CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
TRCell():New(oSection3,"Tp Oper"	,"   ",STR0041+CRLF+STR0053 ,"@!"		,2			,/*lPixel*/,/*{|| code-block de impressao }*/)   // "TP.OPERAC." "(TABLA 12)"
TRCell():New(oSection3,"cTraco1"	,"   ","|"+CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
TRCell():New(oSection3,"nENTQtd"	,"   "," *=========="+CRLF+STR0046	,cPicD1Qt	,cTamD1Qt	,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"cTraco2"	,"   ",CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
TRCell():New(oSection3,"nCusMovEnt"	,"   ",STR0045+CRLF+STR0027	,cPicD1Cust	,cTamD1Cust	,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"cTraco3"	,"   ",CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
TRCell():New(oSection3,"nENTCus"	,"   "," ===========*"+CRLF+STR0047	,cPicD1Cust	,cTamD1Cust	,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"cTraco4"	,"   ","|"+CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
TRCell():New(oSection3,"nSAIQtd"	,"   "," *=========="+CRLF+STR0046	,cPicD2Qt	,cTamD2Qt	,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"cTraco5"	,"   ",CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
TRCell():New(oSection3,"nCusMovSai"	,"   ",STR0050+CRLF+STR0027	,cPicD1Cust	,cTamD1Cust	,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"cTraco6"	,"   ",CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
TRCell():New(oSection3,"nSAICus"	,"   "," ===========*"+CRLF+STR0047	,cPicD2Cust	,cTamD2Cust	,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"cTraco7"	,"   ","|"+CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })                                   
TRCell():New(oSection3,"nSALDQtd"	,"   "," *=========="+CRLF+STR0046	,cPicD1Qt	,cTamD1Qt	,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"cTraco8"	,"   ",CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
TRCell():New(oSection3,"nSALDCus"	,"   ",STR0051+" FINAL"+CRLF+STR0027,cPicD1Cust	,cTamD1Cust	,/*lPixel*/,/*{|| code-block de impressao }*/) // "SALDO"###"COSTO UNITARIO"
TRCell():New(oSection3,"cTraco9"	,"   ",CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
TRCell():New(oSection3,"TcusTot"	,"   "," ===========*"+CRLF+STR0047	,cPicD1Cust ,cTamD1Cust,/*lPixel*/,/*{|| code-block de impressao }*/) // "SALDO"###"COSTO TOTAL"

TRFunction():New(oSection3:Cell("nENTQtd"),NIL,"SUM",/*oBreak*/,"",cPicD1Qt	,/*uFormula*/,.T.,.F.) 
TRFunction():New(oSection3:Cell("nENTCus"),NIL,"SUM",/*oBreak*/,"",cPicD1Cust	,/*uFormula*/,.T.,.F.) 

TRFunction():New(oSection3:Cell("nSAIQtd"),NIL,"SUM",/*oBreak*/,"",cPicD2Qt	,/*uFormula*/,.T.,.F.) 
TRFunction():New(oSection3:Cell("nSAICus"),NIL,"SUM",/*oBreak*/,"",cPicD2Cust	,/*uFormula*/,.T.,.F.) 

Return(oReport)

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
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport)

Local oSection1:= oReport:Section(1) 
Local oSection2:= oReport:Section(1):Section(1)  
Local oSection3:= oReport:Section(1):Section(1):Section(1) 
Local cSelectD1 := '', cWhereD1 := '%%'
Local cSelectD2 := '', cWhereD2 := '%%', cD2EMISSAO := ''
Local cSelectD3 := '', cWhereD3 := '%%'
Local cWhereRE  := ''
Local cAlias    := ''
Local cProdAnt  := ''
Local cLocalAnt := ''
Local cSeqIni   := '999999'

Local CprodAux  := ''
Local nTipo     := 0
Local nEntrada	:= 0
Local nSaida    := 0
Local nCEntrada	:= 0 
Local nCSaida   := 0
Local nTam		:=18
Local cPicB2Qt2 := PesqPictQt("B2_QTSEGUM" ,nTam)
Local aSalAtu   := {0,0,0,0,0,0,0}
Local lQuery 	:= .F.
Local nTamCod   := TamSX3("B1_COD")[1]
Local lUsaD2DIG := IIF(FindFunction("UsaD2DTDIG"), UsaD2DTDIG(), .F.)
Local cDepTrf   := SuperGetMv("MV_DEPTRANS",.F.,"95")	// Dep.transferencia
Local aArea		:= GetArea()

Local cRUC 		:=""
Local cRAZONSOCIAL:="" 
Local cESTAB 	:=""
Local cCODIGO   :=""
Local lTranSB2  := SuperGetMv("MV_TRANSB2" ,.F.,.F.)	// Atualiza saldos de transferencia
Local lLocProc  := .F.
Local lOnlyLocP := .F.
Local lInverte  := .F.
Local lInverteMov := .F.
Local cTP 		:=""
Local nSalIni   :=0
Local nQtIni    :=0
Local nX        :=0
Local lSele     :=.F.
#IFNDEF TOP
	Local cCondicao := ''
#ELSE
	Local cAliasTop := ''
#ENDIF

oReport:SetCustomText( {|| Cabec263( oReport ) })
Private bBloco := { |nV,nX| Trim(nV)+IIf(Valtype(nX)='C',"",Str(nX,1)) }
Private nDecs  := MsDecimais(mv_par10)
Private aLocal := {}
Private nTamLocal:= SB1->(Len(B1_LOCPAD))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MV_CUSREP - Parametro utilizado para habilitar o calculo do   ³
//³            Custo de Reposicao.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lCusRep  := SuperGetMv("MV_CUSREP",.F.,.F.) .And. (FindFunction("MA330AvRep") .And. MA330AvRep())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se utiliza custo unificado por Empresa/Filial       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lCusUnif := IIf(FindFunction("A330CusFil"),A330CusFil(),GetMV("MV_CUSFIL",.F.))
lCusUnif :=	lCusUnif .And. mv_par07 == "**"
#IFDEF TOP
	MV_PAR07:=SelLocal(ALLTRIM(MV_PAR07)) 
    lSele:=.F.
    For nX:=1 To Len(aLocal)
   	    IF aLocal[nX,1]
           lSele:=.T.
           EXIT
        ENDIF
    NEXT       
    IF ! lSele
       MV_PAR07:="('"+PADR('01',nTamLocal)+"')"
    ENDIF   
#ELSE
	IF MV_PAR07=='**'
		MsgBox(STR0069,STR0068,'Info')  // 'Para base CODE, parametro de armazem não pode ser Todos' 'Atencao'
		RETURN()
	ENDIF
#ENDIF

lLocProc  := GetMv("MV_LOCPROC") $ MV_PAR07
lOnlyLocP := Alltrim(MV_PAR07) == "('"+Alltrim(GetMv("MV_LOCPROC"))+"')"
      
oReport:SetTitle(OemToAnsi(STR0008)+OemToAnsi(STR0009) + Iif(lCusUnif,"",OemToAnsi(STR0011)+" "+mv_par07))     // ""Registro de Inventario Permanente Valorizado""###"(SEQUENCIA)"###"ARMAZEM:"
oReport:SetTitle(oReport:Title()+STR0017+STR0004+STR0018+AllTrim(&("MV_SIMB"+Str(mv_par10,1)))+")") //" (Por "###" ,em "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Genera segundo arquivo de Trabalho                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB1")
dbSetOrder(1)
Set Softseek On
dbseek(cFilial+mv_par01)
Set Softseek Off
cCond1:="SB1->B1_COD"
cCond2:="mv_par02"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera arquivo de Trabalho                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTamQ:=TamSX3("B2_QATU")
aTamT:=TamSX3("B2_VFIM1")
aTamC:=TamSX3("B2_CM1")
aTamX:=TamSX3("F4_CF")
aTamF:=TamSX3("A2_COD")
aTamL:=TamSX3("A2_LOJA")

aCampos := {}
AADD(aCampos,{"PRODUTO"  ,"C",nTamCod,0})
AADD(aCampos,{"EMISSAO"  ,"D",08,0})
AADD(aCampos,{"SEQCALC"  ,"C",14,0})
AADD(aCampos,{"NUMSEQ"   ,"C",14,0})
AADD(aCampos,{"TES"      ,"C",03,0})
AADD(aCampos,{"CF"       ,"C",aTamX[1],aTamX[2]})
AADD(aCampos,{"TIPODOC"  ,"C",03,0})
AADD(aCampos,{"NUMDOC"   ,"C",TamSX3('D1_DOC')[1],0})
AADD(aCampos,{"SERIE"    ,"C",03,0})
AADD(aCampos,{"QUANT"    ,"N",aTamQ[1],aTamQ[2]})
AADD(aCampos,{"CUSTOTAL" ,"N",aTamT[1],aTamT[2]})
AADD(aCampos,{"CLIFOR"   ,"C",aTamF[1],aTamF[2]})
AADD(aCampos,{"LOJA"     ,"C",aTamL[1],aTamL[2]})
AADD(aCampos,{"NODIA"    ,"C",10,0})
AADD(aCampos,{"CUSFINAL" ,"N",aTamT[1],aTamT[2]})
AADD(aCampos,{"CUSTUNI"  ,"N",aTamT[1],aTamT[2]})
AADD(aCampos,{"CUSTINI"  ,"N",aTamT[1],aTamT[2]})
AADD(aCampos,{"DTDIGIT1" ,"D",08,0})
AADD(aCampos,{"SERIE2"   ,"C",20,0})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtragem do relatório                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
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
			cSelectD1 += " D1_CUSRP1 CUSTOTAL,"
		Else
			cSelectD1 += " D1_CUSTO CUSTOTAL,"
		EndIf	
   	Else
		If lCusRep .And. mv_par11 == 2
   			cSelectD1 += " D1_CUSRP"+str(mv_par10,1)+" CUSTOTAL,"
   		Else
   			cSelectD1 += " D1_CUSTO"+str(mv_par10,1)+" CUSTOTAL,"
   		EndIf	
   	EndIf	
   	cSelectD1 += "%"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Complemento do Where da tabela SD1                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cWhereD1 := "%" 
	If !lCusUnif
   		cWhereD1 += " SD1.D1_LOCAL IN "+mv_par07+" AND"
	EndIf
	cWhereD1 += "%" 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Complemento do SELECT da tabela SD2                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lCusRep .And. mv_par11 == 2
	    cSelectD2 := "% D2_CUSRP"
		cSelectD2 += Str(mv_par10,1) // Coloca a Moeda do Custo
	Else
	    cSelectD2 := "% D2_CUSTO"
		cSelectD2 += Str(mv_par10,1) // Coloca a Moeda do Custo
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
	cWhereD2 += "%"    
	
	cWhereRE := "%" 
	cWhereRE += " (SD2.D2_REMITO   = '" + Space(TamSx3('D2_REMITO')[1]) + "' OR SD2.D2_TPDCENV IN ('1','A')) "	
	cWhereRE += "%" 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Complemento do SELECT da tabelas SD3                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lCusRep .And. mv_par11 == 2
		cSelectD3 := "% D3_CUSRP"
		cSelectD3 += Str(mv_par10,1) // Coloca a Moeda do Custo
	Else
		cSelectD3 := "% D3_CUSTO"
		cSelectD3 += Str(mv_par10,1) // Coloca a Moeda do Custo
	EndIf	
	cSelectD3 += " CUSTOTAL, "	
	cSelectD3 += "%"    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Complemento do WHERE da tabela SD3                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    cWhereD3 := "%"
   	If !lCusUnif
   		If lLocProc  
   			cWhereD3 += " (SD3.D3_LOCAL IN "+mv_par07+" OR SD3.D3_CF IN ('RE3','DE3')) AND"
   		Else
   			cWhereD3 += " SD3.D3_LOCAL IN "+mv_par07+" AND"
   		EndIf
   	EndIf
	If !lTranSB2 
		cWhereD3 += " SD3.D3_LOCAL <> '"+cDepTrf+"' AND"
	EndIf
   	If SuperGetMV('MV_D3ESTOR', .F., 'N') == 'N'
   		cWhereD3 += " SD3.D3_ESTORNO <> 'S' AND"
   	EndIf  
	If SuperGetMV('MV_D3SERVI', .F., 'N') == 'N' .And. IntDL()
		cWhereD3 += " ( (D3_SERVIC = '   ') OR (D3_SERVIC <> '   ' AND D3_TM <= '500' AND D3_STSERV = '3') ) AND"
	EndIf		      	
	cWhereD3 += "%"	

	cOrder := "%"
   	If mv_par12 == 1
   		If UPPER(TcGetDB()) != "INFORMIX"    
			//cOrder += " PRODUTO, EMISSAO, NUMSEQ, TES"
			cOrder += " PRODUTO, EMISSAO, TES, NUMSEQ"
   		Else
   			cOrder += " 2, 5, 4, 6"
   		EndIf
   	Else                                 
    	If UPPER(TcGetDB()) != "INFORMIX"    
   			cOrder += " PRODUTO, SEQCALC, TES"
    	Else
      		cOrder += " 2, 3, 6 "
       	EndIf	
	EndIf
	cOrder += "%"
	
	BeginSql Alias cAliasTop
	
		SELECT 	 B1_TIPO TIPO, 				
		         D1_COD PRODUTO,
		         D1_SEQCALC SEQCALC,
		         D1_NUMSEQ NUMSEQ,
		         D1_DTDIGIT EMISSAO,
		         D1_TES TES,
		         D1_CF CF, 
		         D1_ESPECIE TIPODOC,
		         D1_DOC NUMDOC,
		         D1_SERIE SERIE,
		         D1_QUANT QUANT,
		         D1_FORNECE CLIFOR,
		         D1_LOJA LOJA,
		         F1_NODIA NODIA,
		         F1_SERIE2 SERIE2,		
		         D1_DTDIGIT DTDIGIT1,         
		        	 
				 %Exp:cSelectD1%		
				 SD1.R_E_C_N_O_
	
		FROM %table:SD1% SD1,%table:SF4% SF4,%table:SB1% SB1,%table:SF1% SF1

		WHERE SD1.D1_FILIAL  =  %xFilial:SD1%	AND
              SD1.D1_COD     >= %Exp:mv_par01% 	AND
              SD1.D1_COD     <= %Exp:mv_par02% AND          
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
             	SF1.F1_FILIAL = %xFilial:SF1%  AND 
				SF1.F1_DOC = SD1.D1_DOC   AND
				SF1.F1_SERIE = SD1.D1_SERIE AND 				
				SF1.F1_FORNECE = SD1.D1_FORNECE  AND 
				SF1.F1_LOJA = SD1.D1_LOJA      AND   	 		
				SF1.F1_TIPO = SD1.D1_TIPO      AND     
				SF1.%NotDel%                   	         
              
	    UNION
	    
		SELECT 	B1_TIPO TIPO,
		        D2_COD PRODUTO,
		        D2_SEQCALC SEQCALC,
		        D2_NUMSEQ NUMSEQ,
		        %Exp:cD2EMISSAO%
		        D2_TES TES,
		        D2_CF CF,
		        D2_ESPECIE TIPODOC,
		        D2_DOC NUMDOC,
		        D2_SERIE SERIE,
		        D2_QUANT QUANT,
		        D2_CLIENTE CLIFOR,
		        D2_LOJA LOJA,		        	
		        F2_NODIA NODIA,        
		        F2_SERIE2 SERIE2,
		        D2_DTDIGIT DTDIGIT1,
				%Exp:cSelectD2%			
				SD2.R_E_C_N_O_

		FROM %table:SD2% SD2,%table:SF4% SF4,%table:SB1% SB1,%table:SF2% SF2

		WHERE SD2.D2_FILIAL  =  %xFilial:SD2%	AND
              SD2.D2_COD     >= %Exp:mv_par01% 	AND
              SD2.D2_COD     <= %Exp:mv_par02% AND          
		      %Exp:cWhereD2%
			  SD2.D2_ORIGLAN <> 'LF'           	AND
			  %Exp:cWhereRE%                    	AND
			  SD2.%NotDel%						AND
			  SF4.F4_FILIAL  =  %xFilial:SF4%	AND 	
			  SF4.F4_CODIGO  = SD2.D2_TES 		AND
			  SF4.F4_ESTOQUE = 'S' 				AND
			  SF4.%NotDel%                     	AND      
			  SB1.B1_FILIAL  =  %xFilial:SB1%	AND 	
			  SB1.B1_COD     = SD2.D2_COD 		AND
              SB1.B1_TIPO    >= %Exp:mv_par03% 	AND
              SB1.B1_TIPO    <= %Exp:mv_par04% 	AND
              SB1.%NotDel%     						AND
              SF2.F2_FILIAL = %xFilial:SF2%  AND 
				SF2.F2_DOC = SD2.D2_DOC   AND  
				SF2.F2_SERIE = SD2.D2_SERIE AND 
				SF2.F2_CLIENTE = SD2.D2_CLIENTE  AND 
				SF2.F2_LOJA = SD2.D2_LOJA      AND 	
				SF2.F2_TIPO = SD2.D2_TIPO      AND	  
              SF2.%NotDel%                   	         

		UNION		
	
		SELECT 	B1_TIPO TIPO,
		        D3_COD PRODUTO,
		        D3_SEQCALC SEQCALC,
		        D3_NUMSEQ NUMSEQ,
		        D3_EMISSAO EMISSAO, 
		        D3_TM TES, 
		        D3_CF CF, 
		        D3_CF TIPODOC,
		        D3_DOC NUMDOC,
		        ' ' SERIE,
		        D3_QUANT QUANT,
				' ' CLIFOR,
				' ' LOJA,
				D3_NODIA NODIA,		
				' ' SERIE2, 
				D3_EMISSAO DTDIGIT1,
				%Exp:cSelectD3%			
				SD3.R_E_C_N_O_
				
		FROM %table:SD3% SD3,%table:SB1% SB1
		
		WHERE SD3.D3_FILIAL  =  %xFilial:SD3%	AND
              SD3.D3_COD     >= %Exp:mv_par01% 	AND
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
	
		aEval(aCampos, {|e| If(e[2]!= "C", TCSetField("TRC", e[1], e[2],e[3],e[4]),Nil)})
		MTR263FillTrb(aCampos)	
		
#ELSE
	dbSelectArea("SB2")
	dbSetOrder(1)
	
	dbSelectArea("SD1")
	dbSetOrder(5)
	
	dbSelectArea("SD2")
	dbSetOrder(1)
	
	dbSelectArea("SD3")
	dbSetOrder(3)

	cNomeArq:=CriaTrab(aCampos)
		
	dbUseArea( .T., __cRDDNTTS, cNomeArq, "TRB", if(.F. .Or. .F., !.F., NIL), .F. )

	If mv_par12 == 1
		//IndRegua("TRB",cNomeArq,'PRODUTO+Dtos(EMISSAO)+NUMSEQ+TES',,,STR0019)  //"Selecionando Registros..."
		IndRegua("TRB",cNomeArq,'PRODUTO+Dtos(EMISSAO)+TES+NUMSEQ',,,STR0019) //"Selecionando Registros..."
	Else
		IndRegua("TRB",cNomeArq,'PRODUTO+SEQCALC+TES',,,STR0019)  //"Selecionando Registros..."
	Endif	
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao Advpl                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeAdvplExpr(oReport:uParam)

	cCondicao := 'B1_FILIAL == "'+xFilial("SB1")+'".And.' 
	cCondicao += 'B1_COD >= "'+mv_par01+'".And.B1_COD <="'+mv_par02+'".And.'
	cCondicao += 'B1_TIPO >= "'+mv_par03+'".And.B1_TIPO <="'+mv_par04+'" .And. ' 
	oReport:Section(1):SetFilter(cCondicao,IndexKey())
	
	DbSelectArea("SB1")
	While !Eof() 

   		dbSelectArea("SB2")
	   	dbSeek(cFilial+SB1->B1_COD+IIf(lCusUnif,"",mv_par07))
    	
	   	lGravado  := .F.
   		cProdAnt  := SB1->B1_COD
		cLocalAnt := SB2->B2_LOCAL

		dbSelectArea("SD1")
		dbSeek(cFilial+SB1->B1_COD+IIf(lCusUnif,"",SB2->B2_LOCAL))
		dbSelectArea("SD2")
	   	dbSeek(cFilial+SB1->B1_COD+IIf(lCusUnif,"",SB2->B2_LOCAL))
   		dbSelectArea("SD3")
	   	dbSeek(cFilial+SB1->B1_COD+IIf(lCusUnif,"",SB2->B2_LOCAL))

	   	dbSelectArea("SD1")
	   	dbSeek(xFilial("SD1")+SB1->B1_COD+IIf(lCusUnif,"",SB2->B2_LOCAL))

   		While ! Eof() .And. D1_FILIAL == xFilial("SD1") .And. D1_COD == cProdAnt .And. IIf(lCusUnif,.T.,D1_LOCAL == cLocalAnt)

			dbSelectArea("SF4")
			dbSeek(cFilial+SD1->D1_TES)
			dbSelectArea("SD1")

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Para paises do MercoSul, desprezar as Notas Fiscais que foram ³
			//³ ingressadas por Remitos de Salida...                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        	If ! Empty(D1_REMITO)
           		dbSkip()
	           	Loop
        	EndIf
        	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//| Notas geradas pelo EIC considerar somente notas de FOB       |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        	If D1_TIPO_NF $ '6789AB'
           		dbSkip()
	           	Loop
        	EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Despreza Notas Fiscais Lancadas Pelo Modulo do Livro Fiscal  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If D1_ORIGLAN $ "LF" .Or. SF4->F4_ESTOQUE != "S"
         		dbSkip()
	         	Loop
    		Else
         		If D1_DTDIGIT < mv_par05 .Or. D1_DTDIGIT > mv_par06
            		dbSkip()
					loop
				Else
					cSeqIni := IIF(mv_par12==1,D1_NUMSEQ,D1_SEQCALC+D1_NUMSEQ)
					cAlias := Alias()
	         	EndIf
			EndIf

			dbSelectArea("TRB")
			RecLock("TRB",.T.)
			If SD1->D1_ESPECIE $ "FT /NF /   "
	        	cTipoDoc := "FAC"
			Else
         		cTipoDoc := SD1->D1_ESPECIE
			EndIf
     	   
			Replace PRODUTO   With SD1->D1_COD
			Replace SEQCALC   With SD1->D1_SEQCALC
			Replace NUMSEQ    With SD1->D1_NUMSEQ 
			Replace EMISSAO   With SD1->D1_DTDIGIT
			Replace TES       With SD1->D1_TES
			Replace CF        With SD1->D1_CF
			Replace TIPODOC   With cTipoDoc
			Replace NUMDOC    With SD1->D1_DOC
			Replace SERIE     With SD1->D1_SERIE
			Replace QUANT     With SD1->D1_QUANT
			Replace NODIA     With SF1->F1_NODIA
			Replace CUSFINAL  With 0
			Replace CUSTUNI   With 0
			Replace CUSTINI   With 0			
			Replace SERIE2    With SF1->F1_SERIE2
			Replace DTDIGIT1  With SD1->D1_DTDIGIT	
			If SD1->D1_QUANT > 0
				If mv_par10 == 1
					If lCusRep .And. mv_par11 == 2
		       			Replace CUSTOTAL With SD1->D1_CUSRP1
                	Else
		       			Replace CUSTOTAL With SD1->D1_CUSTO
		       		EndIf	
				ElseIf mv_par10 == 2
					If lCusRep .And. mv_par11 == 2
		       			Replace CUSTOTAL With SD1->D1_CUSRP2
                	Else
		           		Replace CUSTOTAL With SD1->D1_CUSTO2
		           	EndIf	
				ElseIf mv_par10 == 3
					If lCusRep .And. mv_par11 == 2
		       			Replace CUSTOTAL With SD1->D1_CUSRP3
                	Else
	            		Replace CUSTOTAL With SD1->D1_CUSTO3
	            	EndIf	
				ElseIf mv_par10 == 4
					If lCusRep .And. mv_par11 == 2
		       			Replace CUSTOTAL With SD1->D1_CUSRP4
                	Else
		         		Replace CUSTOTAL With SD1->D1_CUSTO4
		         	EndIf	
				ElseIf mv_par10 == 5
					If lCusRep .And. mv_par11 == 2
		       			Replace CUSTOTAL With SD1->D1_CUSRP5
                	Else
		    			Replace CUSTOTAL With SD1->D1_CUSTO5
		    		EndIf	
				EndIf
			Else
         		If mv_par10 == 1
					If lCusRep .And. mv_par11 == 2
		       			Replace CUSTOTAL With SD1->D1_CUSRP1
                	Else
		         		Replace CUSTOTAL With SD1->D1_CUSTO
		         	EndIf	
	        	ElseIf mv_par10 == 2
					If lCusRep .And. mv_par11 == 2
		       			Replace CUSTOTAL With SD1->D1_CUSRP2
                	Else
		         		Replace CUSTOTAL With SD1->D1_CUSTO2
		         	EndIf	
     	      	ElseIf mv_par10 == 3
					If lCusRep .And. mv_par11 == 2
		       			Replace CUSTOTAL With SD1->D1_CUSRP3
                	Else
		           		Replace CUSTOTAL With SD1->D1_CUSTO3
		           	EndIf	
     	      	ElseIf mv_par10 == 4
					If lCusRep .And. mv_par11 == 2
		       			Replace CUSTOTAL With SD1->D1_CUSRP4
                	Else
	    	        	Replace CUSTOTAL With SD1->D1_CUSTO4
	    	        EndIf	
	         	ElseIf mv_par10 == 5
					If lCusRep .And. mv_par11 == 2
		       			Replace CUSTOTAL With SD1->D1_CUSRP5
                	Else
	          			Replace CUSTOTAL With SD1->D1_CUSTO5
	          		EndIf	
	         	EndIf
			Endif
      	   
			MsUnLock()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  		//³ Control para imprimir sin movimientos                   ³
	    	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	     	lGravado := .T.

			dbSelectArea("SD1")
			dbSkip()
		EndDo
  		dbSelectArea("SD2")
		dbSeek(xFilial("SD2")+SB1->B1_COD+IIf(lCusUnif,"",SB2->B2_LOCAL))

		While ! Eof() .And. D2_FILIAL == xFilial("SD2") .And. D2_COD == cProdAnt .And. IIf(lCusUnif,.T.,D2_LOCAL == cLocalAnt)

			dbSelectArea("SF4")
			dbSeek(cFilial+SD2->D2_TES)
	    	dbSelectArea("SD2")

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    	//³ Para paises do MercoSul, desprezar as Notas Fiscais que foram ³
			//³ ingressadas por Remitos de Salida...                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ! Empty(D2_REMITO) .And. !(D2_TPDCENV $ "1A")
				SD2->(DbSkip())
		  		Loop
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  		//³ Despreza Notas Fiscais Lancadas Pelo Modulo do Livro Fiscal  ³
	      	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	      	If D2_ORIGLAN == "LF" .Or. SF4->F4_ESTOQUE != "S"
				SD2->(DbSkip())
		       	Loop
			Else
	      		If IIf(lUsaD2DIG, D2_DTDIGIT, D2_EMISSAO) < mv_par05 .or. IIf(lUsaD2DIG, D2_DTDIGIT, D2_EMISSAO) > mv_par06
	       			dbSkip()
		         	loop
				Else
     	    		If mv_par12 == 1
	          	 		If D2_NUMSEQ < cSeqIni
    	          			cSeqIni := D2_NUMSEQ
	    	            	cAlias	:= Alias()
     	    	        Endif
	              	Else
    		           	If D2_SEQCALC+D2_NUMSEQ < cSeqIni
            	    		cSeqIni := D2_SEQCALC+D2_NUMSEQ
	            	     	cAlias	:= Alias()
	     	            Endif
					EndIf
     			EndIf
			Endif		

			dbSelectArea("TRB")

			RecLock("TRB",.T.)
			If SD2->D2_ESPECIE $ "FT /NF /   "
	    		cTipoDoc := "FAC"
			Else
         		cTipoDoc := SD2->D2_ESPECIE
			EndIf
     	   
			Replace PRODUTO   With SD2->D2_COD
	      	Replace SEQCALC   With SD2->D2_SEQCALC
     	   	Replace NUMSEQ    With SD2->D2_NUMSEQ 
	      	Replace EMISSAO   With IIf(lUsaD2DIG, SD2->D2_DTDIGIT, SD2->D2_EMISSAO)
	      	Replace TES       With SD2->D2_TES
     	   	Replace CF        With SD2->D2_CF
	      	Replace TIPODOC   With cTipoDoc
     	  	Replace NUMDOC    With SD2->D2_DOC
	      	Replace SERIE     With SD2->D2_SERIE
     	   	Replace QUANT	    With SD2->D2_QUANT
     	   	Replace NODIA     With SF2->F2_NODIA 
     	   	Replace CUSFINAL  With 0 
     	   	Replace CUSTUNI   With 0 
     	   	Replace CUSTINI   With 0     	   	
     	   	Replace SERIE2    With SF2->F2_SERIE2
     	   	Replace DTDIGIT1  With SD2->D2_DTDIGIT    	     	   	
	      	If SD2->D2_QUANT <> 0
				If mv_par10 == 1
					If lCusRep .And. mv_par11 == 2
		       			Replace CUSTOTAL With SD2->D2_CUSRP1
                	Else
		            	Replace CUSTOTAL With SD2->D2_CUSTO1
		            EndIf	
				ElseIf mv_par10 == 2
					If lCusRep .And. mv_par11 == 2
		       			Replace CUSTOTAL With SD2->D2_CUSRP2
                	Else
	        			Replace CUSTOTAL With SD2->D2_CUSTO2
	        		EndIf	
				ElseIf mv_par10 == 3
					If lCusRep .And. mv_par11 == 2
		       			Replace CUSTOTAL With SD2->D2_CUSRP3
                	Else
	         			Replace CUSTOTAL With SD2->D2_CUSTO3
	         		EndIf	
	        	ElseIf mv_par10 == 4
					If lCusRep .And. mv_par11 == 2
		       			Replace CUSTOTAL With SD2->D2_CUSRP4
                	Else
	          			Replace CUSTOTAL With SD2->D2_CUSTO4
	          		EndIf	
	         	ElseIf mv_par10 == 5
					If lCusRep .And. mv_par11 == 2
		       			Replace CUSTOTAL With SD2->D2_CUSRP5
                	Else
	     	    		Replace CUSTOTAL With SD2->D2_CUSTO5
	     	    	EndIf	
         		EndIf
			Endif
			MsUnLock()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Controle para imprimir sin movimientos                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lGravado := .T.

			dbSelectArea("SD2")
			dbSkip()
		EndDo

		dbSelectArea("SD3")
		dbSeek(cFilial+SB1->B1_COD+IIf(lCusUnif,"",SB2->B2_LOCAL))

		While !Eof()  .And. D3_FILIAL == xFilial("SD3") .And. D3_COD == cProdAnt .And. IIf(lCusUnif,.T.,D3_LOCAL == cLocalAnt)

			If !D3Valido()
   				SD3->(DbSkip())
	     		Loop
        	Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Nao imprimir os produtos que estao no armazem de transito                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc <> "BRA" .And. !lTranSB2 .And. AllTrim(SD3->D3_LOCAL) == AllTrim(cDepTrf)
				dbSkip()
				Loop
			EndIf	
		
			If D3_EMISSAO < mv_par05 .Or. D3_EMISSAO > mv_par06
				dbSkip()
	   			Loop
	      	Else
				If mv_par12 == 1
		   			If D3_NUMSEQ < cSeqIni
     	 				cSeqIni := D3_NUMSEQ
        	  			cAlias := Alias()
	        	    EndIf
	      		Else
        			If D3_SEQCALC+D3_NUMSEQ < cSeqIni
		          		cSeqIni := D3_SEQCALC+D3_NUMSEQ
     		            cAlias := Alias()
            	 	EndIf
	   			EndIf
			EndIf

			dbSelectArea("TRB")
   			RecLock("TRB",.T.)
	    	Replace PRODUTO   With SD3->D3_COD
	    	Replace SEQCALC   With SD3->D3_SEQCALC
     	   	Replace NUMSEQ    With SD3->D3_NUMSEQ 
	      	Replace EMISSAO   With SD3->D3_EMISSAO
     	   	Replace TES       With SD3->D3_TM
	      	Replace CF        With SD3->D3_CF
	      	Replace TIPODOC   With SD3->D3_CF
			Replace NUMDOC    With SD3->D3_DOC
     		Replace SERIE     With ""
			Replace QUANT     With SD3->D3_QUANT
			Replace DTDIGIT1  With SD3->D3_EMISSAO
	      	If mv_par10 == 1
				If lCusRep .And. mv_par11 == 2
	       			Replace CUSTOTAL With SD3->D3_CUSRP1
               	Else
			      	Replace CUSTOTAL With SD3->D3_CUSTO1
			    EndIf	
	    	ElseIf mv_par10 == 2
				If lCusRep .And. mv_par11 == 2
	       			Replace CUSTOTAL With SD3->D3_CUSRP2
               	Else
		    	  	Replace CUSTOTAL With SD3->D3_CUSTO2
		    	EndIf  	
	  	   	ElseIf mv_par10 == 3
				If lCusRep .And. mv_par11 == 2
	       			Replace CUSTOTAL With SD3->D3_CUSRP3
               	Else
			 	  	Replace CUSTOTAL With SD3->D3_CUSTO3
			 	EndIf  	
		   	ElseIf mv_par10 == 4
				If lCusRep .And. mv_par11 == 2
	       			Replace CUSTOTAL With SD3->D3_CUSRP4
               	Else
		  		  	Replace CUSTOTAL With SD3->D3_CUSTO4
		  		EndIf  	
	  	   	ElseIf mv_par10 == 5
				If lCusRep .And. mv_par11 == 2
	       			Replace CUSTOTAL With SD3->D3_CUSRP5
               	Else
			 	  	Replace CUSTOTAL With SD3->D3_CUSTO5
			 	EndIf  	
	      	EndIf
	      	MsUnLock()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Control para imprimir sin movimientos                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lGravado := .T.

			dbSelectArea("SD3")
			dbSkip()
		EndDo
	   	dbSelectArea("SB1")
   		dbSkip()
	EndDo
#ENDIF		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicio da impressao do fluxo do relatório                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB1") 
dbSetOrder(1)
SB1->(dbSeek(xFilial()+mv_par01,.T.))

If MV_PAR14 == 1
	M263SemMov()
EndIf

dbSelectArea("TRB")
oReport:SetMeter(TRB->(LastRec()))
dbGoTop()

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
	
	cProduto := PRODUTO

	SB1->(MsSeek(xFilial()+TRB->PRODUTO))   
	If SB1->B1_GRUPO < MV_PAR08 .Or. SB1->B1_GRUPO > MV_PAR09
		TRB->(dbSkip())
		loop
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
		SX5->(dbSeek(xFilial("SX5")+"P6"+Alltrim( MV_PAR13 )))
		oSection1:Cell("METVAL") :SetValue(Alltrim( MV_PAR13 )+' - '+SUBSTR(TRIM(X5Descri()),1,26)) 
		oSection1:PrintLine()
		oSection1:Finish()
		
		aSalAtu   := {0,0,0,0,0,0,0}
		nQtini :=0
		nSalIni:=0
		
		For nX:=1 To Len(aLocal)
			IF aLocal[nX,1]
			   aSalatu1:=CalcEst(SB1->B1_COD,aLocal[nX,2],MV_PAR05,nil)
			   nQtIni +=aSalAtu1[1]           // QUANTIDADE 
			   nSalIni+=aSalAtu1[MV_PAR10+1]  // VALOR 
			ENDIF
		Next     
		
		aSalAtu[1]         +=nQtIni
		aSalAtu[mv_par10+1]+=nSalIni
		
		oSection3:Init()
		oSection3:Cell("dDtMov")	:SetValue(MV_PAR05)  // STR0020 "SALDO INICIAL"
		oSection3:Cell("Tipo")   	:SetValue(' ')
		oSection3:Cell("cCF")   	:SetValue(' ')
		oSection3:Cell("SERIE")	    :SetValue(' ')
		oSection3:Cell("cDoc")	    :SetValue(' ')
		oSection3:Cell("cTraco1")	:SetValue(' ')
		oSection3:Cell("Tp Oper")	:SetValue('16')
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

	If !lQuery .Or. (lQuery .And. TRB->PRODUTO == SB1->B1_COD)
		While !Eof() .And. PRODUTO == cProduto
	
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
				SX5->(dbSeek(xFilial("SX5")+"P6"+Alltrim( MV_PAR13 )))
				oSection1:Cell("METVAL") :SetValue(Alltrim( MV_PAR13 )+' - '+SUBSTR(TRIM(X5Descri()),1,26)) 
				oSection1:PrintLine()
				CprodAux:= SB1->B1_COD

                nQtini :=0
                nSalIni:=0
                
         		For nX:=1 To Len(aLocal)
        			IF aLocal[nX,1]
                  	   aSalatu1:=CalcEst(SB1->B1_COD,aLocal[nX,2],MV_PAR05,nil)
                       nQtIni +=aSalAtu1[1]           // QUANTIDADE 
                       nSalIni+=aSalAtu1[MV_PAR10+1]  // VALOR 
	                ENDIF
	            Next     
                
                aSalAtu[1]         +=nQtIni
                aSalAtu[mv_par10+1]+=nSalIni
               
                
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
				oSection3:Cell("Tp Oper")	:SetValue('16')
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
                IF nQtIni<>0
	   				oSection3:Cell("nCusMovEnt")	:SetValue(nSalIni/nQtini)
    				oSection3:Cell("nSALDCus")	:SetValue(nSalIni/nQtini)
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
			 	If TIPODOC $ "FT /NF /   "     
			    	TIPODOC := "FAC"
			 	EndIf
		  	EndIf
			If CtoD("  /  /  ") != EMISSAO

				oSection3:Cell("dDtMov"):SetValue(EMISSAO)
				If !(Alltrim(CF) $ "DE3|RE3")
					oSection3:Cell("cCF")   :SetValue(TIPODOC)
				EndIf								
				oSection3:Cell("SERIE") :SetValue(SERIE)																
				oSection3:Cell("cDoc")  :SetValue(NUMDOC)			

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
					oSection3:Cell("Tp Oper"):SetValue(cTP)
				ElseIf ALLTRIM(TRB->TIPODOC) $ "REM|NF|FAC|RCN|RFN"
					DbSelectArea("SF4")
					Dbsetorder(1)
					If dbseek(cFilial+TRB->TES)
						If Alltrim(SF4->F4_TPOP) <> ""
							oSection3:Cell("Tp Oper"):SetValue(SF4->F4_TPOP)	
						Else
							cTP:=""
				    		cTP:="99"
				 			oSection3:Cell("Tp Oper"):SetValue(cTP)
						Endif		
					EndIf 
				Else
					cTP:=""
				    cTP:="99"
				 	oSection3:Cell("Tp Oper"):SetValue(cTP)
				EndIf
		        RestArea(aArea)	
		        
	           	
	           	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Carrega os Tipos de Operacao ref. a tabela 10 da lei    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ALLTRIM(SF4->F4_TPOP) $ "01|02|03|04|05|06"				
		            If ALLTRIM(TRB->TIPODOC) $ "NDI" 
		           		oSection3:Cell("TIPO"):SetValue("07")
		           	ElseIf ALLTRIM(TRB->TIPODOC) $ "FAC" 
		           		oSection3:Cell("TIPO"):SetValue("01")
		           	ElseIf ALLTRIM(TRB->TIPODOC) $ "RCN|RFN" 
		           		oSection3:Cell("TIPO"):SetValue("09")
		            ElseIf ALLTRIM(TRB->TIPODOC) $ "NCC" 
		           		oSection3:Cell("TIPO"):SetValue("08")
		           	EndIf	
	           	Else
	           	 	If ALLTRIM(TRB->TIPODOC) $ "NDI" 
		           		oSection3:Cell("TIPO"):SetValue("07")
		           	ElseIf ALLTRIM(TRB->TIPODOC) $ "FAC" 
		           		oSection3:Cell("TIPO"):SetValue("01")
		           	ElseIf ALLTRIM(TRB->TIPODOC) $ "RCN|RFN" 
		           		oSection3:Cell("TIPO"):SetValue("09")
		            ElseIf ALLTRIM(TRB->TIPODOC) $ "NCC" 
		           		oSection3:Cell("TIPO"):SetValue("08")
		           	Else
		           		oSection3:Cell("TIPO"):SetValue("00")
		           	EndIf	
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

If MV_PAR16 == 1  // - IMPRESSÃO DO ARQUIVO MAGNETICO
	IF MSGYESNO("Genera Archivo Magnético?") 	   
		If	MV_PAR14 == 1	   			
			MsgAlert(STR0081)  
		Else
			Processa({|| GerArq(AllTrim(MV_PAR17))},,"Genera Archivo Magnético?")
		EndIf	
	Endif

EndIf

dbSelectArea("SB1")
DbClearFilter()
dbSetOrder(1)

dbSelectArea("TRB")
dbCloseArea()

If !lQuery
    Ferase(cNomeArq+GetDbExtension())	// Elimina arquivos de Trabalho
    Ferase(cNomeArq+OrdBagExt())		// Elimina arquivos de Trabalho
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
LOCAL cAlias:=Alias(),lRet:=.F.

If cAlias == "SD1"
   dbSelectArea("SF1")
   dbSeek(cFilial+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA)
   If SF1->F1_TIPO == "D"
      lRet:=.T.
   EndIf
ElseIf cAlias == "SD2"
   dbSelectArea("SF2")
   dbSeek(cFilial+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
   If SF2->F2_TIPO == "D"
      lRet:=.T.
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
Function MTR263VAlm
LOCAL lRet:=.T.
LOCAL cConteudo:=&(ReadVar())
LOCAL nOpc:=2
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se utiliza custo unificado por Empresa/Filial       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL lCusUnif := IIf(FindFunction("A330CusFil"),A330CusFil(),GetMV("MV_CUSFIL",.F.))
If lCusUnif .And. cConteudo != "**"
	nOpc := Aviso(STR0035,STR0036,{STR0037,STR0038})	//"Aten‡„o"###"Ao alterar o almoxarifado o custo medio unificado sera desconsiderado."###"Confirma"###"Abandona"
	If nOpc == 2
		lRet:=.F.
	EndIf
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MTR263CUnf ³ Autor ³Nereu Humberto Junior  ³ Data ³18/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ajusta grupo de perguntas p/ Custo Unificado                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR263                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MTR263CUnf(lCusUnif)
Local aSvAlias:=GetArea()        
Local nTamSX1 :=Len(SX1->X1_GRUPO)
dbSelectArea("SX1")
If dbSeek(PADR("MTR263",nTamSX1)+"08",.F.)
	If !("MTR263VAlm" $ X1_VALID)
		RecLock("SX1",.F.)
		If Empty(X1_VALID)
			Replace X1_VALID With "MTR263VAlm"
		Else
			Replace X1_VALID With X1_VALID+".And.MTR263VAlm"
		EndIf
		MsUnlock()
	EndIf
	If lCusUnif .And. X1_CNT01 != "**"
		RecLock("SX1",.F.)
		Replace X1_CNT01 With "**"
		MsUnlock()
	EndIf
EndIf
RestArea(aSvAlias)
Return(NIL)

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

Local cNomeArq:=CriaTrab(aCampos)                                                                '

If Select("TRB") > 0		
	TRB->(DbCloseArea())
EndIf
		
dbUseArea( .T., __cRDDNTTS, cNomeArq, "TRB", if(.F. .Or. .F., !.F., NIL), .F. )
If mv_par12 == 1
	IndRegua("TRB",cNomeArq,'PRODUTO+Dtos(EMISSAO)+TES+NUMSEQ',,,STR0019)  //"Selecionando Registros..."
Else
	IndRegua("TRB",cNomeArq,'PRODUTO+SEQCALC+TES',,,STR0019)  //"Selecionando Registros..."
Endif
		
DbSelectArea("TRC")
DbGoTop()
While !Eof()
	DbSelectArea("TRB")
	Reclock("TRB",.T.)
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
	Replace	SERIE2		With   TRC->SERIE2
	Replace 	DTDIGIT1	With	TRC->DTDIGIT1 
	
	MsUnLock()
	DbSelectArea("TRC")
	DbSkip()
End	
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
Local cPERIODO  := ''
SX3->( DbSetOrder(2) )
SX3->( MsSeek( "A1_CGC" , .T.))

cPERIODO := dtoC(mv_par05)+" a "+DtoC(mv_par06) 
 
If SM0->(Eof())                                
	SM0->( MsSeek( cEmpAnt + cFilAnt , .T. ))
Endif

aCabec := {	"__LOGOEMP__" ,;
			cChar + "         " + "         " + cChar + RptFolha+ TRANSFORM(oReport:Page(),'999999'),;
          	cChar + "         " + "         " + cChar, ;
          	UPPER(AllTrim(titulo)),;
          	STR0054 + cPERIODO,;
          	" RUC.: " + SM0->M0_CGC,;
          	STR0061 +Trim(SM0->M0_NOMECOM),;   // "Apellidos y nombres, Denominación o razón social: "####" / Filial:" + STR0062 + Trim(SM0->M0_FILIAL)
          	"__NOTRANSFORM__"+ STR0015 + SM0->M0_ENDCOB+cChar,; // "Establecimiento(1): "
			+ "  "}  

RestArea( aArea )   
              
Return aCabec

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³AjustaSX1 ºAutor³		Bruno Schmidt	 º Data ³  15/06/12	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA170                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1()

Local aHelpPor :={}
Local aHelpEng :={}
Local aHelpSpa :={}
Local aAreaSX1 := SX1->(GetArea())
Local nTamSx1Grp:= Len(SX1->X1_GRUPO)
Local aHelpPor01 :={}
Local aHelpEng01 :={}
Local aHelpSpa01 :={}


SX1->(DbSetOrder(1))
If ! SX1->(dbSeek(PadR("MTR263",nTamSx1Grp)+"12"))
	aHelpPor :={}
	aHelpEng :={}
	aHelpSpa :={}
	aAdd( aHelpPor, "Considera a sequencia de impressao do" )
	aAdd( aHelpPor, "relatório: " )
	aAdd( aHelpPor, "   - Por Emissão, Entradas e Saidas" )
	aAdd( aHelpPor, "   - Por cálculo" )
	aAdd( aHelpEng, "Consider the report print sequence:" )
	aAdd( aHelpEng, "     - Per Emission, Inflow and Outflow" )
	aAdd( aHelpEng, "     - Per calculation" )
	aAdd( aHelpSpa, "Considera la secuencia de impresion del" )
	aAdd( aHelpSpa, "informe: " )
	aAdd( aHelpSpa, "   - Por Emission, Entradas y Salidas" )
	aAdd( aHelpSpa, "   - Por calculo" )

	PutSx1("MTR263", "12", "Sequencia Impressao  ?","¿Sec. Impresion ?","Printing Sequence ?","mv_chc"	,"N"	,01, 0 , ,;
			"C","","","","","mv_par12","Emissao+TES","Emission+TES","Emission+TIO","","Calculo","Calculo","Calculation","",;
			"","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
			
ElseIf SX1->(dbSeek(PadR("MTR263",nTamSx1Grp)+"12")) .And.  Trim(SX1->X1_PERGUNT) <> "Sequencia Impressao  ?"
	RecLock("SX1",.F.)
	SX1->(DbDelete())
	SX1->(MsUnlock())                     

	aHelpPor :={}
	aHelpEng :={}
	aHelpSpa :={}
	aAdd( aHelpPor, "Considera a sequencia de impressao do" )
	aAdd( aHelpPor, "relatório: " )
	aAdd( aHelpPor, "   - Por Emissão, Entradas e Saidas" )
	aAdd( aHelpPor, "   - Por cálculo" )
	aAdd( aHelpEng, "Consider the report print sequence:" )
	aAdd( aHelpEng, "     - Per Emission, Inflow and Outflow" )
	aAdd( aHelpEng, "     - Per calculation" )
	aAdd( aHelpSpa, "Considera la secuencia de impresion del" )
	aAdd( aHelpSpa, "informe: " )
	aAdd( aHelpSpa, "   - Por Emission, Entradas y Salidas" )
	aAdd( aHelpSpa, "   - Por calculo" )

	//PutSx1("MTR263","12","Estabelecimento (1)","Establecimiento (1)","Establishment (1)","mv_chc",;
	//"C",60,0,0,"G","","","","","mv_par12","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa) 

	PutSx1("MTR263", "12", "Sequencia Impressao  ?","¿Sec. Impresion ?","Printing Sequence ?","mv_chc"	,"N"	,01, 0 , ,"C","","","","","mv_par12","Emissao+TES","Emission+TES","Emission+TIO","","Calculo","Calculo","Calculation","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
EndIf

aHelpPor :={}
aHelpEng :={}
aHelpSpa :={}
aAdd( aHelpPor, "Informe o Método de Avaliação." )
aAdd( aHelpEng, "Enter the Evaluation Method." )
aAdd( aHelpSpa, "Informe el Método de Evaluación." )

PutSX1("MTR263","13","Método de Avaliação","Método de Valuación" ,"Evaluation Method","mv_chd",;
"C",4 ,0,0,"G"," ","P6"," "," ","mv_par13"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpPor,aHelpEng,aHelpSpa) 

If SX1->(dbSeek(PadR("MTR263",nTamSx1Grp)+"13"))
	If AllTrim(UPPER(SX1->X1_PERSPA)) != Alltrim(Upper("Método de Valuación?"))
		Reclock("SX1",.F.)
		SX1->X1_PERSPA := "Método de Valuación?"
		SX1->(MsUnlock())
	EndIf
EndIf

aHelpPor := {'Considera a lista de produtos sem',;
		     'movimentos.'}
aHelpSpa := {'Considera que la lista de productos sin',;
		     'movimientos.'}
aHelpEng := {'Considers the list of products with no',;
		     'movements.'}

PutSx1("MTR263","14", "Mostra Prods S/Movim?","¿Lista Prods S/Movim ?","Printing Sequence ?","mv_che"	,"N",01, 0 , ,"C","","","","","mv_par14","Sim","Si","Yes","","Não","No","No","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)


aAdd( aHelpPor01, "Informe o estabelecimento desejado" )
aAdd( aHelpEng01, "Enter the establishment" )
aAdd( aHelpSpa01, "Informe el establecimiento deseado" )

PutSx1( "MTR263","15","Estabelecimento (1):","Establecimiento (1).","Establishment (1)","MV_CHF",;
"C",7,0,0,"G","","","","","mv_par15","","","","","","","","","","","","","","","","",aHelpPor01,aHelpEng01,aHelpSpa01)

PutSx1("MTR263","16","Gera Arquivo?","¿Genera Archivo?","Generates file?","MV_CHG","N",1,0,0,"C","","","","","MV_PAR16","Sim","Si","Yes","",;
"Nao","No","No","","","","","","","","","",{"Informe se deve ser gerado o arquivo magnetico"},{"Generate a magnetic file"},{"Informe si debe generar un arquivo magnetico"})

PutSx1("MTR263","17","Diretorio ?","¿Directorio?","Directory?","MV_CHH","C",40,0,0,"G","","DIR","","","MV_PAR17","","","","",;
"","","","","","","","","","","","",{"Diretorio do arquivo"},{"Directory file determination"},{"Directorio de los archivos"})

RestArea(aAreaSX1)

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³EstAtuSX5 ³ Autor ³Bruno Schmidt	        ³ Data ³ 03/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5    		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao EST                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX5()

Local aSX5   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX5	 := .F.

aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}


aAdd(asx5,{Space(Len(xFilial("SX5"))),"P6","01","MÉDIA PONDERADA"					 ,"PROMEDIO PONDERADO"				  ,"WEIGHTED AVERAGE"			  })
aAdd(asx5,{Space(Len(xFilial("SX5"))),"P6","02","PRIMEIRAS ENTRADAS,PRIMEIRAS SAIDAS","PRIMERAS ENTRADAS,PRIMERAS SALIDAS","FIRST INFLOWS, FIRST OUTFLOWS"})
aAdd(asx5,{Space(Len(xFilial("SX5"))),"P6","03","EXISTÊNCIAS BASICAS"				 ,"EXISTENCIAS BASICAS"				  ,"BASIC STOCKS"	   			  })
aAdd(asx5,{Space(Len(xFilial("SX5"))),"P6","04","CONSIGNAÇÃO ENTREGUE"			   	 ,"DETALLISTA"					      ,"DETAILED"					  })
aAdd(asx5,{Space(Len(xFilial("SX5"))),"P6","05","INDENTIFICAÇÃO ESPECÍFICA"	   	 ,"INDENTIFICACIÓN ESPECÍFICA"		  ,"SPECIFIC IDENTIFICATION"	  })
aAdd(asx5,{Space(Len(xFilial("SX5"))),"P6","09","OUTROS"					 		 ,"OTROS"		   					  ,"OTHERS"		  				  })


ProcRegua(Len(aSX5))

dbSelectArea("SX5")
dbSetOrder(1)
For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])	
			lSX5	:= .T.
			RecLock("SX5",.T.)
	   
			For j:=1 To Len(aSX5[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
		EndIf			
	EndIf
Next i
Return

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

Local oDlg
Local cTitulo	:= STR0075 //"Selecione os Armazéns "
Local oOk		:= LoadBitmap( GetResources(), "CHECKED" )
Local oNo		:= LoadBitmap( GetResources(), "UNCHECKED" )
Local oChk1
Local oChk2
Local nOpc		:= 0
Local nX		:= 0


Private oLbx
Private lMark	:= .F.
//+-----------------------------------------------+
//| Monta a tela para usuario visualizar consulta |
//+-----------------------------------------------+

IF cLocal1=='**'
	cLocal1:="("
	aLocal:={}
	
	cSql003:=""
	cSql003+= " SELECT B2_LOCAL LOCAL1  "
	cSql003+= " FROM "+ RetSqlName("SB2") + " SB2"
	cSql003+= " WHERE SB2.B2_FILIAL = '" + xFilial('SB2')+ "' "
	cSql003+= " AND SB2.D_E_L_E_T_ = ' ' "
	cSql003+= " AND SB2.B2_LOCAL <> '  '    "
	cSql003+= " GROUP BY B2_LOCAL "
	cAliasTSB2 := GetNextAlias()
	//MemoWrite( 'c:\caixa_'+ccaixa+'.txt', cSql003 )
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql003 ), cAliasTSB2,.T.,.T.)
	(cAliasTSB2)->(dBGotop())
	WHILE ! EOF()
		aAdd(aLocal, { .F., (cAliasTSB2)->LOCAL1,STR0055+(cAliasTSB2)->LOCAL1}) // 'ARMAZEM '
		DBSKIP()
	ENDDO

	IF Select( cAliasTSB2 ) > 0
		dbSelectArea( cAliasTSB2 )
		dbCloseArea()
	EndIf
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,500 PIXEL
	
	@ 10,10 LISTBOX oLbx FIELDS HEADER ;
	" ", STR0056, STR0057;  // "Codigo"####"Descricao"
	SIZE 230,095 OF oDlg PIXEL ON dblClick(aLocal[oLbx:nAt,1] := !aLocal[oLbx:nAt,1])
	
	oLbx:SetArray( aLocal )
	oLbx:bLine := {|| {Iif(aLocal[oLbx:nAt,1],oOk,oNo),;
	aLocal[oLbx:nAt,2],;
	aLocal[oLbx:nAt,3]}}
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION (nOpc:=1,oDlg:End()) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
	
	If nOpc==1 .And. Len(aLocal) >= 1
		For nX:=1 To Len(aLocal)
			If aLocal[nX,1]
				cLocal1+="'"+aLocal[nX,2]+"',"
			EndIf
		Next nX
	Endif
	cLocal1:=SUBSTR(cLocal1,1,len(alltrim(cLocal1))-1)+')'
ELSE
	aAdd(aLocal, { .T., cLocal1,''})
	cLocal1:="('"+PADR(cLocal1,nTamLocal)+"')"  // "('"+alltrim(cLocal1)+"')"
ENDIF
IF cLocal1 == '(' .OR. EMPTY(cLocal1)
	aAdd(aLocal, { .T., PADR('01',nTamLocal),''})
	cLocal1 :="('"+PADR('01',nTamLocal)+"')"
Endif
Return(cLocal1)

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
DEFAULT cTipo := ""

Do Case
	Case cTipo == "ME"		// MERCADERIA
		cTipoS := "01"
	Case cTipo == "PA"	// PRODUCTO TERMINADO
		cTipoS := "02"
	Case cTipo $ "MC|MP|PI|PP"	// MATERIAS PRIMAS Y AUXILIARES - MATERIALES
		cTipoS := "03"
	Case cTipo == "EM"	// ENVASES Y EMBALAJES
		cTipoS := "04"
	Case cTipo == "OI"	// SUMINISTROS DIVERSOS
		cTipoS := "05"
	Otherwise	// Otros (Especificar)
		// AI BN GG MO PV SL SP
		cTipoS := "99 - "+Trim(Posicione("SX5",1,xFilial("SX5")+"02"+cTipo,"X5_DESCSPA"))
EndCase
Return(cTipoS)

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
DEFAULT cUMedida := ""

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
Return(cUM)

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

#IFDEF TOP
	cQuery := "SELECT B1_COD FROM "+RetSqlName("SB1")+" "
	cQuery += "WHERE B1_FILIAL = '"+xFilial("SB1")+"' "
	cQuery += "AND B1_COD >= '"+mv_par01+"' AND B1_COD <= '"+mv_par02+"' AND D_E_L_E_T_ = ''"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliPr,.T.,.T.)
	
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
#ELSE
	dbSelectArea("SB1")
	dbSetOrder(1)
	SB1->(MsSeek(xFilial("SB1")+mv_par01,.T.))
	While xFilial("SB1") == B1_FILIAL .And. SB1->B1_COD <= mv_par02
		If !(TRB->(MsSeek(SB1->B1_COD)))
			RecLock("TRB",.T.)
			TRB->PRODUTO := SB1->B1_COD
			TRB->NUMDOC  := "***SEM-MOV***"
			TRB->(MsUnlock())
		EndIf
		SB1->(dbSkip())
	EndDo
#ENDIF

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

Local nHdl     := 0
Local cLin     := ""
Local cSep     := "|"
Local nCont    := 0
Local cArq     := ""
Local dDtDigit := CTOD("  /  /  ")
Local cExisten := " "
Local cQuantT  := 0
Local cQuantTo := 0
Local nCusIni  := 0
Local cCusInic := 0
Local cNodia := ""   
Local cNodiaM := ""
Local cNodia1:=""
Local cNodia2:=""
Local nTam1    := 1
Local nCont1    := 0
Local cSerNfRcn := ""
Local cSerieNfR := ""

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
	ApMsgStop("Ocorreu um erro ao criar o arquivo.")
Else
				
		dbSelectArea("TRB")
		TRB->(dbGoTop())
		Do While TRB->(!EOF()).And. MV_PAR14 == 2
		
			cLin:=""
			cProduto := PRODUTO			
			nCusto := 0
			dDtDigit := TRB->DTDIGIT1
			nCusIni  := TRB->CUSTINI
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
				
				If !Empty (AllTrim(cNodia))			
					cLin +=cNodiaM
				Else
					cLin += ""	
				EndIf
					
				cLin += cSeP
							
			// - 04 Estabelecimento		
						
				cLin += AllTrim(MV_PAR15)
				cLin += cSep
								
			 // - 05 Código del catálogo utilizado tabela 13 -  USAR 3(EAN) OU 9(OUTROS)	
			 	
			 	lCodBar:=.F. 
			 	SB1->(DbSetOrder(1))
				SB1->(MsSeek(xFilial("SB1")+TRB->PRODUTO))
			 	If SB1->B1_CODBAR <> " "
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
						  
				//SB5->(DbSetOrder(1))
				//SB5->(DbSeek(xFilial("SB5")+TRB->PRODUTO))											
				//cLin += AllTrim(SB5->B5_CODEXIS)
				cLin += ""
				cLin += cSep
				
			// - 09 Fecha de emisión del documento de traslado, comprobante de pago, documento interno o similar
									
				cLin += SubStr(DTOC(Emissao),1,6)+SubStr(DTOS(Emissao),1,4)
				cLin += cSeP    
					
			// - 10 Tipo del documento de traslado, comprobante de pago, documento interno o similar TABELA 10	
				aArea:=Getarea()					
				If AllTrim(TRB->TIPODOC) $ "REM|NF|FAC|RCN|RFN"
					dbSelectArea("SF4")
					Dbsetorder(1)
					If dbseek(cFilial+TRB->TES)
					  	If ALLTRIM(SF4->F4_TPOP) $ "01|02|03|04|05|06"			  
							If AllTrim(TRB->TIPODOC) $ "NDI" 
					          cLin +="07"
					       ElseIf AllTrim(TRB->TIPODOC) $ "FAC" 
					          cLin +="01"
					       ElseIf AllTrim(TRB->TIPODOC) $ "RCN|RFN" 
					          cLin +="09"
					       ElseIf AllTrim(TRB->TIPODOC) $ "NCC" 
					          cLin +="08"		      
						   EndIf	
		          		Else 
			          		If AllTrim(TRB->TIPODOC) $ "NDI" 
					          cLin +="07"
					        ElseIf AllTrim(TRB->TIPODOC) $ "FAC" 
					          cLin +="01"
					        ElseIf AllTrim(TRB->TIPODOC) $ "RCN|RFN"
					          cLin +="09"
					        ElseIf AllTrim(TRB->TIPODOC) $ "NCC" 
					          cLin +="08"		      
							Else	
								cLin +="00"
							EndIf
		          		EndIf
		          	EndIf
		        EndIf 		
		        RestArea(aArea)	
          					   
				cLin += cSeP 
				  		
			// - 11 Número de serie del documento de traslado, comprobante de pago, documento interno o similar
				
				If AllTrim(TRB->TIPODOC) $ "RCN|FAC" .AND. lSerie2 .AND. !Empty(AllTrim(TRB->SERIE2))
					cSerNfRcn := ""
					cSerieNfR := ""
					
					cSerNfRcn := AllTrim(TRB->SERIE2)
					nTam1 := Len(cSerNfRcn)
					
					cSerieNfR := cSerNfRcn
						
					For nTam1 := Len(cSerNfRcn)+1 to 4
						cSerieNfR += "0" + cSerNfRcn
					Next
					cLin += AllTrim(cSerieNfR)
					
				Elseif AllTrim(TRB->TIPODOC) $ "RCN|FAC" .AND. !Empty(AllTrim(TRB->SERIE))	
					cSerNfRcn := ""
					cSerieNfR := ""
					
					cSerNfRcn := AllTrim(TRB->SERIE)
					nTam1 := Len(cSerNfRcn)
											
					For nTam1 := Len(cSerNfRcn)+1 to 4
						cSerieNfR += "0" 
					Next
					cSerieNfR += cSerNfRcn
					cLin += AllTrim(cSerieNfR)
					
				Elseif AllTrim(TRB->TIPODOC) $ "RCN|FAC" .AND. Empty(AllTrim(TRB->SERIE))
					cLin += "0000"  					
				ElseIf lSerie2 .And. !Empty(AllTrim(TRB->SERIE2))
					cLin += AllTrim(TRB->SERIE2)	
				Elseif  !Empty(AllTrim(TRB->SERIE))
					cLin += AllTrim(TRB->SERIE)
				Else
					cLin += "0"				
				EndIf	
				cLin += cSeP 
																						  																						  
			// - 12 Número del documento de traslado, comprobante de pago, documento interno o similar 
				
				If !Empty(AllTrim(TRB->NUMDOC)) .And. AllTrim(TRB->TIPODOC) $ "RCN|FAC"
					cLin += Right(AllTrim(TRB->NUMDOC),8)				
				ElseIf !Empty (AllTrim(TRB->NUMDOC)) 
					cLin += AllTrim(TRB->NUMDOC)
				Else
					cLin += "0"	
				EndIf		
				cLin += cSeP
										  										  
			// - 13 Tipo de operación efectuada - TABELA 12, Creado en el UPDEST43
				  				  
				aArea:=Getarea()					
				If AllTrim(TRB->TIPODOC) $ "REM|NF|FAC|RCN|RFN"
					dbSelectArea("SF4")
					Dbsetorder(1)
					If dbseek(cFilial+TRB->TES)
						If Alltrim(SF4->F4_TPOP) <> ""
							cLin += AllTrim(SF4->F4_TPOP)	
						Else
				 			cLin += "99"
						Endif		
					EndIf 
				Else
					cLin +="99"
				EndIf
		        RestArea(aArea)					
				cLin += cSeP
				
			// - 14 Descripción de la existencia P7 - Tabela 05 da Existencia, Creado en el UPDEST43  
							 				
				SX5->(DBSetOrder(1))
				SX5->(MsSeek(xFilial("SX5")+"P7"+SB1->B1_TIPOEX))
				cExisten := IIf(SX5->(Found()),Trim(X5Descri())," ")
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
			
				SB1->(DbSetOrder(1))
				SB1->(MsSeek(xFilial("SB1")+TRB->PRODUTO))			
				If Round(CUSTOTAL,aTamT[2])/QUANT > 0	
					If QUANT != 0 .And. AllTrim(TRB->TES) <= "500"		       	
						nCusto := Round(CUSTOTAL,aTamT[2])/QUANT
						cLin += AllTrim(StrTran(Transform(nCusto,"@E 9999999999.99"),",","."))
					ElseIf QUANT != 0 .And. AllTrim(TRB->TES) > "500"
						nCusto := Round(CUSTOTAL,aTamT[2])/QUANT
						cLin += AllTrim(StrTran(Transform(nCusto,"@E 9999999999.99"),",","."))
					Else	
						cLin += "0.00"	
					EndIf	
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
					cQuantT  := QUANT
					cCusInic := CUSTINI
					cQuantTo += cQuantT += cCusInic
					cLin += AllTrim(StrTran(Transform(cQuantTo,"@E 999999999999.99"),",","."))
				Else
					cQuantT  := QUANT
					cCusInic := CUSTINI
					cQuantTo -= cQuantT -= cCusInic
					cLin += AllTrim(StrTran(Transform(cQuantTo,"@E 999999999999.99"),",","."))
				EndIf	
			 	cLin += cSeP
			 					
			// - 24 Costo unitario del saldo final. Obligatorio si campo 23 <> '0.00' . Positivo o '0.00'
				If CUSTUNI > 0 	 		
					cLin += AllTrim(StrTran(Transform(CUSTUNI,"@E 999999999999.99"),",","."))
				Else
					cLin += "0.00"
				EndIf									 		
			 	cLin += cSeP	
			 				
			// - 25 Costo total del saldo final. Producto del campo 23 y del campo 24. Excepcionalmente puede ser negativo
			
			 	cLin += AllTrim(StrTran(Transform(CUSFINAL,"@E 999999999999.99"),",","."))						 	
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
			EndIf 	
	
		EndDo	
		fClose(nHdl)
		MsgAlert(STR0080,"Archivo")
EndIf
Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VerPerg³ Autor ³                        ³ Data ³ 12.02.2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar código do estabelecimento                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Fiscal Peru - Registro de Inventário - Arquivo Magnetico   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VerPerg()

Local oReport

Aviso(STR0077,STR0078,{STR0079},2)

Return(oReport)

