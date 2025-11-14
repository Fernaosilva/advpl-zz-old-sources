#include "BIXDefs.ch"
#include "BIXBASEEXTRACTOR.CH"

Static __lShared	

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBEVMonth
Tratamento para Fatos Mensais.
Verifica se o periodo informado no aParam é mensal
@param aParam	Parâmetros necessário para executar o extrator
	aParam[1] -> data inícial para a pesquisa
	aParam[2] -> data final para a pesquisa
@param cDesc	Descrição da fato
@param nType 	Tipo de tratamento para o período
				[1] - Período de extração mensal e apenas para o mês corrente	
				[2] - Período de extração considera os meses completos de extração
				[3] - Caso a carga seja histórica, o período de extração considera 
					os registro até o mês anterior a data de extração. Mas caso a
					carga seja incremental, o período de extração considera somente
					o mês corrente.				

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
@return aParms	Vetor contendo os períodos de extração mensal
/*/
//-------------------------------------------------------------------
Function BIXBEVMonth(aParam, cDesc, nType) 
	local aParms   	:= aClone(aParam)
	local cDataDe  	:= aParms[1]
	local cDataAte 	:= aParms[2]
	Local dDataDe	:= SToD( cDataDe )
	local dDataAte  := SToD( cDataAte )
	local cMsg	   	:= ""
	local lHist		:= ( Month(dDataDe) <> Month(dDataAte) )
	local nMes 		:= Month(Date()) - 1
	Local dMesAnt	:= STod( cBiStr( Year( Date() ) ) + StrZero( nMes, 2 ) + '01' )
    
    Default nType := 4
    
	Do Case  
	
		//--------------------------------------------------------------------
		// Período de Extração Mensal e somente para o mês corrente
		//--------------------------------------------------------------------	
		Case nType == 1 
			aParms[1] := DToS( firstDay( Date() ) )
			aParms[2] := DToS( lastDay( Date() ) )
			cMsg += cDesc + " " + STR0033 + CRLF //"deve ter o seu período de extraçao mensal e apenas para o mês corrente."
			
		//--------------------------------------------------------------------
		// Período de Extração considera os meses completos de extração
		//--------------------------------------------------------------------	
		Case nType == 2
			aParms[1] := DToS( firstDay( dDataDe ) )
			aParms[2] := DToS( lastDay( dDataAte ) )
			
		//--------------------------------------------------------------------
		// Caso a carga seja histórica, o Período de Extração considera
		// os registros até o mês anterior a data de extração
		// Mas caso a casga seja incremental, o Período de Extração considera
		// somente o mês corrente
		//--------------------------------------------------------------------				
		Case nType == 3 
			if lHist 
				aParms[1] := DToS( firstDay( dDataDe ) )		
				aParms[2] := DToS( lastDay( dMesAnt ) )
			Else
				aParms[1] := DToS( firstDay( Date() ) )
				aParms[2] := DToS( lastDay( Date() ) )			
			EndIf
			
		//--------------------------------------------------------------------
		// Período de Extração considera somente o mês indicado como mês
		// final de extração
		//--------------------------------------------------------------------				
		OtherWise
			aParms[1] := DToS( firstDay( dDataAte ) )
			aParms[2] := DToS( lastDay( dDataAte ) )
			cMsg += cDesc + " " + STR0024 + CRLF //"deve ter o seu período de extração mensal."
	EndCase
	
	if !(aParms[1] == cDataDe) .OR. !(aParms[2] == cDataAte)
		cMsg += STR0025 + CRLF //"O valor informado para importação foi:"
		cMsg += STR0026 + " " + cDataDe + CRLF //"Data De:"
		cMsg += STR0027 + " " + cDataAte + CRLF //"Data Até:"

		cMsg += STR0028 + CRLF //"O valor foi alterado para:"
		cMsg += STR0026 + " " + aParms[1] + CRLF //"Data De:"
		cMsg += STR0027 + " " + aParms[2] + CRLF //"Data Ate:"

		BIXSysOut("BIXBEVMonth", cMsg, WARNING)
	endif
return aParms

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCompKeyUnd
Verifica se é uma chave composta de valores indefinidos ou formula, e caso todos os
valores sejam, retorna a chave indefinida ou formula em formato correto.
@param cValue	Chave a ser validada

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
@return  String que será gravada como chave indefinida ou formula.
/*/
//-------------------------------------------------------------------
Function BIXCompKeyUnd( cValue )
  	Local nInd
  	Local lUndefined := .F.

	//Tratamento para registro INDEFINIDO
	If LK_EMPTY $ cValue
	  	For nInd := 1 To Len(cValue)
	    	If SubStr(cValue, nInd, nInd) == LK_EMPTY
	      		lUndefined := .T.
	    	Else
	      		lUndefined := .F.
	    	EndIf
	  	Next nInd
	
	  	If lUndefined
	    	cValue := LK_EMPTY + '|'
	  	EndIf
	EndIf
	
	//Tratamento para registro FORMULA	
	If LK_FORM_EMPTY $ cValue
		For nInd := 1 To Len(cValue)
			If SubStr(cValue, nInd, nInd) == LK_FORM_EMPTY
				lUndefined := .T.
			Else
				lUndefined := .F.
			EndIf
		Next nInd
	
		If lUndefined
			cValue := LK_FORM_EMPTY + '|'
		EndIf
	EndIf	
