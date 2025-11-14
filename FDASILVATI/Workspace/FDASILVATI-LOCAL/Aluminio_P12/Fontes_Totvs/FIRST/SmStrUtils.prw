#Include 'Protheus.ch' 
#Include 'SmStrUtils.ch'
#Include 'ISAMQry.ch'

Static cBlank
Static cPunctuation

/*/{Protheus.doc} Str2File 
Grava o conteúdo de uma string no arquivo informado
@author Thiago Santos
@since 23/09/2013
@version 1.0

@param cExpression, character, Expressão a gravar
@param cFilename, character, Nome do arquivo texto
@param nFlag, integer, flags de comportamento

@description

Esta função grava o conteúdo de uma string em um arquivo texto, sobrescrevendo-o ou adicionando ao final
O parâmetro nFlag aceita os seguitnes valores:

0 ou .F. - O arquivo é sobrescrito ou o arquivo é criado caso não exista
1 ou .T. - A string é adicionada ao fim do arquivo ou o arquivo é criado caso não exista
/*/
Function Str2File(cExpression, cFileName, nFlag)
Local nHandle
Local lAppend
Local oWriter
Default nFlag := 0

If ValType(nFlag) == "L"
	nFlag := IIF(nFlag, 1, 0)
EndIf
lAppend := (B_And(nFlag, 1) == 1)

oWriter := BufferedWriter():New(FileWriter():New(cFileName, lAppend))
oWriter:Write(cExpression)

Return oWriter:Close()

/*/{Protheus.doc} ForbbidChr
Trata a proibição do informe de determinados caracteres na expressão passada por parâmetro
@author Thiago Santos
@since 23/09/2013
@version 1.0

@param cExp, character, Expressão a validar
@param cForbidden, character, Caracteres proibidos

@return boolean, verdadeiro se cExp é válido, falso caso contrário
/*/
Function ForbbidChr(cExp, cForbidden)
Local lErr       := .F.
Local cErr
Local nI

For nI := 1 To Len(cForbidden)
	If lErr := (SubStr(cForbidden, nI, 1) $ cExp)
		Exit
	EndIf
Next

If lErr
	cErr := TrtForbbid(Left(cForbidden, 1))
	For nI := 2 To Len(cForbidden) - 1
		cErr += ", "+TrtForbbid(SubStr(cForbidden, nI, 1))
	Next
	If Len(cForbidden) >= 2 .And. Len(cForbidden) == nI
		cErr += " e "+TrtForbbid(Right(cForbidden, 1))
	EndIf
	HELP(2,"FORBIDDEN",STR0001+CRLF+cErr,STR0002) //"Os seguintes caracteres não são permitidoes neste campo: "#"Informe um valor que não contenha estes caracteres"
EndIf

Return !lErr

/*/{Protheus.doc} TrtForbbid
Trata a descrição do caracter proibido, para facilitar o entendimento do usuário
@author Thiago Santos
@since 23/09/2013
@version 1.0

@param cExp, character, Expressão a validar
@param cForbidden, character, Caracteres proibidos

@return boolean, verdadeiro se cExp é válido, falso caso contrário
/*/
Static Function TrtForbbid(cChar)
Local cRet

If cChar == '"'
	cRet := STR0003
ElseIf cChar == "'"
	cRet := STR0004
ElseIf cChar == ","
	cRet := STR0005
ElseIf cChar == " "
	cRet := STR0006
Else
	cRet := cChar
EndIf

Return cRet

/*/{Protheus.doc} Inverte
	Inverte uma string numérica (0 vira 9, 1 vira 8, etc..)
@author Eduardo Riera
@since 18/06/2006
@version 1.0

@param uCpo, character, String a inverter

@return character, String invertida

/*/
Function Inverte(uCpo)

Local cCpo  := uCpo
Local cRet  := ""
Local cByte	:= ""
Local nAsc  := 0
Local nI    := 0
Local aChar	:= {}
Local nDiv	:= 0


