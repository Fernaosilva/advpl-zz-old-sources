#INCLUDE "PROTHEUS.CH"

#DEFINE G_CONSULTA  "01"
#DEFINE G_SADT_ODON "02"
#DEFINE G_SOL_INTER "03"
#DEFINE G_REEMBOLSO "04"
#DEFINE G_RES_INTER "05"
#DEFINE G_HONORARIO "06"
#DEFINE G_ANEX_QUIM "07"
#DEFINE G_ANEX_RADI "08"
#DEFINE G_ANEX_OPME "09"
#DEFINE G_REC_GLOSA "10"
#DEFINE G_PROR_INTE "11"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSM190    ³ Autor ³ Totvs             ³ Data ³ 22.10.2002 ³±±                    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Status do peg						                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSM190
LOCAL aSays     := {}
LOCAL aButtons  := {}
LOCAL cPerg     := "PLM190"
LOCAL cCadastro := "Processamento dos Status das PEGS"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSays,"Processamento dos Status das PEGS")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
aadd(aButtons, { 1,.T.,{|| PLSM190Pro(cPerg) } })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Mudo o status da PEG                                                     
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 160 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSM190Pro ³ Autor ³ Totvs		      ³ Data ³ 22.10.2002 ³±±                    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ xxxxxxxxxx												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSM190Pro(cPerg,lPerg,cCodOpe,cCodLDPDe,cCodLDPAte,cCodPEGDe,cCodPEGAte,cAnoDe,cMesDe,cAnoAte,cMesAte,lJob,lAuto,nRecCor,lChkBaixa, lSttIss)
LOCAL aArea			:= GetArea()
LOCAL aAreaBCI		:= BCI->( GetArea() )
LOCAL aAreaBD5		:= BD5->( GetArea() )
LOCAL cFase			:= ""
LOCAL cSQL      	:= ""
LOCAL cSQL1			:= ""
LOCAL cSQL2			:= ""
LOCAL nQtdTot 		:= 0
LOCAL cStaTiss      := ""
LOCAL lBaixa        := .F.
LOCAL aFase         := {}
local lBCI_STTISS	:= BCI->( FieldPos("BCI_STTISS") ) > 0

DEFAULT lSttIss		:= .f.
DEFAULT lChkBaixa   := .F.
DEFAULT cPerg      	:= space(6)
DEFAULT lPerg      	:= .T.
DEFAULT cCodOpe    	:= PLSINTPAD()
DEFAULT cCodLDPDe	:= space(4)
DEFAULT cCodLDPAte	:= space(4)
DEFAULT cCodPEGDe	:= space(8)
DEFAULT cCodPEGAte	:= space(8)
DEFAULT cAnoDe     	:= space(4)
DEFAULT cMesDe     	:= space(2)
DEFAULT cAnoAte    	:= space(4)
DEFAULT cMesAte    	:= space(2)
DEFAULT lJob       	:= .F.
DEFAULT lAuto      	:= .F.

If Empty(cCodOpe)
	cCodOpe := PLSINTPAD()
EndIf

If lAuto
   
   //devolve o status do peg
   aFase 	:= PLSMDVFA(nRecCor, lChkBaixa)
   cFase 	:= aFase[1]
   lBaixa	:= aFase[2] //quando a fase é 4 "Faturada" retorna se todas as guias ja estão pagas ou nao

   // Verifica qual será o status TISS do PEG
  cStaTiss :=  PLRETSTISS(cFase,,nRecCor, lBaixa)
   	 	
   //Atualiza peg...                                                     
   BCI->(recLock("BCI",.f.)) 
   
   BCI->BCI_FASE := cFase
   
   If lBCI_STTISS .and. lSttIss
		BCI->BCI_STTISS := IF(cStaTiss < "2", "2", cStaTiss) //Em análise
   EndIf
   
   BCI->(MsUnLock())

