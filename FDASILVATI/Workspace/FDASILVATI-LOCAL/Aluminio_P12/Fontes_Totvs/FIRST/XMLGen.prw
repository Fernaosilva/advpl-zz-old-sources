#include 'totvs.ch'
#include 'Xmlgen.ch'
#include 'ISAMQry.ch'


/*/{Protheus.doc} XMLGenerator
	Gerador de arquivo XML e de outros formatos de texto que se baseia em um arquivo de layout CSV
@author thiago.santos
@since 27/08/2013
@version 1.0

@description

O arquivo gerado é totalmente baseado nas informações do layout informado.
O layout deve ter os saeguintes campos:

1	CODE		:	Um código único para identificar aquele elemento de exportação
2	NAME		:	Nome do elemento. No caso de XML, será o nome da tag.
3	VALUE		:	Expressão advpl que define o valor do elemento.
4	PARENT		:	Código do Elemento Pai.
5	BASE_TABLE	:	Tabela base a ser percorrida para a geração dos elementos. No caso, o elemento será repetido de acordo com o número de registros percorridos.
6	TYPE		:	Tipo do elemento, que pode ser:
•	TAG			:	Tag de XML.
•	ATTRIBUTE	:	Atributo de XML. É obrigatório que este tipo de elemento possua elemento pai.
•	LINE		:	Linha, utilizado para montagem de arquivos de exportação do tipo texto delimitado ou posicionado.
•	FIELD		:	Campo, utilizado para montagem de arquivos de exportação do tipo texto delimitado ou posicionado. Se o arquivo for de texto delimitado, será necessário concatenar o delimitador na expressão do campo VALUE.
7	SIZE		:	Tamanho do campo, que será utilizado pelo TypeTreat determinado nas configurações da exportação. O campo deve estar no formado TAMANHO,CASAS_DECIMAIS. Exemplo: 15,2
8	FILTER		:	Expressão de filter a ser utilizado na tabela base, caso exista. Para referenciar variáveis de parâmetro ou processar qualquer código advpl, pode-se utilizar a sintaxe ?MV_PARNN?.
9	WHEN		:	Expressão advpl para uma regra geral que definirá quando o elemento será processado. Deve retornar verdadeiro ou falso. Em particular, há uma variável privada chamada aSelecteds, que irá conter os registros selecionados pelo usuário durante a pesquisa. Seus elementos são os mesmos definidos pelas tags HEADER, no arquivo de GenExport.xml. Abaixo segue um exemplo de validação desta lista:
					aScan(aSelecteds, {|row| row[1] == F2_DOC}) > 0
10	HIDEEMPTY	:	No caso de tags ou atributos de XML, determina se o elemento será impresso mesmo que o valor dele seja vazio.
11	ORDER		:	Ordem a ser utilizada caso alguma tabela seja percorrida para a geração dos elementos.
 
Para um exemplo de uso consulte o fonte XMLEXP do chamado THMHYJ, além dos respectivos csv de layout

/*/
CLASS XMLGenerator

DATA aXMLStru
DATA cError
DATA aTypeTreat
DATA nBuffer
DATA cIdent
DATA cQuebra

METHOD New(cCSVModel, aTypeTreat, nBuffer) CONSTRUCTOR
METHOD Generate(cFile)

ENDCLASS



/*/{Protheus.doc} New
	cONSTRUTOR
@author thiago.santos
@since 27/08/2013
@version 1.0

@param cCSVModel, character, Caminho do modelo CSV a utilizar
@param aTypeTreat, array, Array com padrão de conversão de tipos
@param nBuffer, numérico, tamanho do Buffer para geração do arquivo (padrão 4k) 
@param cIdent, character, Caracteres usados para identação do documento, se houver
@param cQuebra, character, Caracteres usados para quebra de linha no documento, se houver

/*/
METHOD New(cCSVModel, aTypeTreat, nBuffer, cIdent, cQuebra) CLASS XMLGenerator
Local cError     := ""

Default cIdent := ""
Default cQuebra := ""

self:aXMLStru := ParseModel(cCSVModel, @cError)
self:cError := cError
self:aTypeTreat := aTypeTreat
self:nBuffer := nBuffer
self:cIdent := cIdent
self:cQuebra := cQuebra

