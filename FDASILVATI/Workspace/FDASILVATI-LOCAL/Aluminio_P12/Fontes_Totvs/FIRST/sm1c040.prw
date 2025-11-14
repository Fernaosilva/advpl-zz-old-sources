#INCLUDE "sm1c040.ch"
#Include "Protheus.ch"
#INCLUDE "isamqry.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1C040  ³ Autor ³ Edson Maricate        ³ Data ³09.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Titulos a Receber                                          ³±±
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
Function SM1C040()
Local cPerg   := "M1C040"
Local aPerg   := SmPergunte(cPerg)
Local aArea   := GetArea()

Private nPValor  := nPSaldo  := 0
Private nTFValor := nTFSaldo := 0
Private nTEValor := nTESaldo := 0
Private cPCodCat := ""

NewMv("MV_MASCNAT","0","C",	"Mascara do codigo da natureza do titulo financeiro. Devera ser informado o numero de digitos para cada nível. Ex.: '242' = '99.9999.99'",;			//PORTUGUES
								"Mascara del  codigo de la modalidad del titulo financiero, debe ser informado el numero de dígito para cada nivel. Ex.: '242' = '99.9999.99'",;	//ESPANHOL
								"Mask of the class code of the financial bill, the number of digits for each level must be informed. Ex.: '242' = '99.9999.99'")					//INGLES


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressão                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:= ReportDef("M1C040")
oReport:PrintDialog()
/*/COMENTADO PARA NÃO USAR SetPrint
If FindFunction("TRepInUse") .And. TRepInUse()
Else
	SetPrint("SM1C040",STR0019,"M1C040",220,.F.,.T.) //'Titulos a Receber'
	
	SetDefault()
	
	RptStatus({|lEnd| C040IMP(@lEnd)},STR0019)  //'Titulos a Receber'
	
	EndPrint()
EndIf/*/
RestArea(aArea)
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
Local oSection7
Local oSection8

oReport:= TReport():New("SM1C040",STR0019,cPerg, {|oReport| ReportPrint(oReport)},STR0019,,,,,.F.)//"Títulos a Receber"

oReport:SetLandscape()      //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Empresa                      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1)
oSection1 := TRSection():New(oReport,STR0026,{"SE1"},,,,,,.F.)//"Empresa"
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle(.T.)

