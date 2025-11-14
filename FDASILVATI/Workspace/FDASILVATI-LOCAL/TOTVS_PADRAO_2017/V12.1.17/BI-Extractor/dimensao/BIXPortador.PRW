#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPortador
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   26/06/2010
/*/
//-------------------------------------------------------------------
Function BIXPortador( aParameter )
	BIXPortador():BIXPortador( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPortador
As informações são visualizadas por código ou descrição do portador. 
Portador é a entidade que movimenta valores, recebe a posse de títulos 
para efetuar a cobrança, executa pagamentos, entre outras coisas. 
Normalmente, o portador é uma entidade bancária, mas também podem ser 
portadores não bancários como o caixa da empresa, por exemplo.

@author  BI TEAM
@version P12 
@since   26/06/2010
/*/
//-------------------------------------------------------------------
Class BIXPortador from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXPortador() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   21/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXPortador
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   21/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXPortador
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   21/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXPortador 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HG4_BANCO"  , "C", 32, 0, FK, "SA6"} )
	aAdd( aFields, {"HG4_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HG4_TIPO"   , "C", 01, 0} ) 
	aAdd( aFields, {"HG4_DESC"   , "C", 40, 0} ) 
	aAdd( aFields, {"HG4_DESCTP" , "C", 30, 0} ) 
	aAdd( aFields, {"HG4_AGECIA" , "C", 10, 0} ) 
	aAdd( aFields, {"HG4_NUMCON" , "C", 10, 0} ) 
	
	aAdd( aIndexes, {"HG4_BANCO"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPortador
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Method BIXPortador( aParameter ) class BIXPortador
	::BIXProcess( aParameter,, "HG4" )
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
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPortador
   local aBank	:= {}                                         
	
	SA6->( DBSetOrder(1) )
	SA6->( DBSeek(xFilial("SA6") ) )
	
	While ( ! SA6->( EoF() ) .AND. SA6->A6_FILIAL == xFilial("SA6") )
	 	//-------------------------------------------------------------------
		// Insere o registro contendo somente o banco. 
		//-------------------------------------------------------------------  			
		If ( aScan( aBank, {|x| x == SA6->A6_COD }) == 0 )
			(cAlias)->( DBAppend() )

			(cAlias)->A6_COD 		:= SA6->A6_COD
			(cAlias)->A6_AGENCIA	:= ""
			(cAlias)->A6_NUMCON 	:= ""
			(cAlias)->HG4_CODIGO 	:= SA6->A6_COD
			(cAlias)->HG4_DESC 	 	:= SA6->A6_NOME
			(cAlias)->HG4_AGECIA	:= ""
			(cAlias)->HG4_NUMCON	:= ""
			
			aAdd( aBank, SA6->A6_COD ) 
		endif

		(cAlias)->( DBAppend() )

	 	//-------------------------------------------------------------------
		// Insere o registro contendo o banco, agência e conta corrente
		//-------------------------------------------------------------------  		  
		(cAlias)->A6_COD 		:= SA6->A6_COD
		(cAlias)->A6_AGENCIA	:= SA6->A6_AGENCIA
		(cAlias)->A6_NUMCON 	:= SA6->A6_NUMCON
		(cAlias)->HG4_CODIGO 	:= SA6->A6_COD
		(cAlias)->HG4_DESC 	 	:= SA6->A6_NOME
		(cAlias)->HG4_AGECIA	:= SA6->A6_AGENCIA
		(cAlias)->HG4_NUMCON	:= SA6->A6_NUMCON
	
		SA6->( DBSkip() )
	EndDo
Return