Aadd(aChar,	{"0", "9"})
Aadd(aChar,	{"1", "8"})
Aadd(aChar,	{"2", "7"})
Aadd(aChar,	{"3", "6"})
Aadd(aChar,	{"4", "5"})
Aadd(aChar,	{"5", "4"})
Aadd(aChar,	{"6", "3"})
Aadd(aChar,	{"7", "2"})
Aadd(aChar,	{"8", "1"})
Aadd(aChar,	{"9", "0"})

For nI:= 1 to Len(cCpo)
	cByte := Upper(Subs(cCpo,nI,1))
	If (Asc(cByte) >= 48 .And. Asc(cByte) <= 57) .Or. ;	// 0 a 9
		(Asc(cByte) >= 65 .And. Asc(cByte) <= 90) .Or. ;	// A a Z
		Empty(cByte)	// " "
		nAsc	:= Ascan(aChar,{|x| x[1] == cByte})
		If nAsc > 0
			cRet := cRet + aChar[nAsc,2]	// Funcao Inverte e chamada pelo rdmake de conversao
		EndIf
	Else
	// Caracteres <> letras e numeros: mantem o caracter
		cRet := cRet + cByte
	EndIf
Next

Return(cRet)

/*/{Protheus.doc} IsNumeric
Função para verificar se a expressão recebida por parâmetro é composta apenas por números.

@author Rafael Santos Machado
@since 27/02/2014
@version 1.0 
/*/

Function IsNumeric(cExp)
Local cNumeros  := "0123456789" 
Local nCont     := 0
Local cNum      := Alltrim(cExp)
Local lRet      := !Empty(cNum)

For nCont := 1 To Len(cNum)
    If !(SubStr(cNum,nCont,1) $ cNumeros)    
		lRet := .F.
		Exit
    EndIf
Next nCont

Return lRet

/*/{Protheus.doc} SmJustDig
Retorna apenas os números da string

@param cValue, character, string a ser tratada
@return character, todos os caracteres numéricos de cValue
@author Thiago Oliveira Santos
@since 24/03/2014
@version 1.0 
/*/
Function SmJustDig(cValue)

Return JustChars(cValue, "0123456789")

/*/{Protheus.doc} SmCSVStr
	Prepara um texto para ser inserido em um CSV
@author Thiago Oliveira Santos
@since 20/02/2014
@version 1.0

@param cInfo, character, informação a tratar
@param cComma, character, caracter separador de campos
@param cQuote, character, caracter delimitador para strings problemáticas

@return character, String invertida

/*/
Function SmCSVStr(uInfo, cComma, cQuote)
Local cDelimiter := ""
Local cRet
Default cComma := ";"
Default cQuote := '"'

If ValType(uInfo) == "C"
	If cComma $ uInfo .Or. CHR(13) $ uInfo .Or. CHR(10) $ uInfo
		cDelimiter := cQuote
	EndIf

	If cQuote $ uInfo
		cDelimiter := cQuote
		cRet := StrTran(uInfo, cQuote, cquote+cquote)
	Else
		cRet := uInfo
	EndIf
ElseIf ValType(uInfo) == "L"
	cRet := IIF(uInfo, "TRUE", "FALSE")
Else
	cRet := Any2Str(uInfo)
EndIf

Return cDelimiter+cRet+cDelimiter

/*/{Protheus.doc} SmEndWith
	Verifica se a string tem o terminador informado
@author Thiago Oliveira Santos
@since 20/02/2014
@version 1.0

@param cStr, character, string a analisar
@param cEnd, character, terminador

@return boolean, Verdadeiro se a cStr termina com cEnd, falso caso contrário

/*/
Function SmEndWith(cStr, cEnd)

Return Right(cStr, Len(cEnd)) == cEnd

