#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRegComercial
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   10/09/2012
/*/
//-------------------------------------------------------------------
function BIXRegComercial(aParameter)
	BIXRegComercial():BIXRegComercial(aParameter)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRegComercial
As informações são visualizadas por Região Comercial que são localizações 
comerciais na qual a empresa, seus estabelecimentos, clientes e 
representantes atuam.

@author  BI TEAM
@version P12 
@since   10/09/2012
/*/
//-------------------------------------------------------------------
Class BIXRegComercial from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXRegComercial() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Tamara Clemente
@version P12 
@since   04/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXRegComercial
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRegComercial
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Tamara Clemente
@version P12 
@since   04/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXRegComercial
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Tamara Clemente
@version P12 
@since   04/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXRegComercial 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HGD_REGCOM"   , "C", 32, 0, FK, "ACY"} )
	aAdd( aFields, {"HGD_CODIGO" , "C", 12, 0} )
	aAdd( aFields, {"HGD_DESC"   , "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HGD_REGCOM"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRegComercial
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12 
@since   10/09/2012
/*/
//-------------------------------------------------------------------
method BIXRegComercial(aParameter) class BIXRegComercial
	::BIXProcess( aParameter,, "HGD" )
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@version P12 
@since   10/09/2012
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) Class BIXRegComercial
	ACY->( DbSetOrder(1) )

	If ACY->( DbSeek(xFilial("ACY")))
		While ACY->(! EoF() ) .And. ACY->ACY_FILIAL == xFilial("ACY")
			(cAlias)->( DbAppend() )

			(cAlias)->ACY_GRPVEN  := ACY->ACY_GRPVEN		
			(cAlias)->HGD_CODIGO  := ACY->ACY_GRPVEN
			(cAlias)->HGD_DESC    := ACY->ACY_DESCRI

			ACY->( DbSkip() )
		EndDo
	EndIf
Return