Return cValue

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBEInstancia
Função responsável pela recuperação da instância da instalação do extrator corrente

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
@return string contendo a instância da instalação
/*/
//-------------------------------------------------------------------
function BIXBEInstancia()
return "01"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBELinPro
Função responsável pela recuperação da linha de produto para o extrator corrente

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
@return string contendo a linha de produto
/*/
//-------------------------------------------------------------------
function BIXBELinPro()
return LINHA_PRODUTO

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBEDoKey
Gera a PK/FK para um registro.

@param xValue, indefinido, Conteúdo para geração da chave
@param cEntity, caracer, Entidade em processamento. 
@param cAttribute, caracer, Atributo em processamento.
@param lEmpty, lógico, Indica se monta a chave sem empresa ou arquivo. 
@param lUnified, lógico. Indica se monta a chave consolidada por atributo. 
@return cKey, caracer, eRtorna a PK/FK para um registro.

@author  Valdiney V GOMES
@version P12
@since   14/02/2011
/*/
//-------------------------------------------------------------------
function BIXBEDoKey( xValue, cEntity, cAttribute, lEmpty, lUnified )
	Local cKey 		:= ""
	Local cTable	:= ""
	Local cShare	:= ""

	Default xValue 		:= Nil
	Default cEntity		:= ""
	Default cAttribute	:= ""
	Default lEmpty 		:= .F.
	Default lUnified 	:= .F.

   	//-------------------------------------------------------------------
	// Recupera o parâmetro de compartilhamento entre empresas. 
	//-------------------------------------------------------------------
	If ( __lShared == Nil )
		__lShared := BIXParInfo( "BIX_CMPEMP", "L", .F. )
	EndIf

   	//-------------------------------------------------------------------
	// Monta a chave do registro.
	//-------------------------------------------------------------------
	If ( lEmpty )
		//-------------------------------------------------------------------
		// Não considera a empresa e nem arquivo. 
		//-------------------------------------------------------------------
		cKey := BIXBELinPro() + '|'+ BIXBEInstancia() + '|'+ LK_EMPTY + '|' + BIXCompKeyUnd( RTrim( cBIStr( xValue ) ) )
	Else
		If ( lUnified )
			//-------------------------------------------------------------------
			// Monta a chave do registro consolidado por valor. 
			//-------------------------------------------------------------------
			cKey := BIXBELinPro() + '|'+ BIXBEInstancia() + '|'+ xValue 	
		ElseIf ( __lShared )
			//-------------------------------------------------------------------
			// Define o compartilhamento padrão. 
			//-------------------------------------------------------------------
			cShare := cEmpAnt
			
			//-------------------------------------------------------------------
			// Identifica a tabela do fluxo principal da entidade. 
			//-------------------------------------------------------------------
			cTable := BIXMainTable( cEntity, cAttribute )

			//-------------------------------------------------------------------
			// Identifica se é uma tabela do dicionário. 
			//-------------------------------------------------------------------	
			If ( ! Empty( cTable ) )
				If (  ! cTable == "BIX" .And. AliasInDic( cTable ) )
					SX2->( DBSetOrder(1) )
					
					If ( SX2->( MSSeek( cTable ) ) )
						cShare := AllTrim( SX2->X2_ARQUIVO )	
					EndIf					
				EndIf 	
			EndIf 

			//-------------------------------------------------------------------
			// Monta a chave do registro considerando arquivo. 
			//-------------------------------------------------------------------
			cKey := BIXBELinPro() + '|'+ BIXBEInstancia() + '|'+ cShare + '|' + BIXCompKeyUnd( RTrim( cBIStr( xValue ) ) )
		Else
			//-------------------------------------------------------------------
			// Considera a empresa. 
			//-------------------------------------------------------------------
			cKey := BIXBELinPro() + '|'+ BIXBEInstancia() + '|'+ cEmpAnt + '|' + BIXCompKeyUnd( RTrim( cBIStr( xValue ) ) )	
		EndIf 
	EndIf
	
   	//-------------------------------------------------------------------
	// Transforma a chave em MD5 quando excede 32 posições. 
	//-------------------------------------------------------------------
	If ( Len( cKey ) > 32 )
		cKey := Upper( MD5( cKey, 2 ) )
	EndIf
return cKey

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBEPkOrigem
Prepara chave primária de acordo com valores de origem
@param aFld 	Mapeamento das chaves primárias no formato {{<campo>,<valor>} [, {<campo2>,<valor2>}, ...]}
		ex: {{"A1_COD", "1000"}, {"A1_LOJA", "01"}}
@param cAlias	Tabela origem do Protheus

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
@return	cRet 	Campos chave concatenados
/*/
//-------------------------------------------------------------------
function BIXBEPkOrigem( aFld, cAlias )
  	local aSx2  := StrTokArr( BIXBEX2Unico(cAlias), "+" )
  	local nInd  := 0
  	local nPos  := 0
  	local cRet  := ""
  	local cKeyValue := ""
  	local cValorChave := ""

  	for nInd := 1 to len( aSx2 )
    	if "_FILIAL" $ aSx2[nInd]
      		cRet += RTrim(xFilial(cAlias)) + '|'
    	else
      		If Len(aFld) >= 2
        		If nInd == Len(aSx2)
          			nPos := aScan( aFld, {|x| x[1] == aSx2[nInd]} )
          			cKeyValue += RTrim(aFld[nPos][2])
        		Else
          			nPos := aScan( aFld, {|x| x[1] == aSx2[nInd]} )
          			cKeyValue += RTrim(aFld[nPos][2]) + '|'
        		EndIf
      		Else
        		nPos := aScan( aFld, {|x| x[1] == aSx2[nInd]} )
        		cKeyValue += RTrim(aFld[nPos][2])
      		EndIf
    	endif
  	next

  	cValorChave := Trim(Replace(cKeyValue, '|', ''))
	If empty(cKeyValue) .OR. trim(cKeyValue) == LK_EMPTY .OR. Empty(cValorChave) .Or. trim(cValorChave) == LK_EMPTY
    	cRet := LK_EMPTY
  	Else
  		If trim(cKeyValue) == LK_FORM_EMPTY .OR. trim(cValorChave) == LK_FORM_EMPTY
			cRet := LK_FORM_EMPTY
		Else
			cRet += cKeyValue
		EndIf
  	EndIf

	//Tratamento para chave composta com os dois valores indefinidos
  	If Len(cValorChave) > 1 .AND. (SubStr(cKeyValue, 1, 1) == LK_EMPTY .OR. SubStr(cKeyValue, 1, 1) == LK_FORM_EMPTY)
    	cRet := BIXCompKeyUnd(cValorChave)
  	EndIf
