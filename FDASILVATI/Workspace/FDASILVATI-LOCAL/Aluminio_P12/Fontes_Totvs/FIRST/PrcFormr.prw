#include 'totvs.ch'
#include 'ISAMQry.ch'
#INCLUDE 'PrcFormr.ch'

static MV_ALIQIRR	//Alíquota padrão de IRRF
static MV_ESTADO	//Estado padrão
static MV_ICMPAD	//ICMS padrão
static MV_TXPIS		//PIS padrão
static MV_TXCOFIN   //COFINs padrão

//-------------------------------------------------------------------
/*/{Protheus.doc} PriceFormer
Classe para formação de preço de vários produtos

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
CLASS PriceFormer

DATA cBase
DATA cTES
DATA cMarkOK
DATA cPrcTable
DATA nPrecision
DATA aEstados
DATA aCalcImps
DATA aResCosts //Coloque aqui todos os nomes de custos reservados do Sistema
DATA aDefCosts
DATA aItems
DATA oItems
DATA cItems
DATA aItemCosts
DATA oItemCosts
DATA cItemCosts
DATA aErrors

METHOD New(cTES, cEstados, aCalcImps, cMarkOK, nPrecision) CONSTRUCTOR
METHOD AddProd(cProd)
METHOD HasLog()
METHOD GetLog(nIndex)
METHOD setDefCost(aDefCosts, cBase)
METHOD setItCosts(aItCosts, cBase)
METHOD getItCosts()
METHOD Load(cCode, cBase, cTabela)
METHOD CurrentID(cAlias)
METHOD SetPrcTab(cPrcTable)
METHOD Process(nRecAliqs)
METHOD ProcessLin(nRecAliqs)
METHOD CalcBase(nRecAliqs)
METHOD Save()
METHOD Apply(cTabela, lInclui, cOutput)
METHOD GetCost(cCost, lPercent)
METHOD PercBase()
METHOD Finish()

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New
Construtor

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD New(cTES, cEstados, aCalcImps, cMarkOK, nPrecision) CLASS PriceFormer
Default aCalcImps := {}
Default cMarkOK := ""
Default nPrecision := 2
//Obtenção de valores de Parâmetros para uso posterior
MV_ALIQIRR := GetMV("MV_ALIQIRR")
MV_ESTADO  := GetMV("MV_ESTADO")
MV_ICMPAD  := GetMV("MV_ICMPAD")
MV_TXPIS   := GetMV("MV_TXPIS")
MV_TXCOFIN := GetMV("MV_TXCOFIN")

self:cTES := cTES
self:aEstados := IIF(Empty(cEstados), {}, StrTokArr(cEstados, ","))
self:aDefCosts := {}
self:aCalcImps := aCalcImps
self:cMarkOK := cMarkOK
self:nPrecision := nPrecision

aPut(@self:aEstados, 1, "  ") //Sempre vai ter UF em branco: padrão

//Preenchendo os custos reservados do sistema
self:aResCosts := { "ICMS", "PIS", "COFINS" }

self:aItems := {;
	{ "ZA_ITEM", "C", TamSX3("ZA_ITEM")[1], 0 } ;
,	{ "ZA_PRODUTO", "C", TamSX3("ZA_PRODUTO")[1], 0 } ;
,	{ "ZA_ESTADO", "C", TamSX3("ZA_ESTADO")[1], 0 } ;
,	{ "ZA_PRECO", "N", TamSX3("ZA_PRECO")[1], TamSX3("ZA_PRECO")[2] } ;
,	{ "ZA_PRECOAN", "N", TamSX3("ZA_PRECOAN")[1], TamSX3("ZA_PRECOAN")[2] } ;
,	{ "ZA_CUSTO", "N", TamSX3("ZA_CUSTO")[1], TamSX3("ZA_CUSTO")[2] } ;
,	{ "ZA_BASE", "C", TamSX3("ZA_BASE")[1], 0 } ;
,	{ "ZA_OK", "C", 2, 0 } ;
}

self:oItems := WorkTable():New(self:aItems, "TRB")
self:oItems:CreateIndex("ZA_PRODUTO+ZA_ESTADO")
self:cItems := self:oItems:cAlias

self:aItemCosts := {;
	{ "ZB_ITEMPRO", "C", TamSX3("ZB_ITEMPRO")[1], 0 };
,	{ "ZB_ITEM", "C", TamSX3("ZB_ITEM")[1], 0 };
,	{ "ZB_NOME", "C", TamSX3("ZB_NOME")[1], 0 };
,	{ "ZB_TIPO", "C", TamSX3("ZB_TIPO")[1], 0 };
,	{ "ZB_VALOR", "N", TamSX3("ZB_VALOR")[1], TamSX3("ZB_VALOR")[2] };
}
self:oItemCosts := WorkTable():New(self:aItemCosts)
self:oItemCosts:CreateIndex("ZB_ITEMPRO+ZB_NOME+ZB_TIPO")
self:cItemCosts := self:oItemCosts:cAlias
self:aErrors := {}

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AddProd
Adiciona um novo produto à tabela de trabalho

@param cProd Código do Produto

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD AddProd(cProd) CLASS PriceFormer
Local nI
Local cLast

dbSelectArea(self:cItems)
For nI := 1 To Len(self:aEstados)
	If !dbSeek(cProd+self:aEstados[nI])
		RecLock(self:cItems, .T.)
		If cLast == nil
			cLast := XSELECT #(ZA_ITEM) ;
						FROM (TAB &(self:cItems) ;
							ORDER -1) TOP 1
			If cLast == nil
				cLast := Padl("0", TamSX3("ZA_ITEM")[1], "0")
			EndIf
		EndIf
		cLast := Soma1(cLast)
		ZA_PRODUTO := cProd
		ZA_ESTADO := self:aEstados[nI]
		ZA_ITEM := cLast
		ZA_BASE := "3"
		ZA_OK := self:cMarkOK
		MsUnlock()
		
		//Após a adição do novo produto, seus valores de preço, custo e impostos básicos são calculados
		self:ProcessLin(1)
		AtuPrcTab(self:cItems, self:cPrcTable)
	EndIf
Next

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} HasLog
Retorna se há algum log de erro disponível

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD HasLog() CLASS PriceFormer

Return Len(self:aErrors) > 0

//-------------------------------------------------------------------
/*/{Protheus.doc} GetLog
Retorna o log de erro, caso exista

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD GetLog(lCurrent) CLASS PriceFormer
Local cRet       := ""
Local nPos

