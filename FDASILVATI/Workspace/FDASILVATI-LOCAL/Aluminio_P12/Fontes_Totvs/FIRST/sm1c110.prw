#INCLUDE "sm1c110.ch"
#INCLUDE "SM1C110.CH"
#Include "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1C110  ³ Autor ³ Sergio Silveira       ³ Data ³11.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rastreamento por categorias                                ³±±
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
Function SM1C110()

Local aPerg := {}
    
aPerg := {}

AAdd( aPerg, {"M1C110","01","De Categoria       ?","¿De Categoria      ?","From Category      ?","mv_ch1","C",10,0,0,"G","","MV_PAR01","","","","          ","","","","","","","","","","","","","","","","","","","","","SED"} ) 
AAdd( aPerg, {"M1C110","02","Ate Categoria      ?","¿A Categoria       ?","To Category        ?","mv_ch2","C",10,0,0,"G","","MV_PAR02","","","","ZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SED"} ) 
AAdd( aPerg, {"M1C110","03","De Pessoa          ?","¿De Persona        ?","From Person        ?","mv_ch3","C",6,0,0,"G","","MV_PAR03","","","","      ","","","","","","","","","","","","","","","","","","","","","SA1"} ) 
AAdd( aPerg, {"M1C110","04","Ate Pessoa         ?","¿A Persona         ?","To Person          ?","mv_ch4","C",6,0,0,"G","","MV_PAR04","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SA1"} ) 
AAdd( aPerg, {"M1C110","05","De data            ?","¿De Fecha          ?","From date          ?","mv_ch5","D",8,0,0,"G","","MV_PAR05","","","","01/01/05","","","","","","","","","","","","","","","","","","","","",""} ) 
AAdd( aPerg, {"M1C110","06","Ate data           ?","¿A Fecha           ?","To date            ?","mv_ch6","D",8,0,0,"G","","MV_PAR06","","","","31/12/05","","","","","","","","","","","","","","","","","","","","",""} ) 

Private nTotSec2 := 0
Private nTotCat  := 0
Private cCat     := ""

CreateSX1(aPerg)

Pergunte("M1C110",.F.) 
If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("M1C110")
	oReport:PrintDialog()
Else
	SetPrint("SM1C110",STR0001,"M1C110",132,.F.,.T.)   //"Rastreamento de recebimentos por categoria"
	
	SetDefault()
	
	RptStatus({|lEnd| C110IMP(@lEnd)},STR0001) //"Rastreamento de recebimentos por categoria"
	
	EndPrint()
EndIf

cCCat  := ""
nTotC  := 0
nTotCf := 0

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  14/02/12   º±±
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
Local oSection4
Local oSection5
Local oSection6
Local oEspaco


oReport:= TReport():New("SM1C110",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Rastreamento de Recebimento por categoria"

oReport:SetPortrait()      //Define a orientação de página do relatório como retrato.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

DbSelectArea("SED")
DbSetOrder(1)

DbSelectArea("SE2")
DbSetOrder(3) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Categoria Financeira         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1)
oSection1 := TRSection():New(oReport,STR0009,{"SE2"},,,,,,.F.)//"Categoria Financeira"
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle(.T.)

TRCell():New(oSection1,"cCategoria"      ,"SE2",RetTitle("E2_CODCAT")        ,PesqPict("SE2","E2_CODCAT")   ,TamSX3("E2_CODCAT")[1]+50    ,/*lPixel*/,{|| Alltrim(SE2->E2_CODCAT) + " - " + Posicione("SED",1,SE2->E2_CODCAT,"ED_DESCRI")})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados da Pessoa/Documento    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1):section(1)
oSection2 := TRSection():New(oSection1,STR0010,{"SE2"},,,,,,.T.)//"Dados da Pessoa/Documento"
oSection2:SetTotalInLine(.F.)

