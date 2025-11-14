#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXFATOS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDiarioEstoque
Extrator para a tabela fato Estoque Diário do Projeto Extrator TOTVS B.I.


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
function BIXDiarioEstoque(aParam)
	
	// processa a tabela de Estoque Diário
	BIXDiarioEstoque():BIXDiarioEstoque(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDiarioEstoque
Classe do extrator para a tabela fato Estoque Diário do Projeto Extrator TOTVS B.I.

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
Class BIXDiarioEstoque from BIXProcess
	
	method BIXDiarioEstoque() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDiarioEstoque
Construtor do extrator para a tabela fato Estoque Diário do Projeto Extrator TOTVS B.I.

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
method BIXDiarioEstoque(aParam) class BIXDiarioEstoque
	Local aParms := {}	
	Local aFKs 	 := {}
	
	aAdd( aFKs, {"HKS_FAMCOM"	, "ACU"    } )  
	aAdd( aFKs, {"HKS_GRPEST"	, "SBM"    } )
	aAdd( aFKs, {"HKS_ITEM"		, "SB1"    } )
	aAdd( aFKs, {"HKS_UNITEM"	, "SAH"    } )
	aAdd( aFKs, {"HKS_FAMMAT"	, "SX5"})
	aAdd( aFKS, {"HKS_CCUSTO"	, LK_EMPTY } )	
	aAdd( aFKs, {"HKS_PLCCST"	, LK_EMPTY } )
	aAdd( aFKs, {"HKS_NATOPR"	, LK_EMPTY } )
	aAdd( aFKs, {"HKS_REFER"	, LK_EMPTY } )
	aAdd( aFKs, {"HKS_CFOP"		, LK_EMPTY } )

	::BIXProcess(aParam, aFKs, "HKS")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXDiarioEstoque
	Local aVldHKS    	:= {}
	Local aExcessao	 	:= {}
	Local aMoedas    	:= BIXGetMxF(::cTabStage)
	Local aVmates		:= TamSX3("HKS_VMATES") 
	Local aGiro			:= TamSX3("HKS_QGIRO")	
	Local aArea 		:= GetArea()
	Local cMoeda     	:= ""
	Local cMsg      	:= ""
	Local nMoeda       	:= 1
	Local nVmates		:= 0
	Local nGiro			:= 0
	Local nMaxVmates	:= 0
	Local nMaxGiro		:= 0	
	Local lIgnoreZero 	:= ! IsLoadZero() 

	Private cTRB     	:= ""

	aAdd(aVldHKS, { "SX5" , 1 , {"'02'","(cTRB)->(FAMMAT)"} , "HG2" , {"HKS_FAMMAT"} , .T. } ) // Dimensão Família Material
	aAdd(aVldHKS, { "ACU" , 1 , {"(cTRB)->(FAMCOM)"}, "HG1" , {"ACU_COD"}	, .T. } ) // Dimensão Familia Comercial      
	aAdd(aVldHKS, { "SBM" , 1 , {"(cTRB)->(GRUPO)"}	, "HG3" , {"BM_GRUPO"}  , .T. } ) // Dimensão Grupo de Estoque
	aAdd(aVldHKS, { "SB1" , 1 , {"(cTRB)->(ITEM)"}  , "HJ8" , {"B1_COD"}    , .T. } ) // Dimensão Item
	aAdd(aVldHKS, { "SAH" , 1 , {"(cTRB)->(UM)"}    , "HHW" , {"AH_UNIMED"} , .T. } ) // Dimensão Unid. Medida Item
	aAdd(aExcessao, { "SB2" , 2 , {"(cTRB)->(DEPOSITO)"}, "HJD" , {"HKS_DEPOSI"} , .T. } ) // Dimensão Deposito

	//-------------------------------------------------------------------
	// Identifica o limite dos campos principais.  
	//------------------------------------------------------------------- 		
	nMaxVmates := nBIVal( Replicate( "9", ( aVmates[1] - aVmates[2] - 2 ) ) )
	nMaxGiro   := nBIVal( Replicate( "9", ( aGiro[1] - aGiro[2] - 2 ) )	)

	//-------------------------------------------------------------------
	// Recupera as informações do estoque.  
	//------------------------------------------------------------------- 	
	cTRB := BIXFuncWrapper("KPIEstoque", "Manufatura - Materiais", {ESTOQUE_DIARIO, StoD(cDataDe), StoD(cDataAte), cFilAnt, lIgnoreZero } )

	DBSelectArea(cTRB)
	
	(cTRB)->(dbGoTop())	
	
	While (cTRB)->(! EoF() )
		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------- 
		BIXVldIntegridade(cAlias, aVldHKS)  
		
		If aVldHKS[4][6] .AND. !Empty((cTRB)->(DEPOSITO))
			BIXVldIntegridade(cAlias, aExcessao)
		Else
			AEval(aExcessao, {|x,i| aExcessao[i][6] := .F. })
		EndIf
				
		For nMoeda  := 1 To Len(aMoedas)
			nVmates	:= 0
			cMoeda  := aMoedas[nMoeda][1]
			
			(cAlias)->( dbAppend() )  
			
			BIXGravaLookUp(cAlias, aVldHKS) // Realiza gravação dos campos Empty e LookUp.				
			(cAlias)->HKS_MOEDA := aMoedas[nMoeda][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado	

			// Dimensão Depósito
			If aExcessao[1][6]
				(cAlias)->HKS_DEPOSI := BIXBEPkOrigem({{"B2_COD", ''},{"B2_LOCAL", (cTRB)->(DEPOSITO)}}, "SB2")
			Else
				(cAlias)->HKS_DEPOSI := BIXBEPkOrigem({{"B2_COD", ''},{"B2_LOCAL", LK_EMPTY}}, "SB2")
			EndIf

			// Indicadores
			(cAlias)->HKS_DATA   := IIf(!Empty((cTRB)->(DATAMOV)),(cTRB)->(DATAMOV),DATE_EMPTY) // Data Movimento
			(cAlias)->HKS_QENTRA := (cTRB)->(QENTRA)
			(cAlias)->HKS_QSAIDA := (cTRB)->(QSAIDA)
			(cAlias)->HKS_QSDMED := (cTRB)->(QSDMED)
			(cAlias)->HKS_QSAIAC := (cTRB)->(QSAIAC)			
			(cAlias)->HKS_VENTRA := BIXConvValor((cTRB)->(VENTRA), (cTRB)->(MOEDA), cMoeda, (cTRB)->(DATAMOV))
			(cAlias)->HKS_VSAIDA := BIXConvValor((cTRB)->(VSAIDA), (cTRB)->(MOEDA), cMoeda, (cTRB)->(DATAMOV))
			(cAlias)->HKS_VSDMED := BIXConvValor((cTRB)->(VSDMED), (cTRB)->(MOEDA), cMoeda, (cTRB)->(DATAMOV))			

			//-------------------------------------------------------------------
			// Calcula o valor total de material em estoque.
			//-------------------------------------------------------------------
			nVmates := (cTRB)->QSDMED * (cAlias)->HKS_VSDMED
			
			//-------------------------------------------------------------------
			// Limita o valor total de material em estoque.
			//-------------------------------------------------------------------
			If ( Abs( nVMates ) > nMaxVmates )
				nVmates := ( nMaxVmates * If ( nVmates >= 0, 1, -1 ) )		   
			EndIf
			
			//-------------------------------------------------------------------
			// Grava o valor total de material em estoque.
			//-------------------------------------------------------------------			
			(cAlias)->HKS_VMATES := Round( nVmates, 2 )

			//-------------------------------------------------------------------
			// Calcula a quatidade de dias de giro.
			//-------------------------------------------------------------------
			If (cTRB)->QINISD != 0 .And. (cAlias)->HKS_QSAIAC != 0
				nGiro := ( (cTRB)->QINISD / ( (cAlias)->HKS_QSAIAC / ( StoD( cDatade ) - StoD( cDataAte ) ) ) )
			Else
				nGiro := NUM_EMPTY
			EndIf
			
			//-------------------------------------------------------------------
			// Limita a quatidade de dias de giro.
			//-------------------------------------------------------------------
			If ( Abs( nGiro ) > nMaxGiro )
				nGiro := ( nMaxGiro * If ( nGiro >= 0, 1, -1 ) )		   
			EndIf	
			
			//-------------------------------------------------------------------
			// Grava a quatidade de dias de giro.
			//-------------------------------------------------------------------			
			(cAlias)->HKS_QGIRO  := Round( nGiro, 2 )			
			
			(cAlias)->HKS_VMOBES := NUM_EMPTY
			(cAlias)->HKS_VGGFES := NUM_EMPTY
			(cAlias)->HKS_NMTRAN := NUM_EMPTY  // Número da Transação 
			(cAlias)->HKS_NUMDOC := DESC_EMPTY // Número do Documento 
			(cAlias)->HKS_SERDOC := DESC_EMPTY // Série do Documento 
			(cAlias)->HKS_CODLOC := DESC_EMPTY // Código de Localização 
			(cAlias)->HKS_NMLOTE := DESC_EMPTY // Número de Lote 
		 Next nMoeda
		(cTRB)->( dbSkip() )               
	EndDo

 	//-------------------------------------------------------------------
	// Mata as variáveis do tipo array para diminuir o consumo de memória 
	//-------------------------------------------------------------------  		  
	aSize(aExcessao, 0)
	aSize(aMoedas, 0)
	aSize(aVldHKS, 0)
	aMoedas := Nil
	aExcessao := Nil 	 	
	aVldHKS := Nil 

	//----------------------------------------------------------------------
	//³ARQUIVO TEMPORARIO DE MEMORIA (CTREETMP)                            ³
	//³A funcao MSCloseTemp ira substituir a linha de codigo abaixo:       ³
	//(cTRB)->( dbCloseArea() )											   |
	//----------------------------------------------------------------------	
	MSCloseTemp(cTRB, cTRB)	
	RestArea( aArea )
Return
