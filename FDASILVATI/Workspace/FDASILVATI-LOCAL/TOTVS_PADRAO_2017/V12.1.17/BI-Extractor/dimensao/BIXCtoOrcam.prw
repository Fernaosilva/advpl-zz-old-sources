#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXMSGREJ.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCtoOrcam
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   25/02/2013
/*/
//-------------------------------------------------------------------
Function BIXCtoOrcam( aParameter )
	BIXCtoOrcam():BIXCtoOrcam( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCtoOrcam
s informações são visualizadas pelo item principal da estrutura organizacional 
para elaboração de planilhas orçamentárias da empresa, sendo o guia para 
o detalhamento dos itens a serem orçados. 

@author  BI TEAM
@version P12 
@since   25/02/2013
/*/
//-------------------------------------------------------------------
Class BIXCtoOrcam from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXCtoOrcam() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   25/02/2013
/*/
//-------------------------------------------------------------------  
Method New() class BIXCtoOrcam
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   25/02/2013
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXCtoOrcam
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   25/02/2013
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXCtoOrcam 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HHL_CTORCT" , "C", 32, 0, FK, "AK5" } )
	aAdd( aFields, {"HHL_CTORCP" , "C", 32, 0, UK} )
	aAdd( aFields, {"HHL_CODIGO" , "C", 12, 0} )
	aAdd( aFields, {"HHL_DESC"   , "C", 60, 0} )
	aAdd( aFields, {"HHL_CTPAI"  , "C", 12, 0} )
	
	aAdd( aIndexes, {"HHL_CTORCT"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCtoOrcam
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   25/02/2013
/*/
//-------------------------------------------------------------------
Method BIXCtoOrcam( aParameter ) class BIXCtoOrcam
	::BIXProcess( aParameter,, "HHL" )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@version P12 
@since   25/02/2013
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCtoOrcam
	Local aUpper	:= {}
	Local cUpper	:= ""
	Local nRecno	:= 0

	AK5->( DBSetOrder(1) )
	AK5->( DBSeek( xFilial("AK5") ) )
	
	While ( ! AK5->( EoF() ) .And. AK5->AK5_FILIAL == xFilial("AK5") )
		(cAlias)->( DBAppend() )
		
		(cAlias)->AK5_CODIGO := AK5->AK5_CODIGO
		(cAlias)->HHL_CODIGO := AK5->AK5_CODIGO
		(cAlias)->HHL_DESC   := AK5->AK5_DESCRI

		//-------------------------------------------------------------------
		// Recupera as informações da conta superior. 
		//-------------------------------------------------------------------		
		cUpper := AK5->AK5_COSUP 
		nRecno := AK5->( Recno() ) 

		//-------------------------------------------------------------------
		// Verifica se a conta superior é sintética. 
		//-------------------------------------------------------------------	
		If ( AK5->( DBSeek(xFilial("AK5") + cUpper ) ) .And. AK5->AK5_TIPO == "1" ) 
			(cAlias)->HHL_CTORCP 	:= BIXBEPkOrigem( {{"AK5_CODIGO", cUpper}}, "AK5")
			(cAlias)->HHL_CTPAI 	:= cUpper
		Else			
			(cAlias)->HHL_CTORCP 	:= BIXBEPkOrigem( {{"AK5_CODIGO", LK_EMPTY}}, "AK5")
			(cAlias)->HHL_CTPAI 	:= LK_EMPTY
			
			//-------------------------------------------------------------------
			// Lista as contas superiores que não são sintéticas. 
			//-------------------------------------------------------------------		
			If ! ( Empty( cUpper ) )
				If ( aScan( aUpper,{|x| Alltrim( x ) == Alltrim( cUpper ) } ) == 0 )
					Aadd( aUpper, Alltrim( cUpper ) )
				EndIf
			EndIf			
		EndIf
		
		AK5->( DBGoTo(nRecno))
		AK5->( DBSkip() )
	EndDo
	
   	//-------------------------------------------------------------------
	// Loga as contas superiores não sintéticas. 
	//-------------------------------------------------------------------	
	If ! ( Empty( aUpper ) )
		BIXLogAdd( EVENT_RUNNING, "HHL",,,,, CHR(9) + STR0144 + cBIConcatWSep( ",", aUpper )  + STR0159 + CHR(9) + STR0221 ) //Conta Orçamentária [###]indicada(o) como superior a(ao)###não são sintéticos	
	EndIf
Return