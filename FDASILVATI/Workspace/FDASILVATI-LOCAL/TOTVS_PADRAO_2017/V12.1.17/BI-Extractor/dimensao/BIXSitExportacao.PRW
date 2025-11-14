#INCLUDE "BIXDEFS.CH"
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitExportacao
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   12/08/2010
/*/
//-------------------------------------------------------------------
Function BIXSitExportacao( aParameter )
	BIXSitExportacao():BIXSitExportacao( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitExportacao
As informações são visualizadas pela situação do processo de exportação. 
Exemplo: Aberto, Faturado, Embarcado, Cancelado. 

@author  BI TEAM
@version P12 
@since   12/08/2010
/*/
//-------------------------------------------------------------------
Class BIXSitExportacao from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXSitExportacao() CONSTRUCTOR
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
Method New() class BIXSitExportacao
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
Method BIXNoSX() class BIXSitExportacao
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
Method BIXNoSXTable() class BIXSitExportacao 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HGJ_SITEXP" , "C", 32, 0, FK, "SX5"} )
	aAdd( aFields, {"HGJ_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HGJ_DESC"   , "C", 55, 0} ) 
	
	aAdd( aIndexes, {"HGJ_SITEXP"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitExportacao
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   12/08/2010
/*/
//-------------------------------------------------------------------
Method BIXSitExportacao( aParameter ) class BIXSitExportacao
	::BIXProcess( aParameter,, "HGJ" )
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
@since   12/08/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSitExportacao
	SX5->( DBSetOrder(1) )
	
	If ( SX5->( DBSeek( xFilial("SX5") + "YC" ) ) )
		While ( ! SX5->( EoF() ) .And. SX5->X5_TABELA == "YC" )
			(cAlias)->( DBAppend() )

			(cAlias)->X5_CHAVE 		:= SX5->X5_CHAVE
			(cAlias)->HGJ_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HGJ_DESC		:= X5Descri()
			
			SX5->( DBSkip() )
		EndDo
	EndIf	
Return