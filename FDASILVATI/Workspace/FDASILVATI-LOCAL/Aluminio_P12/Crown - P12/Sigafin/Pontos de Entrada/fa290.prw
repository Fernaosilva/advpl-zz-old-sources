#INCLUDE "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  º FA290    º Autor : Katia Cilene Cruz  º Data :  12/04/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao º Geracao do Titulo TSA.                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   º FA290                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametrosº                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   º                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       º Entrada da nota filial de Manaus (Cema Manaus)             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º                      Alterações                                       º±±
±±ÌÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºMichele º29/06/11º 214687 ºAlteracao da gracação da DATABASE do campo  º±±
±±º        º        º        ºZD_DATA para o ZD_DTVENC                    º±±
±±ÌÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºFernandoº07/11/12º 256491 ºSubstituicao da funcao CUSUARIO p/ CUSERNAMEº±±
±±ÌÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºFelipe  º10/07/13º 275364 º PROJETO A009/13 SEA - Grava 25 Posicoes da º±±
±±º(MRC)   º        º        º cUserName                                  º±±
±±ÌÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAdriano º03/07/14º 294363 º Inclui tela para digitar codigo de barras  º±±
±±º(MRC)   º        º        º grava no E2_CODBAR                         º±±
±±ÌÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAdriano º27/08/14º 302914 º altera codigo de barras digitado para gati-º±±
±±º(MRC)   º        º        º do E2_CODBAR (altera o cod barras digitado)º±±
±±ÌÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRicardo º05/09/14º 304348 º Retirado a geracao de divergencia na       º±±
±±º        º        º        º geração de fatura para suframa, o titulo   º±±
±±º        º        º        º ja foi gerado divergencia e aprovado       º±±
±±ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function FA290()

//  Adriano Guedes EM 03/07/214 CHAMADO 294363 -------------------- 
Local _cCodBar := ""
Local _cFatVen := ""
Local cCodBar  := SPACE(48) // Alterado em 27/08/2014 chamado 302914 

      @ 150,20 to 250,280 DIALOG JanelaCB TITLE " Cod. Barras "
      @ 008,010 SAY "Entre com o codigo de barras "
      @ 015,020 GET cCodBar VALID VLDCODBAR(cCodBar) .and. ValidBar(cCodBar,SE2->E2_SALDO,SE2->E2_ACRESC,SE2->E2_DECRESC)
      @ 32,100 BMPBUTTON TYPE 1 ACTION Close(JanelaCB)
      ACTIVATE DIALOG JanelaCB CENTERED

If VLDCODBAR(cCodBar)
//Adriano Guedes em 27/08/2014  chamado 302914------------------------------------------------------------------
  If (Len(ALLTRIM(cCodBar)) <> 48)
	_cFatVen := SUBSTR(cCodBar,34,14)  //Campo referente ao fator de vencimento e valor.  
	_cFatVen := IIF(LEN(ALLTRIM(_cFatVen))< 14,Replicate("0",14),_cFatVen)
	_cCodBar := SUBSTR(cCodBar,01,03)  //Codigo do banco destino.
	_cCodBar += SUBSTR(cCodBar,04,01)  //Digito verificador do codigo de barras.  
	_cCodBar += SUBSTR(cCodBar,33,01)  //Digito verificador do codigo de barras.  
	_cCodBar += _cFatVen                      //Campo referente ao fator de vencimento e valor.  
	_cCodBar += SUBSTR(cCodBar,05,05)  //Campo livre.   
	_cCodBar += SUBSTR(cCodBar,11,10)  //Campo livre.  
	_cCodBar += SUBSTR(cCodBar,22,10)  //Campo livre. 
  Else
    _cCodBar = cCodBar
  Endif  
//------------------------------------------------------------------
    If Reclock("SE2",.f.)
      SE2->E2_CODBAR := _cCodBar
      MsUnlock()       
    Endif
Endif      
//------------------------------------------------------------------


