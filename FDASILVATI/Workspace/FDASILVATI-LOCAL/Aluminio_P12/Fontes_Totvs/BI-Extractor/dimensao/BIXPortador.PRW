#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPortador
Extrator para a dimensão Portador do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   26/06/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXPortador(aParam)
	
	// processa a tabela de Portador
	BIXPortador():BIXPortador(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPortador
Classe do extrator para a dimensão Portador do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   27/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXPortador from BIXProcess
	
	method BIXPortador() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPortador
Construtor do extrator para a dimensão Portador do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   27/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXPortador(aParam) class BIXPortador
	Local aFKs := {}

	aAdd( aFKs, {"HG4_BANCO", "SA6"} )

	::BIXProcess(aParam, aFKs, "HG4")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   27/07/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPortador
   local aTmp	:= {}                                         
	
	SA6->( dbSetOrder(1) )
	If SA6->( dbSeek(xFilial("SA6")) )
		While SA6->(! EoF() ) .AND. SA6->A6_FILIAL == xFilial("SA6")
		 	//-------------------------------------------------------------------
			// Cria o registro somente com a informação de banco.
			// Esta informação é utilizada nas fatos BIXRecCar, BIXRecVenc, 
			// BIXPagCar e BIXPagVenc  
			//-------------------------------------------------------------------  		  
			if aScan(aTmp, {|x| x == SA6->A6_COD }) == 0
				aAdd(aTmp, SA6->A6_COD) 
				(cAlias)->( dbAppend() )
			
				//CHAVES ÚNICAS 
				(cAlias)->A6_COD 		:= SA6->A6_COD
				(cAlias)->A6_AGENCIA	:= ' '
				(cAlias)->A6_NUMCON 	:= ' '
				
				//Campos stage 
				(cAlias)->HG4_CODIGO 	:= SA6->A6_COD
				(cAlias)->HG4_DESC 	 	:= SA6->A6_NOME
				(cAlias)->HG4_AGECIA	:= ' '
				(cAlias)->HG4_NUMCON	:= ' '
			endif

			(cAlias)->( dbAppend() )

		 	//-------------------------------------------------------------------
			// Cria os registros específicos para cada banco\agência\conta
			//-------------------------------------------------------------------  		  
		
			//CHAVES ÚNICAS 
			(cAlias)->A6_COD 		:= SA6->A6_COD
			(cAlias)->A6_AGENCIA	:= SA6->A6_AGENCIA
			(cAlias)->A6_NUMCON 	:= SA6->A6_NUMCON
			
			//Campos stage 
			(cAlias)->HG4_CODIGO 	:= SA6->A6_COD
			(cAlias)->HG4_DESC 	 	:= SA6->A6_NOME
			(cAlias)->HG4_AGECIA	:= SA6->A6_AGENCIA
			(cAlias)->HG4_NUMCON	:= SA6->A6_NUMCON
		
			SA6->( dbSkip() )
		EndDo
	EndIf
 	
 	//-------------------------------------------------------------------
	// Mata as variáveis do tipo array para diminuir o consumo de memória 
	//-------------------------------------------------------------------  		  
	aSize(aTmp, 0)
	aTmp := Nil
return