TRCell():New(oSection2,"cPessoa"        ,"SE2",STR0014                      ,PesqPict("SE2","E2_PESSOA")   ,TamSX3("E2_PESSOA")[1]+2    ,/*lPixel*/,{|| SE2->E2_PESSOA})
TRCell():New(oSection2,"cNome"          ,"SA1",RetTitle("A1_NOME")          ,PesqPict("SA1","A1_NOME")     ,TamSX3("A1_NOME")[1]-70     ,/*lPixel*/,{|| Substr(Posicione("SA1", 1, SE2->E2_PESSOA, "A1_NOME"),1,30)})
TRCell():New(oSection2,"cNumero"        ,"SE2",RetTitle("E2_NUM")           ,PesqPict("SE2","E2_NUM")      ,TamSX3("E2_NUM")[1]+2       ,/*lPixel*/,{|| SE2->E2_NUM})
TRCell():New(oSection2,"cSerie"         ,"SE2",RetTitle("E2_SERIE")         ,PesqPict("SE2","E2_SERIE")    ,TamSX3("E2_SERIE")[1]+2     ,/*lPixel*/,{|| SE2->E2_SERIE})
TRCell():New(oSection2,"dEmissao"       ,"SE2",RetTitle("E2_EMISSAO")       ,PesqPict("SE2","E2_EMISSAO")  ,TamSX3("E2_EMISSAO")[1]+2   ,/*lPixel*/,{|| SE2->E2_EMISSAO})
TRCell():New(oSection2,"cParcela"       ,"SE2",RetTitle("E2_PARCELA")       ,PesqPict("SE2","E2_PARCELA")  ,TamSX3("E2_PARCELA")[1]+4   ,/*lPixel*/,{|| SE2->E2_PARCELA})
TRCell():New(oSection2,"dVencto"        ,"SE2",RetTitle("E2_VENCTO")        ,PesqPict("SE2","E2_VENCTO")   ,TamSX3("E2_VENCTO")[1]+5    ,/*lPixel*/,{|| SE2->E2_VENCTO})
TRCell():New(oSection2,"nValor"         ,"SE2",RetTitle("E2_VALOR")         ,PesqPict("SE2","E2_VALOR")    ,TamSX3("E2_VALOR")[1]+2     ,/*lPixel*/,{|| SE2->E2_VALOR},"RIGHT",,"RIGHT")

TRFunction():New(oSection2:Cell("nValor")	    ,/* cID */,"SUM",,"",PesqPict("SE2","E2_VALOR"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados do Item                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1):section(2)
oSection3 := TRSection():New(oSection1,STR0011,{"SD1"},,,,,,.F.)//"Dados do Documento de Entrada"
oSection3:SetTotalInLine(.F.)

TRCell():New(oSection3,"cItem"          ,"SD1",RetTitle("D1_ITEM")          ,PesqPict("SD1","D1_ITEM")     ,TamSX3("D1_ITEM")[1]+2      ,/*lPixel*/,{|| SD1->D1_ITEM})
TRCell():New(oSection3,"cCodPro"        ,"SD1",RetTitle("D1_CODPROD")       ,PesqPict("SD1","D1_CODPROD")  ,TamSX3("D1_CODPROD")[1]+2   ,/*lPixel*/,{|| SD1->D1_CODPROD})
TRCell():New(oSection3,"cDescricao"     ,"SB1",RetTitle("B1_DESCRI")        ,PesqPict("SB1","B1_DESCRI")   ,TamSX3("B1_DESCRI")[1]-70   ,/*lPixel*/,{|| SubStr(Posicione("SB1",1,SD1->D1_CODPROD,"B1_DESCRI"),1,30)})
TRCell():New(oSection3,"cQuant"         ,"SD1",RetTitle("D1_QUANT")         ,PesqPict("SD1","D1_QUANT")    ,TamSX3("D1_QUANT")[1]+2     ,/*lPixel*/,{|| SD1->D1_QUANT},"RIGHT",,"RIGHT")
TRCell():New(oSection3,"nPreco"         ,"SD1",RetTitle("D1_PRCUNI")        ,PesqPict("SD1","D1_PRCUNI")   ,TamSX3("D1_PRCUNI")[1]+2    ,/*lPixel*/,{|| SD1->D1_PRCUNI},"RIGHT",,"RIGHT")
TRCell():New(oSection3,"nTotal"         ,"SD1",RetTitle("D1_TOTAL")         ,PesqPict("SD1","D1_TOTAL")    ,TamSX3("D1_TOTAL")[1]+2     ,/*lPixel*/,{|| SD1->D1_TOTAL},"RIGHT",,"RIGHT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totalizador das Parcelas     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1):section(3)
oSection4 := TRSection():New(oSection1,STR0015,{"SE2"},,,,,,.T.)//"Total das Parcelas"
oSection4:SetTotalInLine(.F.)

TRCell():New(oSection4,"cEspaco"        ,"SE2",""       		            ,PesqPict("SE2","E2_PESSOA")   ,TamSX3("E2_PESSOA")[1]+2    ,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco1"       ,"SA1",""     					    ,PesqPict("SA1","A1_NOME")     ,TamSX3("A1_NOME")[1]-70     ,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco2"       ,"SE2",""      					    ,PesqPict("SE2","E2_NUM")      ,TamSX3("E2_NUM")[1]+2       ,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco3"       ,"SE2",""         					,PesqPict("SE2","E2_SERIE")    ,TamSX3("E2_SERIE")[1]+2     ,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco4"       ,"SE2",""       					,PesqPict("SE2","E2_EMISSAO")  ,TamSX3("E2_EMISSAO")[1]+2   ,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco5"       ,"SE2",""       					,PesqPict("SE2","E2_PARCELA")  ,TamSX3("E2_PARCELA")[1]+5   ,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco6"       ,"SE2",""        					,PesqPict("SA1","A1_NOME")     ,TamSX3("E2_VENCTO")[1]+5    ,/*lPixel*/,{|| STR0013+"->"})
TRCell():New(oSection4,"nValor"         ,"SE2",""		                  	,PesqPict("SE2","E2_VALOR")    ,TamSX3("E2_VALOR")[1]+2     ,/*lPixel*/,{|| nTotSec2})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totalizador por Categoria    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1):section(4)
oSection5 := TRSection():New(oSection1,STR0012,{"SE2"},,,,,,.F.)//"Total da Categoria"
oSection5:SetTotalInLine(.F.)

TRCell():New(oSection5,"cValor"            ,"SE2",""                         ,"!@"                         ,TamSX3("E2_VALOR")[1]+100           ,/*lPixel*/,{|| STR0012 + ": " + Alltrim(cCat) + " - " + Alltrim(Posicione("SED",1,cCat,"ED_DESCRI")) + " -> " + Transform(nTotCat, "@E 999,999,999.99")})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Titulo                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1):section(5)
oSection6 := TRSection():New(oSection1,STR0011,{""},,,,,,.F.)//"Dados do documento de entrada"
oSection6:SetTotalInLine(.F.)
oSection6:SetLineStyle(.T.)