//Processo Normal														
else
	//Busca dados dos parametros...                                       
	if  lPerg
	    Pergunte(cPerg,.F.)
	    cCodOpe    := mv_par01
	    cCodLDPDe  := mv_par02
	    cCodLDPAte := mv_par03
	    cCodPEGDe  := mv_par04
	    cCodPEGAte := mv_par05
	    cAnoDe     := mv_par06
	    cMesDe     := mv_par07
	    cAnoAte    := mv_par08
	    cMesAte    := mv_par09
	endIf    

	//Seleciona todos os grupos empresas parametrizados...                
	cSQL1 := "SELECT R_E_C_N_O_ AS REG FROM " + RetSQLName("BCI") + " WHERE "
	
	cSQL2 := "SELECT COUNT(*) AS REGTOT FROM " + RetSQLName("BCI") + " WHERE "
	
	cSQL := "( BCI_FILIAL = '"+xFilial("BCI")+"' ) AND "
	cSQL += "( BCI_CODOPE = '"+cCodOpe+"' ) AND "
	cSQL += "( BCI_CODLDP >= '"+cCodLDPDe+"' AND BCI_CODLDP <= '"+cCodLDPAte+"' ) AND "
	cSQL += "( BCI_CODPEG >= '"+cCodPEGDe+"' AND BCI_CODPEG <= '"+cCodPEGAte+"' ) AND "
	cSQL += "( BCI_ANO+BCI_MES >= '"+cAnoDe+cMesDe+"' AND BCI_ANO+BCI_MES <= '"+cAnoAte+cMesAte+"' ) AND "
	cSQL += "( D_E_L_E_T_ = '' )"
	
	PLSQuery(cSQL2+cSQL,"Trb")
	
	nQtdTot := Trb->REGTOT
	
	Trb->(DbCloseArea())
	
	PLSQuery(cSQL1+cSQL,"Trb")
	
	While ! Trb->(Eof())
		
		//devolve o status do peg
		aFase := PLSMDVFA(Trb->REG, lChkBaixa)
   		cFase := aFase[1]
   		lBaixa := aFase[2] //quando a fase é 4 "Faturada" retorna se todas as guias ja estão pagas ou nao

  		// Verifica qual será o status TISS do PEG
  		cStaTiss :=  PLRETSTISS(cFase,,nRecCor, lBaixa)

		//³ Atualiza peg...
		BCI->(RecLock("BCI",.f.)) 
		
		BCI->BCI_FASE := cFase
		
		If lBCI_STTISS .and. lSttIss
			BCI->BCI_STTISS := cStaTiss
		EndIf
		
		BCI->(MsUnLock())
		
	//Acessa proxima peg a ser analisada...                               
	Trb->(dbSkip())
	EndDo
	
	Trb->(DbCloseArea())
	
	If  lPerg
	    If !lJob
	       MsgInfo("Processamento concluido com sucesso.")
	    EndIf
	Endif
	    
EndIf	

//Restaura area
RestArea(aArea)
BCI->( RestArea(aAreaBCI) )
BD5->( RestArea(aAreaBD5) )

return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSMDVFA   ³ Autor ³ Totvs             ³ Data ³ 22.10.2002 ³±±                    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ devolve qual e a fase que o peg vai ficar                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSMDVFA(nRecno, lChkBaixa)
local cFase 	:= "1"
local cSituac 	:= "1"
local lBaixa	:= .F.

default lChkBaixa := .F.

//Posiciona no peg
BCI->( dbGoTo(nRecno) )

//De acordo com o tipo de guia posiciona no cabecalho da guia...
if BCI->BCI_TIPGUI $ G_CONSULTA + '|' + G_SADT_ODON + '|' + G_REEMBOLSO + '|' + G_HONORARIO
	
	BD5->(dbSetOrder(4)) //BD5_FILIAL + BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_FASE + BD5_SITUAC	

	cFase := "1" //Em Digitação
	
	if ! BD5->( msSeek( xFilial("BD5") + BCI->( BCI_CODOPE + BCI_CODLDP + BCI_CODPEG) + cFase + cSituac ) )
		
		cFase := "2" // Em conferencia
		
		if ! BD5->( msSeek( xFilial("BD5") + BCI->( BCI_CODOPE + BCI_CODLDP + BCI_CODPEG) + cFase + cSituac ) )
			
			cFase := "3" // Em Fase Pronta
			
			if ! BD5->( msSeek( xFilial("BD5") + BCI->( BCI_CODOPE + BCI_CODLDP + BCI_CODPEG) + cFase + cSituac ) )
				
				cFase := "4"// Em fase Faturada 
				
				if ! BD5->( msSeek( xFilial("BD5") + BCI->( BCI_CODOPE + BCI_CODLDP + BCI_CODPEG) + cFase + cSituac ) )
					cFase := "1" //  Em Digitação
				else
				
					if lChkBaixa
						lBaixa := PLSTITPEG(nRecno)
					endIf
							
				endIf
						
			endIf
			
		endIf

	endIf
	
elseIf BCI->BCI_TIPGUI $ G_SOL_INTER + '|' + G_RES_INTER
	
	BE4->(DbSetOrder(13)) //BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_FASE + BE4_SITUAC
	
	cFase := "1" //  Em Digitação
	
	if ! BE4->( msSeek(xFilial("BE4") + BCI->(BCI_CODOPE + BCI_CODLDP + BCI_CODPEG) + cFase + cSituac ) )
		
		cFase := "2" // Em conferencia

		if ! BE4->( msSeek(xFilial("BE4") + BCI->(BCI_CODOPE + BCI_CODLDP + BCI_CODPEG) + cFase + cSituac ) )

			cFase := "3" // Em Fase Pronta

			if ! BE4->( msSeek(xFilial("BE4") + BCI->(BCI_CODOPE + BCI_CODLDP + BCI_CODPEG) + cFase + cSituac ) )

				cFase := "4"// Em fase Faturada 

				if ! BE4->( msSeek(xFilial("BE4") + BCI->(BCI_CODOPE + BCI_CODLDP + BCI_CODPEG) + cFase + cSituac ) )
					cFase := "1" //  Em Digitação
				else
					
					If lChkBaixa
						lBaixa := PLSTITPEG(nRecno)
					endIf
							
				endIf
						
			endIf
			
		endIf
		
	endIf	

