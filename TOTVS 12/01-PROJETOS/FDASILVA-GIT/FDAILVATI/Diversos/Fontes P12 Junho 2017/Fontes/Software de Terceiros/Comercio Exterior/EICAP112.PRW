#INCLUDE "Average.ch"
/*
Programa  : EICAP112.PRW
Autor     : Jacomo 
Data      : 25/06/2014
Parametros: lEnvio  = se .T. indica se irá enviar o XML, .F. indica que será recebimento
Uso       : 
*/
*--------------------------------------------------------------------*
Function EICAP112(lEnvio,nOpc,cHawb,nRecnoTRB,cTabAlias,cTipo,lVal)
*--------------------------------------------------------------------*
Local   lOk       :=.F.                        
Default cTabAlias := 'SWB'
Default cTipo     := ""
Default lVal      := .F.
Private nRec      := 0    
Private cAlias    := cTabAlias   

SWB->(DBSETORDER(1))
IF lEnvio
    IF VALTYPE(nRecnoTRB) == "N" .AND. nRecnoTRB <> 0 .OR. cTabAlias == "TRB"
      //SWB->(DBGOTO(nRecnoTRB))
      nRec := nRecnoTRB
	  If Empty((cAlias)->WB_SEQBX)
	     lOk := .T.
      Else
	     lOk  := EasyEnvEAI("EICAP112",nOpc) 
	  EndIf
   ELSE
      SWB->(DBSEEK(xFilial("SWB")+cHawb+"D"))
      DO WHILE SWB->(!EOF()) .AND. SWB->WB_FILIAL == xFilial("SWB") .AND. SWB->WB_HAWB == cHawb .AND. SWB->WB_PO_DI == "D"  
         IF (!EMPTY(cTipo)) .AND. SWB->WB_TIPOREG <> cTipo
            SWB->(DBSKIP())
            LOOP
         ENDIF
         IF lVal .AND. GetMv("MV_EIC0049",,.F.) .AND. ( SWB->WB_EVENT <> "608" .OR. ( SWB->WB_EVENT == "608" .AND. (EMPTY(SWB->WB_SEQBX)) ) )
            SWB->(DBSKIP())
            LOOP
         ENDIF

         nRec := SWB->(RECNO())
         lOk  := EasyEnvEAI("EICAP112",nOpc) 
         SWB->(DBSKIP())
      ENDDO
   ENDIF
ENDIF
RETURN lOk

*--------------------------------------------------------------------
/* ====================================================*
* Função: IntegDefK
* Parametros: cXML, nTypeTrans, cTypeMessage
* Objetivo: Efetua integração com Logix 
* Obs: 
* =====================================================*/
*--------------------------------------------------------------------*
Static Function IntegDef(cXML, nTypeTrans, cTypeMessage)
*--------------------------------------------------------------------*
Local oEasyIntEAI

	oEasyIntEAI := EasyIntEAI():New(cXML, nTypeTrans, cTypeMessage)
	
	oEasyIntEAI:oMessage:SetVersion("1.0")
	oEasyIntEAI:oMessage:SetMainAlias("SWB")
	oEasyIntEAI:SetModule("EIC",17)

	// Envio 
	oEasyIntEAI:SetAdapter("SEND"   , "MESSAGE",  "AP112SEND") //ENVIO                               (->Business)
	oEasyIntEAI:SetAdapter("RESPOND", "RESPONSE", "AP112RESP") //RESPOSTA SOBRE O ENVIO              (<-Response)
	// Envio 

	oEasyIntEAI:Execute()
	
Return oEasyIntEAI:GetResult() 
/* ====================================================*
* Função: AP110SEND(oMessage)
* Objetivo: Envio das parcelas de Cambio
* Obs: 
* =====================================================*/
*------------------------------------------------*
Function AP112SEND(oMessage) 
*------------------------------------------------* 
Local oXml       := EXml():New()
Local oBusCont   := ENode():New()
Local oBusinReq  := ENode():New() 
Local oRec       := ENode():New()
Local aOrd       := {}

aOrd := SaveOrd({"SWA","SWB","SW2","EC6","SYF","SW6","SW9"}) 

EC6->(DBSETORDER(1))//EC6_FILIAL+EC6_TPMODU+EC6_ID_CAM+EC6_IDENTC
EC6->(DBSEEK(xFilial("EC6")+"IMPORT"+IF((cAlias)->WB_EVENT == "608","101",(cAlias)->WB_EVENT) ))

   
oBusinReq:SetField("Operation"   ,"EICAP112")

oBusCont:SetField("CompanyId"         ,SM0->M0_CODIGO)
oBusCont:SetField("BranchId"          ,FWFilial())
oBusCont:SetField("DocumentPrefix"    ,EC6->EC6_PREFIX)
oBusCont:SetField("DocumentNumber"    ,(cAlias)->WB_NUMDUP)
oBusCont:SetField("DocumentParcel"    ,(cAlias)->WB_PARCELA)
oBusCont:SetField("DocumentTypeCode"  ,EC6->EC6_TPTIT)
oBusCont:SetField("VendorCode"        ,(cAlias)->WB_FORN)   
oBusCont:SetField("StoreId"           ,(cAlias)->WB_LOJA)   
oBusCont:SetField("DischargeSequence" ,(cAlias)->WB_SEQBX)   

oRec:SetField("BusinessRequest",oBusinReq)// OK
oRec:SetField("BusinessContent",oBusCont) //  OK
oXml:AddRec(oRec)

   
RestOrd(aOrd,.t.)

Return oXml


/* ====================================================*\
* Função: AP110RESP(oMessage)                          *
* Objetivo: Resposta do Envio                          *
* Obs:                                                 *
\* ====================================================*/
*------------------------------------------------*
Function AP112RESP(oMessage)
*------------------------------------------------*
Local aOrd := SaveOrd({"SWB"}) 

IF cAlias == 'SWB'
   SWB->(DBGOTO(nRec)) 
   SWB->(RecLock("SWB",.F.))
ENDIF


(cAlias)->WB_SEQBX := ""

IF cAlias == 'SWB'
  SWB->(MSUNLOCK())
ENDIF

oMessage:AddInList("RECEIVE", {"Sucesso" , "Registro Gravado no Destino" , Nil})

RestOrd(aOrd,.t.)
Return oMessage

