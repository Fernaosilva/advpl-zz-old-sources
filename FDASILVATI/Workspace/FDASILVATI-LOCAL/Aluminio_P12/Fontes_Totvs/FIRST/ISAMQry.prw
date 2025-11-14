#include 'totvs.ch'

static bTransAdv := {|cValor| Any2Str(&cValor) }

//-------------------------------------------------------------------
/*/{Protheus.doc} DbAggr

Tratamento inteligente para Queries de busca em CTREE

@param	cTabela	->	Nome da tabela base para a busca

@param	aCampos	->	Uma array com as funções de agregação, funções VALUE
						ou constantes para obtenção dos campos da Query

@param bGroup		-> Chave de agrupamento. Um bloco de código que retorne um valor único que
						identifique um grupo de registros a ser agrupado.
						IMPORTANTE: Para optimização da pesquisa, bGroup seguirá a ordem de varredura
						da tabela para agrupamento dos registros, isto é, se registros que pertençam
						a um mesmo grupo não estiverem sequenciais na ordem, eles não serão agrupados.
						Vale destacar que, se o usuário não informar nenhum agrupamento, o programa
						analisará se alguma função de agregação foi usada nos campos. Se for o caso,
						então o "agrupamento geral" é assumido, isto é, todas as linhas do resultado
						serão agrupadas em uma. 

@param xTreatLine	-> Regra para tratamento de linha. Se for um array não vazio, será usado como base
						para criação de um temporário. Neste caso, as posições que forem caracter serão
						usadas para definir o nome do campo, enquanto o programa determinará o tipo e
						o tamanho. Elementos que não forem caracter deverão ser uma array no formato
						{NomeDoCampo, Tipo, Tamanho, CasasDecimais }, e serão usadas diretamente para
						definir um campo da tabela.
						Este campo também pode ser um bloco de código que recebe um único parâmetro do
						tipo array (a linha a processar). Neste caso, o tratamento fica a cargo da lógica
						implementada pelo usuário.
						Caso não seja informado, o programa analisará se a Query é potencialmente multi-linha.
						Se for o caso, um tratamento padrão é implementado para retornar uma array que:
							•	Será de uma dimensão se a Query buscar apenas um campo (cada elemento uma linha)
							•	Será de duas dimensões se a Query buscar mais de um campo (cada elemento o array de uma linha)

@param nQtdProc		-> Retorna a quantidade de linhas processadas

@param nTop			-> Quantidade máxima de linhas a retornar no resultset

@return xRet		-> O retorno dependerá da query efetuada: 
						•	Se uma tabela temporária for criada, o resultado será o nome desta tabela.
						•	Se algum agrupamento de usuário for informado ou não houver funções de
							agregação entre os campos, uma array com as linhas será retornada, que seguirá
							a regra explicada no parâmetro xTreatLine.
						•	Se o agrupamento geral for assumido e a query retornar apenas um campo,
							o retorno será o valor deste campo.
						•	Se o agrupamento geral for assumido e a query retornar mais de um campo,
							o retorno será uma array com o valor de cada campo.
						•	Se não houver resultado, o retorno será nil

@author Thiago Santos
@since 26/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function DbAggr(aTabelas, aCampos, bGroup, xTreatLine, nQtdProc, nTop, aParams)

Return ISAMExec(ISAMQry():New(@aTabelas, @aCampos, @bGroup, @nTop), @xTreatLine, @nQtdProc, aParams) 

//-------------------------------------------------------------------
/*/{Protheus.doc} ISAMExec
Executa uma ISAMQry com o tratamento de linha especificado

@param oQuery Query a executar
@param xTreatLine tratamento de linha
@param nQtdProc Quantidade de registros processados. Parâmnetro de saída

@return Resultado da query
@author thiago.santos
@since 27/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function ISAMExec(oQuery, xTreatLine, nQtdProc, aParams)
Local uRet := oQuery:Execute(xTreatLine, aParams)

nQtdProc := oQuery:nQtdProc
Return uRet

CLASS ISAMQry

DATA aTabelas
DATA aCampos
DATA bGroup
DATA nQtdProc
DATA nTop
DATA lAutoAgr

METHOD New(aTabelas, aCampos, bGroup, nTop)
METHOD Execute(xTreatLine, aParams)

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New

Tratamento inteligente para Queries de busca em CTREE

@param aTabelas		-> Tabelas envolvidas na pesquisa. Cada item contém:
						(Tabela, Where (para dbsetfilter), For (para macroexecução), nOrder, cAlias)

@param	aCampos	->	Uma array com as funções de agregação, funções VALUE
						ou constantes para obtenção dos campos da Query

@param bGroup		-> Chave de agrupamento. Um bloco de código que retorne um valor único que
						identifique um grupo de registros a ser agrupado.
						IMPORTANTE: Para optimização da pesquisa, bGroup seguirá a ordem de varredura
						da tabela para agrupamento dos registros, isto é, se registros que pertençam
						a um mesmo grupo não estiverem sequenciais na ordem, eles não serão agrupados.
						Vale destacar que, se o usuário não informar nenhum agrupamento, o programa
						analisará se alguma função de agregação foi usada nos campos. Se for o caso,
						então o "agrupamento geral" é assumido, isto é, todas as linhas do resultado
						serão agrupadas em uma. 
@param nTop			-> Quantidade máxima de linhas a retornar no resultset

@author Thiago Santos
@since 26/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD New(aTabelas, aCampos, bGroup, nTop) CLASS ISAMQry
Local bTransform := bTransAdv
Local aFuncs     := ;
{;
		{"CONC", { |aParams| Join(aParams, "+") } } ; //Concatenação de Strings
}
Static bRadicals  := { |cStr| cStr }
Local nI         := 0
Local cVType     := ""
Local lAutoAgr   := .F.
Local cWhere     := ""

For nI := 1 To Len(aTabelas)
	If ValType(aTabelas[nI]) == "C"
		aTabelas[nI] := { aTabelas[nI], }
	EndIf
	//Tratamento para parâmetros passados no Where
	cWhere := GetPos(atabelas[nI], 2, "")
	If !Empty(cWhere)
		If ValType(cWhere) = "B"
			cWhere := Eval(cWhere)
		EndIf
	EndIf
	If Len(aTabelas[nI]) < 2
		aSize(aTabelas[nI], 2)
	EndIf
	IF ValType(aTabelas[nI,1]) == "O" .And. MethlsMemberOf(aTabelas[nI,1], "PREPCLAUSE")
		atabelas[nI,2] := aTabelas[nI,1]:PrepClause(cWhere, @aFuncs, @bTransform, @bRadicals)
		atabelas[nI,1] := atabelas[nI,1]:cTable
	Else
		atabelas[nI,2] := PrepClause(cWhere, @aFuncs, @bTransform, @bRadicals)
	EndIf
Next


//----------------------------------------------------------
//		Trecho compatibilizador. Se for informado no comando uma array para
//		definir os campos, o programa chega aqui com a array dos campos encadeada em outra.
//		Este trecho remove arrays encadeadas até que só reste a array dos campos
//----------------------------------------------------------
aCampos := RemExtArr(@aCampos)

For nI := 1 To Len(aCampos)
	cVType := ValType(aCampos[nI])
	//----------------------------------------------------------
	//		Se o campo passado for um bloco de código, aqui é tratado para que se torne
	//		uma função VALUE
	//----------------------------------------------------------
	If cVType == "B"
		aCampos[nI] := { "VALUE", aCampos[nI] } 
	//----------------------------------------------------------
	//		Se o trecho de código não for uma array, aqui supõe-se que é um valor constante
	//		Por isso ele é formatado para ser aceito como uma função VALUE
	//----------------------------------------------------------
	ElseIf cVType != "A"
		aCampos[nI] := GetSelBlck("VALUE", aCampos[nI])
	EndIf
	//----------------------------------------------------------
	//		Aqui verifica-se se a função utilizada é a VALUE. Se não for, então é uma
	//		função de agregação, o que implica em uma operação de agregação automática
	//		independente do preenchimento da cláusula Group By
	//----------------------------------------------------------
	If aCampos[nI][1] != "VALUE"
		lAutoAgr := .T.
	EndIf

	//----------------------------------------------------------
	//		Transforma a referência para a função no bloco de código em si
	//----------------------------------------------------------
	aCampos[nI][1] := GetAggrtn(aCampos[nI][1])
