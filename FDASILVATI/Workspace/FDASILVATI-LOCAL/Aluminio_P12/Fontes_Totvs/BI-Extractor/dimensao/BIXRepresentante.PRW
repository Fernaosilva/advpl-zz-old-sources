#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRepresentante
Extrator para a dimensão Representante do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   14/06/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------             
function BIXRepresentante(aParam)
	
	// processa a tabela de Representante
	BIXRepresentante():BIXRepresentante(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRepresentante
Classe do extrator para a dimensão Representante do Projeto Extrator TOTVS B.I.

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
Class BIXRepresentante from BIXProcess
	
	method BIXRepresentante() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRepresentante
Construtor do extrator para a dimensão Representante do Projeto Extrator TOTVS B.I.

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
method BIXRepresentante(aParam) class BIXRepresentante
	Local aFKs := {}

	aAdd( aFKs, {"HJC_REPRES", "SA3"} )

	::BIXProcess(aParam, aFKs, "HJC")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXRepresentante
 	Local cLastExec := ""
 	Local cDataI 	:= ""
 	Local cDataA 	:= ""
 	Local lConditional := ( ::BIXGetType() == 2)
 	Local nLog := BIXLGConfig( "SA3" )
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
   	cLastExec := BIXLastExec( "HJC" )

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

			(cAlias)->A3_COD     := (cTemp)->A3_COD			
			(cAlias)->HJC_CODIGO := (cTemp)->A3_COD
			(cAlias)->HJC_NOME   := (cTemp)->A3_NOME
	    Endif
 		(cTemp)->( DBSkip() ) 
 	EndDo  

 	(cTemp)->( dbCloseArea() )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Fluxo de dados de vendedor. 

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Marcia Junko
@version P11 
@since   05/06/2017  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp )
	Local cFlow		:= ""
	Local cLGFields := BIXAddLGField( "SA3" )   

	cFlow += " SELECT A3_COD, A3_NOME"
	
	//-------------------------------------------------------------------
	// Adiciona os campos _USERLGI\_USERLGA conforme a existência na tabela
	//------------------------------------------------------------------- 	  	  	 
	If !Empty( cLGFields )
		cFlow += ", " + cLGFields
	EndIf
	
	cFlow += " 	FROM " + RetSQLName("SA3") + " SA3" 
	cFlow += " 	WHERE A3_FILIAL = '" + xFilial("SA3") + "'"           
	cFlow += "	AND SA3.D_E_L_E_T_ = ' '"   	 

	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cFlow := ChangeQuery( cFlow )

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cFlow ), cTemp, .T., .F. ) 
Return Nil