TRCell():New(oSection1,"cEmpresa"      ,"SE1","Empresa"     ,PesqPict("SE1","E1_FILIAL")   ,TamSX3("E1_FILIAL")[1]+30    ,/*lPixel*/,{||})
oSection1:Cell("cEmpresa"  ):SetCellBreak(.T.)
TRCell():New(oSection1,"cFilial"       ,"SE1","Filial"		,PesqPict("XX2","XX2_DSCFIL"   ),TamSX3("XX2_DSCFIL" )[1],/*lPixel*/,)//"Filial"
oSection1:Cell("cFilial"  ):SetCellBreak(.T.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filial                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(2)
oSection2 := TRSection():New(oReport,STR0031,{"SE1"},,,,,,.F.)//"Filial"
oSection2:SetTotalInLine(.F.)
oSection2:SetLineStyle(.T.)

TRCell():New(oSection2,"cFilial"       ,"SE1",RetTitle("E1_FILIAL")        ,PesqPict("SE1","E1_FILIAL")   ,TamSX3("E1_FILIAL")[1]+30    ,/*lPixel*/,{||})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Titulos                      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(3)
oSection3 := TRSection():New(oReport,STR0028,{"SE1"},,,,,,.T.)//"Dados da Pessoa/Documento"
oSection3:SetTotalInLine(.F.)

TRCell():New(oSection3,"cNumTit"		,"SE1",RetTitle("E1_NUM")		,PesqPict("SE1","E1_NUM")      ,18	,/*lPixel*/,{|| SE1->E1_NUM})
TRCell():New(oSection3,"cParcela"		,"SE1",RetTitle("E1_PARCELA")	,PesqPict("SE1","E1_PARCELA")  ,4	,/*lPixel*/,{|| SE1->E1_PARCELA})
TRCell():New(oSection3,"cTipo"			,"SE1",RetTitle("E1_TIPO")		,PesqPict("SE1","E1_TIPO")     ,2	,/*lPixel*/,{|| SE1->E1_TIPO})
TRCell():New(oSection3,"cNome"			,"SE1",RetTitle("E1_NOME")		,PesqPict("SE1","E1_NOME")     ,45	,/*lPixel*/,{|| Substr(SE1->E1_NOME,1,45)})
TRCell():New(oSection3,"cCategoria"		,"SE1",RetTitle("E1_CODCAT")	,PesqPict("SE1","E1_CODCAT")   ,10	,/*lPixel*/,{|| SE1->E1_CODCAT})
TRCell():New(oSection3,"dEmissao"		,"SE1",RetTitle("E1_EMISSAO")	,PesqPict("SE1","E1_EMISSAO")  ,10	,/*lPixel*/,{|| SE1->E1_EMISSAO})
TRCell():New(oSection3,"dVencimento"	,"SE1",RetTitle("E1_VENCTO")	,PesqPict("SE1","E1_VENCTO")   ,10	,/*lPixel*/,{|| SE1->E1_VENCTO})
TRCell():New(oSection3,"dVencReal"		,"SE1",RetTitle("E1_VENCREA")	,PesqPict("SE1","E1_VENCREA")  ,10	,/*lPixel*/,{|| SE1->E1_VENCREA})
TRCell():New(oSection3,"nValor"			,"SE1",RetTitle("E1_VALOR")		,PesqPict("SE1","E1_VALOR")    ,18	,/*lPixel*/,{|| nPValor},"RIGHT",,"RIGHT")
TRCell():New(oSection3,"nSaldo"			,"SE1",RetTitle("E1_SALDO")		,PesqPict("SE1","E1_SALDO")    ,18	,/*lPixel*/,{|| nPSaldo},"RIGHT",,"RIGHT")
TRCell():New(oSection3,"cFilial"		,"SE1",RetTitle("E1_FILORIG")	,PesqPict("SE1","E1_FILORIG")  ,4	,/*lPixel*/,{|| SE1->E1_FILORIG})
oSection3:Cell("cFilial"):SetCellBreak(.T.)
TRCell():New(oSection3,"cObservacao"	,"SE1",RetTitle("E1_OBSERV")	,PesqPict("SE1","E1_OBSERV")   ,30	,/*lPixel*/,{|| SE1->E1_OBSERV},,.T.)

TRFunction():New(oSection3:Cell("nValor")	    ,/* cID */,"SUM",,"",PesqPict("SE1","E1_VALOR"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection3:Cell("nSaldo")	    ,/* cID */,"SUM",,"",PesqPict("SE1","E1_VALOR"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total Filial                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(4)
oSection4 := TRSection():New(oReport,STR0024,{"SE1"},,,,,,.F.)//"Total Filial"
oSection4:SetTotalInLine(.F.)

TRCell():New(oSection4,"cTitulo"		,"SE1",""		,PesqPict("SE1","E1_NUM")		,18		,/*lPixel*/,{||})
TRCell():New(oSection4,"cEspaco1"		,"SE1",""		,PesqPict("SE1","E1_PARCELA")	,4		,/*lPixel*/,{||})
TRCell():New(oSection4,"cEspaco2"		,"SE1",""		,PesqPict("SE1","E1_TIPO")		,2		,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco3"		,"SE1",""		,PesqPict("SE1","E1_NOME")		,45		,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco4"		,"SE1",""		,PesqPict("SE1","E1_CODCAT")	,10		,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco5"		,"SE1",""		,PesqPict("SE1","E1_EMISSAO")	,10		,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco6"		,"SE1",""		,PesqPict("SE1","E1_VENCTO")	,10		,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco7"		,"SE1",""		,PesqPict("SE1","E1_VENCREA")	,16		,/*lPixel*/,{|| })
TRCell():New(oSection4,"cTotVFil"		,"SE1",""		,PesqPict("SE1","E1_VALOR")		,18		,/*lPixel*/,{|| nTFValor},"RIGHT",,"RIGHT")
TRCell():New(oSection4,"cTotEFil"		,"SE1",""		,PesqPict("SE1","E1_SALDO")		,18		,/*lPixel*/,{|| nTFSaldo},"RIGHT",,"RIGHT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total Empresa                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(5)
oSection5 := TRSection():New(oReport,STR0025,{"SE1"},,,,,,.F.)//"Total Empresa"
oSection5:SetTotalInLine(.F.)

TRCell():New(oSection5,"cTitulo"		,"SE1",""		,PesqPict("SE1","E1_NUM")		,19		,/*lPixel*/,{|| })
TRCell():New(oSection5,"cEspaco1"		,"SE1",""		,PesqPict("SE1","E1_PARCELA")	,3		,/*lPixel*/,{|| })
TRCell():New(oSection5,"cEspaco2"		,"SE1",""		,PesqPict("SE1","E1_TIPO")		,2		,/*lPixel*/,{|| })
TRCell():New(oSection5,"cEspaco3"		,"SE1",""		,PesqPict("SE1","E1_NOME")		,45		,/*lPixel*/,{|| })
TRCell():New(oSection5,"cEspaco4"		,"SE1",""		,PesqPict("SE1","E1_CODCAT")	,10		,/*lPixel*/,{|| })
TRCell():New(oSection5,"cEspaco5"		,"SE1",""		,PesqPict("SE1","E1_EMISSAO")	,10		,/*lPixel*/,{|| })
TRCell():New(oSection5,"cEspaco6"		,"SE1",""		,PesqPict("SE1","E1_VENCTO")	,10		,/*lPixel*/,{|| })
TRCell():New(oSection5,"cEspaco7"		,"SE1",""		,PesqPict("SE1","E1_VENCREA")	,16		,/*lPixel*/,{|| })
TRCell():New(oSection5,"cTotVEmp"		,"SE1",""		,PesqPict("SE1","E1_VALOR")		,18		,/*lPixel*/,{|| nTEValor},"RIGHT",,"RIGHT")
TRCell():New(oSection5,"cTotSEmp"		,"SE1",""		,PesqPict("SE1","E1_SALDO")		,18		,/*lPixel*/,{|| nTESaldo},"RIGHT",,"RIGHT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total Categoria              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(6)
oSection6 := TRSection():New(oReport,"Total categoria",{"SE1"},,,,,,.F.)//"Total Categoria"
oSection6:SetTotalInLine(.F.)

TRCell():New(oSection6,"cTitulo"      ,"SE1",""		,PesqPict("SE1","E1_NUM")		,19		,/*lPixel*/,{|| })
TRCell():New(oSection6,"cEspaco1"     ,"SE1",""		,PesqPict("SE1","E1_PARCELA")	,2		,/*lPixel*/,{|| })
TRCell():New(oSection6,"cEspaco2"     ,"SE1",""		,PesqPict("SE1","E1_TIPO")		,2		,/*lPixel*/,{|| })
TRCell():New(oSection6,"cEspaco3"     ,"SE1",""		,PesqPict("SE1","E1_NOME")		,25		,/*lPixel*/,{|| })
TRCell():New(oSection6,"cEspaco4"     ,"SE1",""		,PesqPict("SE1","E1_CODCAT")	,10		,/*lPixel*/,{|| })
TRCell():New(oSection6,"cEspaco5"     ,"SE1",""		,PesqPict("SE1","E1_EMISSAO")	,10		,/*lPixel*/,{|| })
TRCell():New(oSection6,"cEspaco6"     ,"SE1",""		,PesqPict("SE1","E1_VENCTO")	,10		,/*lPixel*/,{|| })
TRCell():New(oSection6,"cEspaco7"     ,"SE1",""		,PesqPict("SE1","E1_VENCREA")	,16		,/*lPixel*/,{|| })
TRCell():New(oSection6,"cTotVal"      ,"SE1",""		,PesqPict("SE1","E1_VALOR")		,18		,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection6,"cTotSal"      ,"SE1",""		,PesqPict("SE1","E1_SALDO")		,18		,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection6,"cEspaco8"     ,"SE1",""		,PesqPict("SE1","E1_OBSERV")	,30		,/*lPixel*/,{|| })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Agrupar por Vendedor                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection7 := TRSection():New(oReport,STR0054,{"SA1"},,,,,,.F.)//"Vendedor"
oSection7:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSection7,"cVend1"    ,"SE1",RetTitle("E1_VEND1" ),PesqPict("SA1","E1_VEND1"   ),TamSX3("E1_VEND1")[1]   ,/*lPixel*/,)//"Vendedor1"
TRCell():New(oSection7,"cDescri1"  ,"SE1",RetTitle("A1_NOME"  ),PesqPict("SA1","A1_NOME"    ),TamSX3("A1_NOME" )[1]   ,/*lPixel*/,)//"Descrição1"
oSection7:Cell("cDescri1"  ):SetCellBreak(.T.)
TRCell():New(oSection7,"cVend2"    ,"SE1",RetTitle("E1_VEND2" ),PesqPict("SA1","E1_VEND2"   ),TamSX3("E1_VEND2")[1]   ,/*lPixel*/,)//"Vendedor2"
TRCell():New(oSection7,"cDescri2"  ,"SE1",RetTitle("A1_NOME"  ),PesqPict("SA1","A1_NOME"    ),TamSX3("A1_NOME" )[1]   ,/*lPixel*/,)//"Descrição2"
oSection7:Cell("cDescri2"  ):SetCellBreak(.T.)
TRCell():New(oSection7,"cVend3"    ,"SE1",RetTitle("E1_VEND3" ),PesqPict("SA1","E1_VEND3"   ),TamSX3("E1_VEND3")[1]   ,/*lPixel*/,)//"Vendedor3"
TRCell():New(oSection7,"cDescri3"  ,"SE1",RetTitle("A1_NOME"  ),PesqPict("SA1","A1_NOME"    ),TamSX3("A1_NOME" )[1]   ,/*lPixel*/,)//"Descrição1"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Agrupar por Banco                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection8 := TRSection():New(oReport,STR0054,{"SA6"},,,,,,.F.)//"Banco"
oSection8:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSection8,"cBanco"    ,"SE1",RetTitle("E1_BANCO" ),PesqPict("SA1","E1_BANCO"   ),TamSX3("E1_BANCO")[1]   ,/*lPixel*/,)//"Banco"
TRCell():New(oSection8,"cDescBanc"  ,"SA6",RetTitle("A6_NOME"  ),PesqPict("SA6","A6_NOME"    ),TamSX3("A6_NOME" )[1]   ,/*lPixel*/,)//"Descrição"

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
Local oSec1      := oReport:Section(1)
Local oSec2      := oReport:Section(2)
Local oSec3      := oReport:Section(3)
Local oSec4      := oReport:Section(4)
Local oSec5      := oReport:Section(5)
Local oSec6      := oReport:Section(6)
Local oSec7      := oReport:Section(7)
Local oSec8      := oReport:Section(8)
Local aAreaXX1   := XX1->( GetArea() )
Local aAreaXX2   := XX2->( GetArea() )
Local aNiveis    := {} // Array dos niveis
Local cMascNat   := GetMv("MV_MASCNAT")
Local cEmpBak    := cEmpAnt
Local cFilBak    := cFilAnt
Local cFilter    := RetFiltro()
Local cAgrEmp    := "" // Agrupamento da empresa
Local cAgrFil    := "" // Agrupamento da filial
Local cQuebra    := ""
Local cAgrup     := ""
Local cIndSE1    := ""
Local cNomArq    := ""
Local cIndice    := ""
Local cVend1     := ""
Local cVend2	   := ""
Local cVend3	   := ""
Local cCompVend1 := "" // Usado para comparar mudança de vendedor 1 após SE1->(Skip())
Local cCompVend2 := "" // Usado para comparar mudança de vendedor 2 após SE1->(Skip())
Local cCompVend3 := "" // Usado para comparar mudança de vendedor 3 após SE1->(Skip())
Local cBanco     := ""                
Local lCont      := .T.
Local lPriVez    := .T. // Primeira passagem pelo while
Local lFilVend   := .T.
Local lFilBanc   := .T.
Local nEmpVal    := 0  // Valor total da empresa
Local nEmpSal    := 0  // Saldo total da empresa
Local nFilVal    := 0  // Valor total da empresa
Local nFilSal    := 0  // Saldo total da empresa
Local nTotMasc   := 0  // Tamanho total da mascara
Local nI         := 0
Local nPos       := 0  // Auxiliar
Local nQuebra    := 0
Local nValor     := 0
Local nSaldo     := 0
Local nMoeda     := 0
Local nTotVal    := 0
Local nTotSal    := 0
Local oTH        := TableHash():New("SE1")
Local aArea
Local lVends	   := .T.	//Usado para que os showsets apareçam apenas uma vez
Local lPrint	   := .F.	//Usado para que os agrupamentos não fiquem duplicados
Local cPrint	   := ""  	//Usado para guardar o último agrupamento gerado
Local cCompPrint := ""	//Usado para comparar o último agrupamento gerado
Local lSkip	   := .F.	//Usado para que o "próximo" IF de cFiltro saiba se o Skip é necessário ou não
Local aVendBs    := {}	//Guarda os vendedores da SA1 
Local aVendAux   := {}	//Auxiliar para não alterar o valor de aVendBs
Local aVendRec   := {}	//Guarda os vendedores selecionados pelo cliente no showset
Local cFiltro1   := ""
Local cFiltro2   := ""
Local cFiltro3   := ""
Local nX

If MV_PAR19 == 2 .And. (MV_PAR20 + MV_PAR21 + MV_PAR22) == 3
	SmHelp(2,"Agrupar por:","Você deixou o parâmetro como VENDEDOR mas não definiu quais vendedores seriam agrupados.","O relatório a seguir irá desconsiderar o parâmetro.")
	MV_PAR19 := 1
EndIf

If MV_PAR19 == 1
	cIndice := "E1_FILIAL+"
ElseIf MV_PAR19 == 2
	If MV_PAR20 == 2
		cIndice := "E1_VEND1+"
	EndIf
	If MV_PAR21 == 2 .And. !Empty(cIndice)
		cIndice += "E1_VEND2+"
	ElseIf MV_PAR21 == 2
		cIndice := "E1_VEND2+"
	EndIf
	If MV_PAR22 == 2 .And. !Empty(cIndice)
		cIndice += "E1_VEND3+"
	ElseIf MV_PAR22 == 2
		cIndice := "E1_VEND3+"
	EndIf
ElseIf MV_PAR19 == 3
	cIndice := "E1_FILIAL+E1_BANCO+"
EndIf

If MV_PAR01 == 1
	cIndSE1 := cIndice+"E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE"
ElseIf MV_PAR01 == 2
	cIndSE1 := cIndice+"E1_PESSOA+E1_NUM+E1_PARCELA+E1_TIPO+E1_SERIE"
ElseIf MV_PAR01 == 3
	cIndSE1 := cIndice+"E1_CODCAT+E1_NOME+E1_NUM+E1_TIPO"
ElseIf MV_PAR01 == 4
	cIndSE1 := cIndice+"DTOS(E1_VENCREA)+E1_NOME+E1_NUM+E1_PARCELA"
ElseIf MV_PAR01 == 5
	cIndSE1 := cIndice+"DTOS(E1_EMISSAO)+E1_CODCAT"
EndIf

If MV_PAR13 == 2 //Nao
	oSec3:Cell("cObservacao"):Disable()
EndIf

cNomArq := Left(CriaTrab('',.F.),7) + 'a'

IndRegua("SE1",cNomArq,cIndSE1,,cFilter,STR0053)  //"Selecionando Registros..."
cIndSE1 := RetIndex("SE1")
#IFNDEF TOP
	DbSetIndex(cNomArq + OrdBagExt())
#ENDIF
DbSetOrder(cIndSE1 + 1)

SetRegua(LastRec())
SE1->(DbGoTop())

If MV_PAR19 == 2//Agrupar por Vendedor?
	If MV_PAR20 == 2
		cAgrup     := "SE1->E1_VEND1"
	EndIf
	If MV_PAR21 == 2 .And. !Empty(cAgrup)
		cAgrup     += "+SE1->E1_VEND2"
	ElseIf MV_PAR21 == 2
		cAgrup     := "SE1->E1_VEND2"
	EndIf
	If MV_PAR22 == 2 .And. !Empty(cAgrup)
		cAgrup     += "+SE1->E1_VEND3"
	ElseIf MV_PAR22 == 2
		cAgrup     := "SE1->E1_VEND3"
	EndIf
ElseIf MV_PAR19 == 1
	cAgrup     := "SE1->E1_FILIAL"
ElseIf MV_PAR19 == 3
	cAgrup     := "SE1->E1_BANCO"
EndIf

While SE1->( !Eof() ) .And.  !oReport:Cancel()

    nMoeda := Max(Val(SE1->E1_MOEDA),1)
    
    If MV_PAR07 == 2
       If nMoeda != MV_PAR06
          lCont := .F.
       EndIf
    EndIf
   	
	If lCont

		cQuebra := &cAgrup
		oSec3:Init()

		While SE1->(!EOF()) .And. cQuebra == &cAgrup
			//Filtro de vendedores por showset
			If (MV_PAR20 + MV_PAR21 + MV_PAR22) > 3 .AND. lVends
				lVends := .F.
				aArea := GetArea()
				DbSelectArea("SA1")
				DBSetOrder(1)
				DbGoTop()
				DbSeek(xFilial("SA1") + SPACE(6), .T.)				
				AADD(aVendBs, {SPACE(6), "TÍTULOS SEM VENDEDOR"})
				While !(EOF()) .AND. SA1->A1_FILIAL == xFilial("SA1") 
					If SA1->A1_VEND == "S"
						AADD(aVendBs, {SA1->A1_PESSOA, A1_NOME})
					EndIf
					SA1->(DbSkip())
				EndDo
				
				If MV_PAR20 == 2
					aVendAux := ACLONE(aVendBs)
					aVendRec := ShowSet(aVendAux, { "Codigo", "Nome"}, "Selecione os Vendedores 1", 1) //Mostrar vendedores para seleção 
					For nX := 1 to LEN(aVendRec)
						cFiltro1 += aVendRec[nX][1] + "|"
					Next
					If Empty(cFiltro1) .Or. cFiltro1 == "      |"
						cFiltro1 := SPACE(6)
					EndIf
					aVendAux := {}
					aVendRec := {}
				EndIf
				If MV_PAR21 == 2
					aVendAux := ACLONE(aVendBs)
					aVendRec := ShowSet(aVendAux, { "Codigo", "Nome"}, "Selecione os Vendedores 2", 1)
					For nX := 1 to LEN(aVendRec)
						cFiltro2 += aVendRec[nX][1] + "|"
					Next
					If Empty(cFiltro2) .Or. cFiltro2 == "      |"
						cFiltro2 := SPACE(6)
					EndIf
					aVendAux := {}
					aVendRec := {}
				EndIf
				If MV_PAR22 == 2
					aVendAux := ACLONE(aVendBs)
					aVendRec := ShowSet(aVendAux, { "Codigo", "Nome"}, "Selecione os Vendedores 3", 1)
					For nX := 1 to LEN(aVendRec)
						cFiltro3 += aVendRec[nX][1] + "|"
					Next
					If Empty(cFiltro3) .Or. cFiltro3 == "      |"
						cFiltro3 := SPACE(6)
					EndIf
				EndIf
				RestArea(aArea)
		
			EndIf
			
			lSkip := .T.
			IF !EMPTY(cFiltro1)
				IF !(SE1->E1_VEND1 $ cFiltro1)
					If Empty(cFiltro2+cFiltro3)
						SE1->(DbSkip())
						Loop
					EndIf
				Else
					lSkip := .F.
				EndIf
			Else
				If !(SE1->E1_VEND1 == SPACE(6)) .And. cFiltro1 == SPACE(6)
					SE1->(DbSkip())
					Loop
				EndIf
			EndIf
			
			If !EMPTY(cFiltro2)
				IF !(SE1->E1_VEND2 $ cFiltro2)
					If Empty(cFiltro3)
						SE1->(DbSkip())
						Loop
					EndIf
				Else
					lSkip := .F.
				EndIf
			Else
				If !(SE1->E1_VEND2 == SPACE(6)) .And. cFiltro2 == SPACE(6)
					SE1->(DbSkip())
					Loop
				EndIf
			EndIf
			
			If !EMPTY(cFiltro3)
				IF !(SE1->E1_VEND3 $ cFiltro3) .And. lSkip
					SE1->(DbSkip())
					Loop
				EndIf
			Else
				If !(SE1->E1_VEND3 == SPACE(6)) .And. cFiltro3 == SPACE(6)
					SE1->(DbSkip())
					Loop
				EndIf
			EndIF			
			// *********************************************** //
			SA1->( MsSeek(xFilial("SA1") +SE1->E1_VEND1))
			lFilVend  := IIF(!Empty(oSec7:GetAdvplExp("SA1")),&('SA1->('+oSec7:GetAdvplExp('SA1')+')'),.T.)

			If !lFilVend
				SE1->(DbSkip())
		   		Loop
		   	EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime  Empresa/Filial                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			M1C040Emp(oReport,@cAgrEmp,@cAgrFil,@cVend1,@cVend2,@cVend3)
			
			cCompVend1 := SE1->E1_VEND1
			cCompVend2 := SE1->E1_VEND2
			cCompVend3 := SE1->E1_VEND3
			
			oSec7:Cell("cVend1"	 ):Disable()
			oSec7:Cell("cDescri1" ):Disable()
			oSec7:Cell("cVend2"	 ):Disable()
			oSec7:Cell("cDescri2" ):Disable()
			oSec7:Cell("cVend3"	 ):Disable()
			oSec7:Cell("cDescri3" ):Disable()
			
			If !(cVend1 == cCompVend1 .And. cVend2 == cCompVend2 .And. cVend3 == cCompVend3) .And. MV_PAR19 == 2
				lPrint := .F.
				If !Empty(cFiltro1) .And. !Empty(cFiltro2) .And. !Empty(cFiltro3) //Se todos os cFiltros foram preenchidos == .T.
					If 	cCompVend1 $ cFiltro1 .And. !Empty(cCompVend1)
						oSec7:Cell("cDescri1"):lHeaderVisible:= .F.
						oSec7:Cell("cVend1"	):Enable()
						oSec7:Cell("cDescri1"):Enable()						
						oSec7:Cell("cVend1"	):SetValue(cCompVend1)
						oSec7:Cell("cDescri1"):SetValue(POSICIONE("SA1",1,cCompVend1,"A1_NOME"))
						lPrint := .T.
					EndIf
					If 	cCompVend2 $ cFiltro2 .And. !Empty(cCompVend2)
						oSec7:Cell("cDescri2"):lHeaderVisible:= .F.
						oSec7:Cell("cVend2"	):Enable()
						oSec7:Cell("cDescri2"):Enable()
						oSec7:Cell("cVend2"	):SetValue(cCompVend2)
						oSec7:Cell("cDescri2"):SetValue(POSICIONE("SA1",1,cCompVend2,"A1_NOME"))
						lPrint := .T.
					EndIf
					If 	cCompVend3 $ cFiltro3 .And. !Empty(cCompVend3)
						oSec7:Cell("cDescri3"):lHeaderVisible:= .F.
						oSec7:Cell("cVend3"	):Enable()
						oSec7:Cell("cDescri3"):Enable()
						oSec7:Cell("cVend3"	):SetValue(cCompVend3)
						oSec7:Cell("cDescri3"):SetValue(POSICIONE("SA1",1,cCompVend3,"A1_NOME"))
						lPrint := .T.
					EndIf
				Else //Se um dos cFiltros estiver vazio é feita validação de mudança para cada um dos vendedores
					cPrint := ""
					If 	cCompVend1 $ cFiltro1 .And. !Empty(cCompVend1) .And. (!Empty(cFiltro1) .Or. cFiltro1 == SPACE(6))
						cPrint += "1|"
					EndIf
					If 	cCompVend2 $ cFiltro2 .And. !Empty(cCompVend2) .And. (!Empty(cFiltro2) .Or. cFiltro2 == SPACE(6))
						cPrint += "2|"
					EndIf
					If 	cCompVend3 $ cFiltro3 .And. !Empty(cCompVend3) .And. (!Empty(cFiltro3) .Or. cFiltro3 == SPACE(6))
						cPrint += "3|"
					EndIf
					
					If !(cPrint == cCompPrint) .And. !Empty(cPrint) //Se cPrint mudou e não está vazio
						If "1" $ cPrint
							oSec7:Cell("cDescri1"):lHeaderVisible:= .F.
							oSec7:Cell("cVend1"	):Enable()
							oSec7:Cell("cDescri1"):Enable()
							oSec7:Cell("cVend1"	):SetValue(cCompVend1)
							oSec7:Cell("cDescri1"):SetValue(POSICIONE("SA1",1,cCompVend1,"A1_NOME"))							
							lPrint := .T.
						EndIf
						
						If "2" $ cPrint
							oSec7:Cell("cDescri2"):lHeaderVisible:= .F.
							oSec7:Cell("cVend2"	):Enable()
							oSec7:Cell("cDescri2"):Enable()
							oSec7:Cell("cVend2"	):SetValue(cCompVend2)
							oSec7:Cell("cDescri2"):SetValue(POSICIONE("SA1",1,cCompVend2,"A1_NOME"))	
							lPrint := .T.
						EndIf
					
						If "3" $ cPrint
							oSec7:Cell("cDescri3"):lHeaderVisible:= .F.
							oSec7:Cell("cVend3"	):Enable()
							oSec7:Cell("cDescri3"):Enable()
							oSec7:Cell("cVend3"	):SetValue(cCompVend3)
							oSec7:Cell("cDescri3"):SetValue(POSICIONE("SA1",1,cCompVend3,"A1_NOME"))
							lPrint := .T.
						EndIf
						cCompPrint := cPrint
					EndIf
				EndIf
				
				If lPrint
					oReport:ThinLine()
					oSec7:Init()
					oSec7:PrintLine()
					oSec7:Finish()
					
					cVend1 := cCompVend1
					cVend2 := cCompVend2
					cVend3 := cCompVend3
				EndIf
			EndIf
			
			If MV_PAR19 == 3//Banco
				If cBanco <> SE1->E1_BANCO
					oSec8:Cell("cDescBanc"):lHeaderVisible:= .F.
					oSec8:Init()
					oSec8:Cell("cBanco"    ):SetValue(SE1->E1_BANCO)
					oSec8:Cell("cDescBanc"  ):SetValue(POSICIONE("SA6", 1, SE1->(E1_BANCO+E1_AGENCIA+E1_CONTA), "A6_NOME"))
				
					cBanco := SE1->E1_BANCO
					oSec8:PrintLine()
					oSec8:Finish()
				Else					
					oSec8:Cell("cBanco"    ):SetValue()
					oSec8:Cell("cDescBanc"  ):SetValue()														
				EndIf				
			EndIf			
				
			If mv_par08 == 1
				nPValor  :=  xMoeda(SmTitValor(oTH),nMoeda,MV_PAR06,dDataBase())
				nPSaldo  :=  xMoeda(SmTitSaldo(oTH),nMoeda,MV_PAR06,dDataBase())
			Else
				nPValor  :=  xMoeda(SmTitValor(oTH),nMoeda,MV_PAR06,oTH:Get("VENCREA"))
				nPSaldo  :=  xMoeda(SmTitSaldo(oTH),nMoeda,MV_PAR06,oTH:Get("VENCREA"))
			EndIf
	
			/*If mv_par01 == 3 .and. cMascNat <> "0"
				If lPriVez
					cPCodCat := SE1->E1_CODCAT
					nTotMasc := 0
					For nI := 1 to len(cMascNat)
						nTotMasc += Val(Subs(cMascNat,nI,1))
						aadd(aNiveis,{Subs(SE1->E1_CODCAT,1,nTotMasc),0,0})
					Next nI
					lPriVez := .F.
				EndIf
					
				If cPCodCat <> SE1->E1_CODCAT
					// Imprimo ultimo nivel
					oSec6:Init()
					If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
						oSec6:lEnabled:=.F.
					EndIf
					oSec6:Cell("cTitulo"):SetValue("Total - " + Mascara(aNiveis[nPos,1],cMascNat))
					oSec6:Cell("cTotVal"):SetValue(aNiveis[nPos,2])
					oSec6:Cell("cTotSal"):SetValue(aNiveis[nPos,3])
					oSec6:PrintLine()
					oSec6:Finish()

					aNiveis[len(cMascNat),1] := SE1->E1_CODCAT // ultimo nivel eh completo
					aNiveis[len(cMascNat),2] := 0  
					aNiveis[len(cMascNat),3] := 0  
					nI := nTotMasc - Val(Right(cMascNat,1))
					Do While nI > 0
			   			nPos := ascan(aNiveis, {|x| x[1] = Subs(cPCodCat,1,nI)})
						If Subs(SE1->E1_CODCAT,1,nI) <> Subs(cPCodCat,1,nI)
							oSec6:Init()
							If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
								oSec6:lEnabled:=.F.
							EndIf
							oSec6:Cell("cTitulo"):SetValue("Total - " + Mascara(aNiveis[nPos,1],cMascNat))
							oSec6:Cell("cTotVal"):SetValue(aNiveis[nPos,2])
							oSec6:Cell("cTotSal"):SetValue(aNiveis[nPos,3])
							oSec6:PrintLine()
							oSec6:Finish()
							aNiveis[nPos,1] := Subs(SE1->E1_CODCAT,1,nI)
							aNiveis[nPos,2] := 0
							aNiveis[nPos,3] := 0
						EndIf
						nI := If(nPos>1,Len(aNiveis[nPos-1,1]),0)
					EndDo
					cPCodCat := 	SE1->E1_CODCAT
				EndIf
				For nI := 1 to len(cMascNat)
					aNiveis[nI,2] += nPValor
					aNiveis[nI,3] += nPSaldo
				Next nI				
			EndIf*/
			
			oSec3:PrintLine()//imprime os titulos	
						
			nTFValor += nPValor
			nTFSaldo += nPSaldo
			
			nTEValor += nPValor
			nTESaldo += nPSaldo

			If MV_PAR19 == 2//Agrupar por Vendedor?
				If MV_PAR20 == 2
					cAgrup     := "SE1->E1_VEND1"
				EndIf
				If MV_PAR21 == 2 .And. !Empty(cAgrup)
					cAgrup     += "+SE1->E1_VEND2"
				ElseIf MV_PAR21 == 2
					cAgrup     := "SE1->E1_VEND2"
				EndIf
				If MV_PAR22 == 2 .And. !Empty(cAgrup)
					cAgrup     += "+SE1->E1_VEND3"
				ElseIf MV_PAR22 == 2
					cAgrup     := "SE1->E1_VEND3"
				EndIf
			ElseIf MV_PAR19 == 1
				cAgrup     := "SE1->E1_FILIAL"
			ElseIf MV_PAR19 == 3
				cAgrup     := "SE1->E1_BANCO"
			EndIf
						
			If !Empty(cAgrFil)
				nFilVal += nPValor
				nFilSal += nPSaldo
			EndIf
			
			SE1->(DbSkip())

			If MV_PAR16 == 2 // SIM
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ "Total Filial "              |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(cAgrFil)
					If !Empty(nTFValor) .Or. !Empty(nTFSaldo)
						If SE1->(Eof()) .Or. (cAgrEmp+cAgrFil) <> SE1->E1_FILIAL
							oSec4:Init()
							If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
								oSec4:lEnabled:=.F.
							EndIf
							oSec4:Cell("cTitulo"   ):SetValue(STR0024 + cAgrFil)
							oSec4:PrintLine()
							oSec4:Finish()
							
							nTFValor := 0
							nTFSaldo := 0 
						EndIf
					Endif
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ "Total Empresa "             |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
				If !Empty(cAgrEmp)		
					If (!Empty(nTEValor) .Or. !Empty(nTESaldo))
						If SE1->(Eof()) .Or. (cAgrEmp <> Left(SE1->E1_FILIAL,2))
							oSec5:Init()
							If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
								oSec5:lEnabled:=.F.
							EndIf
							oSec5:Cell("cTitulo"   ):SetValue(STR0025 + cAgrEmp)
							oSec5:PrintLine()
							oSec5:Finish()
							
							nTFValor := 0
							nTFSaldo := 0 
							nTEValor := 0
							nTESaldo := 0 
						EndIf
					EndIf
				EndIf
			EndIf	

		EndDo
		oSec3:Finish()
	EndIf

EndDo

// Imprime ultimos totais dos niveis quando impressao for por natureza

/*If mv_par01 = 3 .and. cMascNat <> "0"
	
	nI := nTotMasc
	Do While nI > 0
		nPos := ascan(aNiveis, {|x| x[1] = Subs(cPCodCat,1,nI)})
		If Subs(SE1->E1_CODCAT,1,nI) <> Subs(cPCodCat,1,nI)
			oSec6:Init()
			If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
				oSec6:lEnabled:=.F.
			EndIf
			oSec6:Cell("cTitulo"):SetValue("Total - " + Mascara(aNiveis[nPos,1],cMascNat))
			oSec6:Cell("cTotVal"):SetValue(aNiveis[nPos,2])
			oSec6:Cell("cTotSal"):SetValue(aNiveis[nPos,3])
			oSec6:PrintLine()
			oSec6:Finish()
			
			aNiveis[nPos,1] := Subs(SE1->E1_CODCAT,1,nI)
			aNiveis[nPos,2] := 0
			aNiveis[nPos,3] := 0
		EndIf
		nI := If(nPos>1,Len(aNiveis[nPos-1,1]),0)
	EndDo
EndIf*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indices de trabalho               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cNomArq + OrdBagExt())
	fErase(cNomArq + OrdBagExt())
EndIf

// Restaura o cEmpAnt e cFilAnt
cEmpAnt 	:= cEmpBak
cFilAnt 	:= cFilBak
cAliasEsp 	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First	

RestArea( aAreaXX2 )
RestArea( aAreaXX1 )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1C040Emp ºAutor ³David Moraes			º Data ³  27/09/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o cabelalho multi-empresa	 							³±±
±±³          ³																	³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M1C040Emp(oReport,cAgrEmp,cAgrFil,cVend1,cVend2,cVend3)
Local oSec1      := oReport:Section(1)
Local cNovaPag   := cAgrEmp

If MV_PAR16 == 2
	If cNovaPag <> Left(SE1->E1_FILIAL,2)
		oReport:EndPage()//Fim da Página
		oReport:SetStartPage(.T.)//Nova Página
		cNovaPag := Left(SE1->E1_FILIAL,2) 
	EndIf
	If cAgrEmp <> Left(SE1->E1_FILIAL,2) .Or. cAgrEmp <> Right(SE1->E1_FILIAL,2)
		oSec1:Init()
		oSec1:Cell("cFilial"):Enable()
		If cAgrEmp <> Left(SE1->E1_FILIAL,2)
			oSec1:Cell("cEmpresa" ):Enable()
			cAgrEmp   := Left(SE1->E1_FILIAL,2)
			cEmpAnt   := cAgrEmp //Altera empresa corrente
			cAgrFil   := ""
			cVend1    := ""
			cVend2    := ""
			cVend3    := ""

			oSec1:Cell("cEmpresa" ):SetValue(cAgrEmp + "-" +Posicione("XX1", 1,Left(SE1->E1_FILIAL,2), "XX1_DESC"))					
		EndIf

		If !Empty(Right(SE1->E1_FILIAL,2))
			If cAgrEmp+cAgrFil <> SE1->E1_FILIAL
				cAgrFil  := Right(SE1->E1_FILIAL,2)	
				cFilAnt  := cEmpAnt+cAgrFil //Altera filial corrente
				cVend1   := ""
				cVend2   := ""
				cVend3   := ""

				DbSelectArea("XX2")
				DbSetOrder(1)
				If DbSeek(SE1->E1_FILIAL)
					oSec1:Cell("cFilial" ):SetValue(cAgrFil + "-" + XX2_DSCFIL)
				EndIf
			Else
				oSec1:Cell("cFilial"):Disable()
			DbSelectArea("SE1")
			EndIf	
		Else
			oSec1:Cell("cFilial"):Disable()			
		EndIf
		oSec1:PrintLine()
		oSec1:Cell("cEmpresa" ):Disable()
		
		oSec1:Finish()
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C040IMP  ³ Autor ³ Edson Maricate        ³ Data ³09.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio de Titulos a Receber                ³±±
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
Function  C040IMP()

Local aAreaXX1   := XX1->( GetArea() )
Local aAreaXX2   := XX2->( GetArea() )
Local aNiveis    := {}// Array dos niveis
Local nLin       := 80             
Local nValor     := 0
Local nSaldo     := 0
Local nMoeda     := 0
Local nTotVal    := 0
Local nTotSal    := 0                 
Local nEmpVal    := 0 // Valor total da empresa
Local nEmpSal    := 0 // Saldo total da empresa
Local nFilVal    := 0 // Valor total da empresa
Local nFilSal    := 0 // Saldo total da empresa
Local nTotMasc   := 0 // Tamanho total da mascara
Local nLinhasNec := 0
Local nI         := 0
Local nPos       := 0 // Auxiliar
Local lCont      := .T.
Local lPriVez    := .T.// Primeira passagem pelo while
Local cFilter    := RetFiltro()
Local cMascNat   := GetMv("MV_MASCNAT")
Local cVend      := ""
Local cAgrEmp    := "" // Agrupamento da empresa
Local cAgrFil    := "" // Agrupamento da filial
Local cEmpBak    := cEmpAnt
Local cFilBak    := cFilAnt
Local cQuebra    := ""
Local cAgrup     := ""
Local cIndSE1    := ""
Local cNomArq    := ""
Local cIndice    := ""
Local oTH        := Tablehash():New("SE1")

//Numero Nome                                      Categoria    Emissao    Vencto.   Vencto.Real             Valor             Saldo  
//XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXXXXXX  99/99/9999 99/99/9999 99/99/9999  99,999,999,999.99 99,999,999,999.99

If MV_PAR19 == 1
	cIndice := "E1_FILIAL+"
ElseIf MV_PAR19 == 2
	cIndice := "E1_FILIAL+E1_VEND1+"
ElseIf MV_PAR19 == 3
	cIndice := "E1_FILIAL+E1_BANCO+"
EndIf

If MV_PAR01 == 1
	cIndSE1 := cIndice+"E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE"
ElseIf MV_PAR01 == 2
	cIndSE1 := cIndice+"E1_PESSOA+E1_NUM+E1_PARCELA+E1_TIPO+E1_SERIE"
ElseIf MV_PAR01 == 3
	cIndSE1 := cIndice+"E1_CODCAT+E1_NOME+E1_NUM+E1_TIPO"
ElseIf MV_PAR01 == 4
	cIndSE1 := cIndice+"DTOS(E1_VENCREA)+E1_NOME+E1_NUM+E1_PARCELA"
ElseIf MV_PAR01 == 5
	cIndSE1 := cIndice+"DTOS(E1_EMISSAO)+E1_CODCAT"
EndIf

cNomArq := Left(CriaTrab('',.F.),7) + 'a'

IndRegua("SE1",cNomArq,cIndSE1,,cFilter,"Selecionando Registros...")  //"Selecionando Registros..."
cIndSE1 := RetIndex("SE1")
#IFNDEF TOP
	DbSetIndex(cNomArq + OrdBagExt())
#ENDIF
DbSetOrder(cIndSE1 + 1)

SetRegua(LastRec())
SE1->(DbGoTop())



If MV_PAR19 == 2//Agrupar por Vendedor?
	cAgrup     := "SE1->E1_VEND1"
ElseIf MV_PAR19 == 1
	cAgrup     := "SE1->E1_FILIAL"
ElseIf MV_PAR19 == 3
	cAgrup     := "SE1->E1_BANCO"
EndIf

nTotVal := 0                      
nTotSal := 0

While ( !Eof() )

	nMoeda := Max(Val(SE1->E1_MOEDA),1)
    
    If MV_PAR07 == 2
       If nMoeda != MV_PAR06
          lCont := .F.
       EndIf
    EndIf
   
	If lCont
		IncLinha(@nLin, 0)

		cQuebra := &cAgrup
	
		While SE1->(!EOF()) .And. cQuebra == &cAgrup 
			//Multiplas empresas	                  
			If MV_PAR16 == 2 // SIM
		                            					
				If !Empty(cAgrEmp)
					If SE1->(!Eof()) .And. (cAgrEmp <> Left(SE1->E1_FILIAL,2))
						nLin := 1000 //Forçar cabeçalho
						IncLinha(@nLin)
					EndIf
				EndIf
			
				If cAgrEmp <> Left(SE1->E1_FILIAL,2)
					cAgrEmp   := Left(SE1->E1_FILIAL,2)
					cEmpAnt   := cAgrEmp //Altera empresa corrente
					cAliasEsp := GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First 
					nEmpVal   := 0
					nEmpSal	  := 0
					cAgrFil	  := ""
	
					@ nLin,001 PSay STR0026 + cAgrEmp + "-" + Posicione("XX1", 1, Left(SE1->E1_FILIAL,2), "XX1_DESC")
					IncLinha(@nLin)
				EndIf
				
				If !Empty(Right(SE1->E1_FILIAL,2))
					If cAgrEmp+cAgrFil <> SE1->E1_FILIAL	
						cAgrFil := Right(SE1->E1_FILIAL,2)
						cFilAnt := cEmpAnt+cAgrFil //Altera filial corrente 
						nFilVal := 0
						nFilSal := 0
						DbSelectArea("XX2")
						DbSetOrder(1)
						
						If DbSeek(SE1->E1_FILIAL)
							@ nLin,004 PSay STR0027 + cAgrFil + "-" + XX2_DSCFIL
						EndIf
						IncLinha(@nLin)
					EndIf
					DbSelectArea("SE1")
				EndIf			
			EndIf

			If MV_PAR19 == 2//Vendedor
				If cVend <> SE1->E1_VEND1
					IncLinha(@nLin)
					@ nLin,001 PSay STR0054 + SE1->E1_VEND1 +Space(2)+ POSICIONE("SA1",1,SE1->E1_VEND1,"A1_NOME")//Vendedor
					IncLinha(@nLin,2)
					cVend := SE1->E1_VEND1
				EndIf
			EndIf
			
			If MV_PAR19 == 3//Banco
				If cVend <> SE1->E1_BANCO
					IncLinha(@nLin)
					@ nLin,001 PSay STR0055 + SE1->E1_BANCO +Space(2)+ POSICIONE("SA6", 1, SE1->(E1_BANCO+E1_AGENCIA+E1_CONTA), "A6_NOME")//Vendedor
					IncLinha(@nLin,2)
					cVend := SE1->E1_BANCO
				EndIf
			EndIf

			If mv_par08 == 1
				nValor  :=  xMoeda(SmTitValor(oTH),nMoeda,MV_PAR06,dDataBase())
				nSaldo  :=  xMoeda(SmTitSaldo(oTh),nMoeda,MV_PAR06,dDataBase())
			Else
				nValor  :=  xMoeda(SmTitValor(oTH),nMoeda,MV_PAR06,oTH:Get("VENCREA"))
				nSaldo  :=  xMoeda(SmTitSaldo(oTH),nMoeda,MV_PAR06,oTH:Get("VENCREA"))
			EndIf
		
			/*If mv_par01 == 3 .and. cMascNat <> "0"
				If lPriVez
					cCodAnt := 	SE1->E1_CODCAT
					nTotMasc := 0
					For nI := 1 to len(cMascNat)
						nTotMasc += Val(Subs(cMascNat,nI,1))
						aadd(aNiveis,{Subs(SE1->E1_CODCAT,1,nTotMasc),0,0})
					Next nI
					lPriVez := .F.
				EndIf
	
				If cCodAnt <> SE1->E1_CODCAT
					// Imprimo ultimo nivel
					@ nlin, 001 PSay "Total - " + Mascara(aNiveis[len(cMascNat),1],cMascNat)
					@ nlin, 135 PSay Transform(aNiveis[len(cMascNat),2],"@E 99,999,999,999.99")
					@ nlin, 158 PSay Transform(aNiveis[len(cMascNat),3],"@E 99,999,999,999.99")
					IncLinha(@nLin, 2)
					aNiveis[len(cMascNat),1] := SE1->E1_CODCAT // ultimo nivel eh completo
					aNiveis[len(cMascNat),2] := 0  
					aNiveis[len(cMascNat),3] := 0  
					nI := nTotMasc - Val(Right(cMascNat,1))
					Do While nI > 0
			   			nPos := ascan(aNiveis, {|x| x[1] = Subs(cCodAnt,1,nI)})
						If Subs(SE1->E1_CODCAT,1,nI) <> Subs(cCodAnt,1,nI)
							@ nLin, 001 PSay "Total - " + Mascara(aNiveis[nPos,1],cMascNat)
							@ nLin, 135 PSay Transform(aNiveis[nPos,2],"@E 99,999,999,999.99")
							@ nLin, 158 PSay Transform(aNiveis[nPos,3],"@E 99,999,999,999.99")
							aNiveis[nPos,1] := Subs(SE1->E1_CODCAT,1,nI)
							aNiveis[nPos,2] := 0
							aNiveis[nPos,3] := 0
							IncLinha(@nLin, 2)
						EndIf
						nI := If(nPos>1,Len(aNiveis[nPos-1,1]),0)
					EndDo
					cCodAnt := 	SE1->E1_CODCAT
				EndIf
				For nI := 1 to len(cMascNat)
					aNiveis[nI,2] += nValor
					aNiveis[nI,3] += nSaldo
				Next nI
			EndIf*/
				
			@ nLin,001 PSay SE1->E1_NUM
			@ nLin,014 PSay SE1->E1_PARCELA
			@ nLin,019 PSay SE1->E1_TIPO
			@ nLin,026 PSay SE1->E1_NOME
			@ nLin,071 PSay Mascara(SE1->E1_CODCAT,cMascNat)
			@ nLin,096 PSay SE1->E1_EMISSAO
			@ nLin,109 PSay SE1->E1_VENCTO
			@ nLin,122 PSay SE1->E1_VENCREA
			@ nLin,135 PSay Transform(nValor,"@E 99,999,999,999.99")
			@ nLin,158 PSay Transform(nSaldo,"@E 99,999,999,999.99")
			@ nLin,181 PSay SE1->E1_FILORIG
			
			nTotVal += nValor
			nTotSal += nSaldo                                       
	
			nEmpVal += nValor
			nEmpSal += nSaldo
			
			If !Empty(cAgrFil)
				nFilVal += nValor
				nFilSal += nSaldo
			EndIf
			
			If MV_PAR19 == 2//Agrupar por Vendedor?
				cAgrup     := "SE1->E1_VEND1"
			ElseIf MV_PAR19 == 1
				cAgrup     := "SE1->E1_FILIAL"
			ElseIf MV_PAR19 == 3
				cAgrup     := "SE1->E1_BANCO"
			EndIf
		
			IncLinha(@nLin)
			
			If MV_PAR13 == 1 .and. SE1->( FieldPos('E1_OBSERV')) > 0	//Sim
				PrintObs(@nLin)			
			EndIf
							
			SE1->(DbSkip())
			
			If MV_PAR16 == 2 // SIM
			
				If !Empty(cAgrFil)
					If !Empty(nFilVal) .Or. !Empty(nFilSal)
						If SE1->(Eof()) .Or. (cAgrEmp+cAgrFil) <> SE1->E1_FILIAL 
							@ nLin,004 PSay STR0024 + cAgrFil 
							@ nLin,135 PSay Transform(nFilVal,"@E 99,999,999,999.99")
							@ nLin,158 PSay Transform(nFilSal,"@E 99,999,999,999.99")
							IncLinha(@nLin, 2)
							nFilVal := 0
							nFilSal := 0
						EndIf
					EndIf
				EndIf
					
				If (!Empty(nEmpVal) .Or. !Empty(nEmpSal))
					If SE1->(Eof()) .Or. (cAgrEmp <> Left(SE1->E1_FILIAL,2))
						@ nLin,001 PSay STR0025 + cAgrEmp
						@ nLin,135 PSay Transform(nEmpVal,"@E 99,999,999,999.99")
						@ nLin,158 PSay Transform(nEmpSal,"@E 99,999,999,999.99")
						IncLinha(@nLin)
						nEmpVal := 0
						nEmpSal := 0 
					EndIf
				EndIf	
			EndIf		
		EndDo
	EndIf	


EndDo

// Imprime ultimos totais dos niveis quando impressao for por natureza

/*If mv_par01 = 3 .and. cMascNat <> "0"
	
	nI := nTotMasc
	Do While nI > 0
		nPos := ascan(aNiveis, {|x| x[1] = Subs(cCodAnt,1,nI)})
		If Subs(SE1->E1_CODCAT,1,nI) <> Subs(cCodAnt,1,nI)
			@ nLin, 001 PSay "Total - " + Mascara(aNiveis[nPos,1],cMascNat)
			@ nLin, 135 PSay Transform(aNiveis[nPos,2],"@E 99,999,999,999.99")
			@ nLin, 158 PSay Transform(aNiveis[nPos,3],"@E 99,999,999,999.99")
			aNiveis[nPos,1] := Subs(SE1->E1_CODCAT,1,nI)
			aNiveis[nPos,2] := 0
			aNiveis[nPos,3] := 0
			IncLinha(@nLin,2)
		EndIf
		nI := If(nPos>1,Len(aNiveis[nPos-1,1]),0)
	EndDo
EndIf*/


IncLinha(@nLin)
@ nLin,001 PSay STR0022 // "Total Geral....."
@ nLin,135 PSay Transform(nTotVal,"@E 99,999,999,999.99")
@ nLin,158 PSay Transform(nTotSal,"@E 99,999,999,999.99")

Roda()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indices de trabalho               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cNomArq + OrdBagExt())
	fErase(cNomArq + OrdBagExt())
EndIf

// Restaura o cEmpAnt e cFilAnt
cEmpAnt 	:= cEmpBak
cFilAnt 	:= cFilBak
cAliasEsp 	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First	

RestArea( aAreaXX2 )
RestArea( aAreaXX1 )

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PrintObs ³ Autor ³ Wilson Jorge Tedokon  ³ Data ³10.11.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime a observacao                                       ³±±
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
Static Function PrintObs(nLin)			
Local aObs       := {}
Local aObsPrint  := {}
Local nI         := 0
Local nIni       := 0
Local nFim       := 0
Local nTam       := 0
 
If !Empty(SE1->E1_OBSERV)

	If CRLF $ SE1->E1_OBSERV
		aObs := StrtoKArr(SE1->E1_OBSERV, CRLF)
	Else
		aAdd(aObs, SE1->E1_OBSERV)
	EndIf
	
	For nI := 1 to Len(aObs)
		If Len(aObs[nI]) <= 210
			aAdd(aObsPrint, aObs[nI])
		Else
			nIni := 1
			nFim := 210
			nTam := 210

			While nIni <> nFim   
			    If ' ' $ SubStr(aObs[nI],nIni, nFim)
					If SubStr(aObs[nI],nFim, 1) == ' '
						nTam := nFim - nIni
						aAdd(aObsPrint, SubStr(aObs[nI], nIni, nTam))
						
						If Len(aObs[nI]) > nFim
							nIni := nFim
							nFim += 210
							
							If Len(aObs[nI]) < nFim
							
								nTam := Len(aObs[nI]) - nIni
								aAdd(aObsPrint, SubStr(aObs[nI], nIni, nTam))
								
								nIni := nFim	
							EndIf
						Else
							nIni := nFim	
						EndIf
						
					EndIf
	
					If Len(aObs[nI]) > nFim
						nFim--
					EndIf
				Else 
					nTam := nFim + 1 - nIni
					aAdd(aObsPrint, SubStr(aObs[nI], nIni, nTam))

					If Len(aObs[nI]) > nFim
						nIni := nFim
						nFim += 210
						
						If Len(aObs[nI]) < nFim
						
							nTam := Len(aObs[nI]) + 1 - nIni
							aAdd(aObsPrint, SubStr(aObs[nI], nIni, nTam))
							nIni := nFim	
							
						EndIf
					Else
						nIni := nFim	
					EndIf
				EndIf	

			EndDo
			
		EndIf
	Next nI

	For nI := 1 to Len(aObsPrint)
   		@ nLin,001 PSay aObsPrint[nI]
		IncLinha(@nLin)
	Next nI
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RetFiltro ºAutor  ³David Moraes        º Data ³  26/09/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescrição ³Retorna o filtro a ser executado pelo relatorio.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetFiltro()
Local cFilter    := ""

DbSelectArea("SE1")

If MV_PAR16 == 1 // NAO
	cFilter := "SE1->E1_FILIAL == '" + xFilial("SE1") + "' .And. "
Else //SIM
	cFilter := SmFiltrFil(MV_PAR17, MV_PAR18, "SE1")
EndIf
cFilter    +=  " DTOS(E1_EMISSAO)	>= '" + DTOS(MV_PAR02)	+ "' .And. DTOS(E1_EMISSAO)	<= '" + DTOS(MV_PAR03)	+ "' .And."
cFilter    +=  " DTOS(E1_VENCREA)	>= '" + DTOS(MV_PAR04)	+ "' .And. DTOS(E1_VENCREA)	<= '" + DTOS(MV_PAR05)	+ "' .And."
cFilter    +=  " SE1->E1_CODCAT		>= '" + MV_PAR09		+ "' .And. SE1->E1_CODCAT	<= '" + MV_PAR10		+ "' .And."
cFilter    +=  " SE1->E1_FILORIG	>= '" + MV_PAR11		+ "' .And. SE1->E1_FILORIG	<= '" + MV_PAR12		+ "' .And."
cFilter    +=  " SE1->E1_TIPO  		>= '" + MV_PAR14		+ "' .And. SE1->E1_TIPO		<= '" + MV_PAR15		+ "' .And."
//cFilter    +=  " SE1->E1_VEND1		>= '" + MV_PAR20		+ "' .And. SE1->E1_VEND1	<= '" + MV_PAR21		+ "' .And."
cFilter    +=  " SE1->E1_SALDO		>  0 .And. " 
cFilter    +=  " SE1->E1_SERIE     >= '" + MV_PAR26     + "' .And. SE1->E1_SERIE    <= '" + MV_PAR27 + "'" 

If !Empty(MV_PAR23) .And. !Empty(MV_PAR24) .And. !Empty(MV_PAR25) 
	cFilter += " .And. E1_BANCO == '" + MV_PAR23 + "' .And. E1_AGENCIA == '" + MV_PAR24 + "' .And. E1_CONTA == '" + MV_PAR25 + "'"
EndIf

If MV_PAR28 == 1
	cFilter += " .And. SE1->E1_TIPO  < 'A'"
Else
	cFilter += " .And. SE1->E1_TIPO  >= 'A'"
EndIf

Return cFilter
//-------------------------------------------------------------------
/*/{Protheus.doc} IncLinha
Incrementao o contador de linhas do relatório e, se necessário, inicia nova página e inclui cabeçalho

@param nLin Número da linha atual (passar por referência, preferencialmente)
@param nInc Incremento que será feito no nLin. Padrão 1

@return nil
@author Thiago Oliveira Santos
@since 01/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function IncLinha(nLin, nInc)

Default nInc := 1
nLin += nInc
If nLin > 60
	If MV_PAR13 == 1 //Sim
		nLin := Cabec(,STR0020,STR0023,"SM1C040")+1 //"Numero Nome                                      Categoria    Emissao    Vencto.   Vencto.Real             Valor             Saldo" //" Observação"
	Else // No
		nLin := Cabec(,STR0020,"","SM1C040")+1 //"Numero Nome                                      Categoria    Emissao    Vencto.   Vencto.Real             Valor             Saldo"
	EndIf
EndIf

Return nil