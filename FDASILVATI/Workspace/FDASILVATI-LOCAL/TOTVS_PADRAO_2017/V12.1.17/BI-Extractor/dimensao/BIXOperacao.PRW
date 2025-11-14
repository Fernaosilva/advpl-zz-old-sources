#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOperacao
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   26/06/2010
/*/
//-------------------------------------------------------------------
function BIXOperacao(aParameter)
	BIXOperacao():BIXOperacao(aParameter)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOperacao
Visualiza as informações por operação do processo de produção.

@author  BI TEAM
@version P12 
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Class BIXOperacao from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXOperacao() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Tamara Clemente
@version P12 
@since   05/12/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXOperacao
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOperacao
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Tamara Clemente
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXOperacao
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Tamara Clemente
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXOperacao 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HQC_OPERA"  , "C", 32, 0, FK, "SG2"} )
	aAdd( aFields, {"HQC_CODROT" , "C", 16, 0} )
	aAdd( aFields, {"HQC_CODPRO" , "C", 30, 0} )
	aAdd( aFields, {"HQC_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HQC_DESC"   , "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HQC_OPERA"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOperacao
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 
@author  BI TEAM
@version P12
@since   26/07/2010
/*/
//-------------------------------------------------------------------
method BIXOperacao(aParameter) class BIXOperacao
	::BIXProcess(aParameter, , "HQC")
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
@since   26/07/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXOperacao
	SG2->( dbSetOrder(1) )

	If SG2->( dbSeek(xFilial("SG2")) )
		While SG2->(! EoF() ) .And. SG2->G2_FILIAL == xFilial("SG2")
			(cAlias)->( dbAppend() )

			(cAlias)->G2_PRODUTO  := SG2->G2_PRODUTO
			(cAlias)->G2_CODIGO   := SG2->G2_CODIGO
			(cAlias)->G2_OPERAC   := SG2->G2_OPERAC
			
			(cAlias)->HQC_CODIGO  := SG2->G2_OPERAC
			(cAlias)->HQC_CODPRO  := SG2->G2_PRODUTO
			(cAlias)->HQC_CODROT  := SG2->G2_CODIGO
			(cAlias)->HQC_DESC    := SG2->G2_DESCRI
			
			SG2->( dbSkip() )
		EndDo
	EndIf
	
return
