#Include 'Protheus.ch'
#Include "smlprt.ch"
#Include "SM4C250.ch"
#Include "ISAMQRY.ch"

/*/{Protheus.doc} SM4C250
Relatório de separação de pedido de venda

@author Bruno Akyo Kubagawa
@since 22/05/2014
@version 1.0
/*/

Function SM4C250()
Local aArea      := GetAreas({ "SA1", "SB1", "SC5", "SC6" })
Local cPerg      := "M4C250"

SMPergunte(cPerg)

If IsInCallStack("SM4M010") .And. SC5->(!Eof()) .And. SC5->(!Bof()) .And. !("3" $ SC5->C5_STATUS)
	FAtuSX1(cPerg, "01", SC5->C5_NUM)
	FAtuSX1(cPerg, "02", SC5->C5_NUM)
	FAtuSX1(cPerg, "03", DTOC(SC5->C5_EMISSAO))
	FAtuSX1(cPerg, "04", DTOC(SC5->C5_EMISSAO))
	FAtuSX1(cPerg, "05", SC5->C5_PESSOA)
	FAtuSX1(cPerg, "06", SC5->C5_PESSOA)
EndIf

If Pergunte(cPerg, .T.)
	FiltroSC5()
	oReport:= ReportDef(cPerg)
	oReport:PrintDialog()
EndIf		

RestAreas(aArea)

Return

/*/{Protheus.doc} ReportDef
Definição do objeto do relatório personalizável e das seções que serão utilizadas.

@author Bruno Akyo Kubagawa
@since 22/05/2014
@version 1.0
/*/

Static Function ReportDef(cPerg)
Local oReport
Local oSec1
Local oSec11

oReport:= TReport():New("SM4C250", STR0009, If(.F., Nil, cPerg), {|oReport| ReportPrint(oReport, cPerg)}, STR0009, , , , , .F.) //"Relatório de Separação do Pedido de Venda"

oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.
oReport:lParamPage = .F. // Não imprime os parametros