Return


/*/{Protheus.doc} Generate
	Gera o arquivo de exportação
@author thiago.santos
@since 27/08/2013
@version 1.0

@param cFile, character, Nome do arquivo a gerar

/*/
METHOD Generate(cFile) CLASS XmlGenerator
Local aContent   := {}
Local cError     := ""
Local oWriter    := BufferedWriter():New(cFile, self:nBuffer)
Local lRet

Private oProgress
Private aCadFil := FWFilManut( cFilAnt )
lRet := ProcNodes(self:aXMLStru, aContent, @oWriter, @cError, self:aTypeTreat, self:cIdent, self:cQuebra)

self:cError := cError
oWriter:Close()
If !Empty(cError)
	FErase(cFile)
EndIf

Return lRet

/*/{Protheus} ProcNodes

Processa uma lista de nós de estrutura para geração de XML

@return XML gerado

@author thiago
@since 13/06/2013
@version 1.0
/*/
Static Function ProcNodes(aElements, aContent, oWriter, cError, aTypeTreat, cIdent, cQuebra)
Local lRet       := .F.
Local lError     := .F.
Local bError     := { |e| cError := ConcStr(cError, STR0005+Alltrim(Str(aElement[11],10,0))+":"+e:Description+CRLF), lError := .T. }
Local aArea
Local nCont
Local cElement
Local aElement
Local nI

For nI := 1 To Len(aElements)
	aElement := aElements[nI]

	If !Empty(aElement[3]) //BASE_TABLE
		BEGIN SEQUENCE
			aArea := GetAreas({aElement[3]})
			dbSetOrder(aElement[9])

			If !Empty(aElement[6]) //FILTER

				cFilter := UnquotTran(aElement[6]) //FILTER
				nCont := XSELECT #COUNT(.T.) FROM (TAB &aElement[3] WHERE &cFilter ORDER aElement[9])
				dbSetFilter(&("{|| "+cFilter+" }"), cFilter)
			EndIf
			dbGoTop()
		END SEQUENCE
		ErrorBlock(bError)

		If !lError
			If oProgress == nil
				oProgress := FISProgress():New({|| lRet := EachNode(aElement, @aContent, @oWriter, @cError, aTypeTreat, nCont, 1, cIdent, cQuebra) .Or. lRet },"Processando...")
				oProgress:Activate(.T.)
				oProgress := nil
			Else
				lRet := EachNode(aElement, @aContent, @oWriter, @cError, aTypeTreat, nCont, 2, cIdent, cQuebra) .Or. lRet
			EndIf
		EndIf
		RestAreas(aArea)
	Else
		lRet := ProcNode(aElement, @aContent, @oWriter, @cError, aTypeTreat, cIdent, cQuebra) .Or. lRet
	EndIf

Next

Return lRet

/*/{Protheus} EachNode

Processa o nó especificado com repetição

@author thiago
@since 13/06/2013
@version 1.0

@param aElement, array, Array com o nó atual a gerar
@param aContent, array, Array com o conteúdo processado parcial, caso o mesmo não possa ser gravado diretamente no arquivo
@param oWriter, Writer, Instância de Writer para escrever o arquivo a gerar
@param cError, character, Log de erro cumulativo
@param aTypeTreat, array, Array com padrão de conversão de tipos
@param nCont, integer, Contagem de registros a processar, para setagem de barra de progresso
@param nProgress, integer, ìndice da barra de progresso (1 - Elemento, 2 - Sub-elemento)
@param cIdent, character, caracteres de identação
@param cQuebra, character, caracteres de quebra e linha
@return XML gerado
/*/
Static Function EachNode(aElement, aContent, oWriter, cError, aTypeTreat, nCont, nProgress, cIdent, cQuebra)
Local lRet       := .F.
Local cCont      := Alltrim(Str(nCont, 10,0))
Private nPos       := 0

If nProgress == 1
	oProgress:Set1Progress(nCont)
Else
	oProgress:Set2Progress(nCont)
EndIf

