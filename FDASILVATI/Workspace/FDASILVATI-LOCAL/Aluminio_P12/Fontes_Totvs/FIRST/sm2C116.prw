#INCLUDE "SM2C116.CH"
#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2C116  ³ Autor ³ Jose C. Frasson       ³ Data ³ 02.09.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rela‡„o entre NFs Originais X NFs Frete                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM2C116  		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum			                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM2C116()
LOCAL wnrel,cNomeArq
LOCAL cString	:="SF8"
Local aPerg := {;
	{"M2C116",	"01",	"De Emissão         ?",	"",	"",	"mv_ch1",	"D",08,	0,	0,	"G",	"",	"MV_PAR01",	"",	"",	"",	"01/01/10",	"","","","","","","","","","","","","","","","","","","","",""},;
	{"M2C116",	"02",	"Até Emissão        ?",	"",	"",	"mv_ch2",	"D",08,	0,	0,	"G",	"",	"MV_PAR02",	"",	"",	"",	"31/12/10",	"","","","","","","","","","","","","","","","","","","","",""},;
	{"M2C116",	"03",	"De Data Digit      ?",	"",	"",	"mv_ch3",	"D",08,	0,	0,	"G",	"",	"MV_PAR03",	"",	"",	"",	"01/01/10",	"","","","","","","","","","","","","","","","","","","","",""},;
	{"M2C116",	"04",	"Até Data Digit     ?",	"",	"",	"mv_ch4",	"D",08,	0,	0,	"G",	"",	"MV_PAR04",	"",	"",	"",	"31/12/10",	"","","","","","","","","","","","","","","","","","","","",""},;
	{"M2C116",	"05",	"Da NF de Frete 	?",	"",	"",	"mv_ch5",	"C",09,	0,	0,	"G",	"",	"mv_par05",	"",	"",	"",	"      ",	"","","","","","","","","","","","","","","","","","","","",""},;
	{"M2C116",	"06",	"Da Serie da NF  	?",	"",	"",	"mv_ch5",	"C",03,	0,	0,	"G",	"",	"mv_par06",	"",	"",	"",	"   ",		"","","","","","","","","","","","","","","","","","","","",""},;
	{"M2C116",	"07",	"Até NF de Frete    ?",	"",	"",	"mv_ch6",	"C",09,	0,	0,	"G",	"",	"mv_par07",	"",	"",	"",	"ZZZZZZ",	"","","","","","","","","","","","","","","","","","","","",""},;
	{"M2C116",	"08",	"Até Serie  	    ?",	"",	"",	"mv_ch5",	"C",03,	0,	0,	"G",	"",	"mv_par08",	"",	"",	"",	"ZZZ",		"","","","","","","","","","","","","","","","","","","","",""}}

CreateSX1(aPerg)
Pergunte("M2C116",.F.)

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("M2C116")
	oReport:PrintDialog()
Else
	SetPrint("M2C116",STR0001,"M2C116",110,.F.,.T.)  //"Relacao entre NFs Originais X NFs Frete/Importacao"
	SetDefault()
	RptStatus({|lEnd| C116Imp(@lEnd)},STR0001)  //"Relacao entre NFs Originais X NFs Frete/Importacao"
	EndPrint()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  25/06/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definição do objeto do relatório personalizável e das      º±±
±±º          ³ seções que serão utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(cPerg)
Local oReport
Local oSection1
Local oSection2

