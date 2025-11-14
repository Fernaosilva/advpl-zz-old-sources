#include "BIXDefs.ch" 


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMicrorregiao
Extrator para a dimensão Microrregião do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   12/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXMicrorregiao(aParam)
	
	// processa a tabela de Microrregião
	BIXMicrorregiao():BIXMicrorregiao(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMicrorregiao
Classe do extrator para a dimensão Microrregião do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   12/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXMicrorregiao from BIXProcess
	
	method BIXMicrorregiao() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMicrorregiao
Construtor do extrator para a dimensão Microrregião do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   12/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXMicrorregiao(aParam) class BIXMicrorregiao
	Local aPK := {}
	
	aAdd( aPk, {"HGB_MICREG", "SA1"} )

	::BIXProcess(aParam, aPk , "HGB")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   12/09/2012
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXMicrorregiao
	Local cDescri	:= ""
	Local aRegiao 	:= {}

	Private cRetAlias := getNextAlias()   
	
	#IFDEF SPANISH
		cDescri := GetSx3Cache("A1_REGIAO","X3_TITSPA")
	#ELSE
		#IFDEF ENGLISH
			cDescri := GetSx3Cache("A1_REGIAO","X3_TITENG")
		#ELSE 
			cDescri := GetSx3Cache("A1_REGIAO","X3_TITULO")
		#ENDIF
	#ENDIF	
 	cDescri := alltrim(cDescri) + " "

	BIXMainFlow( cRetAlias )
		
	While (cRetAlias)->(! EoF() ) 
	   If aScan(aRegiao, {|x| x == (cRetAlias)->A1_REGIAO}) == 0
	   		aAdd(aRegiao, (cRetAlias)->A1_REGIAO)
	   	
			(cAlias)->( DbAppend() )
			//CHAVES ÚNICAS 
			(cAlias)->A1_COD	:= (cRetAlias)->A1_REGIAO
			(cAlias)->A1_LOJA	:= ''
			
			(cAlias)->HGB_CODIGO := (cRetAlias)->A1_REGIAO
			(cAlias)->HGB_DESC   := cDescri + (cRetAlias)->A1_REGIAO
		Endif
		(cRetAlias)->( DbSkip() )
	EndDo
	(cRetAlias)->( DbCloseArea() )
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
No fluxo principal serão considerados todos os registros da tabela DTC 
(Doc. Cliente para Transporte) da filial corrente.

@param cRetAlias	Alias que será alimentada pela query 

@author  Marcia Junko
@version P11 
@since   05/06/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cRetAlias )
	Local cQuery := ""

	cQuery := "SELECT A1_REGIAO "
	cQuery += "FROM " + RetSqlName("SA1") + " SA1 " 
	cQuery += "WHERE A1_FILIAL = '" + xFilial("SA1") + "' "
	cQuery += "   AND A1_REGIAO <> ' ' "  
	cQuery += "   AND SA1.D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)       	
Return NIL