Default lCurrent := .F.
If Len(self:aErrors) > 0
	If lCurrent
		nPos := aScan(self:aErrors, {|aLine| aLine[1] == (self:cItems)->(Recno()) })
		If nPos > 0
			cRet := self:aErrors[nPos][2]
		EndIf
	Else
		cRet := Join(self:aErrors, CRLF, {|aLine| aLine[2] })
	EndIf
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} setDefCost
Atualiza os custos padrão

@param aDefCosts Nova array de paths padrão
@param cBase Base a considerar (1 - custo de reposição, 2 - Último preço de venda)

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD setDefCost(aDefCosts, cBase) CLASS PriceFormer
Local cError     := ""
Local cCodigo    := Replicate("0", TamSX3("Z9_ITEM")[1])
Local aNewCosts  := {}
Local lRet       := .T.
Local nI

Default cBase := self:cBase

If Empty(cError)
	For nI := 1 To Len(aDefCosts)
		If !Empty(aDefCosts[nI][1])
			aAdd(aNewCosts, { cCodigo := soma1(cCodigo), aDefCosts[nI][1], aDefCosts[nI][2], aDefCosts[nI][3] })
		EndIf
	Next
	
	self:aDefCosts := aNewCosts
	self:cBase := cBase
	self:Process()
	lRet := (Len(self:aErrors) == 0)
Else
	SetError(self:aErrors, 0, cError)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} setItCosts
Atualiza os custos padrão

@param aItCosts Nova array de paths padrão
@param cBase Base a considerar (1 - custo de reposição, 2 - Último preço de venda) 

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD setItCosts(aItCosts, cBase) CLASS PriceFormer
Local aAreas     := GetAreas({ self:cItemCosts })
Local aNewCosts  := {}
Local cError     := ""
Local cCodigo    := Replicate("0", TamSX3("ZB_ITEM")[1])
Local nI
Private cItem := (self:cItems)->ZA_ITEM

If Empty(cError)
	For nI := 1 To Len(aItCosts)
		If !Empty(aItCosts[nI][1])
			aAdd(aNewCosts, { cCodigo := soma1(cCodigo), aItCosts[nI][1], aItCosts[nI][2], aItCosts[nI][3] })
		EndIf
	Next
	self:ProcessLin(, aNewCosts, @cError)
Else
	SetError(self:aErrors, (self:cItems)->(Recno()), cError)
EndIf

If Empty(cError)
	//Apaga registros anteriores
	DELETE FROM &self:cItemCosts WHERE &"ZB_ITEMPRO == '"+cItem+"'"
	//Insere os novos
	dbSelectArea(self:cItemCosts)
	For nI := 1 To Len(aNewCosts)
		RecLock(self:cItemCosts, .T.)
		ZB_ITEMPRO := (self:cItems)->ZA_ITEM
		ZB_ITEM := aNewCosts[nI][1]
		ZB_NOME := aNewCosts[nI][2]
		ZB_TIPO := aNewCosts[nI][3]
		ZB_VALOR := aNewCosts[nI][4]
		MSUnLock()
	Next
	
	dbSelectArea(self:cItems)
	RecLock(self:cItems, .F.)
	ZA_BASE := cBase
	MSUnLock()
EndIf

RestAreas(aAreas)
Return Empty(cError)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetItCosts
Retorna um array com as informações de custo do item atual

@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD GetItCosts(lHeader) CLASS PriceFormer
Local nCount
Local aCosts
Local nI

Default lHeader := .F.

Private cpItemPro := (self:cItemS)->ZA_ITEM

aCosts := XSELECT	#(ZB_ITEM);
					,	#(ZB_NOME);
					,	#(ZB_TIPO);
					,	#(ZB_VALOR);
				FROM (TAB &self:cItemCosts ;
						WHERE ZB_ITEMPRO == ?cpItemPro? ;
						ORDER 1) ;
				COUNT TO nCount
If nCount == 0
	aCosts := {}
EndIf

If lHeader
	For nI := 1 To Len(self:aDefCosts)
		If aScan(aCosts, { |aLine| aLine[2] == self:aDefCosts[nI][2] }) == 0
			aAdd(aCosts, self:aDefCosts[nI])
		EndIf
	Next
EndIf

Return aCosts

