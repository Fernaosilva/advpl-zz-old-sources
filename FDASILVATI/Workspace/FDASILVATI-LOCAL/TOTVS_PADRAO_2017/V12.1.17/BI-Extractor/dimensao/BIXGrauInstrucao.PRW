#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrauInstrucao
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Function BIXGrauInstrucao( aParameter )
	BIXGrauInstrucao():BIXGrauInstrucao( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrauInstrucao
Visualiza as informações por Grau de Instrução do colaborador. Exemplo: 
Primário, 2º grau, Superior Incompleto, Superior Completo, Especialização.

@author  BI TEAM
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Class BIXGrauInstrucao from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXGrauInstrucao() CONSTRUCTOR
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
Method New() class BIXGrauInstrucao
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
Method BIXNoSX() class BIXGrauInstrucao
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
Method BIXNoSXTable() class BIXGrauInstrucao 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HK9_GRAINS", "C", 32, 0, FK, "SX5"} )
	aAdd( aFields, {"HK9_CODIGO", "C", 10, 0} )
	aAdd( aFields, {"HK9_DESC" 	, "C", 120, 0} )
	
	aAdd( aIndexes, {"HK9_GRAINS"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrauInstrucao
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Method BIXGrauInstrucao( aParameter ) class BIXGrauInstrucao
	::BIXProcess( aParameter,, "HK9" )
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
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXGrauInstrucao
	SX5->( dbSetOrder(1) )
	
	If ( SX5->( dbSeek(xFilial("SX5") + "26" ) ) )
		While ( ! SX5->( EoF() ) .AND. SX5->X5_TABELA == "26" )
			(cAlias)->( dbAppend() )

			(cAlias)->X5_CHAVE		:= SX5->X5_CHAVE
			(cAlias)->HK9_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HK9_DESC		:= X5Descri()
			
			SX5->( dbSkip() )
		EndDo
	EndIf	
Return