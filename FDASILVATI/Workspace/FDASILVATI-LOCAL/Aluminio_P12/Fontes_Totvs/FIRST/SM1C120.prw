#INCLUDE "sm1c120.ch"
#INCLUDE "SM1C120.CH"
#Include "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1C120  ³ Autor ³ Sergio Silveira       ³ Data ³14.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rastreamento por categorias por baixas                     ³±±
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
Function SM1C120()

Local aPerg := {}

aPerg := {}

AAdd( aPerg, {"M1C120","01","De Categoria       ?","¿De Categoria      ?","From Category      ?","mv_ch1","C",10,0,0,"G","","MV_PAR01","","","","          ","","","","","","","","","","","","","","","","","","","","","SED"} ) 
AAdd( aPerg, {"M1C120","02","Ate Categoria      ?","¿A Categoria       ?","To Category        ?","mv_ch2","C",10,0,0,"G","","MV_PAR02","","","","ZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SED"} ) 
AAdd( aPerg, {"M1C120","03","De Pessoa          ?","¿De Persona        ?","From Person        ?","mv_ch3","C",6,0,0,"G","","MV_PAR03","","","","      ","","","","","","","","","","","","","","","","","","","","","SA1"} ) 
AAdd( aPerg, {"M1C120","04","Ate Pessoa         ?","¿A Persona         ?","To Person          ?","mv_ch4","C",6,0,0,"G","","MV_PAR04","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SA1"} ) 
AAdd( aPerg, {"M1C120","05","De data            ?","¿De Fecha          ?","From date          ?","mv_ch5","D",8,0,0,"G","","MV_PAR05","","","","01/01/05","","","","","","","","","","","","","","","","","","","","",""} ) 
AAdd( aPerg, {"M1C120","06","Ate data           ?","¿A Fecha           ?","To date            ?","mv_ch6","D",8,0,0,"G","","MV_PAR06","","","","31/12/05","","","","","","","","","","","","","","","","","","","","",""} ) 

Private nPropBaix  := 0
Private nTotalCat  := 0
Private cCat       := ""

CreateSX1(aPerg)

Pergunte("M1C120",.F.) 
If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("M1C120")
	oReport:PrintDialog()
Else
	SetPrint("SM1C120",STR0001,"M1C120",220,.F.,.T.)   //"Rastreamento de recebimentos por categoria"
	
	SetDefault()
	
	RptStatus({|lEnd| C120IMP(@lEnd)},STR0001) //"Rastreamento de recebimentos por categoria"
	
	EndPrint()
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  01/03/12   º±±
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
Local oSection3 

oReport:= TReport():New("SM1C120",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Rastreamento de entradas por baixa"

oReport:SetLandscape()      //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Categoria                    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1)
oSection1 := TRSection():New(oReport,STR0007,{"SE5"},,,,,,.F.)//"Categoria"
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle(.T.)

TRCell():New(oSection1,"cCateg"        ,"SE5",STR0007                     ,PesqPict("SE5","E5_CODCAT")   ,TamSX3("E5_CODCAT")[1]+60    ,/*lPixel*/,{|| SE5->E5_CODCAT + " - " + Posicione("SED",1,SE5->E5_CODCAT,"ED_DESCRI") })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Titulos                      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1):section(1)
oSection2 := TRSection():New(oSection1,STR0009,{"SE5"},,,,,,.T.)//"Dados da Pessoa/Documento"
oSection2:SetTotalInLine(.F.)

