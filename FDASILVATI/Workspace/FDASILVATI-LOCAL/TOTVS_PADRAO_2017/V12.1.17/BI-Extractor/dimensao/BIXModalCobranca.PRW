#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXModalCobranca
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12
@since   26/06/2010
/*/
//-------------------------------------------------------------------
function BIXModalCobranca(aParameter)
	BIXModalCobranca():BIXModalCobranca(aParameter)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXModalCobranca
Visualiza as informações por modalidade de cobrança. 
Exemplos: Cobrança Simples, Caução, Vendor, Carteira, Representante, 
Desconto, Cheque, Nota Promissória.

@author  BI TEAM
@version P12 
@since   27/07/2010
/*/
//-------------------------------------------------------------------
Class BIXModalCobranca from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXModalCobranca() CONSTRUCTOR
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
Method New() class BIXModalCobranca
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXModalCobranca
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Tamara Clemente
@version P12 
@since   21/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXModalCobranca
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
Method BIXNoSXTable() class BIXModalCobranca 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HJF_MODALI" , "C", 32, 0, FK, "SX5"} )
	aAdd( aFields, {"HJF_CODIGO" , "C", 20, 0} )
	aAdd( aFields, {"HJF_DESC"   , "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HJF_MODALI"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXModalCobranca
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12 
@since   27/07/2010
/*/
//-------------------------------------------------------------------
method BIXModalCobranca(aParam) class BIXModalCobranca	
	::BIXProcess(aParam,, "HJF")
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
@since   27/07/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXModalCobranca
	SX5->( dbSetOrder(1) )

	If SX5->( dbSeek(xFilial("SX5")+'07') )
		While SX5->(! EoF() ) .And. SX5->X5_FILIAL == xFilial("SX5") .And. SX5->X5_TABELA == '07'
			(cAlias)->( dbAppend() )
			
			(cAlias)->X5_CHAVE   := SX5->X5_CHAVE
			(cAlias)->HJF_CODIGO := SX5->X5_CHAVE
			(cAlias)->HJF_DESC	 := X5Descri()

			SX5->( dbSkip() )
		EndDo
	EndIf
	
Return