TRCell():New(oSection6,"cDadosDoc"      ,"SE2",""                           ,PesqPict("SE2","E2_PESSOA")   ,30                                  ,/*lPixel*/,{|| STR0016})


Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  13/02/12   º±±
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
Local oSec1    := oReport:Section(1)
Local oSec11   := oReport:Section(1):Section(1)
Local oSec12   := oReport:Section(1):Section(2)
Local oSec13   := oReport:Section(1):Section(3)
Local oSec14   := oReport:Section(1):Section(4)
Local oSec15   := oReport:Section(1):Section(5)
Local cFiltCli := Iif(!Empty(oSec1:GetAdvplExp("SE2")),".And. SE2->" + oSec1:GetAdvplExp("SE2"),"")
Local cNomArq  := "" 
Local cFiltro  := 'SE2->E2_CODCAT>="'+mv_par01+'" .And. SE2->E2_CODCAT<="'+mv_par02+'" .And. ' +;
				  'SE2->E2_PESSOA>="'+mv_par03+'" .And. SE2->E2_PESSOA<="'+mv_par04+'" .And. '+;
				  'DtoS(SE2->E2_EMISSAO)>="'+DtoS(mv_par05)+'" .And. DtoS(SE2->E2_EMISSAO)<="'+DtoS(mv_par06)+ '" .And. '+;
				  'SE2->E2_ORIGEM=="' + PadR( "SM2M040", Len( SE2->E2_ORIGEM ) ) + '" .And. '+;
				  'SE2->E2_FILIAL == "'+xFilial("SE2")+'"' + cFiltCli

cIndE2 := "E2_CODCAT+E2_PESSOA+E2_NUM+E2_SERIE+E2_TIPO"

oSec1:SetFilter(cFiltro)

cNomArq := CriaTrab(,.F.)
IndRegua('SE2',cNomArq,cIndE2,,cFiltro,STR0003)
nIndE2 := RetIndex('SE2')
#IFNDEF TOP
	dbSetIndex(cNomArq + OrdBagExt())
