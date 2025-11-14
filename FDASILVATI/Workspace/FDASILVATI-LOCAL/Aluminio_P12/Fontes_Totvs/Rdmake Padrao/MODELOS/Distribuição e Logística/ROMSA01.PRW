#INCLUDE "PROTHEUS.CH"
#Include "TBICONN.ch"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º ROMSA01 º Autor º  Caio Murakami   º Data º 22.11.11      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Programa  º Job para Notas fiscais de saída dos pedidos de venda 	  º±±    
                vindos da LOGIX											  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe   º ROMSA01()                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametrosº aParam[1] = Empresa        								  º±±
±±º				 aParam[2] = Filial				 						  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno   º Nil                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       º SIGAFAT                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User FUNCTION  ROMSA01(aParam)

Local cAliasQry := ""
Local cNota     := ""
Local cSerie    := "" 
Local cQuery    := ""

Local aPvlNfs   := {} //-- Array com os itens a serem gerados
Local aBloqueio := {} //-- Array com os itens bloqueados
Local aNotas    := {}

Local nX        := 0
Local nItemNf   := 0  

  

	RPCSetType(3)
	PREPARE ENVIRONMENT	EMPRESA AllTrim(aParam[1]) FILIAL AllTrim(aParam[2]) MODULO 'FAT' 
		
		DbSelectArea("SC5") 
		DbSelectArea("SC9")
		SC5->(DbSetOrder(1))
		SC9->(DbSetOrder(1))
		
		cAliasQry := GetNextAlias()
		cQuery := " SELECT  SC5.C5_NUM, SC5.C5_CLIENT, SC5.C5_LIBEROK , SC5.R_E_C_N_O_ " 
		If SC5->(FieldPos("C5_FECENT"))>0
			cQuery += " , SC5.C5_FECENT"
		EndIf
		cQuery += "	FROM " + RetSqlName("SC5") + " SC5 " 
		cQuery += " WHERE SC5.C5_FILIAL  = '"+ xFilial('SC5')+"' "	
		cQuery += "	AND SC5.C5_NOTA      = ' ' "
		If SC5->(FieldPos("C5_ORIGEM")) > 0
	  		cQuery += "	AND SC5.C5_ORIGEM    = 'LOGIX' "  
		EndIf
		cQuery += "	AND SC5.D_E_L_E_T_   = ' ' "
		cQuery := 	ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)
      
      //-- Indica a série a ser utilizada
      cSerie   := SuperGetMv("ES_NFSERIE",.F.,"A") 
		
		//-- Verifica conforme o numero de serie , qual a quantidade maxima de itens por nota fiscal
		nItemNf  := a460NumIt(cSerie)  
		
		
		While (cAliasQry)->(!Eof()) 		   
		   SC5->(DbGoTo((cAliasQry)->R_E_C_N_O_))	
		   
		   If Empty((cAliasQry)->C5_LIBEROK) 
			   Ma410LbNfs(2,@aPvlNfs,@aBloqueio) 
			EndIf   
				 
		   If SC9->(MsSeek(xFilial("SC5")+(cAliasQry)->C5_NUM))
		   	While SC9->( C9_FILIAL + C9_PEDIDO ) == xFilial("SC5")+(cAliasQry)->C5_NUM 
		   	
			   	//-- APENAS ITENS NAO LIBERADOS E NAO FATURADOS
				   If !(SC9->C9_BLEST=='  '.And. SC9->C9_BLCRED=='  '.And.(SC9->C9_BLWMS>='05' .OR. SC9->C9_BLWMS='  ').And.;
				   	Iif(SC9->((FieldPos('C9_BLTMS') > 0)), Empty(SC9->C9_BLTMS), .T. )) ; //Item não Liberado  
				   	.And. !((SC9->C9_BLCRED =='10' .And. SC9->C9_BLEST  == '10').Or. SC9->C9_BLCRED =='ZZ' .And. SC9->C9_BLEST  == 'ZZ')                                                //Item não Faturado
				
				   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Parametros: ExpN1:  1 - Liberação                                     
						//                     2 - Rejeicao
						//					ExpN2:  Indica liberacao de credito
						//					ExpN3:  Indica liberacao de estoque                                         
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			   		a450Grava(1,.T.,.T.) //-- Rotina de liberação de credito e estoque para o item posicionado
			   		
			   	EndIf
			   	SC9->(dbSkip())
			   End
		   	
		   	If !Empty(SC5->C5_LIBEROK) 
		     		Ma410LbNfs(1,@aPvlNfs,@aBloqueio) //-- Prepara o documento de saida 	 
		   	EndIf 
		   EndIf
		   
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Geração do documento de saida                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 			
		   If !Empty(aPvlNfs) 
		   	aAdd(aNotas,{})
			   For nX := 1 To Len(aPvlNfs)  
			    	If Len(aNotas[Len(aNotas)])>= nItemNf
			    	  	aAdd(aNotas,{})
			    	EndIf
			    	aAdd(aNotas[Len(aNotas)],aClone(aPvlNfs[nX]))
				Next nX			  	
		  	
		  		/*
		  		±±³Parametros³ExpA1: Array com os itens a serem gerados                   ³±±
				±±³          ³ExpC2: Serie da Nota Fiscal                                 ³±±
				±±³          ³ExpL3: Mostra Lct.Contabil                                  ³±±
				±±³          ³ExpL4: Aglutina Lct.Contabil                                ³±±
				±±³          ³ExpL5: Contabiliza On-Line                                  ³±±
				±±³          ³ExpL6: Contabiliza Custo On-Line                            ³±±
				±±³          ³ExpL7: Reajuste de preco na nota fiscal                     ³±±
				±±³          ³ExpN8: Tipo de Acrescimo Financeiro                         ³±±
				±±³          ³ExpN9: Tipo de Arredondamento                               ³±±
				±±³          ³ExpLA: Atualiza Amarracao Cliente x Produto                 ³±±
				±±³          ³ExplB: Cupom Fiscal                                         ³±±
				±±³          ³ExpCC: Numero do Embarque de Exportacao                     ³±±
				±±³          ³ExpBD: Code block para complemento de atualizacao dos titu- ³±±
				±±³          ³       los financeiros.                                     ³±±
				±±³          ³ExpBE: Code block para complemento de atualizacao dos dados ³±±
				±±³          ³       apos a geracao da nota fiscal.                       ³±±
				±±³          ³ExpBF: Code Block de atualizacao do pedido de venda antes   ³±±
				±±³                  da geracao da nota fiscal                            ³±±
		  		*/
			  	Pergunte("MT460A",.F.)
			  	
			  	For nX := 1 To Len(aNotas) 	
			   	cNota := MaPvlNfs(aNotas[nX],cSerie, MV_PAR01==1,MV_PAR02==1,MV_PAR03==1,MV_PAR04==1,MV_PAR05==1,MV_PAR07,MV_PAR08,MV_PAR15==1,MV_PAR16==2) //-- Gera a NF de saida  
			   	If !Empty(cNota)
			   		ConOut("Nota fiscal " + cNota + " serie " +cSerie  + " para o pedido " + SC5->C5_NUM + " gerada com sucesso ")
			   	Else
			   		ConOut("Não foi possível gerar a Nota Fiscal para o pedido " +SC5->C5_NUM )
			   	EndIf
			   Next nX 
			   
			EndIf
		   
		   aPvlNfs  := {}
		   aBloquei := {}
		   aNotas   := {}
		   cNota    := ''
		   (cAliasQry)->(DbSkip()) 
		EndDo 
		(cAliasQry)->(dbCloseArea())
		DbSelectArea("SC5")
	   
   RESET ENVIRONMENT
	
Return NIL