//-------------------------------------------------------------------
/*/{Protheus.doc} Load
Carrega a formação de preço a partir do código especificado

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Load(cCode, cBase, cTabela) CLASS PriceFormer
Local aCampos    := aClone(self:aItems)
Local nCount

Private cpCode := cCode

self:cBase := cBase
self:cPrcTable := cTabela

//Carregando Custos Padrões
self:aDefCosts := XSELECT	#(Z9_ITEM);
						,	#(Z9_NOME);
						,	#(Z9_TIPO);
						,	#(Z9_VALOR);
					FROM (TAB SZ9 ;
							WHERE Z9_FILIAL == ?xFilial("SZ9")? ;
								.And. Z9_CODIGO == ?cpCode? ;
							ORDER 1) ;
					COUNT TO nCount

If nCount == 0
	self:aDefCosts := {}
EndIf

//Carregando informações de Custos Específicos
Filltable("SZB", self:cItemCosts, self:aItemCosts, self:aItemCosts, 'ZB_FILIAL == ?xFilial("SZB")? .And. ZB_CODIGO == ?cpCode?', .T.)

//Carregando informações de Itens de Processamento
aCampos[Len(aCampos)] := "'"+self:cMarkOk+"'"
Filltable("SZA", self:cItems, self:aItems, aCampos, 'ZA_FILIAL == ?xFilial("SZA")? .And. ZA_CODIGO == ?cpCode?', .T.)	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CurrentID
Retorna uma identificação descritiva para o item atual

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD CurrentID(cAlias) CLASS PriceFormer
Default cAlias := self:cItems

Return (cAlias)->(ZA_ESTADO+" - "+ZA_PRODUTO)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetPrcTab
Modifica a propriedade tabela de preço e atualiza o preço anterior de todos os registros

@param cPrctable Tabela de preço

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD SetPrcTab(cPrcTable) CLASS PriceFormer
Local aAreas := GetAreas({ "DA1", self:cItems })

self:cPrcTable := cPrcTable

dbGoTop()
While (self:cItems)->(!Eof())
	AtuPrcTab(self:cItems, cPrcTable)
	(self:cItems)->(dbSkip())
End

RestAreas(aAreas)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Process
Processa o cálculo de formação de preços para todos os produtos carregados

@param nRecAliqs 0 - Não recalcula nem custo nem alíquotas, 1 - Recalcula custo e alíquotas, 2 - Recalcula apenas custo

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Process(nRecAliqs) CLASS PriceFormer
Local aAreas      := GetAreas({ self:cItems })
Default nRecAliqs := 0

self:aErrors := {}
dbGoTop()
While (self:cItems)->(!Eof())
	self:ProcessLin(nRecAliqs)
	(self:cItems)->(dbSkip())
End

RestAreas(aAreas)
Return Len(self:aErrors) == 0

//-------------------------------------------------------------------
/*/{Protheus.doc} ProcessLin
Processa o cálculo de formação de preços para a linha corrente

@param aDefCosts Novo esquema de custos padrões. Se houver diferença entre o informado e o gerenciado pela classe,
		todos os itens são atualizados desde que os valores padrões não foram modificados
@param nRecAliqs 0 - Não recalcula nem custo nem alíquotas, 1 - Recalcula custo e alíquotas, 2 - Recalcula apenas custo
@param cError Descrição dos erros ocorridos durante a aplicação. Parâmetro de saída

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD ProcessLin(nRecAliqs, aItemCosts, cError) CLASS PriceFormer
Local aArea       := GetArea() 
Local nPerCosts   := 0
Local nFixCosts   := 0
Local nCont       := 0
Local nPreco      := 0
Local lRet        := .T.
Local aErr
Local nI

Default nRecAliqs := 0

//Se solicitado, recalcular alíquotas e custo base
If nRecAliqs > 0
	lRet := self:CalcBase(nRecAliqs)
EndIf

If lRet
	dbSelectArea(self:cItems)
	//Levantar custos específicos
	If aItemCosts == nil
		aItemCosts  := (XSELECT	#(ZB_ITEM);
							,	#(ZB_NOME);
							,	#(ZB_TIPO);
							,	#(ZB_VALOR);
						FROM (TAB &(self:cItemCosts) ;
								WHERE &"ZB_ITEMPRO == ?"+self:cItems+"->ZA_ITEM?" ;
								ORDER 1) ;
						COUNT TO nCont)
	Else
		nCont := Len(aItemCosts)
	EndIf

	If nCont > 0
		
		//Calcula-se os custos específicos
		For nI := 1 To nCont
			If aItemCosts[nI][3] == "2" //Fixo
				nFixCosts += aItemCosts[nI][4]
			Else //Percentual
				nPerCosts += aItemCosts[nI][4]
			EndIf
		Next
	EndIf

	//Calcula-se os custos padrão que não estão nos específicos
	For nI := 1 To Len(self:aDefCosts)
		If nCont == 0 .Or. aScan(aItemCosts, {|aLine| aLine[2] == self:aDefCosts[nI][2] ;
								.And. aLine[3] == self:aDefCosts[nI][3] ;
							}) == 0
			//
			If self:aDefCosts[nI][3] == "2" //Fixo
				nFixCosts += self:aDefCosts[nI][4]
			Else //Percentual
				nPerCosts += self:aDefCosts[nI][4]
			EndIf
		EndIf
	Next

	//Caso o percentual total seja maior ou igual a 100, há uma inconsistência no item.
	//É necessário relatar ao usuário o problema
	If nPerCosts >= 100
		(self:cItems)->(SetError(self:aErrors, Recno(), cError := self:CurrentID()+": "+STR0001+" ("+AllTrim(Str(Round(nPerCosts, 2), 15, 2))+"%)" ))
		lRet := .F.
	Else
		//Caso o item esteja consistente, eliminar qualquer erro relatado para ele
		SetError(self:aErrors, (self:cItems)->(Recno()))
		
		nFixCosts += (self:cItems)->ZA_CUSTO
		RecLock(self:cItems, .F.)
		(self:cItems)->ZA_PRECO := (nPreco := nFixCosts * 100 / (100 - nPerCosts))
		MsUnLock()
	EndIf
