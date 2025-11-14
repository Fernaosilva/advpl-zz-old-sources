#include "BIXDefs.ch" 

Static lHLKNatFin	:= BIXFindSX3("HLK_NATFIN")	

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPagCar
Extrator para a tabela fato Contas a Pagar - Carteira do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P11 
@since   03/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate

/*/
//-------------------------------------------------------------------             
function BIXPagCar(aParam)
	
	// processa a tabela de Contas a Pagar
	BIXPagCar():BIXPagCar(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPagCar
Classe do extrator para a tabela fato Contas a Pagar - Carteira do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   03/11/2010
/*/
//-------------------------------------------------------------------
Class BIXPagCar from BIXProcess
	
	method BIXPagCar() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPagCar
Construtor do extrator para a tabela fato Contas a Pagar - Carteira do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   03/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXPagCar(aParam) class BIXPagCar
	Local aFKs := {}

	aAdd( aFKs, {"HLK_FORNEC"	, "SA2"} )
	aAdd( aFKs, {"HLK_BANCO"	, "SA6"} )
	If AliasInDic("CC2")
		aAdd( aFKs, {"HLK_REGIAO", "CC2"} )
	EndIf
	If lHLKNatFin
		aAdd( aFKs, {"HLK_NATFIN", "SED"} )
	EndIf	
	aAdd( aFKs, {"HLK_MODALI"	, LK_EMPTY} )

	::BIXProcess(aParam, aFKs, "HLK")