/*/{Protheus.doc} SmXmlTran
	Semelhante ao StrTran, mas primeiro aplica um escape de xml em cExpr Antes de atribuílo.
	Veja que o uso desta técnica para montagem de xml é muito limitada, por exemplo:
	Não é possível utilizá-la com o intuito de colocar um xml dentro de outra tag, pois os caracteres
	de < > serão tratados. Para fazer isso, é necessário usar apenas StrTran.
	Para uma forma mais uniforme de criar xml, utilize o include isamqry.ch e os arrays associativos
	Ex: array["tagpai"] := Array(#)
		array["tagpai", tagfilha"] := "valor"
@author Thiago Oliveira Santos
@since 20/02/2014
@version 1.0

@param cExpr, character, Expressão com as tags xmls e o token de substituição
@param cToken, character, token de substituição.
@param cTagExpr, character, String a substituir

@return boolean, Verdadeiro se a cStr termina com cEnd, falso caso contrário

/*/
Function SmXmlTran(cTagExpr, cToken, cExpr)

Return StrTran(cTagExpr, cToken, SmXmlScape(cExpr))


/*/{Protheus.doc} SmNoAcento
	Retira os acentos da string
@author Rafael Santos Machado
@since 10/07/2014
@version 1.0
/*/
Function  SmNoAcento(cString,cCodMun)
Local cChar  := ""
Local nX     := 0
Local nY     := 0
Local cVogal := "aeiouAEIOU"
Local cAgudo := "áéíóú"+"ÁÉÍÓÚ"
Local cCircu := "âêîôû"+"ÂÊÎÔÛ"
Local cTrema := "äëïöü"+"ÄËÏÖÜ"
Local cCrase := "àèìòù"+"ÀÈÌÒÙ"
Local cTio   := "ãõÃÕ"
Local cCecid := "çÇ"
DEFAULT cCodMun := ""

For nX:= 1 To Len(cString)
	cChar:=SubStr(cString, nX, 1)
	IF cChar$cAgudo+cCircu+cTrema+cCecid+cTio+cCrase
		nY:= At(cChar,cAgudo)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cCircu)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cTrema)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cCrase)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cTio)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr("aoAO",nY,1))
		EndIf
		nY:= At(cChar,cCecid)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr("cC",nY,1))
		EndIf
	Endif
Next
For nX:=1 To Len(cString)
	cChar:=SubStr(cString, nX, 1)
	If Asc(cChar) < 32 .Or. Asc(cChar) > 124
		If cCodMun != "3106200" 
		cString:=StrTran(cString,cChar,".")
		 	ElseIf Asc(cChar) < 32 .Or. Asc(cChar) > 124
		 	cString:=StrTran(cString,cChar,".")
		EndIf
	Endif
Next nX
	
Return cString

/*/{Protheus.doc} PrepMsgSpc
Prepara uma mensagem para ser tabulada com espaço no tamanho indicado

@param cMsg, character, A mensagem a ser tratada
@param nTamMsg, integer, O tamanho devido de cada linha

@return character, a Mensagem tratada
@author Thiago Oliveira Santos
@since 01/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function PrepMsgSpc(cMsg, nTamMsg)
Local aRet
Local nI
Local nLen

aRet := QuebraTexto(cMsg, nTamMsg, " ")
nLen := Len(aRet)
For nI := 1 to nLen
	If Empty(aRet[nI])
		aDel(aRet, nI)
		nLen--
		nI--
	Else
		aRet[nI] := Padr(LTrim(aRet[nI]), nTamMsg)
	Endif
	If nI >= nLen
		Exit
	EndIf
Next

Return Join(aRet, "")

/*/{Protheus.doc} SmProper
Transforma a string passada, fazendo com que a primeira letra de cada palavra fique maiúscula,
enquanto as demais minúsculas

@param cStr, character, String a tratar

