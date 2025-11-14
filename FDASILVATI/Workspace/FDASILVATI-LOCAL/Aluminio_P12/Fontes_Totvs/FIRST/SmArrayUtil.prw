#Include 'Protheus.ch'


/*/{Protheus.doc} SmIn
	Verifica se determinado valor está entre uma lista de outros
@author thiago.santos
@since 23/01/2014
@version 1.0
		
@param uValue, undefined, O valor a verificar
@param aValues, array, Lista de valores aceitos
@param bCompare, array, critério de comparação

@return boolean, se uValue está entre os valroes informados

/*/
Function SmIn(	uValue, aValues, bCompare)
Default bCompare := {|x| x == uValue}

Return aScan(aValues, bCompare) > 0

/*/{Protheus.doc} SmArrSum
	Efetua a soma de dois arrays, segundo a transformação especificada
@author thiago.santos
@since 06/03/2014
@version 1.0
		
@param aArr1, array, array onde os valores serão somados
@param aArr2, array, array de onde os valores a serem somados serão obtidos
@param nStart, integer, primeiro elemento a processar em aArr1 (padrão 1)
@param nEnd, integer, último elemento a processar em aArr1 (padrão Len(aArr1))
@param uTransformacao, undefined, Transformação a realizar (padrão, mesma posição)

@return array, uma referência para a primeira array

@description

A transformação especificada é a regra de conversão entre a posição da primeira array com a segunda,
a fim de fazer uma relação injetora de seus elementos (isto é, cada elementos de aArr1 será somado com
apenas um elemento de aArr2).
A padrão é a posição nI de aArr1 ser somada com a posição nI de aArr2, isto é, 1 com 1, 2 com 2, etc...
pode-se também especificar a palavra "MOD", no terceiro parâmetro. Se isso for feito, uma transformação modular
simples será aplicada. Suponha que aArr1 tenha 6 elementos enquanto aArr2 tenha 3 e usamos "MOD" como transformação.
O de-para entre elementos será feito da seguinte forma:
arr1[1] += arr2[1]
arr1[2] += arr2[2]
arr1[3] += arr2[3]
arr1[4] += arr2[1]
arr1[5] += arr2[2]
arr1[6] += arr2[3]
Claro que outras transformações podem ser usadas, tomando sempre cuidado para a mesma não estourar os limites do
segundo array

@example

//Somar todos elementos de aArr1 com o primeiro elemento de aArr2
SmArrSum(aArr1, aArr2,,, {|| 1 })
//Somar o primeiro elemento de aArr1 com o último de aArr2, o 2º de aArr1 com o penúltimo de aArr2, e assim por diante
SmArrSum(aArr1, aArr2,,, {|nI| Len(aArr2) - nI + 1 }) 

@see (links_or_references)

/*/
Function SmArrSum(aArr1, aArr2, nStart, nEnd, uTransformacao)
Local nI
Default nStart := 1
Default nEnd := Len(aArr1)
Default uTransformacao := { |nI| nI }

If ValType(uTransformacao) == "C"
	uTransformacao := Upper(uTransformacao)
	IF uTransformacao == "MOD"
		uTransformacao := { |nI| 1 + ((nI - 1) % Len(aArr2)) }
	EndIf
EndIf
For nI := nStart To nEnd
	aArr1[nI] += aArr2[Eval(uTransformacao, nI)]
Next

Return aArr1

/*/{Protheus.doc} SmArrComp
	Compara duas arrays, e retorna o resultado de acordo com a comparação de seus elementos e sub-elementos
@author thiago.santos
@since 15/03/2014
@version 1.0
		
@param aArr1, array, primeira array
@param aArr2, array, segunda array
@param bCompare, codeblock, critério de comparação entre dois elementos que não sejam do tipo array

/*/
Function SmArrComp(aArr1, aArr2, bCompare)
Local lRet       := .F.
Local nI
Default bCompare := {|u1, u2| u1 == u2 }

If Len(aArr1) == Len(aArr2)
	For nI := 1 To Len(aArr1)
		If ValType(aArr1[nI]) != ValType(aArr2[nI])
			Exit
		ElseIf ValType(aArr1[nI]) == "A"
			If !SmArrComp(aArr1[nI], aArr2[nI])
				Exit
			EndIf
		ElseIf !Eval(bCompare, aArr1[nI], aArr2[nI])
			Exit 
		EndIf
	Next
	If nI > Len(aArr1)
		lRet := .T.
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} SmArrPesq
	Pesquisa em um array e retorna o valor desejado
@author thiago.santos
@since 15/03/2014
@version 1.0
		
@param aArray, array, array a pesquisar
@param uPesq, array, pesquisa a efetuar. Se for numérico, a busca é feita na posição indicada e é necessário o terceiro parâmetro
@param uValue, undefined, é necessário informar caso uPesq seja numérico, para definir qual valor buscar
@param uRetArr, undefined, Define o retorno.  Se numérico, é a posição que será retornada. Se for um bloco de código, ele é executado recebendo a linha como parametro. Se não, ele retorna a própria linha encontrada
@param uDefault, undefined, define o valor default caso nada seja encontrado

/*/
Function SmArrPesq(aArray, uPesq, uValue, uRetArr, uDefault)
Local bPesq := IIF(valType(uPesq) == "N", {|aLine| aLine[uPesq] == uValue}, uPesq)
Local cType := ValType(uRetArr)
Local nPos := aScan(aArray, bPesq)
Local uRet

If nPos > 0
	If cType == "B"
		uRet := Eval(uRetArr, aArray[nPos])
	ElseIf cType == "N"
		uRet := aArray[nPos, uRetArr]
	Else
		uRet := aArray[nPos]
	Endif
Else
	uRet := uDefault
EndIf

Return uRet

/*/{Protheus.doc} SmArrRem
	Remove do array os itens que atendem a condição especificada
@author thiago.santos
@since 10/09/2014
@version 1.0
		
@param aArray, array, array a tratar
@param bCond, codeblock, condição a validar

@return boolean, se foi ou não removido algum item

/*/
Function SmArrRem(aArray, bCond)
Local nDel       := 0
Local nI         := 1
Local nLen       := Len(aArray)

While nI <= nLen - nDel
	If Eval(bCond, aArray[nI])
		nDel++
		aDel(aArray, nI)
	Else
		nI++
	EndIf
End

aSize(aArray, nLen - nDel)

Return (nDel > 0)

/*/{Protheus.doc} SmArrJoin
	Adiciona os itens da segundo array à primeira
@author thiago.santos
@since 24/01/2015
@version 1.0
		
@param aArray1, array, array onde os itens serão adicionados
@param aArray2, array, array de onde os itens serão obtidos

@return boolean, se foi ou não adicionado algum item

/*/
Function SmArrJoin(aArray1, aArray2)
Local nLen       := Len(aArray2)
Local nI

For nI := 1 To nLen
	aAdd(aArray1, aArray2[nI])
Next

Return (nLen > 0)

Function SmArrAgreg(aArray, bOperacao, uIni)
Local uRet := uIni
Local nI

For nI := 1 To Len(aArray)
	Eval(bOperacao, aArray[nI], @uRet)
Next

Return uRet