While (aElement[3])->(!Eof())
	If nProgress == 1
		nPos++
		oProgress:Inc1Progress("Processando...",Str(nPos,15, 0)+"/"+cCont)
	Else
		nPos++
		oProgress:Inc2Progress("Processando sub-elementos...","Aguarde")
	EndIf
	lRet := ProcNode(aElement, @aContent, @oWriter, @cError, aTypeTreat, cIdent, cQuebra) .Or. lRet
	dbSelectArea(aElement[3])
	If Empty(cError)
		(aElement[3])->(dbSkip())
	Else
		Exit
	EndIf
End

If nProgress == 1
	oProgress:Close()
EndIf

Return lRet

/*/{Protheus} ProcNode

Processa o nó especificado

@author thiago
@since 13/06/2013
@version 1.0

@param aElement, array, Array com o nó atual a gerar
@param aContent, array, Array com o conteúdo processado parcial, caso o mesmo não possa ser gravado diretamente no arquivo
@param oWriter, Writer, Instância de Writer para escrever o arquivo a gerar
@param cError, character, Log de erro cumulativo
@param aTypeTreat, array, Array com padrão de conversão de tipos
@param cIdent, character, caracteres de identação
@param cQuebra, character, caracteres de quebra e linha
@return XML gerado
/*/
Static Function ProcNode(aElement, aContent, oWriter, cError, aTypeTreat, cIdent, cQuebra)
Local bError     := { |e| cError := ConcStr(cError, STR0005+Alltrim(Str(aElement[11],10,0))+":"+e:Description+CRLF), lError := .T. }
Local cElement   := ""
Local cContent   := ""
Local lRet       := .F.
Local lWhen      := .T.
Local nI

If aElement[2] == "PRECO_APLICADO"
	conout("tadã")
EndIf

BEGIN SEQUENCE
	lWhen := Empty(aElement[7]) .Or. &(aElement[7]) //WHEN
END SEQUENCE
ErrorBlock(bError)

If lWhen
	IF !Empty(aElement[5]) //VALUE
		If aElement[4] $ "ATTRIBUTE;ATR;TAG"
			cElement += XmlEscape(aElement, @cError, aTypeTreat)
		ElseIf aElement[4] $ "FIELD;CSVFIELD"
			cElement += TreatValue(aElement, aTypeTreat, aElement)
		EndIf
	EndIf

	If !Empty(cElement) .or. !aElement[8]
		If aElement[4] $ "ATTRIBUTE;ATR"
			atail(aContent)[2] := atail(aContent)[2]+" "+aElement[2]+"='"+cElement+"'"
		ElseIf aElement[4] == "TAG"
			For nI := 1 To Len(aContent)
				If !aContent[nI][3]
					aContent[nI][3] := .T.
					If aContent[nI][1] == "TAG"
						oWriter:Write(Replicate(cIdent, nI-1)+"<"+aContent[nI][2]+">"+cQuebra)
					EndIf
				EndIf
			Next
			lRet := !Empty(cElement)
		ElseIf aElement[4] $ "FIELD;CSVFIELD"
			oWriter:Write(cElement)
			lRet := !Empty(cElement)
		EndIf
	EndIf

	aAdd(aContent, {aElement[4], aElement[2], .F. })
	If Len(aElement[10]) > 0 //CHILDREN
		lRet := ProcNodes(aElement[10], @aContent, @oWriter, @cError, aTypeTreat, cIdent, cQuebra) .Or. lRet
	EndIf
	If lRet .Or. !aElement[8]
		If aElement[4] == "TAG"
			If lRet
				If !aTail(aContent)[3]
					oWriter:Write(Replicate(cIdent, Len(aContent)-1)+"<"+aTail(aContent)[2]+">")
				EndIf
				If Empty(cElement)
					oWriter:Write(Replicate(cIdent, Len(aContent)-1)+"</"+aElement[2]+">"+cQuebra)
				Else
					oWriter:Write(cElement+"</"+aElement[2]+">"+cQuebra)
				EndIf
			Else
				oWriter:Write(Replicate(cIdent, Len(aContent)-1)+"<"+aTail(aContent)[2]+"/>"+cQuebra)
			EndIf
			lRet := .T.
		ElseIf aElement[4] $ "CSVLINE;LINE"
			oWriter:Write(CRLF)
		EndIf
	EndIf
	aSize(aContent, Len(aContent)-1)
