#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXInstituicao
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   06/08/2010
/*/
//-------------------------------------------------------------------
Function BIXInstituicao( aParameter )
	BIXInstituicao():BIXInstituicao( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXInstituicao
Visualiza as informações por código ou nome da Instituição de Ensino 
responsável pelo curso. As Instituições podem ser Internas ou Externas 
à organização, e são responsáveis em ministrar os Treinamentos e 
Palestras aos funcionários em determinado curso/treinamento.

@author  BI TEAM
@version P12 
@since   06/08/2010
/*/
//-------------------------------------------------------------------
Class BIXInstituicao from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXInstituicao() CONSTRUCTOR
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
Method New() class BIXInstituicao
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
Method BIXNoSX() class BIXInstituicao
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
Method BIXNoSXTable() class BIXInstituicao 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJN_INSTIT", "C", 32, 0, FK, "RA0"} )
	aAdd( aFields, {"HJN_CODIGO", "C", 16, 0} )
	aAdd( aFields, {"HJN_DESC" 	, "C", 100, 0} )
	
	aAdd( aIndexes, {"HJN_INSTIT"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXInstituicao
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   06/08/2010
/*/
//-------------------------------------------------------------------
Method BIXInstituicao( aParameter ) class BIXInstituicao
	::BIXProcess( aParameter,, "HJN" )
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
@since   06/08/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXInstituicao
	RA0->( DBSetOrder(1) )
	
	If( RA0->( DBSeek( xFilial("RA0") ) ) )
		While ( ! RA0->( EoF() ) .And. RA0->RA0_FILIAL == xFilial("RA0") )
			(cAlias)->( DBAppend() )
	
			(cAlias)->RA0_ENTIDA	:= RA0->RA0_ENTIDA	
			(cAlias)->HJN_CODIGO	:= RA0->RA0_ENTIDA
			(cAlias)->HJN_DESC		:= RA0->RA0_DESC
			
			RA0->( DBSkip() )
		EndDo	
	EndIf
Return