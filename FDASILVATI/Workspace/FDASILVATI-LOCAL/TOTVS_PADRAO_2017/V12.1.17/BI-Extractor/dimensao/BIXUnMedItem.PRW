#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnMedItem
Função de acesso ao extrator.

@author  BI TEAM
@version P12
@since   25/10/2013
/*/
//-------------------------------------------------------------------
Function BIXUnMedItem( aParameter )
  BIXUnMedItem():BIXUnMedItem( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnMedItem
Visualiza as informações pela Unidade de Medida do Item. É a unidade de medida 
padrão adotada pela empresa para quantificar o item. 
Permite uma visão unificada de Unidades de medida de Itens.

@author  BI TEAM
@version P12 
@since   22/07/2010
@param  aParameter , parâmetros necessário à execução deste extrator
     aParameter [1] -> empresa a ser utilizada
     aParameter [2] -> filial a ser utilizada
     aParameter [3] -> Pesquisa De
     aParameter [4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXUnMedItem from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXUnMedItem() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
	Method BIXDescUnMed()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Helio Leal
@version P12
@since   08/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXUnMedItem
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Helio Leal
@version P12 
@since   08/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXUnMedItem
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Helio Leal
@version P12 
@since   08/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXUnMedItem 
    Local aFields   := {}
    Local aIndexes 	:= {}

	aAdd( aFields, {"HHW_UNITEM" , "C", 32, 0, FK, "SAH"} )
	aAdd( aFields, {"HHW_CODIGO" , "C", 5 , 0} )
	aAdd( aFields, {"HHW_DESC"   , "C", 40, 0} )
	aAdd( aFields, {"HHW_DESCAB" , "C", 9 , 0} )

	aAdd( aIndexes, {"HHW_UNITEM"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnMedItem
Construtor do extrator para a dimensão Unidade Medida Item do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P12 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
Method BIXUnMedItem( aParameter ) class BIXUnMedItem
	::BIXProcess( aParameter ,, "HHW")
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração do Protheus

@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator

@author  BI TEAM
@version P12 
@since   25/10/2013
/*/
//-------------------------------------------------------------------
Method BIXAdvPL( cAlias, cDataDe, cDataAte, aStruct ) class BIXUnMedItem
	Local lRet      := .T.

	dbSelectArea( 'SAH' )
	SAH->( dbSetOrder( 1 ) )

	If !SAH->( dbSeek( xFilial( 'SAH' ) ) )
		lRet := .F.
	Else
		While SAH->( !Eof() ) .And. SAH->AH_FILIAL == xFilial( 'SAH' )
			( cAlias )->( dbAppend( .T. ) )
			//-----------------------------------------------
			//Chave Unica
			//-----------------------------------------------
	        ( cAlias )->AH_UNIMED   := SAH->AH_UNIMED
	        //-----------------------------------------------
	        //Stage
	        //-----------------------------------------------
	        ( cAlias )->HHW_CODIGO  := SAH->AH_UNIMED
	        ( cAlias )->HHW_DESCAB  := SAH->AH_UMRES
	        ( cAlias )->HHW_DESC    := ::BIXDescUnMed( SAH->AH_UNIMED )
	        
	        SAH->( dbSkip() )
		EndDo
	EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDescUnMed
Método responsável por retornar a Descricao Correta da Unidade de Medida

@protected
@author  BI TEAM
@version P12 
@since   25/10/2013
@param cUniMed, Codigo da Unidade de Medida a Ser Pesquisada
/*/
//-------------------------------------------------------------------
Method BIXDescUnMed( cUniMed ) class BIXUnMedItem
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