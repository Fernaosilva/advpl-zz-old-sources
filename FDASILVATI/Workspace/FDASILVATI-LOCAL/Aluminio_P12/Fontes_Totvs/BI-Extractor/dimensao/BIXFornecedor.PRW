#include "BIXDefs.ch"
#include "bixfornecedor.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFornecedor
Extrator para a dimensão Fornecedor do Projeto Extrator TOTVS B.I.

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
function BIXFornecedor(aParam)
	
	// processa a tabela de fornecedor
	BIXFornecedor():BIXFornecedor(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFornecedor
Classe do extrator para a dimensão Fornecedor do Projeto Extrator TOTVS B.I.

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
Class BIXFornecedor from BIXProcess
	
	method BIXFornecedor() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFornecedor
Construtor do extrator para a dimensão Fornecedor do Projeto Extrator TOTVS B.I.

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
method BIXFornecedor(aParam) class BIXFornecedor
	local aPk := {}
	
	aAdd( aPk, {"HKJ_FORNEC", "SA2"} )

	::BIXProcess(aParam, aPk, "HKJ")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXFornecedor
 	Local cLastExec := ""
 	Local cDataI 	:= ""
 	Local cDataA 	:= ""
 	Local lConditional := ( ::BIXGetType() == 2)
 	Local nLog := BIXLGConfig( "SA2" )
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
   	cLastExec := BIXLastExec( "HKJ" )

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
		 	
			(cAlias)->A2_COD 	 := (cTemp)->A2_COD
			(cAlias)->A2_LOJA 	 := (cTemp)->A2_LOJA
			
			//campos stage
			(cAlias)->HKJ_CODIGO := (cTemp)->A2_COD
			(cAlias)->HKJ_LOJA 	 := (cTemp)->A2_LOJA
			(cAlias)->HKJ_NOME 	 := (cTemp)->A2_NOME
			(cAlias)->HKJ_RAMO 	 := (cTemp)->A2_ATIVIDA
			(cAlias)->HKJ_FORNMT := LK_EMPTY
			(cAlias)->HKJ_MATFOR := LK_EMPTY
			(cAlias)->HKJ_MATRIZ := LK_DESC_EMPTY
	    Endif 
 		(cTemp)->( DBSkip() ) 
 	EndDo  


	(cAlias)->( dbAppend() )

	(cAlias)->A2_COD   := PadL(FWCompany() + FWFilial() , 6 , "#")
	(cAlias)->A2_LOJA  := "00"

	//campos stage
	(cAlias)->HKJ_CODIGO := (cAlias)->A2_COD
	(cAlias)->HKJ_LOJA 	 := (cAlias)->A2_LOJA
	(cAlias)->HKJ_NOME 	 := FWGrpName() + " " + STR0001 // "(Processo Interno)"
	(cAlias)->HKJ_FORNMT := LK_EMPTY
	(cAlias)->HKJ_RAMO 	 := LK_EMPTY
	(cAlias)->HKJ_MATFOR := LK_EMPTY
	(cAlias)->HKJ_MATRIZ := LK_DESC_EMPTY
 	
 	(cTemp)->( dbCloseArea() )
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Fluxo de dados de fornecedor. 

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Marcia Junko
@version P11 
@since   05/06/2017  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp )
	Local cFlow		:= ""
	Local cLGFields := BIXAddLGField( "SA2" )   

	cFlow += " SELECT A2_COD, A2_LOJA, A2_NOME, A2_ATIVIDA"
	
	//-------------------------------------------------------------------
	// Adiciona os campos _USERLGI\_USERLGA conforme a existência na tabela
	//------------------------------------------------------------------- 	  	  	 
	If !Empty( cLGFields )
		cFlow += ", " + cLGFields
	EndIf
	
	cFlow += " 	FROM " + RetSQLName("SA2") + " SA2" 
	cFlow += " 	WHERE A2_FILIAL = '" + xFilial("SA2") + "'"           
	cFlow += "	AND SA2.D_E_L_E_T_ = ' '"   	 

	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cFlow := ChangeQuery( cFlow )  

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cFlow ), cTemp, .T., .F. ) 
Return Nil

