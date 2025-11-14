#include "BIXDefs.ch"
#include "BIXAREAS.ch"
           
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVldArea
Valida area digitada no pergunte

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
@return .F. caso inválido
	
/*/
//-------------------------------------------------------------------
function BIXVldArea()
	local aValue 	:= strTokArr(MV_PAR04,",")
	local nItem 	:= 0
	local lValid 	:= .F.
	local aLista 	:= BIXAreas()          
	local aVerif	:= {}
	local cMsg		:= ""
	   
	If ( Empty( MV_PAR04 ) )
		lValid := .T. 
	EndIf 
	     
	If ! ( lValid )	
		lValid := .T.
		
		For nItem := 1 to len(aValue)                     
			//Verifica se a área já não foi indicada anteriormente
			if (aScan(aVerif, {|x| x == AllTrim(aValue[nItem]) })) > 0
				lValid := .F.		
				cMsg += STR0011 + aValue[nItem] + CRLF //Área duplicada: 
			Else
			  	aAdd(aVerif, aValue[nItem])
			EndIf
			//Verifica se a área indicada está disponível		
			if ( aScan(aLista, {|x| x[1] == AllTrim(aValue[nItem]) }) == 0 )
				lValid := .F.
				cMsg += STR0012 + aValue[nItem] + CRLF //Área inválida: 
			endif
		Next  
	EndIf
	
	//Exibe a mensagem de inconsistência da seleção de área
	If !( lValid )
		APMsgStop(cMsg)
	EndIf             
return lValid

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVerPeriodo
Verifica o tipo de filtro de período selecionado para considerar
parâmetros de data

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
@return .F. caso inválido
	
/*/
//-------------------------------------------------------------------
function BIXVerPeriodo()
	local aValue 	:= MV_PAR01
	local lValid 	:= .T.
	
	//Verifica se o período é de data específica
	If aValue <> 5
		//Limpa os parâmetros que não serão utilizados
		MV_PAR02 := cTod("//")
		MV_PAR03 := cTod("//")
	EndIf	
return lValid

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAreaInExec
Retorna em string, o nome da área que está sendo executada no momento

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
@return cNome
	
/*/
//-------------------------------------------------------------------
Function BIXAreaInExec()
	Local aLista := {}
	Local cNome  := ""
	Local nI     := 0
	
	aLista := BIXAreas()

	For nI := 1 To Len(aLista)
		If aLista[nI][1] == BIXExtRunArea()
			cNome := aLista[nI][3]
		EndIf
	Next nI
Return cNome

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRetCodArea
Retorna em string, o código da área através da pesquisa do apelido 
informado.

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
@param 	cApelido	Apelido da área a ser pesquisada.
@return cCodArea	Código da área cadastrada na função BIXAreas()
	
/*/
//-------------------------------------------------------------------
Function BIXRetCodArea( cApelido )
	Local aArea := BIXAreas(.T.)
	Local nPos 	:= 0
	Local cCodArea	:= ""
	
	IF ( nPos := Ascan( aArea, {|x| Upper(Alltrim(x[4])) == Upper(Alltrim(cApelido)) }) ) > 0
		cCodArea := aArea[nPos][1]
	EndIf
	
Return cCodArea