Next

//----------------------------------------------------------
//		Aqui checa-se a "não" necessidade de auto-agregação. Se não for informado
//		Group by e não for necessária a auto-agregação, bGroup recebe .T., o que
//		forçará a rotina a nunca agrupar nenhuma linha do resultado
//----------------------------------------------------------
If ValType(bGroup) != "B" .And. !lAutoAgr
	bGroup := .T.
EndIf

::aTabelas := aTabelas
::aCampos := aCampos
::bGroup := bGroup
::nTop := nTop
::lAutoAgr := lAutoAgr
::nQtdProc := 0

Return

/*/{Protheus.doc} Execute

Executa a pesquisa

@param xTreatLine, undefined, Regra para tratamento de linha

@return undefined, resultado da Query

@author Thiago Santos
@since 26/05/2013
@version 1.0

@description

Esta função faz a query ser executada mas seu retorno depende tanto da Query efetuada quanto o valor
do xTreatLine informado. No cao, se xTreatLine for um array não vazio, será usado como base
para criação de um temporário. Neste caso, as posições que forem caracter serão
usadas para definir o nome do campo, enquanto o programa determinará o tipo e
o tamanho. Elementos que não forem caracter deverão ser uma array no formato
{NomeDoCampo, Tipo, Tamanho, CasasDecimais }, e serão usadas diretamente para
definir um campo da tabela.
Este campo também pode ser um bloco de código que recebe um único parâmetro do
tipo array (a linha a processar). Neste caso, o tratamento fica a cargo da lógica
implementada pelo usuário.
Caso não seja informado, o programa analisará se a Query é potencialmente multi-linha.
Se for o caso, um tratamento padrão é implementado para retornar uma array que:
	•	Será de uma dimensão se a Query buscar apenas um campo (cada elemento uma linha)
	•	Será de duas dimensões se a Query buscar mais de um campo (cada elemento o array de uma linha)

O retorno dependerá da query efetuada: 
•	Se uma tabela temporária for criada, o resultado será o nome desta tabela.
•	Se algum agrupamento de usuário for informado ou não houver funções de
	agregação entre os campos, uma array com as linhas será retornada, que seguirá
	a regra explicada no parâmetro xTreatLine.
•	Se o agrupamento geral for assumido e a query retornar apenas um campo,
	o retorno será o valor deste campo.
•	Se o agrupamento geral for assumido e a query retornar mais de um campo,
	o retorno será uma array com o valor de cada campo.
•	Se não houver resultado, o retorno será nil

/*/
METHOD Execute(xTreatLine, aParams) CLASS ISAMQry
Local aStru      := {}
Local cTabName   := ""
Local nI         := 0
Local aAreas     := {}
Local aFilters   := {}
Local aTrtRet

aAdd(aAreas, GetArea())
For nI := 1 To Len(::aTabelas)
	If valType(::aTabelas[nI][1]) == "C"
		dbSelectArea(::aTabelas[nI][1])
		aAdd(aAreas, GetArea())
		aAdd(aFilters, DbFilter())
		DbClearFilter()
	EndIf
Next

//----------------------------------------------------------
//		Tratamento para criação de temporário. Se foi informada uma array não vazia
//		no parâmetro xTreatLine, então o programa irá usar esta matriz como base
//		Para criação do temporário. Suas posições podem ser String, neste caso o
//		programa detrminará o tipo de dado e o tamanho que o campo deverá ser,
//		Ou podem ser arrays no formato {NomeDoCampo, Tipo, Tamanho, CasasDecimais },
//		neste caso o programa simplesmente usará a informação passada para criar o
//		campo
//----------------------------------------------------------
If ValType(xTreatLine) == "A" .And. Len(xTreatLine) > 0 //Criar temporário
	aStru := RemExtArr(xTreatLine, .T.)
	xTreatLine := {|aLine| RetTab(aLine, @cTabName, aStru) }
//----------------------------------------------------------
//		Aqui checa-se se há um agrupamento específico e se já não há tratamento de linha.
//		Se for o caso, isso significa que a função poderá processar um resultado multi-linha,
//		isto é, não agrupará todas as linhas em uma, então, é necessário fazer um tratamento
//		para que o retorno seja uma array multi-dimensional. Neste ponto, ainda há duas
//		possibilidades:
//			1 - A Query busca apenas um campo. Neste caso, a array de retorno será uni-dimensional,
//				cada posição uma linha do retorno
//			2 - A Query busca mais de um campo. Neste caso, a array de retorno será de fato
//				Multi-Dimensional
//----------------------------------------------------------
ElseIf ValType(::bGroup)$"BL" .And. ValType(xTreatLine) != "B"
	aTrtRet := {}
	xTreatLine := {|aLine| IIF(Len(aLine) == 1, aAdd(aTrtRet, aLine[1]), aAdd(aTrtRet, aLine))}
EndIf

//Execução da Query
::nQtdProc := 0
Private aAuxAggr   := Array(Len(::aCampos))
Private nContAggr  := 0
xRet := RunQuery(@::aTabelas, @::aCampos, @::bGroup, @xTreatLine, @::nQtdProc, !::lAutoAgr, @::nTop,,,,, aParams)

//----------------------------------------------------------
//							ANÁLISE DO RESULTADO
//----------------------------------------------------------
//		Se a variável cTabName não for vazia, isso significa que a query foi gravada em um temporário
//		por isso o retorno será o nome deste temporário
//----------------------------------------------------------
If Len(aStru) > 0 .And. Empty(cTabName)
	RetTab({}, @cTabName, aStru)
EndIf
If !Empty(cTabName)
	xRet := cTabName
	dbSelectArea(xRet)
	dbGoTop()
//----------------------------------------------------------
//		Se a array aTrtRet não estiver vazia, então o retorno foi uma array tratada, não apenas a array
//		de uma linha. Neste caso, aTrtRet será o resultado da Query
//----------------------------------------------------------
ElseIf ValType(aTrtRet) == "A"
	xRet := aTrtRet
	If self:nTop == 1 //Se top for 1, então retorna só o valor da primeira linha
		xRet := IIF(self:nQtdProc > 0, xRet[1], IIF(Len(self:aCampos) == 1, nil, {}))
	EndIf
	
//----------------------------------------------------------
//		Se xRet tiver apenas um elemento, isso significa que a Query buscou apenas um campo.
//		Além disso, neste ponto da análise, também sabemos que a Query agrupou todas as linhas
//		do resultado em uma, então, retornamos apenas o valor deste único campo obtido
//----------------------------------------------------------
ElseIf Len(xRet) == 1
	xRet := xRet[1]
//----------------------------------------------------------
//		Se a query não obteve nenhuma linha de resultado, retornamos nil
//----------------------------------------------------------
ElseIf Len(xRet) <= 0
	xRet := nil
EndIf

For nI := Len(aAreas) To 2 Step -1
	DbSelectArea(aAreas[nI][1])
	ApplyFilter(aFilters[nI-1])
	RestArea(aAreas[nI])
End
RestArea(aAreas[1])

Return xRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetAggrtn

Função auxiliar que retorna um bloco de código de agregação (ou o bloco VALUE)

@param cNome		-> Nome da função de agregação a retornar

@return O bloco de código de agregação referente à função solicitada