TRCell():New(oSection2,"cPessoa"      ,"SE5",STR0012                    ,PesqPict("SE5","E5_PESSOA")   ,TamSX3("E5_PESSOA")[1]            ,/*lPixel*/,{|| SE5->E5_PESSOA})
TRCell():New(oSection2,"cNome"        ,"SA1",STR0008                    ,PesqPict("SA1","A1_NOME")     ,TamSX3("A1_NOME")[1]-70           ,/*lPixel*/,{|| Left(Posicione("SA1",1,SE5->E5_PESSOA,"A1_NOME"),30)})
TRCell():New(oSection2,"cNumero"      ,"SE5",STR0013                    ,PesqPict("SE5","E5_NUM")      ,TamSX3("E5_NUM")[1]               ,/*lPixel*/,{|| SE5->E5_NUM },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"cSerie"       ,"SE5",RetTitle("E5_SERIE")       ,PesqPict("SE5","E5_SERIE")    ,TamSX3("E5_SERIE")[1]             ,/*lPixel*/,{|| SE5->E5_SERIE })
TRCell():New(oSection2,"cParc"        ,"SE5",STR0015                    ,PesqPict("SE5","E5_PARCELA")  ,TamSX3("E5_PARCELA")[1]           ,/*lPixel*/,{|| SE5->E5_PARCELA })
TRCell():New(oSection2,"dData"        ,"SE5",RetTitle("E5_DATA")        ,PesqPict("SE5","E5_DATA")     ,TamSX3("E5_DATA")[1]              ,/*lPixel*/,{|| SE5->E5_DATA })
TRCell():New(oSection2,"nValPag"      ,"SE5",STR0014                    ,PesqPict("SE5","E5_VALPAG")   ,TamSX3("E5_VALPAG")[1]            ,/*lPixel*/,{|| SE5->E5_VALPAG },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"cItem"        ,"SD1",RetTitle("D1_ITEM")        ,PesqPict("SD1","D1_ITEM")     ,TamSX3("D1_ITEM")[1]              ,/*lPixel*/,{|| SD1->D1_ITEM })
TRCell():New(oSection2,"cProduto"     ,"SD1",RetTitle("D1_CODPROD")     ,PesqPict("SD1","D1_CODPROD")  ,TamSX3("D1_CODPROD")[1]           ,/*lPixel*/,{|| SD1->D1_CODPROD })
TRCell():New(oSection2,"cDescPro"     ,"SB1",RetTitle("B1_DESCRI")      ,PesqPict("SB1","B1_DESCRI")   ,TamSX3("B1_DESCRI")[1]-70         ,/*lPixel*/,{|| Left(Posicione("SB1",1,SD1->D1_CODPROD,"B1_DESCRI"),30) })
TRCell():New(oSection2,"cQuant"       ,"SD1",RetTitle("D1_QUANT")       ,PesqPict("SD1","D1_QUANT")    ,TamSX3("D1_QUANT")[1]             ,/*lPixel*/,{|| SD1->D1_QUANT },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nPrcUni"      ,"SD1",RetTitle("D1_PRCUNI")      ,PesqPict("SD1","D1_PRCUNI")   ,TamSX3("D1_PRCUNI")[1]            ,/*lPixel*/,{|| SD1->D1_PRCUNI },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nPrcTot"      ,"SD1",RetTitle("D1_TOTAL")       ,PesqPict("SD1","D1_TOTAL")    ,TamSX3("D1_TOTAL")[1]             ,/*lPixel*/,{|| SD1->D1_TOTAL },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nPropBaixa"   ,"SD1",STR0011                    ,PesqPict("SD1","D1_TOTAL")    ,TamSX3("D1_TOTAL")[1]             ,/*lPixel*/,{|| SD1->D1_TOTAL * nPropBaix },"RIGHT",,"RIGHT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Categoria                    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(2)
oSection3 := TRSection():New(oReport,STR0010,{"SE5"},,,,,,.F.)//"Total da Categoria"
oSection3:SetTotalInLine(.F.)

TRCell():New(oSection3,"cTotCat"        ,"SE5","     "     ,"!@"       ,100    ,/*lPixel*/,{|| STR0010 + ": " + Alltrim(cCat) + " - " + Alltrim(Posicione("SED",1,cCat,"ED_DESCRI")) + " -> " + Transform( nTotalCat, "@E 999,999,999.99" ) })
TRCell():New(oSection3,"cEspaco"        ,"SE5","     "     ,/*Picture*/,100    ,/*lPixel*/,{|| " " })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total Geral                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1):section(1)
oSection3:= TRSection():New(oReport,STR0006,{""},,,,,,.T.)//Total Geral
oSection3:ParamReadOnly(.T.)//Não permite o usuário alterar o parâmetro pelo TReport.
oSection3:SetTotalInLine(.F.)
oSection3:HideHeader()

