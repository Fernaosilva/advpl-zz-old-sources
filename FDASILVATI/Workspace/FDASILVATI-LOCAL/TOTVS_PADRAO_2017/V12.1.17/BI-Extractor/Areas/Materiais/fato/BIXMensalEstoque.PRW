#include "BIXDefs.ch"
#include "bixfatos.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMensalEstoque
Extrator para a tabela fato Estoque Mensal do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P11 
@since   25/10/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------             
function BIXMensalEstoque(aParam)
	
	// processa a tabela de Estoque Mensal
	BIXMensalEstoque():BIXMensalEstoque(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMensalEstoque
Classe do extrator para a tabela fato Estoque Mensal do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   25/10/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXMensalEstoque from BIXProcess
	
	method BIXMensalEstoque() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMensalEstoque
Construtor do extrator para a tabela fato Estoque Mensal do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   25/10/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXMensalEstoque(aParam) class BIXMensalEstoque
	Local aParms := {}
	Local aFKs   := {} 
	
	aAdd( aFKs, {"HKR_FAMCOM", "ACU"} )  
	aAdd( aFKs, {"HKR_GRPEST", "SBM"} )
	aAdd( aFKs, {"HKR_ITEM"  , "SB1"} )
	aAdd( aFKs, {"HKR_UNITEM", "SAH"} )
	aAdd( aFKs, {"HKR_FAMMAT", "SX5"} )

	aParms := BIXBEVMonth(aParam , STR0008 + "(HKR)", 2) // "Estoque Mensal "

	::BIXProcess(aParms, aFKs, "HKR")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   25/10/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXMensalEstoque
	Local aVldHKR    := {}
	Local aMoedas	 := BIXGetMxF(::cTabStage)
	Local firstAlias := GetArea()  
	Local nInd       := 1 
    Local cMsg       := ""
	Local cMoeda	 := ""      
	Private cTRB     := ""
	
	aAdd(aVldHKR, { "SX5" , 1 , {"'02'","(cTRB)->(FAMMAT)"} , "HG2" , {"HKR_FAMMAT"} , .T. } ) // Dimensão Família Material
	aAdd(aVldHKR, { "ACU" , 1 , {"(cTRB)->(FAMCOM)"}	, "HG1" , {"ACU_COD"}   , .T. } ) // Dimensão Familia Comercial      
	aAdd(aVldHKR, { "SBM" , 1 , {"(cTRB)->(GRUPO)"}     , "HG3" , {"BM_GRUPO"}	, .T. } ) // Dimensão Grupo de Estoque
	aAdd(aVldHKR, { "SB1" , 1 , {"(cTRB)->(ITEM)"}      , "HJ8" , {"B1_COD"}    , .T. } ) // Dimensão Item
	aAdd(aVldHKR, { "SAH" , 1 , {"(cTRB)->(UM)"}        , "HHW" , {"AH_UNIMED"} , .T. } ) // Dimensão Unid. Medida Item
	
	// chamada da funcao da area de materiais
	cTRB := BIXFuncWrapper("KPIEstoque", "Manufatura - Materiais", {ESTOQUE_MENSAL, StoD(cDataDe), StoD(cDataAte), cFilAnt} )

	dbSelectArea(cTRB)
	(cTRB)->(dbGoTop())
	
	While (cTRB)->(! EoF() )
		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------- 
		BIXVldIntegridade(cAlias, aVldHKR) 

		For nInd := 1 To Len(aMoedas) 
			cMoeda := aMoedas[nInd][1]

			(cAlias)->( dbAppend() )   
			
			BIXGravaLookUp(cAlias, aVldHKR) // Realiza gravação dos campos Empty e LookUp.		
               
			// Dimensão Moeda
			(cAlias)->HKR_MOEDA  := aMoedas[nInd][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado

			// Indicadores
			(cAlias)->HKR_DATA   := IIf(!Empty((cTRB)->(DATAMOV)),(cTRB)->(DATAMOV),DATE_EMPTY) 
			(cAlias)->HKR_QEREAL := (cTRB)->(QEREAL)
			(cAlias)->HKR_VEPREV := BIXConvValor((cTRB)->(VEPREV),(cTRB)->(MOEDA),cMoeda,(cTRB)->DATAMOV)
			(cAlias)->HKR_VEREAL := BIXConvValor((cTRB)->(VEREAL),(cTRB)->(MOEDA),cMoeda,(cTRB)->DATAMOV)
			(cAlias)->HKR_VESEGU := BIXConvValor((cTRB)->(VESEGU),(cTRB)->(MOEDA),cMoeda,(cTRB)->DATAMOV)
			(cAlias)->HKR_QEPREV := (cTRB)->(QEPREV)
			(cAlias)->HKR_QINISD := (cTRB)->(QINISD)
			(cAlias)->HKR_QFINSD := (cTRB)->(QFINSD)
			(cAlias)->HKR_VINISD := BIXConvValor((cTRB)->(VINISD),(cTRB)->(MOEDA),cMoeda,(cTRB)->DATAMOV)
			(cAlias)->HKR_VFINSD := BIXConvValor((cTRB)->(VFINSD),(cTRB)->(MOEDA),cMoeda,(cTRB)->DATAMOV)
			(cAlias)->HKR_QSDMED := (cTRB)->(QSDMED)
			(cAlias)->HKR_VSDMED := BIXConvValor((cTRB)->(VSDMED),(cTRB)->(MOEDA),cMoeda,(cTRB)->DATAMOV)

		 Next nInd
		 
		(cTRB)->( dbSkip() ) 
	EndDo
	//----------------------------------------------------------------------
	//³ARQUIVO TEMPORARIO DE MEMORIA (CTREETMP)                            ³
	//³A funcao MSCloseTemp ira substituir a linha de codigo abaixo:       ³
	//(cTRB)->( dbCloseArea() )											   |
	//----------------------------------------------------------------------	
	MSCloseTemp(cTRB, cTRB)	
	RestArea(firstAlias)
Return