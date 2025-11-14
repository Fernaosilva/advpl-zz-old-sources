#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCartProducao
Extrator para a tabela fato Produção - Carteira Extrator TOTVS B.I.


@author  BI TEAM
@version P11 
@since   23/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate

/*/
//-------------------------------------------------------------------
function BIXCartProducao(aParam)
		
	// processa a tabela de Custo por Item
	BIXCartProducao():BIXCartProducao(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCartProducao
Classe do extrator para a tabela fato Produção - Carteira Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   23/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXCartProducao from BIXProcess
	
	method BIXCartProducao() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCartProducao
Construtor do extrator para a tabela fato Produção - Carteira Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   23/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXCartProducao(aParam) class BIXCartProducao
	Local aFKs := {}
	
	aAdd( aFKs, {"HLY_GRPEST"	, "SBM"})
	aAdd( aFKs, {"HLY_ITEM"		, "SB1"})
	aAdd( aFKs, {"HLY_CLIENT"	, "SA1"})
	aAdd( aFKs, {"HLY_FAMCOM"	, "ACU"})
	If AliasInDic("CC2")
		aAdd( aFKs, {"HLY_REGIAO", "CC2"} )
	EndIf
	aAdd( aFKs, {"HLY_LINHAP"	, LK_EMPTY})
	aAdd( aFKs, {"HLY_PLANEJ"	, LK_EMPTY})
	aAdd( aFKs, {"HLY_REFER"	, LK_EMPTY})	  

	::BIXProcess(aParam, aFKs, "HLY")
	
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   23/09/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCartProducao
	Local aVldHLY   := {}
	Local aVldACV   := {}
	Local aVldSA1   := {}
	Local aVldSB1   := {}
	Local aVldReg	 := {}
	Local prevAlias := GetArea()
	Local aMoedas   := BIXGetMoeFato(::cTabStage)
	Local cMoeda    := ""
	Local cMsg      := ""
	Local nMoeda    := 1  
	Local cGRPCLI   := LK_EMPTY

	Private cAliasTRB := GetNextAlias()   	

	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldHLY, { "SB2" , 2 , {"(cAliasTRB)->C2_LOCAL"}                     , ID_MSGDEPOS , {"HLY_DEPOSI"}       , .T. } ) // Dimensão Depósito
	
	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}                   , ID_MSGFAMCO , {"ACU_COD"}          , .T. } ) // Dimensão Familia Comercial	

	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSA1, { "SA1" , 1 , {"SC5->C5_CLIENTE","SC5->C5_LOJACLI"} , ID_MSGCLIEN , {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente

	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"(cAliasTRB)->C2_PRODUTO"}                   , ID_MSGITEM  , {"B1_COD"}           , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","(cAliasTRB)->B1_TIPO"}               , ID_MSGFAMMA , {"HLY_FAMMAT"}       , .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"(cAliasTRB)->B1_GRUPO"}                     , ID_MSGGRUES , {"BM_GRUPO"}         , .T. } ) // Dimensão Grupo de Estoque

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'","SA1->A1_EST"}, ID_MSGREGEO, {"HLY_REGIAO"}, .T. } ) // Dimensão Região		

	DbSelectArea("SB1")	
	SB1->( dbSetOrder(1) ) // Filial + B1_COD

	DbSelectArea("SC5")	
	SC5->( dbSetOrder(1) ) // Filial + C5_NUM

	DbSelectArea("SA1")	
	SA1->( dbSetOrder(1) ) // Filial + A2_COD + A2_LOJA

	DbSelectArea("ACV")
	ACV->( dbSetOrder(5) ) // Filial + ACV_CODPRO + ACV_CATEGO

	DbSelectArea("SG1")
	SG1->( dbSetOrder(1) ) // Filial + G1_COD + G1_COMP + G1_TRT 
	
	DbSelectArea("SD4")
	SD4->( dbSetOrder(2) )

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária.
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cAliasTRB, cDataDe, cDataAte )
	  
	BIXLogMsgRej("BIXCartProducao", GetMsg(ID_MSGINIEXTR) + " SC2." + CRLF) 
	
	While (cAliasTRB)->(! Eof() )
	
		cC2OP := (cAliasTRB)->( C2_NUM + C2_ITEM + C2_SEQUEN + C2_ITEMGRD )
		
		cMsg  := GetMsg(ID_MSGAORPR) + cC2OP + " Recno: " + AllTrim(Str((cAliasTRB)->ID)) // Mensagem para LOG inicial de registro rejeitado

		cGRPCLI	:= LK_EMPTY
		aVldReg[1][6] := .T.

  		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------
		BIXVldIntegridade(cAlias, @aVldACV, "ACV", xFilial("ACV") + (cAliasTRB)->C2_PRODUTO )		
	    
		If SC5->( MsSeek(xFilial("SC5") + (cAliasTRB)->C2_PEDIDO ))	 
			If ( BIXVldIntegridade( cAlias, @aVldSA1, "SA1",xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI ) )
				cGRPCLI := BIXVldCbx( SA1->A1_TIPO, "A1_TIPO" )

				//-------------------------------------------------------------------
				// Valida o relacionamento com a região geográfica.  
				//-------------------------------------------------------------------
				aVldReg := BIXVldRegiao( 'SA1', 'HLY', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
				BIXVldIntegridade( cAlias, @aVldReg )
			Else
				aVldReg[1][6] := .F.
			EndIf
		Else
			aVldReg[1][6] := .F.
	    EndIf        

		BIXVldIntegridade( cAlias, @aVldSB1 )

		If aVldSB1[1][6] .AND. !Empty((cAliasTRB)->C2_LOCAL)
			BIXVldIntegridade(cAlias, aVldHLY)
		Else
			AEval(aVldHLY, {|x,i| aVldHLY[i][6] := .F. })
		EndIf  
		
		BIXCriaLog({aVldHLY, aVldACV, aVldSA1, aVldReg, aVldSB1}, cMsg) // Cria/gera as informações no arquivo de Log		
	
		For nMoeda := 1 To Len(aMoedas)
			cMoeda := aMoedas[nMoeda]

			(cAlias)->( dbAppend() )
		
			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência						
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
			
			(cAlias)->HLY_MOEDA  := cMoeda   // Dimensão Moeda
			(cAlias)->HLY_GRPCLI := cGRPCLI  // Dimensão Grupo de Cliente

			// Dimensão Depósito
			If aVldHLY[1][6]
				(cAlias)->HLY_DEPOSI := BIXDoPkOrigem({{"B2_COD", ''},{"B2_LOCAL", (cAliasTRB)->C2_LOCAL}}, "SB2") 
			Else
				(cAlias)->HLY_DEPOSI := BIXDoPkOrigem({{"B2_COD", ''},{"B2_LOCAL", LK_EMPTY}}, "SB2")
			EndIf
			
			// Dimensão Tipo Produção
			If (cAliasTRB)->C2_TPOP == "F" .Or. (cAliasTRB)->C2_TPOP == "P"
				(cAlias)->HLY_TIPPRD := (cAliasTRB)->C2_TPOP
			Else
				(cAlias)->HLY_TIPPRD := LK_EMPTY
			EndIf
		
			//Dimensão Tipo Item
			If SG1->( dbSeek( xFilial("SG1") + (cAliasTRB)->B1_COD) )
				If (cAliasTRB)->B1_TIPO == "MP"
					(cAlias)->HLY_TIPITM := "3" // Matéria Prima
				Else
					(cAlias)->HLY_TIPITM := "2" // Fabricado
				EndIf
			Else
				(cAlias)->HLY_TIPITM := "1" // Comprado
			EndIf

			(cAlias)->HLY_PRIORI := (cAliasTRB)->C2_PRIOR  // Prioridade da Ordem
			(cAlias)->HLY_SEQCIA := (cAliasTRB)->C2_SEQUEN // Sequência da Ordem
			(cAlias)->HLY_PEDIDO := (cAliasTRB)->C2_PEDIDO // Atributo Número do Pedido
            
			// Indicadores
			(cAlias)->HLY_ORDEM  := cC2OP                        // Numero da Ordem
			(cAlias)->HLY_DTEMIS := (cAliasTRB)->C2_EMISSAO              // Data de Emissão da Ordem
			(cAlias)->HLY_DTTERM := (cAliasTRB)->C2_DATPRF               // Data de Término da Ordem
			(cAlias)->HLY_QCARTE := (cAliasTRB)->C2_QUANT - (cAliasTRB)->C2_QUJE // Qtde Carteira
			
			If SD4->( dbSeek( xFilial("SD4") + cC2OP ) )
				While SD4->( !Eof() ) .And. SD4->D4_OP == cC2OP .And. SD4->D4_FILIAL == xFilial("SD4")

					cLocPad  := Posicione("SB1", 1, xFilial("SB1") + SD4->D4_COD, "B1_LOCPAD")
					
					SB2->( dbSetOrder(1) )
					If SB2->( dbSeek( xFilial("SB2") + SD4->D4_COD + cLocPad))
						If IsProdMod(SD4->D4_COD)
							(cAlias)->HLY_VCTMOB += (SD4->D4_QUANT * &("SB2->B2_CM" + cMoeda))

							// Desconsidera valor de mão de obra? ja utilizado no processo
							SD3->( dbSetOrder(1) )
							If SD3->( dbSeek( xFilial("SD3") +  cC2OP) )
								While SD3->( !Eof() ) .And. SD3->D3_OP == cC2OP .And. SD3->D3_FILIAL == xFilial("SD3")
									If !Empty(SD3->D3_IDENT) .And. SD3->D3_COD == SD4->D4_COD
										(cAlias)->HLY_VCTMOB -= &("SD3->D3_CUSTO" + cMoeda)
									EndIf
								
									SD3->(dbSkip()) 
								EndDo
							EndIf

						Else
							(cAlias)->HLY_VCTPRD += (SD4->D4_QUANT * &("SB2->B2_CM" + cMoeda))
						EndIf
					EndIf
					SD4->( dbSkip() )
				EndDo
			EndIf  
			 
			//Mão de Obra do Roteiro
			If !Empty((cAliasTRB)->C2_ROTEIRO)
				cOperPad := (cAliasTRB)->C2_ROTEIRO
			Else
				cOperPad := (cAliasTRB)->B1_OPERPAD
			EndIf
			
			(cAlias)->HLY_VCTMOB += RetCostRoteiro(1, (cAliasTRB)->C2_PRODUTO, If(Empty(cOperPad), "01", cOperPad), cMoeda)[1]

			(cAlias)->HLY_QCTFCM := NUM_EMPTY // Qtde Carteira UN FC
			(cAlias)->HLY_QCTFMT := NUM_EMPTY // Qtde Carteira UN FM
			(cAlias)->HLY_VCTGGF := NUM_EMPTY // Vl Carteira GGF Produção
			(cAlias)->HLY_QCTODP := 1         // Qtde Ordens Produção Carteira
		Next nMoeda
		(cAliasTRB)->( dbSkip() )   
	EndDo

	BIXLogMsgRej("BIXCartProducao", GetMsg(ID_MSGFINET))
	(cAliasTRB)->( DBCloseArea() )
	RestArea(prevAlias)

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
No fluxo principal serão considerados todos os registros da tabela HLZ 
(Carteira Materia Prima) da filial corrente.

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Marcia Junko
@version P11
@since   22/10/2014
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cAliasTRB, cDataDe, cDataAte )
	Local cQuery		:= ""
	Local cBeginDate	:= ""

	//-------------------------------------------------------------------
	// Define a partir de qual período a matéria prima será considerada.  
	//-------------------------------------------------------------------	
	cBeginDate	:= BIXIniDate(cDataDe, PARM_CARTPR)

	cQuery := "SELECT C2_NUM, C2_ITEM, C2_SEQUEN, C2_ITEMGRD, C2_LOCAL, " + ;
			"C2_PRODUTO, C2_PEDIDO, C2_TPOP, C2_PRIOR, C2_EMISSAO, " + ;
			"C2_DATPRF, C2_QUANT, C2_QUJE, C2_ROTEIRO,  SC2.R_E_C_N_O_ ID, " + ; 
			"B1_COD, B1_TIPO, B1_GRUPO, B1_OPERPAD " + ;
			"FROM " + RetSqlName("SC2") + " SC2 " + ;
			"INNER JOIN " + RetSqlName("SB1") + " SB1 " + ;
				"ON B1_FILIAL = '" + xFilial("SB1") + "' " + ;
				"AND B1_COD = C2_PRODUTO " + ;
				"AND SB1.D_E_L_E_T_ = ' ' " + ;
			"WHERE C2_FILIAL = '" + xFilial("SC2") + "' " + ;
				"AND C2_EMISSAO >= '" + cBeginDate + "' " + ;
				"AND C2_EMISSAO <= '" + cDataAte + "' " + ;
				"AND C2_QUJE > 0 " + ;
				"AND C2_QUANT <> C2_QUJE " + ; 
				"AND C2_DATRF = ' ' " + ;
				"AND SC2.D_E_L_E_T_ = ' ' " + ;
				"ORDER BY C2_FILIAL,C2_NUM,C2_ITEM,C2_SEQUEN,C2_ITEMGRD"

	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  
	cQuery := ChangeQuery(cQuery)
	
	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//------------------------------------------------------------------- 
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTRB, .T., .F.)
	dbSelectArea(cAliasTRB)	

	//-------------------------------------------------------------------
	// Converte os campos do tipo data. 
	//-------------------------------------------------------------------  	
	TcSetField( cAliasTRB, "C2_EMISSAO"	, "D", 8, 0 )  
	TcSetField( cAliasTRB, "C2_DATPRF"	, "D", 8, 0 )
Return Nil
