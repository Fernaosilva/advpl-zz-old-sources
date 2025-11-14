#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNatOperacao
Visualiza as informações por código ou descrição da Natureza de Operação. 
Permitir identificar as características fiscais dos itens referentes à 
operação fiscal que está sendo realizada.

@author  Tamara Clemente
@version P11 
@since   29/04/2016
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXNatOperacao(aParam)
  BIXNatOperacao():BIXNatOperacao(aParam)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNatOperacao
Classe do extrator para a dimensão Natureza da Operação do extrator Protheus.

@author  Tamara Clemente
@version P11 
@since   19/04/2016
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXNatOperacao from BIXProcess
  Method BIXNatOperacao() constructor
  Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNatOperacao
Construtor do extrator para a dimensão Natureza da Operação

@author  Tamara Clemente
@version P11 
@since   29/04/2016
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Method BIXNatOperacao(aParam) class BIXNatOperacao  
  ::BIXProcess(aParam, {{"HJ9_NATOPR", "SF4"}}, "HJ9")	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  Tamara Clemente
@version P11 
@since   29/04/2016
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXNatOperacao
   	Private cTemp 	:= GetNextAlias()

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária. 
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cTemp )
   
	//-------------------------------------------------------------------
	// Itera por todos os registros do fluxo principal. 
	//-------------------------------------------------------------------  
 	While ! (cTemp)->( Eof() )  
	 	(cAlias)->( dbAppend() ) 
	 	
	  	(cAlias)->F4_CODIGO		:= (cTemp)->F4_CODIGO
	   	(cAlias)->HJ9_CODIGO	:= (cTemp)->F4_CODIGO
	    (cAlias)->HJ9_DESC		:= (cTemp)->F4_TEXTO
      	(cAlias)->HJ9_GERDUP	:= (cTemp)->F4_DUPLIC
      	(cAlias)->HJ9_MERCAD	:= DESC_EMPTY
      	(cAlias)->HJ9_ATUSTA	:= DESC_EMPTY
      	(cAlias)->HJ9_DRAWBK	:= DESC_EMPTY
 	
 		(cTemp)->( DBSkip() ) 
 	EndDo  
 	
 	(cTemp)->( dbCloseArea() )
Return 

 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Fluxo de dados de produtos. 

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Tamara Clemente
@version P11 
@since   29/04/2016
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp )
	Local cFlow	:= ""  

	cFlow += " SELECT" 
	cFlow += " 		SF4.F4_CODIGO,"
	cFlow += " 		SF4.F4_TEXTO,"
	cFlow += " 		SF4.F4_DUPLIC"
	cFlow += " 	FROM " + RetSQLName("SF4") + " SF4" 
	cFlow += " 	WHERE " 
	cFlow += "		SF4.F4_FILIAL = '" + xFilial("SF4") + "'"           
	cFlow += "		AND" 
	cFlow += "	   	SF4.D_E_L_E_T_ = ' '"   	 

	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cFlow := ChangeQuery( cFlow )  

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cFlow ), cTemp, .T., .F. ) 
Return Nil