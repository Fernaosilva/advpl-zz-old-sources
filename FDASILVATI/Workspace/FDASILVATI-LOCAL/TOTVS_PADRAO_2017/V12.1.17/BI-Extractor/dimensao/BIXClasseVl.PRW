#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXMSGREJ.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXClasseVl
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Function BIXClasseVl( aParameter )
	BIXClasseVl():BIXClasseVl( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXClasseVl
As informações são visualizadas por Classe de Valor. Classe de valor é 
uma subdivisão dos custos contábeis que separa os valores dos centros de custo.
@author  BI TEAM
@version P12 
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Class BIXClasseVl from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXClasseVl() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   18/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXClasseVl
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
Method BIXNoSX() class BIXClasseVl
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
Method BIXNoSXTable() class BIXClasseVl 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HG8_CLVL" 	, "C", 32, 0, FK, "CTH"} )
	aAdd( aFields, {"HG8_CLVLP" , "C", 32, 0, UK} )
	aAdd( aFields, {"HG8_CODIGO", "C", 10, 0} ) 
	aAdd( aFields, {"HG8_CODPAI", "C", 10, 0} )
	aAdd( aFields, {"HG8_DESC"  , "C", 60, 0} )

	aAdd( aIndexes, {"HG8_CLVL"} )  
Return { aFields, aIndexes } 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXClasseVl
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   12/08/2010
/*/
//-------------------------------------------------------------------
Method BIXClasseVl( aParameter ) class BIXClasseVl
	::BIXProcess( aParameter,, "HG8" )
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
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXClasseVl
	Local aUpper	:= {}
	Local cUpper	:= ""
	Local nRecno	:= 0

	CTH->( DBSetOrder(1) )
	CTH->( DBSeek(xFilial("CTH") ) )
	
	While ( ! CTH->( EoF() ) .And. CTH->CTH_FILIAL == xFilial("CTH") )
		(cAlias)->( DBAppend() )
		
		(cAlias)->CTH_CLVL   := CTH->CTH_CLVL
		(cAlias)->HG8_CODIGO := CTH->CTH_CLVL
		(cAlias)->HG8_DESC   := CTH->CTH_DESC01

		//-------------------------------------------------------------------
		// Recupera as informações da conta superior. 
		//-------------------------------------------------------------------		
		cUpper := CTH->CTH_CLSUP 
		nRecno := CTH->( Recno() ) 

		//-------------------------------------------------------------------
		// Verifica se a conta superior é sintética. 
		//-------------------------------------------------------------------	
		If ( CTH->( DBSeek(xFilial("CTH") + cUpper) ) .And. CTH->CTH_CLASSE == "1" ) 
			(cAlias)->HG8_CLVLP 	:= BIXBEPkOrigem( {{"CTH_CLVL", cUpper}}, "CTH")
			(cAlias)->HG8_CODPAI 	:= cUpper
		Else			
			(cAlias)->HG8_CLVLP 	:= BIXBEPkOrigem( {{"CTH_CLVL", LK_EMPTY}}, "CTH")
			(cAlias)->HG8_CODPAI 	:= LK_EMPTY
			
			//-------------------------------------------------------------------
			// Lista as contas superiores que não são sintéticas. 
			//-------------------------------------------------------------------		
			If ! ( Empty( cUpper ) )
				If ( aScan( aUpper,{|x| Alltrim( x ) == Alltrim( cUpper ) } ) == 0 )
					Aadd( aUpper, Alltrim( cUpper ) )
				EndIf
			EndIf			
		EndIf
		
		CTH->( DBGoTo(nRecno))
		CTH->( DBSkip() )
	EndDo
	
   	//-------------------------------------------------------------------
	// Loga as contas superiores não sintéticas. 
	//-------------------------------------------------------------------	
	If ! ( Empty( aUpper ) )
		BIXLogAdd( EVENT_RUNNING, "HG8",,,,, CHR(9) + STR0099 + cBIConcatWSep( ",", aUpper )  + STR0159 + CHR(9) + STR0221 ) //Classe de Valor [###]indicada(o) como superior a(ao)###não são sintéticos	
	EndIf
Return