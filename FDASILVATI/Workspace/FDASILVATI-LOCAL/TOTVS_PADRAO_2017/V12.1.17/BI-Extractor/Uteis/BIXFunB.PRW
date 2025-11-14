#include "BIXDefs.ch"
#include "BIXFun.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMarkAll
Marca\Desnarca todos os itens do array

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
@param aLista	Vetor com os itens a serem marcados
@param nType	Se for 2, define que o vetor aLista é multidimensional
@return .F. caso inválido
/*/
//-------------------------------------------------------------------
Function BIXMarkAll(aLista, nType)
	local lMark := .f.
	
	Default nType := 1
	
	If nType == 1
		aEval(aLista, {|x| iif (!x, lMark := .t.,)  })
		aEval(aLista, {|x,i| aLista[i] := lMark })
	Else
		aEval(aLista, {|x| iif (!x[1], lMark := .t.,)  })
		aEval(aLista, {|x,i| aLista[i][1] := lMark })
	EndIf
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSysOut
Função responsável pela exibição de uma mensagem de log conforme
o tipo de mensagem no parâmetro BIXSysOutType
@param cLocation	Localização aonde ocorreu o evento
@param cMessage		Mensagem a ser exibida
@param nType		Tipo de mensagem: INFO, EXCEPTION, ERROR, WARNING ou FATAL. Default INFO
@param cStack	Descrição do erro

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
function BIXSysOut(cLocation, cMessage, nType, cStack )
	Default cLocation	:= ""
	Default cMessage	:= ""
	Default cStack 		:= ""
	Default nType		:= INFO

	If ( nType == INFO )
		conout( cBIStr( Date() ) + " " + Time() + " - " + cBIStr( cMessage ) )
	ElseIf nType == ERROR
		conout( cBIStr( Date() ) + " " + Time() + " - " + STR0001 + cBIStr( cMessage ) ) //"ERRO GRAVE"
		conout( replicate("-", 61) )
		
		If ! Empty( cStack )
			conout( cStack )
			conout( replicate("-", 61) )
	    EndIf
	    
		conout("")
	ElseIf nType == WARNING
		conout( cBIStr( Date() ) + " " + Time() + " - " + STR0002 + cBIStr( cMessage ) ) //"ATENÇÃO"
		conout("")
	EndIf
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLoadMoeda
Retorna a quantidade de moedas utilizadas pelo sistema

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
@return aBIMoedas	Array de Moedas do sistema, ou da fato requisitada.
/*/
//-------------------------------------------------------------------
function BIXLoadMoeda()
  	Local aBiMoeda		:= {}
  	Local aFinMoeda		:= fDescMoed()
  	Local nCount   		:= 0
     
  	For nCount := 1 To Len(aFinMoeda)
  		If !Empty( AllTrim( SubStr( aFinMoeda[ nCount ], 3, Len( aFinMoeda[ nCount ] ) - 2 ) ) )
    		Aadd( aBiMoeda,{ val( left( aFinMoeda[nCount], 2)), Alltrim( substr( aFinMoeda[nCount], 3, len( aFinMoeda[nCount] ) - 2))})
    	EndIf
  	Next nCount   	
Return aBiMoeda


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVerParam
Normaliza parâmetros de entrada
@param aParam	Parâmetros de execução

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
@return aParam	Vetor com os parâmetros para extração
	aParam[1] -> Data de
	aParam[2] -> Data até
	aParam[3] -> Áreas para execução do extrator
	aParam[4] -> Perfil de extração