@return character, a Mensagem tratada
@author Thiago Oliveira Santos
@since 04/11/2014
@version 1.0
/*/
Function SmProper(cStr)
Local nLen       := Len(cStr)
Local cRet       := ""
Local lUpper     := .T.
Local cChar
Local nI

For nI := 1 To nLen
	cChar := SubStr(cStr, nI, 1)
	If IsAlpha(NoAcento(cChar))
		cChar := IIF(lUpper, Upper(cChar), Lower(cChar))
		lUpper := .F.
	Else
		lUpper := .T.
	EndIf
	cRet += cChar
Next

Return cRet

Function SmGetParURI(cPesq, nRat)
Local aRet := StrToKArr(cPesq, "/")
Local nAt  := 1

If Len(aRet) >= nRat
	nAt += Len(aRet) - nRat
EndIf

Return SmURIDecode(aRet[nAt])

Function SmGetRat(cAt, cPesq)
Local nRat := rat(cAt, cPesq)
Local cRet := ""

If nRat > 0
	cRet := SubStr(cPesq, nRat + 1)
EndIf

Return cRet

Function SmURIDecode(cInfo)
Local cRet := ""
Local cChar
Local nI

For nI := 1 To Len(cInfo)
	cChar := SubStr(cInfo, nI, 1)
	If cChar == "#" //Convertendo URI
		cChar := SubStr(cInfo, nI+1, 2)
		nI += 2
		cChar := Chr(SmHEX2Conv(cChar))
	EndIf 
	cRet += cChar
Next

Return cRet

/*/{Protheus.doc} HEX2Conv
Executa uma conversão de hexadecimal para tratamento de caracteres de escape no estilo de parâmetros HTML

@author thiago.santos
@since 08/05/2014
@version 1.0

@param cHex, character, String hexadecimal
@param nType, numeric, tipo de conversão a efetuar (1 - Hexa para Dec, 3 - dec para hexa (2 caracares), 1 - dec para hexa, vários caracteres)

@return character, string binária correspondente
/*/
Function SmHEX2Conv( cHex, nType )
static cHexa := "123456789ABCDEF"
Local nL := Len( cHex )
Local nRes := 0
Local nExp := 0
Local nAux
Local uRet
Local ni
Default nType := 0

If nType == 0
	uRet := 0
	For ni := nL to 1 STEP -1
		uRet += At(Upper(SubStr(cHex, ni, 1)), cHexa) * (16^nExp)
		nExp++
	Next
ElseIf nType == 3
	uRet := ""
	For ni := nL to 1 step -1
		nRes := asc(SubStr(cHex, ni, 1))
		nAux := int(nRes / 16)
		uRet += IIF(nAux == 0, "0", SubStr(cHexa, nAux, 1))
		nAux := int(nRes % 16)
		uRet += IIF(nAux == 0, "0", SubStr(cHexa, nAux, 1))
	Next
Else
	uRet := ""
	For ni := 1 to nL step 2
		nRes := HEX2Conv(SubStr(cHex, ni, 2))
		If nType == 1 .or. nRes > 0
			uRet += chr(nRes) 
		EndIf
		nExp++
	Next
EndIf

Return uRet

Function SmCPFCNPJ(cDocument, cType)
Local cRet

cType := Upper(cType)

If cType == "CPF"
	cRet := Transform(cDocument, "@R 999.999.999-99")
Endif

If cType == "CNPJ" .Or. cType == "CGC"
	cRet := Transform(cDocument, "@R 99.999.999/9999-99")
EndIf

If Empty(cRet)
	THROW "Tipo de documento inválido: " + cType
EndIf

Return cRet

Function SmRemPrcl(cUrl)
Local nAt := At("//", cUrl)
Local cRet := cUrl

If nAt > 0
	cRet := SubStr(cRet, nAt + 2)
EndIf

Return cRet

Function SmAddHttp(cUrl)
Local cRet := SmRemPrcl(cUrl)

Return "http://" + cRet

Function SmAddHttps(cUrl)
Local cRet := SmRemPrcl(cUrl)

Return "https://" + cRet

/*/{Protheus.doc} SmIsPunctuation
Retorna se o caracter é pontuação

