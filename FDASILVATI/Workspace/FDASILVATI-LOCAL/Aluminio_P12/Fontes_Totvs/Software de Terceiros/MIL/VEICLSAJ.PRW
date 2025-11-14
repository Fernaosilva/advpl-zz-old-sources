////////////////
// Versao 002 //
////////////////

#include "protheus.ch"

Function VEICLSAJ()
Return()

/*/{Protheus.doc} DMS_Logger
	@author       Vinicius Gati
	@since        30/04/2014
	@description  Classe responsavel por coletar dados de um JSON em STRING.
/*/
CLASS DMS_JsonParse
	DATA cJSON
	DATA nPos
	DATA cCharPos    
		
	METHOD New() CONSTRUCTOR
	METHOD ParseToObj()
	METHOD Clean()
	METHOD NextChar()
	METHOD nextValue()
	METHOD readObject()
	METHOD readArray()
	METHOD readChar()
	METHOD readUndef()
	METHOD readDate()
	METHOD readHour() // Vai retornar uma hora como inteiro , padrao dms protheus
	METHOD readInt()
ENDCLASS
		
METHOD New(_cJson) CLASS DMS_JsonParse
	::cJSON := _cJson
RETURN SELF

METHOD ParseToObj() CLASS DMS_JsonParse
	// variavel de progresso na leitura do json(string) previsa 
	//ser iniciada toda vez que ler o json, iniciar com 1 pulando o '{' inicial
	::nPos  := 1 
	self:Clean()
Return self:readObject()

METHOD readObject() CLASS DMS_JsonParse
	Local aObjData := {}
	Local uValue := nil
	Local cKey   := ''

	while(self:cCharPos != '}')
		cKey   := ""
		uValue := nil
		if(self:NextChar() == '"')
			While self:NextChar() != '"'
				cKey += self:cCharPos
			EndDo
		endIf

		if self:cCharPos != '}' .AND. self:cCharPos != ','
			if( self:NextChar() == '{' )
				uValue := self:readObject()
			ElseIf ( self:cCharPos == '[' )
				uValue := self:readArray()
			ElseIf ( self:cCharPos == '"' )
				uValue := self:readChar()
			Elseif ( UPPER( self:cCharPos ) == "N"  .AND. UPPER(SUBSTR( self:cJSON, self:nPos, 4 )) == "NULL" )
				uValue := nil
				self:NextChar()
				self:NextChar()
				self:NextChar() // ULL do NULL
			Else
				uValue := self:readUndef()
			EndIf
			
			AADD( aObjData , { cKey, uValue } )
		EndIF 
	EndDo
	if self:cCharPos == '}'
		self:NextChar() // sai do } e da ,
	endif
RETURN DMS_DataContainer():New( aObjData )

METHOD readArray() CLASS DMS_JsonParse
	Local aObjects  := {}

	While( self:cCharPos != ']' )
		self:NextChar()
		
		If( self:cCharPos == '{' )
			AADD( aObjects, self:readObject() )
		ElseIf self:cCharPos == '"'
			AADD( aObjects, self:readChar() )
		Else
			AADD( aObjects, self:readUndef() )
		end
	EndDo

RETURN aObjects

METHOD readChar() CLASS DMS_JsonParse
	Local cStr := ""
	
	while self:NextChar(.T.) != '"'
		cStr += self:cCharPos
	EndDo
	
	self:NextChar()
RETURN cStr 

METHOD readUndef() CLASS DMS_JsonParse
	Local cStr := self:cCharPos
	
	self:NextChar()
	
	while self:cCharPos != ',' .AND. self:cCharPos != '}'
		cStr += self:cCharPos
		self:NextChar()
	EndDo
	if self:cCharPos == '}'
		self:nPos := self:nPos - 1 // isto é necessário pois se for um }(fim de objeto) retorno o valor e volto um char para tras, pois pra fechar o objeto precisa ler um } denovo após este metodo
	end
RETURN cStr 

METHOD NextChar(lAnyChar) CLASS DMS_JsonParse
	LOCAL   lCharValid := .f.
	LOCAL   cNextChar  := ""
	DEFAULT lAnyChar   := .F.
	
	while !lCharValid
		self:nPos := self:nPos + 1

		cNextChar  := SUBSTR( self:cJSON, self:nPos , 1 )
		
		if(lAnyChar)
			lCharValid := .T.
		Elseif (cNextChar == ' ') .OR. (cNextChar == ':')
			lCharValid := .F.
		ElseIF ((cNextChar == '/') .AND. ((SUBSTR(self:cJSON,self:nPos+1,1)=='*') .OR. (SUBSTR(self:cJSON,self:nPos+1,1)=='/')))
			lCharValid := .F.
			self:nPos++
		Else
			lCharValid := .T.
		endIf
	EndDo
	self:cCharPos := cNextChar 
