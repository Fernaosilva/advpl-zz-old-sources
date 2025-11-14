#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoProducao
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   26/06/2010
/*/
//-------------------------------------------------------------------
Function BIXTipoProducao(aParameter)
	BIXTipoProducao():BIXTipoProducao(aParameter)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoProducao
Visualiza as informações por Tipo de Produção. É uma classificação 
das informações de produção. Exemplos: Produção Interna, Produção 
Externa, Produção Ativo Fixo, Produção Manutenção.

@author  BI TEAM
@version P12
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Class BIXTipoProducao from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXTipoProducao() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Tamara Clemente
@version P12 
@since   05/12/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXTipoProducao
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoProducao
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Tamara Clemente
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXTipoProducao
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Tamara Clemente
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXTipoProducao 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HQU_TIPPRD" , "C", 32, 0, UK} )
	aAdd( aFields, {"HQU_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HQU_DESC"   , "C", 60, 0} ) 
	
	aAdd( aIndexes, {"HQU_TIPPRD"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoProducao
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 
@author  BI TEAM
@version P12
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Method BIXTipoProducao(aParam) class BIXTipoProducao
	::BIXProcess(aParam, , "HQU")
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
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTipoProducao
	Local aType 	:= {}  
	Local nType 	:= 1      

	SX3->( DBSetOrder( 2 ) )        
	
	If ( SX3->( DBSeek( "C2_TPOP" ) ) )  
		aType := aBIToken( X3CBox(), ";" )
	
		For nType := 1 To Len( aType )
			(cAlias)->( DBAppend() )  
			
			(cAlias)->HQU_TIPPRD 	:= aBIToken( aType[nType], "=", .F. )[1]
			(cAlias)->HQU_CODIGO 	:= aBIToken( aType[nType], "=", .F. )[1]
			(cAlias)->HQU_DESC 		:= aBIToken( aType[nType], "=", .F. )[2]
		Next	
	EndIf
Return