return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   03/11/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPagCar
	Local aVldHLK    := {}
	Local aVldSA2    := {}
	Local aVldReg	 := {}
	Local aMoedas	 := BIXGetMoeFato(::cTabStage)
	Local prevAlias  := GetArea()
	Local cMoeda	 := ""
	Local cMsg       := ""	
	Local cSE2Filter := ""
	Local nInd       := 1 
	Local nTxMoeda	 := 0
	Local lTxMoeda := LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.
	Local aPagant 	:= StrTokArr( MVPAGANT, "|")
	Local aCPNeg	:= StrTokArr( MV_CPNEG, "|")
	
	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldHLK, { "SX5" , 1 , {"'05'", "SE2->E2_TIPO"}             , ID_MSGESPDC , {"HLK_ESPDOC"}     , .T. } ) // Dimensão Especie do Documento
	aAdd(aVldHLK, { "SA6" , 1 , {"SE2->E2_BCOPAG"}					 , ID_MSGPORTD , {"A6_COD"} 		, .T. } ) // Dimensão Portador
	If lHLKNatFin
		aAdd(aVldHLK, { "SED" , 1 , {"SE2->E2_NATUREZ"} 		,ID_MSGNATFIN , {"ED_CODIGO"} , .T. } ) // Dimensão Natureza Financeira
	EndIf
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA2)
	aAdd(aVldSA2, { "SA2" , 1 , {"SE2->E2_FORNECE", "SE2->E2_LOJA"} , ID_MSGFORNE , {"A2_COD", "A2_LOJA"} , .T. } ) // Dimensão Fornecedor
	aAdd(aVldSA2, { "SX5" , 1 , {"'Y7'", "SA2->A2_GRUPO"}           , ID_MSGGRUFR , {"HLK_GRPFOR"}        , .T. } ) // Dimensão Grupo de Fornecedor						

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------
	aAdd(aVldReg, { "SX5", 1, {"'12'", "SA2->A2_EST"}, ID_MSGREGEO, {"HLK_REGIAO"}, .T. } ) // Dimensão Regiao

	chkfile("SA2")
	SA2->( dbSetOrder(1) ) // Filial + cod + loja
                                                                      
	chkfile("SE2")
	cSE2Filter := "SE2->E2_FILIAL == xFilial('SE2') .And. SE2->E2_SALDO > 0 "
	SE2->( DBSetFilter ( {|| &(cSE2Filter) }, cSE2Filter ) ) // Filtrar apenas títulos em carteira
	SE2->( dbSetOrder(1) ) // Filial + ...
	SE2->( dbGoTop() )

	//SE2->( dbSeek(xFilial("SE2")) ) // Posiciona no primeiro registro da filial atual
   
 	BIXLogMsgRej("BIXPagCar", GetMsg(ID_MSGINIEXTR) + " SE2." + CRLF)
 	
	While SE2->(! Eof() )		
		// Mensagem para LOG inicial de registro rejeitado
		cMsg := GetMsg(ID_MSGANCPG) + SE2->E2_NUM + " Recno: " + AllTrim(Str(SE2->(Recno())))

		aVldReg[1][6] := .T.
		nTxMoeda := 0
		
		//-------------------------------------------------------------------
		// No Mercado internacional, as tabelas SC5, SC7, SF1, SF2, SE1, 
		// SE5 e SE2 utilizam o campo ??_TXMOEDA (TAXA NEGOCIADA) que define
		// a taxa usada para a operação, caso seja ZERO deve ser considerada 
		// a cotação da moeda para o dia.
		//-------------------------------------------------------------------			
		If cPaisLoc != "BRA" .Or. lTxMoeda
			nTxMoeda := SE2->E2_TXMOEDA
		EndIf
		
		// Valida as dependencias caso encontre o registro principal, senão seta False (Fornecedor - SA2)
		If BIXVldIntegridade( cAlias, @aVldSA2, "SA2", xFilial("SA2") + SE2->E2_FORNECE + SE2->E2_LOJA ) 
			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegiao( 'SA2', 'HLK', SA2->A2_EST, SA2->A2_COD_MUN, SA2->A2_PAIS )
			BIXVldIntegridade(cAlias, aVldReg)
		Else
			aVldReg[1][6] := .F.
		EndIf
	
		// Valida os demais Lookups da fato
		BIXVldIntegridade(cAlias, aVldHLK)
		
		// Cria/gera as informações no arquivo de Log
		BIXCriaLog({aVldSA2, aVldReg, aVldHLK} , cMsg)		
		
		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd]
	
			(cAlias)->( dbAppend() )
			
			BIXGravaLookUp(cAlias, aVldSA2) // Grava Lookup da dependência do SA2
			BIXGravaLookUp(cAlias, aVldHLK) // Grava Lookup da fato			
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica

			// Dimensão Moeda
			(cAlias)->HLK_MOEDA := cMoeda
	
			// Dimensão Período
			(cAlias)->HLK_DTEMIS := SE2->E2_EMISSAO
			(cAlias)->HLK_DTVENC := SE2->E2_VENCREA
	
			// Atributos - Dimensão Degenerada
			(cAlias)->HLK_SERDOC := SE2->E2_PREFIXO
			(cAlias)->HLK_NUMDOC := SE2->E2_NUM
			(cAlias)->HLK_PARCEL := SE2->E2_PARCELA
	
			// Indicadores
			If cPaisLoc == "MEX"
				//=================================================================================
				// Tratamento necessário para o México para que o valor do indicador Valor a Pagar
				// seja o valor líquido do título.
				//=================================================================================
				If Ascan( aCPNeg, {|x| Alltrim(x) == Alltrim(SE2->E2_TIPO)} ) > 0 
					(cAlias)->HLK_VPAGAR := (BIXConvMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,cMoeda,SE2->E2_VENCREA, nTxMoeda) * (-1))
				Else
					(cAlias)->HLK_VPAGAR := BIXConvMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,cMoeda,SE2->E2_VENCREA, nTxMoeda)
				EndIf
			Else
				If ( (Alltrim(SE2->E2_TIPO) + "|" $ MVABATIM) .Or. ( Ascan ( aPagant, {|x| Alltrim(x) == Alltrim(SE2->E2_TIPO)} ) > 0 ) .Or. ( Ascan( aCPNeg, {|x| Alltrim(x) == Alltrim(SE2->E2_TIPO)} ) > 0 ) )
					(cAlias)->HLK_VPAGAR := (BIXConvMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,cMoeda,SE2->E2_VENCREA, nTxMoeda) * (-1))
				Else
					(cAlias)->HLK_VPAGAR := BIXConvMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,cMoeda,SE2->E2_VENCREA, nTxMoeda)
				EndIf
			EndIf	
					
			(cAlias)->HLK_VSUBCT := NUM_EMPTY
			(cAlias)->HLK_PRZVCT := BIXVldValor(SE2->E2_VENCREA, SE2->E2_EMISSAO, 3) // Opção 3 para operações com Data

        Next nInd
        
		SE2->( dbSkip() )
	
	EndDo 
	
	BIXLogMsgRej("BIXPagCar", GetMsg( ID_MSGFINET) + " SE2.")
	SE2->( DBClearFilter() )
	
 	//-------------------------------------------------------------------
	// Mata as variáveis do tipo array para diminuir o consumo de memória 
	//-------------------------------------------------------------------  		  
	aSize(aVldHLK, 0)
	aSize(aMoedas, 0)
	aSize(aVldSA2, 0)
	aSize(aVldReg, 0)
	aSize(aPagant, 0)
	aSize(aCPNeg, 0)
	aMoedas := Nil
	aVldHLK := Nil 	 	
	aVldSA2 := Nil  	
	aVldReg := Nil  
	aPagant := Nil
	aCPNeg	:= Nil
	
	RestArea(prevAlias)

Return