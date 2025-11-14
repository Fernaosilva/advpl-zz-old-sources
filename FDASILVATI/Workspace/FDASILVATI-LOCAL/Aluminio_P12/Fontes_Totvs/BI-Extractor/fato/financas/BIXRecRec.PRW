#include "BIXDefs.ch" 

Static lHLJNatFin	:= BIXFindSX3("HLJ_NATFIN")	

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRecRec
Extrator para a tabela fato Contas a Receber - Recebimento do Projeto Extrator TOTVS B.I.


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
function BIXRecRec(aParam)
	
	// processa a tabela de Contas a Receber
	BIXRecRec():BIXRecRec(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRecRec
Classe do extrator para a tabela fato Contas a Receber - Recebimento do Projeto Extrator TOTVS B.I.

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
Class BIXRecRec from BIXProcess
	
	method BIXRecRec() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRecRec
Construtor do extrator para a tabela fato Contas a Receber - Recebimento do Projeto Extrator TOTVS B.I.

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
method BIXRecRec(aParam) class BIXRecRec
	Local aFKs := {}
   
	aAdd( aFKs, {"HLJ_REPRES" , "SA3"} )
	aAdd( aFKs, {"HLJ_BANCO"  , "SA6"} )
	aAdd( aFKs, {"HLJ_CLIENT" , "SA1"} )
	If AliasInDic("CC2")
		aAdd( aFKs, {"HLJ_REGIAO", "CC2"} )
	EndIf
	IF lHLJNatFin
		aAdd( aFKs, {"HLJ_NATFIN", "SED"} )
	EndIf
	::BIXProcess(aParam, aFKs, "HLJ")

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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXRecRec
	Local aVldHLJ		:= {}
	Local aVldSA1		:= {}
	Local aVldReg		:= {}
	Local aMotBx		:= {}	
	Local aMoedas		:= BIXGetMoeFato(::cTabStage)
	Local cMoeda		:= ""
	Local cMsg      	:= ""
	Local cSE5Filter	:= ""
	Local prevAlias 	:= GetArea()
	Local nInd      	:= 1 
	Local cGRPCLI   	:= LK_EMPTY
	Local nTxMoeda	:= 0
	Local lTxMoeda 	:= LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.
	Local cMotivo		:= SuperGetMv ("MV_PLMOTBC", , "")
	Local nVlMoed1	:= 0
	Local nVlDesc1  := 0
	Local nVlJur1	:= 0 
	
	//Array contendo as informações do Motivo da Baixa (E5_MOTBX)
	aAdd(aMotBx, "DSD")
	aAdd(aMotBx, "FAT")
	aAdd(aMotBx, "LIQ")
	aAdd(aMotBx, "AGL")

	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldHLJ, { "SX5" , 1 , {"'07'", "SE1->E1_SITUACA"}         , ID_MSGMODLD , {"HLJ_MODALI"}        , .T. } ) // Dimensão Modalidade
	aAdd(aVldHLJ, { "SX5" , 1 , {"'05'", "SE5->E5_TIPO"}            , ID_MSGESPDC , {"HLJ_ESPDOC"}        , .T. } ) // Dimensão Especie do Documento
	aAdd(aVldHLJ, { "SA3" , 1 , {"SE1->E1_VEND1"}                   , ID_MSGREPRE , {"A3_COD"}            , .T. } ) // Dimensão Representante
	aAdd(aVldHLJ, { "SA6" , 1 , {"SE5->E5_BANCO", "SE5->E5_AGENCIA", "SE5->E5_CONTA"} , ID_MSGPORTD , {"A6_COD", "A6_AGENCIA", "A6_NUMCON"} , .T. } ) // Dimensão Portador
	IF lHLJNatFin
		aAdd(aVldHLJ, { "SED" , 1 , {"SE5->E5_NATUREZ"} 		, ID_MSGNATFIN , {"ED_CODIGO"} , .T. } ) // Dimensão Natureza Financeira
	EndIf
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSA1, { "SA1" , 1 , {"SE1->E1_CLIENTE", "SE1->E1_LOJA"} , ID_MSGCLIEN , {"A1_COD", "A1_LOJA"} , .T. } ) // Dimensão Cliente

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'", "SA1->A1_EST"}, ID_MSGREGEO, {"HLJ_REGIAO"}, .T. } ) // Dimensão Regiao
	
	chkfile("SE1")
	SE1->( dbSetOrder(1) ) // Filial + prefixo + num + parcela + ...

	chkfile("SA1")
	SA1->( dbSetOrder(1) ) // Filial + cod + loja

	chkfile("SE5")
	cSE5Filter := "SE5->E5_FILIAL == xFilial('SE5') .And. "
	cSE5Filter += "DtoS(SE5->E5_DATA) >= '" + cDataDe + "' .And. "
	cSE5Filter += "DtoS(SE5->E5_DATA) <= '" + cDataAte + "' .And. "
	cSE5Filter += "SE5->E5_MOTBX != '" + cMotivo + "'"
	
	SE5->( dbSetFilter( {|| &(cSE5Filter) }, cSE5Filter ) )
	SE5->( dbSetOrder(1) ) // Filial + dtos(data) + ...
	SE5->( dbGoTop() )
	
	//SE5->( dbSeek(xFilial("SE5") + cDataDe, .T. ) )	// Posiciona no primeiro registro com data maior ou igual à data inicial
    
	BIXLogMsgRej("BIXRecRec", GetMsg(ID_MSGINIEXTR) + " SE5." + CRLF) 
	
	While SE5->(! eof() )			

		//Verifica se é pagamento | Se baixa foi cancelada | Se o documento é do tipo Baixas ou Movimentação bancária.
		If AllTrim(SE5->E5_RECPAG) == 'P' .Or. ;
			TemBxCanc(SE5->(E5_PREFIXO + E5_NUMERO + E5_PARCELA + E5_TIPO + E5_CLIFOR + E5_LOJA + E5_SEQ)) .Or.;
			!(AllTrim(SE5->E5_TIPODOC) $ "VL/BA")  
			
				SE5->(dbSkip())
				Loop
		EndIf

		If SE1->( dbSeek(xFilial("SE1") + SE5->E5_PREFIXO + SE5->E5_NUMERO + SE5->E5_PARCELA + SE5->E5_TIPO ) )
			// Mensagem para LOG inicial de registro rejeitado
			cMsg := GetMsg(ID_MSGANMOB) + SE5->E5_DOCUMEN + " Recno: " + AllTrim(Str(SE5->(Recno())))
			
	      	cGRPCLI	:= LK_EMPTY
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
			If cPaisLoc != "BRA" .Or. lTxMoeda
				nTxMoeda := SE5->E5_TXMOEDA
			EndIf    
							
			// Valida as dependencias caso encontre o registro principal, senão seta False (Cliente - SA1)			
			If ( BIXVldIntegridade( cAlias, @aVldSA1, "SA1", xFilial("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA ) )
				cGRPCLI := BIXVldCbx( SA1->A1_TIPO, "A1_TIPO" )
	
				//-------------------------------------------------------------------
				// Valida o relacionamento com a região geográfica.  
				//-------------------------------------------------------------------
				aVldReg := BIXVldRegiao( 'SA1', 'HLJ', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
				BIXVldIntegridade(cAlias, aVldReg)
			Else
				aVldReg[1][6] := .F.
			EndIf

			// Valida os demais Lookups da fato
			BIXVldIntegridade(cAlias, aVldHLJ)
		
			// Cria/gera as informações no arquivo de Log
			BIXCriaLog({aVldSA1, aVldReg, aVldHLJ} , cMsg)			

			// Converte os valores do título sempre para a moeda 1 para assegurar o valor correto
			// quando os valores de E5_VALOR e E5_VLMOED2 são iguais e a moeda for diferente da padrão
			nVlMoed1 := xMoeda( SE5->E5_VALOR, Val(SE5->E5_MOEDA), 1, SE5->E5_DATA, nTxMoeda )
			nVlDesc1 := xMoeda( SE5->E5_VLDESCO, Val(SE5->E5_MOEDA), 1, SE5->E5_DATA, nTxMoeda)
			nVlJur1  := xMoeda( SE5->E5_VLJUROS, Val(SE5->E5_MOEDA), 1, SE5->E5_DATA, nTxMoeda)

			For nInd := 1 To Len(aMoedas)
				cMoeda := aMoedas[nInd]

				(cAlias)->( dbAppend() )
				
				BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência do SA1
				BIXGravaLookUp(cAlias, aVldHLJ) // Grava Lookup da fato				
				BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
				
				// Dimensão Moeda
				(cAlias)->HLJ_MOEDA  := cMoeda
				(cAlias)->HLJ_GRPCLI := cGRPCLI // Dimensão Grupo de Cliente

				// Dimensão Período
				(cAlias)->HLJ_DTVENC := SE1->E1_VENCREA
				(cAlias)->HLJ_DTEMIS := SE1->E1_EMISSAO
				(cAlias)->HLJ_DATA 	 := SE5->E5_DATA

				// Atributos - Dimensão Degenerada	
				(cAlias)->HLJ_SERDOC := SE1->E1_PREFIXO
				(cAlias)->HLJ_NUMDOC := SE1->E1_NUM
				(cAlias)->HLJ_PARCEL := SE1->E1_PARCELA
	
				// Indicadores
				(cAlias)->HLJ_VDESCC := BIXConvMoeda( nVlDesc1, 1, cMoeda, SE5->E5_DATA, nTxMoeda)
				(cAlias)->HLJ_VJUREC := BIXConvMoeda( nVlJur1, 1, cMoeda, SE5->E5_DATA, nTxMoeda)
				(cAlias)->HLJ_SEQREC := SE5->E5_SEQ
				(cAlias)->HLJ_PRZREC := BIXVldValor(SE1->E1_BAIXA, SE1->E1_EMISSAO, 3) // Opção 3 para operações com Data
				
				If (Ascan(aMotBx,AllTrim(SE5->E5_MOTBX))) != 0
					(cAlias)->HLJ_VSUBRC := BIXConvMoeda( nVlMoed1, 1, cMoeda, SE5->E5_DATA, nTxMoeda )
					(cAlias)->HLJ_VRCBDO 	:= NUM_EMPTY
				Else
					(cAlias)->HLJ_VSUBRC := NUM_EMPTY 
					(cAlias)->HLJ_VRCBDO := BIXConvMoeda( nVlMoed1, 1, cMoeda, SE5->E5_DATA, nTxMoeda )
				EndIf
			Next nInd
		EndIf
		SE5->( dbSkip() )
	EndDo

	BIXLogMsgRej("BIXRecRec", GetMsg( ID_MSGFINET) + " SE5.")
	SE5->( DBClearFilter() )

 	//-------------------------------------------------------------------
	// Mata as variáveis do tipo array para diminuir o consumo de memória 
	//-------------------------------------------------------------------  		  
	aSize(aVldHLJ, 0)
	aSize(aVldSA1, 0)
	aSize(aVldReg, 0)
	aSize(aMotBx, 0)	
	aSize(aMoedas, 0)
	aVldHLJ	:= Nil
	aVldSA1	:= Nil
	aVldReg	:= Nil
	aMotBx	:= Nil	
	aMoedas	:= Nil


	RestArea(prevAlias)

Return
