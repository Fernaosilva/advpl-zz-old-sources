#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrevMatPrma
Extrator para a tabela fato Matéria-Prima - Prevista Extrator TOTVS B.I.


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
function BIXPrevMatPrma(aParam)
		
	// processa a tabela 
	BIXPrevMatPrma():BIXPrevMatPrma(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrevMatPrma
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
Class BIXPrevMatPrma from BIXProcess
	
	method BIXPrevMatPrma() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrevMatPrma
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
method BIXPrevMatPrma(aParam) class BIXPrevMatPrma  
	Local aFKs := {}
	
	aAdd( aFKs, {"HLV_GRPEST"	, "SBM"})
	aAdd( aFKs, {"HLV_ITEM"		, "SB1"})
	aAdd( aFKs, {"HLV_CLIENT"	, "SA1"})
	aAdd( aFKs, {"HLV_OPERA"	, "SG2"})
	aAdd( aFKs, {"HLV_FAMCOM"	, "ACU"})
	If AliasInDic("CC2")
		aAdd( aFKs, {"HLV_REGIAO", "CC2"} )
	EndIf
	aAdd( aFKs, {"HLV_PLANEJ"	, LK_EMPTY})  
	aAdd( aFKs, {"HLV_REFER"	, LK_EMPTY})
	aAdd( aFKs, {"HLV_LINHAP"	, LK_EMPTY})

	::BIXProcess(aParam, aFKs, "HLV")
	
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   18/11/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPrevMatPrma
	Local aVldSC2   := {}
	Local aVldACV   := {}
	Local aVldSC5   := {}
	Local aVldSB1   := {}
	Local aVldSH6   := {}
	Local aVldReg	 := {}
	Local aMoedas   := BIXGetMoeFato(::cTabStage)
	Local prevAlias := GetArea()
	Local cMoeda    := ""
	Local cMsg      := ""                    
	Local nMoeda    := 1 
	Local cGRPCLI   := LK_EMPTY
	
	Private cRetAlias := getNextAlias() 

	// Array contendo as informações de validação dos Lookups (Dependência do SC2)
	aAdd(aVldSC2, { "SB2" , 2 , {"(cRetAlias)->C2_LOCAL"}                     , ID_MSGDEPOS , {"HLV_DEPOSI"}       , .T. } ) // Dimensão Depósito

	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}                   , ID_MSGFAMCO , {"ACU_COD"}          , .T. } ) // Dimensão Familia Comercial
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSC5, { "SA1" , 1 , {"SC5->C5_CLIENTE","SC5->C5_LOJACLI"} , ID_MSGCLIEN , {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->D4_COD"}                       , ID_MSGITEM  , {"B1_COD"}           , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","(cRetAlias)->B1_TIPO"}               , ID_MSGFAMMA , {"HLV_FAMMAT"}       , .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"(cRetAlias)->B1_GRUPO"}                     , ID_MSGGRUES , {"BM_GRUPO"}         , .T. } ) // Dimensão Grupo de Estoque
	
	// Array contendo as informações de validação dos Lookups (Dependência do SH6)
	aAdd(aVldSH6, { "SG2" , 3 , {"SH6->H6_PRODUTO", "SH6->H6_OPERAC" , "SG2->G2_CODIGO"} , ID_MSGOPERA , {"G2_PRODUTO", "G2_OPERAC", "G2_CODIGO"} , .T. } ) // Dimensão Operação

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'","SA1->A1_EST"}, ID_MSGREGEO, {"HLV_REGIAO"}, .T. } ) // Dimensão Região

	DbSelectArea("SB1")
	SB1->( dbSetOrder(1) ) // Filial + B1_COD

	DbSelectArea("SC5")
	SC5->( dbSetOrder(1) ) // Filial + C5_NUM
    
	DbSelectArea("ACV")	
	ACV->( dbSetOrder(5) ) // Filial + ACV_CODPRO + ACV_CATEGO

	DbSelectArea("SB2")
	SB2->( dbSetOrder(1) )

	DbSelectArea("SH6")	
	SH6->( dbSetOrder(1) ) // Filial + H6_OP + H6_PRODUTO + H6_OPERAC + H6_SEQ + DTOS(H6_DATAINI) + H6_HORAINI + DTOS(H6_DATAFIN) + H6_HORAFIN

    BIXLogMsgRej("BIXPrevMatPrma", GetMsg(ID_MSGINIEXTR) + " SD4." + CRLF)
    
    BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	
	While (cRetAlias)->(! Eof() )

		// Considera apenas produtos que não são Mão de Obra	
		If IsProdMod((cRetAlias)->D4_COD)
			(cRetAlias)->( dbSkip() )
			Loop
		EndIf	
			
			cMsg := GetMsg(ID_MSGANREE) + (cRetAlias)->D4_OP + " Recno: " + AllTrim(Str((cRetAlias)->(Recno())))

			cGRPCLI	:= LK_EMPTY
			aVldReg[1][6] := .T.
				  		
	  		//-------------------------------------------------------------------
			// Verifica a integridade referencial das dimensões.  
			//-------------------------------------------------------------------
			If SC5->( MsSeek(xFilial("SC5") + (cRetAlias)->C2_PEDIDO ))	 
				If ( BIXVldIntegridade( cAlias, @aVldSC5, "SA1",xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI ) )			 
					cGRPCLI := BIXVldCbx( SA1->A1_TIPO, "A1_TIPO" )

					//-------------------------------------------------------------------
					// Valida o relacionamento com a região geográfica.  
					//-------------------------------------------------------------------
					aVldReg := BIXVldRegiao( 'SA1', 'HLV', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
					BIXVldIntegridade(cAlias, aVldReg )
				Else
					aVldReg[1][6] := .F.
				EndIf
			Else
				aVldReg[1][6] := .F.
			EndIf	

			BIXVldIntegridade(cAlias, aVldACV, "ACV", xFilial("ACV") + (cRetAlias)->C2_PRODUTO )
			BIXVldIntegridade(cAlias, aVldSH6, "SH6", xFilial("SH6") + (cRetAlias)->D4_OP + (cRetAlias)->D4_COD )
			BIXVldIntegridade(cAlias, aVldSB1)
			
			If aVldSB1[1][6] .AND. !Empty((cRetAlias)->C2_LOCAL)
				BIXVldIntegridade(cAlias, aVldSC2)
			Else
				AEval(aVldSC2, {|x,i| aVldSC2[i][6] := .F. })
			EndIf  			

			BIXCriaLog({aVldACV, aVldSC5, aVldSB1, aVldReg, aVldSC2, aVldSH6}, cMsg) 

			For nMoeda := 1 To Len(aMoedas)
				cMoeda := aMoedas[nMoeda]
		
				(cAlias)->( dbAppend() )
				
				BIXGravaLookUp(cAlias, aVldSH6) // Grava Lookup da dependência
				BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
				BIXGravaLookUp(cAlias, aVldSC5) // Grava Lookup da dependência
				BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência						
				BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
					
				(cAlias)->HLV_MOEDA  := cMoeda  // Dimensão Moeda
				(cAlias)->HLV_ITMPAI := BIXDoPkOrigem({{"B1_COD", (cRetAlias)->C2_PRODUTO}}, "SB1") // Dimensão Item Pai
				(cAlias)->HLV_GRPCLI := cGRPCLI // Dimensão Grupo de Cliente

				// Dimensão Tipo Item
				If !Empty((cRetAlias)->G1_COD)
					If (cRetAlias)->B1_TIPO == "MP"
						(cAlias)->HLV_TIPITM := "3" // Matéria Prima
					Else
						(cAlias)->HLV_TIPITM := "2" // Fabricado
					EndIf
				Else
					(cAlias)->HLV_TIPITM := "1" // Comprado
				EndIf					

				// Dimensão Depósito
				If aVldSC2[1][6]
					(cAlias)->HLV_DEPOSI := BIXDoPkOrigem({{"B2_COD", ''},{"B2_LOCAL", (cRetAlias)->C2_LOCAL}}, "SB2") 
				Else
					(cAlias)->HLV_DEPOSI := BIXDoPkOrigem({{"B2_COD", ''},{"B2_LOCAL", LK_EMPTY}}, "SB2")
				EndIf
									
				(cAlias)->HLV_TIPSOB := DESC_EMPTY     // Tipo de Sobra (Não tem conceito para SD4.)
				(cAlias)->HLV_PEDIDO := (cRetAlias)->C2_PEDIDO // Número do Pedido
				(cAlias)->HLV_SEQCIA := (cRetAlias)->C2_SEQUEN // Sequência da Ordem
				(cAlias)->HLV_ORDEM  := (cRetAlias)->D4_OP     // Ordem de Produção
				
				// Indicadores
				(cAlias)->HLV_DATA   := (cRetAlias)->C2_EMISSAO // Data de Emissão da Ordem
				(cAlias)->HLV_QPRPDR := (cRetAlias)->D4_QTDEORI // Qtde Padrão
				(cAlias)->HLV_QPDFMT := NUM_EMPTY       // Qtde Padrao UN FM
				(cAlias)->HLV_QPDFCM := NUM_EMPTY       // Qtde Padrao UN FC	

				(cAlias)->HLV_VPRPDR := (cRetAlias)->D4_QTDEORI * & ("(cRetAlias)->B2_CM" + cMoeda ) // Vl Padrão
				
			Next nMoeda			
		(cRetAlias)->( dbSkip() )
	EndDo

	BIXLogMsgRej("BIXPrevMatPrma", GetMsg(ID_MSGFINET))
	(cRetAlias)->(DbCloseArea()) // Remove filtro
	RestArea(prevAlias)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Criação da query do fluxo principal

@param cRetAlias Alias utilizado pela query
@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Daniele Lemos
@version P11 
@since   09/10/2015
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	Local cQuery 	:= ""
	
	cQuery := "SELECT D4_COD, D4_OP, D4_QTDEORI, SD4.R_E_C_N_O_ ID, " + ;
			"B1_COD, B1_TIPO, B1_GRUPO, B1_UM, B1_LOCPAD, " + ;
			"C2_NUM, C2_ITEM, C2_ITEMGRD, C2_LOCAL, C2_EMISSAO,  " + ;
		   	"C2_QUANT, C2_QUJE, C2_PEDIDO, C2_PRODUTO, C2_SEQUEN, " + ;
		   	"B2_COD, B2_LOCAL, B2_CM1, B2_CM2, B2_CM3, B2_CM4, B2_CM5, " + ;
		   	"(SELECT MAX(G1_COD) " + ;
				"FROM " + RetSqlName("SG1")+ " SG1 " + ;			
				"WHERE G1_FILIAL = '" + xFilial("SG1") + "' " + ; 
				"AND G1_COD = D4_COD " + ;
				"AND SG1.D_E_L_E_T_ = ' ') G1_COD " + ;
			"FROM " + RetSqlName("SD4")+ " SD4 " + ;
			"INNER JOIN " + RetSqlName("SB1") + " SB1 " + ;
				"ON B1_FILIAL = '" + xFilial("SB1") + "' " + ;
				"AND B1_COD = D4_COD " + ;
				"AND SB1.D_E_L_E_T_ = ' ' " + ;
			"INNER JOIN " + RetSqlName("SC2") + " SC2 " + ;
				"ON C2_FILIAL = '" + xFilial("SC2") + "' " + ;
				"AND C2_NUM || C2_ITEM || C2_SEQUEN || C2_ITEMGRD = D4_OP " + ;
				"AND C2_EMISSAO BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' " + ;
				"AND C2_QUANT > 0 " + ;
				"AND C2_QUJE = 0 " + ;
				"AND SC2.D_E_L_E_T_ = ' ' " + ;
			"LEFT JOIN " + RetSqlName("SB2") + " SB2 " + ;
				"ON B2_FILIAL = '" + xFilial("SB2") + "' " + ;
				"AND B2_COD = D4_COD " + ;
				"AND B2_LOCAL = B1_LOCPAD " + ;
				"AND SB2.D_E_L_E_T_ = ' ' " + ;
			"WHERE D4_FILIAL = '" + xFilial("SD4") + "' " + ;
				"AND SD4.D_E_L_E_T_ = ' ' " + ;
			"ORDER BY D4_FILIAL, D4_COD, D4_OP, D4_TRT, D4_LOTECTL, D4_NUMLOTE"
			
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)
	
	TcSetField( cRetAlias, "C2_EMISSAO", "D", 8, 0 ) 
Return NIL
		
			