Return cNextChar

METHOD Clean() CLASS DMS_JsonParse
	Local aRem := {(CHR(13)+ CHR(10)), CHR(13), CHR(10), CHR(9), CHR(11)} // lista de caracteres que serao limpos do json, pois tudo deve estar em uma linha so e sem caracteres especiais
	Local var := 0

	for var:= 1 to Len(aRem)
		self:cJson := STRTRAN( self:cJson, aRem[var], "" )
	next
	self:cJson := LTRIM(self:cJson)
RETURN .T.

/*/{Protheus.doc} DMS_JsonParse:readHour

	@author       Vinicius Gati
	@since        20/05/2015
	@description  Este metodo converte uma hora em string no formato "00:12" para protheus 12 como inteiro, padrao DMS

/*/
Method readHour(cHour) CLASS DMS_JsonParse
	Local nHour := VAL( STRTRAN(cHour, ":", "") )
return nHour

/*/{Protheus.doc} DMS_JsonParse:readDate

	@author       Vinicius Gati
	@since        20/05/2015
	@description  converte data no formato json para protheus(db)

/*/
METHOD readDate(cDateP) CLASS DMS_JsonParse
	LOCAL cData := nil
	if VALTYPE(cDateP) == 'D'
		return cDateP
	else
		cData := STRTRAN( cDateP, ALLTRIM(' \/ ') )
		cDia := LEFT( cData, 2 )
		cMes := RIGHT( LEFT( cData, 4 ) , 2)
		cAno := RIGHT( cData, 4 )
	EndIf
Return cAno + cMes + cDia

METHOD readInt(cInt) CLASS DMS_JsonParse
	LOCAL nNum := 0
	BEGIN SEQUENCE
		nNum := VAL( cInt )
	RECOVER
		nNum := 0
	END SEQUENCE	
Return nNum


/*/{Protheus.doc} DMS_JdFileInterpreter
	Esta classe foi criada para converter uma linha de arquivo john dere para um data container com os dados dessa linha,
	para facilitar a conversão de arquivo da jd para algo utilizavel no protheus, seguindo padrão da classe data container

	@author       Vinicius Gati
	@since        21/12/15

/*/
CLASS DMS_JdFileInterpreter 
	Data oData
	Method New() CONSTRUCTOR
	Method GetValue()
ENDCLASS

/*/{Protheus.doc} New
	Cria um data container com os dados conforme estrutura do arquivo(NOTA: ainda não faz conversão alguma de tipo dos dados,  fazer conforme necessidade na UI)

	@author       Vinicius Gati
	@since        26/11/15

/*/
Method New(cData, aStructure) CLASS DMS_JdFileInterpreter
	Local nidx := 1
	Local aDCData := {} /*dados para criação do DataContainer */
	Default aStructure := {}
	
	aDados := STRTOKARR2( cData, chr(9) /*tab*/, .T. )
	for nidx := 1 to LEN(aDados)
		if nidx <= LEN(aStructure) .AND. nidx <= LEN(aDados)
			AADD(aDCData, {aStructure[nidx][1] /*nome do campo*/, aDados[nidx] /*dados*/} )
		EndIf
	next
	::oData := DMS_DataContainer():New( aDCData )
Return SELF

/*/{Protheus.doc} GetValue[DataContainer]
	Pega o valor relacionado ao label

	@author  Vinicius Gati
	@since   21/12/15
	@param   cLabel  , Array, Busca o valor dentro dos dados contidos no obj de acordo como label
	@param   bBlock  , Bloco, String usada no join
	@param   cRetPad , AnyType,   Caso não encontre valor será retornado esse parametro
	@example oObj := DMS_DataContainer:New({ {'Nome', 'Vinicius'} })
						oObj:GetValue('Nome')      => 'Vinicius'
						oObj:GetValue('Idade', 18) => 18
/*/
METHOD GetValue(cLabel, cRetPad) Class DMS_JdFileInterpreter
Return self:oData:GetValue(cLabel, cRetPad)
