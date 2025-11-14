#INCLUDE "PROTHEUS.CH"
#INCLUDE "SM4C230.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM4C230
Relatório de Formação de Preço de Venda
@author Guilherme Spadaccia
@since 15/07/2013
/*/
//-------------------------------------------------------------------
Function SM4C230(oFormer, cCodigo, dData)

If cValToChar(GetMv("MV_TREPORT")) $ "2|3"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef(cCodigo, dData, oFormer)
	oReport:PrintDialog()
Else
	MsgInfo("Relatório disponível apenas na tecnologia TReport")
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportDef
Definição do objeto do relatório personalizável e das seções que serão utilizadas
@author Guilherme Spadaccia
@since 15/07/2013
/*/
//-------------------------------------------------------------------
Static Function ReportDef(cCodigo, dData, oFormer)
Local oReport
Local oSection1
Local oSection2
Local oSection3
Local oSection4
Local oSZA       := GetCmbHash("SZA", "ZA_BASE")
Local oSZB       := GetCmbHash("SZB", "ZB_TIPO")

oReport:= TReport():New("SM4C230",STR0001,, {|oReport| ReportPrint(oReport, oFormer)},STR0001,,,,,.F.)// "Formação de Preço"

oReport:SetPortrait()       //Define a orientação de página do relatório como retrato.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//-------------------------------------------------------------------
// Cabeçalho da Formação do Preço de Venda
//-------------------------------------------------------------------
oSection1:= TRSection():New(oReport,STR0002,{""},)//"Cabeçalho"
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSection1,"cCodigo"    ,"SZ8",STR0003,PesqPict("SZ8","Z8_CODIGO")  ,TamSX3("Z8_CODIGO")[1] ,/*lPixel*/,{|| cCodigo  })//Código
oSection1:Cell("cCodigo" ):SetCellBreak(.T.)
TRCell():New(oSection1,"cData"      ,"SZ8",STR0004,PesqPict("SZ8","Z8_DATA")    ,TamSX3("Z8_DATA")[1]   ,/*lPixel*/,{|| dData    })//Data
oSection1:Cell("cData"   ):SetCellBreak(.T.)
TRCell():New(oSection1,"cStatus"    ,"SZ8",STR0005,PesqPict("SZ8","Z8_STATUS")  ,15                     ,/*lPixel*/,{|| Iif(Empty(cCodigo),GetCmbDsc("SZ8", "Z8_STATUS", "0" ),GetCmbDsc("SZ8", "Z8_STATUS", SZ8->Z8_STATUS )) })//Status
oSection1:Cell("cStatus" ):SetCellBreak(.T.)
TRCell():New(oSection1,"cBase"      ,"SZ8",STR0006,PesqPict("SZ8","Z8_BASE")    ,15                     ,/*lPixel*/,{|| GetCmbDsc("SZ8", "Z8_BASE", oFormer:cBase )     })//Base
oSection1:Cell("cBase"   ):SetCellBreak(.T.)
TRCell():New(oSection1,"cTabela"    ,"SZ8",STR0007,PesqPict("SZ8","Z8_TABELA")  ,40                     ,/*lPixel*/,{|| })//Tabela

//-------------------------------------------------------------------
// Produtos
//-------------------------------------------------------------------
oSection2:= TRSection():New(oReport,STR0019,{""},,,.F.,)//"Produtos"
oSection2:SetTotalInLine(.F.)

TRCell():New(oSection2,"cUF"   		,"SZA",TitleSX3("ZA_ESTADO"), PesqPict("SZA","ZA_ESTADO")	,TamSX3("ZA_ESTADO")[1] ,/*lPixel*/,{|| (oFormer:cItems)->ZA_ESTADO    })//Estado
TRCell():New(oSection2,"cCodProd"   ,"SZA",STR0008,PesqPict("SZA","ZA_PRODUTO") ,TamSX3("ZA_PRODUTO")[1] ,/*lPixel*/,{|| (oFormer:cItems)->ZA_PRODUTO    })//Código do Produto
TRCell():New(oSection2,"cDescricao" ,"SB1",STR0009,PesqPict("SB1","B1_DESCRI")  ,TamSX3("B1_DESCRI")[1]  ,/*lPixel*/,{|| Posicione("SB1",1,(oFormer:cItems)->ZA_PRODUTO,"B1_DESCRI") })//Descrição do Produto
TRCell():New(oSection2,"nPrecoProc" ,"SZA",STR0010,PesqPict("SZA","ZA_PRECO")   ,TamSX3("ZA_PRECO")[1]   ,/*lPixel*/,{|| (oFormer:cItems)->ZA_PRECO      },"RIGHT",,"RIGHT")//Preco Processado
TRCell():New(oSection2,"nPrecoAnt"  ,"SZA",STR0011,PesqPict("SZA","ZA_PRECOAN") ,TamSX3("ZA_PRECOAN")[1] ,/*lPixel*/,{|| (oFormer:cItems)->ZA_PRECOAN    },"RIGHT",,"RIGHT")//Preco Anterior
TRCell():New(oSection2,"cBase"      ,"SZA",STR0012,PesqPict("SZA","ZA_BASE")    ,15                      ,/*lPixel*/,{|| oSZA:Get((oFormer:cItems)->ZA_BASE)       })//Base