EndIf

Return lRet

/*/{Protheus} ParseModel

Lê um CSV com a definição de geração de um XML e retorna a estrutura de geração

@author thiago
@since 13/06/2013
@version 1.0

@param cCSVModel, character, Nome do arquivo CSV de layout
@param cError, character, Log de erro a preencher
@return array, Estrutura carregada do CSV
/*/
Static Function ParseModel(cCSVModel, cError)
Local aStru      := {{},{},{}}
Local aRet

If File(cCSVModel)
	aRet       := ImpDelim(cCSVModel, ";", ;
						,{|aLine, nLine, cTabela| VldCSVXML(aLine, nLine, @cError) } ;
						,{|aLine, nLine, cTabela, aCampos| LinCSVXML(aLine, nLine, aCampos, aStru, @cError) } ;
						)
Else
	cError := STR0011
EndIf

Return aStru[2]

/*/{Protheus} VldCSVXML

Valida as linhas do CSV e define se são válidas

@author thiago
@since 13/06/2013
@version 1.0

@param aLine, array, linha atual do arquivo
@param nLine, integer, número da linha atual do arquivo
@param cError, character, log de erro a preencher
@return boolean, Verdadeiro se válido, falso se não
/*/
Static Function VldCSVXML(aLine, nLine, cError)
Local lRet       := .T.
Local nI
Local aFound

If nLine == 1
	aFound := {}
	For nI := 1 To Len(aLine)
		If aLine[nI] $ "CODE;NAME;PARENT;BASE_TABLE;TYPE;VALUE;FILTER;WHEN;HIDEEMPTY;ORDER;SIZE"
			If aScan(aFound, aLine[nI]) > 0
				cError += STR0005+Alltrim(Str(nLine, 10,0))+STR0007
				lRet := .F.
				Exit
			Else
				aAdd(aFound, aLine[nI])
			EndIf
		Else
			cError += STR0005+Alltrim(Str(nLine, 10,0))+STR0008
			Exit
		EndIf
	Next
	If lRet .And. Len(aFound) != 11
		cError += STR0005+Alltrim(Str(nLine, 10,0))+STR0009
		lRet := .F.
	EndIf
EndIf

Return lRet

/*/{Protheus} LinCSVXML

Recebe a linha de um CSV e incrementa um array de estrutura para geração de XML

@author thiago
@since 13/06/2013
@version 1.0

@param aLine, array, linha atual do arquivo
@param nLine, integer, número da linha atual do arquivo
@param aCampos, array, Array com mapeamento campos lidos do csv
@param aStru, array, Estrutura a carregar do CSV de layout
@param cError, character, log de erro a preencher
@return boolean, Verdadeiro se válido, falso se não
/*/
Static Function LinCSVXML(aLine, nLine, aCampos, aStru, cError)
Local lRet       := .T.
Local cCode      := aLine[aScan(aCampos, "CODE")]
Local cParent    := aLine[aScan(aCampos, "PARENT")]
Local cType      := aLine[aScan(aCampos, "TYPE")]
Local aElement
Local aPos
Local nPos

IF !(cType $ "TAG;ATTRIBUTE;ATR;CSVLINE;LINE;CSVFIELD;FIELD") .Or. ";" $ cType
	cError += STR0005+Alltrim(Str(nLine, 10,0))+": "+STR0010
	lRet := .F.
ElseIf !Empty(cParent)
	If (nPos := aScan(aStru[1], {|aItem| cParent == aItem[1] } )) == 0
		cError += STR0005+Alltrim(Str(nLine, 10,0))+": "+STR0001
		lRet := .F.
	Else
		aPos := aClone(aStru[1][nPos][2])
		aElement := GetElement(aStru[2], aPos)
		If !(aElement[4] $ "TAG;CSVLINE;LINE") 
			cError += STR0005+Alltrim(Str(nLine, 10,0))+": "+STR0002
			lRet := .F.
		Else
			aElement := aElement[10]
		Endif
	EndIf