return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBEHasStruct
Identifica se uma tabela possui estrutura definida no dicionário ou 
no fonte.   

@param 	cTable 		Nome da tabela.  
@param 	lCheckStage	Indica se a tabela deve ser criada/atualizada.
@return	lTable   	Indica se a tabela tem estrutura definida.  

@author  Valdiney V GOMES
@since   06/06/2014
/*/
//-------------------------------------------------------------------   
Function BIXBEHasStruct( cTable, lCheck ) 
	Local lTable := .F.
	 
	Default lCheck := .F. 
 
  	//-------------------------------------------------------------------
	// Verifica se a entidade está no dicionário.  
	//-------------------------------------------------------------------        
    lTable := AliasInDic( cTable )   
     
 	//-------------------------------------------------------------------
	// Verifica se a entidade é NoSX.  
	//------------------------------------------------------------------- 
	If ! ( lTable )
	 	lTable := ! ( Len( BIXBENSXStruct( cTable ) ) == 0 )
	EndIf  
	
	//-------------------------------------------------------------------
	// Verifica se a entidade deve ser criada.  
	//------------------------------------------------------------------- 
	If ( lTable .And. lCheck ) 
 		BIXBECheck( cTable )  
	EndIf
Return lTable

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBEClChar
Remove os caracters ASCII fora do range de 32 à 126 apenas caracteres acentuados fora deste
range são mantidos. 

@param cText, caracter, Conteúdo que será limpo. 
@return cClean, caracter, Conteúdo com apenas os caracteres ASCII de 32 à 126 e caracteres acentuados. 
					
@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXBEClChar( cText ) 
	Local cClean	:= ""
	Local cChar		:= ""
	Local nChar		:= 0
	Local nAsc		:= 0
	
	Default cText	:= ""
	
	//-------------------------------------------------------------------
	// Percorre todos os caracteres do texto.
	//-------------------------------------------------------------------
	For nChar := 1 To Len( cText ) 
		cChar	:= SubStr( cText, nChar, 1 ) 
		nAsc 	:= Asc( cChar )
		
		//-------------------------------------------------------------------
		// Mantém os caracteres do range ASCII de 32 à 126.
		//-------------------------------------------------------------------
		If ( nAsc >= 32 .And. nAsc <= 126 )
			cClean += cChar
		//-------------------------------------------------------------------
		// Letras aA acentuadas.
		//-------------------------------------------------------------------
		ElseIf( ( nAsc >= 192 .And. nAsc <= 196 ) .Or. ( nAsc >= 224 .And. nAsc <= 228 ) ) 
			cClean += cChar
		//-------------------------------------------------------------------
		// Letras eE acentuadas.
		//-------------------------------------------------------------------
		ElseIf( ( nAsc >= 200 .And. nAsc <= 203 ) .Or. ( nAsc >= 232 .And. nAsc <= 235 ) ) 
			cClean += cChar
		//-------------------------------------------------------------------
		// Letras iI acentuadas.
		//-------------------------------------------------------------------
		ElseIf( ( nAsc >= 204 .And. nAsc <= 207 ) .Or. ( nAsc >= 236 .And. nAsc <= 239 ) ) 
			cClean += cChar
		//-------------------------------------------------------------------
		// Letras oO acentuadas.
		//-------------------------------------------------------------------
		ElseIf( ( nAsc >= 210 .And. nAsc <= 214 ) .Or. ( nAsc >= 242 .And. nAsc <= 246 ) ) 
			cClean += cChar
		//-------------------------------------------------------------------
		// Letras uU acentuadas.
		//-------------------------------------------------------------------
		ElseIf( ( nAsc >= 217 .And. nAsc <= 220 ) .Or. ( nAsc >= 249 .And. nAsc <= 252 ) ) 
			cClean += cChar
		//-------------------------------------------------------------------
		// Letras çÇ acentuadas.
		//-------------------------------------------------------------------
		ElseIf( ( nAsc == 199 ) .Or. ( nAsc == 231 ) ) 
			cClean += cChar
		EndIf 
  	Next nChar
Return cClean

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBEExcField
Mantém a lista de campos especiais para exclusão de registros.
range são mantidos. 

@return aRet	Retorna a lista de campos especiais para tratamento de exclusão. 
					
@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXBEExcField()
	Local aRet := {}

	//-------------------------------------------------------------------
	// Adiciona campos especiais na lista de exclusão. 
	//-------------------------------------------------------------------
  	aAdd( aRet, "_ISTCIA" )
  	aAdd( aRet, "_LINPRO" )
  	aAdd( aRet, "_FILIAL" )
  	aAdd( aRet, "_ESTABL" )
  	aAdd( aRet, "_UNDNEG" )
  	aAdd( aRet, "_EMPRES" )
  	aAdd( aRet, "_GRPEMP" )
  	aAdd( aRet, "_CDUNEG" )
  	aAdd( aRet, "_CDEMPR" )
  	aAdd( aRet, "_DTEXTR" )  	  	
Return aRet