@author Thiago Santos
@since 20/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function GetAggrtn(cNome)
/*Layout de aAggrs (Funções de agregação):
	Posição		Intuito
	1			Identificador (string) *Obrigatório
	2			Função de Agregação * Obrigatório
				1			Processo *Obrigatório
				2			Valor Inicial *Opcional
				3			Finalizador *Opcional
*/
Static aAggrs := ;
{;
	{ 	"SUM",;	//Identificador
		{;	//Função de Agregação
			{ |nAnt, uValor| nAnt + uValor };	//Processo
			, 0; //Valor Inicial
		} };
	,{ 	"STRSUM",;	//Identificador
		{;	//Função de Agregação
			{ |nAnt, uValor| nAnt + uValor };	//Processo
			, ""; //Valor Inicial
		} };
	,{ 	"MAX",;	//Identificador
		{;	//Função de Agregação
			{ |nAnt, uValor| CompVal(nAnt, uValor) };	//Processo
		} };
	,{ 	"MIN",;	//Identificador
		{;	//Função de Agregação
			{ |nAnt, uValor| CompVal(nAnt, uValor, .T.) };	//Processo
		} };
	,{ 	"COUNT",;	//Identificador
		{;	//Função de Agregação
			{ |nAnt, uValor| IIF(ValType(nAnt) == "U", IIF(Valtype(uValor) == "U" .Or. !Empty(uValor), 1, 0), nAnt+IIF(Valtype(uValor) == "U" .Or. !Empty(uValor), 1, 0)) };	//Processo
			,0;	//Valor Inicial
		} };
	,{ 	"AVG",;	//Identificador
		{;	//Função de Agregação
			{|nAnt, uValor| Avg(nAnt, uValor) };	//Processo
			, 0;	//Valor Inicial
			, {|nAnt| nAnt / GetAux(1) };	//Finalizador
		} };
	,{ 	"PONDAVG",;	//Identificador
	 	{;	//Função de Agregação
	 		{|nAnt, uValor| PondAvg(nAnt, uValor) };	//Processo
	 		, 0;	//Valor Inicial
	 		, {|nAnt| nAnt / GetAux(1) };	//Finalizador
		} };
	,{ 	"VALUE",;	//Identificador
		{;	//Função de Agregação
			{ |nAnt, uValor| uValor };	//Processo
		} };
	,{ 	"FIRST",;	//Identificador
		{;	//Função de Agregação
			{ |nAnt, uValor| IIF(ValType(nAnt) == "U", uValor, nAnt) };	//Processo
		} };
	,{ 	"LAST",;	//Identificador
		{;	//Função de Agregação
			{ |nAnt, uValor| uValor };	//Processo
		} };
	,{ 	"ARRCONCAT",;	//Identificador
		{;	//Função de Agregação
			{ |aArr, uValor| aAdd(aArr, uValor), aArr };	//Processo
			, {|| {} }; //Valor Inicial
		} };
}

Local nPos := aScan(aAggrs, {|aItem| aItem[1] == cNome})

return IIF(nPos > 0, aAggrs[nPos], nil)

/*/{Protheus.doc} RunQuery

Função auxiliar que processa a pesquisa

@param aTabelas, array, Tabelas envolvidas na pesquisa. Cada item contém: (Tabela, Where (para dbsetfilter), For (para macroexecução), nOrder, cAlias)
@param aCampos, array, Operações para geração dos campos 
@param bGroup, codeblock, Bloco de código para retorno de expressão de agrupamento
@param bTreatLine, codeblock, Bloco de código para tratamento de linha
@param nQtdProc, integer, Retorna quantidade de linhas processadas
@param lNoAutoAggr, boolean, Determina se há auto-agrupamento (quando uma chamada de agregação é feita sem group by)
@param nTop, integer, Cláusula TOP/LIMIT, para determinar o máximo de registros esperados
@param nTab, integer Número da tabela processada atualmente da array aTabelas
@param xLastGroup, undefined, ID do último grupo avaliado, para controle de agrupamento
@param lLastLine, boolean, Determina se há uma linha para incluir no resultset
@param xRet, undefined, Última linha processada
@param aParams, array, parâmetros de substituição apra UnquotTran
@return undefined, xRet

@author Thiago Santos
@since 20/04/2013
@version 1.0
/*/
Static Function RunQuery(aTabelas, aCampos, bGroup, bTreatLine, nQtdProc, lNoAutoAggr, nTop, nTab, xLastGroup, lLastLine, xRet, aParams)
Local bTransform := {|cValor| Any2Str(&cValor) }
Private ctabela    := ""
Private uWhere     := ""

Default nQtdProc := 0
Default nTop       := 0
Default nTab   := 1
Default xLastGroup := nil
Default lLastLine  := .F.

Default xRet       := InitLine(@aCampos)

cTabela := aTabelas[nTab][1]

If ValType(cTabela) == "B"
	cTabela := Eval(cTabela)
	aTabelas[nTab][1] := cTabela
ElseIf ValType(cTabela) == "O" .And. GetClassName(uValor) == "ISAMQRY"
	cTabela := cTabela:Execute()
EndIf

uWhere := UnquotTran(atabelas[nTab][2], aParams, bTransform)

If ValType(cTabela) == "A"
	xRet := RunArrQry(@aTabelas, @aCampos, @bGroup, @bTreatLine, @nQtdProc, @lNoAutoAggr, @nTop, ;
						nTab, @xLastGroup, @lLastLine, @xRet, aParams)
ElseIf ValType(cTabela) == "C"
	xRet := RunTabQry(@aTabelas, @aCampos, @bGroup, @bTreatLine, @nQtdProc, @lNoAutoAggr, @nTop,;
						nTab, @xLastGroup, @lLastLine, @xRet, aParams)
EndIf

Return xRet

/*/{Protheus.doc} RunTabQry

Função auxiliar que processa a pesquisa em tabelas locais

@param aTabelas, array, Tabelas envolvidas na pesquisa. Cada item contém: (Tabela, Where (para dbsetfilter), For (para macroexecução), nOrder, cAlias)
@param aCampos, array, Array com operações para geração dos campos 
@param bGroup, codeblock, Bloco de código para retorno de expressão de agrupamento
@param bTreatLine, codeblock, Bloco de código para tratamento de linha
@param nQtdProc, integer, Retorna quantidade de linhas processadas
@param lNoAutoAggr, boolean, Determina se há auto-agrupamento (quando uma chamada de agregação é feita sem group by)
@param nTop, integer, Cláusula TOP/LIMIT, para determinar o máximo de registros esperados
@param nTab, integer, Número da tabela processada atualmente da array aTabelas
@param xLastGroup, undefined, ID do último grupo avaliado, para controle de agrupamento
@param lLastLine, boolean, Determina se há uma linha para incluir no resultset
@param aParams, array, parâmetros de substituição apra UnquotTran
@param xRet, undefined, Última linha processada


@author Thiago Santos
@since 20/04/2013
@version 1.0
/*/
Static Function RunTabQry(aTabelas, aCampos, bGroup, bTreatLine, nQtdProc, lNoAutoAggr, nTop, nTab, xLastGroup, lLastLine, xRet, aParams)
Local cTabAlias  := ""
Local bFor       := nil
Local nOrder     := 0
Local nLastRecno := 0
Local lHasLine   := .F.

bFor := GetPos(atabelas[nTab], 3, nil)
nOrder := GetPos(atabelas[nTab], 4, 0)
cTabAlias := GetPos(aTabelas[nTab], 5, "")