// Cabeçalho do Pedido
oSec1:= TRSection():New(oReport, "Cabec. Pedido", {"SC5"}, )//"Cabec. Pedido"
oSec1:SetTotalInLine(.F.)
oSec1:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSec1, "cPedido"   , "SC5", STR0011 , PesqPict("SC5", "C5_NUM")       , TamSX3("C5_NUM" )[1]+78  , /*lPixel*/, {|| SC5->C5_NUM            }, "LEFT")//"Pedido de Venda"
TRCell():New(oSec1, "cOrcamento", "SC5", STR0012 , PesqPict("SC5", "C5_NUM")       , TamSX3("C5_NUM" )[1]+84  , /*lPixel*/, {|| SC5->C5_NUM            }, "LEFT")//"Orçamento"
TRCell():New(oSec1, "dEmissao"  , "SC5", STR0013 , PesqPict("SC5", "C5_EMISSAO")   , TamSX3("C5_EMISSAO" )[1] , /*lPixel*/, {|| DToc(SC5->C5_EMISSAO)  }, "LEFT")//"Emissao: "
oSec1:Cell("dEmissao"   ):SetCellBreak(.T.)
TRCell():New(oSec1, "cRazao"    , "SA1", STR0014 , PesqPict("SA1", "A1_NOME")      , TamSX3("A1_NOME"   )[1]  , /*lPixel*/, {||SubStr(POSICIONE("SA1", 1, SC5->C5_PESSOA, "A1_NOME"), 1, 60)}, "LEFT")//"Razao Social"
oSec1:Cell("cRazao"     ):SetCellBreak(.T.)
TRCell():New(oSec1, "cEndereco" , "SA1", STR0015 , PesqPict("SA1", "A1_END	")    , TamSX3("A1_END"     )[1] , /*lPixel*/ , {||SA1->A1_END}   , "LEFT")//"Endereco: "
oSec1:Cell("cEndereco"  ):SetCellBreak(.T.)
TRCell():New(oSec1, "cBairro"   , "SA1", STR0016 , PesqPict("SA1", "A1_BAIRRO")    , TamSX3("A1_BAIRRO" )[1]  , /*lPixel*/ , {||SA1->A1_BAIRRO}, "LEFT")//"Bairro: "
oSec1:Cell("cBairro"    ):SetCellBreak(.T.)
TRCell():New(oSec1, "cMun"      , "SA1", STR0017 , PesqPict("SA1", "A1_MUN")       , TamSX3("A1_MUN" )[1]+58  , /*lPixel*/ , {||SA1->A1_MUN}   , "LEFT")//"Cidade: "
TRCell():New(oSec1, "cEst"      , "SA1", STR0018 , PesqPict("SA1", "A1_EST")       , TamSX3("A1_EST" )[1]     , /*lPixel*/ , {||SA1->A1_EST}   , "LEFT")//"UF:"
oSec1:Cell("cEst"      ):SetCellBreak(.T.)
TRCell():New(oSec1, "cCep"      , "SA1", STR0019 , PesqPict("SA1", "A1_CEP")       , TamSX3("A1_CEP" )[1]+88  , /*lPixel*/ , {||SA1->A1_CEP}   , "LEFT")//"Cep: "
TRCell():New(oSec1, "cTel"      , "SA1", STR0020 , PesqPict("SA1", "A1_FONE")      , TamSX3("A1_FONE" )[1]    , /*lPixel*/ , {||SA1->A1_FONE}  , "LEFT")//"Telefone: "
oSec1:Cell("cTel"      ):SetCellBreak(.T.)
TRCell():New(oSec1, "cCNPJ"     , "SA1", STR0021 , PesqPict("SA1", "A1_CGC")       , TamSX3("A1_CGC" )[1]+73  , /*lPixel*/ , {||SA1->A1_CGC}   , "LEFT")//"CNPJ"/CPF
TRCell():New(oSec1, "cInscEst"  , "SA1", STR0022 , PesqPict("SA1", "A1_INSCR")     , TamSX3("A1_INSCR" )[1]   , /*lPixel*/ , {||SA1->A1_INSCR} , "LEFT")//"Inscr.Est.: "
oSec1:Cell("cInscEst" ):SetCellBreak(.T.)
TRCell():New(oSec1, "cTransp"   , "SA1", STR0023 , PesqPict("SA1", "A1_NOME")      , TamSX3("A1_NOME" )[1]-15 , /*lPixel*/ , {||SubStr(Posicione("SA1", 1, SC5->C5_TRANSP, "A1_NOME"), 1, 60)}, "LEFT")//"Transportadora:"
TRCell():New(oSec1, "cTpFrete"  , "SC5", STR0024 , PesqPict("SC5", "C5_TPFRETE")   , TamSX3("C5_TPFRETE")[1]+3, /*lPixel*/ , {||Iif(SC5->C5_TPFRETE == "1", "CIF", Iif(SC5->C5_TPFRETE == "2", "FOB", ""))}, "LEFT")//"Tipo Frete:"
oSec1:Cell("cTpFrete"):SetCellBreak(.T.)
TRCell():New(oSec1, "cSituacao", "SC5", STR0025 , PesqPict("SC5", "C5_STATUS")    , TamSX3("C5_STATUS")[1]+10  , /*lPixel*/ , {|| GetCmbDsc("SC5", "C5_STATUS", SC5->C5_STATUS) } , "LEFT")//"Situação do pedido:"

oSec11:= TRSection():New(oSec1, "Itens do Pedido Venda", {"SC6"}, ,, ,, ,)//"Itens do Pedido Venda"
oSec11:SetTotalInLine(.F.) 
oSec11:SetLineStyle(.F.)//Define se imprime as células da seção em linhas
oSec11:SetLineBreak(.T.)

