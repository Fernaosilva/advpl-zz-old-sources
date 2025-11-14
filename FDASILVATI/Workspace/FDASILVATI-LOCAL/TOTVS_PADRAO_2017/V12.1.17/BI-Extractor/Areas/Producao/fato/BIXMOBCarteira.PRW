#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMOBCarteira
Extrator para a tabela fato Mão de Obra Carteira Extrator TOTVS B.I. 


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
function BIXMOBCarteira(aParam)
		
	// processa a tabela de Mão de Obra Carteira
	BIXMOBCarteira():BIXMOBCarteira(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMOBCarteira
Classe do extrator para a tabela fato Mão de Obra Carteira Extrator TOTVS B.I.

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
Class BIXMOBCarteira from BIXProcess
	
	method BIXMOBCarteira() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMOBCarteira
Construtor do extrator para a tabela fato Mão de Obra Carteira Extrator TOTVS B.I.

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
method BIXMOBCarteira(aParam) class BIXMOBCarteira
	Local aFKs := {}
	
	aAdd( aFKs, {"HKZ_GRPEST"	, "SBM"})
	aAdd( aFKs, {"HKZ_ITEM"		, "SB1"})
	aAdd( aFKs, {"HKZ_CLIENT"	, "SA1"})
	aAdd( aFKs, {"HKZ_FAMCOM"	, "ACU"})
	aAdd( aFKs, {"HKZ_CCUSTO"	, "CTT"})
	aAdd( aFKs, {"HKZ_UNITEM"	, "SAH"})
	aAdd( aFKs, {"HKZ_FAMMAT"	, "SX5"})
	If AliasInDic("CC2")
		aAdd( aFKs, {"HKZ_REGIAO", "CC2"} )
	Else
		aAdd( aFKs, {"HKZ_REGIAO", "SX5"} )	
	EndIf
	aAdd( aFKs, {"HKZ_GRPMAQ"	, LK_EMPTY})
	aAdd( aFKs, {"HKZ_MOBDIR"	, LK_EMPTY})
	aAdd( aFKs, {"HKZ_PLANEJ"	, LK_EMPTY})  
	aAdd( aFKs, {"HKZ_LINHAP"	, LK_EMPTY})
	aAdd( aFKs, {"HKZ_REFER"	, LK_EMPTY})  
	aAdd( aFKs, {"HKZ_PLCCST"	, LK_EMPTY})
	 
	::BIXProcess(aParam, aFKs, "HKZ", Nil, Nil, Nil, .T.)
	
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   17/11/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXMOBCarteira
	Local aVldSB1   := {}
	Local aVldSC5   := {}
	Local aVldHKZ   := {}
	Local aVldACV   := {}
	Local aVldReg	 := {}
	Local aMoedas   := BIXGetMxF(::cTabStage)
	Local cMoeda    := ""	
	Local cFilter   := ""                    
	Local cMsg      := ""
	Local cNumOp    := ""
	Local nMoeda    := 1
	Local cGRPCLI   := LK_EMPTY

	Private cAliasTRB := GetNextAlias()   	

	// Array contendo as informações de validação dos Lookups (Dependência do SC2)
	aAdd(aVldHKZ, { "CTT" , 1 , {"(cAliasTRB)->C2_CC"}, "HJ5" , {"CTT_CUSTO"}, .T. } ) // Dimensão Centro de Custo
	
	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}, "HG1" , {"ACU_COD"}, .T. } ) // Dimensão Familia Comercial
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSC5, { "SA1" , 1 , {"SC5->C5_CLIENTE","SC5->C5_LOJACLI"} , "HJ7" , {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"(cAliasTRB)->C2_PRODUTO"}		, "HJ8", {"B1_COD"} 	, .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","(cAliasTRB)->B1_TIPO"}	, "HG2", {"HKZ_FAMMAT"}	, .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"(cAliasTRB)->B1_GRUPO"}		, "HG3", {"BM_GRUPO"}	, .T. } ) // Dimensão Grupo de Estoque
	aAdd(aVldSB1, { "SAH" , 1 , {"(cAliasTRB)->C2_UM"}			, "HHW", {"AH_UNIMED"}	, .T. } ) // Dimensão Unid. Medida Item

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegGeo, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'", "SA1->A1_EST"}, "HJB", {"HKZ_REGIAO"}, .T. } ) // Dimensão Região

	DbSelectArea("SD4")
	SD4->( dbSetOrder(2) ) // Filial + ...
   
	DbSelectArea("SB1")	
	SB1->( dbSetOrder(1) ) // Filial + B1_COD

	DbSelectArea("SC5")
	SC5->( dbSetOrder(1) ) // Filial + C5_NUM

	DbSelectArea("ACV")	
	ACV->( dbSetOrder(5) ) // Filial + ACV_CODPRO + ACV_CATEGO

	DbSelectArea("SG1")
	SG1->( dbSetOrder(1) ) // Filial + G1_COD + G1_COMP + G1_TRT

	DbSelectArea("SB2")
	SB2->( dbSetOrder(1) )

	DbSelectArea("SD3")
	SD3->( dbSetOrder(1) )

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária.
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cAliasTRB, cDataDe, cDataAte )
	
	While (cAliasTRB)->(! EoF() )
		cNumOp 	:= ((cAliasTRB)->C2_NUM + (cAliasTRB)->C2_ITEM + (cAliasTRB)->C2_SEQUEN + (cAliasTRB)->C2_ITEMGRD)	
		
		cGRPCLI	:= LK_EMPTY
		aVldReg[1][6] := .T.	
		
		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//-------------------------------------------------------------------
		If SC5->( MsSeek(xFilial("SC5") + (cAliasTRB)->C2_PEDIDO ))	 
			If ( BIXVldIntegridade( cAlias, @aVldSC5, "SA1",xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI ) )
				cGRPCLI := BIXVldCombo( SA1->A1_TIPO, "A1_TIPO" )

				//-------------------------------------------------------------------
				// Valida o relacionamento com a região geográfica.  
				//-------------------------------------------------------------------
				aVldReg := BIXVldRegGeo( 'SA1', 'HKZ', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
				BIXVldIntegridade( cAlias, @aVldReg )
			Else
				aVldReg[1][6] := .F.
			EndIf
		Else
			aVldReg[1][6] := .F.
		EndIf				

		BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + (cAliasTRB)->C2_PRODUTO )
		BIXVldIntegridade( cAlias, @aVldSB1 )
		BIXVldIntegridade( cAlias, @aVldHKZ )

		For nMoeda := 1 To Len(aMoedas)
			cMoeda := aMoedas[nMoeda][1]
		
			(cAlias)->( dbAppend() )
			
			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSC5) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência						
			BIXGravaLookUp(cAlias, aVldHKZ) // Grava Lookup da dependência				 
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
			
			(cAlias)->HKZ_MOEDA  := aMoedas[nMoeda][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado
			(cAlias)->HKZ_GRPCLI := cGRPCLI // Dimensão Grupo de Cliente
			
			// Dimensão Tipo Item
			If SG1->( MsSeek( xFilial("SG1") + (cAliasTRB)->B1_COD) )
				If (cAliasTRB)->B1_TIPO == "MP"
					(cAlias)->HKZ_TIPITM := "3" // Matéria Prima
				Else
					(cAlias)->HKZ_TIPITM := "2" // Fabricado
				EndIf
			Else                                  	
				(cAlias)->HKZ_TIPITM := "1" // Comprado
			EndIf
			
			(cAlias)->HKZ_SEQCIA := (cAliasTRB)->C2_SEQUEN // Sequência da Ordem 
			(cAlias)->HKZ_PEDIDO := (cAliasTRB)->C2_PEDIDO // Atributo Número do Pedido
			(cAlias)->HKZ_ORDEM  := cNumOp         // Ordem de Produção 
			
			// Indicadores
			(cAlias)->HKZ_DTEMIS := (cAliasTRB)->C2_EMISSAO // Data da Emissão da Ordem 
			(cAlias)->HKZ_DTTERM := (cAliasTRB)->C2_DATPRF  // Data de Término da Ordem
			
		   // Determina o roteiro para o cálculo
			If !Empty((cAliasTRB)->C2_ROTEIRO)
				cOperPad := (cAliasTRB)->C2_ROTEIRO
			Else
				cOperPad := Posicione("SB1", 1, xFilial("SB1") + (cAliasTRB)->C2_PRODUTO, "B1_OPERPAD")
			EndIf					 

			SD4->(MsSeek(xFilial("SD4") + cNumOp))
			While SD4->(!EoF()) .And. SD4->D4_FILIAL == (cAliasTRB)->C2_FILIAL .And. SD4->D4_OP == cNumOp					
				If !IsProdMod(SD4->D4_COD) .And. SD4->D4_QUANT != 0
					SD4->( dbSkip() )
					Loop
				EndIf 

				If SB2->( dbSeek( xFilial("SB2") + SD4->D4_COD + (cAliasTRB)->B1_LOCPAD ) ) .And. SB1->( dbSeek( xFilial("SB1") + SD4->D4_COD ) )
					(cAlias)->HKZ_VCSMOC += SD4->D4_QUANT * & ("SB2->B2_CM" + cMoeda) // Vl Custo MOB Carteira
					(cAlias)->HKZ_QHRMOC += SD4->D4_QUANT                             // Qtde Horas MOB Carteira
					
					// Desconsidera valor de mão de obra e horas ja utilizados no processo
					If SD3->( MsSeek( xFilial("SD3") +  SD4->D4_OP) )
						While SD3->( !Eof() ) .And. SD3->D3_OP == SD4->D4_OP .And. SD3->D3_FILIAL == xFilial("SD3")
							If !Empty(SD3->D3_IDENT) .And. SD3->D3_COD == SD4->D4_COD
								(cAlias)->HKZ_VCSMOC -= &("SD3->D3_CUSTO" + cMoeda) // Vl Custo MOB Carteira
								(cAlias)->HKZ_QHRMOC -= SD3->D3_QUANT               // Qtde Horas MOB Carteira
							EndIf
							SD3->(dbSkip()) 
						EndDo
					EndIf					
				EndIf
				SD4->( dbSkip() ) 
			EndDo
			
			(cAlias)->HKZ_VCSMOC += RetCostRoteiro(1, (cAliasTRB)->C2_PRODUTO, If(Empty(cOperPad), "01", cOperPad), cMoeda)[1] // Vl Custo MOB Carteira
			(cAlias)->HKZ_QHRMOC += RetCostRoteiro(1, (cAliasTRB)->C2_PRODUTO, If(Empty(cOperPad), "01", cOperPad), cMoeda)[2] // Qtde Horas MOB Carteira									
		Next nMoeda
		(cAliasTRB)->( dbSkip() ) 
	EndDo

	(cAliasTRB)->( DBCloseArea() )
Return	 			

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
No fluxo principal serão considerados todos os registros da tabela HKZ 
(Mão de Obra Carteira) da filial corrente.

@param cDataDe		Data inicial de extração. 
@param cDataAte	Data final de extração. 

@author  Marcia Junko
@version P12
@since   29/10/2014
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cAliasTRB, cDataDe, cDataAte )
	Local cQuery		:= ""
	Local cBeginDate	:= ""

	//-------------------------------------------------------------------
	// Define a partir de qual período a mão de obra será considerada.  
	//-------------------------------------------------------------------	
	cBeginDate	:= BIXIniDate(cDataDe, PARM_CARTMO)

	cQuery := "SELECT C2_FILIAL, C2_NUM, C2_ITEM, C2_SEQUEN, C2_ITEMGRD, C2_PEDIDO, " + ;
		"C2_EMISSAO, C2_DATPRF, C2_PRODUTO, C2_ROTEIRO, C2_CC, C2_UM, SC2.R_E_C_N_O_ ID, " + ; 
		"B1_COD, B1_TIPO, B1_GRUPO, B1_LOCPAD " + ;
		"FROM " + RetSQLName("SC2") + " SC2 " + ;
			"INNER JOIN " + RetSQLName("SB1") + " SB1 " + ;
			"ON B1_FILIAL = '" + xFilial("SB1") + "' " + ;
				"AND B1_COD = C2_PRODUTO " + ;
				"AND SB1.D_E_L_E_T_= ' ' " + ;
		"WHERE C2_FILIAL = '" + xFilial("SC2") + "' " + ;
				"AND C2_EMISSAO >= '" + cBeginDate + "' " + ;
				"AND C2_EMISSAO <= '" + cDataAte + "' " + ;
				"AND C2_QUJE > 0 " + ;
				"AND C2_QUANT <> C2_QUJE " + ; 
				"AND C2_DATRF = ' ' " + ;
				"AND SC2.D_E_L_E_T_= ' ' " + ;
		"ORDER BY C2_FILIAL, C2_NUM, C2_ITEM, C2_SEQUEN, C2_ITEMGRD"
			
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