TRCell():New(oSection3,"cPessoa"      ,"SE5",""       ,PesqPict("SE5","E5_PESSOA")   ,TamSX3("E5_PESSOA")[1]            ,/*lPixel*/,{||})
TRCell():New(oSection3,"cNome"        ,"SA1",""       ,PesqPict("SA1","A1_NOME")     ,TamSX3("A1_NOME")[1]-80           ,/*lPixel*/,{|| })
TRCell():New(oSection3,"cNumero"      ,"SE5",""       ,PesqPict("SE5","E5_NUM")      ,TamSX3("E5_NUM")[1]               ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")
TRCell():New(oSection3,"cSerie"       ,"SE5",""       ,PesqPict("SE5","E5_SERIE")    ,TamSX3("E5_SERIE")[1]             ,/*lPixel*/,{|| })
TRCell():New(oSection3,"cParc"        ,"SE5",""       ,PesqPict("SE5","E5_PARCELA")  ,TamSX3("E5_PARCELA")[1]           ,/*lPixel*/,{|| })
TRCell():New(oSection3,"dData"        ,"SE5",""       ,PesqPict("SE5","E5_DATA")     ,TamSX3("E5_DATA")[1]              ,/*lPixel*/,{|| })
TRCell():New(oSection3,"nPropBaixa"  ,"SE5",""       ,PesqPict("SE5","E5_VALPAG")   ,TamSX3("E5_VALPAG")[1]            ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection3,"cItem"        ,"SD1",""       ,PesqPict("SD1","D1_ITEM")     ,TamSX3("D1_ITEM")[1]              ,/*lPixel*/,{||  })
TRCell():New(oSection3,"cProduto"     ,"SD1",""       ,PesqPict("SD1","D1_CODPROD")  ,TamSX3("D1_CODPROD")[1]           ,/*lPixel*/,{|| })
TRCell():New(oSection3,"cDescPro"     ,"SB1",""       ,PesqPict("SB1","B1_DESCRI")   ,TamSX3("B1_DESCRI")[1]-70         ,/*lPixel*/,{|| })
TRCell():New(oSection3,"cQuant"       ,"SD1",""       ,PesqPict("SD1","D1_QUANT")    ,TamSX3("D1_QUANT")[1]             ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection3,"nPrcUni"      ,"SD1",""       ,PesqPict("SD1","D1_PRCUNI")   ,TamSX3("D1_PRCUNI")[1]            ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection3,"nPrcTot"      ,"SD1",""       ,PesqPict("SD1","D1_TOTAL")    ,TamSX3("D1_TOTAL")[1]             ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection3,"nSpace"       ,"SD1",""       ,PesqPict("SD1","D1_TOTAL")    ,6                                    ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection3,"nValPag"      ,"SD1",""       ,PesqPict("SD1","D1_TOTAL")    ,TamSX3("D1_TOTAL")[1]             ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
oSection3:Cell("nValPag"):Hide()

TRFunction():New(oSection3:Cell("nValPag")	    ,/* cID */,"SUM",,"",PesqPict("SD1","D1_TOTAL"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  28/02/12   º±±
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
Local oSec2      := oReport:Section(2)
Local oSec3      := oReport:Section(3)
Local cFiltro    := RetFiltro()
Local cIndE5     := ""
Local cNomArq    := "" 
Local cChaveNF   := ""
Local cFilSE5    := xFilial("SE5")
Local cFilSD1    := ""
Local cFilSE2    := "" 
Local nBaseDup   := 0
Local nQuebra    := 0
Local nValPag    := 0
Local lSoma		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria indices de trabalho        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndE5 := "E5_CODCAT+E5_PESSOA+E5_NUM+E5_SERIE+E5_TIPO"
cNomArq := CriaTrab(,.F.)

dbSelectArea("SE5")

IndRegua('SE5',cNomArq,cIndE5,,cFiltro,STR0003)  //"Selecionando Registros..."
nIndE5 := RetIndex('SE5')
#IFNDEF TOP
	dbSetIndex(cNomArq + OrdBagExt())
#ENDIF
dbSetOrder(nIndE5 + 1)
dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o filtro na tabela SE5      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec1:SetFilter(cFiltro)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressão do relatorio TReport seguindo a mesma logica do SetPrint ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While SE5->E5_FILIAL == cFilSE5 .And. !SE5->( Eof() )
	lProcessa := .T.
	SE2->( dbSetOrder( 1 ) )                                                 
	cChaveSE2 := SE5->E5_NUM + SE5->E5_PARCELA + SE5->E5_TIPO + SE5->E5_PESSOA + SE5->E5_SERIE                              
	nBaseDup := 0 
	If SE2->( DbSeek(xFilial("SE2")+ cChaveSE2 ) )
		lProcessa := SE2->E2_ORIGEM==PadR( "SM2M040", Len( SE2->E2_ORIGEM ) )
		cChaveSE2 := SE5->E5_PESSOA + SE5->E5_NUM  	
		If lProcessa
			SE2->( dbSetOrder( 2 ) )                                               
			SE2->( DBSeek(xFilial("SE2")+ cChaveSE2 ) )
			cFilSE2 := xFilial("SE2")
			While SE2->E2_FILIAL == cFilSE2 .And. !SE2->( Eof() ) .And. cChaveSE2 == SE2->E2_PESSOA + SE2->E2_NUM
				If SE2->E2_TIPO == SE5->E5_TIPO .And. SE2->E2_SERIE == SE5->E5_SERIE 
					nBaseDup += SE2->E2_VALOR 
				EndIf 	
				SE2->( dbSkip() ) 
			EndDo 
		EndIf
	Else
		lProcessa := .F.
	EndIf
	
	If lProcessa
		//Proporcao da baixa em relacao ao total de duplicatas da N.F. 	
		nPropBaix := SE5->E5_VALPAG / nBaseDup
		cChaveNF  := SE5->E5_NUM+SE5->E5_SERIE+SE5->E5_PESSOA+SE5->E5_TIPO 
		SD1->( dbSetOrder( 1 ) ) 
		If SD1->( dbSeek(xFilial("SD1")+cChaveNF) )
		
			cFilSD1 := xFilial("SD1")
			oSec11:Init()
			lSoma := .F.
			While SD1->D1_FILIAL == cFilSD1 .And. !SD1->( Eof() ) .And.;
			      cChaveNF == SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO
					
				SF4->( dbSetOrder( 1 ) ) 
				SF4->( dbSeek(xFilial("SF4")+ SD1->D1_TES ) )
				
				If SF4->F4_DUPLIC == "1"
					If cCat != SE5->E5_CODCAT
						If nQuebra != 0
							oSec2:Init()
							If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
								oSec2:lEnabled:=.F.
							EndIf
							
							oSec2:PrintLine()
							oSec2:Finish()
							nQuebra   := 0
							nTotalCat := 0
							oReport:EndPage()
							oReport:SetStartPage(.T.)
						EndIf
						//Imprime a Categoria
						oSec1:Init()
						oSec1:PrintLine()
						oSec1:Finish()
						nQuebra += 1
						cCat := SE5->E5_CODCAT
					EndIf
					//Imprime o Título
					if !lSoma
						nValPag += SE5->E5_VALPAG
					EndIf
					oSec11:PrintLine()
					if !lSoma
						nTotalCat += SE5->E5_VALPAG
						lSoma := .T.
					EndIf
				EndIf
				SD1->( DbSkip() )
			EndDo
		EndIf
	EndIf
	If Ultimo()
		oSec2:Init()
		oSec3:Init()
		If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
			oSec2:lEnabled:=.F.
			oSec3:lEnabled:=.F.
		EndIf
		oSec3:Cell("nValPag"):SetValue(nValPag)
		oSec3:PrintLine()		
		oSec3:Finish()
		oSec2:PrintLine()
		oSec2:Finish()
		nQuebra   := 0
		nTotalCat := 0
	EndIf
	SE5->( DbSkip() )
EndDo
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C020IMP  ³ Autor ³ Sergio Silveira       ³ Data ³10/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de rastreamento de compras por categoria         ³±±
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
Function  C120IMP()

Local cChaveNF   := ""
Local cChaveSE2  := ""
Local cQuebra    := "" 
Local cFiltro    := "" 
Local cNomArq    := "" 
Local cPessoa    := ""
Local cNum       := ""
Local cSerie     := ""
Local cTipo      := "" 
Local cCategoria := "" 
Local cDescCat   := "" 

Local lFirst     := .T.

Local nLin       := 60                   
Local nTotDup    := 0 
Local nTotCat    := 0  

Local oSetPrint := GetObjPrinter()

Private cFilSE5 := ""
Private cFilSE2 := ""
Private cFilSD1 := ""

oSetPrint:SendPrtInfo()
                                                    
If nLin > 60
   nLin := Cabec(,STR0002,"","SM1C120")+1 
   
//           10        20        30        40        50        60        70        80        90        100       110       120       130       140       150       160
// 012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
   
//"PESSOA NOME                           NUMERO  SERIE PARC. DATA          VALOR BAIXA ITEM PRODUTO         DESCRICAO                          QUANTIDADE    PRECO UNIT.    VALOR TOTAL     PROP.BAIXA "
// XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXX  XXX   XX    99/99/9999 999,999,999.99 XXXX XXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 9,999,999.9999 9,999,999.9999 999,999,999.99 999,999,999.99
EndIf          

cCategoria := ""

// Filtra a tabela de titulos a pagar 

cFiltro := 'E5_CODCAT>="'+mv_par01+'".And.E5_CODCAT<="'+mv_par02+'".And.'
cFiltro += 'E5_PESSOA>="'+mv_par03+'".And.E5_PESSOA<="'+mv_par04+'".And.'
cFiltro += 'DtoS(E5_DATA)>="'+DtoS(mv_par05)+'".And.DtoS(E5_DATA)<="'+DtoS(mv_par06)+ '" .And. '
cFiltro += 'E5_TIPO=="1" .And. '
cFiltro += 'E5_RECPAG=="P" .And. E5_FILIAL == "'+xFilial("SE5")+'"'

cIndE5 := "E5_CODCAT+E5_PESSOA+E5_NUM+E5_SERIE+E5_TIPO"

cNomArq := CriaTrab(,.F.)

dbSelectArea("SE5")

IndRegua('SE5',cNomArq,cIndE5,,cFiltro,STR0003)  //"Selecionando Registros..."
nIndE5 := RetIndex('SE5')
#IFNDEF TOP
	dbSetIndex(cNomArq + OrdBagExt())
#ENDIF
dbSetOrder(nIndE5 + 1)
dbGoTop()

cFilSE5 := xFilial("SE5")
While SE5->E5_FILIAL == cFilSE5 .And. !SE5->( Eof() )   

   lProcessa := .T.
   
   // Pesquisa pelo titulo na tabela SE2, para verficar se a origem e a NF de entrada 
   
   SE2->( dbSetOrder( 1 ) )                                               
   
   cChaveSE2 := SE5->E5_NUM + SE5->E5_PARCELA + SE5->E5_TIPO + SE5->E5_PESSOA + SE5->E5_SERIE
                                   
   nBaseDup := 0 
   
   If SE2->( MsSeek(xFilial("SE2")+ cChaveSE2 ) )
		lProcessa := SE2->E2_ORIGEM==PadR( "SM2M040", Len( SE2->E2_ORIGEM ) )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Varre as parcelas para obter o valor total de duplicatas da nota  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
		 
		If lProcessa 
		
			SE2->( dbSetOrder( 2 ) )                                               
		   cChaveSE2 := SE5->E5_PESSOA + SE5->E5_NUM 
		   
		   SE2->( MsSeek(xFilial("SE2")+ cChaveSE2 ) )
			
			cFilSE2 := xFilial("SE2")
			While SE2->E2_FILIAL == cFilSE2 .And. ;
			      !SE2->( Eof() ) .And. cChaveSE2 == SE2->E2_PESSOA + SE2->E2_NUM
				If SE2->E2_TIPO == SE5->E5_TIPO .And. SE2->E2_SERIE == SE5->E5_SERIE 
					nBaseDup += SE2->E2_VALOR 
				EndIf 	
				SE2->( dbSkip() ) 
			EndDo  
		EndIf 										
			
   Else 
		lProcessa := .F.    
   EndIf 
	
	If lProcessa 	

		If nLin > 60 .Or. cQuebra <> SE5->E5_CODCAT 
		
		   nLin := Cabec(,STR0002,"","SM1C120")+1  
		   
		   If cQuebra <> SE5->E5_CODCAT 
		   
		   	SED->( dbSetOrder( 1 ) ) 
				SED->( dbSeek(xFilial("SED")+ SE5->E5_CODCAT ) ) 	   	
		   
		 		cQuebra  := SE5->E5_CODCAT   
		 		cDescCat := AllTrim( SED->ED_DESCRI ) 
		 		
				@ nLin, 00 PSAY STR0004 + AllTrim( SED->ED_CODCAT ) + " - " + cDescCat //"CATEGORIA : "
				
				nLin++
		   
		   EndIf 
		   
		EndIf                
		
		nLin++                                     
		                                        
		// Proporcao da baixa em relacao ao total de duplicatas da N.F. 
		
		nProp := SE5->E5_VALPAG / nBaseDup
		
		// Emite as parcelas dos titulos      
		
		cPessoa := SE5->E5_PESSOA
		cNum    := SE5->E5_NUM 
		cSerie  := SE5->E5_SERIE	
		cTipo   := SE5->E5_TIPO 
		   
		// Exibe as informacoes basicas, se for a primeira vez 
	
		@ nLin, 00 PSAY cPessoa        
		
		SA1->( dbSetOrder( 1 ) ) 
		SA1->( MsSeek(xFilial("SA1")+ cPessoa ) ) 
		
		@ nLin, 07 PSAY Left( SA1->A1_NOME, 30 )  
		@ nLin, 38 PSAY cNum 
		@ nLin, 48 PSAY cSerie    
		@ nLin, 52 PSAY SE5->E5_PARCELA
		@ nLin, 58 PSAY SE5->E5_DATA
		@ nLin, 69 PSAY Transform( SE5->E5_VALPAG, "@E 999,999,999.99" )  
		
		nTotCat += SE5->E5_VALPAG
		  
		lFirst  := .T.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa as notas fiscais                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 
//   	nTotDup := 0  
		cChaveNF := cNum + cSerie + cPessoa + cTipo
		
			
	   SD1->( dbSetOrder( 1 ) ) 
	   
	   If SD1->( dbSeek(xFilial("SD1")+ cChaveNF ) )  
	   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exibe os itens das NFs                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cFilSD1 := xFilial("SD1")
			While SD1->D1_FILIAL == cFilSD1 .And. ;
			      !SD1->( Eof() ) .And. cChaveNF == SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO
			
				If nLin > 60 
				   nLin := Cabec(,STR0002,"","SM1C120")+1  
				EndIf     

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Exibe apenas se a TES atualiza duplicatas                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				SF4->( dbSetOrder( 1 ) ) 
				SF4->( dbSeek(xFilial("SF4")+ SD1->D1_TES ) )
				
				If SF4->F4_DUPLIC == "1" 				
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Pesquisa o codigo do produto                                 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
					SB1->( dbSetOrder( 1 ) ) 
					SB1->( MsSeek(xFilial("SB1")+ SD1->D1_CODPROD ) ) 
		              
					@ nLin, 084 PSAY SD1->D1_ITEM 
					@ nLin, 089 PSAY SD1->D1_CODPROD
					@ nLin, 105 PSAY Left( SB1->B1_DESCRI, 30 )                            
					@ nLin, 136 PSAY Transform( SD1->D1_QUANT,  "@E 99,999,999.99999" )
					@ nLin, 152 PSAY Transform( SD1->D1_PRCUNI, "@E 99,999,999.99999" )				
					@ nLin, 168 PSAY Transform( SD1->D1_TOTAL,  "@E 9,999,999,999.99" )
					
					// Exibe o valor proporcional ao que foi baixado                 
					
					@ nLin, 184 PSAY Transform( SD1->D1_TOTAL * nProp,  "@E 99,999,999,999.99" )				
					
					nLin++
					
				EndIf 	
		   
				SD1->( dbSkip() ) 
				   
			EndDo 	
			
			@ nLin, 002 Psay __PrtThinLine()
	
	   EndIf 
		
	EndIf 		
			
	SE5->( dbSkip() )
   
	// Se mudou a chave, lista os itens da nota fiscal 
   
   If cQuebra <> SE5->E5_CODCAT .And. !Empty( cQuebra )
		
 		nLin++
		@ nLin, 00 PSAY STR0005 + AllTrim( cQuebra ) + " - " + cDescCat + " -> " + Transform( nTotCat, "@E 999,999,999,999.99" )  //"TOTAL DA CATEGORIA : "
		nLin++
		nTotDup+= nTotCat           
	   	nTotCat := 0 
   
   EndIf 

EndDo 


@ nLin, 002 Psay __PrtFatLine()

nLin+=3
@ nLin, 181 PSAY STR0006  + Transform( nTotDup, "@E 999,999,999,999.99" )  //"TOTAL GERAL : "
nLin++


Roda()                            

RetIndex('SE5')
Set Filter To
dbSetOrder(1)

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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RetFiltro ºAutor  ³Guilherme Spadaccia º Data ³  01/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescrição ³Retorna o filtro a ser executado pelo reltorio TReport      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetFiltro()
Local cFiltro    := ""

cFiltro := 'E5_CODCAT>="'+mv_par01+'".And.E5_CODCAT<="'+mv_par02+'".And.'
cFiltro += 'E5_PESSOA>="'+mv_par03+'".And.E5_PESSOA<="'+mv_par04+'".And.'
cFiltro += 'DtoS(E5_DATA)>="'+DtoS(mv_par05)+'".And.DtoS(E5_DATA)<="'+DtoS(mv_par06)+ '" .And. '
cFiltro += 'E5_TIPO=="1" .And. '
cFiltro += 'E5_RECPAG=="P" .And. E5_FILIAL == "'+xFilial("SE5")+'"'

Return cFiltro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ultimo    ºAutor  ³Guilherme Spadaccia º Data ³  02/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescrição ³Verifica se o registro posicionado e o ultimo da tabela     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ultimo()
Local lRet := .F.

SE5->( DbSkip() )
If SE5->( EOF() )
	lRet := .T.
EndIf
SE5->( DbSkip(-1) )

Return lRet