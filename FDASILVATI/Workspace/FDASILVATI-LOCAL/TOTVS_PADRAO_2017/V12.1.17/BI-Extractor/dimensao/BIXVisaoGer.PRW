#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXMSGREJ.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVisaoGer
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   22/03/2013
/*/
//-------------------------------------------------------------------
Function BIXVisaoGer( aParameter )
	BIXVisaoGer():BIXVisaoGer( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVisaoGer
As informações são visualizadas pela classificação e organização das 
entidades orçamentárias, bem como centro de custo, classe de valor, 
item contábil, conta orçamentárias, etc. em contas gerenciais, flexibilizando 
a visão gerencial dos itens orçados.

@author  BI TEAM
@version P12 
@since   22/03/2013
/*/
//-------------------------------------------------------------------
Class BIXVisaoGer from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXVisaoGer() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   22/03/2013
/*/
//-------------------------------------------------------------------  
Method New() class BIXVisaoGer
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   22/03/2013
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXVisaoGer
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   22/03/2013
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXVisaoGer 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HHU_CTGER"  , "C", 32, 0, FK, "AKO" } )
	aAdd( aFields, {"HHU_CTGERP" , "C", 32, 0, UK } )
	aAdd( aFields, {"HHU_CODIGO" , "C", 20, 0} )
	aAdd( aFields, {"HHU_DESC"   , "C", 50, 0} )
	aAdd( aFields, {"HHU_CODPAI" , "C", 20, 0} )
	aAdd( aFields, {"HHU_DESCV"  , "C", 80, 0} )
	aAdd( aFields, {"HHU_ORDEM"  , "C", 10, 0} )
	aAdd( aFields, {"HHU_VISAO"  , "C", 03, 0} )
	
	aAdd( aIndexes, {"HHU_CTGER"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVisaoGer
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   22/03/2013
/*/
//-------------------------------------------------------------------
Method BIXVisaoGer( aParameter ) class BIXVisaoGer
	::BIXProcess( aParameter,, "HHU" )
Return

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
	Local cVision	:= BIXParamTrim( BIXParInfo( PARM_VISGER, "C", "" ), ";" ) 	

	//-------------------------------------------------------------------
	// Verifica se o processamento de visões gerenciais está habilitado. 
	//-------------------------------------------------------------------	
	If ( AllTrim( cVision ) <> "'ZZ'" )
		cTemp := BIXMainFlow(cVision)

		While ( ! (cTemp)->( EoF() ) )
			(cAlias)->( DBAppend() )

			(cAlias)->AKO_CODIGO := (cTemp)->CODIGO 
			(cAlias)->AKO_CO     := (cTemp)->CO
			(cAlias)->HHU_VISAO  := (cTemp)->CODIGO
			(cAlias)->HHU_CODIGO := (cTemp)->CO
			(cAlias)->HHU_DESC   := (cTemp)->DESCRI
			(cAlias)->HHU_ORDEM  := (cTemp)->ORDEM 

			AKN->( dbSetOrder( 1 ) )
			
			If AKN->( DBSeek( xFilial("AKN") + (cTemp)->CODIGO ) )
				(cAlias)->HHU_DESCV  := AKN->AKN_DESCRI              		
			Else
				(cAlias)->HHU_DESCV  := DESC_EMPTY
			EndIf
			
			//-------------------------------------------------------------------
			// Verifica se a visão superior é sintética. 
			//-------------------------------------------------------------------				
			If ( ! Empty( (cTemp)->CODIGOPAI ) .AND. ! Empty( (cTemp)->CODPAI ) )
				(cAlias)->HHU_CTGERP := BIXBEPkOrigem( { { "AKO_CODIGO", (cTemp)->CODIGOPAI  }, { "AKO_CO", (cTemp)->CODPAI } } , "AKO" )
				(cAlias)->HHU_CODPAI := (cTemp)->CODPAI
			Else
				(cAlias)->HHU_CTGERP := BIXBEPkOrigem( { { "AKO_CODIGO", LK_EMPTY },{ "AKO_CO" , LK_EMPTY } } , "AKO")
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
		BIXSysOut("BIXVisaoGer", STR0151 ) //###"Parâmetro ativo no wizard para desabilitar processamento de visões gerenciais."
	EndIf
	
   	//-------------------------------------------------------------------
	// Loga as contas superiores não sintéticas. 
	//-------------------------------------------------------------------	
	If ! ( Empty( aUpper ) )
		BIXLogAdd( EVENT_RUNNING, "HHU",,,,, CHR(9) + STR0150 + cBIConcatWSep( ",", aUpper )  + STR0159 + CHR(9) + STR0221 ) // Visão Gerencial [###]indicada(o) como superior a(ao)###não são sintéticos	
	EndIf	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Fluxo de dados de AKO. 

@return cTemp, caracter, Alias temporário.

@author  Valdiney V GOMES
@version P11 
@since   16/12/2016 
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cID )
	Local cFlow	:= ""  
	Local cTemp := GetNextAlias()

	Default cID := ""

	cFlow += " SELECT X.AKO_CODIGO AS CODIGO , X.AKO_CO     AS CO     , "
	cFlow += "        X.AKO_DESCRI AS DESCRI , X.AKO_ORDEM  AS ORDEM  , "
	cFlow += "       ( SELECT Y.AKO_CODIGO FROM " + RetSQLName("AKO") + " Y  "
	cFlow += "         WHERE  Y.AKO_CODIGO = X.AKO_CODIGO "
	cFlow += "           AND  Y.AKO_CO     = X.AKO_COPAI  "
	cFlow += "           AND  Y.AKO_CLASSE = '2'          "
	cFlow += "           AND  Y.AKO_FILIAL = X.AKO_FILIAL "
	cFlow += "           AND  Y.D_E_L_E_T_ = ''           "
	cFlow += "         GROUP BY Y.AKO_CODIGO)               AS CODIGOPAI, "
	cFlow += "       ( SELECT Y.AKO_CO FROM " + RetSQLName("AKO") + " Y      "
	cFlow += "         WHERE  Y.AKO_CODIGO = X.AKO_CODIGO "
	cFlow += "           AND  Y.AKO_CO     = X.AKO_COPAI  "
	cFlow += "           AND  Y.AKO_CLASSE = '2'          "
	cFlow += "           AND  Y.AKO_FILIAL = X.AKO_FILIAL " 
	cFlow += "           AND  Y.D_E_L_E_T_ = ''           "
	cFlow += "         GROUP  BY Y.AKO_CO)                  AS CODPAI     "
	cFlow += " FROM " + RetSQLName("AKO") + " X "
	cFlow += " WHERE X.AKO_FILIAL = '" + xFilial("AKO") + "' "        
	cFlow += "   AND X.D_E_L_E_T_ = '' "

	//-------------------------------------------------------------------
	// Filtra as visões gerenciais.
	//-------------------------------------------------------------------  		
	If !( Empty( cID ) )
		cFlow += "       AND X.AKO_CODIGO  IN ( " + cID + " ) "
	EndIf  

	//-------------------------------------------------------------------
	// Transforma o DML.
	//-------------------------------------------------------------------  	
	cFlow := ChangeQuery( cFlow )  

	//-------------------------------------------------------------------
	// Monta o alias temporário com o resultado do DML. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cFlow ), cTemp, .T., .F. ) 
Return cTemp 