ElseIf cType $ "ATTRIBUTE;ATR;CSVFIELD;FIELD"
	cError += STR0005+Alltrim(Str(nLine, 10,0))+": "+STR0003
	lRet := .F.
Else
	aPos := {}
	aElement := aStru[2]
EndIf

If lRet
	If aScan(aStru[1], {|aItem| cCode == aItem[1] } ) > 0
		cError += STR0005+Alltrim(Str(nLine, 10,0))+": "+STR0004
		lRet := .F.
	Else
		aAdd(aElement, {cCode, ;	//1 - CODE
						aLine[aScan(aCampos, "NAME")], ; //2
						aLine[aScan(aCampos, "BASE_TABLE")], ; //3
						cType, ; //4
						aLine[aScan(aCampos, "VALUE")], ; //5
						aLine[aScan(aCampos, "FILTER")], ; //6
						aLine[aScan(aCampos, "WHEN")], ; //7
						Upper(Left(aLine[aScan(aCampos, "HIDEEMPTY")], 1)) != "F", ; //8
						int(Val(aLine[aScan(aCampos, "ORDER")])), ; //9
						{},; //10 - Children
						nLine,; //11 - nLinha
						&("{ "+aLine[aScan(aCampos, "SIZE")]+"}") })
		aAdd(aPos, Len(aElement))
		aAdd(aStru[1], {cCode, aPos })
	EndIf
EndIf

Return lRet

/*/{Protheus} GetElement

Retorna o elemento solicitado da estrutura de layout 

@author thiago
@since 13/06/2013
@version 1.0

@param aStru, array, Estrutura de layout de geração
@param aPos, array, Array com índices de posicionamento da estrutura
@return array, Elemento carregado da estrutura
/*/
Static Function GetElement(aStru, aPos)
Local aChildren  := aStru
Local nI

For nI := 1 To Len(aPos)
	aRet := aChildren[aPos[nI]]
	aChildren := aRet[10]
Next

Return aRet

/*/{Protheus} XmlEscape

Tratamento de escape para caracteres reservados do xml

@param aElement Elemento aqual do xml
@param cError Parâmetro de saída para mensagens de erro
@param aTypeTreat, array, Array com padrão de conversão de tipos

@return character, String tratada

@author thiago
@since 16/06/2013
@version 1.0
/*/
Static Function XmlEscape(aElement, cError, aTypeTreat)
Local bError     := { |e| cError := ConcStr(cError, STR0005+Alltrim(Str(aElement[11],10,0))+":"+e:Description+CRLF) }
Local cRet       := ""

BEGIN SEQUENCE

cRet := TreatValue(aElement, aTypeTreat)

If ValType(cRet) != "C"
	cRet := ""
	cError += STR0005+Alltrim(Str(aElement[11], 10,0))+": "+STR0006
Else
	cRet := Alltrim(cRet)
	cRet := StrTran(cRet, "&", "&amp;")
	cRet := StrTran(cRet, "<", "&lt;")
	cRet := StrTran(cRet, ">", "&gt;")
	cRet := StrTran(cRet, "'", "&apos;")
	cRet := StrTran(cRet, '"', "&quot;")
EndIf

END SEQUENCE
Errorblock(bError)

Return cRet

/*/{Protheus} TreatValue

Trata valor de acordo com o array de tratamento de tipo

@param aElement Elemento aqual do xml
@param aTypeTreat, array, Array com padrão de conversão de tipos

@return character, String tratada

@author thiago
@since 16/06/2013
@version 1.0
/*/
Static Function TreatValue(aElement, aTypeTreat)
Local uValue     := &(aElement[5])
Local aDim       := aElement[12]
Local cType      := ValType(uValue)
Local nPos
Local cRet

If Empty(uValue) .And. aElement[8]
	cRet := ""
Else
	nPos := aScan(aTypeTreat, {|aLine| aLine[1] == cType })
	If nPos == 0
		cRet := uValue
	Else
		cRet := Eval(aTypeTreat[nPos][2], uValue, aDim)
	EndIf
EndIf

Return cRet