EndIf

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CalcBase
Calcula o custo base do produto corrente

@param nRecAliqs Determina o que calcular: 1 - Tudo, 2 - Apenas custo base

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD CalcBase(nRecAliqs) CLASS PriceFormer
Local aAreas     := GetAreas({ self:cItemCosts })
Local cItem      := (self:cItems)->ZA_ITEM
Local cProd      := (self:cItems)->ZA_PRODUTO
Local nCost      := CalcStru(cProd, (self:cItems)->(IIF(Empty(ZA_BASE) .Or. ZA_BASE == "3", self:cBase, ZA_BASE)))
Local cTES       := IIF(Empty(Posicione("SB1", 1, cProd,"B1_TS")), self:cTES, SB1->B1_TS)
Local cEstOri    := MV_ESTADO
Local cEstDest   := iif(Empty((self:cItems)->ZA_ESTADO), cEstOri, (self:cItems)->ZA_ESTADO)
Local aImpostos  := {}
Local aCostValue := 0
Local aIPI       := {0, "1"}
Local lRet       := .T.
Local cLast
Local nI
Default nRecAliqs := 1

If Empty(cTES)
	(self:cItems)->(SetError(self:aErrors, Recno(), self:CurrentID()+" "+STR0002))
	lRet := .F.
EndIf

If lRet
	//Atualiza o Custo
	RecLock(self:cItems, .F.)
	(self:cItems)->ZA_CUSTO := nCost
	MSUnLock()
	
	If nRecAliqs == 1 .And. SF4->(dbSeek(xFilial("SF4")+cTES))
	
	//Calcula as alíquotas de impostos (a princípio, apenas impostos de produtos, não de serviços)
		//IPI
		IF SF4->(F4_IPI == "1")
			aIPI := GetAliqIPI()
			ApuraAliq(aIPI, SF4->F4_BASEIPI)
		EndIf
		//ICMS
		If SF4->(F4_ICM == "1" .And. F4_SITTRIB $ GetTribut()) .And. aScan(self:aCalcImps, "ICMS") > 0
			aCostValue := GetAliqICM(cEstOri, cEstDest)
			ApuraAliq(@aCostValue, SF4->F4_BASEICM, SF4->F4_INCIDE, aIPI)
	
			aAdd(aImpostos, { "ICMS", aCostValue })
		Else
			dbDelFrom({self:cItemCosts, ;
				+"ZB_ITEMPRO == '"+cItem+"'";
				+" .And. ZB_NOME == '"+Padr("ICMS", TamSX3("ZB_NOME")[1])+"'",, 1})
		EndIf
	
		//PIS
		If SF4->(F4_PISCOF $ "13") .And. aScan(self:aCalcImps, "PIS") > 0
			aCostValue := GetAliqPIS()
			ApuraAliq(@aCostValue, SF4->F4_BASEPIS)
	
			aAdd(aImpostos, { "PIS", aCostValue })
		Else
			dbDelFrom({self:cItemCosts, ;
				+"ZB_ITEMPRO == '"+cItem+"'";
				+" .And. ZB_NOME == '"+Padr("PIS", TamSX3("ZB_NOME")[1])+"'",, 1})
		EndIf
	
		//COFINS
		If SF4->(F4_PISCOF $ "23") .And. aScan(self:aCalcImps, "COFINS") > 0
			aCostValue := GetAliqCOF()
			ApuraAliq(@aCostValue, SF4->F4_BASECOF)
	
			aAdd(aImpostos, { "COFINS", aCostValue })
		Else
			dbDelFrom({self:cItemCosts, ;
				+"ZB_ITEMPRO == '"+cItem+"'";
				+" .And. ZB_NOME == '"+Padr("COFINS", TamSX3("ZB_NOME")[1])+"'",, 1})
		EndIf
	
		dbSelectArea(self:cItemCosts)
		For nI := 1 To Len(aImpostos)
			If dbSeek(cItem+aImpostos[nI][1])
				RecLock(self:cItemCosts, .F.)
				cLast := ZB_ITEM
			Else
				If cLast == nil
					cLast := XSELECT #(ZB_ITEM) ;
								FROM (TAB &(self:cItemCosts) ;
									WHERE &"ZB_ITEMPRO == '"+cItem+"'" ;
									ORDER -1) TOP 1
					If cLast == nil
						cLast := Padl("0", TamSX3("ZB_ITEM")[1], "0")
					EndIf
				EndIf
				cLast := Soma1(cLast)
				RecLock(self:cItemCosts, .T.)
				ZB_ITEMPRO := cItem
				ZB_ITEM := cLast
				ZB_NOME := aImpostos[nI][1]
			EndIf
			ZB_VALOR := aImpostos[nI][2][1]
			ZB_TIPO := aImpostos[nI][2][2]
			MsUnLock()
		Next

		If cLast == nil
			cLast := " "
		EndIf
	EndIf
EndIf

RestAreas(aAreas)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CalcStru
Calcula o custo do produto de acordo com a estrutura

@param cProduto Código do produto
@param cBase Base a considerar (1 - custo de reposição, 2 - Último preço de venda)

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CalcStru(cProduto, cBase)
Local aAreas      := GetAreas({ "SB1", "SG1" })
Local nQuantItem := 0
Local nCost      := 0
Local nUniCost   := 0

