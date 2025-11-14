#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoCurso
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Function BIXTipoCurso( aParameter )
	BIXTipoCurso():BIXTipoCurso( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoCurso
As informações são visualizadas por código ou descrição do tipo de curso. 
O Tipo de Curso visa classificar e/ou agrupar os diversos cursos fornecidos
pela empresa. Exemplo: Curso Administrativo, Curso Técnico, Curso de Idiomas. 

@author  BI TEAM
@version P12 
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Class BIXTipoCurso from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXTipoCurso() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   16/12/2010
/*/
//-------------------------------------------------------------------  
Method New() class BIXTipoCurso
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   16/12/2010
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXTipoCurso
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   16/12/2010
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXTipoCurso 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HG6_TIPCUR" , "C", 32, 0, FK, "SQX" } )
	aAdd( aFields, {"HG6_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HG6_DESC"   , "C", 40, 0} )
	
	aAdd( aIndexes, {"HG6_TIPCUR"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoCurso
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Method BIXTipoCurso( aParameter ) class BIXTipoCurso
	::BIXProcess( aParameter,, "HG6" )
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
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTipoCurso	
	SQX->( dbSetOrder(1) )
	
	If( SQX->( DBSeek( xFilial("SQX") ) ) )
		While ( ! SQX->( EoF() ) .And. SQX->QX_FILIAL == xFilial("SQX") )		
			(cAlias)->( DBAppend() )
			
			(cAlias)->QX_CODIGO 	:= SQX->QX_CODIGO
			(cAlias)->HG6_CODIGO	:= SQX->QX_CODIGO
			(cAlias)->HG6_DESC		:= SQX->QX_DESC
			
			SQX->( DBSkip() )
		EndDo	
	EndIf
Return 