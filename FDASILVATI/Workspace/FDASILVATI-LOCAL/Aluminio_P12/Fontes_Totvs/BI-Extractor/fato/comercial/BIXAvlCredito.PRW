#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAvlCredito
Extrator para a tabela fato Avaliação de Crédito do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P11 
@since   03/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXAvlCredito(aParam)
		
	// processa a tabela de Avaliação de Crédito
	BIXAvlCredito():BIXAvlCredito(aParam)
	
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAvlCredito
Classe do extrator para a tabela fato Avaliação de Crédito do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   03/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXAvlCredito from BIXProcess
	
	method BIXAvlCredito() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAvlCredito
Construtor do extrator para a tabela fato Avaliação de Crédito do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   03/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXAvlCredito(aParam) class BIXAvlCredito
	Local aFKs := {}
	
	aAdd( aFKs, {"HL0_CLIENT", "SA1"} )
	aAdd( aFKs, {"HL0_REPRES", "SA3"} )
	aAdd( aFKs, {"HL0_CONDPG", "SE4"} )
	aAdd( aFKs, {"HL0_TABPCO", "DA0"} )
	aAdd( aFKs, {"HL0_TRANSP", "SA4"} )
	aAdd( aFKs, {"HL0_REGCOM", "ACY"} )
	If AliasInDic("CC2")
		aAdd( aFKs, {"HL0_REGIAO", "CC2"} )
	EndIf
	aAdd( aFKs, {"HL0_CANALV", LK_EMPTY} )
	
	::BIXProcess(aParam, aFKs, "HL0")
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   03/09/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXAvlCredito
	Local aVldHL0   := {}
	Local aVldReg	:= {}
	Local aMoedas   := BIXGetMoeFato(::cTabStage)
	Local cBlqCred  := ""
	Local cMoeda    := "" 
	Local cMsg      := ""
	Local nInd      := 1 
	Local nVlrTmp   := 0 
	
	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldHL0, { "SA3" , 1 , {"SA1->A1_VEND"}        , ID_MSGREPRE , {"A3_COD"}     	, .T. } ) // Dimensão Representante
	aAdd(aVldHL0, { "SE4" , 1 , {"SA1->A1_COND"}        , ID_MSGCONPG , {"E4_CODIGO"}  	, .T. } ) // Dimensão Condição de Pagamento
	aAdd(aVldHL0, { "DA0" , 1 , {"SA1->A1_TABELA"}      , ID_MSGTABPR , {"DA0_CODTAB"} 	, .T. } ) // Dimensão Tabela de Preço
	aAdd(aVldHL0, { "SA4" , 1 , {"SA1->A1_TRANSP"}      , ID_MSGTRANS , {"A4_COD"}      , .T. } ) // Dimensão Transportadora
	aAdd(aVldHL0, { "ACY" , 1 , {"SA1->A1_GRPVEN"}      , ID_MSGREGCO , {"ACY_GRPVEN"} 	, .T. } ) // Dimensão Região Comercial
	
	ChkFile("SA1")
	SA1->( DbSetOrder(1) )
	
	BIXLogMsgRej("BIXAvlCredito",GetMsg(ID_MSGINIEXTR) + " SA1." + CRLF)
	
	If SA1->( DbSeek(xFilial("SA1")) )    
		While SA1->(! EoF() ) .AND. SA1->A1_FILIAL == xFilial("SA1")
			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegiao( 'SA1', 'HL0', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )

			BIXVldIntegridade(cAlias, @aVldHL0)
			BIXVldIntegridade(cAlias, @aVldReg)
			
			BIXCriaLog({aVldHL0, aVldReg} , GetMsg(ID_MSGANCLI)  + SA1->A1_COD + " Recno: " + AllTrim(Str(SA1->(Recno()))) )
		
			For nInd := 1 to Len(aMoedas)
				cMoeda := aMoedas[nInd]
	
				(cAlias)->( dbAppend() )
				
				BIXGravaLookUp(cAlias, aVldHL0) // Grava Lookup da fato
				BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica

				(cAlias)->HL0_MOEDA  := cMoeda  // Dimensão Moeda		
				(cAlias)->A1_LOJA    := SA1->A1_LOJA   // Dimensão Cliente - Loja
				(cAlias)->A1_COD     := SA1->A1_COD	   // Dimensão Cliente - Codigo
				(cAlias)->HL0_MICREG := BIXDoPkOrigem({{"A1_COD", SA1->A1_REGIAO},{"A1_LOJA", ''}}, "SA1") // Dimensão Microrregião
				(cAlias)->HL0_GRPCLI := BIXVldCbx( SA1->A1_TIPO, "A1_TIPO" ) // Dimensão Grupo de Clientes
				                                      
				// Dimensão Situação de Crédito
				If !MaAvalCred(SA1->A1_COD,SA1->A1_LOJA,0,1,.T.,@cBlqCred)
					(cAlias)->HL0_STCRED := "4"
				Else
					(cAlias)->HL0_STCRED := "3"
				EndIf			
				
				/* INDICADORES */
				(cAlias)->HL0_VLMCDD := BIXConvMoeda(SA1->(A1_LC - A1_SALDUP),SA1->A1_MOEDALC,cMoeda,::dDataExtract)     // Vl Limite Crédito Disponível 
				(cAlias)->HL0_VLMCDT := BIXConvMoeda(SA1->A1_LC,SA1->A1_MOEDALC,cMoeda,::dDataExtract)  // Vl Limite Crédito
			Next nInd	
			
			SA1->( DbSkip() )
		EndDo
	EndIf
		
	BIXLogMsgRej("BIXAvlCredito", GetMsg(ID_MSGFINET) + " SA1.")
Return