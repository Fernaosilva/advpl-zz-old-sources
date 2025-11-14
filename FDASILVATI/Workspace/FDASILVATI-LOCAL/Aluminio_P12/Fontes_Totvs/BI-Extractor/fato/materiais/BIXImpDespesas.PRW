#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXImpDespesas
Extrator para a tabela fato Importação - Despesas do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   16/10/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate

/*/
//-------------------------------------------------------------------             
Function BIXImpDespesas(aParam)
	
	// processa a tabela de Importação - Despesas
	BIXImpDespesas():BIXImpDespesas(aParam)
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXImpDespesas
Classe do extrator para a tabela fato Importação - Despesas do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   16/10/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXImpDespesas from BIXProcess
	
	method BIXImpDespesas() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXImpDespesas
Construtor do extrator para a tabela fato Importação - Despesas do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   16/10/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXImpDespesas(aParam) class BIXImpDespesas
	
	Local aFKs := {}
	
	aAdd(aFKs, {"HQJ_FAMCOM", "ACU"})
	aAdd(aFKs, {"HQJ_GRPEST", "SBM"})
	aAdd(aFKs, {"HQJ_ITEM"	, "SB1"})
	aAdd(aFKs, {"HQJ_FORNEC", "SA2"})
	aAdd(aFKs, {"HQJ_CCUSTO", "CTT"})
	aAdd(aFKs, {"HQJ_CMPRDR", "SY1"})
	aAdd(aFKs, {"HQJ_CONDPG", "SE4"})
	aAdd(aFKs, {"HQJ_TRANSP", "SA4"})
	aAdd(aFKs, {"HQJ_INCOTR", "SYJ"})
	aAdd(aFKs, {"HQJ_BCO"   , "SA6"})
	aAdd(aFKs, {"HQJ_DESPES", "SYB"})
	aAdd(aFKs, {"HQJ_NATOPR", "SF4"})
	If AliasInDic("CC2")
		aAdd( aFKs, {"HQJ_REGIAO", "CC2"} )
	EndIf
	aAdd(aFKs, {"HQJ_REFER" , LK_EMPTY})
	aAdd(aFKs, {"HQJ_CFOP"  , LK_EMPTY})
	aAdd(aFKs, {"HQJ_FORNDX", LK_EMPTY})
	aAdd(aFKs, {"HQJ_ITINER", LK_EMPTY})
	aAdd(aFKs, {"HQJ_PLCCST", LK_EMPTY})
	aAdd(aFKs, {"HQJ_PTOCTR", LK_EMPTY})
	aAdd(aFKs, {"HQJ_CPDESP", LK_EMPTY})

	::BIXProcess(aParam, aFKs, "HQJ")
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   16/10/2012
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXImpDespesas
	Local   aMoedas   := BIXGetMoeFato(::cTabStage)
	Local   aVldHQJ   := {}
	Local 	aVldPais  := {}
	Local 	aVldReg	  := {}
	Local   cMoeda    := ""
	Local   cMsg      := ""
	Local   nInd      := 1 
	Private cAliasTRB := "" // Deve ser Private para que a função de validação dos lookups possa acessar o nome da tabela.

	// Array contendo as informações de validação dos Lookups
	aAdd(aVldHQJ, { "SX5" , 1 , {"'Y7'","(cAliasTRB)->GRPFOR"}               , ID_MSGGRUFR , {"HQJ_GRPFOR"}        , .T. } ) // Dimensão Grupo de Fornecedor
	aAdd(aVldHQJ, { "SX5" , 1 , {"'02'","(cAliasTRB)->FAMMAT"}               , ID_MSGFAMMA , {"HQJ_FAMMAT"}        , .T. } ) // Dimensão Familia Material
	aAdd(aVldHQJ, { "SX5" , 1 , {"'Y3'","(cAliasTRB)->VIATRA"}               , ID_MSGVIATR , {"HQJ_VIATRA"}        , .T. } ) // Dimensão Via Transporte
	aAdd(aVldHQJ, { "SA2" , 1 , {"(cAliasTRB)->FORNEC", "(cAliasTRB)->LOJA"} , ID_MSGFORNE , {"A2_COD", "A2_LOJA"} , .T. } ) // Dimensão Fornecedor
	aAdd(aVldHQJ, { "SB1" , 1 , {"(cAliasTRB)->ITEM"}                        , ID_MSGITEM  , {"B1_COD"}            , .T. } ) // Dimensão Item
	aAdd(aVldHQJ, { "ACU" , 1 , {"(cAliasTRB)->FAMCOM"}                      , ID_MSGFAMCO , {"ACU_COD"}           , .T. } ) // Dimensão Familia Comercial
	aAdd(aVldHQJ, { "SBM" , 1 , {"(cAliasTRB)->GRPEST"}                      , ID_MSGGRUES , {"BM_GRUPO"}          , .T. } ) // Dimensão Grupo de Estoque
	aAdd(aVldHQJ, { "SY1" , 1 , {"(cAliasTRB)->CMPRDR"}                      , ID_MSGCMPRD , {"Y1_COD"}            , .T. } ) // Dimensão Comprador
	aAdd(aVldHQJ, { "SE4" , 1 , {"(cAliasTRB)->CONDPG"}                      , ID_MSGCONPG , {"E4_CODIGO"}         , .T. } ) // Dimensão Condição de Pagamento
	aAdd(aVldHQJ, { "SA4" , 1 , {"(cAliasTRB)->TRANSP"}                      , ID_MSGTRANS , {"A4_COD"}            , .T. } ) // Dimensão Transportadora
	aAdd(aVldHQJ, { "SYJ" , 1 , {"(cAliasTRB)->INCOTR"}                      , ID_MSGINCOT , {"YJ_COD"}            , .T. } ) // Dimensão Incoterm
	aAdd(aVldHQJ, { "CTT" , 1 , {"(cAliasTRB)->CCUSTO"}                      , ID_MSGCEDCU , {"CTT_CUSTO"}         , .T. } ) // Dimensão Centro de Custo
	aAdd(aVldHQJ, { "SA6" , 1 , {"(cAliasTRB)->BCO","(cAliasTRB)->BCOAGE","(cAliasTRB)->BCOCONTA"} , ID_MSGBANCO , {"A6_COD","A6_AGENCIA","A6_NUMCON"} , .T. } ) // Dimensão Banco
	aAdd(aVldHQJ, { "SYB" , 1 , {"(cAliasTRB)->DESPES"}                      , ID_MSGDESPE , {"YB_DESP"}           , .T. } ) // Dimensão Despesa
	aAdd(aVldHQJ, { "SF4" , 1 , {"(cAliasTRB)->TES"}	         			 , ID_MSGNATOPR, {"F4_CODIGO"}  	   , .T. } ) // Dimensão Natureza da Operação                                    
	aAdd(aVldPais, { "SYA" , 1 , {"(cAliasTRB)->A2_PAIS"}                    , ID_MSGREGEO , {"YA_CODGI"}          , .T. } ) // Dimensão Regiao

	cAliasTRB := BIXFunImpDesp(cDataDe, cDataAte)
	
	dbSelectArea(cAliasTRB)
	(cAliasTRB)->(dbGoTop())
	                                                        
	BIXLogMsgRej("BIXImpDespesas",GetMsg(ID_MSGINIEXTR) + " SD1." + CRLF)
	
	While (cAliasTRB)->( !Eof() )
		cMsg := GetMsg(ID_MSGANIMD) + (cAliasTRB)->NUMDOC + " Recno: " + AllTrim(Str( (cAliasTRB)->RECNO_ )) // Mensagem para LOG inicial de registro rejeitado

		//-------------------------------------------------------------------
		// Valida o relacionamento com a região geográfica.  
		//-------------------------------------------------------------------
		aVldReg := BIXVldRegiao( 'SA2', 'HQJ', (cAliasTRB)->A2_EST, (cAliasTRB)->A2_COD_MUN, (cAliasTRB)->A2_PAIS, cAliasTRB )
		
		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------- 
		BIXVldIntegridade(cAlias, aVldHQJ)
		BIXVldIntegridade(cAlias, aVldReg)
		BIXVldIntegridade(cAlias, aVldPais)

		BIXCriaLog({aVldHQJ, aVldPais, aVldReg}, cMsg) // Cria/gera as informações no arquivo de Log
	
		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd]
			
			(cAlias)->(dbAppend())
			
			BIXGravaLookUp(cAlias, aVldHQJ) // Grava Lookup das dimensões
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
			
			(cAlias)->HQJ_MOEDA  := cMoeda
			(cAlias)->HQJ_SITIMP := DI500Status((cAliasTRB)->NPRIMP) // Dimensão Situação Importação
						
			If aVldHQJ[aScan(aVldHQJ, {|x| x[1] == "SA2"})][6] // Se o Fornecedor for válido - Alimenta dimensões virtuais
				(cAlias)->HQJ_FORNDP := BIXDoPkOrigem({{"A2_COD", (cAliasTRB)->FORNDP},{"A2_LOJA", (cAliasTRB)->LJFORNDP}}, "SA2") // Dimensão Despachante
				(cAlias)->HQJ_FORNFB := BIXDoPkOrigem({{"A2_COD", (cAliasTRB)->FORNFB},{"A2_LOJA", (cAliasTRB)->LJFORNFB}}, "SA2") // Dimensão Fabricante
				(cAlias)->HQJ_FORNAC := BIXDoPkOrigem({{"A2_COD", (cAliasTRB)->FORNAC},{"A2_LOJA", (cAliasTRB)->LJFORNAC}}, "SA2") // Dimensão Agente Carga
				(cAlias)->HQJ_FORNSG := BIXDoPkOrigem({{"A2_COD", (cAliasTRB)->FORNSG},{"A2_LOJA", (cAliasTRB)->LJFORNSG}}, "SA2") // Dimensão Seguradora
				(cAlias)->HQJ_FORNCS := BIXDoPkOrigem({{"A2_COD", (cAliasTRB)->FORNCS},{"A2_LOJA", (cAliasTRB)->LJFORNCS}}, "SA2") // Dimensão Corretor Seguro
				(cAlias)->HQJ_FORNDS := BIXDoPkOrigem({{"A2_COD", (cAliasTRB)->FORNDS},{"A2_LOJA", (cAliasTRB)->LJFORNDS}}, "SA2") // Dimensão Fornecedor Despesa 
			EndIf
			 
			If aVldPais[aScan(aVldPais, {|x| x[1] == "SYA"})][6] // Se a Região for válida - Alimenta Pais Origem
				(cAlias)->HQJ_PAIS := BIXDoPkOrigem({{"YA_CODGI", (cAliasTRB)->PAIS}}, "SYA") // Dimensão País Origem
			EndIf  

			// Indicadores
			(cAlias)->HQJ_SERDOC := (cAliasTRB)->SERDOC       // Série do Documento
			(cAlias)->HQJ_NUMDOC := (cAliasTRB)->NUMDOC       // Documento
			(cAlias)->HQJ_SEQINF := (cAliasTRB)->SEQINF       // Sequência do Item na Nota
			(cAlias)->HQJ_NPRIMP := (cAliasTRB)->NPRIMP       // Número Processo Importação
			(cAlias)->HQJ_ORDEM  := (cAliasTRB)->ORDEM        // Ordem de Compra
			(cAlias)->HQJ_PEDIDO := (cAliasTRB)->PEDIDO       // Número do Pedido de Compra
			(cAlias)->HQJ_CEMBHO := (cAliasTRB)->CEMBHO       // Conhecimento Embarque House
			(cAlias)->HQJ_CEMBMA := (cAliasTRB)->CEMBMA       // Conhecimento Embarque Master  
			(cAlias)->HQJ_NUMFAT := (cAliasTRB)->NUMFAT       // Número Fatura Comercial
			(cAlias)->HQJ_DECIMP := (cAliasTRB)->DECIMP       // Declaração Importação
			(cAlias)->HQJ_UNFORN := (cAliasTRB)->UNFORN       // Unidade Fornecedor 
			(cAlias)->HQJ_NLCIMP := (cAliasTRB)->NLCIMP       // Número Licença Importação 
			(cAlias)->HQJ_NCRTCR := (cAliasTRB)->NCRTCR       // Número da Carta de Crédito 
			(cAlias)->HQJ_NMADIT := (cAliasTRB)->NMADIT       // Número de Adição 
			(cAlias)->HQJ_SQADIT := (cAliasTRB)->SQADIT       // Sequência de Adição 
			(cAlias)->HQJ_NATODB := (cAliasTRB)->NATODB       // Número Ato Concessório 
			(cAlias)->HQJ_DATA   := IIf(!Empty(StoD((cAliasTRB)->DATA)),StoD((cAliasTRB)->DATA),DATE_EMPTY)      // Data de Emissão da Nota Fiscal
			(cAlias)->HQJ_DATADI := IIf(!Empty(StoD((cAliasTRB)->DATADI)),StoD((cAliasTRB)->DATADI),DATE_EMPTY)  // Data da Declaração de Importação 
			(cAlias)->HQJ_DTPEDC := IIf(!Empty(StoD((cAliasTRB)->DTPEDC)),StoD((cAliasTRB)->DTPEDC),DATE_EMPTY)  // Data do Pedido de Compra
			(cAlias)->HQJ_VDESPE := BIXConvMoeda( (cAliasTRB)->VDESPE , 1 , cMoeda , StoD((cAliasTRB)->DATADI) ) // Vl Total Despesas 
			
			(cAlias)->HQJ_NUMEMB := DESC_EMPTY                // Número do Embarque
			(cAlias)->HQJ_PARCEL := NUM_EMPTY                 // Parcela da Ordem de Compra 
			(cAlias)->HQJ_EMERG  := DESC_EMPTY                // Pedido Emergencial 
			(cAlias)->HQJ_VDENFC := NUM_EMPTY                 // Vl Despesa Complementar 

			// Embarque Encerrado 
			If !Empty((cAliasTRB)->EMBENC)
				(cAlias)->HQJ_EMBENC := "S"
			Else
				(cAlias)->HQJ_EMBENC := "N"
			EndIf 
		Next nInd
		(cAliasTRB)->( dbSkip() )
	EndDo
	
	(cAliasTRB)->( dbCloseArea() )
	BIXLogMsgRej("BIXImpDespesas",GetMsg(ID_MSGFIIMD))
	
Return  


Static Function BIXFunImpDesp(cDataDe, cDataAte) 
	Local cQuery    := ""
	Local cRetAlias := GetNextAlias()	
	Local cSubstr   := If("SQL" $ TCGetDB(),"SUBSTRING","SUBSTR")
	
	cQuery := "	SELECT " + cSubstr + "(SWW.WW_DESPESA, 1, " + Trim(Str(TamSX3("YB_DESP")[1])) + ") as DESPES, "
	cQuery += "		SWW.WW_INVOICE as NUMFAT, "
	cQuery += "		SWW.WW_VALOR as VDESPE, "
	cQuery += "		SWN.WN_SI_NUM as PEDIDO, "
	cQuery += "		SWN.WN_ADICAO as NMADIT,"
	cQuery += "		SWN.WN_SEQ_ADI as SQADIT, "
	cQuery += "		SD1.D1_FORNECE as FORNEC, "
	cQuery += "		SD1.D1_LOJA as LOJA, "
	cQuery += "		SD1.D1_COD as ITEM, "
	cQuery += "		SD1.D1_CC as CCUSTO, "
	cQuery += "		SD1.D1_TES as TES, "	
	cQuery += "		SD1.D1_SERIE as SERDOC,"
	cQuery += "		SD1.D1_DOC as NUMDOC, "
	cQuery += "		SD1.D1_ITEM as SEQINF, "
	cQuery += "		SD1.D1_CONHEC as NPRIMP, "
	cQuery += "		SD1.D1_PEDIDO as ORDEM, "
	cQuery += "		SD1.D1_EMISSAO as DATA, " 
	cQuery += "		SD1.R_E_C_N_O_ as RECNO_, "
	cQuery += "		SA2.A2_GRUPO as GRPFOR, "
	cQuery += "		SA2.A2_PAIS as A2_PAIS, "
	cQuery += "		SA2.A2_EST as A2_EST, "
	cQuery += "		SA2.A2_COD_MUN as A2_COD_MUN, "
	cQuery += "		SA2.A2_BANCO as BCO, "
	cQuery += "		SA2.A2_AGENCIA as BCOAGE, "	
	cQuery += "		SA2.A2_NUMCON as BCOCONTA, "
	cQuery += "		ACV.ACV_CATEGO as FAMCOM, "
	cQuery += "		SB1.B1_TIPO as FAMMAT, "
	cQuery += "		SB1.B1_GRUPO as GRPEST, "
	cQuery += "		SC7.C7_COMPRA as CMPRDR, "
	cQuery += "		SC7.C7_COND as CONDPG, "
	cQuery += "		SC7.C7_FABRICA as FORNFB, "
	cQuery += "		SC7.C7_LOJFABR as LJFORNFB, "
	cQuery += "		SF1.F1_TRANSP as TRANSP, "
	cQuery += "		SW6.W6_PAISPRO as PAIS, "
	cQuery += "		SW6.W6_FORNECS as FORNSG, "
	cQuery += "		SW6.W6_LOJAS as LJFORNSG, "
	cQuery += "		SW6.W6_HOUSE as CEMBHO, "
	cQuery += "		SW6.W6_MAWB as CEMBMA, "
	cQuery += "		SW6.W6_DI_NUM as DECIMP, "
	cQuery += "		SW6.W6_DTREG_D as DATADI, "
	cQuery += "		SW6.W6_DT_ENCE as EMBENC, "
	cQuery += "		SW9.W9_INCOTER as INCOTR, "
	cQuery += "		" + cSubstr + "(SYQ.YQ_COD_DI,1,1) as VIATRA, "
	cQuery += "		SY4.Y4_FORN as FORNAC, "
	cQuery += "		SY4.Y4_LOJA as LJFORNAC, "
	cQuery += "		SYW.YW_FORN as FORNCS, "
	cQuery += "		SYW.YW_LOJA as LJFORNCS, "	
	cQuery += "		SWD.WD_FORN as FORNDS, "
	cQuery += "		SWD.WD_LOJA as LJFORNDS, "
	cQuery += "		SA5.A5_UNID as UNFORN, "
	cQuery += "		SY5.Y5_FORNECE as FORNDP, "
	cQuery += "		SY5.Y5_LOJAF as LJFORNDP, "		
	cQuery += "		SW8.W8_AC as NATODB, "
	cQuery += "		SWP.WP_REGIST as NLCIMP, "
	cQuery += "		SYH.YH_LC_NUM as NCRTCR, "
	cQuery += "		SW2.W2_PO_DT as DTPEDC "
	cQuery += "FROM " + RetSqlName("SWW") + " SWW " 
	cQuery += "LEFT JOIN " + RetSqlName("SWN") + " SWN ON (	SWN.WN_FILIAL = '" + xFilial("SWN") + "' AND "
	cQuery += "							SWW.WW_NF_COMP = SWN.WN_DOC AND "
	cQuery += "							SWW.WW_SE_NFC = SWN.WN_SERIE AND "
	cQuery += "							SWW.WW_FORNECE = SWN.WN_FORNECE AND "
	cQuery += "							SWW.WW_LOJA = SWN.WN_LOJA AND "
	cQuery += "							SWN.D_E_L_E_T_ <> '*') "
	cQuery += "LEFT JOIN " + RetSqlName("SD1") + " SD1 ON (	SD1.D1_FILIAL = '" + xFilial("SD1") + "' AND "
	cQuery += "							SWN.WN_DOC = SD1.D1_DOC AND "
	cQuery += "							SWN.WN_SERIE = SD1.D1_SERIE AND "
	cQuery += "							SWN.WN_FORNECE = SD1.D1_FORNECE AND "
	cQuery += "							SWN.WN_LOJA = SD1.D1_LOJA AND "
	cQuery += "							SWN.WN_PRODUTO = SD1.D1_COD AND "
	cQuery += "							SWN.WN_LINHA = SD1.D1_ITEM AND "
	cQuery += "							SD1.D_E_L_E_T_ <> '*') "
	cQuery += "LEFT JOIN " + RetSqlName("SA2") + " SA2 ON (	SA2.A2_FILIAL = '" + xFilial("SA2") + "' AND "
	cQuery += "							SD1.D1_FORNECE = SA2.A2_COD AND "
	cQuery += "							SD1.D1_LOJA = SA2.A2_LOJA AND "
	cQuery += "							SA2.D_E_L_E_T_ <> '*') "
	cQuery += "LEFT JOIN " + RetSqlName("ACV") + " ACV ON ( ACV.ACV_FILIAL = '" + xFilial("ACV") + "' AND "
	cQuery += "							SD1.D1_COD = ACV.ACV_CODPRO AND "
	cQuery += "							ACV.D_E_L_E_T_ <> '*') "
	cQuery += "LEFT JOIN " + RetSqlName("SB1") + " SB1 ON (	SB1.B1_FILIAL = '" + xFilial("SB1") + "' AND "
	cQuery += "							SD1.D1_COD = SB1.B1_COD AND "
	cQuery += "							SB1.D_E_L_E_T_ <> '*') "
	cQuery += "LEFT JOIN " + RetSqlName("SC7") + " SC7 ON (	SC7.C7_FILIAL = '" + xFilial("SC7") + "' AND "
	cQuery += "							SD1.D1_PEDIDO = SC7.C7_NUM AND "
	cQuery += "							SD1.D1_ITEMPC = SC7.C7_ITEM AND "
	cQuery += "							SC7.D_E_L_E_T_ <> '*') "
	cQuery += "LEFT JOIN " + RetSqlName("SF1") + " SF1 ON (	SF1.F1_FILIAL = '" + xFilial("SF1") + "' AND "
	cQuery += "							SD1.D1_DOC = SF1.F1_DOC AND "
	cQuery += "							SD1.D1_SERIE = SF1.F1_SERIE AND "
	cQuery += "							SD1.D1_FORNECE = SF1.F1_FORNECE AND "
	cQuery += "							SD1.D1_LOJA = SF1.F1_LOJA AND "
	cQuery += "							SF1.D_E_L_E_T_ <> '*') "
	cQuery += "LEFT JOIN " + RetSqlName("SW6") + " SW6 ON ( SW6.W6_FILIAL = '" + xFilial("SW6") + "' AND "
	cQuery += "							SD1.D1_CONHEC = SW6.W6_HAWB AND "
	cQuery += "							SW6.D_E_L_E_T_ <> '*') "
	cQuery += "LEFT JOIN " + RetSqlName("SW9") + " SW9 ON (	SW9.W9_FILIAL = '" + xFilial("SW9") + "' AND "
	cQuery += "							SWN.WN_INVOICE = SW9.W9_INVOICE AND "
	cQuery += "							SW9.D_E_L_E_T_ <> '*') "
	cQuery += "LEFT JOIN " + RetSqlName("SYQ") + " SYQ ON (	SYQ.YQ_FILIAL = '" + xFilial("SYQ") + "' AND "
	cQuery += "							SW6.W6_VIA_TRA = SYQ.YQ_VIA AND "
	cQuery += "							SYQ.D_E_L_E_T_ <> '*') "
	cQuery += "LEFT JOIN " + RetSqlName("SY4") + " SY4 ON (	SY4.Y4_FILIAL = '" + xFilial("SY4") + "' AND "
	cQuery += "							SW6.W6_AGENTE = SY4.Y4_COD AND "
	cQuery += "							SY4.D_E_L_E_T_ <> '*') "
	cQuery += "LEFT JOIN " + RetSqlName("SYW") + " SYW ON (	SYW.YW_FILIAL = '" + xFilial("SYW") + "' AND "
	cQuery += "							SW6.W6_CORRETO = SYW.YW_COD AND  "
	cQuery += "							SYW.D_E_L_E_T_ <> '*') "
	cQuery += "LEFT JOIN " + RetSqlName("SWD") + " SWD ON (	SWD.WD_FILIAL = '" + xFilial("SWD") + "' AND "
	cQuery += "							SWW.WW_HAWB = SWD.WD_HAWB AND "
	cQuery += "							" + cSubstr + "(SWW.WW_DESPESA, 1, " + Trim(Str(TamSX3("YB_DESP")[1])) + ") = SWD.WD_DESPESA AND "
	cQuery += "							SWD.D_E_L_E_T_ <> '*') "
	cQuery += "LEFT JOIN " + RetSqlName("SY5") + " SY5 ON (	SY5.Y5_FILIAL = '" + xFilial("SY5") + "' AND "
	cQuery += "							SW6.W6_DESP = SY5.Y5_COD AND "
	cQuery += "							SY5.D_E_L_E_T_ <> '*') "	
	cQuery += "LEFT JOIN " + RetSqlName("SW8") + " SW8 ON (	SW8.W8_FILIAL = '" + xFilial("SW8") + "' AND "
	cQuery += "							SWN.WN_HAWB = SW8.W8_HAWB AND "
	cQuery += "							SWN.WN_INVOICE = SW8.W8_INVOICE AND "
	cQuery += "							SWN.WN_PO_EIC = SW8.W8_PO_NUM AND "
	cQuery += "							SWN.WN_ITEM = SW8.W8_POSICAO AND "
	cQuery += "							SWN.WN_PGI_NUM = SW8.W8_PGI_NUM AND "
	cQuery += "							SW8.D_E_L_E_T_ <> '*') "    
	cQuery += "LEFT JOIN " + RetSqlName("SA5") + " SA5 ON (	SA5.A5_FILIAL = '" + xFilial("SA5") + "' AND "
	cQuery += "							SD1.D1_FORNECE = SA5.A5_FORNECE AND "
	cQuery += "							SD1.D1_LOJA = SA5.A5_LOJA AND "
	cQuery += "							SD1.D1_COD = SA5.A5_PRODUTO AND "   
	cQuery += "					   		SW8.W8_FABR = SA5.A5_FABR AND "   
	cQuery += "							SA5.D_E_L_E_T_ <> '*') " 
	cQuery += "LEFT JOIN " + RetSqlName("SWP") + " SWP ON (	SWP.WP_FILIAL = '" + xFilial("SWP") + "' AND "
	cQuery += "							SW8.W8_PGI_NUM = SWP.WP_PGI_NUM AND "
	cQuery += "							SW8.W8_SEQ_LI = SWP.WP_SEQ_LI AND "
	cQuery += "							SWP.D_E_L_E_T_ <> '*') "
	cQuery += "LEFT JOIN " + RetSqlName("SYH") + " SYH ON (	SYH.YH_FILIAL = '" + xFilial("SYH") + "' AND "
	cQuery += "							SWN.WN_PO_EIC = SYH.YH_PO_GI AND "
	cQuery += "							SYH.D_E_L_E_T_ <> '*') "
	cQuery += "LEFT JOIN " + RetSqlName("SW2") + " SW2 ON ( SW2.W2_FILIAL = '" + xFilial("SW2") + "' AND "
	cQuery += "							SWN.WN_PO_EIC = SW2.W2_PO_NUM AND "
	cQuery += "							SW2.D_E_L_E_T_ <> '*') "
	cQuery += "WHERE	SWW.WW_FILIAL = '" + xFilial("SWW") + "' AND "
	cQuery += "		SW6.W6_DTREG_D BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' AND "	
	cQuery += "		SWW.D_E_L_E_T_ <> '*' "

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cRetAlias, .T., .F.)
	dbSelectArea(cRetAlias)	
	
Return cRetAlias