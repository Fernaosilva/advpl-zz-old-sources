#include "BIXDefs.ch" 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRecVenc
Extrator para a tabela fato Contas a Receber - Vencimento do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P11 
@since   28/10/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate

/*/
//-------------------------------------------------------------------             
function BIXRecVenc(aParam)
	
	// processa a tabela de Contas a Receber
	BIXRecVenc():BIXRecVenc(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRecVenc
Classe do extrator para a tabela fato Contas a Receber - Vencimento do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   28/10/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXRecVenc from BIXProcess
	
	method BIXRecVenc() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRecVenc
Construtor do extrator para a tabela fato Contas a Receber - Vencimento do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   28/10/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXRecVenc(aParam) class BIXRecVenc
	Local aFKs := {}
   
	aAdd( aFKs, {"HLE_REPRES"	, "SA3"} )
	aAdd( aFKs, {"HLE_BANCO"	, "SA6"} )
	aAdd( aFKs, {"HLE_CLIENT"	, "SA1"} )
	aAdd( aFKs, {"HLE_ESPDOC"	, "SX5"} )
	aAdd( aFKs, {"HLE_MODALI"	, "SX5"} )
	If AliasInDic("CC2")
		aAdd( aFKs, {"HLE_REGIAO", "CC2"} )
	Else
		aAdd( aFKs, {"HLE_REGIAO", "SX5"} )	
	EndIf

	//=======================================================
	// Identifica se os campos do requisito de Movimentações
	// Financeiras podem ser utilizados
	//=======================================================
	If BIXBEFindX3("HLE_CCUSTO") 
		aAdd( aFKs, {"HLE_CCUSTO"	, "CTT"} )
		aAdd( aFKs, {"HLE_NATFIN"	, "SED"} )
	EndIf

	::BIXProcess(aParam, aFKs, "HLE")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   28/10/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXRecVenc
	Local aMoedas := BIXGetMxF(::cTabStage)
	Local aVldHLE    := {}
	Local aVldSA1    := {}
	Local aVldReg	 := {}
	Local cMoeda     := ""
	Local cMsg       := ""
	Local cSE1Filter := ""
	Local nInd       := 1
	Local cGRPCLI    := LK_EMPTY
	Local nTxMoeda	 := 0
	Local lTxMoeda := LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.
	Local aAbatim	:= StrTokArr( MVABATIM, "|")
	Local aRecant	:= StrTokArr( MVRECANT, "|")
	Local aCRNeg	:= StrTokArr( MV_CRNEG, "|")

	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldHLE, { "SX5" , 1 , {"'07'", "SE1->E1_SITUACA"}	, "HJF" , {"HLE_MODALI"}, .T. } ) // Dimensão Modalidade
	aAdd(aVldHLE, { "SX5" , 1 , {"'05'", "SE1->E1_TIPO"}    , "HJG" , {"HLE_ESPDOC"}, .T. } ) // Dimensão Especie do Documento
	aAdd(aVldHLE, { "SA3" , 1 , {"SE1->E1_VEND1"}           , "HJC" , {"A3_COD"}    , .T. } ) // Dimensão Representante
	aAdd(aVldHLE, { "SA6" , 1 , {"SE1->E1_PORTADO"} 		, "HG4" , {"A6_COD"} , .T. } ) // Dimensão Portador	

	//=======================================================
	// Identifica se os campos do requisito de Movimentações
	// Financeiras podem ser utilizados
	//=======================================================
	If BIXBEFindX3("HLE_CCUSTO")
		aAdd(aVldHLE, { "CTT" , 1 , {"SE1->E1_CCUSTO"} 			, "HJ5" , {"CTT_CUSTO"} , .T. } ) // Dimensão Centro de Custo
		aAdd(aVldHLE, { "SED" , 1 , {"SE1->E1_NATUREZ"} 		, "HYE" , {"ED_CODIGO"} , .T. } ) // Dimensão Natureza Financeira
	EndIf
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSA1, { "SA1" , 1 , {"SE1->E1_CLIENTE", "SE1->E1_LOJA"} , "HJ7" , {"A1_COD", "A1_LOJA"} , .T. } ) // Dimensão Cliente

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegGeo, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'", "SA1->A1_EST"}, "HJB" , {"HLE_REGIAO"}, .T. } ) // Dimensão Regiao
	
	// Posiciona no primeiro registro com data maior ou igual à data inicial com saldo maior que zero
	Chkfile("SE1") 
 
	//-------------------------------------------------------------------
	// Monta o filtro de títulos em aberto 
	//-------------------------------------------------------------------	
	cSE1Filter := "SE1->E1_FILIAL == xFilial('SE1')"
	cSE1Filter += " .AND. "
	cSE1Filter += "SE1->E1_SALDO > 0" 
	cSE1Filter += " .AND. "   
	cSE1Filter += "( Empty(SE1->E1_BAIXA)"   
	cSE1Filter += " .OR. "  
	cSE1Filter += "( SE1->E1_SALDO <> SE1->E1_VALOR ) )"
	cSE1Filter += " .AND. " 
	cSE1Filter += "DtoS(SE1->E1_VENCREA) >= '" + cDataDe + "'"
	cSE1Filter += " .AND. "
	cSE1Filter += "DtoS(SE1->E1_VENCREA) <= '" + cDataAte + "'"
	
	//-------------------------------------------------------------------
	// Filtra os títulos. 
	//-------------------------------------------------------------------
	SE1->( DBSetFilter ( {|| &(cSE1Filter) }, cSE1Filter ) )
	SE1->( dbSetOrder(7) ) // Filial + dtos(vencrea) + ...
	SE1->( dbGoTop() )

	// Seta ordem inicial da tabela de dependencia
	Chkfile("SA1")
    SA1->(dbSetOrder(1))  
    
	// Sem baixa e com datas de vencimento entre o período de extração 
	While SE1->(! Eof() )	
      	cGRPCLI	:= LK_EMPTY
		aVldReg[1][6] := .T.    
		nTxMoeda := 0

		//-------------------------------------------------------------------
		// No Mercado internacional, as tabelas SC5, SC7, SF1, SF2, SE1, 
		// SE5 e SE2 utilizam o campo ??_TXMOEDA (TAXA NEGOCIADA) que define
		// a taxa usada para a operação, caso seja ZERO deve ser considerada 
		// a cotação da moeda para o dia.
		//-------------------------------------------------------------------			
		If cPaisLoc != "BRA" .Or. lTxMoeda
			nTxMoeda := SE1->E1_TXMOEDA
		Endif    

		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------- 
		If( BIXVldIntegridade( cAlias, @aVldSA1, "SA1", xFilial("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA ) )
			cGRPCLI := BIXVldCombo( SA1->A1_TIPO, "A1_TIPO" ) 
	
			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegGeo( 'SA1', 'HLE', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
			BIXVldIntegridade( cAlias, @aVldReg )
		Else
		 	aVldReg[1][6] := .F.
		EndIf	  

		BIXVldIntegridade( cAlias, @aVldHLE )

		For nInd := 1 to Len(aMoedas)
			cMoeda := aMoedas[nInd][1]

			(cAlias)->( dbAppend() )
				
			BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência do SA1
			BIXGravaLookUp(cAlias, aVldHLE) // Grava Lookup da fato
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica

			// Dimensão Moeda				
			(cAlias)->HLE_MOEDA  := aMoedas[nInd][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado
			(cAlias)->HLE_GRPCLI := cGRPCLI // Dimensão Grupo de Cliente

			// Dimensão Período
			(cAlias)->HLE_DTEMIS := SE1->E1_EMISSAO 
			(cAlias)->HLE_DATA 	 := SE1->E1_VENCREA
				
			// Atributos - Dimensões Degeneradas				
			(cAlias)->HLE_SERDOC := SE1->E1_PREFIXO
			(cAlias)->HLE_NUMDOC := SE1->E1_NUM
			(cAlias)->HLE_PARCEL := SE1->E1_PARCELA

			// Indicadores	
			If cPaisLoc == "MEX"
				//=================================================================================
				// Tratamento necessário para o México para que o valor do indicador Valor Faturado
				// seja o valor líquido do título.
				//=================================================================================
				If Ascan( aCRNeg, {|x| Alltrim(x) == Alltrim(SE1->E1_TIPO)} ) > 0  
					(cAlias)->HLE_VFATUR := (BIXConvValor(SE1->E1_VALOR, SE1->E1_MOEDA,cMoeda,SE1->E1_VENCREA, nTxMoeda) * (-1))
					(cAlias)->HLE_VVECTO := (BIXConvValor(SE1->E1_SALDO,SE1->E1_MOEDA,cMoeda,SE1->E1_VENCREA, nTxMoeda) * (-1))
				Else
					(cAlias)->HLE_VFATUR := BIXConvValor(SE1->E1_VALOR,SE1->E1_MOEDA,cMoeda,SE1->E1_VENCREA, nTxMoeda)
					(cAlias)->HLE_VVECTO := BIXConvValor(SE1->E1_SALDO,SE1->E1_MOEDA,cMoeda,SE1->E1_VENCREA, nTxMoeda)
				EndIf
			Else
				If ( ( Ascan ( aAbatim, {|x| Alltrim(x) == Alltrim(SE1->E1_TIPO)} ) > 0 ) .Or. ;
					( Ascan ( aRecant, {|x| Alltrim(x) == Alltrim(SE1->E1_TIPO)} ) > 0 ) .Or. ;
					( Ascan( aCRNeg, {|x| Alltrim(x) == Alltrim(SE1->E1_TIPO)} ) > 0 ) ) 
						(cAlias)->HLE_VFATUR := (BIXConvValor(SE1->E1_VALOR,SE1->E1_MOEDA,cMoeda,SE1->E1_VENCREA, nTxMoeda) * (-1))
						(cAlias)->HLE_VVECTO := (BIXConvValor(SE1->E1_SALDO,SE1->E1_MOEDA,cMoeda,SE1->E1_VENCREA, nTxMoeda) * (-1))
				Else
					(cAlias)->HLE_VFATUR := BIXConvValor(SE1->E1_VALOR,SE1->E1_MOEDA,cMoeda,SE1->E1_VENCREA, nTxMoeda)
					(cAlias)->HLE_VVECTO := BIXConvValor(SE1->E1_SALDO,SE1->E1_MOEDA,cMoeda,SE1->E1_VENCREA, nTxMoeda)
				EndIf	
			EndIf
			
			(cAlias)->HLE_VSUBVC := NUM_EMPTY
			(cAlias)->HLE_PRZVCT := BIXVldValor(SE1->E1_VENCREA, SE1->E1_EMISSAO, 3) // Opção 3 para operações com Data
		Next nInd
		SE1->( dbSkip() )
	EndDo
	
	SE1->( DBClearFilter() )

 	//-------------------------------------------------------------------
	// Mata as variáveis do tipo array para diminuir o consumo de memória 
	//-------------------------------------------------------------------  		  
	aSize(aVldHLE, 0)
	aSize(aVldSA1, 0)
	aSize(aVldReg, 0)
	aSize(aMoedas, 0)
	aSize(aAbatim, 0)
	aSize(aRecant, 0)
	aSize(aCRNeg, 0)
	aVldHLE := Nil
	aVldSA1 := Nil
	aVldReg	:= Nil
	aMoedas	:= Nil
	aRecant := Nil
	aRecant	:= Nil
	aCRNeg	:= Nil
Return
