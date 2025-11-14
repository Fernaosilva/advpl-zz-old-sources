#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMotivoRejeicao
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P11
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Function BIXMotivoRejeicao( aParameter )
	BIXMotivoRejeicao():BIXMotivoRejeicao( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMotivoRejeicao
Visualiza as informações por código ou descrição do motivo de 
rejeição. Possibilita analisar o motivo da rejeição e aprovação 
condicional dos roteiros de inspeção pela empresa.

@author  BI TEAM
@version P11 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Class BIXMotivoRejeicao from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXMotivoRejeicao() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Helio Leal
@version P12 
@since   02/12/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXMotivoRejeicao
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Helio Leal
@version P12 
@since   02/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXMotivoRejeicao
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Helio Leal
@version P12 
@since   02/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXMotivoRejeicao 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HK0_MOTREJ" , "C", 32, 0, UK} )
	aAdd( aFields, {"HK0_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HK0_DESC"   , "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HK0_MOTREJ"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMotivoRejeicao
Construtor do extrator para a dimensão Motivo de Rejeição do Projeto Extrator TOTVS B.I.

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] }

@author  BI TEAM
@version P11 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
method BIXMotivoRejeicao( aParameter ) class BIXMotivoRejeicao
	::BIXProcess( aParameter,, "HK0")
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.

@author  BI TEAM
@version P11 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXMotivoRejeicao
	
	EY1->( dbSetOrder(1) )
	EY1->( dbSeek(xFilial("EY1")) )
	
	While EY1->(! EoF() ) .And. EY1->EY1_FILIAL == xFilial("EY1")			
		(cAlias)->( dbAppend() )

		(cAlias)->HK0_CODIGO := EY1->EY1_CLAREJ
		(cAlias)->HK0_DESC	 := EY1->EY1_DSCREJ
		
		EY1->( dbSkip() )
	EndDo
return