oReport:= TReport():New("M2C116",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Relacao entre NFs Originais X NFs Frete/Importacao"

oReport:SetPortrait()      //Define a orientação de página do relatório como retrato.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ NF de Frete                   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1 := TRSection():New(oReport,STR0029,{"SF8"},,,,,,.T.)//"NF de Frete"
oSection1:SetTotalInLine(.F.)

TRCell():New(oSection1,"cNFFrete"    ,"SF1",STR0030       ,PesqPict("SF1","F1_DOC")     ,9         ,/*lPixel*/,{|| SF8->F8_NFDIFRE})
TRCell():New(oSection1,"cSerie"      ,"SF1",STR0031       ,PesqPict("SF1","F1_SERIE")   ,3         ,/*lPixel*/,{|| SF8->F8_SEDIFRE})
TRCell():New(oSection1,"dEmissao"    ,"SF1",STR0032       ,PesqPict("SF1","F1_EMISSAO") ,10        ,/*lPixel*/,{|| POSICIONE("SF1",1,( SF8->F8_NFDIFRE + SF8->F8_SEDIFRE + SF8->F8_TRANSP),"F1_EMISSAO")})
TRCell():New(oSection1,"nValBrut"    ,"SF1",STR0033       ,PesqPict("SF1","F1_VALBRUT") ,14        ,/*lPixel*/,{|| POSICIONE("SF1",1,( SF8->F8_NFDIFRE + SF8->F8_SEDIFRE + SF8->F8_TRANSP),"F1_VALBRUT")},"RIGHT",,"RIGHT")
TRCell():New(oSection1,"cTransp"     ,"SF1",STR0034       ,PesqPict("SF1","F1_PESSOA")  ,6         ,/*lPixel*/,{|| SF8->F8_TRANSP})
TRCell():New(oSection1,"cNome"       ,"SA1",STR0035       ,PesqPict("SA1","A1_NOME")    ,100       ,/*lPixel*/,{|| "- " + POSICIONE("SA1",1,SF8->F8_TRANSP,"A1_NOME")})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ NF Original                   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection11 := TRSection():New(oSection1,STR0036,{"SF8"},,,,,,.T.,,,,3)//"NF Original"
oSection11:SetTotalInLine(.F.)

TRCell():New(oSection11,"cNFOrigi"    ,"SF8",STR0037       ,PesqPict("SF8","F8_NFORIG")  ,9         ,/*lPixel*/,{|| SF8->F8_NFORIG})
TRCell():New(oSection11,"cSerie"      ,"SF8",STR0038       ,PesqPict("SF8","F8_SERORIG") ,3         ,/*lPixel*/,{|| SF8->F8_SERORIG})
TRCell():New(oSection11,"dEmissao"    ,"SF1",STR0039       ,PesqPict("SF1","F1_EMISSAO") ,10        ,/*lPixel*/,{|| POSICIONE("SF1",1,( SF8->F8_NFORIG + SF8->F8_SERORIG + SF8->F8_FORNECE),"F1_EMISSAO")})
TRCell():New(oSection11,"nValBrut"    ,"SF1",STR0040       ,PesqPict("SF1","F1_VALBRUT") ,14        ,/*lPixel*/,{|| POSICIONE("SF1",1,( SF8->F8_NFORIG + SF8->F8_SERORIG + SF8->F8_FORNECE),"F1_VALBRUT")},"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nFornec"     ,"SF8",STR0041       ,PesqPict("SF8","F8_FORNECE") ,6         ,/*lPixel*/,{|| SF8->F8_FORNECE})
TRCell():New(oSection11,"cNome"       ,"SA1",STR0035       ,PesqPict("SA1","A1_NOME")    ,100       ,/*lPixel*/,{|| "- " + POSICIONE("SA1",1,SF8->F8_FORNECE,"A1_NOME")})

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  25/06/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatório definido pelo usuario de acordo com as  ³±±
±±³          ³seções/células criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)
Local oSec1      := oReport:Section(1)
Local oSec11     := oReport:Section(1):Section(1)
Local nRegOri

oSec1:Cell("cNome"):SetTitle("")
oSec11:Cell("cNome"):SetTitle("")

dbSelectArea("SF8")
dbSetOrder(3)

dbSelectArea("SF1")
dbSetOrder(1)

If !Empty(MV_PAR05) .And. !Empty(MV_PAR06)
	dbSetOrder(5)
	dbSeek(xFilial("SF1") + MV_PAR05 + MV_PAR06)
Else
	dbGotop()
Endif

If !SF1->(Eof())
	Do While !Eof()
	
		If SF1->F1_TIPO <> "3" 	
			dbSkip()
			Loop
		Endif   
		
		If SF1->F1_ORIGLAN <> "F " 	
			dbSkip()
			Loop
		Endif   

		If SF1->F1_DOC < MV_PAR05 .Or. SF1->F1_DOC > MV_PAR07
			dbSkip()
			Loop
		Endif   
		
		If SF1->F1_SERIE < MV_PAR06 .Or. SF1->F1_SERIE > MV_PAR08
			dbSkip()
			Loop
		Endif   

		If Dtos(SF1->F1_EMISSAO) < Dtos(MV_PAR01) .Or. Dtos(SF1->F1_EMISSAO) > Dtos(MV_PAR02) 
			dbSkip()
			Loop
		Endif 
		
		If Dtos(SF1->F1_DTDIGIT) < Dtos(MV_PAR03) .Or. Dtos(SF1->F1_DTDIGIT) > Dtos(MV_PAR04) 
			dbSkip()
			Loop
		Endif 
		
		lFirst:=.F.
        
        dbSelectArea("SF8")
        dbSeek( xFilial("SF8") + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_PESSOA )
		
		oSec1:Init()
		oSec1:PrintLine()
		
		oSec11:Init()
		
		While !Eof() .And. SF8->F8_FILIAL = xFilial("SF8") .And.;
			SF8->F8_NFDIFRE == SF1->F1_DOC 		.And.;
			SF8->F8_SEDIFRE == SF1->F1_SERIE 	.And.;
			Alltrim(SF8->F8_TRANSP)  == Alltrim(SF1->F1_PESSOA)
			
			nRegOri := SF1->(Recno())
			oSec11:PrintLine()
			SF1->(dbGoto(nRegOri))
			
			dbSelectArea("SF8")
			dbSkip()
		EndDo
		
		oSec11:Finish()
		oSec1:Finish()
		oReport:ThinLine()
		
		dbSelectArea("SF1")
		dbSkip()
	EndDo