/*/
//-------------------------------------------------------------------
function BIXVerParam(aParam)
	Local dStartDate := BIXStartRunning()

	//Verifica se a passagem de parametros foi feita pelo SchedDef
	If ! ( valtype(aParam) == "A" )
		aParam := {}

		Do Case
			Case MV_PAR01 == 1 //Dia Atual
				aAdd(aParam, dtos( dStartDate ))
				aAdd(aParam, dtos( dStartDate ))
			Case MV_PAR01 == 2 //Dia Anterior
				aAdd(aParam, dtos( dStartDate - 1 ))
				aAdd(aParam, dtos( dStartDate - 1 ))
			Case MV_PAR01 == 3 //Mês Atual
				aAdd(aParam, dtos( FirstDay( dStartDate )))
				aAdd(aParam, dtos( LastDay( dStartDate )))
			Case MV_PAR01 == 4 //Mês Anterior
				aAdd(aParam, dtos( FirstDay( FirstDay( dStartDate ) - 1 )))
				aAdd(aParam, dtos( LastDay( FirstDay( dStartDate ) - 1 )))
			Otherwise
				aAdd(aParam, dtos( MV_PAR02 )) //Data De
				aAdd(aParam, dtos( MV_PAR03 )) //Data Ate
		EndCase

		//-------------------------------------------------------------------
		// Áreas para carga da stage.
		//-------------------------------------------------------------------
		If !( Type( "MV_PAR04" ) == "U" )
			aAdd( aParam, MV_PAR04 )

			//-------------------------------------------------------------------
			// Perfil de extração.
			//-------------------------------------------------------------------
			If !( Type( "MV_PAR05" ) == "U" )
				aAdd( aParam, MV_PAR05 )
			EndIf
		EndIf
	EndIf
return aParam


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFuncWrapper
Responsável por executar uma função externa aos extratores
@param cFunction	Função a ser executada
@param cLocation	Área do segmento aonde a função está sendo chamada
@param aParms		Vetor com os parâmetros a serem passados para a função a ser chamada

@author  Márcia Junko
@version P12 
@since   03/07/2015
@return xRet 	Retorno da função chamada
/*/
//-------------------------------------------------------------------
function BIXFuncWrapper(cFunction, cLocation, aParms)
  	Local nInd
  	Local xRet
  	Local bFunExec
  	Local cVariables 	:= ""
  	Local cValues		:= ""

  	default aParms 		:= {}
  	default cLocation 	:= ''

	// verifica se existe a função a ser chamada
  	If FindFunction(cFunction)
    	For nInd := 1 to len(aParms)
      		cVariables 	+=  ", var" + cBIStr(nInd)
      		cValues 	+= ", aParms[" + cBIStr(nInd) + "]"
    	Next
    	cVariables 	:= substr(cVariables, 3)
    	cValues		:= substr(cValues	, 3)

    	bFunExec := "'{|" + cVariables + "| " + cFunction + "(" + cVariables + ")}'"
    	bFunExec := &("{ |aParms| EVal(&(" + bFunExec + "), " + cValues + ")}")

    	Begin Sequence
      		xRet := EVal(bFunExec, aParms) //Executa a função a ser chamada
    	End Sequence
  	Else
    	BIXSysOut("BIXFuncWrapper", STR0003 + cFunction + " - " + cLocation + CRLF, ERROR) //"Função não encontrada"
    	__bixerror:setError(nil)

    	break
  	EndIf

	// verifica se ocorreu erro
  	If __bixerror:hasError()
		// cria mensagem de erro
    	BIXSysOut("BIXFuncWrapper", STR0004 + cFunction + " - " + cLocation, ERROR) //"Atenção: o processo de extração terminou com ERRO"

    	__bixerror:setError(nil) //Evita duplicidade de mensagem

    	break
  	EndIf
return xRet


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXConvValor
Faz a conversão do valor para a moeda utilizada na fato.
@param nValor 	Valor a ser convertido.
@param xMoedp 	Moeda de origem.
@param cMoedd 	Moeda de destino.
@param dData  	Data da taxa da moeda de destino
@param nTxMoeda		Taxa de Conversão para o Mercado Internacional

