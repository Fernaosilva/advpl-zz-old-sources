#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCartMatPrma
Extrator para a tabela fato Matéria-Prima - Carteira Extrator TOTVS B.I.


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
function BIXCartMatPrma(aParam)
		
	// processa a tabela de Custo por Item
	BIXCartMatPrma():BIXCartMatPrma(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCartMatPrma
Classe do extrator para a tabela fato Matéria-Prima - Prevista Extrator TOTVS B.I.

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
Class BIXCartMatPrma from BIXProcess
	
	method BIXCartMatPrma() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCartMatPrma
Construtor do extrator para a tabela fato Matéria-Prima - Prevista Extrator TOTVS B.I.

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
method BIXCartMatPrma(aParam) class BIXCartMatPrma
	Local aFKs := {}
	
	aAdd( aFKs, {"HLZ_GRPEST"	, "SBM"})
	aAdd( aFKs, {"HLZ_ITEM"		, "SB1"})
	aAdd( aFKs, {"HLZ_CLIENT"	, "SA1"})
	aAdd( aFKs, {"HLZ_OPERA"	, "SG2"})
	aAdd( aFKs, {"HLZ_FAMCOM"	, "ACU"})
	If AliasInDic("CC2")
		aAdd( aFKs, {"HLZ_REGIAO", "CC2"} )
	EndIf
	aAdd( aFKs, {"HLZ_PLANEJ"	, LK_EMPTY})  
	aAdd( aFKs, {"HLZ_REFER"	, LK_EMPTY})  
	aAdd( aFKs, {"HLZ_LINHAP"	, LK_EMPTY})  

	::BIXProcess(aParam, aFKs, "HLZ")
	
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCartMatPrma
	Local aVldSB1   := {}
	Local aVldSC5   := {}
	Local aVldSC2   := {}
	Local aVldACV   := {}
	Local aVldSH6   := {}
	Local aVldReg	 := {}
	Local aMoedas   := BIXGetMoeFato(::cTabStage)
	Local prevAlias := GetArea()
	Local cMoeda    := ""	
	Local cMsg      := ""
	Local nMoeda    := 1
	Local cGRPCLI   := LK_EMPTY
	
	Private cAliasTRB := GetNextAlias()   	

	// Array contendo as informações de validação dos Lookups (Dependência do SC2)
	aAdd(aVldSC2, { "SB2" , 2 , {"(cAliasTRB)->C2_LOCAL"}                     , ID_MSGDEPOS , {"HLZ_DEPOSI"}       , .T. } ) // Dimensão Depósito
	
	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}                   , ID_MSGFAMCO , {"ACU_COD"}          , .T. } ) // Dimensão Familia Comercial	
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSC5, { "SA1" , 1 , {"SC5->C5_CLIENTE","SC5->C5_LOJACLI"} , ID_MSGCLIEN , {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"(cAliasTRB)->D4_COD"}                       , ID_MSGITEM  , {"B1_COD"}           , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","(cAliasTRB)->B1_TIPO"}               , ID_MSGFAMMA , {"HLZ_FAMMAT"}       , .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"(cAliasTRB)->B1_GRUPO"}                     , ID_MSGGRUES , {"BM_GRUPO"}         , .T. } ) // Dimensão Grupo de Estoque

	// Array contendo as informações de validação dos Lookups (Dependência do SH6)
	aAdd(aVldSH6, { "SG2" , 3 , {"SH6->H6_PRODUTO", "SH6->H6_OPERAC" , "SG2->G2_CODIGO"} , ID_MSGOPERA , {"G2_PRODUTO", "G2_OPERAC", "G2_CODIGO"} , .T. } ) // Dimensão Operação

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'", "SA1->A1_EST"}, ID_MSGREGEO, {"HLZ_REGIAO"}, .T. } ) // Dimensão Região
	
	DbSelectArea("SC5")
	SC5->( dbSetOrder(1) ) // Filial + C5_NUM

	DbSelectArea("SA1")	
	SA1->( dbSetOrder(1) ) // Filial + A1_COD + A1_LOJA

	DbSelectArea("ACV")	
	ACV->( dbSetOrder(5) ) // Filial + ACV_CODPRO + ACV_CATEGO
    
	DbSelectArea("SH6")
	SH6->( dbSetOrder(1) ) // Filial + H6_OP + H6_PRODUTO + H6_OPERAC + H6_SEQ + DTOS(H6_DATAINI) + H6_HORAINI + DTOS(H6_DATAFIN) + H6_HORAFIN

	DbSelectArea("SG1")
	SG1->( dbSetOrder(1) ) // Filial + G1_COD + G1_COMP + G1_TRT

	DbSelectArea("SB2")	
	SB2->( dbSetOrder(1) )

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária.
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cAliasTRB, cDataDe, cDataAte )
	
	BIXLogMsgRej("BIXCartMatPrma", GetMsg(ID_MSGINIEXTR) + " SD4." + CRLF)

	While (cAliasTRB)->(! EoF() )
		cGRPCLI	:= LK_EMPTY
		aVldReg[1][6] := .T.
				
		// Considera apenas produtos que não são Mão de Obra	
		If IsProdMod((cAliasTRB)->D4_COD)
			(cAliasTRB)->( dbSkip() )
			Loop
		EndIf		

		cMsg := GetMsg(ID_MSGANREE) + (cAliasTRB)->D4_OP + " Recno: " + AllTrim(Str((cAliasTRB)->ID)) // Mensagem para LOG inicial de registro rejeitado

  		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
   		//------------------------------------------------------------------
		If SC5->( MsSeek(xFilial("SC5") + (cAliasTRB)->C2_PEDIDO ))	 
			If ( BIXVldIntegridade( cAlias, @aVldSC5, "SA1",xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI ) )
				cGRPCLI := BIXVldCbx( SA1->A1_TIPO, "A1_TIPO" )
	
				//-------------------------------------------------------------------
				// Valida o relacionamento com a região geográfica.  
				//-------------------------------------------------------------------
				aVldReg := BIXVldRegiao( 'SA1', 'HLZ', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
				BIXVldIntegridade(cAlias, @aVldReg)
			Else
				aVldReg[1][6] := .F.						
			EndIf		
		Else
			aVldReg[1][6] := .F.
		EndIf		 
				
		BIXVldIntegridade(cAlias, @aVldACV, "ACV", xFilial("ACV") + (cAliasTRB)->C2_PRODUTO )   
        BIXVldIntegridade(cAlias, @aVldSH6, "SH6", xFilial("SH6") + (cAliasTRB)->D4_OP + (cAliasTRB)->D4_COD )
		BIXVldIntegridade(cAlias, @aVldSB1) 
		
		If aVldSB1[1][6] .AND. !Empty((cAliasTRB)->C2_LOCAL)
			BIXVldIntegridade(cAlias, aVldSC2)
		Else
			AEval(aVldSC2, {|x,i| aVldSC2[i][6] := .F. })
		EndIf								

		BIXCriaLog({aVldACV, aVldSC5, aVldReg, aVldSB1, aVldSC2, aVldSH6}, cMsg) 
			 
		For nMoeda := 1 To Len(aMoedas)
			cMoeda := aMoedas[nMoeda]
		
			(cAlias)->( dbAppend() )
			
			BIXGravaLookUp(cAlias, aVldSH6) // Grava Lookup da dependência				
			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSC5) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência						
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
					
			(cAlias)->HLZ_MOEDA  := cMoeda  // Dimensão Moeda
			(cAlias)->HLZ_ITMPAI := BIXDoPkOrigem({{"B1_COD", (cAliasTRB)->C2_PRODUTO}}, "SB1") //Dimensão item pai
			(cAlias)->HLZ_GRPCLI := cGRPCLI // Dimensão Grupo de Cliente
					
			// Dimensão Tipo Item
			If SG1->( MsSeek( xFilial("SG1") + (cAliasTRB)->B1_COD) )
				If (cAliasTRB)->B1_TIPO == "MP"
					(cAlias)->HLZ_TIPITM := "3" // Matéria Prima
				Else
					(cAlias)->HLZ_TIPITM := "2" // Fabricado
				EndIf
			Else                                  	
				(cAlias)->HLZ_TIPITM := "1" // Comprado
			EndIf

			// Dimensão Depósito
			If aVldSC2[1][6]
				(cAlias)->HLZ_DEPOSI := BIXDoPkOrigem({{"B2_COD", ''},{"B2_LOCAL", (cAliasTRB)->C2_LOCAL}}, "SB2")
			Else
				(cAlias)->HLZ_DEPOSI := BIXDoPkOrigem({{"B2_COD", ''},{"B2_LOCAL", LK_EMPTY}}, "SB2")
			EndIf  
			
			(cAlias)->HLZ_SEQCIA := (cAliasTRB)->C2_SEQUEN  // Sequência da Ordem 
			(cAlias)->HLZ_PEDIDO := (cAliasTRB)->C2_PEDIDO  // Atributo Número do Pedido
			(cAlias)->HLZ_TIPSOB := DESC_EMPTY      // Tipo de Sobra (Não tem conceito para SD4.)
			(cAlias)->HLZ_ORDEM  := (cAliasTRB)->D4_OP      // Ordem de Produção 

			// Indicadores
			(cAlias)->HLZ_DTEMIS := (cAliasTRB)->C2_EMISSAO // Data de Emissão da Ordem
			(cAlias)->HLZ_DTTERM := (cAliasTRB)->C2_DATPRF  // Data de Término da Ordem   
			(cAlias)->HLZ_QCARTE := (cAliasTRB)->D4_QUANT   // Qtde Carteira
			(cAlias)->HLZ_QCRFMT := NUM_EMPTY       // Qtde Carteira UN FM
			(cAlias)->HLZ_QCRFCM := NUM_EMPTY       // Qtde Carteira UN FC
			
			If SB2->( MsSeek( xFilial("SB2") + (cAliasTRB)->D4_COD + (cAliasTRB)->B1_LOCPAD ) )
				(cAlias)->HLZ_VCRTMP := (cAliasTRB)->D4_QUANT * & ("SB2->B2_CM" + cMoeda) // Indicador Vl Carteira Matéria Prima
			EndIf
		Next nMoeda
		(cAliasTRB)->( dbSkip() ) 
	EndDo

	BIXLogMsgRej("BIXCartMatPrma", GetMsg(ID_MSGFINET))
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
@since   20/10/2014
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cAliasTRB, cDataDe, cDataAte )
	Local cQuery		:= ""
	Local cBeginDate	:= ""
	Local cConcat		:= If ( "MSSQL" $ TCGetDB(), "+", "||" ) 

	//-------------------------------------------------------------------
	// Define a partir de qual período a matéria prima será considerada.  
	//-------------------------------------------------------------------	
	cBeginDate	:= BIXIniDate(cDataDe, PARM_CARTMP)

	cQuery := "SELECT D4_COD, D4_OP, D4_QUANT, SD4.R_E_C_N_O_ ID, " + ;
		"C2_PEDIDO, C2_PRODUTO, C2_LOCAL, C2_SEQUEN, C2_EMISSAO, C2_DATPRF, " + ; 
		"B1_COD, B1_TIPO, B1_GRUPO, B1_LOCPAD " + ;
		"FROM " + RetSQLName("SD4") + " SD4 " + ;
			"INNER JOIN " + RetSQLName("SB1") + " SB1 " + ;
			"ON B1_FILIAL = '" + xFilial("SB1") + "' " + ;
				"AND B1_COD = D4_COD " + ;
				"AND SB1.D_E_L_E_T_= ' ' " + ;
			"INNER JOIN " + RetSQLName("SC2") + " SC2 " + ;
			"ON C2_FILIAL = '" + xFilial("SC2") + "' " + ;
				"AND C2_NUM " + cConcat + " C2_ITEM " + cConcat + " C2_SEQUEN " + cConcat + " C2_ITEMGRD = D4_OP " + ;
				"AND C2_EMISSAO >= '" + cBeginDate + "' " + ;
				"AND C2_EMISSAO <= '" + cDataAte + "' " + ;
				"AND C2_QUJE > 0 " + ;
				"AND C2_QUANT <> C2_QUJE " + ; 
				"AND C2_DATRF = ' ' " + ;
				"AND SC2.D_E_L_E_T_= ' ' " + ;
		"WHERE D4_FILIAL = '" + xFilial("SD4") + "' " + ;
		"AND D4_QUANT <> 0 " + ;
		"AND SD4.D_E_L_E_T_ = ' ' " + ;
		"ORDER BY D4_FILIAL, D4_COD, D4_OP"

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
