#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCliente
Extrator para a dimensão Cliente do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   11/06/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXCliente(aParam)
	BIXCliente():BIXCliente(aParam)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCliente
Classe do extrator para a dimensão Cliente do Projeto Extrator TOTVS B.I.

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
Class BIXCliente from BIXProcess
	method BIXCliente() constructor
	method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCliente
Construtor do extrator para a dimensão Cliente do Projeto Extrator TOTVS B.I.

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
method BIXCliente(aParam) class BIXCliente
  ::BIXProcess(aParam, {{"HJ7_CLIENT", "SA1"}}, "HJ7")	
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCliente
 	Local cLastExec := ""
 	Local cDataI 	:= ""
 	Local cDataA 	:= ""
 	Local lConditional := ( ::BIXGetType() == 2)
	Local nLog := BIXLGConfig( "SA1" )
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
   	cLastExec := BIXLastExec( "HJ7" )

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
		
			(cAlias)->A1_COD 	:= (cTemp)->A1_COD
			(cAlias)->A1_LOJA 	:= (cTemp)->A1_LOJA

			(cAlias)->HJ7_CODIGO := (cTemp)->A1_COD
			(cAlias)->HJ7_LOJA 	:= (cTemp)->A1_LOJA
			(cAlias)->HJ7_NOME 	:= (cTemp)->A1_NOME
			(cAlias)->HJ7_RAMO 	:= (cTemp)->A1_SATIV1
	 		(cAlias)->HJ7_MATRIZ := LK_DESC_EMPTY
	 		(cAlias)->HJ7_CLIEMT := LK_EMPTY
			(cAlias)->HJ7_MATCLI := LK_EMPTY	
		EndIf
 		(cTemp)->( DBSkip() ) 
 	EndDo  
 	
 	(cTemp)->( dbCloseArea() )
Return 
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Fluxo de dados de clientes. 

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Valdiney V GOMES
@version P11 
@since   18/12/2014 
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp )
	Local cFlow	:= ""
	Local cLGFields := BIXAddLGField( "SA1" )   

	cFlow += " SELECT SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME, SA1.A1_SATIV1"

	//-------------------------------------------------------------------
	// Adiciona os campos _USERLGI\_USERLGA conforme a existência na tabela
	//------------------------------------------------------------------- 	  	  	 
	If !Empty( cLGFields )
		cFlow += ", " + cLGFields
	EndIf
	
	cFlow += " 	FROM " + RetSQLName("SA1") + " SA1" 
	cFlow += " 	WHERE A1_FILIAL = '" + xFilial("SA1") + "'"           
	cFlow += "	AND SA1.D_E_L_E_T_ = ' '"   	 

	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cFlow := ChangeQuery( cFlow )  

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cFlow ), cTemp, .T., .F. ) 
Return Nil