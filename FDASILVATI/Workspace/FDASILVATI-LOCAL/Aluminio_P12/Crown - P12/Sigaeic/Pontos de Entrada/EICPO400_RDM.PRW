#INCLUDE "RWMAKE.CH"
#Include "TopConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ EICPO400 ³ AUTOR ³ Ricardo Lima          ³ DATA ³26/06/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto Entrada para atualizar campo na tabela SC7           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAEIC - Alumínio - Chamado pela rotina EICPO400          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Importacao - Chamado:                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³24/07/14³ Chamado 301935 - Ponto de Entrada para enviar³±±
±±³               ³        ³ Workflow para aprovação.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³24/11/14³ Chamado 306334 - Ao excluir a PO limpa os    ³±±
±±³               ³        ³ campos C1_PEDIDO, C1_ITEMPED, C1_COTACAO.    ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³13/01/15³ Chamado 313019 - Não disparar WF quando o grp³±±
±±³               ³        ³ de aprovação for 000001.                     ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

USER FUNCTION EICPO400()

//Variaveis Locais
Local _aArea      := GetArea()
Local _aSolicit   := {}
Local _cNumPed    := ""
Local _lEnvSoli   := GetMv("CE_PARWF03",.T.)
Local _lEnvComp   := GetMv("CE_PARWF04",.T.)
Local _lEnvApro   := GetMv("CE_PARWF05",.T.)  
Local _lContAlc   := GetMv("CE_CONTALC",.T.)
Local _lEnvSoli   := GetMv("CE_PARWF03",.T.)
Local _lEnvComp   := GetMv("CE_PARWF04",.T.)
Local _lEnvApro   := GetMv("CE_PARWF05",.T.)
Local lRet		  := .T.

//Ricardo Lima - 26/06/14
If PARAMIXB = "GRAVA_SC7"   
	
	DbSelectArea("SC7")
	DbSetOrder(1)
	if DbSeek(xFilial("SC7") + alltrim(SW2->W2_PO_SIGA) ) // Alex Borges 09/09/2014 - Chamado 301935	 
		WHILE SC7->(!EOF()) .AND. xFilial("SC7")=SC7->C7_FILIAL .AND. SW2->W2_PO_SIGA = SC7->C7_NUM	 
		RecLock("SC7",.F.)
		SC7->C7_CRWUSUL := ""
		MsUnlock()
		SC7->(DbSkip())
		ENDDO
	endif 
EndIf

If PARAMIXB = 'ANTES_GRAVAR'
	_cGrpApr  := ""
	_cNumPed  := SW2->W2_PO_SIGA 
	_cGrpSX6  := Alltrim(GetNewPar("MV_PCAPROV","000001")) // Alex Borges - 13/01/15 - Chamado 313019
    
    //Busca a PAR
	_cParNum := ""
	DbSelectArea("SC7")
	DbSetOrder(1)
	if DbSeek(xFilial("SC7") + alltrim(SW2->W2_PO_SIGA) ) // Alex Borges 09/09/2014 - Chamado 301935	 
		WHILE SC7->(!EOF()) .AND. xFilial("SC7")=SC7->C7_FILIAL .AND. SW2->W2_PO_SIGA = SC7->C7_NUM	 
		    _cGrpApr  := SC7->C7_APROV
			Exit
			SC7->(DbSkip())
		ENDDO
	endif
    
    If Empty(_cGrpApr)
    	_cGrpApr := GETMV("MV_PCAPROV")	
    EndIf
    
   	//INICIO - INCLUSAO
	If INCLUI 
		dbSelectArea("SY1")
		
		SY1->(DBSetOrder(1))
		IF SY1->(DbSeek(xFilial("SY1")+SW2->W2_COMPRA))
		   	RecLock("SY1",.F.)
			SY1->Y1_GRAPROV := " "
			SC7->(MsUnLock())  
		ENDIF
		
		If _cGrpApr <> _cGrpSX6  // Alex Borges - 13/01/15 - Chamado 313019
			U_ALUCOM44(1,SW2->W2_PO_SIGA,_cGrpApr,3)
		EndIF
	EndIf
	//FIM - INCLUSAO
	
	//INICIO - ALTERACAO
	If ALTERA
				
		If _lEnvSoli //Se envia email aos solicitantes
	
			//Busca os solicitantes
			_aSolicit := U_GetSolic(_cNumPed)
	
			//Envia email aos solicitantes e comprador
			If Len(_aSolicit) > 0
				U_ALUCOM44(0,_cNumPed,_aSolicit,4)
			EndIf
		
		EndIf
		                                                  
		//Envia email ao aprovador N1
		//If _lContAlc // Alex Borges - 13/01/15 - Chamado 313019
		If _lContAlc .and. _cGrpApr <> _cGrpSX6 
			U_ALUCOM44(1,_cNumPed,_cGrpApr,4)
		EndIf
	EndIf
	//FIM - ALTERACAO
	 
EndIf

