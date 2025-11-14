#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPoder3
Extrator para a tabela fato Estoque - Poder de Terceiro do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P11 
@since   11/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------             
function BIXPoder3(aParam)
	
	// processa a tabela de Estoque - Poder de Terceiro
	BIXPoder3():BIXPoder3(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPoder3
Classe do extrator para a tabela fato Estoque - Poder de Terceiro do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   11/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXPoder3 from BIXProcess
	
	method BIXPoder3() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPoder3
Construtor do extrator para a tabela fato Estoque - Poder de Terceiro do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   11/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXPoder3(aParam) class BIXPoder3
	Local aFKs 	 := {}

	aAdd( aFKs, {"HQZ_FAMCOM"	, "ACU"    } )  
	aAdd( aFKs, {"HQZ_GRPEST"	, "SBM"    } )
	aAdd( aFKs, {"HQZ_ITEM"		, "SB1"    } )
	aAdd( aFKs, {"HQZ_CLIENT"	, "SA1"    } )
	aAdd( aFKs, {"HQZ_FORNEC"	, "SA2"    } )

	::BIXProcess(aParam, aFKs, "HQZ")
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   11/11/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPoder3
	Local aVldSA2    := {}
	Local aVldSA1    := {}
	Local aVldACV    := {}
	Local aVldSB1    := {}
	Local aVldHQZ    := {}
	Local aAreaSB6   := {}
	Local aMoedas    := BIXGetMoeFato(::cTabStage)  
	Local cMoeda     := ""   
	Local cMsg       := ""              
	Local cFilter    := ""  
	Local nInd       := 1 
	Local dDataDigit := CToD("//")
	Local cGRPCLI    := LK_EMPTY
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA2)
	aAdd(aVldSA2, { "SA2" , 1 , {"SB6->B6_CLIFOR", "SB6->B6_LOJA"}  , ID_MSGFORNE , {"A2_COD", "A2_LOJA"} , .T. } ) // Dimensão Fornecedor
	aAdd(aVldSA2, { "SX5" , 1 , {"'Y7'", "SA2->A2_GRUPO"} 		    , ID_MSGGRUFR , {"HQZ_GRPFOR"}        , .T. } ) // Dimensão Grupo Fornecedor
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSA1, { "SA1" , 1 , {"SB6->B6_CLIFOR", "SB6->B6_LOJA"}  , ID_MSGCLIEN , {"A1_COD","A1_LOJA"}  , .T. } ) // Dimensão Cliente
	           
	// Array contendo as informações de validação dos LooSkups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}                 , ID_MSGFAMCO , {"ACU_COD"}           , .T. } ) // Dimensão Familia Comercial
	              
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"SB6->B6_PRODUTO"}                 , ID_MSGITEM  , {"B1_COD"}            , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"}             , ID_MSGFAMMA , {"HQZ_FAMMAT"}        , .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}                   , ID_MSGGRUES , {"BM_GRUPO"}          , .T. } ) // Dimensão Grupo de Estoque
	
	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldHQZ, { "SB2" , 2 , {"SB6->B6_LOCAL"}                   , ID_MSGDEPOS , {"HQZ_DEPOSI"}        , .T. , Nil} ) // Dimensão Depósito

	ChkFile("SB6")         // Saldo em Poder de Terceiros 
	SB6->( dbSetOrder(1) ) // B6_FILIAL + B6_PRODUTO + B6_CLIFOR + B6_LOJA + B6_IDENT    
	
	cFilter += " DTOS(B6_EMISSAO) >= '" + cDataDe + "' "
	cFilter += " .AND. DTOS(B6_EMISSAO) <= '" + cDataAte + "' "
	cFilter += " .AND. B6_FILIAL == '" + xFilial("SB6") + "' "	    
	
	SB6->( DBSetFilter ( {|| &cFilter}, cFilter) )
	SB6->( dbGoTop() )
	
	ChkFile("SA1")         // Cliente
	SA1->( dbSetOrder(1) ) // A1_FILIAL + A1_COD + A1_LOJA
	
	ChkFile("SA2")         // Fornecedor
	SA2->( dbSetOrder(1) ) // A2_FILIAL + A2_COD + A2_LOJA
	
	ChkFile("ACV")         // Categoria X Grupo ou Produto
	ACV->( dbSetOrder(5) ) //// ACV_FILIAL + ACV_CODPRO + ACV_CATEGO 
	
	ChkFile("SB1")         // Descrição Genérica do Produto
	SB1->( dbSetOrder(1) ) // B1_FILIAL + B1_COD

	BIXLogMsgRej("BIXPoder3", GetMsg(ID_MSGINIEXTR) + " SB6." + CRLF)

	While SB6->(! EoF() ) 
		cMsg := GetMsg(ID_MSGANEPT) + SB6->B6_IDENT + " Recno: " + AllTrim(Str(SB6->(Recno()))) // Mensagem para LOG inicial de registro

		cGRPCLI	:= LK_EMPTY
				  
		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//-------------------------------------------------------------------		
		BIXVldIntegridade( cAlias, @aVldSB1, "SB1", xFilial("SB1") + SB6->B6_PRODUTO )  		
   		BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + SB6->B6_PRODUTO )  		

		If SB6->B6_TPCF == "C" 
		 	If ( BIXVldIntegridade( cAlias, @aVldSA1, "SA1", xFilial("SA1") + SB6->B6_CLIFOR + SB6->B6_LOJA ) )
				cGRPCLI := BIXVldCbx( SA1->A1_TIPO, "A1_TIPO" ) 
			EndIf 
			
			AEval(aVldSA2,{|x,i| aVldSA2[i][6] := .F. })
		Else   
			BIXVldIntegridade( cAlias, @aVldSA2, "SA2", xFilial("SA2") + SB6->B6_CLIFOR + SB6->B6_LOJA )		
			AEval(aVldSA1,{|x,i| aVldSA1[i][6] := .F. })
		EndIf

		// Realiza validação de integridade referencial, das dimensões informadas no array aVldHQZ  
		If (SB6->B6_TIPO == "D" .And. SB6->B6_PODER3 == "D") .Or. ;
		   (SB6->B6_TIPO == "E" .And. SB6->B6_PODER3 == "D") 
			AEval(aVldHQZ,{|x,i| aVldHQZ[i][7] := Nil })
			BIXVldIntegridade(cAlias, @aVldHQZ)  
		Else
			AEval(aVldHQZ,{|x,i| aVldHQZ[i][6] := .F. })
			AEval(aVldHQZ,{|x,i| aVldHQZ[i][7] := 0 })
		EndIf
      	
		// Tratamento para gerar o Log correto conforme cliente ou fornecedor
		If SB6->B6_TPCF == "C"
			BIXCriaLog({aVldHQZ, aVldSB1, aVldACV, aVldSA1} , cMsg)   
		Else
			BIXCriaLog({aVldHQZ, aVldSB1, aVldACV, aVldSA2} , cMsg)   
		EndIf                                                             
		
		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd]
		
			(cAlias)->( dbAppend() )     

			BIXGravaLookUp(cAlias, aVldACV) // Realiza gravação dos campos Empty e LookUp.	  
			BIXGravaLookUp(cAlias, aVldSB1) // Realiza gravação dos campos Empty e LookUp.	  
			BIXGravaLookUp(cAlias, aVldSA1) // Realiza gravação dos campos Empty e LookUp.	  
			BIXGravaLookUp(cAlias, aVldSA2) // Realiza gravação dos campos Empty e LookUp.	  
			
			(cAlias)->HQZ_MOEDA  := cMoeda  // Dimensão Moeda	
			(cAlias)->HQZ_DATA   := IIf(!Empty(SB6->B6_DTDIGIT),SB6->B6_DTDIGIT,DATE_EMPTY)   // Data do Movimento do Estoque      
			(cAlias)->HQZ_GRPCLI := cGRPCLI // Dimensão Grupo de Cliente
			
			// Dimensão Tipo Movimento                   
			Do Case
				Case SB6->B6_TIPO == "D" .And. SB6->B6_PODER3 == "R"                       
					(cAlias)->HQZ_TIPMOV  := "3"
				Case SB6->B6_TIPO == "D" .And. SB6->B6_PODER3 == "D"
					(cAlias)->HQZ_TIPMOV  := "2"
				Case SB6->B6_TIPO == "E" .And. SB6->B6_PODER3 == "R"
					(cAlias)->HQZ_TIPMOV  := "3"
				Case SB6->B6_TIPO == "E" .And. SB6->B6_PODER3 == "D"
					(cAlias)->HQZ_TIPMOV  := "2"     
			EndCase
			
			// Dimensão Tipo Item
			If aVldSB1[2][6] .And. SB1->B1_TIPO == "MP"
				(cAlias)->HQZ_TIPITM := "3"
			Else
				If SG1->( MsSeek( xFilial("SG1") + SB6->B6_PRODUTO ))
					(cAlias)->HQZ_TIPITM := "2" 			
				Else
					(cAlias)->HQZ_TIPITM := "1"
				EndIf 
			EndIf

			// Dimensão Deposito
			If aVldHQZ[1][6]
				(cAlias)->HQZ_DEPOSI := BIXDoPkOrigem({{"B2_COD", ''},{"B2_LOCAL", SB6->B6_LOCAL}}, "SB2")
			Else
				(cAlias)->HQZ_DEPOSI := BIXDoPkOrigem({{"B2_COD", ''},{"B2_LOCAL", LK_EMPTY}}, "SB2")
			EndIf
						
			If SB6->B6_TIPO == "D"
				(cAlias)->HQZ_TPODER := "1" // Dimensão Tipo Poder de Terceiro
			ElseIf SB6->B6_TIPO == "E"
				(cAlias)->HQZ_TPODER := "2" // Dimensão Tipo Poder de Terceiro			
			EndIf	  		
			
			// Indicadores
			(cAlias)->HQZ_SERDOC := DESC_EMPTY        // Série do Documento
			(cAlias)->HQZ_QTPODE := SB6->B6_QUANT     // Qtde. Poder
			(cAlias)->HQZ_NUMDOC := SB6->B6_IDENT     // Número do Documento 
			(cAlias)->HQZ_VLPODE := BIXConvMoeda( SB6->B6_CUSTO1  , 1 , cMoeda, SB6->B6_DTDIGIT ) // Vl Custo Unitário   
			
			// Tempo Poder  
			If SB6->B6_TIPO == "E"
				If (SB6->B6_TIPO == "D" .And. SB6->B6_PODER3 == "R") .OR. ;
				   (SB6->B6_TIPO == "E" .And. SB6->B6_PODER3 == "R")
				   (cAlias)->HQZ_QDPODE := 0
				Else
					dDataDigit := SB6->B6_DTDIGIT
					aAreaSB6 := SB6->(GetArea())
					
					SB6->(DbSetOrder(3)) 
					If SB6->( MsSeek( xFilial("SB6") + SB6->B6_IDENT + SB6->B6_PRODUTO + "D" ))
						(cAlias)->HQZ_QDPODE := SB6->B6_DTDIGIT - dDataDigit
					EndIf   
					
					RestArea(aAreaSB6)
				EndIf
			Else
				If (SB6->B6_TIPO == "D" .And. SB6->B6_PODER3 == "D") .OR. ;
				   (SB6->B6_TIPO == "E" .And. SB6->B6_PODER3 == "D")
				   (cAlias)->HQZ_QDPODE := 0
				Else
					dDataDigit := SB6->B6_DTDIGIT
					aAreaSB6 := SB6->(GetArea())
					
					SB6->(DbSetOrder(3)) 
					If SB6->( MsSeek( xFilial("SB6") + SB6->B6_IDENT + SB6->B6_PRODUTO + "R" ))
						(cAlias)->HQZ_QDPODE := SB6->B6_DTDIGIT - dDataDigit
					EndIf   
					
					RestArea(aAreaSB6)
				EndIf
			EndIf
		Next nInd
		SB6->( dbSkip() )               
	EndDo         

	BIXLogMsgRej("BIXPoder3", GetMsg(ID_MSGFINET) + " SB6.")
	SB6->( DBClearFilter() ) 
	
Return