endIf

return({cFase, lBaixa})

/*/{Protheus.doc} PLSTITPEG   
@param 	  Retorna se a PEG ja está paga ou liberada para pagamento
@author  Karine Riquena Limp               
@version P12
@return Retorna verdadeiro se a PEG já foi paga e falso se ela ainda não foi paga
@since   13/11/2015
/*/
function PLSTITPEG(nRecno)

local lFound := .T.
local cAlias := ""
Local cSql2  := ""
Local lVerE2 := .F.
//ja sei que todas as guias estão faturadas, essa função só é chamada nesse caso

//----------------------------------------------------------------------
//  Posiciona no peg
//----------------------------------------------------------------------
BCI->(DbGoTo(nRecno))
//----------------------------------------------------------------------
//  De acordo com o tipo de guia posiciona no cabecalho da guia...
//----------------------------------------------------------------------
If BCI->BCI_TIPGUI $ "01,02,04,06"
	cAlias := "BD5"
ElseIf BCI->BCI_TIPGUI $ "03|05"
	cAlias := "BE4"
Endif
	//z
	//Agora preciso achar o titulo das guias enquanto todos estiverem com a data de baixa, se houver algum que está sem essa data, significa que a PEG não foi paga ainda
	
	cSql2 += "             SELECT 1 FROM " + RetSQLName("SE2") + " SE2 ," + RetSqlName(cAlias) + " " + cAlias + " WHERE "
	cSql2 += "             E2_FILIAL = '" + xFilial("SE2") + "' "
	cSql2 += "             AND " + cAlias + "." + cAlias + "_NUMLOT = SE2.E2_PLLOTE" 
	cSql2 += "             AND SE2.D_E_L_E_T_ = '' "	
	cSql2 += " AND " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' " 
	cSql2 += " AND " + cAlias + "_CODOPE = '" + BCI->BCI_CODOPE + "'"
	cSql2 += " AND " + cAlias + "_CODLDP = '" + BCI->BCI_CODLDP + "'"
	cSql2 += " AND " + cAlias + "_CODPEG = '" + BCI->BCI_CODPEG + "'"
	cSql2 += " AND " + cAlias + "_OPELOT = '" + PLSINTPAD() + "'"
	cSql2 += " AND " + cAlias + ".D_E_L_E_T_ = '' "
	
	cSql2 := ChangeQuery(cSql2)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql2),"ExistE2",.F.,.T.)
	
	if !(ExistE2->(EoF()))
		lVerE2 := .T.
	EndIf
	
	ExistE2->(DbClosearea())
	
	if lVerE2   

		cSql2 += "             AND E2_BAIXA = '' " 

		PLSQuery(cSql2,"TrbRet")
		
		//se encontrou alguma guia sem a data de baixa do titulo significa que a PEG ainda não foi paga
		If !(TrbRet->(Eof()))
			lFound := .F. 
		EndIf
	else
		lFound := .F. //Se nem achou título (Caso de pedido de compra, que gera uma SC7 antes), também não foi pago
	EndIf
//----------------------------------------------------------------------
//  Fim da Rotina
//----------------------------------------------------------------------
return lFound


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PLRETSTISS   
@param 	  Fase da peg e Situação da PEG, Recno da BCI
@author  Karine Riquena Limp               
@version P12
@since   13/11/2015
/*/
//-------------------------------------------------------------------------------------
function PLRETSTISS(cFase, cSituacao, nRecno, lBaixa)

LOCAL   cStaTiss	:= "1"
LOCAL cSituac 	:= "1"
DEFAULT cFase 	:= "1"
DEFAULT nRecno   	:= 0

//----------------------------------------------------------------------
//  Posiciona no peg
//----------------------------------------------------------------------
If nRecno != 0
	BCI->(DbGoTo(nRecno))
	cSituac := BCI->BCI_SITUAC
Else
	cSituac := cSituacao
EndIf

//Situação cancelada
If cSituac == "2"  .OR. (nRecno != 0 .AND. !Empty(BCI->BCI_CODGLO)) .OR. PLSPEGPAG(nRecno) //Situação cancelada ou glosada 
	
	// Encerrado sem pagamento
	cStaTiss := "4"
   		    
elseIf cFase == "1" //Em digitação   
	
	//Recebido
	cStaTiss := "1"
	  	
elseIf cFase == "2" //Em conferência	 	  	
	
	//Em análise
	cStaTiss := "2"
	    		
elseIf cFase == "3" 	//Pronta 
  	
  	//Em análise
	cStaTiss := "2"
   		 
elseIf cFase == "4"  //Faturada
	
	if lBaixa //se os titulos das guias da PEG estão baixados no financeiro
   	
   		//Pagamento Efetuado
   		cStaTiss := "6"
   		
   	//Nao gerou lote de pagamento ainda /*existe nota vinculada*/
       Else
   		//(Não pode ter gerado o lote de pagamento ainda) necessária consulta ao financeiro de acordo com o lote gerado para atender a este status. Somente quando há nota vinculada 	
   		cStaTiss := "3" //Liberado para pagamento
   		
   	endIf
    	
