#include "BIXDefs.ch"
#include "bixfatos.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSaldoDiarioEstoque
Extrator para a tabela fato Saldo Diário Estoque do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   11/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------             
function BIXSaldoDiarioEstoque(aParam)
	BIXSaldoDiarioEstoque():BIXSaldoDiarioEstoque(aParam)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSaldoDiarioEstoque
Classe do extrator para a tabela fato Saldo Diário Estoque do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   11/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXSaldoDiarioEstoque from BIXProcess
	method BIXSaldoDiarioEstoque() constructor
	method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSaldoDiarioEstoque
Construtor do extrator para a tabela fato Saldo Diário Estoque do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   11/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXSaldoDiarioEstoque(aParam) class BIXSaldoDiarioEstoque
	Local aFKs 	:= {}
	
	aAdd( aFKs, {"HKT_FAMCOM"	, "ACU"    } )  
	aAdd( aFKs, {"HKT_GRPEST"	, "SBM"    } )
	aAdd( aFKs, {"HKT_ITEM"		, "SB1"    } )
	aAdd( aFKs, {"HKT_REFER"		, LK_EMPTY } )
	
	::BIXProcess(aParam, aFKs, "HKT")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   11/11/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL( cAlias, cDataDe, cDataAte, aStruct) class BIXSaldoDiarioEstoque
	Local aVldHKT := {}
	Local aExcessao := {}
	Local aMoedas := BIXGetMoeFato(::cTabStage)
	Local cMoeda  := ""    
	Local cMsg    := ""
	Local nInd    := 1 
	Local lIgnoreZero := !( IsLoadZero() )
	
	Private cTRB  := ""
	
	aAdd(aVldHKT, { "SX5" , 1 , {"'02'","(cTRB)->(FAMMAT)"} , ID_MSGFAMMA , {"HKT_FAMMAT"} , .T. } ) // Dimensão Família Material
	aAdd(aVldHKT, { "ACU" , 1 , {"(cTRB)->(FAMCOM)"}        , ID_MSGFAMCO , {"ACU_COD"}    , .T. } ) // Dimensão Familia Comercial
	aAdd(aVldHKT, { "SBM" , 1 , {"(cTRB)->(GRUPO)"}         , ID_MSGGRUES , {"BM_GRUPO"}   , .T. } ) // Dimensão Grupo de Estoque
	aAdd(aVldHKT, { "SB1" , 1 , {"(cTRB)->(ITEM)"}          , ID_MSGITEM  , {"B1_COD"}     , .T. } ) // Dimensão Item
	
	aAdd(aExcessao, { "SB2" , 2 , {"(cTRB)->(DEPOSITO)"}      , ID_MSGDEPOS , {"HKT_DEPOSI"} , .T. } ) // Dimensão Deposito

	// chamada da função da área de materiais
	cTRB := FuncWrapper("KPIEstoque", "Manufatura - Materiais", {ESTOQUE_SALDO_DIARIO, StoD(cDataDe), StoD(cDataAte), cFilAnt, lIgnoreZero } )
	
	dbSelectArea(cTRB)     
	(cTRB)->(dbGoTop())		
	                                                       
	While (cTRB)->(! EoF() )
		cMsg := GetMsg(ID_MSGAFEMK)  
		
		// Realiza validação de integridade referencial, das dimensões informadas no array aVldHKM
		BIXVldIntegridade(cAlias, @aVldHKT)
		
		If aVldHKT[4][6] .AND. !Empty((cTRB)->(DEPOSITO))
			BIXVldIntegridade(cAlias, aExcessao)
		Else
			AEval(aExcessao, {|x,i| aExcessao[i][6] := .F. })
		EndIf		    
		
		BIXCriaLog({aVldHKT, aExcessao} , cMsg)
		
		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd]

			(cAlias)->( dbAppend() )

			BIXGravaLookUp(cAlias, aVldHKT) // Realiza gravação dos campos Empty e LookUp.				
           
           (cAlias)->HKT_MOEDA	:=  cMoeda           // Dimensão Moeda

			// Dimensão Deposito
			If aExcessao[1][6]
				(cAlias)->HKT_DEPOSI := BIXDoPkOrigem({{"B2_COD", ''},{"B2_LOCAL", (cTRB)->(DEPOSITO)}}, "SB2")
			Else
				(cAlias)->HKT_DEPOSI := BIXDoPkOrigem({{"B2_COD", ''},{"B2_LOCAL", LK_EMPTY}}, "SB2")
			EndIf           	 

			// Indicadores
			(cAlias)->HKT_DATA 	 := IIf(!Empty((cTRB)->(DATAMOV)),(cTRB)->(DATAMOV),DATE_EMPTY) // Data do Movimento
			(cAlias)->HKT_QINISD := (cTRB)->(QINISD)
			(cAlias)->HKT_QFINSD := (cTRB)->(QFINSD)
			(cAlias)->HKT_VINISD := BIXConvMoeda((cTRB)->(VINISD), (cTRB)->(MOEDA), cMoeda, (cTRB)->(DATAMOV))
			(cAlias)->HKT_VFINSD := BIXConvMoeda((cTRB)->(VFINSD), (cTRB)->(MOEDA), cMoeda, (cTRB)->(DATAMOV))
			(cAlias)->HKT_NMLOTE := DESC_EMPTY 
			(cAlias)->HKT_CODLOC := DESC_EMPTY
			
		Next nInd	
		
		(cTRB)->( dbSkip() ) 
	EndDo

	//----------------------------------------------------------------------
	//³ARQUIVO TEMPORARIO DE MEMORIA (CTREETMP)                            ³
	//³A funcao MSCloseTemp ira substituir a linha de codigo abaixo:       ³
	//(cTRB)->( dbCloseArea() )											   |
	//----------------------------------------------------------------------	
	MSCloseTemp(cTRB, cTRB)		
Return