/*/{Protheus.doc} ConcStr
Concatena uma String tratando a ocorrência de estouro do tamanho máximo

@param cStr String original
@param cNewStr Novo conteúdo a acumular

@return cRet String concatenada
@author thiago.santos
@since 21/06/2013
@version 1.0
/*/
Function ConcStr(cStr, cNewStr)
Local cRet
If Len(cStr) + Len(cNewStr) < 1073741824
	cRet := cStr + cNewStr
Else
	cRet := cStr + Left(cNewStr, 1073741824 - Len(cStr))
EndIf

Return cRet

Function ICase(aCases)
Local nFCase     := Len(aCases)
Local lOtherWise := (nFCase % 2 == 1)
Local lRet       := .F.
Local uRet
Local nI

If lOtherWise
	nFCase--
EndIf

For nI := 1 To nFCase STEP 2
	If (lRet := aCases[nI])
		uRet := aCases[nI+1]
		Exit
	EndIf
Next

If !lRet .And. lOtherWise
	uRet := aTail(aCases)
EndIf

Return uRet

	
/*/{Protheus.doc} dbSum
	Aplica uma soma em todos os elementos que confiram com a chave especificada
@author thiago.santos
@since 27/08/2013
@version 1.0
		
@param cTabela, character, alias da tabela a processar
@param nIndice, integer, índice a utilizar
@param cFiltro, character, Chave de índice a comparar
@param cExpr, character, Expressão advpl a processar e somar

@return numeric, a soma do processamento de cExpr

/*/
Function dbSum(cTabela, nIndice, cFiltro, cExpr)
Local aAreas     := GetAreas({ cTabela })
Local nRet       := 0
Local cKey       := xFilial(ctabela)+cFiltro

dbSetOrder(nIndice)
dbSeek(cKey)

While !Eof() .And. &(IndexKey()) = cKey
	nRet += &cExpr
	(cTabela)->(dbSkip())
End

RestAreas(aAreas)
Return nRet

/*/{Protheus.doc} dbAvg
	Aplica uma média em todos os elementos que confiram com a chave especificada
@author thiago.santos
@since 27/08/2013
@version 1.0
		
@param cTabela, character, alias da tabela a processar
@param nIndice, integer, índice a utilizar
@param cFiltro, character, Chave de índice a comparar
@param cExpr, character, Expressão advpl a processar e somar

@return numeric, a média do processamento de cExpr

/*/
Function dbAvg(cTabela, nIndice, cFiltro, cExpr, cDivisor)
Local aAreas     := GetAreas(cTabela)
Local nRet       := 0
Local nDivisor   := 0
Local cKey       := xFilial(ctabela)+cFiltro
Local nAux

dbSetOrder(nIndice)
dbSeek(cKey)

Default cDivisor := "1"

While !Eof() .And. &(IndexKey()) = cKey
	nRet += &cExpr * (nAux := &cDivisor)
	nDivisor += nAux
End

If nDivisor > 0
	nRet /= nDivisor
EndIf

RestAreas(aAreas)
Return nRet

/*/{Protheus} Any2Str
Converte qualquer valor para uma representação Str do mesmo.
Tal representação é convertível para o formato original via macro execução.

@param uValor Valor a transformar em String

@return uValor convertido para String
@author thiago.santos
@since 03/05/2013
@version 1.0
/*/
Static Function Any2Str(uValor)
Static cEnter := "'+chr(13)+'"
Static cLFeed := "'+chr(10)+'"
Static cQuot  := "'"
Static cTransQuot   := "'+"+'"'+"'"+'"'+"+'" // '+"'"+'
Static cTrue        := ".T."
Static cFalse       := ".F."

Return Any2BDStr(uValor, cEnter, cLFeed, cQuot, cTransQuot, cTrue, cFalse)

/*/{Protheus} JustChars
Retorna apenas os caracteres aceitos da String

@param cStr, character, String a tratar
@param cAccept, character, Caracteres aceitos

@return character, String tratada

@author thiago.santos
@since 03/05/2013
@version 1.0
/*/
Function JustChars(cStr, cAccept)
local cRet := ""
Local nI := 0
Local cChar := ""

For nI := 1 to Len(cStr)
	If (cChar := Substr(cStr, nI, 1))$cAccept
		cRet += cChar
	Endif
Next
Return cRet