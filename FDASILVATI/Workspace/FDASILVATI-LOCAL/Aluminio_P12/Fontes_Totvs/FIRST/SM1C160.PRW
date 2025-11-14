#INCLUDE "sm1c160.ch"
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1C160  ³ Autor ³ Marcelo Custodio      ³ Data ³09.10.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Titulos - CNAB                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1C160()
Local aPerg := {;
					{"M1C160","01","De CNAB            ?","¿De CNAB           ?","From CNAB          ?","mv_ch1","C",6,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""},;
					{"M1C160","02","Ate CNAB           ?","¿A  CNAB           ?","From CNAB          ?","mv_ch2","C",6,0,0,"G","","mv_par02","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","",""},;
					{"M1C160","03","Origem             ?","¿Orige             ?","Source             ?","mv_ch3","N",1,0,0,"C","","mv_par03","Ambos","Ambos","Ambos","","","Pagamento","Pagamento","Pagamento","","","Cobrança","Cobrança","Cobrança","","","","","","","","","","","",""},;
					{"M1C160","04","De Filial Origem   ?","¿De Fil. Orig.     ?","To Fil. Orig.      ?","mv_ch4","C",4,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","CAD"},;
					{"M1C160","05","Ate Filial Origem  ?","¿A  Fil. Orig.     ?","From Fil. Orig.    ?","mv_ch5","C",4,0,0,"G","","mv_par05","","","","ZZ","","","","","","","","","","","","","","","","","","","","","CAD"} }					
				
CreateSX1(aPerg)

Private nLimite    := 198
Private cTipoRel   := ""
Private nPTotVal   := 0
Private nPTotSal   := 0

Pergunte("M1C160",.F.) 

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("M1C160")
	oReport:PrintDialog()
Else
	SetPrint("SM1C160",STR0001,"M1C160",220,.F.,.T.) //'Titulos a Receber - CNAB'
	
	SetDefault()
	
	RptStatus({|lEnd| C160IMP(@lEnd)},STR0001)  //'Titulos a Receber - CNAB'
	
	EndPrint()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  24/02/12   º±±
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
Local oSection1 //Cabeçalho SE1
Local oSection2 //Titulos
Local oSection3 //Totais
Local oSection4 //Cabeçalho SE2
Local oSection5 //Titulos
Local oSection6 //Totais

oReport:= TReport():New("SM1C160",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Títulos - CNAB"

oReport:SetLandscape()      //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

If MV_PAR03 != 2 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cabeçalho Cobrança           |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//section(1)
	oSection1 := TRSection():New(oReport,STR0015,{"SE1"},,,,,,.F.)//"Cabeçalho Cobrança"
	oSection1:SetTotalInLine(.F.)
	oSection1:SetLineStyle(.T.)
	
	TRCell():New(oSection1,"cCabec"        ,"SE1",""                      ,"!@"                         ,30                         ,/*lPixel*/,{|| cTipoRel + " - CNAB: " + SE1->E1_IDCNAB })
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Títulos Cobrança             |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//section(2)
	oSection2 := TRSection():New(oReport,STR0016,{"SE1"},,,,,,.T.)//"Títulos Cobrança"
	oSection2:SetTotalInLine(.F.)
	
	TRCell():New(oSection2,"cNumTit"      ,"SE1",RetTitle("E1_NUM")          ,PesqPict("SE1","E1_NUM")      ,TamSX3("E1_NUM")[1]+5         ,/*lPixel*/,{|| SE1->E1_NUM})
	TRCell():New(oSection2,"cParcela"     ,"SE1",RetTitle("E1_PARCELA")      ,PesqPict("SE1","E1_PARCELA")  ,TamSX3("E1_PARCELA")[1]+2     ,/*lPixel*/,{|| SE1->E1_PARCELA})
	TRCell():New(oSection2,"cNome"        ,"SE1",RetTitle("E1_NOME")         ,PesqPict("SE1","E1_NOME")     ,TamSX3("E1_NOME")[1]       ,/*lPixel*/,{|| SE1->E1_NOME})
	TRCell():New(oSection2,"cCategoria"   ,"SE1",RetTitle("E1_CODCAT")       ,PesqPict("SE1","E1_CODCAT")   ,TamSX3("E1_CODCAT")[1]+2      ,/*lPixel*/,{|| SE1->E1_CODCAT},"RIGHT",,"RIGHT")
	TRCell():New(oSection2,"dEmissao"     ,"SE1",RetTitle("E1_EMISSAO")      ,PesqPict("SE1","E1_EMISSAO")  ,TamSX3("E1_EMISSAO")[1]+2     ,/*lPixel*/,{|| SE1->E1_EMISSAO},"RIGHT",,"RIGHT")
	TRCell():New(oSection2,"dVencimento"  ,"SE1",RetTitle("E1_VENCTO")       ,PesqPict("SE1","E1_VENCTO")   ,TamSX3("E1_VENCTO")[1]+2      ,/*lPixel*/,{|| SE1->E1_VENCTO},"RIGHT",,"RIGHT")
	TRCell():New(oSection2,"dVencReal"    ,"SE1",RetTitle("E1_VENCREA")      ,PesqPict("SE1","E1_VENCREA")  ,TamSX3("E1_VENCREA")[1]+2     ,/*lPixel*/,{|| SE1->E1_VENCREA},"RIGHT",,"RIGHT")
	TRCell():New(oSection2,"nValor"       ,"SE1",RetTitle("E1_VALOR")        ,PesqPict("SE1","E1_VALOR")    ,TamSX3("E1_VALOR")[1]+2       ,/*lPixel*/,{|| SE1->E1_VALOR},"RIGHT",,"RIGHT")
	TRCell():New(oSection2,"nSaldo"       ,"SE1",RetTitle("E1_SALDO")        ,PesqPict("SE1","E1_SALDO")    ,TamSX3("E1_SALDO")[1]+2       ,/*lPixel*/,{|| SE1->E1_SALDO},"RIGHT",,"RIGHT")
	TRCell():New(oSection2,"nNumBor"      ,"SE1",STR0013                     ,PesqPict("SE1","E1_NUMBOR")   ,TamSX3("E1_NUMBOR")[1]+2      ,/*lPixel*/,{|| SE1->E1_NUMBOR},"RIGHT",,"RIGHT")
	TRCell():New(oSection2,"cFilial"      ,"SE1",RetTitle("E1_FILIAL")       ,PesqPict("SE1","E1_FILORIG")   ,TamSX3("E1_FILORIG")[1]+4      ,/*lPixel*/,{|| SE1->E1_FILORIG},"RIGHT",,"RIGHT")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Totais Cobrança              |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//section(3)
	oSection3 := TRSection():New(oReport,STR0017,{"SE1"},,,,,,.F.)//"Totais Cobrança"
	oSection3:SetTotalInLine(.F.)
	oSection3:SetLineStyle(.T.)
	
	TRCell():New(oSection3,"cTotVal"      ,"SE1",STR0002                            ,PesqPict("SE1","E1_VALOR")   ,TamSX3("E1_VALOR")[1]+2       ,/*lPixel*/,{|| nPTotVal })
	oSection3:Cell("cTotVal"):SetCellBreak(.T.)
	TRCell():New(oSection3,"cTotSal"      ,"SE1",STR0003                            ,PesqPict("SE1","E1_SALDO")   ,TamSX3("E1_SALDO")[1]+2       ,/*lPixel*/,{|| nPTotSal })
EndIf
	
If MV_PAR03 != 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cabeçalho Pagamento          |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//section(4)
	oSection4 := TRSection():New(oReport,STR0010,{"SE2"},,,,,,.F.)//"Cabeçalho Pagamento"
	oSection4:SetTotalInLine(.F.)
	oSection4:SetLineStyle(.T.)
	
	TRCell():New(oSection4,"cCabec"        ,"SE2",""                      ,"!@"                         ,30                         ,/*lPixel*/,{|| cTipoRel + " - CNAB: " + SE2->E2_IDCNAB })
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Títulos Pagamento            |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//section(5)
	oSection5 := TRSection():New(oReport,STR0011,{"SE2"},,,,,,.T.)//"Títulos Pagamento"
	oSection5:SetTotalInLine(.F.)
	
	TRCell():New(oSection5,"cNumTit"      ,"SE2",RetTitle("E2_NUM")          ,PesqPict("SE2","E2_NUM")      ,TamSX3("E2_NUM")[1]+5         ,/*lPixel*/,{|| SE2->E2_NUM})
	TRCell():New(oSection5,"cParcela"     ,"SE2",RetTitle("E2_PARCELA")      ,PesqPict("SE2","E2_PARCELA")  ,TamSX3("E2_PARCELA")[1]+2     ,/*lPixel*/,{|| SE2->E2_PARCELA})
	TRCell():New(oSection5,"cNome"        ,"SE2",RetTitle("E2_NOME")         ,PesqPict("SE2","E2_NOME")     ,TamSX3("E2_NOME")[1]-10       ,/*lPixel*/,{|| Substr(SE2->E2_NOME,1,30)})
	TRCell():New(oSection5,"cCategoria"   ,"SE2",RetTitle("E2_CODCAT")       ,PesqPict("SE2","E2_CODCAT")   ,TamSX3("E2_CODCAT")[1]+2      ,/*lPixel*/,{|| SE2->E2_CODCAT},"RIGHT",,"RIGHT")
	TRCell():New(oSection5,"dEmissao"     ,"SE2",RetTitle("E2_EMISSAO")      ,PesqPict("SE2","E2_EMISSAO")  ,TamSX3("E2_EMISSAO")[1]+2     ,/*lPixel*/,{|| SE2->E2_EMISSAO},"RIGHT",,"RIGHT")
	TRCell():New(oSection5,"dVencimento"  ,"SE2",RetTitle("E2_VENCTO")       ,PesqPict("SE2","E2_VENCTO")   ,TamSX3("E2_VENCTO")[1]+2      ,/*lPixel*/,{|| SE2->E2_VENCTO},"RIGHT",,"RIGHT")
	TRCell():New(oSection5,"dVencReal"    ,"SE2",RetTitle("E2_VENCREA")      ,PesqPict("SE2","E2_VENCREA")  ,TamSX3("E2_VENCREA")[1]+2     ,/*lPixel*/,{|| SE2->E2_VENCREA},"RIGHT",,"RIGHT")
	TRCell():New(oSection5,"nValor"       ,"SE2",RetTitle("E2_VALOR")        ,PesqPict("SE2","E2_VALOR")    ,TamSX3("E2_VALOR")[1]+2       ,/*lPixel*/,{|| SE2->E2_VALOR},"RIGHT",,"RIGHT")
	TRCell():New(oSection5,"nSaldo"       ,"SE2",RetTitle("E2_SALDO")        ,PesqPict("SE2","E2_SALDO")    ,TamSX3("E2_SALDO")[1]+2       ,/*lPixel*/,{|| SE2->E2_SALDO},"RIGHT",,"RIGHT")
	TRCell():New(oSection5,"nNumBor"      ,"SE2",RetTitle("E2_NUMBOR")       ,PesqPict("SE2","E2_NUMBOR")   ,TamSX3("E2_NUMBOR")[1]+2      ,/*lPixel*/,{|| SE2->E2_NUMBOR},"RIGHT",,"RIGHT")
	TRCell():New(oSection5,"cFilial"      ,"SE2",RetTitle("E2_FILIAL")       ,PesqPict("SE2","E2_FILORIG")   ,TamSX3("E2_FILORIG")[1]+4      ,/*lPixel*/,{|| SE2->E2_FILORIG},"RIGHT",,"RIGHT")
	If MV_PAR03 == 1
		oSection5:Cell("cNumTit"):HideHeader()
		oSection5:Cell("cParcela"):HideHeader()
		oSection5:Cell("cNome"):HideHeader()
		oSection5:Cell("cCategoria"):HideHeader()
		oSection5:Cell("dEmissao"):HideHeader()
		oSection5:Cell("dVencimento"):HideHeader()
		oSection5:Cell("dVencReal"):HideHeader()
		oSection5:Cell("nValor"):HideHeader()
		oSection5:Cell("nSaldo"):HideHeader()
		oSection5:Cell("nNumBor"):HideHeader()
		oSection5:Cell("cFilial"):HideHeader()
		
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Totais Pagamento             |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//section(6)
	oSection6 := TRSection():New(oReport,STR0014,{"SE2"},,,,,,.F.)//"Totais Pagamento"
	oSection6:SetTotalInLine(.F.)
	oSection6:SetLineStyle(.T.)
	
	TRCell():New(oSection6,"cTotVal"      ,"SE2",STR0002                            ,PesqPict("SE2","E2_VALOR")   ,TamSX3("E2_VALOR")[1]+2       ,/*lPixel*/,{|| nPTotVal })
	oSection6:Cell("cTotVal"):SetCellBreak(.T.)
	TRCell():New(oSection6,"cTotSal"      ,"SE2",STR0003                            ,PesqPict("SE2","E2_SALDO")   ,TamSX3("E2_SALDO")[1]+2       ,/*lPixel*/,{|| nPTotSal })
	
EndIf


Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  25/02/12   º±±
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
Local oSec1      := oReport:Section(1)//Cabecalho
Local oSec2      := oReport:Section(2)//Titulos
Local oSec3      := oReport:Section(3)//Totais
Local oSec4      := oReport:Section(4)//Cabecalho
Local oSec5      := oReport:Section(5)//Titulos
Local oSec6      := oReport:Section(6)//Totais
Local cFilSE1    := ""
Local cFilSE2    := ""
Local cNumCNAB   := ""
Local lPrimer    := .T.

If MV_PAR03 != 2//Cobranca
	cTipoRel := "Cobrança"
	dbSelectArea("SE1")
	dbSetOrder(8)
	dbSeek(xFilial("SE1")+MV_PAR01,.T.)
    
    cFilSE1 := xFilial("SE1")
	oSec2:Init()
	While SE1->E1_FILIAL == cFilSE1 .And. !Eof() .And. SE1->E1_IDCNAB <= MV_PAR02
		If Empty(SE1->E1_IDCNAB)
			SE1->(dbSkip())
			Loop
		EndIf
		If (SE1->E1_FILORIG >= mv_par04 .And. SE1->E1_FILORIG <= mv_par05)
			If cNumCNAB != SE1->E1_IDCNAB
				If nPTotVal != 0 .OR. nPTotSal != 0
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Imprime totalizadores        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oSec3:Init()
					If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
						oSec3:lEnabled:=.F.
					EndIf
					oSec3:PrintLine()
					oSec3:Finish()
					nPTotVal := 0
					nPTotSal := 0
					oReport:ThinLine()
				EndIF
				cNumCNAB := SE1->E1_IDCNAB
				lPrimer := .T.
			EndIf	
			If lPrimer
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Imprime Cabecalho            |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oSec1:Init()
				oSec1:PrintLine()
				oSec1:Finish()
				lPrimer := .F.
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Titulos do Bordero   |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oSec2:PrintLine()
			nPTotVal += SE1->E1_VALOR
			nPTotSal += SE1->E1_SALDO
		EndIf	 	
		SE1->(dbSkip())
	EndDo
	oSec2:Finish()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime totalizadores do ultimo bordero impresso        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPTotVal != 0 .OR. nPTotSal != 0
		oSec3:Init()
		If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
			oSec2:lEnabled:=.F.
		EndIf
		oSec3:PrintLine()
		oSec3:Finish()
		nPTotVal := 0
		nPTotSal := 0
	EndIf
EndIf

If MV_PAR03 == 1
	oReport:ThinLine()
EndIf

If MV_PAR03 != 3//Pagamento
	cTipoRel := "Pagamento"
	dbSelectArea("SE2")
	dbSetOrder(9)
	dbSeek(xFilial("SE2")+MV_PAR01,.T.)

	cFilSE2 := xFilial("SE2")
	oSec5:Init()
	While SE2->E2_FILIAL == cFilSE2 .And. !Eof() .And. SE2->E2_IDCNAB <= MV_PAR02
		If Empty(SE2->E2_IDCNAB)
			SE2->(dbSkip())
			Loop
		EndIf
		If (SE2->E2_FILORIG >= mv_par04 .And. SE2->E2_FILORIG <= mv_par05)
			If cNumCNAB != SE2->E2_IDCNAB
				If nPTotVal != 0 .OR. nPTotSal != 0
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Imprime totalizadores        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oSec6:Init()
					If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
						oSec6:lEnabled:=.F.
					EndIf
					oSec6:PrintLine()
					oSec6:Finish()
					nPTotVal := 0
					nPTotSal := 0
					oReport:ThinLine()
				EndIF
				cNumCNAB := SE2->E2_IDCNAB
				lPrimer := .T.
			EndIf	
			If lPrimer
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Imprime Cabecalho            |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oSec4:Init()
				oSec4:PrintLine()
				oSec4:Finish()
				lPrimer := .F.
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Titulos do Bordero   |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oSec5:PrintLine()
			nPTotVal += SE2->E2_VALOR
			nPTotSal += SE2->E2_SALDO
		EndIf
		SE2->(dbSkip())
	EndDo
	oSec5:Finish()
	If nPTotVal != 0 .OR. nPTotSal != 0	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime totalizadores do ultimo bordero impresso        |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oSec6:Init()
		If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
			oSec6:lEnabled:=.F.
		EndIf
		oSec6:PrintLine()
		oSec6:Finish()
		nPTotVal := 0
		nPTotSal := 0
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C160IMP  ³ Autor ³ Marcelo Custodio      ³ Data ³09.10.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio de Titulos por CNAB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function  C160IMP()

Local nLin     := 80             
Local nTotVal  := 0
Local nTotSal  := 0
Local cNumCNAB := ""
Local lPrimer  := .T.
Private cFilSE1 := ""
Private cFilSE2 := ""

//Numero Nome                                      Categoria    Emissao    Vencto.   Vencto.Real             Valor             Saldo Bordero      Fil.Origem
//XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXXXXXX  99/99/9999 99/99/9999 99/99/9999  99,999,999,999.99 99,999,999,999.99  XXXXXX      XX

nTotVal := 0                      
nTotSal := 0

If MV_PAR03 != 2//Cobranca
	dbSelectArea("SE1")
	dbSetOrder(8)
	dbSeek(xFilial("SE1")+MV_PAR01,.T.)
    
    cFilSE1 := xFilial("SE1")
	While SE1->E1_FILIAL == cFilSE1 .And. !Eof() .And. SE1->E1_IDCNAB <= MV_PAR02
		If Empty(SE1->E1_IDCNAB)
			SE1->(dbSkip())
			Loop
		EndIf

		If (SE1->E1_FILORIG >= mv_par04 .And. SE1->E1_FILORIG <= mv_par05)
			If nLin > 60
				nLin := Cabec(,STR0006,"","SM1C160")+1//" Numero            Parc   Nome                                         Categoria                Emissao      Vencto.      Vencto.Real              Valor                  Saldo      Fil.Origem"
		   EndIf
		
			If cNumCNAB != SE1->E1_IDCNAB
				If nTotVal != 0 .OR. nTotSal != 0
					nLin++
					@ nLin,001 PSay STR0002 + Transform(nTotVal,"@E 99,999,999,999.99")//"Valor Total do CNAB: "
					nLin++
					@ nLin,001 PSay STR0003 + Transform(nTotSal,"@E 99,999,999,999.99")//"Saldo Total do CNAB: "
					nTotVal := 0
					nTotSal := 0
					nLin++
					@ nLin,001 PSAY Replicate("-",nLimite)
					nLin++
				EndIF
				cNumCNAB := SE1->E1_IDCNAB
				lPrimer := .T.
			EndIf	
			
			If lPrimer
				nLin++
				@ nLin,001 PSay STR0004 + " - " + STR0009 + SE1->E1_IDCNAB//"COBRANÇA - CNAB: "
				nLin++
				nLin++
				lPrimer := .F.
			EndIf
			@ nLin,001 PSay SE1->E1_NUM
			@ nLin,019 PSay SE1->E1_PARCELA
			@ nLin,026 PSay SE1->E1_NOME
			@ nLin,071 PSay Mascara(SE1->E1_CODCAT)
			@ nLin,096 PSay SE1->E1_EMISSAO
			@ nLin,109 PSay SE1->E1_VENCTO
			@ nLin,122 PSay SE1->E1_VENCREA
			@ nLin,135 PSay Transform(SE1->E1_VALOR,"@E 99,999,999,999.99")
			@ nLin,158 PSay Transform(SE1->E1_SALDO,"@E 99,999,999,999.99")
			@ nLin,177 PSay SE1->E1_NUMBOR
			@ nLin,189 PSay SE1->E1_FILORIG
			nTotVal += SE1->E1_VALOR
			nTotSal += SE1->E1_SALDO
			nLin++	  
		EndIf	 	
		SE1->(dbSkip())
	EndDo
EndIf

If MV_PAR03 != 3//Pagamento
	dbSelectArea("SE2")
	dbSetOrder(9)
	dbSeek(xFilial("SE2")+MV_PAR01,.T.)

	cFilSE2 := xFilial("SE2")
	While SE2->E2_FILIAL == cFilSE2 .And. !Eof() .And. SE2->E2_IDCNAB <= MV_PAR02
		If Empty(SE2->E2_IDCNAB)
			SE2->(dbSkip())
			Loop
		EndIf
	   
		If (SE2->E2_FILORIG >= mv_par04 .And. SE2->E2_FILORIG <= mv_par05)
			If nLin > 60
				nLin := Cabec(,STR0006,"","SM1C160")+1//" Numero            Parc   Nome                                         Categoria                Emissao      Vencto.      Vencto.Real              Valor                  Saldo"
		   EndIf
		
			If cNumCNAB != SE2->E2_IDCNAB
				If nTotVal != 0 .OR. nTotSal != 0
					nLin++
					@ nLin,001 PSay STR0002 + Transform(nTotVal,"@E 99,999,999,999.99")//"Valor Total do CNAB: "
					nLin++
					@ nLin,001 PSay STR0003 + Transform(nTotSal,"@E 99,999,999,999.99")//"Saldo Total do CNAB: "
					nTotVal := 0
					nTotSal := 0
					nLin++
					@ nLin,001 PSAY Replicate("-",nLimite)
					nLin++
				EndIF
				cNumCNAB := SE2->E2_IDCNAB
				lPrimer := .T.
			EndIf	
			
			If lPrimer
				nLin++
				@ nLin,001 PSay STR0007 + " - " + STR0009 + SE2->E2_IDCNAB//"COBRANÇA - CNAB: "
				nLin++
				nLin++
				lPrimer := .F.
			EndIf
			@ nLin,001 PSay SE2->E2_NUM
			@ nLin,019 PSay SE2->E2_PARCELA
			@ nLin,026 PSay SE2->E2_NOME
			@ nLin,071 PSay Mascara(SE2->E2_CODCAT)
			@ nLin,096 PSay SE2->E2_EMISSAO
			@ nLin,109 PSay SE2->E2_VENCTO
			@ nLin,122 PSay SE2->E2_VENCREA
			@ nLin,135 PSay Transform(SE2->E2_VALOR,"@E 99,999,999,999.99")
			@ nLin,158 PSay Transform(SE2->E2_SALDO,"@E 99,999,999,999.99")
			@ nLin,177 PSay SE2->E2_NUMBOR
			@ nLin,189 PSay SE2->E2_FILORIG
			nTotVal += SE2->E2_VALOR
			nTotSal += SE2->E2_SALDO
			nLin++
		EndIf
		SE2->(dbSkip())
	EndDo
EndIf

If nTotVal != 0 .OR. nTotSal != 0
	nLin++
	@ nLin,001 PSay STR0002 + Transform(nTotVal,"@E 99,999,999,999.99")
	nLin++
	@ nLin,001 PSay STR0003 + Transform(nTotSal,"@E 99,999,999,999.99")
	nLin++
	nTotVal := 0
	nTotSal := 0
EndIF

Roda()

Return