//-------------------------------------------------------------------------------------------
// RICARDO LIMA - 05/09/14
/*
If Alltrim(SE2->E2_NOMFOR) = 'SUFRAMA' .and. Alltrim(SM0->M0_CODIGO+SM0->M0_CODFIL) == "0101"

   If Reclock("SE2",.f.)
      SE2->E2_DIVERG := 'S'
      MsUnlock()       
   Endif  

   If RecLock("SZD",.t.)
      	SZD->ZD_FILIAL  := xFilial("SZD")
    	SZD->ZD_NUM     := SE2->E2_NUM
	    SZD->ZD_SERIE   := SE2->E2_PREFIXO
    	SZD->ZD_FORNECE := SE2->E2_FORNECE
    	SZD->ZD_LOJA    := SE2->E2_LOJA
    	SZD->ZD_NREDUZ  := SE2->E2_NOMFOR
        SZD->ZD_DIVERG  := "6"
    	SZD->ZD_VALOR   := SE2->E2_VALOR
    	SZD->ZD_SOLICIT := ALLTRIM(SUBSTR(CUSERNAME,1,25)) //Fernando Avelar - CH 256491 - 07/11/12
        SZD->ZD_DATA    := dDataBase   //Manter...
    	SZD->ZD_DTVENC  := dDataBase   //MICHELE - 29/06/2011
    	SZD->ZD_USUAR   := ALLTRIM(SUBSTR(CUSERNAME,1,25)) //Fernando Avelar - CH 256491 - 07/11/12
    	SZD->ZD_SOLUCAO := 'TSA'
    	SZD->ZD_CRWCONF := SE2->E2_CRWCONF
      	SZD->ZD_PARCELA := SE2->E2_PARCELA
     	SZD->ZD_TIPO    := SE2->E2_TIPO
    	MsUnlock()
    Endif
    ALERT("Foi gerada uma divergencia.")
    
Endif 
*/
//-------------------------------------------------------------------------------------------


Return(.F.)    

//-------------------------------------------------------------------
// Validacoes do Codigo de Barras digitado  /   Adriano Guedes em 03/07/2014   chamado  294363
//-------------------------------------------------------------------
Static function ValidBar(cCodBar,nSALDO,nACRESC,nDECRESC) 

Local _nValor := 0
Alert("Aqui")
If (Len(ALLTRIM(cCodBar)) <> 48) // Adriano Guedes em 27/08/2014 chamado 302914
  If Len(ALLTRIM(cCodBar)) = 44 
	_nvalor := VAL(SUBSTR(cCodBar,10,10))*0.01                     
  ElseIf LEN(ALLTRIM(cCodBar)) = 47 
	_nvalor := VAL(SUBSTR(cCodbar,38,10))*0.01
  EndIf

// VALIDACAO DO CODIGO DE BARRAS
  	If Len(ALLTRIM(cCodBar)) < 44
    	MSGSTOP("CODIGO DE BARRAS INCORRETO, ESTÁ COM MENOS DE 44 DIGITOS, VERIFIQUE A LEITURA","INFORMAÇÃO")
    	RETURN (.F.)
         
  	ElseIf LEN(ALLTRIM(cCodBar)) = 44 .AND. (nSALDO+nACRESC-nDECRESC)<>_nvalor  
    	If !MsgYesNo("VALOR DO CODIGO DE BARRAS DIVERGE DO VALOR DO TITULO, CONTINUA ?" ,"AVISO")
      	RETURN (.f.)
    	EndIf 

  	ElseIf LEN(ALLTRIM(cCodBar)) > 44 .AND. LEN(ALLTRIM(cCodbar)) < 47
    	MSGSTOP("CODIGO DE BARRAS INCORRETO, NÃO FORAM DIGITADOS OS 47 DIGITOS NECESSÁRIOS, DIGITE CORRETAMENTE","INFORMAÇÃO")
    	RETURN (.F.)

  	ElseIf _nvalor>0 .and. (nSALDO+nACRESC-nDECRESC)<>_nvalor       
    	If !MsgYesNo("VALOR DO CODIGO DE BARRAS DIVERGE DO VALOR DO TITULO, CONTINUA ?" ,"AVISO")
	    	RETURN (.f.)
    	EndIf 
  	EndIf
Else
	// Adriano Guedes 27/08/14 - Chamado 302914 -- Valida o código de barra de imposto e Conta de consumo
	_nvalor := VAL(SUBSTR(cCodbar,5,7)+SUBSTR(cCodbar,13,4))*0.01  
	If SE2->(E2_SALDO+E2_ACRESC-E2_DECRESC)<>_nvalor   
	   	If !MsgYesNo("VALOR DO CODIGO DE BARRAS DIVERGE DO VALOR DO TITULO, CONTINUA ?" ,"AVISO")	
	    	MSGSTOP("VALOR DO CODIGO DE BARRAS DIVERGE DO VALOR DO TITULO","INFORMAÇÃO") 
	    	RETURN (.f.)
	    Endif 	
	EndIf
EndIf
