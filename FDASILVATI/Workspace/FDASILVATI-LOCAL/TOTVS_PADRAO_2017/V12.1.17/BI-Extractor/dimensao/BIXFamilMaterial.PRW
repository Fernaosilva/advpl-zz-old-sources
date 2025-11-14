#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFamilMaterial
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   05/08/2010
/*/
//-------------------------------------------------------------------
Function BIXFamilMaterial( aParameter )
	BIXFamilMaterial():BIXFamilMaterial( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFamilMaterial
As informações são visualizadas por código ou descrição da Família de 
Material que é um conjunto de itens do estoque, agrupados segundo critérios 
técnicos de afinidade de materiais, como natureza, composição e aplicação, 
voltada para a área industrial. 

@author  BI TEAM
@version P12 
@since   05/08/2010
/*/
//-------------------------------------------------------------------
Class BIXFamilMaterial from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXFamilMaterial() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   04/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXFamilMaterial
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   04/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXFamilMaterial
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   04/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXFamilMaterial 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HG2_FAMMAT" , "C", 32, 0, FK, "SX5"} )
	aAdd( aFields, {"HG2_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HG2_DESC"   , "C", 30, 0} ) 
	aAdd( aFields, {"HG2_UNFAMA" , "C", 5, 0} )
	
	aAdd( aIndexes, {"HG2_FAMMAT"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFamilComercial
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Method BIXFamilMaterial( aParameter ) class BIXFamilMaterial
	::BIXProcess( aParameter,, "HG2" )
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
@since   22/07/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL( cAlias, cDataDe, cDataAte, aStruct ) class BIXFamilMaterial
	SX5->( DBSetOrder(1) )
	
	If ( SX5->( DBSeek( xFilial("SX5") + "02" ) ) )
		While ( SX5->(! EoF() ) .And. SX5->X5_FILIAL == xFilial("SX5") .And. SX5->X5_TABELA == "02" )		
			(cAlias)->( DBAppend() )
			
			(cAlias)->X5_CHAVE	 	:= SX5->X5_CHAVE
			(cAlias)->HG2_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HG2_DESC		:= X5Descri()
			(cAlias)->HG2_UNFAMA 	:= DESC_EMPTY
			
			SX5->( DBSkip() )
		EndDo
	EndIf	
Return 