Else
	HELP(2,STR0026,STR0027,STR0028) //"Atenção"###"Não existem registros com o filtro informado"###"Verifique os parâmetros da rotina"
	lContinua := .F.
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C116Imp  ³ Autor ³ Jose C. Frasson       ³ Data ³ 02.09.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ C116Imp(ExpL1,ExpC1,ExpC2)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Variavel p/ controle de interrupcao pelo usuario   ³±±
±±³          ³ ExpC1 = Codigo do relatorio                                ³±±
±±³          ³ ExpC2 = Alias do arquivo                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C116                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function C116Imp()
LOCAL lFirst:=.T.
LOCAL nRegOri
PRIVATE cIndex,cKey,cCond
PRIVATE nLin:=80

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF8")
dbSetOrder(3)

dbSelectArea("SF1")
dbSetOrder(1)

If !Empty(MV_PAR05) .And. !Empty(MV_PAR06)
	dbSetOrder(5)
	dbSeek(xFilial("SF1") + MV_PAR05 + MV_PAR06)
Else
	dbGotop()
Endif
SetRegua(LastRec())

If !SF1->(Eof())
	Do While !Eof()
		IncRegua()
	
		If SF1->F1_TIPO <> "3" 	
			dbSkip()
			Loop
		Endif   
		
		If SF1->F1_ORIGLAN <> "F " 	
			dbSkip()
			Loop
		Endif   

		If SF1->F1_DOC < MV_PAR05 .Or. SF1->F1_DOC > MV_PAR07
			dbSkip()
			Loop
		Endif   
		
		If SF1->F1_SERIE < MV_PAR06 .Or. SF1->F1_SERIE > MV_PAR08
			dbSkip()
			Loop
		Endif   

		If Dtos(SF1->F1_EMISSAO) < Dtos(MV_PAR01) .Or. Dtos(SF1->F1_EMISSAO) > Dtos(MV_PAR02) 
			dbSkip()
			Loop
		Endif 
		
		If Dtos(SF1->F1_DTDIGIT) < Dtos(MV_PAR03) .Or. Dtos(SF1->F1_DTDIGIT) > Dtos(MV_PAR04) 
			dbSkip()
			Loop
		Endif 
		
		If nLin > 60
			nLin := cabec(,STR0009,STR0010,"M2C116") + 1
		Endif
	
		If !lFirst
			@ nLin,000 PSAY __PrtThinLine()
			nLin++
		EndIf
		lFirst:=.F.
	
		@ nLin,02	PSAY SF1->F1_DOC
		@ nLin,12	PSAY SF1->F1_SERIE
		@ nLin,17	PSAY SF1->F1_EMISSAO
		@ nLin,27	PSAY Transform(SF1->F1_VALBRUT, "@e 999,999,999.99")
		@ nLin,43	PSAY SF1->F1_PESSOA + " - " + Left(POSICIONE("SA1",1,SF1->F1_PESSOA,"A1_NOME"),70)
		nLin++
        
        dbSelectArea("SF8")
        dbSeek( xFilial("SF8") + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_PESSOA )
		
		While !Eof() .And. SF8->F8_FILIAL = xFilial("SF8") .And.;
			SF8->F8_NFDIFRE == SF1->F1_DOC 		.And.;
			SF8->F8_SEDIFRE == SF1->F1_SERIE 	.And.;
			Alltrim(SF8->F8_TRANSP)  == Alltrim(SF1->F1_PESSOA)
			IncRegua()

			If nLin > 60
				nLin := cabec(,STR0009,STR0010,"M2C116") + 1
			Endif

//                     o....o....1....o....2....o....3....o....4....o....5....o....6....o....7....o....8
//						    999999    xxx  99/99/99  999,999,999.99  999999 - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  
//						  NF Orig.  Serie  Emissao      Valor da NF  Fornecedor

			@ nLin,06	PSAY SF8->F8_NFORIG
			@ nLin,16	PSAY SF8->F8_SERORIG
            
			nRegOri := SF1->(Recno())
			
			@ nLin,21	PSAY POSICIONE("SF1",1,( SF8->F8_NFORIG + SF8->F8_SERORIG + SF8->F8_FORNECE),"F1_EMISSAO")
			@ nLin,31	PSAY Transform(SF1->F1_VALBRUT,"@e 999,999,999.99")
			
			SF1->(dbGoto(nRegOri))
			
			@ nLin,47	PSAY SF8->F8_FORNECE + " - " + Left(POSICIONE("SA1",1,SF8->F8_FORNECE,"A1_NOME"),70)
	
			nLin++
			dbSelectArea("SF8")
			dbSkip()
		EndDo
		nLin++
		dbSelectArea("SF1")
		dbSkip()
	EndDo
Else
	HELP(2,STR0026,STR0027,STR0028) //"Atenção"###"Não existem registros com o filtro informado"###"Verifique os parâmetros da rotina"
	lContinua := .F.
EndIf

nLin++
@ nLin, 002 Psay __PrtFatLine()
Roda()
Return