SG1->( dbSetOrder(1) )
If SG1->( MsSeek(xFilial("SG1")+cProduto) )
	While SG1->( !Eof() .And. G1_CODPROD == cProduto .And. G1_FILIAL == xFilial("SBX") )
		nQuantItem := ExplEstr(1)
		If Round(nQuantItem, 8) >= 0
			nUniCost := CalcStru(SG1->G1_COMP, cBase)
			If SG1->G1_PERCAD > 0
				nUniCost  *= (100 + SG1->G1_PERCAD)/100 // Soma percentual adicional ao custo do produto.
			EndIf
			nUniCost += SG1->G1_CUSTOAD // Soma custo adicional ao custo do produto.
			nCost += (nQuantItem * nUniCost)
		EndIf
		SG1->( dbSkip() )
	End
ElseIf SB1->( MsSeek(xFilial("SB1")+cProduto) )
	nCost := Iif( cBase == "1", SB1->B1_CUSTD, SB1->B1_UPRC)
EndIf

RestAreas(aAreas)
Return nCost

//-------------------------------------------------------------------
/*/{Protheus.doc} Save
Persiste as informações gerenciadas pelo objeto e retorna o código do novo Processamento.
Caso exista um processamento não aplicado, o mesmo será sobrescrito e o código retornado será o dele,
do contrário, um novo processamento é inserido, independente do usuário ter baseado o atual em um
já existente ou não.

@param cCode parâmetro de saída: determina o código com que foi persistido os dados

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Save(cCode) CLASS PriceFormer
Local aAreas     := GetAreas({ "SZ8", "SZ9", "SZA", "SZB", self:cItems, self:cItemCosts })
Local cFiltro    := "Z8_FILIAL = '"+xFilial("SZ8")+"'"
Local lRet       := (Len(self:aErrors) == 0)
Local cItem
Local cItem2
Local lNew
Local nI

If lRet .Or. Len(self:aErrors) == 1 .And. self:aErrors[1][1] == 0
	If (XSELECT #COUNT(.T.) FROM (TAB &self:cItems FOR ZA_OK == self:cMarkOK)) == 0
		SetError(self:aErrors, 0, STR0010)
		lRet := .F.
	Else
		SetError(self:aErrors, 0)
		lRet := .T.
	EndIf
EndIf

If lRet
	//Grava cabeçalho
	dbSelectArea("SZ8")
	dbSetFilter(&("{ || "+cFiltro+"}"), cFiltro)
	dbGoBottom()
	cCode := Z8_CODIGO
	RecLock("SZ8", lNew := (Empty(cCode) .Or. Z8_STATUS == "1")) //Incluir se o último já estiver aplicado, atualizar caso contrário
	If lNew
		Z8_FILIAL := xFilial("SZ8")
		Z8_CODIGO := cCode := IIF(Empty(cCode), Padl(1, Len(Z8_CODIGO), "0"), Soma1(cCode))
		Z8_STATUS := "0"
	EndIf
	Z8_DATA := dDataBase()
	Z8_BASE := self:cBase
	MsUnLock()
	dbClearFilter()
	
	//Grava Custos padrões
	SZ9->(dbSetOrder(1))
	cItem := Padl(0, TamSX3("Z9_ITEM")[1], "0")
	For nI := 1 To Len(self:aDefCosts)
		//Atualiza os registros que existirem com o mesmo código
		cItem := Soma1(cItem)
		If !SZ9->(dbSeek(xFilial("SZ9")+cCode+cItem))
			RecLock("SZ9", .T.)
			SZ9->Z9_FILIAL := xFilial("SZ9")
			SZ9->Z9_CODIGO := cCode
			SZ9->Z9_ITEM := cItem
		Else
			RecLock("SZ9", .F.)
		EndIf
		SZ9->Z9_NOME := self:aDefCosts[nI][2]
		SZ9->Z9_TIPO := self:aDefCosts[nI][3]
		SZ9->Z9_VALOR := self:aDefCosts[nI][4]
		MSUnLock()
	Next
	//Deleta os registros restantes, caso existam
	dbDelFrom({"SZ9", ;
				"Z9_FILIAL == '"+xFilial("SZ9")+"'";
				+" .And. Z9_CODIGO == '"+cCode+"'";
				+" .And. Z9_ITEM > '"+cItem+"'",, 1})

	//Grava Itens
	SZA->(dbSetOrder(1))
	cItem := Padl(0, TamSX3("ZA_ITEM")[1], "0")
	dbSelectArea(self:cItems)
	dbGoTop()
	While (self:cItems)->(!Eof())
		If (self:cItems)->ZA_OK == self:cMarkOK
			cItem := (self:cItems)->ZA_ITEM //Soma1(cItem)
			If !SZA->(dbSeek(xFilial("SZA")+cCode+cItem))
				RecLock("SZA", .T.)
				SZA->ZA_FILIAL := xFilial("SZA")
				SZA->ZA_CODIGO := cCode
				SZA->ZA_ITEM := cItem
			Else
				RecLock("SZA", .F.)
			EndIf
			For nI := 2 To Len(self:aItems) //Apenas o item não atualiza, porque ele é recalculado
				If FieldPos(self:aItems[nI][1]) > 0
					SZA->(&(self:aItems[nI][1])) := (self:cItems)->(&(self:aItems[nI][1]))
				EndIf
			Next
			MSUnlock()
			
			//Grava custo´s específicos de Itens
			cItem2 := Padl(0, TamSX3("ZB_ITEM")[1], "0")
			If self:oItemCosts:Filter("ZB_ITEMPRO == '"+cItem+"'")
				While (self:cItemCosts)->(!Eof())
					cItem2 := Soma1(cItem2)
					If !SZB->(dbSeek(xFilial("SZB")+cCode+cItem+cItem2))
						RecLock("SZB", .T.)
						SZB->ZB_FILIAL := xFilial("SZB")
						SZB->ZB_CODIGO := cCode
						SZB->ZB_ITEMPRO := cItem
						SZB->ZB_ITEM := cItem2
					Else
						RecLock("SZB", .F.)
					EndIf
					For nI := 3 To Len(self:aItemCosts) //Apenas os itempro e item não atualiza, porque ele é recalculado
						If FieldPos(self:aItemCosts[nI][1]) > 0
							SZB->(&(self:aItemCosts[nI][1])) := (self:cItemCosts)->(&(self:aItemCosts[nI][1]))
						EndIf
					Next
					(self:cItemCosts)->(dbSkip())
				End
			EndIf
			self:oItemCosts:ClearFilter()
			//Deleta os registros restantes, caso existam
			dbDelFrom({"SZB", ;
						"ZB_FILIAL == '"+xFilial("SZB")+"'";
						+" .And. ZB_CODIGO == '"+cCode+"'";
						+" .And. ZB_ITEMPRO == '"+cItem+"'";
						+" .And. ZB_ITEM > '"+cItem2+"'",, 1})
		EndIf
		(self:cItems)->(dbSkip())
	End
	//Deleta os registros restantes, caso existam
	dbDelFrom({"SZA", ;
				"ZA_FILIAL == '"+xFilial("SZA")+"'";
				+" .And. ZA_CODIGO == '"+cCode+"'";
				+" .And. ZA_ITEM > '"+cItem+"'",, 1})
EndIf

RestAreas(aAreas)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Save
Aplica o processamento gerenciado à tabela de preço informada. Antes
de ser aplicado, o processamento sempre é salvo. Um processamento com
alguma inconsistência não poderá ser salvo e nem aplicado!!  

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Apply(cTabela, lInclui, aOutput) CLASS PriceFormer
Local cCode      := ""
Local lRet       := self:Save(@cCode)
Local nPreco
Local cCodigo
Local aRecno
Local cFiltro
Local cWhere
Local cWhere2
Local nCount

Default cTabela := self:cPrcTable
self:cPrcTable := cTabela
aOutput := {"", ""}

Private cpTabela := cTabela

Default lInclui := .F.

//Checa se foi informada tabela
If lRet .And. !(lRet := !Empty(ctabela))
	SetError(self:aErrors, 0, STR0003)
EndIf

//Checa se a tabela existe
If lRet .And. !(lRet := DA0->(dbSeek(xFilial("DA0")+cTabela)))
	SetError(self:aErrors, 0, STR0004+cTabela)
EndIf

If lRet
	//Aqui ficará a rotina para aplicação do processamento na tabela de preço
	DA1->(dbSetOrder(1))
	dbSelectArea("SZA")
	cFiltro := "ZA_FILIAL == '"+xFilial("SZA")+"' .And. ZA_CODIGO == '"+cCode+"'"
	dbSetFilter(&("{ || "+cFiltro+"}"), cFiltro)
	dbGoTop()
	While SZA->(!Eof())
		nPreco := ROUND(SZA->ZA_PRECO, self:nPrecision) //Aplicar precisão para demais validações
		If nPreco == 0
			aOutput[2] += self:CurrentID("SZA")+" "+STR0005+CRLF
		ElseIf cpTabela $ "001|002|003"
			If Empty(SZA->ZA_ESTADO)
				cWhere := "B1_FILIAL == '"+xFilial('SB1')+"' .And. B1_CODPROD == '"+SZA->ZA_PRODUTO+"'"
				//Tenta atualizar
				UPDATE SB1 SET (&("B1_PRV"+Right(cpTabela,1))) ;
						VALUES (nPreco) ;
						WHERE &cWhere ;
						ORDER 1 ;
						COUNT TO nCount
				If nCount > 0
					aOutput[1] += self:CurrentID("SZA")+" "+STR0006+CRLF
				Else
					aOutput[2] += self:CurrentID("SZA")+" "+STR0007+CRLF
				EndIf
			Else
				aOutput[2] += self:CurrentID("SZA")+" "+STR0008+CRLF
			EndIf
		Else
			cWhere := "DA1_FILIAL == '"+xFilial('DA1')+"' .And. DA1_CODTAB == '"+cpTabela+"'"
			cWhere2 := cWhere+" .And. DA1_CODPRO == '"+SZA->ZA_PRODUTO+"' .And. DA1_ESTADO == '"+SZA->ZA_ESTADO+"'"
			aRecno := XSELECT #(Recno()) FROM (TAB DA1 WHERE &cWhere2) COUNT TO nCount
			
			If nCount == 1
				DA1->(dbGoTo(aRecno[1]))
				RecLock("DA1", .F.)
				DA1->DA1_PRCVEN := nPreco
				MSUnlock()
				aOutput[1] += self:CurrentID("SZA")+" "+STR0006+CRLF
			ElseIf nCount > 1
				aOutput[2] += self:CurrentID("SZA")+" "+STR0009+CRLF
			Else
				If lInclui
					//Retorna o último código
					cCodigo := XSELECT #(DA1_ITEM) FROM (TAB DA1 WHERE &cWhere ORDER -1) TOP 1
					//Caso não exista nenhum código cadastrado, ele iniciará com '0001'
					If cCodigo == nil
						cCodigo := Padl(1, Len(DA1->DA1_ITEM), "0")
					EndIf
					INSERT INTO DA1 (DA1_FILIAL, DA1_CODTAB, DA1_CODPRO, DA1_ITEM, DA1_ESTADO, DA1_PRCVEN, DA1_QTDLOT) ;
						VALUES (xFilial('DA1'), cpTabela, SZA->ZA_PRODUTO, cCodigo, SZA->ZA_ESTADO, nPreco, 999999.99)
					aOutput[1] += self:CurrentID("SZA")+" "+STR0011+CRLF
				Else
					aOutput[2] += self:CurrentID("SZA")+" "+STR0007+CRLF
				EndIf
			EndIf
		EndIf
		SZA->(dbSkip())
	End
	//Atualiza status na SZ8
	UPDATE SZ8 SET (Z8_TABELA, Z8_STATUS) VALUES (cTabela, "1") ;
				WHERE &"Z8_FILIAL == '"+xFilial("SZ8")+"' .And. Z8_CODIGO == '"+cCode+"'" ;
				ORDER 1 ;
				COUNT TO nCount
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Finish
Finaliza a execução do objeto

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Finish() CLASS PriceFormer

aSize(self:aDefCosts, 0)
self:oItems:Close()
self:oItemCosts:Close()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetCost
Retorna o valor do custo solicitado para o registro posicionado de Itens de processamento 

@param cCost Nome do custo a retornar
@param lPercent Determina se é para retornar o percentual do custo ou o seu valor

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD GetCost(cCost, lPercent) CLASS PriceFormer
Local nCount      := 0
Local aCost
Local nRet
//Seguir regra de cálculo descrita na especificação
Private cpCost := cCost
Private cpItem := (self:cItems)->ZA_ITEM

Default lPercent := .F.
dbSelectArea(self:cItems)
aCost := XSELECT #(ZB_TIPO), #(ZB_VALOR) ;
			FROM (TAB &(self:cItemCosts) ;
				WHERE ZB_ITEMPRO == ?cpItem? ;
					.And. ZB_NOME == ?Padr(cpCost, TamSX3("ZB_NOME")[1])? ;
					) TOP 1 COUNT TO nCount

If nCount == 0
	aCost := XSELECT #(pTab1[3]), #(pTab1[4]) ;
			FROM (ARR self:aDefCosts FOR Alltrim(pTab1[2]) == Alltrim(cpCost)) TOP 1 COUNT TO nCount
EndIf


If nCount > 0
	//Igualdade abaixo equivale a:
	//Se foi solicitado percentual, e o tipo for percentual
	//OU se não foi solicitado percentual e o tipo não é percentual
	If lPercent == (aCost[1] != "2")
		nRet := aCost[2]
	ElseIf aCost[1] == "2" //Só cairá aqui se foi pedido percentual e o item for pauta
		nRet := Round(aCost[2] * 100 / (self:cItems)->ZA_PRECO, 5) 
	Else //Só cairá aqui se foi pedido valor e o item for percentual
		nRet := (self:cItems)->ZA_PRECO * aCost[2] / 100
	EndIf
EndIf

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} PercBase
Retorna o percentual equivalente ao custo base do item atual 

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD PercBase() CLASS PriceFormer
Return (self:cItems)->(ZA_CUSTO * 100 / ZA_PRECO)

//-------------------------------------------------------------------
/*/{Protheus.doc} FillTable
Método para preenchimento de uma arquivo de trabalho a partir de uma consulta a uma tabela do Sistema