endIf

return(cStaTiss)



//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSANLSTIG  
@param 	 Retorna o status da guia conforme tabela 45 de Terminologias da TISS
@author  Renan Martins             
@version P12
@since   07/2016
@obs	 Foi criado o campo BEA_STTISS e BE4_STTISS para armazenar este valor
1 - Autorizado / 2 - Em Análise / 3 - Negado / 4- Aguardando Justificativa técnica do Solicitante / 5 - Aguardando documentação do prestador
6 - Solicitação Cancelada / 7 - Autorizado parcialmente
/*/
//-------------------------------------------------------------------------------------
function PLSANLSTIG (cStatus, lAuditoria, lCancelada)

DEFAULT cStatus		:= "0"
DEFAULT lAuditoria 	:= .F.
DEFAULT lCancelada	:= .F.

//----------------------------------------------------------------------
//  Posiciona no peg
//----------------------------------------------------------------------

   If cStatus == "1"  //Autorizado  
   	  cStaTiss := "1"    
   		
   ELSEIF lAuditoria .OR. cStatus == "6" 
   	  cStaTiss := "2"  //Em Análise

   	ElseIf lCancelada  //Cancelada	  	
   		cStaTiss := "6" 
   		   
   ElseIf cStatus == "2" //Autorizado Parcialmente  
   		cStaTiss := "7"  	
   		
   ElseIf cStatus == "3" //Negado - Não Autorizado 	  	
   		cStaTiss := "3"    	  
   
    ElseIf cStatus == "5H" //Aguardando documentação do prestador  	
   		cStaTiss := "5"    //Aguardando documentação do prestador 

    ElseIf cStatus == "5" //Aguardando Liq. Titulo a Receber - Fica como em Análise 	
   		cStaTiss := "2"    
    ELSE
    	cStaTiss := "2" //Em Análise 
    ENDIF	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(cStaTiss)
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSPEGPAG  
@param 	 Função para verificar se há valor de pagamento em alguma Guia dentro do PEG
@author  Oscar Zanin        
@version P12
@since   27/01/2017
/*/
//-------------------------------------------------------------------------------------
Static Function PLSPEGPAG(nRecno)

Local lRet 	:= .T.
Local cChave	:= ""
Local nValPag	:= 0

If nRecno > 0
	If BCI->(Recno()) <> nRecno
		BCI->(DbGoto(nRecno))
	EndIf
	cChave :=  BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)
	If BCI->BCI_TIPGUI == "05"
		BE4->(dbSetOrder(1))
		if (BE4->(MsSeek(xfilial("BE4") + cChave)))
			While( !(BE4->(EoF())) .AND. BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG) == cChave)
				If BE4->BE4_FASE == "1" .OR. BE4->BE4_FASE == "2"//Se tiver uma em digitação ou conferencia, já sai da rotina
					lRet := .F.
					Exit
				else
					nValPag += BE4->BE4_VLRPAG
					If nValPag > 0
						lRet := .F.
						Exit
					EndIF
				EndIf
				BE4->(dbSkip())
			EndDo
		else
			lRet := .F.
		endIf
	else
		BD5->(DbSetOrder(1))
		if(BD5->(MsSeek(xfilial("BD5") + cChave)))
			While( !(BD5->(EoF())) .AND. BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG) == cChave)
				If BD5->BD5_FASE == "1" .OR. BD5->BD5_FASE == "2"  //Se tiver uma em digitação ou conferencia ja sai
					lRet := .F.
					Exit
				Else
					nValPag += BD5->BD5_VLRPAG
					If nValPag > 0
						lRet := .F.
						Exit
					EndIf
				EndIf
				BD5->(dbSkip())
			EndDo
		Else
			lRet := .F.
		EndIf
	EndIf

Else
	lRet := .F.
EndIf

Return lRet
