#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVisaoGer
Extrator para a dimensão Visão Gerencial Extrator TOTVS B.I.

@author  BI TEAM ~ Felipe Lopes
@version P11 
@since   22/03/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXVisaoGer(aParam)
	
	// processa a tabela de Turno
	BIXVisaoGer():BIXVisaoGer(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVisaoGer
Classe do extrator para a dimensão Visão Gerencial Extrator TOTVS B.I.

@author  BI TEAM ~ Felipe Lopes
@version P11 
@since   22/03/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXVisaoGer from BIXProcess
	
	method BIXVisaoGer() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVisaoGer
Construtor do extrator para a dimensão Visão Gerencial Extrator TOTVS B.I.

@author  BI TEAM ~ Felipe Lopes
@version P11 
@since   22/03/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXVisaoGer(aParam) class BIXVisaoGer
	Local aFKs := {}

	aAdd( aFKs, {"HHU_CTGER", "AKO"} )

	::BIXProcess(aParam, aFKs, "HHU")
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  Felipe Lopes
@version P12 
@since   22/03/2013
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXVisaoGer
	Local aUpper	:= {}
	Local cTemp 	:= ""  
	Local cVision	:= TrimParam( BIXGetParam( PARM_VISGER, "C", "" ), ";" ) 

	//-------------------------------------------------------------------
	// Verifica se o processamento de visões gerenciais está habilitado. 
	//-------------------------------------------------------------------	
	If ( ! AllTrim( cVision ) == "'ZZ'" )
		cTemp := BIXMainFlow( cVision )

		While ( ! (cTemp)->( Eof() ) )
			(cAlias)->( DBAppend() )
			
			(cAlias)->AKO_CODIGO := (cTemp)->CODIGO 
			(cAlias)->AKO_CO     := (cTemp)->CO
			(cAlias)->HHU_VISAO  := (cTemp)->CODIGO
			(cAlias)->HHU_CODIGO := (cTemp)->CO
			(cAlias)->HHU_DESC   := (cTemp)->DESCRI
			(cAlias)->HHU_ORDEM  := (cTemp)->ORDEM 
			
			AKN->( DBSetOrder( 1 ) )
			
			If ( AKN->( DBSeek( xFilial("AKN") + (cTemp)->CODIGO ) ) )
				(cAlias)->HHU_DESCV  := AKN->AKN_DESCRI              		
			Else
				(cAlias)->HHU_DESCV  := DESC_EMPTY
			EndIf
			
			//-------------------------------------------------------------------
			// Verifica se a visão superior é sintética. 
			//-------------------------------------------------------------------				
			If ( ! Empty( (cTemp)->CODIGOPAI ) .And. ! Empty( (cTemp)->CODPAI ) )
				(cAlias)->HHU_CTGERP := BIXDoPkOrigem( { {"AKO_CODIGO", (cTemp)->CODIGOPAI  }, { "AKO_CO", (cTemp)->CODPAI } } , "AKO" )
				(cAlias)->HHU_CODPAI := (cTemp)->CODPAI
			Else
				(cAlias)->HHU_CTGERP := BIXDoPkOrigem( { {"AKO_CODIGO", LK_EMPTY },{ "AKO_CO" , LK_EMPTY } } , "AKO")
				(cAlias)->HHU_CODPAI := LK_EMPTY
				
				//-------------------------------------------------------------------
				// Lista as visões superiores que não são sintéticas. 
				//-------------------------------------------------------------------		
				If ! ( Empty( (cTemp)->CODIGOPAI ) )
					If ( aScan( aUpper,{|x| Alltrim( x ) == Alltrim( (cTemp)->CODIGOPAI ) } ) == 0 )
						Aadd( aUpper, Alltrim( (cTemp)->CODIGOPAI ) )
					EndIf
				EndIf	
			EndIf
			
			(cTemp)->( DBSkip() )		
		EndDo
	Else 
		SysOut("BIXVisaoGer", GetMsg(ID_MSGVGDES) ) //###"Parâmetro ativo no wizard para desabilitar processamento de visões gerenciais."
	EndIf
	
   	//-------------------------------------------------------------------
	// Loga as visões superiores não sintéticas. 
	//-------------------------------------------------------------------	
	If ! ( Empty( aUpper ) )
		BIXSetLog( EVENT_RUNNING, "HHU",,,,, GetMsg(ID_MSGVISIN) + cBIConcatWSep( ",", aUpper ) + GetMsg(ID_MSGINDSP) + GetMsg(ID_MSGNSINT))
	EndIf	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Fluxo de dados de AKO. 

@return cTemp, caracter, Alias temporário.

@author  BITEAM
@version P11 
@since   22/03/2013 
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cVision )
	Local cQuery    := ""     
	Local cTemp 	:= GetNextAlias()  
	
	Default cVision	:= ""
	
	cQuery += " SELECT X.AKO_CODIGO AS CODIGO , X.AKO_CO     AS CO     , "
	cQuery += "        X.AKO_DESCRI AS DESCRI , X.AKO_ORDEM  AS ORDEM  , "
	cQuery += "       ( SELECT Y.AKO_CODIGO FROM " + RetSqlName("AKO") + " Y  "
	cQuery += "         WHERE  Y.AKO_CODIGO = X.AKO_CODIGO "
	cQuery += "           AND  Y.AKO_CO     = X.AKO_COPAI  "
	cQuery += "           AND  Y.AKO_CLASSE = '2'          "
	cQuery += "           AND  Y.AKO_FILIAL = X.AKO_FILIAL "
	cQuery += "           AND  Y.D_E_L_E_T_ = ''           "
	cQuery += "         GROUP BY Y.AKO_CODIGO)               AS CODIGOPAI, "
	cQuery += "       ( SELECT Y.AKO_CO FROM " + RetSqlName("AKO") + " Y      "
	cQuery += "         WHERE  Y.AKO_CODIGO = X.AKO_CODIGO "
	cQuery += "           AND  Y.AKO_CO     = X.AKO_COPAI  "
	cQuery += "           AND  Y.AKO_CLASSE = '2'          "
	cQuery += "           AND  Y.AKO_FILIAL = X.AKO_FILIAL " 
	cQuery += "           AND  Y.D_E_L_E_T_ = ''           "
	cQuery += "         GROUP  BY Y.AKO_CO)                  AS CODPAI     "
	cQuery += " FROM " + RetSqlName("AKO") + " X "
	cQuery += " WHERE X.AKO_FILIAL = '" + xFilial("AKO") + "' "        
	cQuery += "   AND X.D_E_L_E_T_ = '' "
	
	//-------------------------------------------------------------------
	// Filtra as visões gerenciais.
	//-------------------------------------------------------------------  		
	If ! ( Empty( cVision  ) )
		cQuery += "       AND X.AKO_CODIGO  IN ( " + cVision + " ) "
	EndIf  

	//-------------------------------------------------------------------
	// Transforma o DML.
	//-------------------------------------------------------------------  	
	cQuery := ChangeQuery( cQuery )  

	//-------------------------------------------------------------------
	// Monta o alias temporário com o resultado do DML. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), cTemp, .T., .F. ) 	
Return cTemp