@param cTab Nome da tabela a ser consultada
@param cTabDest Tabela de destino
@param aStru Estrutura de campos do temporário.
@param aCampos Campos a obter
@param cWhere Filtro para a pesquisa
@param lZap Determina se deve ser executado ZAP ou não no destino

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Filltable(cTab, cTabDest, aStru, aCampos, cWhere, lZap)
Local aSelect := {}
Local cCampo
Local nI

Default lZap := .F.

dbSelectArea(cTabDest)
If lZap
	ZAP
Endif

//Montando campos para o ISAMQry
For nI := 1 To Len(aCampos)
	cCampo := aCampos[nI]
	If valType(cCampo) == "A"
		cCampo := cCampo[1]
	EndIf
	aAdd(aSelect, { "VALUE", &("{|| "+cCampo+"}") }) 
Next

//Chamada de dbAggr, que executará a Query
dbAggr({ {cTab, cWhere,, 1} }, aSelect,, {|aLine| FillLine(aLine, cTabDest, aStru) })

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FillLine
Método para prenchimento de uma linha processad no FillTable

@param aLine Linha processada
@param cTab Tabela de destino
@param aStru Estrutura de campos do temporário.

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function FillLine(aLine, cTab, aStru)
Local aArea := GetArea()
Local nLen := Len(aStru)
Local nI
dbSelectArea(cTab)
RecLock(ctab, .T.)
For nI := 1 To Len(aLine)
	If nI <= nLen .And. aLine[nI] != nil
		&(aStru[nI][1]) := aLine[nI]
	EndIf
