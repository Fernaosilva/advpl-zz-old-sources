#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXMSGREJ.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCont
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   18/11/2010
/*/
//-------------------------------------------------------------------
Function BIXCont(aParameter)
	BIXCont():BIXCont(aParameter)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCont
Visualiza as informações por código ou nome da Conta Contábil que está 
relacionada a um plano de contas. Conta Contábil é o elemento contábil 
destinado a sintetizar, mediante débitos e créditos, as operações 
financeiras e patrimoniais, classificadas segundo os tipos dos 
componentes do patrimônio (bens, direitos e obrigações), dos custos, 
despesas ou consumos, das rendas ou receitas, do capital e dos lucros 
ou perdas.

@author  BI TEAM
@version P12 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
Class BIXCont from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXCont() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Tamara Clemente
@version P12 
@since   21/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXCont
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCont
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Tamara Clemente
@version P12 
@since   21/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXCont
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Tamara Clemente
@version P12 
@since   21/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXCont 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HJE_CNTCTB" 	, "C", 32, 0, FK, "CT1"} )
	aAdd( aFields, {"HJE_CNTCTP"    , "C", 32, 0, UK } )
	aAdd( aFields, {"HJE_PLCONT" 	, "C", 08, 0} )
	aAdd( aFields, {"HJE_CNTPAI"    , "C", 40, 0} )
	aAdd( aFields, {"HJE_CODIGO"    , "C", 40, 0} )
	aAdd( aFields, {"HJE_DESC"		, "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HJE_CNTCTB"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------

/*/{Protheus.doc} BIXCont
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
Method BIXCont(aParameter) class BIXCont
	::BIXProcess(aParameter,, "HJE")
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
@since   22/07/2010

/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCont
	Local aUpper	:= {}
	Local cUpper	:= ""
	Local nRecno	:= 0
	
	CT1->( DBSetOrder(1) )
	CT1->( DBSeek(xFilial("CT1")) )
	
	While ( ! CT1->(EoF() ) .And. CT1->CT1_FILIAL == xFilial("CT1") )	
		(cAlias)->( DBAppend() )
		
		(cAlias)->CT1_CONTA	:= CT1->CT1_CONTA
		(cAlias)->HJE_CODIGO := CT1->CT1_CONTA
		(cAlias)->HJE_DESC   := CT1->CT1_DESC01
		(cAlias)->HJE_PLCONT := LK_EMPTY
	
		//-------------------------------------------------------------------
		// Recupera as informações da conta superior. 
		//-------------------------------------------------------------------			
		cUpper := CT1->CT1_CTASUP 
		nRecno := CT1->( Recno() )

		//-------------------------------------------------------------------
		// Verifica se a conta superior é sintética. 
		//-------------------------------------------------------------------			
		If ( CT1->( DBSeek( xFilial("CT1") + cUpper ) ) .And. CT1->CT1_CLASSE == "1" )
			(cAlias)->HJE_CNTPAI 	:= cUpper
			(cAlias)->HJE_CNTCTP  	:= BIXBEPkOrigem({{"CT1_CONTA", cUpper}}, "CT1")
		Else			
			(cAlias)->HJE_CNTPAI  	:= BIXBEPkOrigem({{"CT1_CONTA", LK_EMPTY}}, "CT1")
			(cAlias)->HJE_CNTCTP 	:= LK_EMPTY
			
			//-------------------------------------------------------------------
			// Lista as contas superiores que não são sintéticas. 
			//-------------------------------------------------------------------	
			If ! ( Empty( cUpper ) )
				If ( aScan( aUpper, {|x| Alltrim(x) == Alltrim( cUpper ) } ) == 0 )
					Aadd( aUpper, AllTrim( cUpper ) )
				EndIf 
			EndIf
		EndIf
		
		CT1->( DBGoTo(nRecno) )
		CT1->( DBSkip() )
	EndDo

   	//-------------------------------------------------------------------
	// Loga as contas superiores não sintéticas. 
	//-------------------------------------------------------------------	
	If ! ( Empty( aUpper ) )
		BIXLogAdd( EVENT_RUNNING, "HJE",,,,, CHR(9) + STR0086 + cBIConcatWSep( ",", aUpper ) + STR0159 + CHR(9) + STR0221 ) // Conta Contábil [###]indicada(o) como superior a(ao)###não são sintéticos
	EndIf	
Return