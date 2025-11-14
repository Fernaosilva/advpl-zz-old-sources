#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUCOM64 ³ AUTOR ³ Bruno Silva (MRC)     ³ DATA ³ 05/08/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina de eliminação de saldo automatica de ped compra     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³12/09/16³Ajuste na Rotina para entrar em producao      ³±±
±±³               ³        ³Chamado: 352278                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCOM64()

Local lWeb := .F.
Local _cQuery   := ""
Local _dDatalim := ""
Local _nNumAnt  := ""

//VERIFICA SE ESTA RODANDO VIA MENU OU SCHEDULE
If Select("SX6") == 0
	lWeb := .T.
	RpcSetType(3)
	RpcSetEnv("01", "01")
EndIf
   
	_dDatalim := DaySub( dDataBase , 20 )
	
	If Select("TRBELS") > 0
 		TRBELS->(dbCloseArea())
	EndIf
	
	_cQuery  := "SELECT * "
	_cQuery  += " FROM (SELECT DISTINCT C7.C7_FILIAL,C7.C7_NUM,C7.R_E_C_N_O_,C7.C7_ITEM,C7_QUANT,C7_QUJE,C7_PRODUTO,C7_USER COMPRADOR,C7.C7_EMISSAO, "
	_cQuery  += "       CASE "
	_cQuery  += "         WHEN NVL((SELECT CR_DATALIB  FROM ALUMINIO.SCR010 WHERE CR_NUM=C7_NUM AND  C7_FILIAL= CR_FILIAL AND CR_TIPO='PC' AND D_E_L_E_T_=' '  AND CR_NIVEL='01' AND CR_VALLIB>0),0) =0 "
	_cQuery  += "           THEN C7.C7_EMISSAO "
	_cQuery  += "       ELSE "
	_cQuery  += "         NVL((SELECT CR_DATALIB  FROM ALUMINIO.SCR010 WHERE CR_NUM=C7_NUM AND  C7_FILIAL= CR_FILIAL AND CR_TIPO='PC' AND D_E_L_E_T_=' '  AND CR_NIVEL='01' AND CR_VALLIB>0),0) " 
	_cQuery  += "       END DATA_CONSIDERAR "
	_cQuery  += "        FROM ALUMINIO.SC7010 C7 "
	_cQuery  += "       WHERE C7.D_E_L_E_T_=' ' "
	_cQuery  += "         AND C7.C7_EMISSAO <'"+ DTOS(_dDatalim)+" ' "
	_cQuery  += "         AND C7_RESIDUO = ' ' "
	_cQuery  += "         AND C7_ORIGEM <> 'EICPO400' "
	_cQuery  += "         AND C7.C7_CONAPRO ='B' "
	_cQuery  += "         AND C7_TIPO = '1') BASE "
	_cQuery  += " WHERE BASE.DATA_CONSIDERAR < '"+ DTOS(_dDatalim)+"' "
	_cQuery  += " ORDER BY BASE.C7_FILIAL, BASE.C7_NUM "
     
	Memowrite("TRBELS.SQL",_cQuery)
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBELS", .F., .F. )
	
    DbSelectArea("TRBELS")
    TRBELS->(DbGoTop())
    While TRBELS->(!Eof()) 
    
           
 	   DbSelectArea("SC7")
  	   DbSetOrder(4)
	   DbSeek(TRBELS->C7_FILIAL+TRBELS->C7_PRODUTO+TRBELS->C7_NUM+TRBELS->C7_ITEM) 
	   If Found()
	   		Reclock("SC7",.F.)
			SC7->C7_RESIDUO := "S" 	 
			SC7->C7_OBS     := "ELIMINADO RESIDUO AUTOMATICAMENTE" 		
			MsUnlock()                        
	   EndIf	 
	   
	   		cNomeComp := Alltrim(UsrFullName(TRBELS->COMPRADOR))
			cMailComp := Alltrim(UsrRetMail(TRBELS->COMPRADOR))
			
			cMailSolic := Alltrim(UsrRetMail(SC7->C7_CRWSOLI))
			
			_cMensag := "Prezados(as) <br><br> "
			_cMensag += "O pedido de compra de número "+TRBELS->C7_NUM+", teve seu saldo a ser atendido eliminado.<br>"
			_cMensag += "A rotina de eliminação de residuo automatica se propoe a eliminar residuos de pedidos com mais de 10 dias de pendencia de aprovação.<br><br>"			
			_cMensag += "--------------------------------------------------------------------------------------------------------<br><br>"
			_cMensag += "Emissao do pedido: "+RIGHT(TRBELS->C7_EMISSAO,2)+"/"+RIGHT(LEFT(TRBELS->C7_EMISSAO,6),2)+"/"+LEFT(TRBELS->C7_EMISSAO,4)
			_cMensag += "<br>Aprov em nível 1 : "+IIF(TRBELS->DATA_CONSIDERAR == TRBELS->C7_EMISSAO," Inexistente ",RIGHT(TRBELS->DATA_CONSIDERAR,2)+"/"+RIGHT(LEFT(TRBELS->DATA_CONSIDERAR,6),2)+"/"+LEFT(TRBELS->DATA_CONSIDERAR,4))
			_cMensag += "<br>--------------------------------------------------------------------------------------------------------<br>"
			_cMensag += "Data: " + DtoC(date()) + " Hora: " + Time() + "<br>"
			_cMensag += "Mensagem gerada automaticamente pelo Gerenciador de Mensagens do Protheus <br>"
			_cMensag += "--------------------------------------------------------------------------------------------------------<br><br>"
			_cMensag += "Att"
			
			_cAssunto :=  "Eliminação de Residuo Automatica Filial-"+TRBELS->C7_FILIAL+" Pedido: "+TRBELS->C7_NUM
			
			Processa({||U_EnviaEml( cMailComp , cMailSolic ,_cAssunto, _cMensag ,, .F. )}, "Envio de E-Mail", "")  		    
	 		   
	   DbSelectArea("TRBELS")
	   TRBELS->(dbSkip()) 
	   
    End

If lWeb
	RpcClearEnv()
EndIf

Return 