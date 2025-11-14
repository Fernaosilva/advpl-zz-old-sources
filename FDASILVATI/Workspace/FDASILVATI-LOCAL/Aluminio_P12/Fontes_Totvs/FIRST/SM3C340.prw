#INCLUDE "SM3C340.CH"
#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM3C340  ³ Autor ³ Adalton Martins Gomes ³ Data ³ 20.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio de Controle de Materiais de Terceiros em nosso po-³±±
±±³          ³der e nosso Material em poder de Terceiros.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ SM3C340(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM3C340()
LOCAL wnrel, nOrdem
LOCAL Tamanho := "G"
LOCAL cDesc1  := STR0001	//"Este programa ira emitir o Relatorio de Materiais"
LOCAL cDesc2  := STR0002	//"de Terceiros em nosso poder e/ou nosso Material em"
LOCAL cDesc3  := STR0003	//"poder de Terceiros."
LOCAL cString := "SB6"
LOCAL aOrd    := {OemToAnsi(STR0004),OemToAnsi(STR0005),OemToAnsi(STR0006)}	//" Produto/Local "###" Cliente/Fornecedor "###" Dt. Mov/Produto "
Local aPerg	  :={}

PRIVATE aReturn := {OemToAnsi(STR0007), 1,OemToAnsi(STR0008), 1, 2, 1, "",1 }		//"Zebrado"###"Administracao"
PRIVATE nomeprog:= "SM3C340"
PRIVATE aLinha  := { },nLastKey := 0
PRIVATE cPerg   := "M3C340"

PRIVATE Titulo  := OemToAnsi(STR0009)	//"Relacao de materiais de Terceiros e em Terceiros"
PRIVATE cabec1, cabec2, nTipo, CbTxt, CbCont
PRIVATE lListCustM := .T.

CbTxt := SPACE(10)
CbCont:= 00
li	  := 80
m_pag := 01

//FDelSX1("M3C340")

Aadd(aPerg,{"M3C340","01",STR0085,STR0085,STR0085, "mv_ch1", "C", 6, 0, 0,"G", "","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","","SA1"})
Aadd(aPerg,{"M3C340","02",STR0086,STR0086,STR0086, "mv_ch2", "C", 6, 0, 0,"G", "","mv_par02","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SA1"})
Aadd(aPerg,{"M3C340","03",STR0087,STR0087,STR0087, "mv_ch3", "C", 15,0, 0,"G", "","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SB1"})
Aadd(aPerg,{"M3C340","04",STR0088,STR0088,STR0088, "mv_ch4", "C", 15,0, 0,"G", "","mv_par04","","","","ZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SB1"})
Aadd(aPerg,{"M3C340","05",STR0089,STR0089,STR0089, "mv_ch5", "D", 0, 0, 0,"G", "","mv_par05","","","","01/01/08","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{"M3C340","06",STR0090,STR0090,STR0090, "mv_ch6", "D", 0, 0, 0,"G", "","mv_par06","","","","31/12/08","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{"M3C340","07",STR0091,STR0091,STR0091, "mv_ch7", "N", 1, 0, 1,"C", "","mv_par07","Todos","Todos","All","","","Em aberto","Em aberto","Em aberto","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{"M3C340","08",STR0092,STR0092,STR0092, "mv_ch8", "N", 1, 0, 2,"C", "","mv_par08","De Terceiros","De Terceiros","De Terceiros","","","Em Terceiros","Em Terceiros","Em Terceiros","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{"M3C340","09",STR0093,STR0093,STR0093, "mv_ch9", "N", 1, 0, 1,"C", "","mv_par09","1a Moeda","1a Moeda","1a Moeda","","","2a Moeda","2a Moeda","2a Moeda","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{"M3C340","10",STR0094,STR0094,STR0094, "mv_chA", "N", 1, 0, 2,"C", "","mv_par10","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{"M3C340","11",STR0095,STR0095,STR0095, "mv_chB", "D", 0, 0, 0,"G", "","mv_par11","","","", "01/01/08","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{"M3C340","12",STR0096,STR0096,STR0096, "mv_chC", "D", 0, 0, 0,"G", "","mv_par12","","","", "31/12/08","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{"M3C340","13",STR0097,STR0097,STR0097, "mv_chD", "C", 20,0, 1,"G", "","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{"M3C340","14",STR0098,STR0098,STR0098, "mv_chE", "C", 20,0, 1,"G", "","mv_par14","","","","ZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{"M3C340","15",STR0099,STR0099,STR0099, "mv_chF", "N", 10,0, 1,"C", "","mv_par15","Por Documento","Por Documento","Por Documento","","","Por Item","Por Item","Por Item","","","","","","","","","","","","","","","","",""})

CreateSX1(aPerg)         

pergunte("M3C340",.F.)

			
wnrel := "SM3C340"

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("M3C340")
	oReport:PrintDialog()
Else	
	wnrel:=SetPrint(wnrel,Titulo,cPerg,Tamanho,.F.,.T.)
	
	If nLastKey == 27
		Return .T.
	Endif
	
	SetDefault(aReturn,cString)
	
	If nLastKey == 27
		Return .T.
	Endif   
	
	RptStatus({|lEnd| R480Imp(@lEnd,wnRel,cString,Tamanho)},titulo)
	
	EndPrint()
EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  03/08/12   º±±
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

oReport:= TReport():New("SM3C340",STR0055,cPerg, {|oReport| ReportPrint(oReport)},STR0055,,,,,.F.)//"Relatório de Poder de Terceiros"

oReport:SetLandScape()     //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Armazém                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:= TRSection():New(oReport,STR0068,{"SB1"},,,,,,.F.)//"Armazém"
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle(.T.)//Define se imprime as células da seção em linhas
oSection1:SetLineBreak(.T.)

TRCell():New(oSection1,"cProd"           ,"",Strtran(STR0017,":","")    ,"@!"                            ,15               ,/*lPixel*/,{|| SB1->B1_CODPROD})
TRCell():New(oSection1,"cDescProd"       ,"",STR0084                    ,"@!"                            ,39               ,/*lPixel*/,{|| "- "+AllTrim(Substr(SB1->B1_DESCRI,1,32)) + " / "+SB6->B6_LOCAL })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Saldos em Terceiro                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection2:= TRSection():New(oSection1,STR0067,{"SB6"},,,,,,.T.)//"Saldos em Terceiro"
oSection2:SetTotalInLine(.F.)

TRCell():New(oSection2,"cCliFor"         ,"SB6",STR0069                 ,PesqPict("SB6","B6_CLIFOR")     ,8                ,/*lPixel*/,{|| SB6->B6_CLIFOR})
TRCell():New(oSection2,"cDescFor"        ,"SB6",STR0082                 ,PesqPict("SA1","A1_NOME")       ,38               ,/*lPixel*/,{|| "- " + Posicione("SA1",1,SB6->B6_CLIFOR,"A1_NOME")})
TRCell():New(oSection2,"cNumero"         ,"SB6",STR0070                 ,PesqPict("SB6","B6_DOC")        ,9                ,/*lPixel*/,{|| SB6->B6_DOC})
TRCell():New(oSection2,"cSerie"          ,"SB6",STR0071                 ,PesqPict("SB6","B6_SERIE")      ,5                ,/*lPixel*/,{|| SB6->B6_SERIE})
TRCell():New(oSection2,"dEmiss"          ,"SB6",STR0072                 ,PesqPict("SB6","B6_EMISSAO")    ,10               ,/*lPixel*/,{|| SB6->B6_EMISSAO})
TRCell():New(oSection2,"cUnMed"          ,"SB6",STR0073                 ,PesqPict("SB6","B6_UM")         ,6                ,/*lPixel*/,{|| SB6->B6_UM})
TRCell():New(oSection2,"cLote"           ,"SB6",STR0060                 ,PesqPict("SB6","B6_LOTE")       ,22               ,/*lPixel*/,{|| SB6->B6_LOTE})
TRCell():New(oSection2,"nQuant"          ,"SB6",STR0074                 ,PesqPict("SB6","B6_QUANT")      ,15               ,/*lPixel*/,{|| SB6->B6_QUANT},"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nJaEntr"         ,"SB6",STR0075                 ,PesqPict("SB6","B6_QUANT")      ,15               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nSaldo"          ,"SB6",STR0076                 ,PesqPict("SB6","B6_QUANT")      ,15               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nTotNF"          ,"SB6",STR0077                 ,"@E 99,999,999,999.99"          ,15               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nTotDev"         ,"SB6",STR0078                 ,"@E 99,999,999,999.99"          ,15               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nCust"           ,"SB6",STR0079                 ,"@E 99,999,999,999.99999"       ,15               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"cTM"             ,"SB6",STR0064                 ,PesqPict("SB6","B6_TIPO")       ,3                ,/*lPixel*/,{|| SB6->B6_TIPO})
TRCell():New(oSection2,"dLanc"           ,"SB6",STR0080                 ,PesqPict("SB6","B6_DTDIGIT")    ,10               ,/*lPixel*/,{|| SB6->B6_DTDIGIT})
TRCell():New(oSection2,"dEntreg"         ,"SB6",STR0081                 ,PesqPict("SB6","B6_UENT")       ,11               ,/*lPixel*/,{|| SB6->B6_UENT})

oSection2:SetTotalText(STR0083)//TOTAL DO PRODUTO
TRFunction():New(oSection2:Cell("nQuant")	    ,/* cID */,"SUM",,"",PesqPict("SB6","B6_QUANT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,,{|| lImprime == .T. })
TRFunction():New(oSection2:Cell("nJaEntr")	    ,/* cID */,"SUM",,"",PesqPict("SB6","B6_QUANT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,,{|| lImprime == .T. })
TRFunction():New(oSection2:Cell("nSaldo")	    ,/* cID */,"SUM",,"",PesqPict("SB6","B6_QUANT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,,{|| lImprime == .T. })
TRFunction():New(oSection2:Cell("nTotNF")	    ,/* cID */,"SUM",,"","@E 99,999,999,999.99"    ,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,,{|| lImprime == .T. })
TRFunction():New(oSection2:Cell("nTotDev")	    ,/* cID */,"SUM",,"","@E 99,999,999,999.99"    ,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,,{|| lImprime == .T. })
TRFunction():New(oSection2:Cell("nCust")	    ,/* cID */,"SUM",,"","@E 99,999,999,999.99999" ,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,,{|| lImprime == .T. })

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  20/07/12   º±±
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
Local oSec2      := oReport:Section(1):Section(1)

LOCAL cCliFor, cProdLOCAL := ""
LOCAL cQuebra,aSaldo:={}
LOCAL nCusTot := nQuant := nQuJe := nTotal := nTotDev := nTotQuant := nTotQuJe := nTotSaldo := 0
LOCAL nGerTot := nGerTotDev:=nGerCusTot:=0
LOCAL nSaldo  := 0
Local nCusto  := 0
Local nPrUnit := 0
Local nIndSB6 := 0
Local cIndSB6 := ""
Local cNomArq := ""
Local cSeek   := ""
Local cLote   := ""
Local aAreaSB6:= {}
Local lImpTot := .F.

Private lImprime := .T.

If mv_par08 == 1
	oReport:SetTitle(STR0010) //"RELACAO DE MATERIAIS DE TERCEIROS EM NOSSO PODER - PRODUTO / LOCAL"
ElseIf mv_par08 == 2
	oReport:SetTitle(STR0011) //"RELACAO DE MATERIAIS NOSSOS EM PODER DE TERCEIROS - PRODUTO / LOCAL"
Else
	oReport:SetTitle(STR0012) //"RELACAO DE MATERIAIS DE TERCEIROS E EM TERCEIROS - PRODUTO / LOCAL"
EndIf

oSec1:Cell("cDescProd"):SetTitle("")

If mv_par15 == 1
	cIndSB6 := "B6_FILIAL+B6_IDENT+B6_PRODUTO+B6_LOCAL+B6_CLIFOR+B6_LOTE"
Else
	cIndSB6 := "B6_FILIAL+B6_PRODUTO+B6_LOCAL+B6_CLIFOR+B6_IDENT+B6_LOTE"
EndIf

dbSelectArea("SB6")

cNomArq := CriaTrab(,.F.)

If mv_par15 ==1
	IndRegua('SB6',cNomArq,cIndSB6,,,"Produto + Seq. Indent. + Local + Cliente/Forn + Loja + Lote")
Else
	IndRegua('SB6',cNomArq,cIndSB6,,,"Produto + Local + Cliente/Forn + Loja + Seq. Indent.+Lote")
EndIf
	
nIndSB6 := RetIndex('SB6')
#IFNDEF TOP
	dbSetIndex(cNomArq + OrdBagExt())
#ENDIF
dbSetOrder(nIndSB6 + 1)

ApplyFilter("B6_FILIAL == '"  + xFilial('SB6') +;
				"' .And. B6_PRODUTO >= '" + MV_PAR03 +;
				"' .AND. B6_PRODUTO <= '" + MV_PAR04 +;
				"' .AND. B6_CLIFOR <= '" + MV_PAR02 +;
				"' .AND. B6_CLIFOR >= '" + MV_PAR01 +;
				"' .AND. B6_LOTE <= '" + MV_PAR14 +;
				"' .AND. B6_LOTE >= '" + MV_PAR13 +;
				"' .AND. B6_QUANT <> 0 " +;
				" .AND. DTOS(B6_DTDIGIT) <= '" + DTOS(MV_PAR06) +;
				"' .AND. DTOS(B6_DTDIGIT) >= '" + DTOS(MV_PAR05) + "'")
				
SetRegua(LastRec())

While !Eof()
	
	IncRegua()
	
	If !Empty(aReturn[7])
		If !&(aReturn[7])
			dbSkip()
			Loop
		EndIf
	EndIf	

	If (B6_TES <= "500" .AND. B6_TIPO == "E") .OR.;
			(B6_TES > "500" .AND. B6_TIPO == "D")
		dbSkip()
		Loop
	EndIf
	
	aSaldo:=CalcTerc(SB6->B6_PRODUTO,SB6->B6_CLIFOR,SB6->B6_LOJA,SB6->B6_IDENT,SB6->B6_TES,,mv_par11,mv_par12,SB6->B6_LOTE,.T.)
	dbSelectArea("SB6")
	nSaldo  := aSaldo[1]
	nPrUnit := IIF(aSaldo[3]==0,SB6->B6_PRUNIT,aSaldo[3])
	
	If mv_par07 == 2 .And. nSaldo <= 0
		dbSkip()
		Loop
	EndIf
	If mv_par08 == 1 .And. B6_TIPO != "D"
		dbSkip()
		Loop
	ElseIf mv_par08 == 2 .And. B6_TIPO != "E"
		dbSkip()
		Loop
	EndIf
	
	nCusTot:=0
	nQuant :=0
	nQuJe  :=0
	nTotal :=0
	nTotDev:=0
	nSaldo :=0
	aSaldo :={}
	nCusto :=0
	cQuebra:= B6_PRODUTO+B6_LOCAL
	
	oSec2:Init()
	
	While !Eof() .And. xFilial("SB6") == B6_FILIAL .And. cQuebra == B6_PRODUTO+B6_LOCAL
		
		IncRegua()
		
		If !Empty(aReturn[7])
			If !&(aReturn[7])
				dbSkip()
				Loop
			EndIf
		EndIf	
		

		If (B6_TES <= "500" .AND. B6_TIPO == "E") .OR.;
				(B6_TES > "500" .AND. B6_TIPO == "D")
			dbSkip()
			Loop
		EndIf
	
		aSaldo:=CalcTerc(SB6->B6_PRODUTO,SB6->B6_CLIFOR,SB6->B6_LOJA,SB6->B6_IDENT,SB6->B6_TES,,mv_par11,mv_par12,SB6->B6_LOTE,.T.)
		dbSelectArea("SB6")
		nSaldo  := aSaldo[1]
		nPrUnit := IIF(aSaldo[3]==0,SB6->B6_PRUNIT,aSaldo[3])
		If mv_par07 == 2 .And. nSaldo <= 0
			dbSkip()
			Loop
		EndIf
		If mv_par08 == 1 .And. B6_TIPO != "D"
			dbSkip()
			Loop
		ElseIf mv_par08 == 2 .And. B6_TIPO != "E"
			dbSkip()
			Loop
		EndIf
		If cProdLOCAL != B6_PRODUTO+B6_LOCAL
			dbSelectArea("SB1")
			//Limpa filtros na SB1 que podem ter sido inseridos pelo treport.
			Set Filter To
			DBGoTop()
			If dbSeek(xFilial("SB1")+SB6->B6_PRODUTO)
				//Apenas imprime linha do produto se houver algum movimento.
				If(Empty(oReport:Section(1):GetAdvplExp("SB6")) .Or.;
					&("SB6->("+oReport:Section(1):GetAdvplExp("SB6")+")"))
					//Verifica se o produto nao foi excluido pelo filtro
					If !Empty(oReport:Section(1):GetAdvplExp("SB1"))
						If !&("SB1->("+oReport:Section(1):GetAdvplExp("SB1")+")")
							SB6->(DbSkip())
							Loop
						EndIf
					EndIf
					cProdLOCAL := SB6->B6_PRODUTO+SB6->B6_LOCAL
					lImpTot    := .T.
					oSec1:Init()
					dbSeek(xFilial("SB1")+SB6->B6_PRODUTO) //Por alguma razão, o sec init desposiciona quando há filtro na sb1
					oSec1:PrintLine()
					oSec1:Finish()
				Else
					SB6->(DbSkip())
					Loop
				EndIf
			Else
				If !Empty(oReport:Section(1):GetAdvplExp("SB1"))
					If !&("SB1->("+oReport:Section(1):GetAdvplExp("SB1")+")")
						SB6->(DbSkip())
						Loop
					EndIf
				EndIf
			EndIf
		EndIf
		dbSelectArea("SB6")
		
		If !Empty(cProdLocal)
			
			nQuant += B6_QUANT
			
			oSec2:Cell("nJaEntr"):SetValue(B6_QUANT - nSaldo)
			nQuJe += (B6_QUANT - nSaldo)
			
			oSec2:Cell("nSaldo"):SetValue(nSaldo)
						    
			oSec2:Cell("nTotNF"):SetValue(B6_QUANT * nPrUnit)
			nTotal += B6_QUANT * nPrUnit
		    nGerTot+= B6_QUANT * nPrUnit
		   
			If	AllTrim("B6_IDENT") != "" .OR. Posicione("SD1",14,SB6->(B6_PRODUTO + B6_CLIFOR + B6_IDENT),"D1_TOTAL") != 0
			
				oSec2:Cell("nTotDev"):SetValue(Posicione("SD1",14,SB6->(B6_PRODUTO + B6_CLIFOR + B6_IDENT),"D1_TOTAL"))
				nTotDev += Posicione("SD1",14,SB6->(B6_PRODUTO + B6_CLIFOR + B6_IDENT),"D1_TOTAL")
				nGerTotDev += Posicione("SD1",14,SB6->(B6_PRODUTO + B6_CLIFOR + B6_IDENT),"D1_TOTAL")
			
			Else
					    
				oSec2:Cell("nTotDev"):SetValue((B6_QUANT-nSaldo) * nPrUnit)
				nTotDev += (B6_QUANT-nSaldo) * nPrUnit
				nGerTotDev+=(B6_QUANT-nSaldo) * nPrUnit
			
			EndIf
			
			nCusto := (&(If(lListCustM.Or.(!lListCustM.And.!lCusFIFO), 'B6_CUSTO', 'B6_CUSFF')+Str(mv_par09,1,0)) / B6_QUANT) * nSaldo
			nCusTot+= nCusto
			nGerCusTot+=nCusto
			oSec2:Cell("nCust"):SetValue(nCusto)
			
			oSec2:PrintLine()
			
			If mv_par10 == 1 .And. ((B6_QUANT - nSaldo) > 0)
				aAreaSB6 := SB6->(GetArea())
				cLote    := SB6->B6_LOTE
				dbSetOrder(3)
				cSeek:=xFilial("SB6")+B6_IDENT+B6_PRODUTO+"D"
				If dbSeek(cSeek)
					lImprime := .F.
					oReport:PrintText(STR0041)
					Do While !Eof() .And. B6_FILIAL+B6_IDENT+B6_PRODUTO+B6_PODER3 == cSeek
						If SB6->B6_DTDIGIT < mv_par11 .Or. SB6->B6_DTDIGIT > mv_par12 .Or.;
							cLote <> SB6->B6_LOTE

							DbSelectArea("SB6")
							DbSkip()
							Loop
						Endif
						
						oSec2:Cell("nJaEntr"):SetValue()
						oSec2:Cell("nSaldo"):SetValue()
						oSec2:Cell("nTotDev"):SetValue()
						oSec2:Cell("nCust"):SetValue()
						
						oSec2:Cell("nTotNF"):SetValue(B6_QUANT * nPrUnit)
						
						oSec2:PrintLine()
						
						dbSkip()
					EndDo
					lImprime := .T.
				EndIf
				RestArea(aAreaSB6)
				dbSetOrder(nIndSB6 + 1)
			EndIf
		EndIf
		dbSkip()
	EndDo
	oSec2:Finish()
	
	If lImpTot
		oSec2:Finish()
		lImpTot := .F.
	EndIf
End

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indices de trabalho                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cNomArq + OrdBagExt())
	fErase(cNomArq + OrdBagExt())
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R480IMP  ³ Autor ³ Rodrigo de A. Sartorio³ Data ³ 16.11.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR480			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R480Imp(lEnd,WnRel,cString,Tamanho)

nTipo:=IIF(aReturn[4]==1,15,18)

lListCustM := .t.//(mv_par13==1)

dbSelectArea("SB6")

R480Prod(lEnd,Tamanho)

dbSelectArea("SB6")
Set Filter To
dbSetOrder(1)


Set Device To Screen

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	ourspool(wnrel)
Endif


MS_FLUSH()

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R480Prod ³ Autor ³ Waldemiro L. Lustosa  ³ Data ³ 12/04/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime Por Ordem de Produto / LOCAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR480                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R480Prod(lEnd,Tamanho)
LOCAL cCliFor, cProdLOCAL := ""
LOCAL cQuebra,aSaldo:={}
LOCAL nCusTot := nQuant := nQuJe := nTotal := nTotDev := nTotQuant := nTotQuJe := nTotSaldo := 0
LOCAL nGerTot := nGerTotDev:=nGerCusTot:=0
LOCAL nSaldo  := 0
Local nCusto  := 0
Local nPrUnit := 0
Local nIndSB6 := 0
Local cIndSB6 := ""
Local cNomArq := ""
Local cSeek   := ""
Local cLote   := ""
LOCAL aAreaSB6:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Cabecalho de acordo com o tipo de emissao            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par08 == 1
	titulo := STR0010		//"RELACAO DE MATERIAIS DE TERCEIROS EM NOSSO PODER - PRODUTO / LOCAL"
ElseIf mv_par08 == 2
	titulo := STR0011		//"RELACAO DE MATERIAIS NOSSOS EM PODER DE TERCEIROS - PRODUTO / LOCAL"
Else
	titulo := STR0012		//"RELACAO DE MATERIAIS DE TERCEIROS E EM TERCEIROS - PRODUTO / LOCAL"
EndIf

cabec1 := STR0013			//"            Cliente / Fornecedor                Loja   Documento      Data de  Unid.de   Lote   --------------------- Quantidade -----------------   ---------- Valores -----------       Custo Prod. TM   Data     Dt Ult.
cabec2 := STR0014			//"                                                       Numero  Serie  Emissao   Medida                Original       Já entregue             Saldo   Tot. NF         Tot. Devolvido       na Moeda X       Lancto   Entrega

cIndSB6 := "B6_FILIAL+B6_PRODUTO+B6_LOCAL+B6_CLIFOR+B6_IDENT+B6_LOTE"

dbSelectArea("SB6")

cNomArq := CriaTrab(,.F.)
IndRegua('SB6',cNomArq,cIndSB6,,,"Produto + Local + Cliente/Forn + Loja + Seq. Indent.+Lote")
nIndSB6 := RetIndex('SB6')
#IFNDEF TOP
	dbSetIndex(cNomArq + OrdBagExt())
#ENDIF
dbSetOrder(nIndSB6 + 1)

ApplyFilter("B6_FILIAL == '"  + xFilial('SB6') +;
				"' .And. B6_PRODUTO >= '" + MV_PAR03 +;
				"' .AND. B6_PRODUTO <= '" + MV_PAR04 +;
				"' .AND. B6_CLIFOR <= '" + MV_PAR02 +;
				"' .AND. B6_CLIFOR >= '" + MV_PAR01 +;
				"' .AND. B6_LOTE <= '" + MV_PAR14 +;
				"' .AND. B6_LOTE >= '" + MV_PAR13 +;
				"' .AND. B6_QUANT <> 0 " +;
				" .AND. DTOS(B6_DTDIGIT) <= '" + DTOS(MV_PAR06) +;
				"' .AND. DTOS(B6_DTDIGIT) >= '" + DTOS(MV_PAR05) + "'")

SetRegua(LastRec())

While !Eof()
	
	IncRegua()
	
	If lEnd
		@Prow()+1,001 PSay STR0016		//"CANCELADO PELO OPERADOR"
		Exit
	Endif
	
	If !Empty(aReturn[7])
		If !&(aReturn[7])
			dbSkip()
			Loop
		EndIf
	EndIf	
	

		If (B6_TES <= "500" .AND. B6_TIPO == "E") .OR.;
				(B6_TES > "500" .AND. B6_TIPO == "D")
			dbSkip()
			Loop
		EndIf
	
	aSaldo:=CalcTerc(SB6->B6_PRODUTO,SB6->B6_CLIFOR,SB6->B6_LOJA,SB6->B6_IDENT,SB6->B6_TES,,mv_par11,mv_par12,SB6->B6_LOTE,.T.)
	dbSelectArea("SB6")
	nSaldo  := aSaldo[1]
	nPrUnit := IIF(aSaldo[3]==0,SB6->B6_PRUNIT,aSaldo[3])
	
	If mv_par07 == 2 .And. nSaldo <= 0
		dbSkip()
		Loop
	EndIf
	If mv_par08 == 1 .And. B6_TIPO != "D"
		dbSkip()
		Loop
	ElseIf mv_par08 == 2 .And. B6_TIPO != "E"
		dbSkip()
		Loop
	EndIf
	
	nCusTot:=0
	nQuant :=0
	nQuJe  :=0
	nTotal :=0
	nTotDev:=0
	nSaldo :=0
	aSaldo :={}
	nCusto :=0
	cQuebra:= B6_PRODUTO+B6_LOCAL
	
	While !Eof() .And. xFilial("SB6") == B6_FILIAL .And. cQuebra == B6_PRODUTO+B6_LOCAL
		
		IncRegua()
		
		If li > 55
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
		EndIf
		
		If !Empty(aReturn[7])
			If !&(aReturn[7])
				dbSkip()
				Loop
			EndIf
		EndIf	

		
		
		If (B6_TES <= "500" .AND. B6_TIPO == "E") .OR.;
				(B6_TES > "500" .AND. B6_TIPO == "D")
			dbSkip()
			Loop
		EndIf

		aSaldo:=CalcTerc(SB6->B6_PRODUTO,SB6->B6_CLIFOR,SB6->B6_LOJA,SB6->B6_IDENT,SB6->B6_TES,,mv_par11,mv_par12,SB6->B6_LOTE,.T.)
		dbSelectArea("SB6")
		nSaldo  := aSaldo[1]
		nPrUnit := IIF(aSaldo[3]==0,SB6->B6_PRUNIT,aSaldo[3])
		If mv_par07 == 2 .And. nSaldo <= 0
			dbSkip()
			Loop
		EndIf
		If mv_par08 == 1 .And. B6_TIPO != "D"
			dbSkip()
			Loop
		ElseIf mv_par08 == 2 .And. B6_TIPO != "E"
			dbSkip()
			Loop
		EndIf
		If cProdLOCAL != B6_PRODUTO+B6_LOCAL
			dbSelectArea("SB1")
			If dbSeek(xFilial("SB1")+SB6->B6_PRODUTO)
				If !Empty(cProdLOCAL)
					li += 2
				EndIf
				If li > 55
					Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
				EndIf
				@ li,000 PSay STR0017+B1_CODPROD+" - "+Trim(Substr(B1_DESCRI,1,30))+" / "+SB6->B6_LOCAL		//"PRODUTO / LOCAL: "
				cProdLOCAL := SB6->B6_PRODUTO+SB6->B6_LOCAL
			Else
				Help(" ",1,"R480PRODUT")
				dbSelectArea("SB6")
				dbSetOrder(nIndSB6 + 1)
				Return .F.
			EndIf
		EndIf
		dbSelectArea("SB6")
		
		If li > 55
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
		EndIf
		
		If !Empty(cProdLocal)
			
			li++
			@ li,000 PSay B6_CLIFOR 
			@ li,007 PSay Substr(Posicione("SA1",1,SB6->B6_CLIFOR,"A1_NOME"),1,40)
			@ li,050 PSay B6_DOC
			@ li,060 PSay B6_SERIE
			@ li,064 PSay Dtoc(B6_EMISSAO)
			@ li,074 PSay B6_UM
			@ li,078 PSay B6_LOTE
							
		    @ li,088 PSay B6_QUANT Picture PesqPict("SB6","B6_QUANT",17)//75
			nQuant += B6_QUANT
			
			@ li,106 PSay (B6_QUANT - nSaldo) Picture PesqPict("SB6","B6_QUANT",17)
			nQuJe += (B6_QUANT - nSaldo)
			
			@ li,124 PSay nSaldo Picture PesqPict("SB6", "B6_QUANT",17)
			
		    @ li,142 PSay Transform(B6_QUANT * nPrUnit,'@E 99,999,999,999.99')
		    nTotal += B6_QUANT * nPrUnit
		    nGerTot+= B6_QUANT * nPrUnit
			
			@ li,159 PSay Transform((B6_QUANT-nSaldo) * nPrUnit,'@E 99,999,999,999.99')
			nTotDev += (B6_QUANT-nSaldo) * nPrUnit
			nGerTotDev+=(B6_QUANT-nSaldo) * nPrUnit
			
			nCusto := (&(If(lListCustM.Or.(!lListCustM.And.!lCusFIFO), 'B6_CUSTO', 'B6_CUSFF')+Str(mv_par09,1,0)) / B6_QUANT) * nSaldo
			nCusTot+= nCusto
			nGerCusTot+=nCusto
			
			@ li,177 PSay Transform(nCusto,'@E 99,999,999,999.99999')
			@ li,199 PSay B6_TIPO
			@ li,201 PSay Dtoc(B6_DTDIGIT)
			@ li,212 PSay Dtoc(B6_UENT)
			
			If mv_par10 == 1 .And. ((B6_QUANT - nSaldo) > 0)
				aAreaSB6 := SB6->(GetArea())
				cLote    := SB6->B6_LOTE
				dbSetOrder(3)
				cSeek:=xFilial("SB6")+B6_IDENT+B6_PRODUTO+"D"
				If dbSeek(cSeek)
					li++
					@ li,000 PSay STR0041	//"Notas Fiscais de Retorno"
					Do While !Eof() .And. B6_FILIAL+B6_IDENT+B6_PRODUTO+B6_PODER3 == cSeek
						If SB6->B6_DTDIGIT < mv_par11 .Or. SB6->B6_DTDIGIT > mv_par12 .Or.;
							cLote <> SB6->B6_LOTE

							DbSelectArea("SB6")
							DbSkip()
							Loop
						Endif
						If li > 55
							Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
						EndIf									
						li++
						@ li,000 PSay B6_CLIFOR 
						@ li,007 PSay Substr(Posicione("SA1",1,SB6->B6_CLIFOR,"A1_NOME"),1,40)
						@ li,050 PSay B6_DOC
						@ li,060 PSay B6_SERIE
						@ li,064 PSay Dtoc(B6_EMISSAO)
						@ li,074 PSay B6_UM
						@ li,077 PSay B6_LOTE
						@ li,088 PSay B6_QUANT Picture PesqPict("SB6", "B6_QUANT",17)
						@ li,142 PSay Transform(B6_QUANT * nPrUnit,'@E 99,999,999,999.99')
						@ li,199 PSay B6_TIPO 
						@ li,201 PSay Dtoc(B6_DTDIGIT)
						@ li,212 PSay Dtoc(B6_UENT)
						dbSkip()
					EndDo
					li++
				EndIf
				RestArea(aAreaSB6)
				dbSetOrder(nIndSB6 + 1)
			EndIf
		EndIf
	dbSkip()
	EndDo
	If nQuant > 0
		li++
		@ li,000 PSay STR0020		//"TOTAL DESTE PRODUTO / LOCAL ------ >"
		@ li,088 PSay nQuant        		Picture PesqPict("SB6", "B6_QUANT",17)
		@ li,106 PSay nQuje             	Picture PesqPict("SB6", "B6_QUANT",17)
		@ li,124 PSay (nQuant - nQuJe)  	Picture PesqPict("SB6", "B6_QUANT",17)
		@ li,142 PSay Transform(nTotal, '@E 99,999,999,999.99')
		@ li,159 PSay Transform(nTotDev,'@E 99,999,999,999.99')
		@ li,177 PSay Transform(nCusTot,'@E 99,999,999,999.99999')
	    nTotQuant += nQuant
		nTotQuje  += nQuje
    	nTotSaldo += (nQuant - nQuJe)
	Endif
End

If nQuant > 0 .Or. nTotal > 0
	li++;li++
	@ li,000 PSay STR0021			//"T O T A L    G E R A L  ---------- >"
	@ li,088 PSay nTotQuant Picture PesqPict("SB6","B6_QUANT",17)
	@ li,106 PSay nTotQuJe Picture PesqPict("SB6","B6_QUANT",17)
	@ li,124 PSay nTotSaldo Picture PesqPict("SB6","B6_QUANT",17)
	@ li,142 PSay Transform(nGerTot	  ,'@E 99,999,999,999.99')
	@ li,159 PSay Transform(nGerTotDev,'@E 99,999,999,999.99')
	@ li,177 PSay Transform(nGerCusTot,'@E 99,999,999,999.99999')
	Roda(Tamanho)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indices de trabalho                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cNomArq + OrdBagExt())
	fErase(cNomArq + OrdBagExt())
EndIf

Return .T.