Next
MsUnLock()
RestArea(aArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetAliqICM
Retorna a alíquota do ICMS 

@param cUFOrig UF de origem
@param cUFDest UF de destino

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetAliqICM(cUFOrig, cUFDest)
Local aRet := {0, "1"}
Static MV_NORTE := "AC/AL/AM/AP/BA/CE/DF/ES/GO/MA/MS/MT/PA/PB/PE/PI/SE/RN/RO/RR/TO"

If cUFOrig == cUFDest
	aRet[1] := IIF(Empty(SB1->B1_PICM), MV_ICMPAD, SB1->B1_PICM)
ElseIf SF4->F4_CONSUMO != "1" ; //Não é consumo
	.And. SB1->B1_ORIGEM$"123" //Se for importado ou com mais de 40% de conteúdo importado
	
	aRet[1] := 4
ElseIf !(cUFOrig$MV_NORTE) .And. cUFDest$MV_NORTE
	aRet[1] := 7
Else
	aRet[1] := 12 // Aliquota de Frete Fixa em 12%
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetAliqIPI
Retorna a alíquota do IPI 

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetAliqIPI()
Local aRet       := {0, "1"}

aRet[1] := SB1->(IIF(B1_VLR_IPI == 0, B1_IPI, 0)) //TODO: Tratar IPI de pauta posteriormente

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetAliqPIS
Retorna a alíquota do PIS

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetAliqPIS()
Local aRet       := {0, "1"}

If SB1->B1_VLR_PIS > 0
	aRet[2] := "2"
	aRet[1] := SB1->B1_VLR_PIS
Else
	aRet[1] := SB1->(IIF(B1_PPIS == 0, MV_TXPIS, B1_PPIS))
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetAliqCOF
Retorna a alíquota do COF 

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetAliqCOF()
Local aRet       := {0, "1"}

If SB1->B1_VLR_COF > 0
	aRet[2] := "2"
	aRet[1] := SB1->B1_VLR_COF
Else
	aRet[1] := SB1->(IIF(B1_PCOFINS == 0, MV_TXCOFIN, B1_PCOFINS))
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ApuraAliq
Apura o valor da alíquota, aplicando IPI na base ou percentual de redução

@param aCostValue array com as informações da alíquota
@param nBaseRes Multiplicador de redução. 0 se for sem redução
@param cIncideIPI Determina se incide IPI sobre a base
@param aIPI Determina o percentual do IPI

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ApuraAliq(aCostValue, nBaseRes, cIncideIPI, aIPI)
Default cIncideIPI := "2"

If aCostValue[2] == "1"
	If cIncideIPI == "1"
		aCostValue[1] *= (100 + aIPI[1]) / 100
	EndIf
	If nBaseRes > 0
		aCostValue[1] *= nBaseRes / 100
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} aPut
Insere uma informação na array, na posição informada. As posições sequentes são movidas para frente,
e a array aumenta em 1 o seu tamanho

