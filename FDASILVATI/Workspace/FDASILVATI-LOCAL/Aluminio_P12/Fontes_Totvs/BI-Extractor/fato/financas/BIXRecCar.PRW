#include "BIXDefs.ch" 

Static lHLLNatFin	:= BIXFindSX3("HLL_NATFIN")	

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRecCar
Extrator para a tabela fato Contas a Receber - Carteira do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P11 
@since   03/11/2010
@param aParam parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate

/*/
//-------------------------------------------------------------------             
function BIXRecCar(aParam)
	
	// processa a tabela de Contas a Receber
	BIXRecCar():BIXRecCar(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRecCar
Classe do extrator para a tabela fato Contas a Receber - Carteira do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   03/11/2010
@param aParam parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXRecCar from BIXProcess
	
	method BIXRecCar() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRecCar
Construtor do extrator para a tabela fato Contas a Receber - Carteira do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   03/11/2010
@param aParam parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXRecCar(aParam) class BIXRecCar
	Local aFKs := {}
   
	aAdd( aFKs, {"HLL_REPRES"	, "SA3"} )
	aAdd( aFKs, {"HLL_BANCO"	, "SA6"} )
	aAdd( aFKs, {"HLL_CLIENT"	, "SA1"} )
	If AliasInDic("CC2")
		aAdd( aFKs, {"HLL_REGIAO", "CC2"} )
	EndIf
	If lHLLNatFin
		aAdd( aFKs, {"HLL_NATFIN", "SED"} )
	EndIf

	::BIXProcess(aParam, aFKs, "HLL")

return



//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   08/11/2010
@param cAlias Alias usado para abrir o cursor
@param cDataDe data de pesquisa no Protheus
@param cDataAte data de pesquisa no Protheus
@param aStruct estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXRecCar
	Local aVldHLL    := {}
	Local aVldSA1    := {}
	Local aVldReg	 := {}
	Local aMoedas	 := BIXGetMoeFato(::cTabStage)
	Local prevAlias  := GetArea()
	Local cMoeda	 := ""     
	Local cMsg       := ""
	Local cSE1Filter := ""	
	Local nInd       := 1 
	Local cGRPCLI    := LK_EMPTY
	Local nTxMoeda	 := 0
	Local lTxMoeda := LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.
	Local aRecant	:= StrTokArr( MVRECANT, "|")
	Local aCRNeg	:= StrTokArr( MV_CRNEG, "|")
	
	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldHLL, { "SX5" , 1 , {"'07'", "SE1->E1_SITUACA"}         , ID_MSGMODLD , {"HLL_MODALI"}      , .T. } ) // Dimensão Modalidade
	aAdd(aVldHLL, { "SX5" , 1 , {"'05'", "SE1->E1_TIPO"}            , ID_MSGESPDC , {"HLL_ESPDOC"}      , .T. } ) // Dimensão Especie do Documento
	aAdd(aVldHLL, { "SA3" , 1 , {"SE1->E1_VEND1"}                   , ID_MSGREPRE , {"A3_COD"}          , .T. } ) // Dimensão Representante
	aAdd(aVldHLL, { "SA6" , 1 , {"SE1->E1_PORTADO"} 				, ID_MSGPORTD , {"A6_COD"} 			, .T. } ) // Dimensão Portador	
	If lHLLNatFin
		aAdd(aVldHLL, { "SED" , 1 , {"SE1->E1_NATUREZ"} 		, ID_MSGNATFIN , {"ED_CODIGO"} , .T. } ) // Dimensão Natureza Financeira
	EndIf
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSA1, { "SA1" , 1 , {"SE1->E1_CLIENTE", "SE1->E1_LOJA"} , ID_MSGCLIEN , {"A1_COD", "A1_LOJA"} , .T. } ) // Dimensão Cliente

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'", "SA1->A1_EST"}, ID_MSGREGEO, {"HLL_REGIAO"}, .T. } ) // Dimensão Regiao
	
	chkfile("SA1")
	SA1->( dbSetOrder(1) ) // Filial + cod + loja

	chkfile("SE1")
	cSE1Filter := "SE1->E1_FILIAL == xFilial('SE1') .And. SE1->E1_SALDO > 0 " 
	SE1->( DBSetFilter ( {|| &(cSE1Filter) }, cSE1Filter ) ) // Filtrar apenas títulos em carteira
	SE1->( dbSetOrder(1) ) // Filial + ...
	SE1->( dbGoTop() )

	//SE1->( dbSeek(xFilial("SE1")) )	// Posiciona no primeiro registro com data maior ou igual à data inicial
    
	BIXLogMsgRej("BIXRecCar", GetMsg(ID_MSGINIEXTR) + " SE1." + CRLF) 
	
	While SE1->(! Eof() )		 
		
		// Mensagem para LOG inicial de registro rejeitado
		cMsg := GetMsg (ID_MSGANCTR) + SE1->E1_NUM + " Recno: " + AllTrim(Str(SE1->(Recno())))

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
		
		// Valida as dependencias caso encontre o registro principal, senão seta False (Cliente - SA1)
		If ( BIXVldIntegridade( cAlias, @aVldSA1, "SA1", xFilial("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA ) )
			cGRPCLI := BIXVldCbx( SA1->A1_TIPO, "A1_TIPO" )

			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegiao( 'SA1', 'HLL', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
			BIXVldIntegridade(cAlias, @aVldReg)
		Else
			aVldReg[1][6] := .F.	
		EndIf		

		// Valida os demais Lookups da fato
		BIXVldIntegridade(cAlias, @aVldHLL)
		
		// Cria/gera as informações no arquivo de Log
		BIXCriaLog({aVldSA1, aVldReg, aVldHLL} , cMsg)		
		
		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd]
	
			(cAlias)->( dbAppend() )

			BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência do SA2
			BIXGravaLookUp(cAlias, aVldHLL) // Grava Lookup da fato	
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
	        
			// Dimensão Moeda
			(cAlias)->HLL_MOEDA  := cMoeda
			(cAlias)->HLL_GRPCLI := cGRPCLI

			// Dimensão Período
			(cAlias)->HLL_DTEMIS := SE1->E1_EMISSAO
			(cAlias)->HLL_DTVENC := SE1->E1_VENCREA

			// Atributos - Dimensão Degeneradas	
			(cAlias)->HLL_SERDOC := SE1->E1_PREFIXO
			(cAlias)->HLL_NUMDOC := SE1->E1_NUM
			(cAlias)->HLL_PARCEL := SE1->E1_PARCELA
	
			// Indicadores
			If cPaisLoc == "MEX"
				//=================================================================================
				// Tratamento necessário para o México para que o valor do indicador Valor a Receber
				// seja o valor líquido do título.
				//=================================================================================
				If Ascan( aCRNeg, {|x| Alltrim(x) == Alltrim(SE1->E1_TIPO)} ) > 0  
					(cAlias)->HLL_VRECEB := (BIXConvMoeda(SE1->E1_SALDO, SE1->E1_MOEDA,cMoeda,SE1->E1_VENCREA, nTxMoeda) * (-1))
				Else
					(cAlias)->HLL_VRECEB := BIXConvMoeda(SE1->E1_SALDO,SE1->E1_MOEDA,cMoeda,SE1->E1_VENCREA, nTxMoeda)
				EndIf
			Else
				If ( (Alltrim(SE1->E1_TIPO) + "|" $ MVABATIM) .Or. ( Ascan ( aRecant, {|x| Alltrim(x) == Alltrim(SE1->E1_TIPO)} ) > 0 ) .Or. ( Ascan( aCRNeg, {|x| Alltrim(x) == Alltrim(SE1->E1_TIPO)} ) > 0 ) ) 
					(cAlias)->HLL_VRECEB := (BIXConvMoeda(SE1->E1_SALDO,SE1->E1_MOEDA,cMoeda,SE1->E1_VENCREA, nTxMoeda) * (-1))
				Else
					(cAlias)->HLL_VRECEB := BIXConvMoeda(SE1->E1_SALDO,SE1->E1_MOEDA,cMoeda,SE1->E1_VENCREA, nTxMoeda)
				EndIf
			EndIf
			(cAlias)->HLL_VSUBCT := NUM_EMPTY
			(cAlias)->HLL_PRZREC := BIXVldValor(SE1->E1_VENCREA, SE1->E1_EMISSAO, 3) // Opção 3 para operações com Data
        Next nInd
		SE1->( dbSkip() ) 
	EndDo

	BIXLogMsgRej("BIXRecCar", GetMsg( ID_MSGFINET) + " SE1.")
	SE1->( DBClearFilter() )
	
 	//-------------------------------------------------------------------
	// Mata as variáveis do tipo array para diminuir o consumo de memória 
	//-------------------------------------------------------------------  		  
	aSize(aVldHLL, 0)
	aSize(aVldSA1, 0)
	aSize(aVldReg, 0)
	aSize(aMoedas, 0)
	aSize(aRecant, 0)
	aSize(aCRNeg, 0)
	aVldHLL  := Nil
	aVldSA1  := Nil
	aVldReg	 := Nil
	aMoedas	 := Nil
	aRecant	:= Nil
	aCRNeg	:= Nil

	RestArea(prevAlias)

Return