// Exclusao da PO - Enviara email de avido
If PARAMIXB = 'DEPOIS_ESTORNO_PO'
	
	_cNumPed  := Work->WKPO_NUM
	_cGrpSX6  := Alltrim(GetNewPar("MV_PCAPROV","000001")) // Alex Borges - 13/01/15 - Chamado 313019
	
	SC7->(dbSetOrder(1))
	If SC7->(dbSeek(xFilial("SC7")+_cNumPed))
	   	
	   	_cGrpApr := SC7->C7_APROV
	   	
	   	If Empty(_cGrpApr)
    		_cGrpApr := GETMV("MV_PCAPROV")	
	    EndIf
	   	
	   	If _lEnvSoli //Se envia email aos solicitantes
	
			//Busca os solicitantes                                                          
			_aSolicit := SolicImp()
	
			//Envia email aos solicitantes e comprador
			If Len(_aSolicit) > 0
				U_ALUCOM44(0,_cNumPed,_aSolicit,4)
			EndIf
		
		EndIf
		
		//Envia email ao aprovador N1
		//If _lContAlc // Alex Borges - 13/01/15 - Chamado 313019
		If _lContAlc .and. _cGrpApr <> _cGrpSX6 
			U_ALUCOM44(1,_cNumPed,_cGrpApr,4)
		EndIf
	Else	
	   	If _lEnvSoli //Se envia email aos solicitantes
			MsgRun("Processando Workflow ao Solicitante. Aguarde...","",{|| CursorWait(), ExcluiPO() ,CursorArrow()})	
	 	EndIf
	EndIf
	
	// Alex Borges - 24/11/2014 - Chamado 306334
	EstSoli() // Limpa os campos da solicitacao de Compra
		
EndIf

Return(lRet)

Static Function SolicImp

_aSolicit := {}

//Posiciona na SC para buscar o solicitante
dbSelectArea("SC1")
dbSetOrder(1)
If dbSeek( xFilial("SC1") + SW0->W0_C1_NUM)
	Aadd(_aSolicit, { Alltrim(SC1->C1_USER) , Alltrim(UsrRetMail(SC1->C1_USER)) , Work->WKPO_NUM , SW0->W0_C1_NUM })
EndIf

Return _aSolicit
                   

Static Function ExcluiPO

_lAmbOfic   := IIF(Alltrim(Upper(GetEnvServer())) $ Alltrim(Upper(GetNewPar("CE_AMBOFWF",""))),.T.,.F.)
cDestSol    := ""
_cCodProc   := "100001"
_cProcWF	:= SC7->C7_A_WFID
_cWFMailID  := SC7->C7_A_MID

// Encerra o processo Anterior
U_COM44ENC(_cCodProc , _cProcWF)

cTitulo     := "Exclusão de Pedido de Compra(Importação)"
cCompl	    := "Exclusão de Pedido de Compra feita em " + DTOC(Date()) + " as " + Time()
cMsg	    := "Prezado(a) Sr.(a) Solicitante, o pedido de compra de importação "+SW2->W2_PO_SIGA+" foi excluído por " + Alltrim(UsrFullName(__cUserID)) + "."
cAssunto    := "Exclusão do PC " + SW2->W2_PO_SIGA

oProcess    := TWFProcess():New(_cCodProc,"Exclusão do Pedido de Compra",_cWFMailID)
U_COM44PRO(@oProcess)
oProcess:NewTask("Envio WF de cancelamento de P.O. ","\Workflow\html\ZCOMW48.HTML")
oProcess:cSubject := cAssunto

oHtml := oProcess:oHtml
oHtml:ValByName("WF_TITULO",cTitulo)
oHtml:ValByName("WF_DESC",cMsg)
oHtml:ValByName("WF_COMPL",cCompl)

//Busca os solicitantes
_aSolicit := SolicImp()

//Email dos solicitantes
For _ni:=1 To Len(_aSolicit)
	If Empty(cDestSol)
		cDestSol := _aSolicit[_ni,2]
	Else
		cDestSol := cDestSol + ";" + _aSolicit[_ni,2]
	EndIf
Next

If _lAmbOfic
	If Empty(cDestSol)
		Alert("Solicitante sem e-mail cadastrado. Não será enviado e-mail para o solicitante.")
		oProcess:Track("100015","Solicitante sem e-mail. Não foi enviado e-mail para o solicitante")
	Else
		oProcess:cTo := cDestSol
		oProcess:Track("100024","Aviso PC enviado para: " + cDestSol)
	EndIf
Else
	cDestSol := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX03","X5_DESCRI")))
	oProcess:cTo := cDestSol
	oProcess:Track("100024","Aviso PC enviado para: " + cDestSol)				
EndIf


//Dispara o email
cMailID := oProcess:Start()
cProcID := oProcess:fProcessID	

Return 



Static Function EstSoli

//Busca todos os itens da Solicitação que precisam ser limpas
cQuery := " SELECT R_E_C_N_O_ REGISTRO "
cQuery += "   FROM "+RetSqlName("SC1")
cQuery += " WHERE C1_FILIAL = '"+xFilial('SC1')+"' "
cQuery += "   AND C1_NUM = '"+SW0->W0_C1_NUM+"' "
cQuery += "   AND C1_PEDIDO <> ' ' "
cQuery += "   AND D_E_L_E_T_ <> '*' "
cQuery += "   AND C1_PEDIDO||C1_ITEMPED NOT IN (SELECT C7_NUM||C7_ITEM  "
cQuery += "                                       FROM "+RetSqlName('SC7')
cQuery += "                                      WHERE C7_FILIAL  = C1_FILIAL "
cQuery += "                                        AND C7_NUMSC   = C1_NUM "
cQuery += "                                        AND D_E_L_E_T_ <> '*') "

cQuery  := ChangeQuery(cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRBSC1", .F., .F. )

Do While TRBSC1->(!Eof())
	dbSelectArea("SC1")
	DbGoTo(TRBSC1->REGISTRO)
	// limpa os campos da solicitação de compra
	If (Reclock("SC1",.F.))
		SC1->C1_PEDIDO  := ""
		SC1->C1_ITEMPED := ""
		SC1->C1_COTACAO := "" 
		msUnlock()	
	EndIf
	
	TRBSC1->(dbSkip())
	
EndDo 
TRBSC1->(dbCloseArea())   
   
Return