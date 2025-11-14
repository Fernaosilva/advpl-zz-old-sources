#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "tbiconn.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUCOM72 ³ AUTOR ³ Bruno Silva (MRC)     ³ DATA ³ 05/08/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina de eliminação de saldo automatica de ped compra     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³06/09/17³Ajuste na Rotina para entrar em producao      ³±±
±±³               ³        ³Chamado: 352278                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³15/09/17³Ajuste nos parametros da Rotina               ³±±
±±³               ³        ³Chamado: 352278                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³15/09/17³ Melhoria na Rotina de elimina residuo        ³±±
±±³               ³        ³ Chamado: 369124                              ³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³William Rodrig ³09/03/18³ #372551 - Ajustado para agrupar os aprovador ³±±
±±³               ³        ³ e solicitante permitindo envio de email com  ³±±
±±³               ³        ³ menor frequencia garantido maior velocidade  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCOM72()

Local lWeb := .F.

//VERIFICA SE ESTA RODANDO VIA MENU OU SCHEDULE
If Select("SX6") == 0
	lWeb := .T.
	RpcSetType(3)
	RpcSetEnv("01", "01")
EndIf

PRIVATE _cQuery   := ""

Private dDialimA := GetMv("CE_DDTLIM")
Private dDiaENTA := GetMv("CE_DDTENT")