@param cChar, character, caracter a ser validado

@return boolean, se o caracter é pontuação

@author thiago.santos
@since 06/10/2016
@version 1.0
/*/
Function SmIsPunctuation(cChar)
Default cPunctuation := ".!;,:?"

Return cChar $ cPunctuation

/*/{Protheus.doc} SmIsBlank
Determina se um caracter é branco ou não

@param cChar, character, caracter a ser validado

@return boolean, se o caracter é branco

@author thiago.santos
@since 30/05/2016
@version 1.0
/*/
Function SmIsBlank(cChar)
Default cBlank := " "+chr(13)+chr(10)+chr(9)+chr(8)

Return cChar $ cBlank

/*/{Protheus.doc} SmAllTrim
Remove caracteres considerados brancos da esquerda e da direita

@param cStr, character, String a ser tratada

@return character, String tratada

@author thiago.santos
@since 30/05/2016
@version 1.0
/*/
Function SmAllTrim(cStr)
Local nLen
Local cRet
Local nI := 1
Local cChar

If Empty(cStr)
	cRet := ""
Else
	nLen := Len(cStr)
	
	While nI <= nLen .And. SmIsBlank(cChar := SubStr(cStr, nI, 1))
		nI++
	End
	
	cRet := SubStr(cStr, nI)
	nI := nLen := Len(cStr)
	
	While nI > 0 .And. SmIsBlank(cChar := SubStr(cStr, nI, 1))
		nI--
	End
	
	cRet := Left(cRet, nI)
EndIf

Return cRet

/*/{Protheus.doc} SmAt
Retorna a enésima ocorrência da expressão solicitada na string

@param cChar, character, expressão solicitada
@param cStr, character, string a ser pesquisada
@param nPos, numeric, ocorrência (padrão 1)

@return character, String tratada

@author thiago.santos
@since 30/05/2016
@version 1.0
/*/
Function SmAT(cChar, cStr, nPos)
Local nX := 0
Local nRet := 0
Local cAux := cStr

DEFAULT nPos := 1

For nX := 1 TO nPos
	nRet += AT(cChar, cAux)
	cAux := SUBSTR(cAux, AT(cChar, cAux) + LEN(cChar))
Next nX

Return nRet

#DEFINE SIGNKEY "@`H9g?Vrm36S2l25mO@U"

/*/{Protheus.doc} SmCompress
Comprime a string usando algoritmo proprietário

@param cStr, character, String a comprimir
@param lSigned, boolean, Se o resultado deve ser assinado para garantir a origem
@param nTime, numeric, Tempo de vida para a compressão. 0 para ilimitado (padrão: 0)

@return character, String compactada em base64

@author thiago.santos
@since 30/04/2017
@version 1.0
/*/
Function SmCompress(cStr, lSigned, nTime)
Local nLen       := Len(cStr)
Local cBufferOut := ""
Local cTimeStamp := ""
Local nLengthOut := 0
Local cRet

If !Empty(cStr) .And. Compress(@cBufferOut, @nLengthOut, cStr, nLen)
	cRet := cValToChar(nLen) + ";"
	If !Empty(lSigned)
		If !Empty(nTime)
			cTimeStamp := FWTimeStamp(4)
			cBufferOut := cTimeStamp + ";" + cBufferOut
			cTimeStamp := cValToChar(nTime)
		EndIf
		cRet += Encode64(RC4Crypt(SHA1(cBufferOut, 1), SIGNKEY + cTimeStamp, .F.)) + ";"
	EndIf
	cRet += cBufferOut
EndIf

Return cRet

/*/{Protheus.doc} SmCompress
Decomprime a string usando algoritmo proprietário

