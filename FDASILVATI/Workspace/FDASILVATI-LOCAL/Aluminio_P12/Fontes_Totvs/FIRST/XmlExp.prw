#Include 'Protheus.ch'
#Include 'XmlExp.ch'
#include 'ISAMQry.ch'
#include 'sdic.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} XmlExport

Rotina genérica para exportação de XML

@param aPergs, array, Perguntas para filtrar os registros
@param cModel, character, Modelo CSV para geração do XML
@param aHeader, array, Cabeçalho
@param cTable, character, Tabela de origem dos dados
@param cFiltro, character, Condição de filtro
@param nOrder, integer, Ordem a percorrer os registros

@author thiago
@since 15/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function XmlExport(aPergs, aHeader, cTable, cFiltro, nOrder, cPergName, cLayout, aTreat, cIdent, cQuebra, cTitle)
Local oXml
Local nDir
Local nArq
Private aSelecteds

Default cPergName    := FunName()+"_expxml"

//Diretório de destino
aAdd(aPergs,;
{;
	6;
,	STR0005;
,	"";
,	"";
,	"";
,	"";
,	60;
,	.T.;
,	"";
,	"";
,;
,;
,;
,	GETF_RETDIRECTORY;
,	.T.;
})
nDir := Len(aPergs)

//Arqiovp de destino
aAdd(aPergs,;
{;
	1,;
	STR0007,;
	Padr("",200),;
	"",;
	".T.",;
	"",;
	".T.",;
	100,;
	.T.;
})
nArq := Len(aPergs)

If Empty(cLayout)
	aAdd(aPergs,;
	{;
		6;
	,	STR0004;
	,	"";
	,	"";
	,	"";
	,	"";
	,	60;
	,	.T.;
	,	"*.CSV";
	,	"\samples\explayouts";
	,;
	,;
	,;
	,	0;
	})
EndIf

If ShowParams(aPergs, cPergName, cTitle)

	If Empty(cLayout)
		cLayout := aPergs[Len(aPergs)][3]
	EndIf
	Default aTreat := MTypeTreat()
	oXml := XMLGenerator():New(cLayout, aTreat, 104857, cIdent, cQuebra)
	If Empty(oXml:cError)
		aSelecteds := RegSelect(aHeader, cTable, cFiltro, nOrder)
		If aSelecteds != nil .And. Len(aSelecteds) > 0
			oXml:Generate(AddBS(aPergs[nDir,3])+Alltrim(aPergs[nArq][3]))
		EndIf
	EndIf
	If !Empty(oXml:cError)
		VisLog(cTitle, oXml:cError)
	ElseIf aSelecteds != nil .And. Len(aSelecteds) > 0
		MsgInfo(STR0006)
	EndIf
EndIf

Return

/*/{Protheus.doc} RegSelect
	Efetua uma pesquisa e exibe a tela com os registros para que ousuário selecione
@param aHeader, array, Cabeçalho
@param cTable, character, Tabela de origem dos dados
@param cFiltro, character, Condição de filtro
@param nOrder, integer, Ordem a percorrer os registros
@param cTitle, character, Título da janela a exibir

@author thiago
@since 15/06/2013
@version 1.0
/*/
Static Function RegSelect(aHeader, cTable, cFiltro, nOrder, cTitle)
Local aRegs      := GetList(aHeader, cTable, cFiltro, nOrder)
Local aRet

Default cTitle := STR0003

IF Len(aRegs) > 0
	aRet := ShowSet(aRegs, aHeader, cTitle, .T.)
Else
	aRet := {}
	HELP(2,"FILTRO",STR0001,STR0002)
EndIf

Return aRet

Static Function GetList(aHeader, cTable, cFiltro, nOrder)
Local aRet       :={}
Local nCount     := 0
Local aCampos    := {}
Local nI

Default nOrder := 0

For nI := 1 To Len(aHeader)
	aAdd(aCampos, {"VALUE", &("{|| "+aHeader[nI][2]+"}") })
Next

aRet := DbAggr({{cTable, cFiltro,, nOrder}}, aCampos,,, @nCount)

Return IIF(nCount == 0, {}, aRet)

Static Function MTypeTreat()
Local aRet := {}

aAdd(aRet, {"N", {|VALUE, SIZE| StrTran(IIF(Len(SIZE) == 0, Any2Str(VALUE), Alltrim(Str(VALUE, SIZE[1], SIZE[2]))),".",",")} })
aAdd(aRet, {"D", {|VALUE, SIZE| Transform(VALUE, "@E")} })
aAdd(aRet, {"L", {|VALUE, SIZE| IIF(VALUE, "TRUE", "FALSE")} })
aAdd(aRet, {"C", {|VALUE, SIZE| IIF(Len(SIZE) == 0, VALUE, Left(VALUE, SIZE[1]))} })

Return aRet