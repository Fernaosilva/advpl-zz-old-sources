#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXFORNECEDOR.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFornecedor
Função de acesso ao extrator.

@author  BI TEAM
@version P12 
@since   14/06/2010
/*/
//-------------------------------------------------------------------             
Function BIXFornecedor( aParameter )
	BIXFornecedor():BIXFornecedor( aParameter )	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFornecedor
Visualiza informações por código ou nome do Fornecedor.

@author  BI TEAM
@version P12 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
Class BIXFornecedor from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXFornecedor() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
	Method BIXGroupBy() 
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Helio Leal
@since   08/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXFornecedor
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
Method BIXNoSX() class BIXFornecedor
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
Method BIXNoSXTable() class BIXFornecedor
    Local aFields   := {}
    Local aIndexes 	:= {}

	aAdd( aFields, {"HKJ_FORNEC" , "C", 32, 0, FK, "SA2"} )
	aAdd( aFields, {"HKJ_CODIGO" , "C", 25, 0} )
	aAdd( aFields, {"HKJ_LOJA"   , "C", 2 , 0} )
	aAdd( aFields, {"HKJ_FORNMT" , "C", 25, 0} )
	aAdd( aFields, {"HKJ_MATRIZ" , "C", 60, 0} )
	aAdd( aFields, {"HKJ_MATFOR" , "C", 32, 0} )
	aAdd( aFields, {"HKJ_NOME"   , "C", 60, 0} )
	aAdd( aFields, {"HKJ_RAMO"   , "C", 30, 0} )
	aAdd( aFields, {"HKJ_CREJUR" , "C", 1 , 0} )

	aAdd( aIndexes, {"HKJ_FORNEC"} )
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGroupBy
Identifica os campos que serão utilizados para consolidação de dados.  
           
@Return aGroup, array, Array no formato { [ENTITY], { [CAMPO CHAVE], [CAMPO ORIGEM], [DESCRIÇÃO] } }  

@author  Valdiney V GOMES
@version P12 
@since   16/03/2016
/*/
//------------------------------------------------------------------- 
Method BIXGroupBy() class BIXFornecedor
	Local aFields := {}
	
	aAdd( aFields, {} )	
	aAdd( aFields, { "HKJ_FORNEC", "A2_COD" } )
	aAdd( aFields, { "HKJ_FORNEC", "A2_CGC" } )
Return { "HKJ", aFields } 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFornecedor
Construtor do extrator para a dimensão Fornecedor do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P12 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
method BIXFornecedor( aParameter ) class BIXFornecedor
	::BIXProcess( aParameter,, "HKJ")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator

@author  BI TEAM
@version P12 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXFornecedor
	SA2->( dbSetOrder(1) )
	SA2->( dbSeek(xFilial("SA2")) )

	While SA2->(! EoF() ) .And. SA2->A2_FILIAL == xFilial("SA2")
		(cAlias)->( dbAppend() )
		(cAlias)->A2_COD 	 := SA2->A2_COD
		(cAlias)->A2_LOJA 	 := SA2->A2_LOJA

		//campos stage
		(cAlias)->HKJ_CODIGO := SA2->A2_COD
		(cAlias)->HKJ_LOJA 	 := SA2->A2_LOJA
		(cAlias)->HKJ_FORNMT := LK_EMPTY
		(cAlias)->HKJ_NOME 	 := SA2->A2_NOME
		(cAlias)->HKJ_MATRIZ := LK_DESC_EMPTY
		(cAlias)->HKJ_MATFOR := LK_EMPTY
		(cAlias)->HKJ_RAMO 	 := SA2->A2_ATIVIDA

		If SA2->A2_MJURIDI == "1"
			(cAlias)->HKJ_CREJUR := "S"
		Else
			(cAlias)->HKJ_CREJUR := "N"
		EndIf

		SA2->( dbSkip() )
	EndDo

	(cAlias)->( dbAppend() )

	(cAlias)->A2_COD   := PadL(FWCompany() + FWFilial() , 6 , "#")
	(cAlias)->A2_LOJA  := "00"
	(cAlias)->HKJ_CODIGO := (cAlias)->A2_COD
	(cAlias)->HKJ_LOJA 	 := (cAlias)->A2_LOJA
	(cAlias)->HKJ_FORNMT := LK_EMPTY
	(cAlias)->HKJ_NOME 	 := FWGrpName() + " " + STR0001 // "(Processo Interno)"
	(cAlias)->HKJ_MATRIZ := LK_DESC_EMPTY
	(cAlias)->HKJ_MATFOR := LK_EMPTY
	(cAlias)->HKJ_RAMO 	 := LK_EMPTY
	(cAlias)->HKJ_CREJUR := "N"
return