TRCell():New(oSec11, "cEnderec"      , "SC6", STR0032 , PesqPict("SB1", "B1_ENDEREC")       , TamSX3("B1_ENDEREC" )[1]      , /*lPixel*/, {||        }, "LEFT")//"CODIGO"
TRCell():New(oSec11, "cCodigo"       , "SC6", STR0026 , PesqPict("SC6", "C6_CODPROD")       , TamSX3("C6_CODPROD" )[1]      , /*lPixel*/, {||        }, "LEFT")//"CODIGO"
TRCell():New(oSec11, "cDescri"       , "SC6", STR0027 , PesqPict("SC6", "C6_DESCRI")        , TamSX3("C6_DESCRI" )[1]       , /*lPixel*/, {||        }, "LEFT", .T., )//"DESCRICAO"
TRCell():New(oSec11, "cLocal"        , "SC6", STR0033 , PesqPict("SC6", "C6_LOCAL")         , TamSX3("C6_LOCAL" )[1]        , /*lPixel*/, {||        }, "LEFT")//"ARMAZÉM"
TRCell():New(oSec11, "nQtdeFaturavel", "SC6", STR0028 , PesqPict("SC6", "C6_QUANT")         , TamSX3("C6_QUANT" )[1]        , /*lPixel*/, {||        }, "RIGHT", ,"RIGHT")//"Quantidade"
TRCell():New(oSec11, "nQtdeFaltante" , "SC6", STR0029 , PesqPict("SC6", "C6_QUANT")         , TamSX3("C6_QUANT" )[1]        , /*lPixel*/, {||        }, "RIGHT", ,"RIGHT")//"Quantidade"

Return oReport

/*/{Protheus.doc} ReportPrint
Imprime o relatório definido pelo usuário de acordo com as seções criadas na função ReportDef.

@author Bruno Akyo Kubagawa
@since 22/05/2014
@version 1.0
/*/

Static Function ReportPrint(oReport, cPerg)
Local oSec1      := oReport:Section(1)
Local oSec11     := oReport:Section(1):Section(1)
Local aItens     := {}
Local i
Local aSaldos    := {}
Local aTotal     := {}
Local nPos       := 0
Local nQtdFalt   := 0
Local nQtdFatu   := 0
Local nQtdPed    := 0
Local nSalEst    := 0
Local nPed       := 0

Pergunte(cPerg, .F.)

// Ordem
If mv_par08 == 1
	SC5->(DbSetOrder(1)) // C5_FILIAL+C5_NUM
EndIf
SC5->(DbgoTop())
While  !oReport:Cancel() .And. SC5->(!Eof())
	If !(SC5->C5_STATUS $ "16") .Or. Empty(aItens := GetItens(SC5->C5_NUM, @aSaldos))
		SC5->(DbSkip())
		Loop	
	EndIf
	
	nPed++
	
	If nPed > 1
		oReport:SetStartPage(.T.)//Nova Página
	EndIf
	
	oSec1:Init()

	oReport:ThinLine()

	If !EMPTY(SC5->C5_TRANSP)
		oSec1:Cell("cTransp"):Enable()
	Else
		oSec1:Cell("cTransp"):Disable()
	EndIf

	If SC5->C5_STATUS $ '7/8'
		oSec1:Cell("cOrcamento"):Enable()
		oSec1:Cell("cPedido"    ):Disable()
	Else
		oSec1:Cell("cPedido"   ):Enable()
		oSec1:Cell("cOrcamento"):Disable()		 
	EndIf
		
	oSec1:PrintLine()
	
	oReport:SkipLine()
	oReport:ThinLine()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a impressao dos itens do Pedido Venda         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SC6")
	oSec11:Init()
	For i := 1 To Len(aItens)
		SC6->(DbGoto(aItens[i][8]))//Posiciona para personalizações
	
		oSec11:Cell("cCodigo"):SetValue(aItens[i][2])
		oSec11:Cell("cDescri"):SetValue(aItens[i][3])
		oSec11:Cell("cEnderec"):SetValue(aItens[i][4])
		oSec11:Cell("cLocal"):SetValue(aItens[i][7])
		nQtdPed := aItens[i][5] 
	
		If (nPos := aScan(aSaldos, { |X| X[1] == aItens[i][1] })) > 0 
			nSalEst := aSaldos[nPos][2]
			aSaldos[nPos][2] := aSaldos[nPos][2] - nQtdPed 
		EndIf
		
		If nQtdPed <= nSalEst
			nQtdFatu := nQtdPed
			nQtdFalt := 0
		Else
			If nSalEst < 0
				nQtdFatu := 0
				nQtdFalt := nQtdPed
			Else
				nQtdFatu := nSalEst
				nQtdFalt := nQtdPed-nSalEst
			EndIf
		EndIf
		
		If mv_par07 == 1 .Or. mv_par07 == 3 
			oSec11:Cell("nQtdeFaturavel"):SetValue(nQtdFatu)
		Else
			oSec11:Cell("nQtdeFaturavel"):Disable()
		EndIf

		If mv_par07 == 2 .Or. mv_par07 == 3 
			oSec11:Cell("nQtdeFaltante"):SetValue(nQtdFalt)
		Else
			oSec11:Cell("nQtdeFaltante"):Disable()
		EndIf
		
		If (nPos := aScan(aTotal, { |X| X[1] == aItens[i][1] })) == 0
			aAdd(aTotal, {aItens[i][1], aItens[i][4], aItens[i][2], aItens[i][3], nQtdFatu, nQtdFalt, aItens[i][7] })
		Else
			aTotal[nPos][5] += nQtdFatu
			aTotal[nPos][6] += nQtdFalt
		EndIf
		oSec11:PrintLine()
	Next
	oSec11:Finish()
	
	oReport:EndPage()//Fim da Página
		
	SC5->(DbSkip())
