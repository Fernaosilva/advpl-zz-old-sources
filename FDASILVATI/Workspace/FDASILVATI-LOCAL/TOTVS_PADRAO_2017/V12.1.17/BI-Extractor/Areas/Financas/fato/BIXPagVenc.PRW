#include "BIXDefs.ch" 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPagVenc
Extrator para a tabela fato Contas a Pagar - Vencimento do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P11 
@since   29/10/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate

/*/
//-------------------------------------------------------------------             
function BIXPagVenc(aParam)
	
	// processa a tabela de Contas a Pagar
	BIXPagVenc():BIXPagVenc(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPagVenc
Classe do extrator para a tabela fato Contas a Pagar - Vencimento do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   29/10/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXPagVenc from BIXProcess
	
	method BIXPagVenc() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPagVenc
Construtor do extrator para a tabela fato Contas a Pagar - Vencimento do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   29/10/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXPagVenc(aParam) class BIXPagVenc
	Local aFKs := {}

	aAdd( aFKs, {"HLD_FORNEC"	, "SA2"} )
	aAdd( aFKs, {"HLD_BANCO"	, "SA6"} )
	aAdd( aFKs, {"HLD_ESPDOC"	, "SX5"} )
	aAdd( aFKs, {"HLD_GRPFOR"	, "SX5"} )
	If AliasInDic("CC2")
		aAdd( aFKs, {"HLD_REGIAO", "CC2"} )
	Else
		aAdd( aFKs, {"HLD_REGIAO", "SX5"} )	
	EndIf
	//=======================================================
	// Identifica se os campos do requisito de Movimentações
	// Financeiras podem ser utilizados
	//=======================================================
	If BIXBEFindX3("HLD_CCUSTO") 
		aAdd( aFKs, {"HLD_CCUSTO"	, "CTT"} )
		aAdd( aFKs, {"HLD_NATFIN"	, "SED"} )	
	EndIf
		
	aAdd( aFKs, {"HLD_MODALI"	, LK_EMPTY} )

	::BIXProcess(aParam, aFKs, "HLD")

return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   09/11/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPagVenc
	Local aVldHLD    := {}
	Local aVldSA2    := {}
	Local aVldReg	 := {}
	Local aMoedas    := BIXGetMxF(::cTabStage)
	Local cMoeda     := ""
	Local cMsg       := ""
	Local cSE2Filter := ""
	Local nInd       := 1
	Local nTxMoeda 	 := 0
	Local lTxMoeda := LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.
	Local aAbatim	:= StrTokArr( MVABATIM, "|")
	Local aPagant 	:= StrTokArr( MVPAGANT, "|")
	Local aCPNeg	:= StrTokArr( MV_CPNEG, "|")
		
	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldHLD, { "SX5" , 1 , {"'05'", "SE2->E2_TIPO"}, "HJG" , {"HLD_ESPDOC"}, .T. } ) // Dimensão Especie do Documento
	aAdd(aVldHLD, { "SA6" , 1 , {"SE2->E2_BCOPAG"} , "HG4" , {"A6_COD"} , .T. } ) // Dimensão Portador	
	
	//=======================================================
	// Identifica se os campos do requisito de Movimentações
	// Financeiras podem ser utilizados
	//=======================================================
	If BIXBEFindX3("HLD_CCUSTO")
		aAdd(aVldHLD, { "CTT" , 1 , {"SE2->E2_CCUSTO"}	, "HJ5" , {"CTT_CUSTO"} , .T. } ) // Dimensão Centro de Custo
		aAdd(aVldHLD, { "SED" , 1 , {"SE2->E2_NATUREZ"} , "HYE" , {"ED_CODIGO"} , .T. } ) // Dimensão Natureza Financeira
	EndIf
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA2)
	aAdd(aVldSA2, { "SA2" , 1 , {"SE2->E2_FORNECE", "SE2->E2_LOJA"} , "HKJ" , {"A2_COD", "A2_LOJA"} , .T. } ) // Dimensão Fornecedor
	aAdd(aVldSA2, { "SX5" , 1 , {"'Y7'", "SA2->A2_GRUPO"}, "HGE" , {"HLD_GRPFOR"}, .T. } ) // Dimensão Grupo de Fornecedor

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegGeo, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------
	aAdd(aVldReg, { "SX5", 1, {"'12'", "SA2->A2_EST"}, "HJB", {"HLD_REGIAO"}, .T. } ) // Dimensão Regiao

	chkfile("SA2")
	SA2->( dbSetOrder(1) ) // Filial + cod + loja
	
	chkfile("SE2")      
	
	//-------------------------------------------------------------------
	// Monta o filtro de títulos com abatimento total ou parcial. 
	//-------------------------------------------------------------------
	cSE2Filter := "SE2->E2_FILIAL == xFilial('SE2') " 
	cSE2Filter += " .AND. " 
	cSE2Filter += "SE2->E2_SALDO > 0"  
	cSE2Filter += " .AND. "  
	cSE2Filter += "( Empty(SE2->E2_BAIXA)"   
	cSE2Filter += " .OR. "  
	cSE2Filter += "( SE2->E2_SALDO <> SE2->E2_VALOR ) )"
	cSE2Filter += " .AND. "  	
	cSE2Filter += "DtoS(SE2->E2_VENCREA) >= '" + cDataDe + "'"
	cSE2Filter += " .AND. "
	cSE2Filter += "DtoS (SE2->E2_VENCREA) <= '" + cDataAte + "'"
 
	//-------------------------------------------------------------------
	// Filtra os títulos. 
	//-------------------------------------------------------------------
	SE2->( DBSetFilter ( {|| &(cSE2Filter) }, cSE2Filter) ) 
	SE2->( dbSetOrder(3) ) // Filial + dtos(vencrea) + ...
	SE2->( dbGoTop() )
	
	While SE2->(! Eof() )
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
		
		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------- 		   
		If BIXVldIntegridade( cAlias, @aVldSA2, "SA2", xFilial("SA2") + SE2->E2_FORNECE + SE2->E2_LOJA )
			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegGeo( 'SA2', 'HLD', SA2->A2_EST, SA2->A2_COD_MUN, SA2->A2_PAIS )
			BIXVldIntegridade( cAlias, @aVldReg )
		Else
			aVldReg[1][6] := .F.
		EndIf
		
		BIXVldIntegridade( cAlias, @aVldHLD )
		
		For nInd := 1 to Len(aMoedas)
			cMoeda := aMoedas[nInd][1]

			(cAlias)->( dbAppend() )                               
			
			BIXGravaLookUp(cAlias, aVldSA2) // Grava Lookup da dependência do SA2
			BIXGravaLookUp(cAlias, aVldHLD) // Grava Lookup da fato							
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica

			// Dimensão Moeda
			(cAlias)->HLD_MOEDA  := aMoedas[nInd][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado
		
			// Dimensão Período
			(cAlias)->HLD_DTEMIS := SE2->E2_EMISSAO
			(cAlias)->HLD_DATA 	 := SE2->E2_VENCREA
				
			// Atributos - Dimensão Degenerada		
			(cAlias)->HLD_SERDOC := SE2->E2_PREFIXO
			(cAlias)->HLD_NUMDOC := SE2->E2_NUM
			(cAlias)->HLD_PARCEL := SE2->E2_PARCELA
		
			// Indicadores
			If cPaisLoc == "MEX"
				//=================================================================================
				// Tratamento necessário para o México para que o valor do indicador Valor Comprado
				// seja o valor líquido do título.
				//=================================================================================
				If Ascan( aCPNeg, {|x| Alltrim(x) == Alltrim(SE2->E2_TIPO)} ) > 0  
					(cAlias)->HLD_VCOMPR := (BIXConvValor(SE2->E2_VALOR,SE2->E2_MOEDA,cMoeda,SE2->E2_VENCREA, nTxMoeda) * (-1))
					(cAlias)->HLD_VVECTO := (BIXConvValor(SE2->E2_SALDO,SE2->E2_MOEDA,cMoeda,SE2->E2_VENCREA, nTxMoeda) *(-1))
				Else
					(cAlias)->HLD_VCOMPR := BIXConvValor(SE2->E2_VALOR,SE2->E2_MOEDA,cMoeda,SE2->E2_VENCREA, nTxMoeda)
					(cAlias)->HLD_VVECTO := BIXConvValor(SE2->E2_SALDO,SE2->E2_MOEDA,cMoeda,SE2->E2_VENCREA, nTxMoeda)
				EndIf
			Else
				If ( ( Ascan ( aAbatim, {|x| Alltrim(x) == Alltrim(SE2->E2_TIPO)} ) > 0 ) .Or. ;
					( Ascan ( aPagant, {|x| Alltrim(x) == Alltrim(SE2->E2_TIPO)} ) > 0 ) .Or. ;
					( Ascan( aCPNeg, {|x| Alltrim(x) == Alltrim(SE2->E2_TIPO)} ) > 0 ) ) 
						(cAlias)->HLD_VCOMPR := (BIXConvValor(SE2->E2_VALOR,SE2->E2_MOEDA,cMoeda,SE2->E2_VENCREA, nTxMoeda) * (-1))
						(cAlias)->HLD_VVECTO := (BIXConvValor(SE2->E2_SALDO,SE2->E2_MOEDA,cMoeda,SE2->E2_VENCREA, nTxMoeda) * (-1))
				Else
					(cAlias)->HLD_VCOMPR := BIXConvValor(SE2->E2_VALOR,SE2->E2_MOEDA,cMoeda,SE2->E2_VENCREA, nTxMoeda)
					(cAlias)->HLD_VVECTO := BIXConvValor(SE2->E2_SALDO,SE2->E2_MOEDA,cMoeda,SE2->E2_VENCREA, nTxMoeda)
				EndIf
			EndIf
			(cAlias)->HLD_PRZVCT := BIXVldValor(SE2->E2_VENCREA, SE2->E2_EMISSAO, 3) // Opção 3 para operações com Data
			(cAlias)->HLD_VSUBVC := NUM_EMPTY
		Next nInd
		SE2->( dbSkip() )  
	EndDo   
	
	SE2->( DBClearFilter() )

 	//-------------------------------------------------------------------
	// Mata as variáveis do tipo array para diminuir o consumo de memória 
	//-------------------------------------------------------------------  		  
	aSize(aMoedas, 0)
	aSize(aVldHLD, 0)
	aSize(aVldSA2, 0)
	aSize(aVldReg, 0)
	aSize(aAbatim, 0)
	aSize(aPagant, 0)
	aSize(aCPNeg, 0)
	aMoedas := Nil
	aVldHLD := Nil
	aVldSA2 := Nil
	aVldReg := Nil
	aAbatim := Nil
	aPagant := Nil
	aCPNeg	:= Nil
Return
