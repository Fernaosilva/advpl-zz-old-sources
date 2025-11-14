#include "BIXDefs.ch" 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPagPag
Extrator para a tabela fato Contas a Pagar - Pagamento do Projeto Extrator TOTVS B.I.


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
function BIXPagPag(aParam)
	
	// processa a tabela de Contas a Pagar
	BIXPagPag():BIXPagPag(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPagPag
Classe do extrator para a tabela fato Contas a Pagar - Pagamento do Projeto Extrator TOTVS B.I.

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
Class BIXPagPag from BIXProcess
	
	method BIXPagPag() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPagPag
Construtor do extrator para a tabela fato Contas a Pagar - Pagamento do Projeto Extrator TOTVS B.I.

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
method BIXPagPag(aParam) class BIXPagPag
	
	Local aFKs := {}

	aAdd( aFKs, {"HLI_FORNEC"	, "SA2"} )
	aAdd( aFKs, {"HLI_BANCO"	, "SA6"} )
	aAdd( aFKs, {"HLI_ESPDOC"	, "SX5"} )
	aAdd( aFKs, {"HLI_GRPFOR"	, "SX5"} )
	If AliasInDic("CC2")
		aAdd( aFKs, {"HLI_REGIAO", "CC2"} )
	Else
		aAdd( aFKs, {"HLI_REGIAO", "SX5"} )	
	EndIf

	//=======================================================
	// Identifica se os campos do requisito de Movimentações
	// Financeiras podem ser utilizados
	//=======================================================
	If BIXBEFindX3("HLI_CCUSTO")
		aAdd( aFKs, {"HLI_CCUSTO"	, "CTT"} )
		aAdd( aFKs, {"HLI_NATFIN"	, "SED"} )	
	Endif
	aAdd( aFKs, {"HLI_MODALI"	, LK_EMPTY} )

	::BIXProcess(aParam, aFKs, "HLI")

return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   10/11/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPagPag
	Local aVldHLI   	:= {}
	Local aVldSA2   	:= {}
	Local aVldReg		:= {}
	Local aMotBx		:= {}	
	Local aMoedas		:= BIXGetMxF(::cTabStage)
	Local prevAlias 	:= GetArea()
	Local cMoeda	 	:= ""
	Local cMsg      	:= ""
	Local cSE5Filter	:= ""
	Local nInd      	:= 1 
	Local nTxMoeda	:= 0
	Local lTxMoeda 	:= LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.
	Local nVlMoed1	 := 0
	Local nVlDesc1	 := 0
	Local nVlJur1    := 0
	
	//Array contendo as informações do Motivo da Baixa (E5_MOTBX)
	aAdd(aMotBx, "DSD")
	aAdd(aMotBx, "FAT")
	aAdd(aMotBx, "LIQ")
	aAdd(aMotBx, "AGL") 
	 
	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldHLI, { "SX5" , 1 , {"'05'", "SE5->E5_TIPO"}, "HJG" , {"HLI_ESPDOC"}, .T. } ) // Dimensão Especie do Documento
	aAdd(aVldHLI, { "SA6" , 1 , {"SE5->E5_BANCO", "SE5->E5_AGENCIA", "SE5->E5_CONTA"} , "HG4" , {"A6_COD", "A6_AGENCIA", "A6_NUMCON"} , .T. } ) // Dimensão Portador	
	
	//=======================================================
	// Identifica se os campos do requisito de Movimentações
	// Financeiras podem ser utilizados
	//=======================================================
	If BIXBEFindX3("HLI_CCUSTO") 
		aAdd(aVldHLI, { "CTT" , 1 , {"SE5->E5_CCUSTO"}	, "HJ5" , {"CTT_CUSTO"} , .T. } ) // Dimensão Centro de Custo
		aAdd(aVldHLI, { "SED" , 1 , {"SE5->E5_NATUREZ"}	, "HYE" , {"ED_CODIGO"} , .T. } ) // Dimensão Natureza Financeira
	EndIf
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA2)
	aAdd(aVldSA2, { "SA2" , 1 , {"SE2->E2_FORNECE", "SE2->E2_LOJA"} , "HKJ" , {"A2_COD", "A2_LOJA"} , .T. } ) // Dimensão Fornecedor
	aAdd(aVldSA2, { "SX5" , 1 , {"'Y7'", "SA2->A2_GRUPO"}, "HGE" , {"HLI_GRPFOR"}, .T. } ) // Dimensão Grupo de Fornecedor					

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegGeo, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------
	aAdd(aVldReg, { "SX5", 1, {"'12'", "SA2->A2_EST"}, "HJB", {"HLI_REGIAO"}, .T. } ) // Dimensão Regiao

	chkfile("SE2")	
	SE2->( dbSetOrder(1) ) // Filial + prefixo + num + parcela + ...

	chkfile("SA2")
	SA2->( dbSetOrder(1) ) // Filial + cod + loja	

	chkfile("SE5")
	cSE5Filter := "SE5->E5_FILIAL == xFilial('SE5') .And. "
	cSE5Filter += "DtoS(SE5->E5_DATA) >= '" + cDataDe + "' .And. "
	cSE5Filter += "DtoS(SE5->E5_DATA) <= '" + cDataAte + "' "
	SE5->( DBSetFilter ( {|| &(cSE5Filter) }, cSE5Filter ) )
	SE5->( dbSetOrder(1) ) // Filial + dtos(data) + ...
	SE5->( dbGoTop() ) // Posiciona no primeiro registro filtrado
	
	While SE5->(! Eof() )
		//Verifica se eh recebimento | Verifica se baixa foi cancelada
		If AllTrim(SE5->E5_RECPAG) == 'R' .Or. ;
			TemBxCanc(SE5->(E5_PREFIXO + E5_NUMERO + E5_PARCELA + E5_TIPO + E5_CLIFOR + E5_LOJA + E5_SEQ)) .Or. ;
			AllTrim(SE5->E5_SITUACA) == 'C' .Or. ;
			!(AllTrim(SE5->E5_TIPODOC) $ "VL/BA")
				SE5->( dbSkip())
				Loop
		EndIf
		
		If SE2->( dbSeek(xFilial("SE2") + SE5->E5_PREFIXO + SE5->E5_NUMERO + SE5->E5_PARCELA + SE5->E5_TIPO + SE5->E5_CLIFOR + SE5->E5_LOJA) ) 
			aVldReg[1][6] := .T.
			nTxMoeda := 0
			nVlMoed1 := 0
			nVlDesc1 := 0
			nVlJur1  := 0

			//-------------------------------------------------------------------
			// No Mercado internacional, as tabelas SC5, SC7, SF1, SF2, SE1, 
			// SE5 e SE2 utilizam o campo ??_TXMOEDA (TAXA NEGOCIADA) que define
			// a taxa usada para a operação, caso seja ZERO deve ser considerada 
			// a cotação da moeda para o dia.
			//-------------------------------------------------------------------				
			If cPaisLoc != "BRA" .Or. lTXMoeda
				nTxMoeda := SE5->E5_TXMOEDA
			Endif
			
			//-------------------------------------------------------------------
			// Verifica a integridade referencial das dimensões.  
			//------------------------------------------------------------------- 
			If BIXVldIntegridade( cAlias, @aVldSA2, "SA2", xFilial("SA2") + SE2->E2_FORNECE + SE2->E2_LOJA )
				//-------------------------------------------------------------------
				// Valida o relacionamento com a região geográfica.  
				//-------------------------------------------------------------------
				aVldReg := BIXVldRegGeo( 'SA2', 'HLI', SA2->A2_EST, SA2->A2_COD_MUN, SA2->A2_PAIS )
				BIXVldIntegridade( cAlias, @aVldReg )
			Else
				aVldReg[1][6] := .F.
			EndIf
			BIXVldIntegridade( cAlias, @aVldHLI )

			// Converte os valores do título sempre para a moeda 1 para assegurar o valor correto
			// quando os valores de E5_VALOR e E5_VLMOED2 são iguais e a moeda for diferente da padrão
			nVlMoed1 := xMoeda(SE5->E5_VALOR, val(SE5->E5_MOEDA), 1, SE5->E5_DATA, nTxMoeda )
			nVlDesc1 := xMoeda(SE5->E5_VLDESCO, Val(SE5->E5_MOEDA), 1, SE5->E5_DATA, nTxMoeda)
			nVlJur1  := xMoeda(SE5->E5_VLJUROS, Val(SE5->E5_MOEDA), 1, SE5->E5_DATA, nTxMoeda)		

			For nInd := 1 To Len(aMoedas)
				cMoeda := aMoedas[nInd][1]

				(cAlias)->( dbAppend() )
	
				BIXGravaLookUp(cAlias, aVldSA2) // Grava Lookup da dependência do SA2
				BIXGravaLookUp(cAlias, aVldHLI) // Grava Lookup da fato				
				BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
				
				// Dimensão Moeda
				(cAlias)->HLI_MOEDA  := aMoedas[nInd][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado
	
				// Dimensão Período
				(cAlias)->HLI_DTVENC := SE2->E2_VENCREA
				(cAlias)->HLI_DTEMIS := SE2->E2_EMISSAO
				(cAlias)->HLI_DATA 	 := SE5->E5_DATA
	                         
				// Atributos - Dimensão Degenerada
				(cAlias)->HLI_SERDOC := SE2->E2_PREFIXO
				(cAlias)->HLI_NUMDOC := SE2->E2_NUM
				(cAlias)->HLI_PARCEL := SE2->E2_PARCELA
		
				// Indicadores
				(cAlias)->HLI_VDESCR := BIXConvValor( nVlDesc1, 1, cMoeda, SE5->E5_DATA, nTxMoeda)
				(cAlias)->HLI_VJUPAG := BIXConvValor( nVlJur1, 1, cMoeda, SE5->E5_DATA, nTxMoeda)		
				(cAlias)->HLI_SEQPAG := SE5->E5_SEQ
				(cAlias)->HLI_PRZPAG := BIXVldValor(SE2->E2_BAIXA, SE2->E2_EMISSAO, 3) // Opção 3 para operações com Data
				
				If (Ascan(aMotBx, AllTrim(SE5->E5_MOTBX))) != 0
					(cAlias)->HLI_VSUBPG := BIXConvValor( nVlMoed1, 1, cMoeda, SE5->E5_DATA, nTxMoeda)

					(cAlias)->HLI_VPAGO 	:= NUM_EMPTY
				Else
					(cAlias)->HLI_VSUBPG := NUM_EMPTY
					(cAlias)->HLI_VPAGO  := BIXConvValor( nVlMoed1, 1, cMoeda, SE5->E5_DATA, nTxMoeda)
				EndIf
			Next nInd
		EndIf
		SE5->( dbSkip() )
	EndDo 

	SE5->( DBClearFilter() )

 	//-------------------------------------------------------------------
	// Mata as variáveis do tipo array para diminuir o consumo de memória 
	//-------------------------------------------------------------------  		  
	aSize(aVldHLI, 0)
	aSize(aVldSA2, 0)
	aSize(aVldReg, 0)
	aSize(aMotBx, 0)
	aSize(aMoedas, 0)
	aVldHLI := Nil
	aVldSA2 := Nil
	aVldReg	:= Nil
	aMotBx	:= Nil	
	aMoedas	:= Nil

	RestArea(prevAlias)
Return
