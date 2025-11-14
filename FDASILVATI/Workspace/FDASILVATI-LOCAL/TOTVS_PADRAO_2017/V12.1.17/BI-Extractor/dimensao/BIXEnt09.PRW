#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXMSGREJ.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEnt09
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   25/02/2013
/*/
//-------------------------------------------------------------------
Function BIXEnt09( aParameter )
	BIXEnt09():BIXEnt09( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEnt09
As informações são visualizadas pelo nono item de detalhe do Plano de 
Entidades da contabilidade gerencial.

@author  BI TEAM
@version P12 
@since   25/02/2013
/*/
//-------------------------------------------------------------------
Class BIXEnt09 from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXEnt09() CONSTRUCTOR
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
Method New() class BIXEnt09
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
Method BIXNoSX() class BIXEnt09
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
Method BIXNoSXTable() class BIXEnt09 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HHS_ENOR09" , "C", 32, 0, FK, "CV0" } )
	aAdd( aFields, {"HHS_ENOP09" , "C", 32, 0, UK} )
	aAdd( aFields, {"HHS_CODIGO" , "C", 15, 0} )
	aAdd( aFields, {"HHS_DESC"   , "C", 30, 0} )
	aAdd( aFields, {"HHS_ENOPAI" , "C", 15, 0} )
	aAdd( aFields, {"HHS_DESCPL" , "C", 02, 0} )
	
	aAdd( aIndexes, {"HHS_ENOR09"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEnt09
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   25/02/2013
/*/
//-------------------------------------------------------------------
Method BIXEnt09( aParameter ) class BIXEnt09
	::BIXProcess( aParameter,, "HHS" )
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
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXEnt09
	Local aUpper	:= {}
	Local cUpper	:= ""
	Local nRecno	:= 0

	CV0->( DBSetOrder(1) )
	CV0->( DBSeek( xFilial("CV0") + "09" ) )
	
	While ( ! CV0->( EoF() ) .And. CV0->CV0_FILIAL == xFilial("CV0") .And. CV0->CV0_PLANO == "09" )
		(cAlias)->( DBAppend() )
		
		(cAlias)->CV0_PLANO  := CV0->CV0_PLANO
		(cAlias)->CV0_CODIGO := CV0->CV0_CODIGO
		(cAlias)->HHS_CODIGO := CV0->CV0_CODIGO
		(cAlias)->HHS_DESC   := CV0->CV0_DESC 		
		(cAlias)->HHS_DESCPL := CV0->CV0_PLANO 

		//-------------------------------------------------------------------
		// Recupera as informações da conta superior. 
		//-------------------------------------------------------------------		
		cUpper := CV0->CV0_ENTSUP 
		nRecno := CV0->( Recno() ) 

		//-------------------------------------------------------------------
		// Verifica se a conta superior é sintética. 
		//-------------------------------------------------------------------	
		If ( CV0->( DBSeek(xFilial("CV0") + "09" + cUpper ) ) .And. CV0->CV0_CLASSE == "1" ) 
			(cAlias)->HHS_ENOP08 	:= BIXBEPkOrigem( {{"CV0_PLANO","09"}, {"CV0_CODIGO", cUpper}}, "CV0")
			(cAlias)->HHS_ENOPAI 	:= cUpper
		Else			
			(cAlias)->HHS_ENOP08 	:= BIXBEPkOrigem( {{"CV0_PLANO", LK_EMPTY}, {"CV0_CODIGO", LK_EMPTY}}, "CV0")
			(cAlias)->HHS_ENOPAI 	:= LK_EMPTY
			
			//-------------------------------------------------------------------
			// Lista as contas superiores que não são sintéticas. 
			//-------------------------------------------------------------------		
			If ! ( Empty( cUpper ) )
				If ( aScan( aUpper,{|x| Alltrim( x ) == Alltrim( cUpper ) } ) == 0 )
					Aadd( aUpper, Alltrim( cUpper ) )
				EndIf
			EndIf			
		EndIf
		
		CV0->( DBGoTo(nRecno))
		CV0->( DBSkip() )
	EndDo
	
   	//-------------------------------------------------------------------
	// Loga as contas superiores não sintéticas. 
	//-------------------------------------------------------------------	
	If ! ( Empty( aUpper ) )
		BIXLogAdd( EVENT_RUNNING, "HHS",,,,, CHR(9) + STR0149 + cBIConcatWSep( ",", aUpper )  + STR0159 + CHR(9) + STR0221 ) //Entidade Orçamentária 09 [###]indicada(o) como superior a(ao)###não são sintéticos	
	EndIf	
Return