#ENDIF
dbSetOrder(nIndE2 + 1)
dbGoTop()

While !SE2->( EOF() )
	//Posiciona sempre no registro da SD1 correto
	SD1->( DbSeek(xFilial("SD1")+SE2->(E2_NUM+E2_SERIE+E2_PESSOA)) )
	If cCat != SE2->E2_CODCAT .And. Empty(cCat) //impressão da primeira quebra de categoria
		oSec1:Init()
		oSec1:PrintLine()
		oSec1:Finish()
		cCat    := SE2->E2_CODCAT
		nTotCat := 0
	
	ElseIf cCat != SE2->E2_CODCAT //impressão das demais quebras de categoria
		oReport:SkipLine(1)
		oSec14:Init()
		If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
			oSec14:lEnabled:=.F.
		EndIf
		oSec14:PrintLine()
		oSec14:Finish()
		oReport:EndPage()//Fim da Página
		oReport:SetStartPage(.T.)//Nova Página	
		oSec1:Init()
		oSec1:PrintLine()
		oSec1:Finish()
		oReport:SkipLine(1)
		
		cCat    := SE2->E2_CODCAT
		nTotCat := 0
	EndIf
	
	If VerifiLin() //verifica se possui parcelas
		oReport:SkipLine(1)
		oReport:ThinLine()
		oSec11:Init()
		oSec11:PrintLine()
		oSec11:Finish()
		
		nTotSec2 := SE2->E2_VALOR
		nTotCat  += SE2->E2_VALOR

		oSec13:Init()
		oSec13:PrintLine()
		oSec13:Finish()
	Else
		oReport:SkipLine(1)
		oReport:ThinLine()
		While !SE2->( EOF() ) .And. !VerifiLin() //caso possua parcelas faz a impressão de todos os títulos antes de imprimir os produtos
			oSec11:Init()
			oSec11:PrintLine()
			nTotSec2 += SE2->E2_VALOR
			nTotCat  += SE2->E2_VALOR
			SE2->( DbSkip() )
		EndDo
		nTotSec2 += SE2->E2_VALOR //imprime a ultima parcela
		nTotCat  += SE2->E2_VALOR
		oSec11:Init()
		oSec11:PrintLine()
		oSec11:Finish()
		oSec13:Init()
		oSec13:PrintLine()
		oSec13:Finish()
	EndIf
	
	If VerifiLin() 
		oSec15:Init()
		If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
			oSec15:lEnabled:=.F.
		EndIf
		oSec15:PrintLine()
		oSec15:Finish()
		While !SD1->( EOF() ) .And. SE2->(E2_NUM+E2_SERIE+E2_PESSOA) == SD1->(D1_DOC+D1_SERIE+D1_PESSOA)//imprime todos os produtos
			oSec12:Init()
			oSec12:PrintLine()

			SD1->( DbSkip() )
		EndDo
		oSec12:Finish()
	EndIf
	
	SE2->( DbSkip() )
	nTotSec2 := 0
EndDo
oReport:SkipLine(1)
oSec14:Init()
If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
	oSec14:lEnabled:=.F.
EndIf
oSec14:PrintLine()
oSec14:Finish()

Roda()                            

RetIndex('SE2')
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
Function  C110IMP()

Local cChaveSD1  := ""                         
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
Local nTotGeral  := 0

Local oSetPrint := GetObjPrinter()

Private cFilSE2 := ""
Private cFilSD1 := ""

oSetPrint:SendPrtInfo()
                                                    
If nLin > 60
   nLin := Cabec(,STR0002,"","SM1C110")+1 //"Numero Nome //" DATA      DESCRICAO                        A PAGAR     A RECEBER    DISPONIVEL " //"PESSOA  NOME                            NUMERO  SERIE  EMISSAO     PARCELA  VENCIMENTO           VALOR"
   
//           10        20        30        40        50        60        70        80        90        100       110       120       130
// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
   
//"PESSOA  NOME                            NUMERO  SERIE  EMISSAO     PARCELA  VENCIMENTO           VALOR"
// XXXXXX  xxxxxxxxxxxxxxxxxxXXXXXXXXXXXX  XXXXXX  XX     99/99/9999  99       99/99/9999  999,999,999.99
EndIf          

cCategoria := ""

// Filtra a tabela de titulos a pagar 

