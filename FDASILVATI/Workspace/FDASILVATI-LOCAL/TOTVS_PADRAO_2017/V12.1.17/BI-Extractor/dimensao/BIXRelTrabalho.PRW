#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRelTrabalho
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Function BIXRelTrabalho( aParameter )
	BIXRelTrabalho():BIXRelTrabalho( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRelTrabalho
As informações são visualizadas por código ou descrição da Relação de 
Trabalho entre empresa e colaborador. Exemplos: Estagiário, Cooperado, 
Funcionário, Sócio, Temporário, Contratado.

@author  BI TEAM
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Class BIXRelTrabalho from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXRelTrabalho() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   04/01/2017
/*/
//-------------------------------------------------------------------  
Method New() class BIXRelTrabalho
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   04/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXRelTrabalho
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   04/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXRelTrabalho 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HKD_RELTRB" , "C", 32, 0, FK, "SX5" } )
	aAdd( aFields, {"HKD_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HKD_DESC"   , "C", 50, 0} )
	
	aAdd( aIndexes, {"HKD_RELTRB"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRelTrabalho
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Method BIXRelTrabalho( aParameter ) class BIXRelTrabalho
	::BIXProcess( aParameter,, "HKD" )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter, Data inicial de extração. 
@param cDataAte, caracter, Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXRelTrabalho
	SX5->( DBSetOrder( 1 ) )
	
	If ( SX5->( DBSeek( xFilial("SX5") + "38" ) ) )
		While ( ! SX5->( EoF() ) .And. SX5->X5_TABELA == "38" )
			(cAlias)->( DBAppend() )

			(cAlias)->X5_CHAVE		:= SX5->X5_CHAVE
			(cAlias)->HKD_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HKD_DESC		:= X5Descri()
			
			SX5->( DBSkip() )
		EndDo
	EndIf	
Return