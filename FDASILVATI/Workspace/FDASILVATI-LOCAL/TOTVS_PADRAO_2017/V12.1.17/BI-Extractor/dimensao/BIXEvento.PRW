#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEvento
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   10/08/2010
/*/
//-------------------------------------------------------------------
Function BIXEvento( aParameter )
	BIXEvento():BIXEvento( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEvento
As informações são visualizadas por código ou descrição do Evento da 
folha de pagamento. Evento representa as ocorrências da folha de pagamento 
do colaborador, as variáveis que envolvem todos os cálculos (proventos e descontos) 
correspondentes aos funcionários e suas incidências legais (INSS, FGTS, Imposto de Renda). 

@author  BI TEAM
@version P12 
@since   10/08/2010
/*/
//-------------------------------------------------------------------
Class BIXEvento from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXEvento() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   10/08/2010
/*/
//-------------------------------------------------------------------  
Method New() class BIXEvento
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   10/08/2010
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXEvento
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   10/08/2010
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXEvento 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJR_EVENTO" , "C", 32, 0, FK, "SRV" } )
	aAdd( aFields, {"HJR_CODIGO" , "C", 40, 0} )
	aAdd( aFields, {"HJR_DESC"   , "C", 80, 0} )
	aAdd( aFields, {"HJR_INCIDE" , "C", 60, 0} )
	
	aAdd( aIndexes, {"HJR_EVENTO"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEvento
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   10/08/2010
/*/
//-------------------------------------------------------------------
Method BIXEvento( aParameter ) class BIXEvento
	::BIXProcess( aParameter,, "HJR" )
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
@since   10/08/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXEvento
	SRV->( DBSetOrder( 1 ) )
	
	If( SRV->( DBSeek(xFilial("SRV")) ) )
		While ( ! SRV->( EoF() ) .And. SRV->RV_FILIAL == xFilial("SRV") )	
			(cAlias)->( DBAppend() )
			
			(cAlias)->RV_COD 		:= SRV->RV_COD
			(cAlias)->HJR_CODIGO	:= SRV->RV_COD
			(cAlias)->HJR_DESC		:= SRV->RV_DESC
			(cAlias)->HJR_INCIDE	:= DESC_EMPTY
			
			SRV->( DBSkip() )
		EndDo	
	EndIf
Return