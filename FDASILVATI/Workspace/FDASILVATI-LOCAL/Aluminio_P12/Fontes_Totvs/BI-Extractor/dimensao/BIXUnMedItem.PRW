#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnMedItem
Extrator para a dimensão Item do Projeto Extrator TOTVS B.I.

@author      Márcia Junko
@version     P11 
@since       03/12/2014
@param aParam, parâmetros necessário à execução deste extrator
    aParam[1] -> empresa a ser utilizada
    aParam[2] -> filial a ser utilizada
    aParam[3] -> Pesquisa De
    aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXUnMedItem(aParam)
    
    // processa a tabela de Item
  BIXUnMedItem():BIXUnMedItem(aParam)
    
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnMedItem
Classe do extrator para a dimensão Unidade Medida Item do Projeto Extrator TOTVS B.I.

@author      Márcia Junko
@version     P11 
@since       03/12/2014
@param aParam, parâmetros necessário à execução deste extrator
    aParam[1] -> empresa a ser utilizada
    aParam[2] -> filial a ser utilizada
    aParam[3] -> Pesquisa De
    aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXUnMedItem from BIXProcess
    
  method BIXUnMedItem() constructor
  method BIXAdvPL()
  method BIXDescUnMed()
    
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDescUnMed
Método responsável por retornar a Descricao Correta da Unidade de Medida

@protected
@author      Márcia Junko
@version     P11 
@since       03/12/2014
@param cUniMed, Codigo da Unidade de Medida a Ser Pesquisada
/*/
//-------------------------------------------------------------------
method BIXDescUnMed( cUniMed ) class BIXUnMedItem
	Local cRet      := CriaVar( 'AH_DESCES', .F. )
	Local aArea     := GetArea()
	Local aSAHArea  := SAH->( GetArea() )
	
	SAH->( dbSetOrder( 1 ) )
	SAH->( dbSeek( xFilial( 'SAH' ) + cUniMed ) )

	#ifdef SPANISH
		cRet := IIf( Empty( SAH->AH_DESCES ), SAH->AH_DESCPO, SAH->AH_DESCES )
  	#else
    	#ifdef ENGLISH
      		cRet := IIf( Empty( SAH->AH_DESCIN ), SAH->AH_DESCPO, SAH->AH_DESCIN )
    	#else
      		cRet := SAH->AH_DESCPO
    	#endif
  	#endif
   
	RestArea( aSAHArea )
	RestArea( aArea )
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnMedItem
Construtor do extrator para a dimensão Unidade Medida Item do Projeto Extrator TOTVS B.I.

@author      Márcia Junko
@version     P11 
@since       03/12/2014
@param aParam, parâmetros necessário à execução deste extrator
    aParam[1] -> empresa a ser utilizada
    aParam[2] -> filial a ser utilizada
    aParam[3] -> Pesquisa De
    aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXUnMedItem(aParam) class BIXUnMedItem
  	Local aFKs := {}

  	aAdd( aFKs, {"HHW_UNITEM", "SAH"} )
  	::BIXProcess(aParam, aFKs, "HHW")
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author      Márcia Junko
@version     P11 
@since       03/12/2014
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL( cAlias, cDataDe, cDataAte, aStruct ) class BIXUnMedItem

  	dbSelectArea( 'SAH' )
  	SAH->( dbSetOrder( 1 ) )

  	If !SAH->( dbSeek( xFilial( 'SAH' ) ) )
    	Return .F.
  	Else
    	While SAH->( !Eof() ) .And. SAH->AH_FILIAL == xFilial( 'SAH' )
			( cAlias )->( dbAppend( .T. ) )
    
        	//Chave Unica
      		( cAlias )->AH_UNIMED   := SAH->AH_UNIMED
    
        	//Stage   
      		( cAlias )->HHW_CODIGO  := SAH->AH_UNIMED
      		( cAlias )->HHW_DESCAB  := SAH->AH_UMRES
      		( cAlias )->HHW_DESC     := ::BIXDescUnMed( SAH->AH_UNIMED )
        
      		SAH->( dbSkip() )
    	EndDo
  	EndIf
Return .T.