@author  Márcia Junko
@version P12 
@since   03/07/2015
@return nVlrConv	Valor convertido
/*/
//-------------------------------------------------------------------
function BIXConvValor(nValor, xMoedp, cMoedd, dData, nTxMoeda)
  	Local nVlrConv	:= nValor
  	Local nMoedp	:= 1
  	Local nDecimais := 2

	Default nTxMoeda := 0

	//Tratamento para a moeda padrao
  	if valtype(xMoedp) == "C"
    	nMoedp := val(xMoedp)
  	elseif valtype(xMoedp) == "N"
    	nMoedp := xMoedp
  	endif

  	if nMoedp < 1
    	nMoedp := 1
  	endif

  	if nMoedp != val(cMoedd)
  		//-------------------------------------------------------------------
  		// Passado para a função xMoeda a quantidade de decimais+1 para 
  		// evitar problemas na conversão de moedas.
  		//-------------------------------------------------------------------
		nVlrConv := xMoeda(nValor, nMoedp, val(cMoedd), dData, nDecimais+1, nTxMoeda)
		nVlrConv := Round(nVlrConv, nDecimais)
  	endif
return nVlrConv


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBEFindX3
Verifica se o campo está cadastrado no SX3.
@param cCampo	Nome do campo a ser pesquisado

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
@return lFind	Retorna .T. se o campo for encontrado no SX3.
/*/
//-------------------------------------------------------------------
function BIXBEFindX3(cCampo)
	Local aArea := SX3->(GetArea())
	Local lFind	:= .F.
	
	dbSelectArea("SX3")
	SX3->( dbSetOrder(2) )
	If SX3->( dbSeek(cCampo) )
		lFind := .T.
	EndIf
	RestArea(aArea)
return lFind

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRetFunction
Retorna a função de extração de uma entidade. 

@param cEntity		Entidade corrente. 
@return cFunction 	Função de extração. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXRetFunction( cEntity )  
	Local aFact 		:= BIXGetFato() 
	Local aDimension	:= BIXGetDimension() 
	Local nEntity		:= 0
	Local cFunction	:= ""
	
	Default cEntity	:= ""
	
	//-------------------------------------------------------------------
	// Localiza a fato ou dimensão e retorna a função do extrator. 
	//------------------------------------------------------------------- 	
	nEntity := aScan( aFact, {|x| x[1] == AllTrim( cEntity ) } )   
	If ! ( nEntity == 0 )
		cFunction := aFact[nEntity][2]	
	Else
		nEntity := aScan( aDimension, {|x| x[1] == AllTrim( cEntity ) } )   
		If ! ( nEntity == 0 )
			cFunction := aDimension[nEntity][2]		
		EndIf 	
	EndIf 
Return cFunction

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDescrEnt
Retorna a descrição conforme informação da entidade que for passada. 

@param cEntity		Entidade a ser pesquisada. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXDescrEnt( cEntity )
	Local cRet 		:= ""
	Local aEntity	:= BIXGetDimensao()
	Local nPos		:= 0
	
	//---------------------------------------------
	// Pesquisa no vetor de dimensão
	//---------------------------------------------
	If ( nPos := Ascan(aEntity, {|x| Upper( Alltrim( x[1] ) ) == Upper(Alltrim( cEntity) )})) > 0
		cRet := aEntity[nPos][3]
	Else
		//---------------------------------------------
		// Pesquisa no vetor de fato
		//---------------------------------------------
		aEntity :=  BIXGetFato()
		If ( nPos := Ascan(aEntity, {|x| Upper( Alltrim( x[1] ) ) == Upper(Alltrim( cEntity) )})) > 0
			cRet := aEntity[nPos][3]
		EndIf
	EndIf
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXIsWithoutConcept
Verifica se a entidade passada é sem conceito no Protheus 

@param cEntity		Entidade a ser pesquisada. 
@return lRet		Define se a entidade é sem conceito 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXIsWithoutConcept( cEntity )  
	Local aEntity		:= {}
	Local nEntity		:= 0
	Local lRet			:= .F.
	Local nI			:= 0
	
	Default cEntity	:= ""
	
	//-------------------------------------------------------------------
	// Verifica se a entidade é uma dimensão ou fato e retorna a 
	// informação de conceito. 
	//-------------------------------------------------------------------
	For nI := 1 to 2
		If nI == 1
			aEntity := BIXGetDimension()
		Else
			aEntity := BIXGetFato()
		EndIf
		nEntity := aScan( aEntity, {|x| x[1] == AllTrim( cEntity ) } )   
		If ! ( nEntity == 0 )
			lRet := aEntity[nEntity][5]	
			Exit
		EndIf 			 
	Next
	 	
Return lRet
