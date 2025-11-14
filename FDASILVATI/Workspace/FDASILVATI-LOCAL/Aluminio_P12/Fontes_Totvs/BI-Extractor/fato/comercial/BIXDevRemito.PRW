#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDevRemito
Extrator para a tabela fato Devolução de Remito do Projeto Extrator TOTVS B.A.

@author      Márcia Junko
@version     P11 
@since       03/12/2014
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate

/*/
//-------------------------------------------------------------------             
function BIXDevRemito(aParam)
	
	// processa a tabela de Devolução de Remito
	BIXDevRemito():BIXDevRemito(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDevRemito
Classe do extrator para a tabela fato Devolução de Remito do Projeto Extrator TOTVS B.A.

@author      Márcia Junko
@version     P11 
@since       03/12/2014
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXDevRemito from BIXProcess
	
	method BIXDevRemito() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDevRemito
Construtor do extrator para a tabela fato Devolução de Remito do Projeto Extrator TOTVS B.A.

@author      Márcia Junko
@version     P11 
@since       03/12/2014
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXDevRemito(aParam) class BIXDevRemito
	Local aFKs := {}
	
	aAdd( aFKs, {"HHB_FAMCOM"   , "ACU"} )
	aAdd( aFKs, {"HHB_CLIENT"   , "SA1"} )
	aAdd( aFKs, {"HHB_REPRES"   , "SA3"} )
	aAdd( aFKs, {"HHB_TRANSP"   , "SA4"} )
	aAdd( aFKs, {"HHB_ITEM"     , "SB1"} )
	aAdd( aFKs, {"HHB_GRPEST"   , "SBM"} )
	aAdd( aFKs, {"HHB_CONDPG"   , "SE4"} )
	aAdd( aFKs, {"HHB_REGCOM"   , "ACY"} )
	aAdd( aFKs, {"HHB_UNITEM"   , "SAH"} )
	aAdd( aFKs, {"HHB_NATOPR"   , "SF4"} )
	If AliasInDic("CC2")
		aAdd( aFKs, {"HHB_REGIAO", "CC2"} )
	EndIf
	aAdd( aFKs, {"HHB_PRDUTO"   , LK_EMPTY} )
	aAdd( aFKs, {"HHB_CANALV"   , LK_EMPTY} )
	aAdd( aFKs, {"HHB_REFER"    , LK_EMPTY} )
	aAdd( aFKs, {"HHB_ROTA"     , LK_EMPTY} )	
	
	::BIXProcess(aParam, aFKs, "HHB")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author      Márcia Junko
@version     P11 
@since       03/12/2014
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXDevRemito
	Local aVldSA1   := {}
	Local aVldSB1   := {}
	Local aVldACV   := {}
	Local aVldHHB   := {}
	Local aVldReg	:= {}
	Local aExcessao := {}
	Local aMoedas   := BIXGetMoeFato(::cTabStage)
	Local cMoeda    := ""
	Local cMsg      := ""
	Local nInd      := 1 
	Local cGRPCLI   := LK_EMPTY 
	Local nVlrCusto := 0
	Local lBra		 := cPaisLoc == "BRA"	// Define se a instalação do Protheus é "Brasil"
	Local lContinue	 := .F.
	Local cFilter	 := ''
	Local nTxMoeda	 := 0
	Local cMoedaCab	 := ""
	Local xDataCab	 := ""
	Local lTxMoeda := LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.
	
	Private cRetAlias := getNextAlias()  
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSA1, { "SA1" , 1 , {"(cRetAlias)->D1_FORNECE","(cRetAlias)->D1_LOJA"}, ID_MSGCLIEN, {"A1_COD","A1_LOJA"}  , .T. } ) // Dimensão Cliente
	aAdd(aVldSA1, { "ACY" , 1 , {"SA1->A1_GRPVEN"}, ID_MSGGRUCL, {"ACY_GRPVEN"}, .T. } ) // Dimensão Grupo de Cliente	
	aAdd(aVldSA1, { "ACY" , 1 , {"SA1->A1_GRPVEN"}, ID_MSGREGCO, {"ACY_GRPVEN"}, .T. } ) // Dimensão Região Comercial
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->D1_COD"}, ID_MSGITEM, {"B1_COD"}, .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"}, ID_MSGFAMMA, {"HHB_FAMMAT"}, .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}, ID_MSGGRUES, {"BM_GRUPO"}, .T. } ) // Dimensão Grupo de Estoque        
  	aAdd(aVldSB1, { "SAH" , 1 , {"(cRetAlias)->D1_UM"}, ID_MSGUNITEM, {"AH_UNIMED"}, .T. } ) // Dimensão Unid. Medida Item	

	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}, ID_MSGFAMCO, {"ACU_COD"}, .T. } ) // Dimensão Familia Comercial 

	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldHHB, { "SA4" , 1 , {"(cRetAlias)->TRANSP"}			, ID_MSGTRANS, 	{"A4_COD"}			 , .T. } ) // Dimensão Transportadora
	aAdd(aVldHHB, { "SE4" , 1 , {"(cRetAlias)->COND"}			, ID_MSGCONPG, 	{"E4_CODIGO"}		 , .T. } ) // Dimensão Condição de Pagamento   
	aAdd(aVldHHB, { "SA3" , 1 , {"(cRetAlias)->VEND"}			, ID_MSGREPRE, 	{"A3_COD"}			 , .T. } ) // Dimensão Representante           
	aAdd(aVldHHB, { "SX5" , 1 , {"'13'","(cRetAlias)->D1_CF"}	, ID_MSGCFOP, 	{"HHB_CFOP"}		 , .T. } ) // Dimensão CFOP
	aAdd(aVldHHB, { "SF4" , 1 , {"(cRetAlias)->D1_TES"}	        , ID_MSGNATOPR ,{"F4_CODIGO"}   	 , .T. } ) // Dimensão Natureza da Operação	
	
	// Array contendo excessões
	aAdd(aExcessao, { "SA1" , 1 , {"SA1->A1_REGIAO"}, ID_MSGMICRE , {"HHB_MICREG"}, .T. } ) // Dimensão Microrregião

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'","SA1->A1_EST"}, ID_MSGREGEO, {"HHB_REGIAO"}, .T. } ) // Dimensão Região	
	
	ChkFile("SD1") // Itens das NF de Entrada  
	SD1->( dbSetOrder(3) ) // D1_FILIAL+DTOS(D1_EMISSAO)+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA

	ChkFile("SF1") // Cabecalho das NF de Entrada
	SF1->( dbSetOrder(1) ) // F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO                                                                                                            
	
	ChkFile("SF2") // Cabecalho das NF de Saida
	SF2->( dbSetOrder(1) ) // F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
	
	ChkFile("SB2") // Saldos Fisico e Financeiro
	SB2->( dbSetOrder(1) )
	
	ChkFile("SB1") //Produto     
	SB1->( dbSetOrder(1) ) // B1_FILIAL+B1_COD 
	
	ChkFile("ACV") // Categoria x Grupo ou Produto  
	ACV->( dbSetOrder(5) ) // ACV_FILIAL+ACV_CODPRO+ACV_CATEGO 
	
	ChkFile("SA1") // Cliente
	SA1->( dbSetOrder(1) ) // A1_FILIAL+A1_COD+A1_LOJA

	ChkFile("SC5") 
	SC5->( dbSetOrder(1) )

	ChkFile("SD2") 
	SD2->( dbSetOrder(3) )
    
	BIXLogMsgRej("BIXDevRemito", GetMsg(ID_MSGINIEXTR) + " SD1." + CRLF) 

	BIXMainFlow( cRetAlias, cDataDe, cDataAte )

	If lBra
		cMoedaCab	:= "(cRetAlias)->F2_MOEDA"
		xDataCab	:= "(cRetAlias)->F2_EMISSAO"
	Else
		cMoedaCab	:= "(cRetAlias)->F1_MOEDA"
		xDataCab	:= "(cRetAlias)->F1_EMISSAO"
	EndIf
	
	While (cRetAlias)->(! EoF() ) 
		lContinue := .F.  

		If !IsRemito(1,'(cRetAlias)->D1_TIPODOC')
			(cRetAlias)->(dBSkip())
			Loop
		Endif

		cMsg := GetMsg(ID_MSGANINE) + (cRetAlias)->D1_ITEM + " Recno: " + AllTrim(Str((cRetAlias)->ID))

	 	aExcessao[1][6] := .T. 
		aVldReg[1][6] := .T.
	 	
		cGRPCLI	:= LK_EMPTY
		nTxMoeda := 0
		
		//-------------------------------------------------------------------
		// No Mercado internacional, as tabelas SC5, SC7, SF1, SF2, SE1, 
		// SE5 e SE2 utilizam o campo ??_TXMOEDA (TAXA NEGOCIADA) que define
		// a taxa usada para a operação, caso seja ZERO deve ser considerada 
		// a cotação da moeda para o dia.
		//-------------------------------------------------------------------
		If cPaisLoc != "BRA" .Or. lTxMoeda
			If lBra
				nTxMoeda := (cRetAlias)->F2_TXMOEDA
			Else			
				nTxMoeda := (cRetAlias)->F1_TXMOEDA
			EndIf
		EndIf

		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------- 
		If ( BIXVldIntegridade( cAlias, @aVldSA1, "SA1", xFilial("SA1") + (cRetAlias)->D1_FORNECE + (cRetAlias)->D1_LOJA ) )
			cGRPCLI := BIXVldCbx( SA1->A1_TIPO, "A1_TIPO" )

			//-------------------------------------------------------------------
			// Valida o relacionamento com a microregião.  
			//-------------------------------------------------------------------
			If Empty(SA1->A1_REGIAO)
				AEval(aExcessao,{|x,i| aExcessao[i][6] := .F. })
			EndIf 
			
			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegiao( 'SA1', 'HHB', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )		
			BIXVldIntegridade( cAlias, @aVldReg)		
		Else
			aExcessao[1][6] := .F.
			aVldReg[1][6] := .F.
		EndIf

		BIXVldIntegridade( cAlias, @aVldSB1, "SB1", xFilial("SB1") + (cRetAlias)->D1_COD )
		BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + (cRetAlias)->D1_COD )
		BIXVldIntegridade( cAlias, @aVldHHB)
		
		BIXCriaLog({aVldHHB, aVldACV, aVldSB1, aVldSA1, aVldReg, aExcessao} , cMsg)

		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd]

			(cAlias)->( dbAppend() )     
			
			BIXGravaLookUp(cAlias, aVldHHB) // Grava Lookup da fato				
			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
			
			(cAlias)->HHB_MOEDA  := cMoeda                                  
			(cAlias)->HHB_GRPCLI := cGRPCLI // Dimensão Grupo de Clientes

			//Dimensão Microrregião
			If aExcessao[1][6]
				(cAlias)->HHB_MICREG := BIXDoPkOrigem({{"A1_COD", SA1->A1_REGIAO},{"A1_LOJA", ''}}, "SA1") 
			Else
				(cAlias)->HHB_MICREG := BIXDoPkOrigem({{"A1_COD", LK_EMPTY},{"A1_LOJA", ''}}, "SA1")
			EndIf
									
			// Atributos - Dimensão Degeneradas
			(cAlias)->HHB_NUMDEV := (cRetAlias)->D1_DOC                   // Número do Documento Cliente
			(cAlias)->HHB_NUMNF  := (cRetAlias)->NOTA    		             // Número da Nota Fiscal 
			(cAlias)->HHB_SEQDEV := (cRetAlias)->D1_ITEM                  // Número do Item do Documento
			(cAlias)->HHB_SERDEV := (cRetAlias)->D1_SERIE                 // Série do Documento Cliente
			(cAlias)->HHB_SERNF  := (cRetAlias)->SERIE                    // Série da Nota Fiscal 
			(cAlias)->HHB_DATA   := IIf(!Empty((cRetAlias)->D1_DTDIGIT),(cRetAlias)->D1_DTDIGIT,DATE_EMPTY) // Data da Devolução 
			(cAlias)->HHB_SEQNF  := (cRetAlias)->(D1_DOC + D1_SERIE)      // Número do Item da Nota Fiscal
			(cAlias)->HHB_REMITO  := (cRetAlias)->D1_REMITO               // Número Remito
			(cAlias)->HHB_SERREM  := (cRetAlias)->D1_SERIREM              // Serie do Remito
			(cAlias)->HHB_ITEREM  := (cRetAlias)->D1_ITEMREM              // Item Remito

			// Indicadores
			(cAlias)->HHB_QDEVFC := NUM_EMPTY			                    // Qtde Devolvida Família Comercial
			(cAlias)->HHB_QDEVFM := NUM_EMPTY			                    // Qtde Devolvida Familia Material
			(cAlias)->HHB_QDVREM := (cRetAlias)->D1_QUANT		             // Qtde Devolvida Remito				
			(cAlias)->HHB_QDEVIT := (cRetAlias)->D1_QUANT		             // Qtde Devolvida Item
			(cAlias)->HHB_VDESDV := BIXConvMoeda((cRetAlias)->(D1_TOTAL-D1_VALDESC),&cMoedaCab,cMoeda,&xDataCab, nTxMoeda)	// Vl Desconto Devolução
			(cAlias)->HHB_VDEVME := BIXConvMoeda((cRetAlias)->(D1_TOTAL-D1_VALDESC),&cMoedaCab,cMoeda,&xDataCab, nTxMoeda)	// Vl Devolução Mercadoria
			(cAlias)->HHB_VDEVTO := BIXConvMoeda((cRetAlias)->D1_TOTAL,&cMoedaCab,cMoeda,&xDataCab, nTxMoeda)				// Vl Devolução Total
			(cAlias)->HHB_VDEVLQ := BIXConvMoeda((cRetAlias)->D1_TOTAL,&cMoedaCab,cMoeda,&xDataCab, nTxMoeda)				// Vl Devolução Líquida				

			// Vl Custo Contábil                   
			If Val(cMoeda) == 1                                                
				nVlrCusto := (cRetAlias)->D1_CUSTO
			Else
				nVlrCusto := &("(cRetAlias)->D1_CUSTO" + cMoeda)
			EndIf 
			(cAlias)->HHB_VCTCTB := BIXConvMoeda(nVlrCusto,&cMoedaCab,cMoeda,&xDataCab, nTxMoeda)
			
			//Vl Custo Devolução				
			If SB2->( MsSeek(xFilial("SB2") + (cRetAlias)->D1_COD + (cRetAlias)->D1_LOCAL) )
				(cAlias)->HHB_VCSTDV := (cRetAlias)->D1_QUANT * & ("SB2->B2_CM" + cMoeda)
			EndIf
		Next nInd   
		(cRetAlias)->( dbSkip() )    
   	EndDo
   	
	BIXLogMsgRej("BIXDevRemito", GetMsg(ID_MSGFINET) + " SD1.")
	(cRetAlias)->( DBCloseArea() )	
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
No fluxo principal serão considerados todos os registros da tabela DTC 
(Doc. Cliente para Transporte) da filial corrente.

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author      Márcia Junko
@version     P11 
@since       03/12/2014
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	Local cQuery 	:= ""
	Local lBra		:= cPaisLoc == "BRA"
	
	If lBra
		cQuery := "SELECT D1_DOC, D1_SERIE, D1_TIPODOC, D1_TIPO, D1_NFORI, "
		cQuery += "   D1_SERIORI, D1_FORNECE, D1_LOJA, D1_COD, D1_LOCAL, "
		cQuery += "   D1_CF, D1_ITEM, D1_TES, D1_DTDIGIT, D1_QUANT, D1_VALDESC, "
		cQuery += "   D1_TOTAL, D1_VALDESC, D1_VALIPI, D1_ICMSRET, D1_ICMSRET, "
		cQuery += "   D1_VALIMP5, D1_VALIMP6, D1_VALINS, D1_VALICM, D1_VALIPI, "  
		cQuery += "   D1_VALPIS, D1_VALCOF, D1_REMITO, D1_SERIREM, D1_ITEMREM, "
		cQuery += "   D1_CUSTO, D1_CUSTO2, D1_CUSTO3, D1_CUSTO4, D1_CUSTO5, SD1.R_E_C_N_O_ ID, "
		cQuery += "   F2_DOC NOTA, F2_SERIE SERIE, F2_TRANSP TRANSP, F2_COND COND, "
		cQuery += "   F2_VEND1 VEND, F2_MOEDA, F2_TXMOEDA, F2_EMISSAO "
	Else
		// Colocado para trazer todos os campos no MI, pois vários campos 
		// podem ser selecionados para realizar o cálculo dos impostos 
		cQuery := "SELECT SD1.R_E_C_N_O_ ID, SD1.*, "
		cQuery += "   F1_DOC NOTA, F1_SERIE SERIE, F1_TRANSP TRANSP, F1_COND COND, "
		cQuery += "   ' ' VEND, F1_MOEDA, F1_EMISSAO, F1_TXMOEDA "
	EndIf
	
	cQuery += "FROM " + RetSQLName("SD1") + " SD1 "
	
	If lBra
		cQuery += "INNER JOIN " + RetSQLName("SF2") + " SF2 "
		cQuery += "ON F2_FILIAL = '" + xFilial("SF2") + "' "
		cQuery += "   AND F2_DOC = D1_NFORI "
		cQuery += "   AND F2_SERIE = D1_SERIORI "
		cQuery += "   AND F2_CLIENTE = D1_FORNECE "
		cQuery += "   AND F2_LOJA = D1_LOJA "
		cQuery += "   AND SF2.D_E_L_E_T_ = ' ' "	
	Else
		cQuery += "INNER JOIN " + RetSQLName("SF1") + " SF1 "
		cQuery += "ON F1_FILIAL = '" + xFilial("SF1") + "' "
		cQuery += "   AND F1_DOC = D1_DOC "
		cQuery += "   AND F1_SERIE = D1_SERIE "
		cQuery += "   AND F1_FORNECE = D1_FORNECE "
		cQuery += "   AND F1_LOJA = D1_LOJA "
		cQuery += "   AND SF1.D_E_L_E_T_ = ' ' "
	EndIf
	
	cQuery += "WHERE D1_FILIAL = '" + xFilial("SD1") + "' "
	cQuery += "   AND D1_DTDIGIT BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' "
	
	If lBra
		cQuery += "AND D1_NFORI <> ' ' "
	Else
		//-------------------------------------------------------------------
		// No Mercado Internacional, podem existir devoluções sem ter os 
		// dados da nota fiscal original, por este motivo a validação do 
		// registro deve ser ??_TIPO = D
		//-------------------------------------------------------------------
		cQuery += "AND D1_TIPO = 'D' "
	EndIf

	cQuery += "AND SD1.D_E_L_E_T_ = ' '"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)       	
	
	TcSetField( cRetAlias, "D1_DTDIGIT", "D", 8, 0 )
	If lBra
		TcSetField( cRetAlias, "F2_EMISSAO", "D", 8, 0 )
	Else
		TcSetField( cRetAlias, "F1_EMISSAO", "D", 8, 0 )
	EndIf
Return NIL