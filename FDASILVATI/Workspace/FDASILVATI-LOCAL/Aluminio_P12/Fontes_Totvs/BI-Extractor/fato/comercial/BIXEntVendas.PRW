#include "BIXDefs.ch"      
#include "bixfatos.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEntVendas
Extrator para a tabela fato Entrega de Crédito do Projeto Extrator TOTVS B.I.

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
function BIXEntVendas(aParam)
		
	// processa a tabela de Entrega de Crédito
	BIXEntVendas():BIXEntVendas(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEntVendas
Classe do extrator para a tabela fato Entrega de Crédito do Projeto Extrator TOTVS B.I.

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
Class BIXEntVendas from BIXProcess
	
	method BIXEntVendas() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEntVendas
Construtor do extrator para a tabela fato Entrega de Crédito do Projeto Extrator TOTVS B.I.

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
method BIXEntVendas(aParam) class BIXEntVendas
	Local aFKs := {}
	
	aAdd( aFKs, {"HL7_FAMCOM"	, "ACU"} )
	aAdd( aFKs, {"HL7_CLIENT"	, "SA1"} )
	aAdd( aFKs, {"HL7_REPRES"	, "SA3"} )
	aAdd( aFKs, {"HL7_TRANSP"	, "SA4"} )
	aAdd( aFKs, {"HL7_ITEM"		, "SB1"} )
	aAdd( aFKs, {"HL7_GRPEST"	, "SBM"} )
	aAdd( aFKs, {"HL7_CONDPG"	, "SE4"} )
	aAdd( aFKs, {"HL7_REGCOM"	, "ACY"} )
	aAdd( aFKs, {"HL7_NATOPR"	, "SF4"} )	
	If AliasInDic("CC2")
		aAdd( aFKs, {"HL7_REGIAO", "CC2"} )
	EndIf
	aAdd( aFKs, {"HL7_PRDUTO"	, LK_EMPTY} )
	aAdd( aFKs, {"HL7_CANALV"	, LK_EMPTY} )
	aAdd( aFKs, {"HL7_ROTA"     , LK_EMPTY} )
	aAdd( aFKs, {"HL7_REFER"    , LK_EMPTY} )
	
	::BIXProcess(aParam, aFKs, "HL7")
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   28/01/2011
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXEntVendas
	Local aVldACV    	:= {}
	Local aVldSB1    	:= {}
	Local aVldSF4    	:= {}
	Local aVldSA1    	:= {}
	Local aVldHL7    	:= {} 
	Local aVldReg		:= {}
	Local aExcessao 	:= {}
	Local aMoedas 		:= BIXGetMoeFato(::cTabStage)  
	Local cMoeda		:= ""
	Local cMsg			:= ""
	Local dD2Emissao
	Local dDataEnt
	Local nInd          := 1
	Local cGRPCLI       := LK_EMPTY
	Local lBlTMS		:= SC9->(FieldPos("C9_BLTMS")) > 0
	Local lRepres 		:= LoadRepres() //Define a utilização do representante pelo cadastro do cliente.
	
	Private cRetAlias := getNextAlias()  

	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}                , ID_MSGFAMCO , {"ACU_COD"}          , .T. } ) // Dimensão Familia Comercial
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->C9_PRODUTO"}                , ID_MSGITEM  , {"B1_COD"}           , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"}            , ID_MSGFAMMA , {"HL7_FAMMAT"}       , .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"(cRetAlias)->C9_GRUPO"}                  , ID_MSGGRUES , {"BM_GRUPO"}         , .T. } ) // Dimensão Grupo de Estoque
	
	// Array contendo as informações de validação dos Lookups (Dependência do SF4)
	aAdd(aVldSF4, { "SF4" , 1 , {"(cRetAlias)->C6_TES"}	           , ID_MSGNATOPR, {"F4_CODIGO"}        , .T. } ) // Dimensão Natureza da Operação		
	aAdd(aVldSF4, { "SX5" , 1 , {"'13'","SF4->F4_CF"}              , ID_MSGCFOP  , {"HL7_CFOP"}         , .T. } ) // Dimensão CFOP

	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSA1, { "SA1" , 1 , {"(cRetAlias)->C9_CLIENTE","(cRetAlias)->C9_LOJA"} , ID_MSGCLIEN , {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente
	aAdd(aVldSA1, { "ACY" , 1 , {"SA1->A1_GRPVEN"}                 , ID_MSGREGCO , {"ACY_GRPVEN"}       , .T. } ) // Dimensão Região Comercial
	
	// Array contendo as informações de validação dos Lookups (Fato)
	If !lRepres
		aAdd(aVldHL7, { "SA3" , 1 , {"(cRetAlias)->C5_VEND1"}, ID_MSGREPRE , {"A3_COD"}           , .T. } ) // Dimensão Representante
	Else
		aAdd(aVldHL7, { "SA3" , 1 , {"SA1->A1_VEND"}, ID_MSGREPRE , {"A3_COD"}           , .T. } ) // Dimensão Representante
	Endif
	aAdd(aVldHL7, { "SA4" , 1 , {"(cRetAlias)->C5_TRANSP"}                 , ID_MSGTRANS , {"A4_COD"}           , .T. } ) // Dimensão Transportadora
	aAdd(aVldHL7, { "SE4" , 1 , {"(cRetAlias)->C5_CONDPAG"}                , ID_MSGCONPG , {"E4_CODIGO"}        , .T. } ) // Dimensão Condição de Pagamento

	// Array contendo excessões
	aAdd(aExcessao, { "SA1" , 1 , {"SA1->A1_REGIAO"}               , ID_MSGMICRE , {"HL7_MICREG"}        , .T. } ) // Dimensão Microrregião

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'","SA1->A1_EST"}, ID_MSGREGEO, {"HL7_REGIAO"}, .T. } ) // Dimensão Região								

	chkfile("SC9") // Pedidos Liberados
	SC9->( dbSetOrder(1) ) // C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO 
	
	chkfile("SC5") // Pedidos de Venda
  	SC5->( dbSetOrder(1) ) // C5_FILIAL+C5_NUM

	ChkFile("SF2") // Cabeþalho das NF de Saida    
	SF2->( dbSetOrder(1) ) // F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO

  	ChkFile("SC6") // Itens dos Pedidos de Venda
  	SC6->( dbSetOrder(1) ) // C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO 

	ChkFile("SF4") // Tipos de Entrada e Saida
    SF4->( dbSetOrder(1) ) // F4_FILIAL+F4_CODIGO	 

    ChkFile("SA1") // Cliente
	SA1->( dbSetOrder(1) ) // A1_FILIAL+A1_COD+A1_LOJA

	ChkFile("SB1") // Produtos
	SB1->( dbSetOrder(1) ) // B1_FILIAL+B1_COD

	ChkFile("ACV") // Categoria x Grupo ou Produto 
	ACV->( dbSetOrder(5) ) // ACV_FILIAL+ACV_CODPRO+ACV_CATEGO
	 
	BIXLogMsgRej("BIXEntVendas", GetMsg(ID_MSGINIEXTR) + " SC9." + CRLF) 
	
	BIXMainFlow( cRetAlias, cDataDe, cDataAte )

	While (cRetAlias)->(! EoF() )
		SF2->(MsSeek(xFilial("SF2") + (cRetAlias)->C9_NFISCAL + (cRetAlias)->C9_SERIENF + (cRetAlias)->C9_CLIENTE + (cRetAlias)->C9_LOJA))
		
		If (Empty((cRetAlias)->C6_ENTREG) .AND. Empty(SF2->F2_DTENTR)) .OR.;
		   !(((DtoS((cRetAlias)->C6_ENTREG) >= cDataDe) .AND.(DtoS((cRetAlias)->C6_ENTREG) <= cDataATE)) .OR. ;
		   	((DtoS(SF2->F2_DTENTR) >= cDataDe) .AND.(DtoS(SF2->F2_DTENTR) <= cDataATE)))
    	 		(cRetAlias)->(DbSkip())
     			Loop                
	   	EndIf

		cMsg := GetMsg(ID_MSGANAPV) + (cRetAlias)->C9_PEDIDO + " Recno: " + AllTrim(Str((cRetAlias)->(Recno())))
		
		aExcessao[1][6] := .T.
		aVldReg[1][6] := .T.
		cGRPCLI	:= LK_EMPTY
		
		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//-------------------------------------------------------------------
        If ( BIXVldIntegridade( cAlias, @aVldSA1, "SA1", xFilial("SA1") + (cRetAlias)->C9_CLIENTE + (cRetAlias)->C9_LOJA ) )
			cGRPCLI := BIXVldCbx( SA1->A1_TIPO, "A1_TIPO" )    
            	 	
	   		If Empty( SA1->A1_REGIAO ) // Validação da dimensão Microrregião.
				aExcessao[1][6] := .F. 
			EndIf
				
			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegiao( 'SA1', 'HL7', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
			BIXVldIntegridade( cAlias, @aVldReg )  
		Else
			aExcessao[1][6] := .F. 
			aVldReg[1][6] := .F.			   	
        EndIf 

		BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + (cRetAlias)->C9_PRODUTO )  
		BIXVldIntegridade( cAlias, @aVldSB1, "SB1", xFilial("SB1") + (cRetAlias)->C9_PRODUTO ) 
		BIXVldIntegridade( cAlias, @aVldSF4, "SF4", xFilial("SF4") + (cRetAlias)->C6_TES ) 
		BIXVldIntegridade( cAlias, @aVldHL7)  
		
		BIXCriaLog( {aVldHL7, aVldACV, aVldSB1, aVldSF4, aVldSA1, aVldReg, aExcessao} , cMsg)									

		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd]
	
			(cAlias)->( dbAppend() )
				
			BIXGravaLookUp(cAlias, aVldHL7) // Realiza gravação dos campos Empty e LookUp.				
			BIXGravaLookUp(cAlias, aVldACV) // Realiza gravação dos campos Empty e LookUp.
			BIXGravaLookUp(cAlias, aVldSB1) // Realiza gravação dos campos Empty e LookUp.
			BIXGravaLookUp(cAlias, aVldSF4) // Realiza gravação dos campos Empty e LookUp.
			BIXGravaLookUp(cAlias, aVldSA1) // Realiza gravação dos campos Empty e LookUp.
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
			
			(cAlias)->HL7_MOEDA  := cMoeda  // Dimensão Moeda          
			(cAlias)->HL7_GRPCLI := cGRPCLI // Dimensão Grupo de Clientes
			
			// Dimensão Microrregião
		   	If aExcessao[1][6] 
				(cAlias)->HL7_MICREG := BIXDoPkOrigem({{"A1_COD", SA1->A1_REGIAO},{"A1_LOJA", ''}}, "SA1") 
			Else
				(cAlias)->HL7_MICREG := BIXDoPkOrigem({{"A1_COD", LK_EMPTY},{"A1_LOJA", ''}}, "SA1")
			EndIf 
	
			// Validação Atributos - Dimensões Degeneradas  
								
			//Situação do Item do Pedido
			Do Case
			Case Empty((cRetAlias)->C9_BLEST) .And. Empty((cRetAlias)->C9_BLCRED) .And. (Empty((cRetAlias)->C9_BLTMS) .Or. lBlTMS)  .And. (Empty((cRetAlias)->C9_BLWMS) .Or. (cRetAlias)->C9_BLWMS >= '5')  
				(cAlias)->HL7_STITPV := STR0015 // "Liberado" 
			Case ((cRetAlias)->C9_BLCRED == '10' .Or. (cRetAlias)->C9_BLCRED == 'ZZ') .And. ((cRetAlias)->C9_BLEST == '10' .Or. (cRetAlias)->C9_BLEST == 'ZZ') 
				(cAlias)->HL7_STITPV := STR0016 // "Faturado"
			Case !Empty((cRetAlias)->C9_BLCRED) .And. ((cRetAlias)->C9_BLCRED <> '09' .Or. (cRetAlias)->C9_BLCRED <> '10' .Or. (cRetAlias)->C9_BLCRED <> 'ZZ') 
				(cAlias)->HL7_STITPV := STR0017 // "Bloq. por Crédito"        
			Case !Empty((cRetAlias)->C9_BLEST) .And. ((cRetAlias)->C9_BLEST  <> '09' .Or. (cRetAlias)->C9_BLEST == '10' .Or. (cRetAlias)->C9_BLEST == 'ZZ') 
				(cAlias)->HL7_STITPV := STR0018 // "Bloq. por Estoque" 
			Case !Empty((cRetAlias)->C9_BLWMS) .And. ((cRetAlias)->C9_BLWMS <= '5')     
				(cAlias)->HL7_STITPV := STR0019 // "Bloq. por WMS"
			Case lBlTMS .And. !Empty((cRetAlias)->C9_BLTMS)	
				(cAlias)->HL7_STITPV := STR0020 // "Bloq. por TMS"
			Case (cRetAlias)->C9_BLCRED == '09'	
				(cAlias)->HL7_STITPV := STR0020 // "Bloq. por TMS"
			EndCase
					
			//Situação do Pedido
			Do Case
			Case Empty((cRetAlias)->C5_LIBEROK) .And. Empty((cRetAlias)->C5_NOTA) .And. Empty((cRetAlias)->C5_BLQ)
				(cAlias)->HL7_STPEDV := STR0021 // "Aberto"
			Case !Empty((cRetAlias)->C5_NOTA) .Or. ((cRetAlias)->C5_LIBEROK == 'E') .And. Empty((cRetAlias)->C5_BLQ)
				(cAlias)->HL7_STPEDV := STR0022 // "Encerrado"							 	
			Case !Empty((cRetAlias)->C5_LIBEROK) .And. Empty((cRetAlias)->C5_NOTA) .And. Empty((cRetAlias)->C5_BLQ)
				(cAlias)->HL7_STPEDV := STR0015 // "Liberado"
			Case ((cRetAlias)->C5_BLQ == '1')
				(cAlias)->HL7_STPEDV := STR0023 // "Bloqueado por Regra"					 	
			Case ((cRetAlias)->C5_BLQ == '2')
				(cAlias)->HL7_STPEDV := STR0024 // "Bloqueado por Verba"
			EndCase           
							
			// Data da Entrega 
			Do Case
			Case !Empty(SF2->F2_DTENTR)
				(cAlias)->HL7_DATA := SF2->F2_DTENTR
				dDataEnt := SF2->F2_DTENTR 
			Case !Empty((cRetAlias)->C6_ENTREG)
				(cAlias)->HL7_DATA := (cRetAlias)->C6_ENTREG
				dDataEnt := (cRetAlias)->C6_ENTREG			
			EndCase

			dD2Emissao := SF2->F2_EMISSAO 
			If !Empty(dD2Emissao)
				//Lead Time Entrega
				If !Empty((cRetAlias)->C5_EMISSAO)
					If dD2Emissao > (cRetAlias)->C5_EMISSAO
						(cAlias)->HL7_QLEADT := dD2Emissao - (cRetAlias)->C5_EMISSAO
					Else
						(cAlias)->HL7_QLEADT := NUM_EMPTY
					EndIf
					
					If !Empty(dDataEnt)
						If dDataEnt > dD2Emissao
							//Dias Antecipação
							(cAlias)->HL7_QDSANT := dDataEnt - dD2Emissao
							(cAlias)->HL7_QDSATR := NUM_EMPTY		
						Else
								//Dias Atraso
							(cAlias)->HL7_QDSATR := dD2Emissao - dDataEnt
							(cAlias)->HL7_QDSANT := NUM_EMPTY
						EndIf
					EndIf 
				EndIf
			Else	
				(cAlias)->HL7_QLEADT := NUM_EMPTY
				(cAlias)->HL7_QDSATR := NUM_EMPTY
				(cAlias)->HL7_QDSANT := NUM_EMPTY
			EndIf 		
				
			// Atributos - Dimensão Degeneradas
			(cAlias)->HL7_QDEMIP := NUM_EMPTY                                               // Lead Time Emissão Implantação
			(cAlias)->HL7_NMPRIO := NUM_EMPTY                                               // Prioridade do Pedido
			(cAlias)->HL7_TPCPIT := DESC_EMPTY                                              // Tipo de Item do Pedido
			(cAlias)->HL7_DTIMPL := IIf(!Empty((cRetAlias)->C5_EMISSAO), (cRetAlias)->C5_EMISSAO, DATE_EMPTY) // Data da Implantação
			(cAlias)->HL7_DTVEND := IIf(!Empty((cRetAlias)->C5_EMISSAO), (cRetAlias)->C5_EMISSAO, DATE_EMPTY) // Data da Venda
			(cAlias)->HL7_DTFATU := IIf(!Empty(SF2->F2_EMISSAO), SF2->F2_EMISSAO, DATE_EMPTY) // Data da Emissão da Nota Fiscal
			(cAlias)->HL7_SERNF  := (cRetAlias)->C9_SERIENF                                     // Série da Nota Fiscal				
			(cAlias)->HL7_PEDIDO := (cRetAlias)->C9_PEDIDO                                      // Número do Pedido de Venda
			(cAlias)->HL7_NUMNF  := (cRetAlias)->C9_NFISCAL                                     // Número da Nota Fiscal
			(cAlias)->HL7_NMITEN := (cRetAlias)->C9_ITEM + (cRetAlias)->C9_SEQUEN				// Número do Item	  
			(cAlias)->HL7_TRARED := BIXDoPkOrigem({{"A4_COD", (cRetAlias)->C5_REDESP }}, "SA4") // Transportadora Redespacho
		
			// Indicadores
			(cAlias)->HL7_QNRENT := 1 // Nr Entregas                
		Next nInd		   			
		(cRetAlias)->( DbSkip() )	
	EndDo
	
  	BIXLogMsgRej("BIXEntVendas", GetMsg(ID_MSGFINET) + " SC9.")
	(cRetAlias)->( DBCloseArea() )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
No fluxo principal serão considerados todos os registros da tabela DTC 
(Doc. Cliente para Transporte) da filial corrente.

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Marcia Junko
@version P11 
@since   03/06/2014   
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	Local nInterval	:= BIXGetParam( PARM_PERENTVE, "N", 2 )
	Local cBeginDate	:= ""    
	Local cFlow 		:= ""

	//-------------------------------------------------------------------
	// Define o período em que os pedidos liberados serão considerados.  
	//-------------------------------------------------------------------	
	cBeginDate	:= DToS( SToD( cDataDe ) - ( nBIVal( nInterval ) * ( 30 ) ) )  	

	cFlow := " SELECT"
	cFlow += "		  SC9.C9_PEDIDO," 
	cFlow += "      SC9.C9_SERIENF," 
	cFlow += "      SC9.C9_NFISCAL," 
	cFlow += "      SC9.C9_ITEM," 
	cFlow += "      SC9.C9_SEQUEN," 
	cFlow += "      SC9.C9_PRODUTO," 
	cFlow += "      SC9.C9_GRUPO," 
	cFlow += "      SC9.C9_CLIENTE," 
	cFlow += "      SC9.C9_LOJA," 
	cFlow += "      SC9.C9_BLEST," 
	cFlow += "      SC9.C9_BLCRED," 
	
	//-------------------------------------------------------------------
	// Verifica a existência do campo C9_BLTMS. 
	//-------------------------------------------------------------------  
	If ! ( SC9->(FieldPos("C9_BLTMS")) == 0 )
		cFlow += "  SC9.C9_BLTMS," 
	EndIf 
	
	//-------------------------------------------------------------------
	// Verifica a existência do campo C9_BLWMS. 
	//-------------------------------------------------------------------  	
	If ! ( SC9->(FieldPos("C9_BLWMS")) == 0 )	
		cFlow += "   SC9.C9_BLWMS," 
	EndIf
	
	cFlow += "      SC9.R_E_C_N_O_ ID," 
	cFlow += "      SC5.C5_VEND1," 
	cFlow += "      SC5.C5_TRANSP," 
	cFlow += "      SC5.C5_CONDPAG," 
	cFlow += "      SC5.C5_LIBEROK," 
	cFlow += "      SC5.C5_NOTA," 
	cFlow += "      SC5.C5_BLQ," 
	cFlow += "      SC5.C5_REDESP," 
	cFlow += "      SC5.C5_EMISSAO," 
	cFlow += "      SC6.C6_NUM," 
	cFlow += "      SC6.C6_TES," 
	cFlow += "      SC6.C6_ENTREG" 
	cFlow += " FROM " + RetSqlName("SC9") + " SC9" 
	cFlow += " INNER JOIN " + RetSqlName("SC5") + " SC5" 
	cFlow += " ON"
	cFlow += "		  SC5.C5_FILIAL = '" + xFilial("SC5") + "'" 
	cFlow += "      AND" 
	cFlow += "		  SC5.C5_NUM = SC9.C9_PEDIDO" 
	cFlow += "      AND" 
	cFlow += "		  SC5.C5_TIPO = 'N'" 
	cFlow += "      AND" 
	cFlow += "		  SC5.D_E_L_E_T_ = ' '" 
	cFlow += " INNER JOIN " + RetSqlName("SC6") + " SC6" 
	cFlow += " ON" 
	cFlow += "		  SC6.C6_FILIAL = '" + xFilial("SC6") + "'" 
	cFlow += "      AND" 
	cFlow += "		  SC6.C6_NUM = SC9.C9_PEDIDO" 
	cFlow += "      AND" 
	cFlow += "		  SC6.C6_ITEM = SC9.C9_ITEM" 
	cFlow += "      AND" 
	cFlow += "		  SC6.C6_PRODUTO = SC9.C9_PRODUTO" 
	cFlow += "      AND" 
	cFlow += "		  SC6.D_E_L_E_T_ = ' '" 
	cFlow += " WHERE" 
	cFlow += "		  SC9.C9_FILIAL = '" + xFilial("SC9") + "'" 
	cFlow += "      AND" 
	cFlow += "		  SC9.C9_DATALIB BETWEEN '" + cBeginDate + "' AND '" + cDataAte + "'"
	cFlow += "      AND" 
	cFlow += "		  SC9.D_E_L_E_T_ = ' '" 
	
	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  		
	cFlow := ChangeQuery( cFlow )

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//------------------------------------------------------------------- 	
	DBUseArea(.T., "TOPCONN", TcGenQry( , , cFlow), cRetAlias, .T., .T.)       	

	//-------------------------------------------------------------------
	// Converte os campos do tipo data. 
	//-------------------------------------------------------------------  	
	TCSetField( cRetAlias, "C5_EMISSAO", "D", 8, 0 )
	TCSetField( cRetAlias, "C6_ENTREG", "D", 8, 0 )
Return NIL