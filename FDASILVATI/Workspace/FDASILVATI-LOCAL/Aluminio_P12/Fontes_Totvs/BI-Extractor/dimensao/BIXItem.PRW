#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXItem
Extrator para a dimensão Item do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   16/06/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXItem(aParam)
  BIXItem():BIXItem(aParam)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXItem
Classe do extrator para a dimensão Item do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   22/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXItem from BIXProcess
  	Method BIXItem() constructor
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXItem
Construtor do extrator para a dimensão Item do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   22/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Method BIXItem(aParam) class BIXItem  
  ::BIXProcess(aParam, {{"HJ8_ITEM", "SB1"}}, "HJ8")	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   22/07/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXItem
 	Local cLastExec := ""
 	Local cDataI 	:= ""
 	Local cDataA 	:= ""
 	Local lConditional := ( ::BIXGetType() == 2)
 	Local nLog := BIXLGConfig( "SB1" )
 	Local lUseLGA := .F.
 	Local lUseLGI := .F.
    
   	Private cTemp 	:= GetNextAlias()
   	
 	If (nLog == 3)
 		lUseLGA := .T.
 		lUseLGI := .T.
 	ElseIf (nLog == 1)
 		lUseLGA := .F.
 		lUseLGI := .T.
 	ElseIf (nLog == 2)
 		lUseLGA := .T.
 		lUseLGI := .F.
 	EndIf 

	//-------------------------------------------------------------------
	// Pesquisa a data da última execução da dimensão  
	//------------------------------------------------------------------- 	  	  	 
 	cLastExec := BIXLastExec( "HJ8" )

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária. 
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cTemp )
   
	//-------------------------------------------------------------------
	// Itera por todos os registros do fluxo principal. 
	//-------------------------------------------------------------------  
 	While ! (cTemp)->( Eof() )
 		cDataI := ""
 		cDataA := ""
 	
		//-------------------------------------------------------------------
		// Retorna a data de inclusão do registro 
		//------------------------------------------------------------------- 	  	  	 
 		If !Empty((cTemp)->USERLGI)
 			cDataI := BIXLeLg((cTemp)->USERLGI)
 		EndIf
 		
		//-------------------------------------------------------------------
		// Retorna a data de alteração do registro 
		//------------------------------------------------------------------- 	  	  	 
 		If !Empty((cTemp)->USERLGA)
 			cDataA := BIXLeLg((cTemp)->USERLGA)
 		EndIf
 		
		//-------------------------------------------------------------------
		// Verifica as condições para extração do registro 
		//------------------------------------------------------------------- 		
 		If !lConditional .Or. ( Empty(cLastExec) .Or. ( !lUseLGI .And. !lUseLGA ) .Or. ( lConditional .And. ( lUseLGI .And. ( DTos(CToD(cDataI)) >= DTos(CToD(cLastExec)) ) ) .Or. ( lUseLGA .And. ( DTos(CToD(cDataA)) >= DTos(CToD(cLastExec)) ) ) ) )
		 	(cAlias)->( dbAppend() )
		 	
		  	(cAlias)->B1_COD		:= (cTemp)->B1_COD
		   	(cAlias)->HJ8_CODIGO	:= (cTemp)->B1_COD
		    (cAlias)->HJ8_TIPO		:= DESC_EMPTY
		    (cAlias)->HJ8_DESC		:= (cTemp)->B1_DESC
	      	(cAlias)->HJ8_DESCTP	:= DESC_EMPTY
	      	(cAlias)->HJ8_CFITEM	:= (cTemp)->B1_POSIPI
	    Endif 
 		(cTemp)->( DBSkip() ) 
 	EndDo  
 	
 	(cTemp)->( dbCloseArea() )
Return 

 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Fluxo de dados de produtos. 

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Valdiney V GOMES
@version P11 
@since   28/05/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp )
	Local cFlow		:= ""
	Local cLGFields := BIXAddLGField( "SB1" )   

	cFlow += " SELECT SB1.B1_COD, SB1.B1_DESC, SB1.B1_POSIPI"
	
	//-------------------------------------------------------------------
	// Adiciona os campos _USERLGI\_USERLGA conforme a existência na tabela
	//------------------------------------------------------------------- 	  	  	 
	If !Empty( cLGFields )
		cFlow += ", " + cLGFields
	EndIf
	
	cFlow += " 	FROM " + RetSQLName("SB1") + " SB1" 
	cFlow += " 	WHERE SB1.B1_FILIAL = '" + xFilial("SB1") + "'"           
	cFlow += "	AND SB1.D_E_L_E_T_ = ' '"   	 

	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cFlow := ChangeQuery( cFlow )  

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cFlow ), cTemp, .T., .F. ) 
Return Nil
