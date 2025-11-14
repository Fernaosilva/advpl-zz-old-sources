#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRecrutamento
Extrator para a Fato RH (Processos) do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P11 
@since   24/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------             
function BIXRecrutamento(aParam)
	//Processa a tabela de Compras
	BIXRecrutamento():BIXRecrutamento(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRecrutamento
Classe do extrator para a fato RH (Processos) do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   31/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXRecrutamento from BIXProcess
	
	method BIXRecrutamento() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRecrutamento
Construtor do extrator para a fato RH (Processos) do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   31/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXRecrutamento(aParam) class BIXRecrutamento
	Local aFKs   := {}

	aAdd( aFKs, {"HLG_SINDIC" , "RCE"})
	aAdd( aFKs, {"HLG_SECAO"  , "SQB"})	
	aAdd( aFKs, {"HLG_NIVHIE" , LK_EMPTY})
	aAdd( aFKs, {"HLG_TIPREQ" , LK_EMPTY})

	::BIXProcess(aParam, aFKs, "HLG")

return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   24/11/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXRecrutamento 

	Local   aMoedas   := BIXGetMoeFato(::cTabStage)	
	Local   aVldHLG   := {}
	Local   prevAlias := GetArea()
	Local   cMsg      := ""
	Local   cMoeda    := "" 
	Local   nInd      := 1 	
	Private cAliasTRB := ""

	aAdd(aVldHLG, { "SX5" , 1 , {"'26'", "(cAliasTRB)->RA_GRINRAI"} , ID_MSGGRINS , {"HLG_GRAINS"} , .T. } ) // Dimensão Grau de Instrução
	aAdd(aVldHLG, { "RCE" , 1 , {"(cAliasTRB)->RA_SINDICA"}         , ID_MSGSINDI , {"RCE_CODIGO"} , .T. } ) // Dimensão Sindicato
	aAdd(aVldHLG, { "SQB" , 1 , {"(cAliasTRB)->RA_DEPTO"}           , ID_MSGSECAO , {"QB_DEPTO"}   , .T. } ) // Dimensão Seção

	cAliasTRB := BIXFunRecrut(cDataDe, cDataAte)
	
	dbSelectArea(cAliasTRB)
	(cAliasTRB)->(dbGoTop())

	BIXLogMsgRej("BIXRecrutamento",GetMsg(ID_MSGINIEXTR) + " SRA." + CRLF)

	While (cAliasTRB)->(! EoF() )
  
  		cMsg := GetMsg(ID_MSGANFUN) + (cAliasTRB)->RA_MAT + " Recno: " + AllTrim(Str( (cAliasTRB)->RECNO_ )) // Mensagem para LOG inicial de registro rejeitado

		BIXVldIntegridade(cAlias, aVldHLG) // Valida os demais Lookups da fato
		BIXCriaLog({aVldHLG}, cMsg)        // Cria/gera as informações no arquivo de Log  		
		
		For nInd := 1 To Len(aMoedas)
			cMoeda  := aMoedas[nInd]
			
			(cAlias)->( dbAppend() ) 
			
			BIXGravaLookUp(cAlias, aVldHLG) // Grava Lookup da fato

			(cAlias)->HLG_MOEDA  := cMoeda                                                   // Dimensão Moeda
			(cAlias)->HLG_COLABR := BIXDoPkOrigem({{"RA_MAT", (cAliasTRB)->RA_MAT }}, "SRA") // Dimensão Colaborador
		
			// Dimensão Status Requisição
			If (cAliasTRB)->QS_NRVAGA > (cAliasTRB)->QS_VAGAFEC
				(cAlias)->HLG_STAREQ := "A"
			Else
				(cAlias)->HLG_STAREQ := "F"
			EndIf

			// Indicadores 
			(cAlias)->HLG_NUMREQ := (cAliasTRB)->QG_VAGA                                                                  // Numero de Requisição
			(cAlias)->HLG_DATA   := IIf(!Empty(StoD((cAliasTRB)->RA_ADMISSA)), StoD((cAliasTRB)->RA_ADMISSA), DATE_EMPTY) // Data de Admissão
			(cAlias)->HLG_DTABRQ := IIf(!Empty(StoD((cAliasTRB)->QS_DTABERT)), StoD((cAliasTRB)->QS_DTABERT), DATE_EMPTY) // Data de Abertura da Requisição
			(cAlias)->HLG_QTDIAC := BIXVldValor((cAlias)->HLG_DTABRQ, (cAlias)->HLG_DATA, 3)                              // Qtde de Dias para Contratação
			(cAlias)->HLG_VLSAL  := BIXConvMoeda((cAliasTRB)->RA_SALARIO, 1, cMoeda, (cAlias)->HLG_DATA)                  // Valor Salário
			(cAlias)->HLG_QPOTDV := NUM_EMPTY                                                                             // Potencial Desenvolvimento
			(cAlias)->HLG_DTPREV := DATE_EMPTY                                                                            // Data Prevista

		Next nInd

		(cAliasTRB)->( dbSkip() )

	EndDo

	BIXLogMsgRej("BIXRecrutamento",GetMsg(ID_MSGFINET))
	RestArea(prevAlias)

Return    

Static Function BIXFunRecrut(cDataDe, cDataAte) 

	Local cQuery    := ""
	Local cRetAlias := GetNextAlias()

	cQuery := " SELECT SRA.RA_MAT, SRA.RA_GRINRAI, SRA.RA_SINDICA, SRA.RA_DEPTO, SRA.RA_ADMISSA, SRA.RA_SALARIO, SRA.R_E_C_N_O_ AS RECNO_, "
	cQuery += " SQG.QG_VAGA, SQS.QS_DTABERT, SQS.QS_NRVAGA, SQS.QS_VAGAFEC "
	cQuery += " FROM " + RetSqlName("SRA") + " SRA "
	cQuery += " INNER JOIN " + RetSqlName("SQG") + " SQG ON (SQG.QG_FILIAL = '" + xFilial("SQG") + "' AND "
	cQuery += "		SQG.QG_MAT = SRA.RA_MAT AND "
	cQuery += "		SQG.D_E_L_E_T_ <> '*') "
	cQuery += " INNER JOIN " + RetSqlName("SQS") + " SQS ON (SQS.QS_FILIAL = '" + xFilial("SQS") + "' AND "
	cQuery += "		SQS.QS_VAGA = SQG.QG_VAGA AND "
	cQuery += "		SQS.D_E_L_E_T_ <> '*') "
	cQuery += " WHERE SRA.RA_ADMISSA >= '" + cDataDe + "' AND "
	cQuery += "		SRA.RA_ADMISSA <= '" + cDataAte + "' AND "
	cQuery += "		SRA.RA_FILIAL = '" + xFilial("SRA") + "' AND "
	cQuery += "		SRA.D_E_L_E_T_ <> '*' AND "
	cQuery += "		SQG.QG_SITUAC = '002' "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cRetAlias, .T., .F.)
	dbSelectArea(cRetAlias)	
	
Return cRetAlias	