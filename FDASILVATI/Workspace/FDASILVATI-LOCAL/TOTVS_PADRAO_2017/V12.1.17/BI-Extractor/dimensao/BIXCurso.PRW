#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCurso
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Function BIXCurso( aParameter )
	BIXCurso():BIXCurso( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCurso
Visualiza as informações por código ou descrição do Curso. Curso é um 
treinamento fornecido e controlado pela empresa aos seus colaboradores.

@author  BI TEAM
@version P12 
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Class BIXCurso from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXCurso() CONSTRUCTOR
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
Method New() class BIXCurso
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
Method BIXNoSX() class BIXCurso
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
Method BIXNoSXTable() class BIXCurso 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJL_CURSO" , "C", 32, 0, FK, "RA1"} )
	aAdd( aFields, {"HJL_CODIGO", "C", 16, 0} )
	aAdd( aFields, {"HJL_DESC" 	, "C", 120, 0} )

	
	aAdd( aIndexes, {"HJL_CURSO"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCurso
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Method BIXCurso( aParameter ) class BIXCurso
	::BIXProcess( aParameter,, "HJL" )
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
@since   09/08/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCurso
	RA1->( DBSetOrder(1) )
	
	If( RA1->( DBSeek(xFilial("RA1")) ) )
		While ( ! RA1->( EoF() ) .And. RA1->RA1_FILIAL == xFilial("RA1")	)			
			(cAlias)->( DBAppend() )

			(cAlias)->RA1_CURSO 	:= RA1->RA1_CURSO
			(cAlias)->HJL_CODIGO 	:= RA1->RA1_CURSO
			(cAlias)->HJL_DESC	 	:= RA1->RA1_DESC
			
			RA1->( DBSkip() )
		EndDo	
	EndIf
Return