PRIVATE dDatalim := DaySub( dDataBase , dDialimA )
PRIVATE dDataEnt := DaySub( dDataBase , dDiaENTA )

  if dDialimA > 0 .OR. !EMPTY(dDialimA)
	/*
	//#372551.bo - William Rodrigues
	_cQuery  := "SELECT * "
	_cQuery  += " FROM (SELECT DISTINCT C7.C7_FILIAL,C7.C7_NUM,C7.R_E_C_N_O_,C7.C7_ITEM,C7_QUANT,C7_QUJE,C7_PRODUTO,C7_LOCAL,C7_USER COMPRADOR,C7.C7_EMISSAO, "
	_cQuery  += "       CASE "
	_cQuery  += "         WHEN NVL((SELECT CR_DATALIB  FROM ALUMINIO.SCR010 WHERE CR_NUM=C7_NUM AND  C7_FILIAL= CR_FILIAL AND CR_TIPO='PC' AND D_E_L_E_T_=' '  AND CR_NIVEL='01' AND CR_VALLIB>0),0) =0 "
	_cQuery  += "           THEN C7.C7_EMISSAO "
	_cQuery  += "       ELSE "
	_cQuery  += "         NVL((SELECT CR_DATALIB  FROM ALUMINIO.SCR010 WHERE CR_NUM=C7_NUM AND  C7_FILIAL= CR_FILIAL AND CR_TIPO='PC' AND D_E_L_E_T_=' '  AND CR_NIVEL='01' AND CR_VALLIB>0),0) "
	_cQuery  += "       END DATA_CONSIDERAR "
	_cQuery  += "        FROM ALUMINIO.SC7010 C7 "
	_cQuery  += "       WHERE C7.D_E_L_E_T_=' ' "
	_cQuery  += "         AND C7.C7_EMISSAO <'"+ DTOS(dDatalim)+" ' "
	_cQuery  += "         AND C7_ORIGEM <> 'EICPO400' "
	_cQuery  += "         AND C7.C7_CONAPRO ='B' "
	_cQuery  += "         AND C7_RESIDUO = ' ' "
	_cQuery  += "         AND C7_TIPO = '1') BASE "
	_cQuery  += " WHERE BASE.DATA_CONSIDERAR < '"+ DTOS(dDatalim)+"' "
	_cQuery  += " ORDER BY BASE.C7_FILIAL, BASE.C7_NUM "
	//#372551.eo - William Rodrigues
	*/ 
	//#372551.bn - William Rodrigues
	_cQuery  := " SELECT C7_FILIAL, C7_NUM, C7_ITEM, C7_PRODUTO, C7_DESCRI, A2_NREDUZ,					" + CRLF
	_cQuery  += "	C7_LOCAL, C7_QUANT, C7_QUJE, C7_CRWSOLI SOLICITANTE, C7_USER COMPRADOR, C7_EMISSAO, " + CRLF
	_cQuery  += "	NVL(CR.CR_DATALIB,C7_EMISSAO) CR_DATALIB      										" + CRLF
	_cQuery  += " FROM " + RetSqlName("SC7") + " C7        												" + CRLF
	
	_cQuery  += " INNER JOIN " + RetSqlName("SA2") + " A2												" + CRLF 
	_cQuery  += " ON ( 								           											" + CRLF
	_cQuery  += "  A2.A2_COD = C7.C7_FORNECE     														" + CRLF
	_cQuery  += "  AND A2.A2_LOJA = C7.C7_LOJA 															" + CRLF
	_cQuery  += "  AND A2.D_E_L_E_T_ <> '*'               												" + CRLF
	_cQuery  += "  ) 
   
	_cQuery  += " LEFT JOIN " + RetSqlName("SCR") + " CR										" + CRLF 
	_cQuery  += " ON ( CR.CR_FILIAL = C7.C7_FILIAL           											" + CRLF
	_cQuery  += "  AND CR.CR_NUM = C7.C7_NUM     														" + CRLF
	_cQuery  += "  AND CR.CR_TIPO = 'PC'      															" + CRLF
	_cQuery  += "  AND CR.D_E_L_E_T_ <> '*'               												" + CRLF
	_cQuery  += "  AND CR.CR_NIVEL = '01'                    											" + CRLF
	_cQuery  += "  AND CR.CR_VALLIB > 0																	" + CRLF
	_cQuery  += "  AND CR_DATALIB < '" + DTOS(dDatalim) + "' 											" + CRLF
	_cQuery  += "  ) 																					" + CRLF

	_cQuery  += " WHERE  C7.C7_EMISSAO < '" + DTOS(dDatalim) + "'      									" + CRLF
	_cQuery  += "  AND C7.C7_ORIGEM <> 'EICPO400'    													" + CRLF
	_cQuery  += "  AND C7.C7_CONAPRO ='B'                                                               " + CRLF        	
	_cQuery  += "  AND C7.C7_TIPO = '1'                                                                 " + CRLF
	_cQuery  += "  AND C7.C7_RESIDUO = ' '                                                              " + CRLF
	_cQuery  += "  AND C7.D_E_L_E_T_ <> '*'                                                             " + CRLF  
	
	_cQuery  += " ORDER BY C7_CRWSOLI, C7_USER                                                          " + CRLF
	//#372551.en - William Rodrigues

	Memowrite("\system\Query\ALUCOM72_BLQ.sql",_cQuery)
                                      
   IF !lWeb
   		U_AALUCM72( _cQuery , 1 , lWeb )
   ELSE
	   Processa({||U_AALUCM72( _cQuery , 1 , lWeb )}, "Consultando os Pedidos...", "") //#372551.n - William Rodrigues
   ENDIF
   
  endif

  if dDiaENTA > 0 .OR. !EMPTY(dDiaENTA)    
    
  /*
  //#372551.bo - William Rodrigues
   	_cQuery  := "SELECT C7_FILIAL, C7_NUM, R_E_C_N_O_, C7_ITEM, C7_QUANT, C7_QUJE, C7_PRODUTO, C7_LOCAL, C7_USER COMPRADOR, C7_EMISSAO, C7_DATPRF  DATA_CONSIDERAR "
   	_cQuery  += "FROM ALUMINIO.SC7010 BASE "
	_cQuery  += "WHERE D_E_L_E_T_=' ' "
	_cQuery  += "AND C7_DATPRF < '" + dtos(dDataEnt) + "' "
	_cQuery  += "AND C7_RESIDUO = ' ' "
	_cQuery  += "AND C7_ORIGEM <> 'EICPO400' "
	_cQuery  += "AND C7_CONAPRO = 'L' "
	_cQuery  += "AND C7_QUJE = 0 "
	_cQuery  += "AND C7_TIPO = '1' "
   	_cQuery  += "ORDER BY BASE.C7_FILIAL, BASE.C7_NUM "
 //#372551.eo - William Rodrigues
 */
 //#372551.bn - William Rodrigues
	_cQuery  := " SELECT C7_FILIAL, C7_NUM, C7_ITEM, C7_PRODUTO, C7_DESCRI, A2_NREDUZ,   				" + CRLF
	_cQuery  += "	C7_LOCAL, C7_QUANT, C7_QUJE, C7_CRWSOLI SOLICITANTE, C7_USER COMPRADOR, C7_EMISSAO, " + CRLF
	_cQuery  += "	NVL(CR.CR_DATALIB,C7_EMISSAO) CR_DATALIB      										" + CRLF
   	_cQuery  += " FROM " + RetSqlName("SC7") + " C7        												" + CRLF
   
   	_cQuery  += " INNER JOIN " + RetSqlName("SA2") + " A2												" + CRLF 
	_cQuery  += " ON ( 								           											" + CRLF
	_cQuery  += "  A2.A2_COD = C7.C7_FORNECE     														" + CRLF
	_cQuery  += "  AND A2.A2_LOJA = C7.C7_LOJA 															" + CRLF
	_cQuery  += "  AND A2.D_E_L_E_T_ <> '*'               												" + CRLF
	_cQuery  += "  ) 
   
	_cQuery  += " LEFT JOIN " + RetSqlName("SCR") + " CR												" + CRLF 
	_cQuery  += " ON ( CR.CR_FILIAL = C7.C7_FILIAL           											" + CRLF
	_cQuery  += "  AND CR.CR_NUM = C7.C7_NUM     														" + CRLF
	_cQuery  += "  AND CR.CR_TIPO = 'PC'      															" + CRLF
	_cQuery  += "  AND CR.D_E_L_E_T_ <> '*'               												" + CRLF
	_cQuery  += "  AND CR.CR_NIVEL = '02'                    											" + CRLF
	_cQuery  += "  AND CR.CR_VALLIB > 0																	" + CRLF
	_cQuery  += "  ) 																					" + CRLF

	_cQuery  += " WHERE  C7_DATPRF < '" + dtos(dDataEnt) + "'       									" + CRLF
	_cQuery  += "  AND C7.C7_ORIGEM <> 'EICPO400'    													" + CRLF
	_cQuery  += "  AND C7.C7_CONAPRO ='L'                                                               " + CRLF        	
	_cQuery  += "  AND C7.C7_TIPO = '1'                                                                 " + CRLF
	_cQuery  += "  AND C7.C7_RESIDUO = ' '                                                              " + CRLF
	_cQuery  += "  AND C7.C7_QUJE = 0 																	" + CRLF
	_cQuery  += "  AND C7.D_E_L_E_T_ <> '*'                                                             " + CRLF  
	
	_cQuery  += " ORDER BY C7_CRWSOLI, C7_USER                                                          " + CRLF
		
  //#372551.en - William Rodrigues
 
	Memowrite("\system\Query\ALUCOM72_LIB.sql",_cQuery)
         
  IF !lWeb
	Processa({||U_AALUCM72( _cQuery , 2 , lWeb )}, "Consultando os Pedidos...", "") //#372551.n - William Rodrigues
  Else 
  	U_AALUCM72( _cQuery , 2 , lWeb )	
  Endif	
  
  endif