EndDo


Return

/*/{Protheus.doc} FiltroSC5
Aplica os filtros na SC5.

@author Bruno Akyo Kubagawa
@since 22/05/2014
@version 1.0
/*/
Static Function FiltroSC5()

Local cFiltro := "C5_FILIAL == ?xFilial('SC5')?"

If !Empty(mv_par03) .Or. !Empty(mv_par04) 
	cFiltro += " .And. DtoS(C5_EMISSAO) >= ?mv_par03? .And. DtoS(C5_EMISSAO) <= ?mv_par04?"
EndIf
If !Empty(mv_par01) .Or. !Empty(mv_par02)
	cFiltro += " .And. C5_NUM >= ?mv_par01? .And. C5_NUM <= ?mv_par02?"
EndIf
ApplyFilter(UnquotTran(cFiltro), "SC5", 4, 1)

Return

/*/{Protheus.doc} GetItens
Retorna um array com os ítens do pedido.

@author Bruno Akyo Kubagawa
@since 22/05/2014
@version 1.0
/*/

Static Function GetItens(cPedido, aQtdSaldo)
Local aRet       := {}
Local nPos
Local nSaldo

SC6->(DbSetOrder(1)) // C6_FILIAL+C6_NUM+C6_ITEM
SC6->(DbSeek(xFilial("SC6")+cPedido))
While SC6->(!Eof()) .And. SC6->C6_FILIAL == xFilial("SC6") .And. SC6->C6_NUM == cPedido 
	If !SC6->C6_QUANT == SC6->C6_QTDFAT
		
		//Se em um mesmo pedido houver mais de um item com o mesmo produto+local+lote devemos aglutinar
		If MV_PAR09 == 2 .And. (nPos := aScan(aRet, { |X| X[1] == SC6->C6_CODPROD+SC6->C6_LOCAL+SC6->C6_LOTE})) > 0
			aRet[nPos][5] := aRet[nPos][5] + SC6->C6_QUANT-SC6->C6_QTDFAT
		Else
			nSaldo := Posicione("SB2", 1, SC6->C6_CODPROD+SC6->C6_LOCAL+SC6->C6_LOTE, "B2_QATU")
			aAdd(aRet, {SC6->C6_CODPROD+SC6->C6_LOCAL+SC6->C6_LOTE, SC6->C6_CODPROD, SC6->C6_DESCRI, Posicione("SB1", 1, SC6->C6_CODPROD, "B1_ENDEREC"), SC6->C6_QUANT-SC6->C6_QTDFAT, nSaldo, SC6->C6_LOCAL, SC6->( Recno() ), SC6->C6_ITEM , SC6->C6_LOTE})
		EndIf
		
		If (nPos := aScan(aQtdSaldo, { |X| X[1] == SC6->C6_CODPROD})) == 0
			aAdd(aQtdSaldo, {SC6->C6_CODPROD+SC6->C6_LOCAL+SC6->C6_LOTE, nSaldo})
		Else
			aRet[Len(aRet)][4] := aQtdSaldo[nPos][2]
		EndIf
		
	EndIf
	SC6->(DbSkip())
EndDo

aSort(aRet, , , {|x,y| x[4]+x[9] < y[4]+y[9] })

Return aRet