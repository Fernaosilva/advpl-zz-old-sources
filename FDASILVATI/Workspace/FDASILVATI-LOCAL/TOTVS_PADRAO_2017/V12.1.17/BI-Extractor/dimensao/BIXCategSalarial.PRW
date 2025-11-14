#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCategSalarial
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Function BIXCategSalarial( aParameter )
	BIXCategSalarial():BIXCategSalarial( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCategSalarial
Visualiza as informações por código ou descrição da Categoria Salarial 
dos colaboradores. Categoria Salarial é a forma como são calculados os 
vencimentos dos funcionários cadastrados no sistema. Exemplo: Mensalista, 
Semanalista, Horista, Tarefista.

@author  BI TEAM
@version P12 
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Class BIXCategSalarial from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXCategSalarial() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   05/12/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXCategSalarial
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXCategSalarial
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXCategSalarial 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJT_CATSAL", "C", 32, 0, FK, "SX5"} )
	aAdd( aFields, {"HJT_CODIGO", "C", 10, 0} )
	aAdd( aFields, {"HJT_DESC" 	, "C", 50, 0} )

	aAdd( aIndexes, {"HJT_CATSAL"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCategSalarial
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Method BIXCategSalarial( aParameter ) class BIXCategSalarial
	::BIXProcess( aParameter,, "HJT" )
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
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCategSalarial
	SX5->( DBSetOrder(1) )
	
	If ( SX5->( DBSeek( xFilial("SX5") + "28") ) )
		While ( ! SX5->( EoF() ) .AND. SX5->X5_TABELA == "28" )
			(cAlias)->( DBAppend() )

			(cAlias)->X5_CHAVE 		:= SX5->X5_CHAVE
			(cAlias)->HJT_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HJT_DESC		:= X5Descri()
			
			SX5->( DBSkip() )
		EndDo
	EndIf
Return