If lWeb
	RpcClearEnv()
ELSE
	APMsgInfo("Execução da Rotina realizada com Sucesso!","ALUCOM72 - Finalizado") //#372551.n - William Rodrigues
EndIf

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUCOM72A³ AUTOR ³ Ricardo Lima          ³ DATA ³ 06/09/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina de eliminação de saldo automatica de ped compra     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function AALUCM72( _cQuery , nOpc , lWeb )

Local cNomeComp  := ""
Local cMailComp  := ""
Local cMailSolic := ""
Local _cMensag   := ""
Local _cAssunto  := ""     
Local _aEMAIL	 := {}
PRIVATE _cQueryU := ""

    
	If Select("TRBELS") > 0
 		TRBELS->(dbCloseArea())
	EndIf

	//Memowrite("ALUCOM72"+alltrim(str(nOpc))+".SQL",_cQuery)
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBELS", .F., .F. )
    
	If TRBELS->(Eof())
		TRBELS->(dbCloseArea())
		Return
	EndIf
	
	
    DbSelectArea("TRBELS")
    TRBELS->(DbGoTop())                     
    
    _cChave	:= ALLTRIM(TRBELS->SOLICITANTE) + ALLTRIM(TRBELS->COMPRADOR)		//#372551.n - William Rodrigues
    
    DO While TRBELS->(!Eof())
      
     /*
	 //#372551.bo - William Rodrigues
	 
	  DbSelectArea("SC7")
  	  DbSetOrder(1)
	  if DbSeek( TRBELS->C7_FILIAL + TRBELS->C7_NUM + TRBELS->C7_ITEM )
	 		
 			DbSelectArea("SC7")
 			DbSetOrder(4)
  	   		IF DbSeek(TRBELS->C7_FILIAL + TRBELS->C7_PRODUTO + TRBELS->C7_NUM + TRBELS->C7_ITEM)
	   			Reclock("SC7",.F.)
	   				SC7->C7_RESIDUO := "S"
	   				SC7->C7_OBS     := "ELIMINADO RESIDUO AUTOMATICAMENTE"
	   			MsUnlock()

	   			_cQueryU := " UPDATE ALUMINIO.SCR010 SET D_E_L_E_T_ = '*' WHERE CR_NUM = '" + TRBELS->C7_NUM + "' AND CR_FILIAL = '" + TRBELS->C7_FILIAL + "' AND D_E_L_E_T_ = ' ' "
	   			TCSQLExec(_cQueryU)

	   			DbSelectArea("SB2")
	   			DbSetOrder(1)
	   			IF DbSeek( TRBELS->C7_FILIAL + TRBELS->C7_PRODUTO + TRBELS->C7_LOCAL )
	   				Reclock("SB2",.F.)
	   				 if (SB2->B2_SALPEDI - ( TRBELS->C7_QUANT - TRBELS->C7_QUJE ) ) < 0
	   				  SB2->B2_SALPEDI := 0
	   				 else
	   				   SB2->B2_SALPEDI := SB2->B2_SALPEDI - ( TRBELS->C7_QUANT - TRBELS->C7_QUJE )
	   				 endif
	   				MsUnlock()
  	   		 	ENDIF
			EndIf
	
	   		
	   		cNomeComp := Alltrim(UsrFullName(TRBELS->COMPRADOR))
			cMailComp := Alltrim(UsrRetMail(TRBELS->COMPRADOR))

			cMailSolic := Alltrim(UsrRetMail(SC7->C7_CRWSOLI))
			
			_cMensag := "Prezados(as) <br><br> "
			_cMensag += "O pedido de compra de número "+TRBELS->C7_NUM+", teve seu saldo a ser atendido eliminado.<br>"
			if nOpc = 1
			 _cMensag += "A rotina de eliminação de residuo automatica se propoe a eliminar residuos de pedidos com mais de "+ str(dDialimA) +" dias de pendencia de aprovação.<br><br>"
			else
			 _cMensag += "A rotina de eliminação de residuo automatica se propoe a eliminar residuos de pedidos com mais de "+ str(dDiaENTA) +" Aguardando a Entrega.<br><br>"
			endif
			_cMensag += "--------------------------------------------------------------------------------------------------------<br><br>"
			_cMensag += "Emissao do pedido: "+RIGHT(TRBELS->C7_EMISSAO,2)+"/"+RIGHT(LEFT(TRBELS->C7_EMISSAO,6),2)+"/"+LEFT(TRBELS->C7_EMISSAO,4)
			if nOpc = 1
			_cMensag += "<br>Aprov em nível 1 : "+IIF(TRBELS->DATA_CONSIDERAR == TRBELS->C7_EMISSAO," Inexistente ",RIGHT(TRBELS->DATA_CONSIDERAR,2)+"/"+RIGHT(LEFT(TRBELS->DATA_CONSIDERAR,6),2)+"/"+LEFT(TRBELS->DATA_CONSIDERAR,4))
			endif
			_cMensag += "<br>--------------------------------------------------------------------------------------------------------<br>"
			_cMensag += "Data: " + DtoC(date()) + " Hora: " + Time() + "<br>"
			_cMensag += "Mensagem gerada automaticamente pelo Gerenciador de Mensagens do Protheus <br>"
			_cMensag += "--------------------------------------------------------------------------------------------------------<br><br>"
			_cMensag += "Att"

			_cAssunto :=  "Eliminação de Residuo Automatica Filial-"+TRBELS->C7_FILIAL+" Pedido: "+TRBELS->C7_NUM

			if lWeb
			 U_EnviaEml( cMailComp , cMailSolic ,_cAssunto, _cMensag ,, .F. )
			else
			 Processa({||U_EnviaEml( cMailComp , cMailSolic ,_cAssunto, _cMensag ,, .F. )}, "Envio de E-Mail", "")
			endif
            
			
	  //#372551.eo - William Rodrigues
	 */                                                                                                                     
	   	  
	   		//#372551.bn - William Rodrigues         
	   		DbSelectArea("SC7")
 			DbSetOrder(4)
  	   		IF DbSeek(TRBELS->C7_FILIAL + TRBELS->C7_PRODUTO + TRBELS->C7_NUM + TRBELS->C7_ITEM)
	   			Reclock("SC7",.F.)
	   				SC7->C7_RESIDUO := "S"
	   				SC7->C7_OBS     := "ELIMINADO RESIDUO AUTOMATICAMENTE"
	   			MsUnlock()

	   			_cQueryU := " UPDATE ALUMINIO.SCR010 SET D_E_L_E_T_ = '*' WHERE CR_NUM = '" + TRBELS->C7_NUM + "' AND CR_FILIAL = '" + TRBELS->C7_FILIAL + "' AND D_E_L_E_T_ = ' ' "
	   			TCSQLExec(_cQueryU)

	   			DbSelectArea("SB2")
	   			DbSetOrder(1)
	   			IF DbSeek( TRBELS->C7_FILIAL + TRBELS->C7_PRODUTO + TRBELS->C7_LOCAL )
	   				Reclock("SB2",.F.)
	   				 if (SB2->B2_SALPEDI - ( TRBELS->C7_QUANT - TRBELS->C7_QUJE ) ) < 0
	   				  SB2->B2_SALPEDI := 0
	   				 else
	   				   SB2->B2_SALPEDI := SB2->B2_SALPEDI - ( TRBELS->C7_QUANT - TRBELS->C7_QUJE )
	   				 endif
	   				MsUnlock()
  	   		 	ENDIF
		
		   		// Quando Sollicitante + Comprador for diferente dispara e-mail				                                          
				IF _cChave <> ALLTRIM(TRBELS->SOLICITANTE) + ALLTRIM(TRBELS->COMPRADOR)
				                
					// Dispara email contendo os pedidos que serão encerrados
					ENVMAIWF(_aEMAIL,dDialimA,dDiaENTA,lWeb, nOpc)                                     
					
					// Atualiza a chave de verificacao
					_cChave := ALLTRIM(TRBELS->SOLICITANTE) + ALLTRIM(TRBELS->COMPRADOR)   
					
					// Limpa o array
					_aEmail := {}
							
				ENDIF
				
				// Armazena os pedidos para o Mesmo Solicitante e Comprador
		   		aAdd(_aEMAIL,{	TRBELS->C7_FILIAL 	,;	// 01 - Filial 
		   			 			TRBELS->C7_NUM 		,;	// 02 - Pedido
		   			 			TRBELS->C7_ITEM 	,;	// 03 - Item
		   			 			TRBELS->C7_PRODUTO  ,;	// 04 - Produto
		   			 			TRBELS->C7_DESCRI   ,;	// 05 - Descricao
		   			 			TRBELS->C7_LOCAL 	,;	// 06 - Local
								TRBELS->C7_QUANT	,;	// 07 - Quantidade
								TRBELS->C7_QUJE		,;	// 08 - Qtde Entreg
								TRBELS->SOLICITANTE ,;	// 09 - Solicitante
								TRBELS->COMPRADOR	,;	// 10 - Comprador
								TRBELS->C7_EMISSAO  ,;	// 11 - Data Emissao
								TRBELS->CR_DATALIB  ,;	// 12 - Data Liberacao
								TRBELS->A2_NREDUZ   })  // 13 - Nome Fornecedor
				
			EndIf
			
			
	   		//#372551.en - William Rodrigues
	   		
	   DbSelectArea("TRBELS")
	   TRBELS->(dbSkip())
   
   ENDDO
   
     