//-------------------------------------------------------------------
// Custos Gerais
//-------------------------------------------------------------------
oSection3:= TRSection():New(oReport,STR0018,{""},,,,,,,,,,)//"Custos Gerais"
oSection3:SetTotalInLine(.F.)

TRCell():New(oSection3,"cNome"      ,"SZ9",STR0014,PesqPict("SZ9","Z9_NOME")    ,TamSX3("Z9_NOME")[1]    ,/*lPixel*/,{|| })//Nome
TRCell():New(oSection3,"cTipo"      ,"SZ9",STR0015,PesqPict("SZ9","ZB_TIPO")    ,15                      ,/*lPixel*/,{|| })//Tipo
TRCell():New(oSection3,"nValor"     ,"SZ9",STR0016,PesqPict("SZ9","ZB_VALOR")   ,TamSX3("Z9_VALOR")[1]   ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")//Valor

//-------------------------------------------------------------------
// Custos Específicos
//-------------------------------------------------------------------
oSection4:= TRSection():New(oReport,STR0013,{""},,,,,,,,,,15)//"Custos Específicos"
oSection4:SetTotalInLine(.F.)

TRCell():New(oSection4,"cNome"      ,"SZB",STR0014,PesqPict("SZB","ZB_NOME")    ,TamSX3("ZB_NOME")[1]    ,/*lPixel*/,{|| (oFormer:cItemCosts)->ZB_NOME       })//Nome
TRCell():New(oSection4,"cTipo"      ,"SZB",STR0015,PesqPict("SZB","ZB_TIPO")    ,15                      ,/*lPixel*/,{|| oSZB:Get((oFormer:cItemCosts)->ZB_TIPO)       })//Tipo
TRCell():New(oSection4,"nValor"     ,"SZB",STR0016,PesqPict("SZB","ZB_VALOR")   ,TamSX3("ZB_VALOR")[1]   ,/*lPixel*/,{|| (oFormer:cItemCosts)->ZB_VALOR      },"RIGHT",,"RIGHT")//Valor

Return oReport 

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportPrint
@Imprime o relatório definido pelo usuario de acordo com as
@seções/células criadas na função ReportDef definida acima.
@author Guilherme Spadaccia
@since 16/07/2013
/*/
//-------------------------------------------------------------------
Static Function ReportPrint(oReport,oFormer)
Local oSec1      := oReport:Section(1)
Local oSec2      := oReport:Section(2)
Local oSec3      := oReport:Section(3)
Local oSec4      := oReport:Section(4)
Local cCodForma  := ""
Local cCodCust   := ""
Local cFilt      := oReport:Section(2):GetAdvplExp("SZA")
Local lPLinha    := .F.
Local nI         := 0
Local oSZB       := GetCmbHash("SZB", "ZB_TIPO")

//-------------------------
//Imprime cabeçalho
//-------------------------
If oFormer:cPrcTable != Nil
	oSec1:Cell("cTabela"):SetValue(oFormer:cPrcTable + " - " + Posicione("DA0",1,oFormer:cPrcTable,"DA0_DESCRI"))
EndIf
oSec1:Init()
oSec1:PrintLine()
oSec1:Finish()

//-------------------------
//Imprime custos gerais
//-------------------------
oSec3:Init()
For nI := 1 To Len(oFormer:aDefCosts)
	oSec3:Cell("cNome"):SetValue(oFormer:aDefCosts[nI][2])
	oSec3:Cell("cTipo"):SetValue(oSZB:Get(oFormer:aDefCosts[nI][3]))
	oSec3:Cell("nValor"):SetValue(oFormer:aDefCosts[nI][4])
	
	oSec3:PrintLine()
Next nI
oSec3:Finish()

(oFormer:cItems)->(DbGoTop())
//-------------------------
//Imprime Itens
//-------------------------
oSec2:Init()
While !(oFormer:cItems)->(EOF())
	oSec2:PrintLine()

	If (oFormer:cItemCosts)->(DbSeek((oFormer:cItems)->(ZA_ITEM)))
		cCodCust := (oFormer:cItemCosts)->(ZB_ITEMPRO)
		//----------------------------
		//Imprime custos especificos
		//----------------------------
		oSec4:Init()
		While !(oFormer:cItemCosts)->(EOF()) .And. cCodCust == (oFormer:cItemCosts)->(ZB_ITEMPRO)
			oSec4:PrintLine()
			lPLinha := .T.
			(oFormer:cItemCosts)->(DbSkip())
		EndDo
		If lPLinha
			oReport:SkipLine(1)
			oReport:ThinLine()
			lPLinha := .F.
		EndIf
		oSec4:Finish()
	EndIf
	
	(oFormer:cItems)->(DbSkip())
EndDo
oSec2:Finish()

Return