@param cStr, character, String a decomprimir
@param lSigned, boolean, Se espera-se um resultado assinado
@param nTime, numeric, Tempo de vida esperado para a string comprimida. 0 para ilimitado (padrão: 0)

@return character, String original

@author thiago.santos
@since 30/04/2017
@version 1.0
/*/
Function SmUnCompress(cStr, lSigned, nTime)
Local nPos        := at(";", cStr)
Local nLen
Local nPos2
Local cCompressed
Local nTimeStamp
Local cSignature
Local cBufferOut := ""
Local nLengthOut := Val(Left(cStr, nPos - 1))
Local cRet

If Empty(lSigned)
	cCompressed := SubStr(cStr, nPos + 1)
	nLen := Len(cCompressed)
Else
	nPos2 := at(";", cStr, nPos + 1)
	If nPos2 > 0
		cSignature := SubStr(cStr, nPos + 1, nPos2 - nPos - 1)
		cCompressed := SubStr(cStr, nPos2 + 1)
		If !Empty(nTime)
			cBufferOut := cValToChar(nTime)
		EndIf
		If Encode64(RC4Crypt(SHA1(cCompressed, 1), SIGNKEY + cBufferOut, .F.)) == cSignature
			cBufferOut := ""
			If !Empty(nTime)
				nPos := At(";", cCompressed)
				nTimeStamp := Val(Left(cCompressed, nPos - 1))
				If nTimeStamp > 0 .And. Val(FWTimeStamp(4)) - nTimeStamp < nTime //Ignora chaves com data maior que um dia
					cCompressed := SubStr(cCompressed, nPos + 1)
					nLen := Len(cCompressed)
				Else
					cCompressed := nil //Se ficou velho demais ignora
				EndIf
			EndIf
		Else
			cCompressed := nil
		EndIf
	EndIf
EndIf

If !Empty(cCompressed) .And. UnCompress(@cBufferOut, @nLengthOut, cCompressed, nLen)
	cRet := cBufferOut
EndIf

Return cRet

/*/{Protheus.doc} SmStrGZip
Comprime a string usando GZip

@param cStr, character, String a comprimir

@return character, String compactada em base64

@author thiago.santos
@since 30/04/2017
@version 1.0
/*/
Function SmStrGZip(cStr)
Local cBufferOut := ""
Local nLengthOut := 0
Local cRet

If !Empty(cStr) .And. GzStrComp(cStr, @cBufferOut, @nLengthOut)
	cRet := cBufferOut
EndIf

Return cRet

/*/{Protheus.doc} SmStrGUnZip
Decomprime a string usando GZip

@param cStr, character, String a decomprimir

@return character, String original

@author thiago.santos
@since 30/04/2017
@version 1.0
/*/
Function SmStrGUnZip(cStr)
Local cBufferOut := ""
Local cRet

If !Empty(cStr) .And. GzStrDecomp(cStr, Len(cStr), @cBufferOut)
	cRet := cBufferOut
EndIf

Return cRet

/*/{Protheus.doc} SmSHA256
Aplica o algorimo SHA256 na string passada e retorna um resultado hexadecimal

@param cStr, character, string a digerir

@return character, sha256 hexadecimal de cStr

@author thiago.santos
@since 26/05/2017
@version 1.0
/*/
Function SmSHA256(cStr)
Local cRet

If SmSafeExec("EVPDigest", {cStr, 5}, @cRet)
	cRet := SmStr2Hexa(cRet)
EndIf

Return cRet

/*/{Protheus.doc} SmDocPict
Retorna a máscara para documento de pessoa
Valores onde a máscara que esta função for aplicada só podem conter dígitos

@param cStr, character, Tipo de pessoa: 1 ou J: Jurídica; 2 ou F: Física

@return character, A máscara correta

@author thiago.santos
@since 06/07/2017
@version 1.0
/*/
Function SmDocPict(cTipo)

Return Iif(cTipo $'1J', '@R 99.999.999/9999-99', '@R 999.999.999-99')