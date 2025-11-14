#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXMSGREJ.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCentroCusto
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   26/06/2010
/*/
//-------------------------------------------------------------------
Function BIXCentroCusto( aParameter )
	BIXCentroCusto():BIXCentroCusto( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCentroCusto
As informações são visualizadas por código ou descrição do Centro de 
Custo. Centro de Custo é o identificador da seção de uma empresa que 
recebe as cargas dos custos e/ou receitas obtidas na elaboração de bens 
e serviços, possibilitando saber o quanto se aplicou para mantê-la.

@author  BI TEAM
@version P12 
@since   26/06/2010
/*/
//-------------------------------------------------------------------
Class BIXCentroCusto from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXCentroCusto() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
	Method BIXGroupBy()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   18/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXCentroCusto
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   18/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXCentroCusto
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   18/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXCentroCusto 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJ5_CCUSTO" , "C", 32, 0, FK, "CTT"} )
	aAdd( aFields, {"HJ5_CODIGO" , "C", 25, 0} )
	aAdd( aFields, {"HJ5_DESC"   , "C", 60, 0} ) 
	aAdd( aFields, {"HJ5_PLCUST" , "C", 08, 0} )
	aAdd( aFields, {"HJ5_CCPAI"  , "C", 32, 0, UK} )
	aAdd( aFields, {"HJ5_CODPAI" , "C", 25, 0} )

	aAdd( aIndexes, {"HJ5_CCUSTO"} )  
Return { aFields, aIndexes } 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGroupBy
Identifica os campos que serão utilizados para consolidação de dados.  
           
@Return aGroup, array, Array no formato { [ENTITY], { [CAMPO CHAVE], [CAMPO ORIGEM], [DESCRIÇÃO] } }  

@author  Valdiney V GOMES
@version P12 
@since   16/03/2016
/*/
//-------------------------------------------------------------------  
Method BIXGroupBy() class BIXCentroCusto
	Local aFields := {}
	
	aAdd( aFields, {} )		
	aAdd( aFields, { "HJ5_CCUSTO", "CTT_CUSTO" } )
Return { "HJ5", aFields }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCentroCusto
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   12/08/2010
/*/
//-------------------------------------------------------------------
Method BIXCentroCusto( aParameter ) class BIXCentroCusto
	::BIXProcess( aParameter,, "HJ5" )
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
@since   26/06/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCentroCusto
	Local aUpper	:= {}
	Local cUpper	:= ""
	Local nRecno	:= 0
	
	CTT->( DBSetOrder(1) )
	CTT->( DBSeek(xFilial("CTT")) )
	
	While ( ! CTT->(EoF() ) .And. CTT->CTT_FILIAL == xFilial("CTT") )	
		(cAlias)->( DBAppend() )
		
		(cAlias)->CTT_CUSTO  := CTT->CTT_CUSTO
		(cAlias)->HJ5_CODIGO := CTT->CTT_CUSTO
		(cAlias)->HJ5_DESC   := CTT->CTT_DESC01
		(cAlias)->HJ5_PLCUST := LK_EMPTY
	
		//-------------------------------------------------------------------
		// Recupera as informações da conta superior. 
		//-------------------------------------------------------------------			
		cUpper := CTT->CTT_CCSUP 
		nRecno := CTT->( Recno() )

		//-------------------------------------------------------------------
		// Verifica se a conta superior é sintética. 
		//-------------------------------------------------------------------			
		If ( CTT->( DBSeek( xFilial("CTT") + cUpper ) ) .And. CTT->CTT_CLASSE == "1" )
			(cAlias)->HJ5_CODPAI 	:= cUpper
			(cAlias)->HJ5_CCPAI  	:= BIXBEPkOrigem({{"CTT_CUSTO", cUpper}}, "CTT")
		Else			
			(cAlias)->HJ5_CCPAI  	:= BIXBEPkOrigem({{"CTT_CUSTO", LK_EMPTY}}, "CTT")
			(cAlias)->HJ5_CODPAI 	:= LK_EMPTY
			
			//-------------------------------------------------------------------
			// Lista as contas superiores que não são sintéticas. 
			//-------------------------------------------------------------------	
			If ! ( Empty( cUpper ) )
				If ( aScan( aUpper, {|x| Alltrim(x) == Alltrim( cUpper ) } ) == 0 )
					Aadd( aUpper, AllTrim( cUpper ) )
				EndIf 
			EndIf
		EndIf
		
		CTT->( DBGoTo(nRecno) )
		CTT->( DBSkip() )
	EndDo

   	//-------------------------------------------------------------------
	// Loga as contas superiores não sintéticas. 
	//-------------------------------------------------------------------	
	If ! ( Empty( aUpper ) )
		BIXLogAdd( EVENT_RUNNING, "HJ5",,,,, CHR(9) + STR0028 + cBIConcatWSep( ",", aUpper ) + STR0159 + CHR(9) + STR0221 ) // Centro de Custo [###]indicada(o) como superior a(ao)###não são sintéticos
	EndIf
Return