@param aArray Array que receberá o dado
@param nPos Posição onde o novo dado será inserido
@param uValue Valor a ser inserido

@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function aPut(aArray, nPos, uValue)

aAdd(aArray, nil)
aIns(aArray, nPos) //Sempre vai ter UF em branco: padrão
aArray[nPos] := uValue

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuPrcTab
Atualiza a tabela de preço no registro atual de cWorkAlias

@param cWorkAlias Alias da tabela de trabalho de itens de processamento de preço
@param cPrcTable Código da tabela de preço

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuPrcTab(cWorkAlias, cPrcTable)
Local nValor     := 0
Local aProds
Local nCount

Default cPrcTable := Padl("", TamSX3("Z8_TABELA")[1])

If !Empty(cPrcTable)
	If cPrcTable $ "001|002|003"
		nValor := Posicione("SB1", 1, (cWorkAlias)->ZA_PRODUTO, "B1_PRV"+Right(cPrcTable,1))
	Else
		Private cChave := (cWorkAlias)->(xFilial("DA1")+cPrcTable+ZA_PRODUTO)
		Private cEstado := (cWorkAlias)->ZA_ESTADO
		
		If !Empty(cPrcTable)
			aProds := XSELECT #(DA1_PRCVEN), #(DA1_ESTADO) ;
						FROM (TAB DA1 ;
							WHERE DA1_FILIAL+DA1_CODTAB+DA1_CODPRO == ?cChave? ;
							FOR DA1_ESTADO == '  ' .Or. DA1_ESTADO == cEstado ) ;
						COUNT TO nCount
			If nCount == 1 //Havendo só um registro, o valor é assumido diretamente
				nValor := aProds[1][1]
			ElseIf nCount > 1 //Havendo mais de um, isso significa que a tabela de preço tem o valor padrão e o específico
							//para o Estado. Neste caso, assumimos o valor para o Estado
				nValor := XSELECT #(pTab1[1]) FROM (ARR aProds FOR !Empty(pTab1[2])) TOP 1
				If nValor == nil
					nValor := aProds[1][1]
				EndIf
			Endif
		EndIf
	EndIf
EndIf

RecLock(cWorkAlias, .F.)
(cWorkAlias)->ZA_PRECOAN := nValor
MSUnlock()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SetError
Insere ou remove a mensagem de erro para a chave especificada

@param aErrors array com as mensagens de erro
@param nKey Chave numérica da entidade que gerou o erro
@param cError Mensagem de erro e assumir. Caso não seja informado, limpa-se qualquer erro anterior da entidade

@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SetError(aErrors, nKey, cError)
Local nErr        := aScan(aErrors, {|aLin| aLin[1] == nKey })

If Empty(cError)
	//Caso o item esteja consistente, eliminar qualquer erro relatado para ele
	If nErr > 0
		aDel(aErrors, nErr)
		aSize(aErrors, Len(aErrors) - 1)
	EndIf

Else
	aErr := { nKey, cError }
	If nErr == 0
		aAdd(aErrors, aErr)
	Else
		aErrors[nErr] := aErr
	EndIf
	lRet := .F.
EndIf