Return()


// ########################################################################################################
// Modulo : SIGAFIN
// Fonte  : ALUACOM72
// ---------+-------------------+----------------------------------------------------------+---------------
// Data     | Autor             | Descricao                                                | Chamado
// ---------+-------------------+----------------------------------------------------------+---------------
// 15/09/17 | Ricardo Lima      | Programa para Alteracao dos parametros de dias para      | 369124
//          |                   | Eliminacao de pedidos de Compras                         |
// ---------+-------------------+----------------------------------------------------------+---------------
// ########################################################################################################

User Function ALUACM72


Local oButton1
Local oButton2
Local oGet1
Local oGet2
Local oGet3
Local oGroup1
Local oSay1
Local oSay2
Local oSay3
Local oSay4

Static oDlg

Private cGet1 := StrZero(GetMv("CE_DDTLIM"),3)
Private cGet2 := StrZero(GetMv("CE_DDTENT"),3)

  DEFINE MSDIALOG oDlg TITLE "Alteração Dias Eliminação Residuo" FROM 000, 000  TO 245, 500 COLORS 0, 16777215 PIXEL

    @ 006, 006 GROUP oGroup1 TO 092, 242 PROMPT "Parametros - Dias Para Eliminar Residuo" OF oDlg COLOR 0, 16777215 PIXEL
    @ 020, 012 SAY oSay1 PROMPT "Pedidos Não Aprovados" SIZE 065, 010 OF oDlg COLORS 0, 16777215 PIXEL
    @ 035, 012 SAY oSay2 PROMPT "Pedidos Não Entregue" SIZE 065, 007 OF oDlg COLORS 0, 16777215 PIXEL

    @ 017, 105 MSGET oGet1 VAR cGet1 SIZE 041, 010 OF oDlg COLORS 0, 16777215 PIXEL
    @ 032, 105 MSGET oGet2 VAR cGet2 SIZE 041, 010 OF oDlg COLORS 0, 16777215 PIXEL


    if __cuserid $ GetMv("CE_USRELM")
     @ 100, 148 BUTTON oButton1 PROMPT "Confirma" SIZE 037, 012 ACTION Exec_Alt() OF oDlg PIXEL
    endif
    @ 100, 204 BUTTON oButton2 PROMPT "Cancela" SIZE 037, 012 ACTION Close(oDlg) OF oDlg PIXEL

  ACTIVATE MSDIALOG oDlg CENTERED