IF !Empty(cTabAlias)
	dbUseArea(.T.,,AjustaArq("\data\"+cTabela),cTabAlias)
	cTabela := cTabAlias
EndIf

DbSelectArea(cTabela)
DBSetOrder (Abs(nOrder))

ApplyFilter(uWhere)

If nOrder >= 0
	DbGoTop()
Else
	DbGoBottom()
EndIf

While !IIF(nOrder >= 0, Eof(), Bof())
	//Se bFor for imfornado, verificar se registro atual atende sua condição
	If ValType(bFor) != "B" .Or. Eval(bFor)
		lHasLine := .T.
		If RunLine(aTabelas, aCampos, bGroup, bTreatLine, @nQtdProc, lNoAutoAggr, nTop, ;
			nTab, @xLastGroup, @lLastLine, @xRet, aParams)

			Exit
		EndIf
	EndIf
	DbSelectArea(cTabela) //Sempre manter tabela principal na área atual (blocos de código podem mudar a tabela selecionada)
	nLastRecno := Recno()
	DbSkip(IIF(nOrder >= 0, 1, -1))
End
//Implementação de Left Join.
If !lHasLine .And. GetPos(atabelas[nTab], 6, 0) == 1
	RunLine(aTabelas, aCampos, bGroup, bTreatLine, @nQtdProc, lNoAutoAggr, nTop, ;
				nTab, @xLastGroup, @lLastLine, @xRet, aParams)
EndIf

If lLastLine .And. nTab <= 1 //Se houver linha pendente de finalização, finalizá-la só se estiver no primeiro nível de tabela
	EndLine(@xRet, @aCampos, cTabela, bTreatLine, @nQtdProc)
EndIf

IF !Empty(cTabAlias)
	DbSelectArea(cTabela)
	dbCloseArea()
EndIf

Return xRet

/*/{Protheus.doc} RunArrQry

Função auxiliar que processa a pesquisa em Arrays

@param aTabelas, array, Tabelas envolvidas na pesquisa. Cada item contém: (Tabela, Where (para dbsetfilter), For (para macroexecução), nOrder, cAlias)
@param aCampos, array, Operações para geração dos campos 
@param bGroup, codeblock, Bloco de código para retorno de expressão de agrupamento
@param bTreatLine, codeblock, Bloco de código para tratamento de linha
@param nQtdProc, integer, Retorna quantidade de linhas processadas
@param lNoAutoAggr, boolean, Determina se há auto-agrupamento (quando uma chamada de agregação é feita sem group by)
@param nTop, integer, Cláusula TOP/LIMIT, para determinar o máximo de registros esperados
@param nTab, integer Número da tabela processada atualmente da array aTabelas
@param xLastGroup, undefined, ID do último grupo avaliado, para controle de agrupamento
@param lLastLine, boolean, Determina se há uma linha para incluir no resultset
@param xRet, undefined, Última linha processada
@param aParams, array, parâmetros de substituição apra UnquotTran
@return undefined, xRet

@author Thiago Santos
@since 20/04/2013
@version 1.0
/*/
Static Function RunArrQry(aTabelas, aCampos, bGroup, bTreatLine, nQtdProc, lNoAutoAggr, nTop, nTab, xLastGroup, lLastLine, xRet, aParams)
Local nA         := 0
Local aTabela    := {}
Local bFor       := nil
Local bOrder     := 0
Local cTabName   := ""

cTabela := "" //Como é array, n se trabalha com nenhuma tabela na área atual
aTabela := aTabelas[nTab][1]
bFor := GetPos(atabelas[nTab], 3, nil)
bOrder := GetPos(atabelas[nTab], 4, 0)
cTabName := GetPos(atabelas[nTab], 5, "pTab"+Alltrim(str(nTab,10,0)))

Private &cTabName := nil

If ValType(bOrder) == "B"
	aSort(aTabela,,,bOrder)
EndIf

If !Empty(uWhere)
	uWhere := &("{|| "+atabelas[nTab][2]+"}")
EndIf

For nA := 1 To Len(aTabela)
	&cTabName := aTabela[nA]
	//Se bFor for imfornado, verificar se registro atual atende sua condição
	If (ValType(uWhere) != "B" .Or. Eval(uWhere)) .And. (ValType(bFor) != "B" .Or. Eval(bFor))
		If RunLine(aTabelas, aCampos, bGroup, bTreatLine, @nQtdProc, lNoAutoAggr, nTop, ;
			nTab, @xLastGroup, @lLastLine, @xRet, aParams)

			Exit
		EndIf
	EndIf
End

If lLastLine .And. nTab <= 1 //Se houver linha pendente de finalização, finalizá-la só se estiver no primeiro nível de tabela
	EndLine(@xRet, @aCampos, cTabela, bTreatLine, @nQtdProc) 
EndIf

Return xRet

/*/{Protheus.doc} InitLine
Inicializa linha

@param aCampos campos presentes na linha

@return Return
@author thiago.santos
@since 24/05/2013
@version 1.0
/*/
Static Function InitLine(aCampos)
Local aRet       := Array(Len(aCampos))
Local nI         := 0

For nI := 1 To Len(aCampos)
	If Len(aCampos[nI][1][2]) > 1
		If Valtype(aCampos[nI][1][2][2]) == "B"
			aRet[nI] := Eval(aCampos[nI][1][2][2])
		Else
			aRet[nI] := aCampos[nI][1][2][2]
		EndIf
	EndIf
End

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Runline

Processa uma linha que atenda os filtros Where e For.

@param aTabelas, array, Tabelas envolvidas na pesquisa. Cada item contém: (Tabela, Where (para dbsetfilter), For (para macroexecução), nOrder, cAlias)
@param aCampos, array, Operações para geração dos campos 
@param bGroup, codeblock, Bloco de código para retorno de expressão de agrupamento
@param bTreatLine, codeblock, Bloco de código para tratamento de linha
@param nQtdProc, integer, Retorna quantidade de linhas processadas
@param lNoAutoAggr, boolean, Determina se há auto-agrupamento (quando uma chamada de agregação é feita sem group by)
@param nTop, integer, Cláusula TOP/LIMIT, para determinar o máximo de registros esperados
@param nTab, integer Número da tabela processada atualmente da array aTabelas
@param xLastGroup, undefined, ID do último grupo avaliado, para controle de agrupamento
@param lLastLine, boolean, Determina se há uma linha para incluir no resultset
@param xRet, undefined, Última linha processada
@param aParams, array, parâmetros de substituição apra UnquotTran
@return undefined, xRet

@author Thiago Santos
@since 20/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Runline(aTabelas, aCampos, bGroup, bTreatLine, nQtdProc, lNoAutoAggr, nTop, ;
						nTab, xLastGroup, lLastLine, xRet, aParams)
Local nI
Local bOperacao  := nil
Local uValor     := nil
Local xGroup     := .F.
Local lNoGroup   := (ValType(bGroup) != "B")

//Join de várias tabelas. Os registros só são processados quando foi validada
//As condições da última tabela
If nTab < Len(aTabelas)
	RunQuery(aTabelas, aCampos, bGroup, bTreatLine, @nQtdProc, lNoAutoAggr, nTop, nTab+1, @xLastGroup, @lLastLine, @xRet, aParams)
Else
	If (!lNoGroup .And. xLastGroup != (xGroup := Eval(bGroup))) .Or. ; //Se o último grupo processado é diferente do atual
		(ValType(bGroup) == "L" .And. bGroup == .T.) //Se bGroup for .T., não deve agrupar

		//Se há uma linha processada e bGroup for lógico ou um bloco de código, então deve finalizar a linha
		If lLastLine 
			EndLine(@xRet, @aCampos, cTabela, bTreatLine, @nQtdProc)
			If nTop > 0 .And. nQtdProc >= nTop
				Return .T. //Interromper o laço se fechar uma linha e tiver top 
			EndIf
		EndIf
		//Inicializando resultado parcial de cada campo
		xRet := InitLine(@aCampos)
		//Guardando valor de último grupo processado
		xLastGroup := xGroup
		lLastLine := .F. //Significa que última linha já foi finalizada
	EndIf
	
	//-----------------------------------------------------
	//			ATRIBUIÇÃO DE CAMPOS
	//-----------------------------------------------------
	//	Processar resultado parcial de cada campo
	//	Caso haja agrupamento, mas não foi identificado um auto-agrupamento
	//	Isso significa que todos os campos são funções VALUE. Neste caso,
	//	Não é necessário processá-los mais de uma vez por agrupamento
	//-----------------------------------------------------
	For nI := 1 To Len(aCampos)
		//-----------------------------------------------------
		//	Se o campo for função VALUE e já tiver sido processado uma vez,
		//	não há necessidade de processá-lo novamente
		//-----------------------------------------------------
		If aCampos[nI][1][1] != "VALUE" .Or. !lLastLine
			If !Empty(cTabela)
				DbSelectArea(cTabela) //Sempre manter tabela principal na área atual (blocos de código podem mudar a tabela selecionada)
			EndIf
			nContAggr := nI
			bOperacao := aCampos[nI][1][2][1]
			uValor := EvalField(@aCampos, @nI)
			xRet[nI] := Eval(bOperacao, xRet[nI], uValor)
		EndIf
	Next
	lLastLine := .T. //Última linha pendente de finalização
EndIf

Return .F.

/*/{Protheus.doc} EvalField

Avalia o valor de um campo a calcular

@param aCampos, array, lista de campos
@param nI, integer, Posição do campo

@return undefined, Valor avaliado

@author thiago
@since 26/05/2013
@version 1.0
/*/
Static Function EvalField(aCampos, nI)
Local uValor

If ValType(aCampos[nI][2]) == "B"
	uValor := Eval(aCampos[nI][2])
	If ValType(uValor) == "O" .And. GetClassName(uValor) == "ISAMQRY"
		aCampos[nI][2] := GetExecute(uValor) //Para a próxima vez
		uValor := uValor:Execute() //Desta vez executa direto
	EndIf
Else
	uValor := aCampos[nI][2] //Constante
EndIf

Return uValor

//-------------------------------------------------------------------
/*/{Protheus.doc} GetExecute
Retorna um bloco de código que executa a query informada com o tratamento de linha especificado

@param oSubQuery Query a ser executada
@param xTreatLine tratamento de linha

@return Bloco de código com o comando de execução
@author thiago.santos
@since 27/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetExecute(oSubQuery, xTreatLine)
Return {|| oSubQuery:Execute(xTreatLine) }
//-------------------------------------------------------------------
/*/{Protheus.doc} EndLine

Função auxiliar para tratamento de finalização de linha

@param aRet			-> Array com resultados parciais
@param aCampos		-> Array com os campos a processar
@param cTabela		-> Nome da tabela sendo processada
@param bTreatLIne	-> Bloco de código para tratamento de linha 

@return

@author Thiago Santos
@since 20/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function EndLine(aRet, aCampos, cTabela, bTreatLine, nQtdProc)
Local bOperacao := nil
Local nI        := 0

For nI := 1 To Len(aCampos)
	If Len(aCampos[nI][1][2]) > 2
		nContAggr := nI
		DbSelectArea(cTabela)
		bOperacao := aCampos[nI][1][2][3]
		aRet[nI] := Eval(bOperacao, aRet[nI])
	EndIf
Next
aAuxAggr   := Array(Len(aCampos))
If ValType(bTreatLine) == "B"
	Eval(bTreatLine, aRet)
EndIf
nQtdProc++ //Incrementa a quantidade de registros processados

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SetAux

Função auxiliar para setar resultados parciais do agrupamento de um campo

@param	xValor		->	Valor a ser setado

@return

@author Thiago Santos
@since 20/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SetAux(xValor)

aAuxAggr[nContAggr] := xValor

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetAux

Função auxiliar para obter resultados parciais do agrupamento de um campo

@param	xDefault	->	Valor default a retornar

@return

@author Thiago Santos
@since 20/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetAux(xDefault)
Local xRet := aAuxAggr[nContAggr]

Return IIF(ValType(xRet) == "U", xDefault, xRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} Avg

Função de agregação AVG (Média)

@param	nAnt		->	Valor anterior
@param uValor		-> Bloco de código com novo valor

@return

@author Thiago Santos
@since 20/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Avg(nAnt, uValor)
Local nAux := GetAux(0)
SetAux(nAux+1)

Return IIF(ValType(nAnt) == "U", uValor, nAnt+uValor) 

//-------------------------------------------------------------------
/*/{Protheus.doc} PondAvg

Função de agregação PONDAVG (Média Ponderada)

@param Parameter

@return Return
@author thiago.santos
@since 24/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function PondAvg(nAnt, uValor)
Local nAux := GetAux(0)
Local aValor := uValor
SetAux(nAux+aValor[1])

Return IIF(ValType(nAnt) == "U", aValor[2], nAnt+(aValor[1]*aValor[2]))

//-------------------------------------------------------------------
/*/{Protheus.doc} CompVal

Função auxiliar para obter o resultado das funções Min e Max

@param	xVal1		-> Valor anterior
@param xVal2		-> Valor atual
@param lMin		-> .T. se é para retornar o mínimo, .F. se é para retornar o máximo

@return xRet		-> Resultado parcial apurado

@author Thiago Santos
@since 20/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CompVal(xVal1, xVal2, lMin)
Local xRet        := nil
Default lMin := .F.

If ValType(xVal1) == "U"
	xRet := xVal2
ElseIf lMin
	xRet := IIF(xVal1 > xVal2, xVal2, xVal1)
Else
	xRet = IIF(xVal1 > xVal2, xVal1, xVal2)
EndIf

Return xRet

//-------------------------------------------------------------------
/*/{Protheus.doc} RetTab

Função auxiliar para criação e preenchimento de tabela temporária

@param	aLine		->	Linha a ser inclusa na tabela
@param cTabName	-> Nome da tabela (será informado, passar por referência)
@param aStru		-> Estrutura da tabela. Cada elemento pode ser apenas o nome
						do campo, onde o programa irá definir o tipo e o tamanho
						ou pode ser uma array no formato {NomeDoCampo, Tamanho, CasasDecimais }  
						onde o programa irá usar esta array para definir o campo
						diretamente

@return

@author Thiago Santos
@since 20/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RetTab(aLine, cTabName, aStru)
Local aArea := GetArea()
Local nI    := 0
Local cType := ""
Local nTam  := 1
Local nDec  := 0

If Empty(cTabName)
	For nI := 1 To Len(aStru)
		If ValType(aStru[nI]) != "A"
			cType := IIF(Len(aLine) >= nI, Valtype(aLine[nI]), "L")
			While cType == "B"
				aLine[nI] := Eval(aLine[nI])
				cType := Valtype(aLine[nI])
			End
			Do Case
				Case cType == "C"
					If Len(aLine[nI]) > 254
						nType := "M"
						nTam := 10
					Else
						nTam := 254
					EndIf
					nDec := 0
				Case cType == "N"
					nTam := 15
					nDec := 6
				Case cType == "D"
					nTam := 8
					nDec := 0
				Otherwise
					nTam := 1
					nDec := 0
			EndCase
			aStru[nI] := {aStru[nI], cType, nTam, nDec }
		EndIf
		//-------------------------------------------------------------
		//			LIMITE DE NOME DE CAMPO
		//-------------------------------------------------------------
		//	O tamanho máximo para nome de campos nas tabelas ISAM é 10 caracteres
		//	O intuito do código abaixo não é disfarçar um erro, mas sim permitir
		//	usar nomes mais descritivos no código, desde que as 10 primeiras letras
		//	do nome sejam únicas. Obviamente, se não forem haverá um erro na criação da
		//	tabela, de campo duplicado.
		//-------------------------------------------------------------
		aStru[nI][1] := Left(aStru[nI][1], 10)
	End
	cTabName := CriaTrab(aStru,.T.)
	DbSelectArea(0)
	DbUseArea(.T.,,cTabName,cTabName,.F.,.F.)
EndIf
 DbSelectArea(cTabName)
 IF Len(aLine) > 0
	RecLock(cTabName, .T.)
	For nI := 1 to Len(aLine)
		If ValType(aLine[nI]) != "U"
			//--------------------------------------------------------------
			//	Preenchendo os campos 
			//--------------------------------------------------------------
			&(aStru[nI][1]) := aLine[nI]
		EndIf
	End
	MsUnlock()
EndIf
RestArea(aArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} RemExtArr
Remove arrays externos desnecessários, que podem ser criados devido a alguma sintaxe na chamada
Dos comandos criados no ISAMQry.ch

@param aArray Array a analisar
@param lJustOne, determina se deve-se manter apenas um nível de array

@return Return
@author thiago.santos
@since 24/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RemExtArr(aArray, lJustOne)
Default lJustOne := .F.

While Len(aArray) == 1 .And. ValType(aArray[1]) == "A" .And. (lJustOne .Or. ValType(aArray[1][1]) == "A")
	aArray := aArray[1]
End
Return aArray

//-------------------------------------------------------------------
/*/{Protheus.doc} dbUpdate
Atualiza a tabela informada

@param aCampos campos a atualizar
@param aValores valores a aplicar (pode ser multilinha).
@param aTabela tabela a atualizar (contém a tabela, Where, For e nOrder)
@param nQtdProc Quantidade de registros processados. Parâmetro de saída

@return nil
@author thiago.santos
@since 24/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function dbUpdate(aCampos, aValores, aTabela, nQtdProc)
Local aArea      := GetArea()
Local nLinha     := 0
Local cTabela    := aTabela[1]
Local cWhere     := ""
Local bFor       := nil
Local nOrder     := 0
Local aRecno     := ISAMExec(ISAMQry():New({ aTabela }, { {"VALUE", {|| Recno() }} }))
Local aNewValue  := Array(Len(aCampos))
Local xValor
Local nI
Local nJ

nQtdProc := 0

If ValType(aValores[1]) != "A"
	aValores := { aValores }
EndIf

For nJ := 1 To Len(aRecno)
	(cTabela)->(dbGoto(aRecno[nJ]))
	DbSelectArea(cTabela)
	nLinha := (nLinha % Len(aValores))+1
	RecLock(cTabela,.F.)
	//Prepara valores
	For nI := 1 To Len(aCampos)	
		xValor := aValores[nLinha][nI]
		aNewValue[nI] := IIF(ValType(xValor) == "B", Eval(xValor), xValor)
	Next
	//Aplica valores
	For nI := 1 To Len(aCampos)
		(cTabela)->(&(aCampos[nI])) := aNewValue[nI]
	Next
	nQtdProc++
	MSUnlock()
Next

RestArea(aArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} dbInsert
Insere registros na tabela informada

@param aCampos campos a preencher
@param aValores valores a aplicar (pode ser multilinha).
@param cTabela Nome da tabela a inserir os registros
@param nQtdProc Quantidade de registros processados. Parâmetro de saída

@return nil
@author thiago.santos
@since 24/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function dbInsert(aCampos, aValores, cTabela, nQtdProc)
Local aArea      := GetArea()
Local aArea2     := {}
Local cCampo     := ""
Local xValor     := nil
Local nI         := 0
Local nLinha     := 0

nQtdProc := 0

//Para suportar inserts com apenas uma linha de valor
If Len(aValores) > 0 .And. ValType(aValores[1]) != "A"
	aValores := { aValores }
EndIf

DbSelectArea(cTabela)
aArea2 := GetArea()

For nLinha := 1 To Len(aValores)
	DbSelectArea(cTabela)
	RecLock(cTabela,.T.)
	For nI := 1 To Len(aCampos)
		cCampo := aCampos[nI]
		xValor := aValores[nLinha][nI]
		&cCampo := IIF(ValType(xValor) == "B", Eval(xValor), xValor)
	Next
	nQtdProc++
	MSUnlock()
End

DbSelectArea(cTabela)
RestArea(aArea2)
RestArea(aArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} dbDelFrom
Deleta os registros que atendam o filtro

@param aTabela tabela a processar (contém a tabela, Where, For e nOrder)
@param nQtdProc Quantidade de registros processados. Parâmetro de saída

@return nil
@author thiago.santos
@since 24/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function dbDelFrom(aTabela, nQtdProc)
Local aArea      := GetArea()
Local aArea2     := {}
Local cCampo     := ""
Local xValor     := nil
Local nI         := 0
Local nLinha     := 0
Local cTabela    := ""
Local cWhere     := ""
Local bFor       := nil
Local nOrder     := 0

nQtdProc := 0

cTabela := aTabela[1]
cWhere := GetPos(aTabela, 2, "")
bFor := GetPos(aTabela, 3, nil)
nOrder := GetPos(aTabela, 4, 0)

DbSelectArea(cTabela)
aArea2 := GetArea()
If nOrder > 0
	DBSetOrder (nOrder)
EndIf

If ValType(cWhere) == "B"
	cWhere := Eval(cWhere)
EndIf

If !Empty(cWhere)
	DbSetFilter({|| &cWhere }, cWhere)
EndIf

DbGoTop()

While !Eof()
	//Se bFor for imfornado, verificar se registro atual atende sua condição
	If ValType(bFor) != "B" .Or. Eval(bFor)
		RecLock(cTabela, .F.)
		DbDelete()
		nQtdProc++
		MSUnlock()
	EndIf
	DbSkip()
End

DbSelectArea(cTabela)
DbClearFilter()
RestArea(aArea2)
RestArea(aArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetPos
Obtém o item solicitado de aTabela, ou o valor padrão se o mesmo for nulo

@param aTabela Array a analisar
@param nPos Posição solicitada
@param xDefault valor default, se a posição atual for nil

@return A posição solicitada ou xDefault
@author thiago.santos
@since 24/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GetPos(aTabela, nPos, xDefault)
return IIF(Len(aTabela) >= nPos .And. ValType(aTabela[nPos]) != "U", aTabela[nPos], xDefault)

//-------------------------------------------------------------------
/*/{Protheus.doc} DbExecSQL
Representa uma pesquisa SQL via DBAccess

@author thiago.santos
@since 24/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
CLASS DBObjSql

DATA cSelect
DATA cFrom
DATA cWhere
DATA cGroup
DATA cOrder

METHOD New(cSelect, cFrom, cWhere, cGroup, cOrder) CONSTRUCTOR
METHOD Execute()

ENDCLASS

METHOD New(uSelect, cFrom, cWhere, cGroup, cOrder) CLASS DBObjSql
Local bTransform := {|cValor| Any2BDStr(&cValor) }
Local aFuncs     := BDFuncs()
Local bRadicals  := {|cStr| bdRadicals(cStr) }
Local cSelect    := IIF(Valtype(uSelect) == "A", Join(uSelect, ", "), uSelect)

If cSelect == nil .Or. Empty(cSelect)
	cSelect := "*"
EndIf

::cSelect   := PrepClause(cSelect, @aFuncs, @bTransform, @bRadicals)
::cFrom     := PrepClause(@cFrom, @aFuncs, @bTransform, @bRadicals)
::cWhere    := PrepClause(@cWhere, @aFuncs, @bTransform, @bRadicals)
::cGroup    := PrepClause(@cGroup, @aFuncs, @bTransform, @bRadicals)
::cOrder    := PrepClause(@cOrder, @aFuncs, @bTransform, @bRadicals)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Execute
Executa a pesquisa

@return Nome da tabela temporária gerada
@author thiago.santos
@since 24/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Execute() CLASS DBObjSql
Local bTransform := {|cValor| Any2BDStr(&cValor) }
Local aFuncs     := BDFuncs()
Local cRet       := GetNextAlias()
Local cSelect0   := UnquotTran(@::cSelect,, @bTransform, @aFuncs)
Local cFrom0     := UnquotTran(@::cFrom,, @bTransform, @aFuncs)
Local cWhere0    := UnquotTran(@::cWhere,, @bTransform, @aFuncs)
Local cGroup0    := UnquotTran(@::cGroup,, @bTransform, @aFuncs)
Local cOrder0    := UnquotTran(@::cOrder,, @bTransform, @aFuncs)

BeginSql Alias cRet

	SELECT 
		%Exp:cSelect0%

	FROM 
		%Exp:cFrom0%

	WHERE 
		%Exp:cWhere0+" "+cGroup0+" "+cOrder0%

EndSql

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BDFuncs
Array com substituição de função para banco de dados

@return Array solicitada
@author thiago.santos
@since 27/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function BDFuncs()
Local aFuncs := {}

aAdd(aFuncs, { "CONC", {|aParams| Join(aParams, "+") } })

Return aFuncs

/*/{Protheus.doc} UnquotTran
Trata uma string aplicando um bloco de código de transformação sobre strings literais e sobre
trechos delimitados por '?',  que representa parâmetro

@param cStr, character, String a transformar
@param aParams, array, Parâmetors para subsituição. Itens do array no formato { nome, valor }.
@param bTransform, codeblock, Transformação a aplicar
@param aDelimIni, array, Array de delimitadores iniciais. só serão aceitos delimitadores de 1 caracter por enquanto
@param aDelimFim, array, Array de delimitadores finais. só serão aceitos delimitadores de 1 caracter por enquanto
@param cBlock, character, caracter delimitador de bloco de substituição. Padrão ?

@return character, String transformada
@author thiago.santos
@since 17/05/2013
@version 1.1

@description

Esta função é usada para montagem de strings principalmente para uso com dbSetFilter, seu intuito
é tratar questões como aspas, caracteres especiais e formatação de valores de forma transparanete,
por meio de uma sintaxe de substituição ( padrão ?)
Ex:

B1_CODPROD == ?M->B1_CODPROD?

O código delimitado por M->B1_CODPROD é substituído pelo valor da variável de memória B1_CODPROD, e é
formatado adequadamente para comparação. O resultado final será o seguinte, por exemplo:

B1_CODPROD == 'CODIGOPROD'

Pode-se colocar referência a qualquer variável visível dentro do escopo da função (campos e variáveis privadas, por exemplo)

Veja que variáveis locais não da função que chama UnquotTran não são visíveis neste escopo. Para estes casos
Utilize a função aParams, que irá declarar variáveis privadas internamente unicamente para a substituição.
Exemplo de aParams:

{ { MyLocalVar, 'VALOR' } }

Veja que MyLocalVar, a partir do momento que aParams é informado assim, pode ser referenciada dentro
dos blocos de substituição. aParams também pode ser usado para "esconder" o valor de alguma variável privada,
caso seja necessário, ou forjar nomes amigáveis para expressões de valor complexo. exemplo:

{ { "cLoteAte",	PadR(AllTrim(cLoteAte),Len(Criavar("SB2","B2_LOTE") ) ) } }

Veja que, para não ter que escrever toda a expressão que é longa direto na string a tratar, podemos
utilizar aParams e criar um "alias" para este valor, o que simplifica e agiliza processamento e manutenção
/*/
Function UnquotTran(cStr_, aParams, bTransform, aDelimIni, aDelimFim, cBlock)
Local cStr       := cStr_
Local cResult    := ""
Local cChar      := ""
Local nStart     := 1
Local nI         := 0
Local nPos       := 0
Local nLen       := Len(cStr)
Local nDelim
Local nDelimAt
Local nAux
Local nBlock

Default bTransform := bTransAdv
Default aDelimIni := {"'", '"'}
Default aDelimFim := aDelimIni
Default cBlock    := "?"
Default aParams   := {}
aDelimPos := Array(nDelim := Len(aDelimIni))

For nI := 1 To Len(aParams)
	cChar := aParams[nI, 1]
	Private &cChar := aParams[nI, 2]
Next

While !Empty(cStr)
	nBlock := at(cBlock, cStr)
	If nBlock == 0 //Se não houver mais nenhum delimitador de bloco, o proceso terminou
		cResult += cStr
		Exit
	Endif
	nDelimAt := 0
	For nI := 1 To nDelim
		nAux := At(aDelimIni[nI], cStr)
		If nAux > 0 .And. (nDelimAt == 0 .Or. nDelimAt > nAux)
			nDelimAt := nAux
			nPos := nI
		EndIf
	Next
	If nDelimAt == 0 .Or. nBlock < nDelimAt
		cResult += Left(cStr, nBlock - 1)
		cStr := SubStr(cStr, nBlock + 1)
		nI := 0
		nPos := 0
		cResult += ExtrParam(cStr, @nI, @bTransform, @cBlock, @aDelimIni, @aDelimFim)
		cStr := SubStr(cStr, nI + 1)
	Else
		cResult += Left(cStr, nDelimAt)
		cStr := SubStr(cStr, nDelimAt + 1)
		nDelimAt := at(aDelimFim[nPos], cStr)
		If nDelimAt == 0
			//Se não houver delimitador final, o processo terminou
			cResult += cStr
			Exit
		Else
			cResult += Left(cStr, nDelimAt)
			cStr := SubStr(cStr, nDelimAt + 1)
		Endif
	EndIf
EndDo

Return cResult

/*/{Protheus.doc} PrepClause
Prepara a string fazendo pré-substituições, tornando-a aplicável para o UnquotTran.
Esta função só tem necessidade de utilização quando houver "pseudo funções" ou "pseudo variáveis"
que precisam ser substituídas. Exemplo: CONC() Esta função é trocada pela concatenação de
 Strings de acordo com a sintaxe esperada e descrita em aFuncs

@author thiago.santos
@since 21/10/2013
@version 1.0

@param cStr, string, String a transformar
@param aFuncs, array, Identificadores e transformadores de funções, para tratamento multi-banco
@param bTransform, codeblock, Transformação a aplicar (padrão string segura em advpl)
@param bRadicals, codeblock, transformação do restante do código (padrão mantém sem alteração)
@param aDelimIni, array, Delimitadores iniciais. só serão aceitos delimitadores de 1 caracter por enquanto (padrão "')
@param aDelimFim, array, Delimitadores finais. só serão aceitos delimitadores de 1 caracter por enquanto (padrão "')
@param cBlock, character, Delimitador de bloco de subsittuição (padrão ?)
@param nIni, integer, posição inicial a validar. Utilização voltada para as chamadas recursivas
@param cSplit, character, caracter divisor. Utilize se precisar quebrar o resutlado em vários campos a partir de um caracter

@return character, cStr tratado.
/*/
Function PrepClause(cStr, aFuncs, bTransform, bRadicals, aDelimIni, aDelimFim, cBlock, nIni, cSplit)
Static cAlpha     := "ABCDEFGHIJKLMNOPQRSTUVWXYZ_"
Static cDigit     := "0123456789"
Static cCanFunc   := " 	" //Espaço e Tab
Static bParamTran := { |cStr| "?"+cStr+"?" }
Local cResult    := ""
Local aResult    := {}
Local cChar      := ""
Local cLastFun   := ""
Local nStart     := 1
Local nI         := 0
Local nPos       := 0
Local nStartFunc := 0
Local lSplitting := (cSplit != nil)
Local lParam     := .F.
Local nLen       := Len(cStr)

Default aDelimIni := {"'", '"'}
Default aDelimFim := aDelimIni
Default aFuncs    := {}
Default nIni      := 0
Default cBlock    := "?"
Default bTransform := bTransAdv
Default bRadicals := { |cStr| cStr }
nIni++
nStart := nIni

For nI := nIni To nLen
	cChar := SubStr(cStr, nI, 1)
	//Se o caracter for aceitável no nome de uma função, prepara o nome para futura comparação
	If Upper(cChar) $ cAlpha .Or. (!Empty(cLastFun) .And. cChar $ cDigit)
		If Empty(cLastFun)
			nStartFunc := nI
		EndIf
		cLastFun += Upper(cChar)
	//Aqui verifica-se  se o caracter atual é um parênteses
	//e se ele é precedido por uma função a tratar
	ElseIf cChar == "(" .and. !Empty(cLastFun) ;
		.And. (nPos := aScan(aFuncs, {|aFunc| (Len(aFunc) < 3 .Or. aFunc[3] == 0) .And. aFunc[1] == cLastFun })) > 0
	//
		cResult += Eval(bRadicals, SubStr(cStr, nStart, nStartFunc - nStart))
		aResult := PrepClause(@cStr, @aFuncs, @bTransform, @bRadicals, @aDelimIni, @aDelimFim, @cBlock, @nI, ",")
		cResult += Eval(aFuncs[nPos][2], aResult)
		nStart := nI+1
		cLastFun := ""
	//Se o caracter invalidar o nome de função recolhido até o momento
	//O nome de função é limpo e outras validações são executadas
	ElseIf !(cChar $ cCanFunc)
		If !(cChar $ "([") .And. (nPos := aScan(aFuncs, {|aFunc| Len(aFunc) > 2 .And. aFunc[3] == 1 .And. aFunc[1] == cLastFun })) > 0
			cResult += Eval(bRadicals, SubStr(cStr, nStart, nStartFunc - nStart))
			cResult += Eval(aFuncs[nPos,2])
			nStart := nI
		EndIf
		cLastFun := ""
		//Tratamento para parâmetros
		If cChar == cBlock
			//Acumula String livre de tratamento até o momento
			cResult += Eval(bRadicals, SubStr(cStr, nStart, nI - nStart))
			//Extrai parâmetro transformado
			cResult += ExtrParam(cStr, @nI, @bParamTran, @cBlock, @aDelimIni, @aDelimFim)
			nStart := nI + 1
		//Verifica-se se o caracter atual é o delimitador de Parâmetro
		ElseIf (nPos := aScan(aDelimIni, cChar)) > 0
			//Acumula String livre de tratamento até o momento
			cResult += Eval(bRadicals, SubStr(cStr, nStart, nI - nStart))
			//Extrai String transformada
			cResult += ExtrStr(cStr, @nI, @bTransform, aDelimFim[nPos])
			nStart := nI + 1
		//Aqui verifica-se se o caracter é um ) e se há caracter de divisão.
		//Se estas condições foram verdadeiras, então é o fim da leitura da String
		//E deve voltar para a chamada superior
		ElseIf cChar == ")" .And. lSplitting
			nStart := nI
			aAdd(aResult, cResult)
			Exit
		ElseIf lSplitting .And. cChar == cSplit
			aAdd(aResult, cResult)
			cResult := ""
			nStart := nI + 1
		EndIf
	EndIf
Next

If !Empty(cLastFun)
	If (nPos := aScan(aFuncs, {|aFunc| Len(aFunc) > 2 .And. aFunc[3] == 1 .And. aFunc[1] == cLastFun })) > 0
		cResult += Eval(bRadicals, SubStr(cStr, nStart, nStartFunc - nStart))
		cResult += Eval(aFuncs[nPos,2])
		nStart := nI
	EndIf
EndIf

nIni := MIN(nI, nLen)

If nStart <= nIni
	cResult += Eval(bRadicals, SubStr(cStr, nStart, nIni - nStart + 1))
EndIf

Return IIF(lSplitting, aResult, cResult)

/*/{Protheus.doc} ExtrParam

Extrai um parâmetro iniciado na posição informada

@param cStr, character, String a analisar
@param nIni, integer, Posição onde o parâmetro começa
@param bTransform, codeblock, Transformação a aplicar no parâmetro
@param cEndDelim, character, Delimitador final
@param aDelimIni, array, Delimitadores de String, para tratar strings contidas no parâmetro
@param aDelimFim, array, Delimitadores finais de String, para tratar strings contidas no parâmetro

@return character, Parâmnetro extraído e transformado

@author thiago
@since 25/05/2013
@version 1.0
/*/
Static Function ExtrParam(cStr_, nIni, bTransform, cEndDelim, aDelimIni, aDelimFim)
Local cStr       := cStr_
Local nI, nX
Local nPos       := 0
Local cRet       := ""
Local nDelim     := Len(aDelimIni)
Local nDelimAt
Local nBlock

If nIni > 0
	cStr := SubStr(cStr, nIni + 1)
Endif

While !Empty(cStr)
	nBlock := at(cEndDelim, cStr)
	If nBlock == 0 //Se não houver mais nenhum delimitador de bloco, o proceso terminou
		Exit
	Endif
	nDelimAt := 0
	For nX := 1 To nDelim
		nAux := At(aDelimIni[nX], cStr)
		If nAux > 0 .And. (nDelimAt == 0 .Or. nDelimAt > nAux)
			nDelimAt := nAux
			nPos := nX
		EndIf
	Next
	If nDelimAt == 0 .Or. nBlock < nDelimAt
		cRet += Left(cStr, nBlock - 1)
		nIni += nBlock
		Exit
	Else
		cRet += Left(cStr, nDelimAt)
		cStr := SubStr(cStr, nDelimAt + 1)
		nIni += nDelimAt
		nI := nDelimAt
		nDelimAt := at(aDelimFim[nPos], cStr)
		If nDelimAt == 0
			//Se não houver delimitador final, o processo terminou
			cRet := ""
			Exit
		Else
			cRet += Left(cStr, nDelimAt)
			cStr := SubStr(cStr, nDelimAt + 1)
			nIni += nDelimAt
		Endif
	EndIf
EndDo

If Empty(cRet)
	cRet := cEndDelim
Else
	cRet := Eval(bTransform, cRet)
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ExtrStr

Extrai uma String delimitada iniciada na posição informada

@param cStr String a analisar
@param nIni Posição onde a string começa
@param bTransform Transformação a aplicar na String extraída
@param cEndDelim Delimitador finalizador

@return String extraída e transformada

@author thiago
@since 25/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ExtrStr(cStr, nIni, bTransform, cEndDelim)
Local nI
Local cRet       := ""

For nI := nIni+1 To Len(cStr)
	If (SubStr(cStr, nI, 1)) == cEndDelim
		cRet := Eval(bTransform, SubStr(cStr, nIni, nI - nIni + 1))
		Exit
	EndIf
Next

nIni := nI

Return cret

//-------------------------------------------------------------------
/*/{Protheus.doc} Any2BDStr
Converte qualquer valor para uma representação Str do mesmo.
Tal representação é convertível para o formato original via macro execução.

@param uValor Valor a transformar em String

@return uValor convertido para String
@author thiago.santos
@since 03/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function Any2BDStr(uValor, cEnter, cLFeed, cQuot, cTransQuot, cTrue, cFalse)
Local uRet
Local cType      := ValType(uValor)
Local nDecs      := 0
Local nTst       := 0
Default cEnter := nil
Default cLFeed := nil
Default cQuot := "'"
Default cTransQuot :=  "''"
Default cTrue := "true"
Default cFalse := "false"

Do case
	Case cType == "N"
		nTst := uValor
		While nTst != Round(nTst, 0)
			nTst *= 10
			nDecs++
		End
		uRet := Alltrim(Str(uValor, 16, nDecs))
	Case cType == "D"
		uRet := cQuot+DTOS(uValor)+cQuot
	Case cType == "L"
		uRet := IIF(uValor, cTrue, cFalse)
	Otherwise	//Se não for nenhum dos acima considera como String (tipo C)
		If cEnter != nil
			uValor := StrTran(uValor, chr(13), cEnter)
		EndIf
		If cLFeed != nil
			uValor := StrTran(uValor, chr(10), cLFeed)
		EndIf
		uValor := StrTran(uValor, cQuot, cTransQuot)
		If FWGetAcento()
			uValor := SmNoAcento(uValor)
		EndIf
		uRet := cQuot+uValor+cQuot
EndCase

Return uRet

Function Any2DBStr(uValor, cEnter, cLFeed, cQuot, cTransQuot, cTrue, cFalse)

Return Any2BDStr(uValor, cEnter, cLFeed, cQuot, cTransQuot, cTrue, cFalse)

//-------------------------------------------------------------------
/*/{Protheus.doc} Any2Str
Converte qualquer valor para uma representação Str do mesmo.
Tal representação é convertível para o formato original via macro execução.

@param uValor Valor a transformar em String

@return uValor convertido para String
@author thiago.santos
@since 03/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Any2Str(uValor)
Static cEnter := "'+chr(13)+'"
Static cLFeed := "'+chr(10)+'"
Static cQuot  := "'"
Static cTransQuot   := "'+"+'"'+"'"+'"'+"+'" // '+"'"+'
Static cTrue        := ".T."
Static cFalse       := ".F."

Return Any2BDStr(uValor, cEnter, cLFeed, cQuot, cTransQuot, cTrue, cFalse)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetSelBlck

Retorna uma array utilizável na cláusula select

@param cTipo Identificador
@param uValue valor a transformar em bloco

@return Array tratada

@author thiago
@since 25/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetSelBlck(cTipo, uValue)

return { cTipo, {|| uValue } }

/*/{Protheus.doc} bdRadicals
Aplica a substituição de radicais para banco de dados

@param cStr String a tratar

@return String tratada
@author thiago.santos
@since 27/05/2013
@version 1.0
/*/
Static Function bdRadicals(cStr)
Local cRet       := cStr

cRet := StrTran(cRet, ".And.", " and ")
cRet := StrTran(cRet, ".Or.", " or ")
cRet := StrTran(cRet, "!=", "<>")
cRet := StrTran(cRet, "!", " not ")
cRet := StrTran(cRet, "->", ".")

Return cRet

/*/{Protheus.doc} ApplyFilter
Aplica o filtro especificado à tabela

@param cFilter, character, filtro a aplicar. Se for vazio, limpa o filtro atual
@param cTab, character, tabela onde o filtro deve ser aplicado. Padrão a tabela atual

@author thiago.santos
@since 04/09/2013
@version 1.0
/*/
Function ApplyFilter(cFilter, cTab, nIndex, nPos)
Default cTab := Alias()
Default nPos := 1

If ValType(nIndex) == "N"
	(cTab)->(dbSetorder(nIndex))
EndIf

If Empty(cFilter)
	(cTab)->(dbClearFilter())
Else
	(cTab)->(dbSetFilter(&("{|| "+cFilter+"}"), cFilter))
EndIf

If nPos == 1
	(cTab)->(dbGoTop())
Else
	(cTab)->(dbGoBottom())
EndIf

Return

Function SmField(cField, uValue)
Local uRet 

If PCount() == 2
	uRet := FieldPut(FieldPos(cField), uValue)
Else
	uRet := FieldGet(FieldPos(cField))
Endif

Return uRet