cFiltro := 'E2_CODCAT>="'+mv_par01+'".And.E2_CODCAT<="'+mv_par02+'".And.'
cFiltro += 'E2_PESSOA>="'+mv_par03+'".And.E2_PESSOA<="'+mv_par04+'".And.'
cFiltro += 'DtoS(E2_EMISSAO)>="'+DtoS(mv_par05)+'".And.DtoS(E2_EMISSAO)<="'+DtoS(mv_par06)+ '" .And. '
cFiltro += 'E2_ORIGEM=="' + PadR( "SM2M040", Len( SE2->E2_ORIGEM ) ) + '" .And. '
cFiltro += 'E2_FILIAL == "'+xFilial("SE2")+'"'

cIndE2 := "E2_CODCAT+E2_PESSOA+E2_NUM+E2_SERIE+E2_TIPO"

cNomArq := CriaTrab(,.F.)

IndRegua('SE2',cNomArq,cIndE2,,cFiltro,STR0003)  //"Selecionando Registros..." //"Selecionando Registros..."
nIndE2 := RetIndex('SE2')
#IFNDEF TOP
	dbSetIndex(cNomArq + OrdBagExt())
#ENDIF
dbSetOrder(nIndE2 + 1)
dbGoTop()

cFilSE2 := xFilial("SE2")
While SE2->E2_FILIAL == cFilSE2 .And. !SE2->( Eof() )   

	If nLin > 60 .Or. cQuebra <> SE2->E2_CODCAT 
	
	   nLin := Cabec(,STR0002,"","SM1C110")+1  //"PESSOA  NOME                            NUMERO  SERIE  EMISSAO     PARCELA  VENCIMENTO           VALOR"
	   
	   If cQuebra <> SE2->E2_CODCAT 
	   
	   	SED->( dbSetOrder( 1 ) ) 
			SED->( dbSeek(xFilial("SED")+ SE2->E2_CODCAT ) ) 	   	
	   
	 		cQuebra  := SE2->E2_CODCAT  
	 		cDescCat := SED->ED_DESCRI  
	 		
			@ nLin, 00 PSAY STR0004 + AllTrim( SED->ED_CODCAT ) + " - " + AllTrim( SED->ED_DESCRI )  //"CATEGORIA : "
			
			nLin++
	   
	   EndIf 
	   
	EndIf                
	
	nLin++
	
	// Emite as parcelas dos titulos      
	
	cPessoa := SE2->E2_PESSOA
	cNum    := SE2->E2_NUM 
	cSerie  := SE2->E2_SERIE	
	cTipo   := SE2->E2_TIPO 

	If lFirst 
	   
		// Exibe as informacoes basicas, se for a primeira vez 
	
		@ nLin, 00 PSAY cPessoa        
		
		SA1->( dbSetOrder( 1 ) ) 
		SA1->( MsSeek(xFilial("SA1")+ cPessoa ) ) 
		
		@ nLin, 08 PSAY Left( SA1->A1_NOME, 30 )  
		@ nLin, 40 PSAY cNum 
		@ nLin, 50 PSAY cSerie    
		@ nLin, 56 PSAY SE2->E2_EMISSAO 
		
		lFirst := .F. 
		
	EndIf 		                                              

	// Exibe as informacoes da parcela 
	
	@ nLin, 67 PSAY SE2->E2_PARCELA
	@ nLin, 76 PSAY SE2->E2_VENCTO 
	@ nLin, 88 PSAY Transform( SE2->E2_VALOR, "@E 999,999,999.99" )  
	
	nTotDup += SE2->E2_VALOR
	nTotCat += SE2->E2_VALOR	
	
	SE2->( dbSkip() )
   
	// Se mudou a chave, lista os itens da nota fiscal 
	
   
   If cPessoa + cNum + cSerie + cTipo <> + SE2->E2_PESSOA + SE2->E2_NUM + SE2->E2_SERIE + SE2->E2_TIPO
   
   	lFirst  := .T.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exibe o total de duplicatas                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		nLin++
		@ nLin, 88 PSAY Replicat( "-", 14 ) 
		nLin++		                                                         
		@ nLin, 60 PSAY "TOTAL ->" 
		@ nLin, 88 PSAY Transform( nTotDup, "@E 999,999,999.99" )  				
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa as notas fiscais                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   	nTotDup := 0  
		cChaveSD1 := cNum + cSerie + cPessoa + cTipo
	   SD1->( dbSetOrder( 1 ) ) 
	   
	   If SD1->( dbSeek(xFilial("SD1")+ cChaveSD1 ) )  
	   	   
	   	//           10        20        30        40        50        60        70        80        90        100       110       120       130
			// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
			// ITEM  PRODUTO          DESCRICAO                              QUANTIDADE     PRECO UNITARIO            TOTAL       
			// ----  ---------------  ------------------------------  -----------------  -----------------  ---------------
			// XX    XXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  999,999,999.99999  999,999,999.99999   999,999,999.99
			//

	   	nLin+=2		
	   	@ nLin,00 PSAY STR0005 //"DADOS DO DOCUMENTO DE ENTRADA"
			nLin+=2
			@ nLin,00 PSAY STR0006 //"ITEM  PRODUTO          DESCRICAO                           QUANTIDADE  PRECO UNITARIO           TOTAL"
			nLin++			
			@ nLin,00 PSAY "----  ---------------  ------------------------------  -----------------  -----------------  ---------------"
			nLin++				   	
	   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exibe os itens das NFs                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cFilSD1 := xFilial("SD1")
			While SD1->D1_FILIAL == cFilSD1 .And.; 
			      !SD1->( Eof() ) .And. cChaveSD1 == SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO
			
				If nLin > 60 
				   nLin := Cabec(,STR0002,"","SM1C110")+1  //"PESSOA  NOME                            NUMERO  SERIE  EMISSAO     PARCELA  VENCIMENTO           VALOR"
				EndIf                
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pesquisa o codigo do produto                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
				SB1->( dbSetOrder( 1 ) ) 
				SB1->( MsSeek(xFilial("SB1")+ SD1->D1_CODPROD ) ) 
	              
	   		@ nLin, 000 PSAY SD1->D1_ITEM 
				@ nLin, 006 PSAY SD1->D1_CODPROD 													
				@ nLin, 023 PSAY Left( SB1->B1_DESCRI, 30 )                            
				@ nLin, 055 PSAY Transform( SD1->D1_QUANT,  "@E 999,999,999.99999" )
				@ nLin, 074 PSAY Transform( SD1->D1_PRCUNI, "@E 999,999,999.99999" )
				@ nLin, 091 PSAY Transform( SD1->D1_TOTAL,  "@E 99,999,999,999.99" )
				
				nLin++
	   
				SD1->( dbSkip() ) 
				   
			EndDo 	
			
			@ nLin, 002 Psay __PrtThinLine()
	
	   EndIf 
	
   EndIf 
   
   If cQuebra <> SE2->E2_CODCAT .And. !Empty( cQuebra )
		
 		nLin++
		@ nLin, 00 PSAY STR0007 + AllTrim( cQuebra ) + " - " + AllTrim( cDescCat ) + " -> " + Transform( nTotCat, "@E 999,999,999,999.99" )  //"TOTAL DA CATEGORIA : "
		nLin++
		nTotGeral+= nTotCat
	   	nTotCat := 0 
   
   EndIf 

EndDo 


@ nLin, 002 Psay __PrtFatLine()

		nLin+=2
		@ nLin, 087 PSAY STR0008 + Transform( nTotGeral, "@E 999,999,999,999.99" )  //"TOTAL GERAL: "
		nLin++

Roda()                            

RetIndex('SE2')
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
±±ºPrograma  ³VerifiLin ºAutor  ³Guilherme Spadaccia º Data ³  16/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Verifica se o titulo possui mais de uma parcela             ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerifiLin()
Local lRet     := .T.
Local cNum     := SE2->E2_NUM 
Local cSerie   := SE2->E2_SERIE
Local cPessoa  := SE2->E2_PESSOA
Local nParcela := SE2->E2_PARCELA
	   
If !Empty(nParcela)
	SE2->( DbSkip() )// passa para o proximo registro para verificar se existe uma outra parcela
	If cNum == SE2->E2_NUM .And. cSerie == SE2->E2_SERIE .And.;
	   cPessoa == SE2->E2_PESSOA .And. nParcela != SE2->E2_PARCELA
		lRet := .F.
	EndIf
	SE2->( DbSkip(-1) )//volta para o registro anterior
EndIf
Return lRet