Return


Static Function Exec_alt()

PutMv("CE_DDTLIM",cGet1)
PutMv("CE_DDTENT",cGet2)

Close(oDlg)

Return       
               
//#372551.bn - William Rodrigues
STATIC FUNCTION ENVMAIWF(_aEMAIL,dDialimA,dDiaENTA,lWeb,_nOpc)
Local _cAmbient := 	GetEnvServer()
        

	   		cNomeComp := Alltrim(UsrFullName(_aEmail[1][10]))
			cMailComp := Alltrim(UsrRetMail(_aEmail[1][10]))
			cMailSolic := Alltrim(UsrRetMail(_aEmail[1][9]))
			
			_cMensag := "Prezados(as) <br><br> "
			
			IF _nOpc == 1
				_cMensag += "A rotina de eliminação de residuo automatica se propoe a eliminar residuos de pedidos com mais de "+ str(dDialimA) +" dias de pendencia de aprovação <br><br>"
			ELSE
				_cMensag += "A rotina de eliminação de residuo automatica se propoe a eliminar residuos de pedidos com mais de "+ str(dDiaENTA) +" dias aguardando a entrega.<br><br>"
			ENDIF
			                            
			_cMensag += "--------------------------------------------------------------------------------------------------------<br><br>"
			      
			
							
			For _ni := 1 To Len(_aEMAIL)                                 
			
			_cMensag += "<b>Filial:</b> " + _aEMAIL[_ni][01] +"    <br><B>Pedido:</b> " + _aEMAIL[_ni][02] + "    <b>Emissao:</b> " + DTOC(STOD(_aEMAIL[_ni][11])) + "    <b>Fornecedor:</b> " + _aEMAIL[_ni][13] + "<br>"
			_cMensag += "<b>Item:</b> " + _aEMAIL[_ni][03] +"    <b>Produto:</b> " + _aEMAIL[_ni][04] + " - " + _aEMAIL[_ni][05] + "<br>"
			
			IF _nOpc == 1
				_cMensag += "<b>Aprov em nível 1</b> : " + DTOC(STOD(_aEMAIL[_ni][12])) + "<br>"
			ENDIF
			
			_cMensag += "<br>"			  
			
			Next _ni
			
			_cMensag += "<br>--------------------------------------------------------------------------------------------------------<br>"
			_cMensag += "<b>Ambiente: </b>" + _cAmbient + "<br>"
			_cMensag += "<b>Data: </b>" + DtoC(date()) + " <b>Hora: </b>" + Time() + "<br>"
			_cMensag += "Mensagem gerada automaticamente pelo Gerenciador de Mensagens do Protheus <br>"
			_cMensag += "--------------------------------------------------------------------------------------------------------<br><br>"
			_cMensag += "Att"
             
			
			_cAssunto :=  "Eliminação de Residuo Automatica dos Pedidos do Comprador:  " + ALLTRIM(cNomeComp)

			// Envia email para Comprador e Solicitante
			 U_EnviaEml( cMailComp , cMailSolic ,_cAssunto, _cMensag ,, .F. )
			
			
			
RETURN
//#372551.en - William Rodrigues