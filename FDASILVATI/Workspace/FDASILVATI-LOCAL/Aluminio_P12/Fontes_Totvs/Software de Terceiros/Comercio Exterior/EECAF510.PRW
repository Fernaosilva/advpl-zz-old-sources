#INCLUDE "Average.ch"
/*
Programa : EECAF510.PRW
Autor    : Alan Henrique Almeida da Costa - AHAC 
Data     : 11/07/14
Objetivo : Efetivação das Parcelas de Invoice
Uso      : Integração do Easy Siscoserv com Logix via WebService - EF TDE_REQ9.0_ESS - Projeto Proposta 140117
Revisão  : WFS - Abr/ 2015
           Toda a parcela alterada passa a ser excluída no ERP, para que seja possível
           desfazer a contabilização, quando esta existir.
           Após a exclusão, estas parcelas serão reenviadas ao ERP.
*/
*--------------------------------------------------------------------
Function EECAF510(cTab,nOpc)
*--------------------------------------------------------------------
LOCAL lOk      := .T.
PRIVATE cAlias := cTab
Private cFilEEQ := (cAlias)->EEQ_FILIAL,;
        cTpProc := (cAlias)->EEQ_TPPROC,;
        cHawb   := (cAlias)->EEQ_PROCES,;
        cPreEmb := (cAlias)->EEQ_PREEMB,;
        cNrInvo := (cAlias)->EEQ_NRINVO
Private aEnvia:= {}

Begin Sequence

   If Type("lMsErroAuto") == "L" .And. lMsErroAuto
      oAvObjEAI := AvObject():New()
   EndIf

   If !ExisteEnvio(nOpc)
      Break
   EndIf 

   MsAguarde({|| lOk:= EasyEnvEAI("EECAF510", nOpc)}, "Integração EAI - Título financeiro. Aguarde...") //"Integração EAI - Título Financeiro. Aguarde..."

   If Type("lMsErroAuto") == "L" .And. lMsErroAuto .and. !lOk
      EasyHelp(oAvObjEAI:GetStrErrors())
   EndIf

End Sequence

Return lOk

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

If Type("cAlias") == "U"
   cAlias := "EEQ"
EndIf

   oEasyIntEAI := EasyIntEAI():New(cXML, nTypeTrans, cTypeMessage)
   
   oEasyIntEAI:oMessage:SetVersion("1.000")
   oEasyIntEAI:oMessage:SetMainAlias(cAlias)
   oEasyIntEAI:SetModule("ESS",85)

   // Envio 
   oEasyIntEAI:SetAdapter("SEND"   , "MESSAGE",  "AF510SEND") //ENVIO                               (->Business)
   oEasyIntEAI:SetAdapter("RESPOND", "RESPONSE", "AF510RESP") //RESPOSTA SOBRE O ENVIO              (<-Response)
   // Envio 

   oEasyIntEAI:Execute()
   
Return oEasyIntEAI:GetResult() 

/* ====================================================*
* Função: AF510SEND(oMessage)
* Objetivo: Envio das parcelas da Invoice - SIGAESS
* Obs: 
* =====================================================*/
*------------------------------------------------*
Function AF510SEND(oMessage) 
*------------------------------------------------* 
Local oXml                 := EXml():New()
Local oBusiness            := ENode():New()
Local oBusinEvent          := ENode():New() 
Local oIdent               := ENode():New()  
Local oRec                 := ENode():New()
Local oListOfAccountPayable:= ENode():New()
Local oAccountPayable
Local aOrd                 := {}
Local dMaiorDt             := cTod("//")
Local cTpMod               := "EXPORT"
Local aParcelas            := AClone(aEnvia)
Local i

If (IsInCallStack("ESSRS400") .Or. IsInCallStack("ESSRS403") .Or. IsInCallStack("ESSPS401") .Or. IsInCallStack("ESSPS400") .Or. IsInCallStack("ESSIN100")) .Or. (Type("aAF500Auto") == "A" .And.  (aScan( aAF500Auto , { |X| AllTrim(Upper(X[1])) == "EEQ_REGIST" }) > 0 .Or. aScan( aAF500Auto , { |X| AllTrim(Upper(X[1])) == "EEQ_PROCES" }) > 0))
   cTpMod := "SISCSV"
EndIf

aOrd := SaveOrd({"ELA", "EEQ", "EC6"}) 
If nReg <> 0  //AHAC - 11/08/2014 - RecNo Private em EECAF500 - Origem da Chamada
   EEQ->(DBGOTO(nReg)) 
EndIf
ELA->(DBSETORDER(4))                                        //ELA_FILIAL+ELA_TPPROC+ELA_PROCES+ELA_NRINVO 
ELA->(DBSEEK(xFilial("ELA") + (cAlias)->EEQ_TPPROC + (cAlias)->EEQ_PROCES + (cAlias)->EEQ_NRINVO))
EC6->(DBSETORDER(1))                                        //EC6_FILIAL+EC6_TPMODU+EC6_ID_CAM+EC6_IDENTC
EC6->(DBSEEK(xFilial("EC6")+cTpMod+(cAlias)->EEQ_EVENT))

//<BusinessEvent>

   //Entity e Event
   oBusinEvent:SetField("Entity", "EECAF510")

   oBusinEvent:SetField("Event" , IF(nEAIEvent <> 5,"upsert","delete"))

      //<Identification>
      oKeyNode:= ENode():New()
      oKeyNode:SetField(EAtt():New("name","Branch"))
      oKeyNode:SetField(ETag():New("",cFilEEQ))
      oIdent:SetField(ETag():New("key",oKeyNode))

      oKeyNode:= ENode():New()
      oKeyNode:SetField(EAtt():New("name","Type"))
      oKeyNode:SetField(ETag():New("",cTpProc))
      oIdent:SetField(ETag():New("key",oKeyNode))

      oKeyNode:= ENode():New()
      oKeyNode:SetField(EAtt():New("name","Process"))
      oKeyNode:SetField(ETag():New("",cHawb))
      oIdent:SetField(ETag():New("key",oKeyNode))

      oKeyNode:= ENode():New()
      oKeyNode:SetField(EAtt():New("name","Invoice"))
      oKeyNode:SetField(ETag():New("",cNrInvo))
      oIdent:SetField(ETag():New("key",oKeyNode))

   //<Identification>

   oBusinEvent:SetField("Identification",oIdent)

//<BusinessEvent>

//capa
//<BusinessContent>
   oBusiness:SetField("CompanyId"             ,SM0->M0_CODIGO)
   oBusiness:SetField("CompanyInternalId"     ,SM0->M0_CODIGO)
   oBusiness:SetField("BranchId"              ,FWFilial())
   oBusiness:SetField("batchNumber"           ,"")//Não utilizado
   
   oListSrcDoc := ENode():New()
   oSourcDoc := ENode():New()
   oSourcDoc:SetField("SourceDocument",cHawb)
   oListSrcDoc:SetField("SourceDocument",oSourcDoc)
      
   cCodERP:=""
   IF SYF->(DBSEEK(xFilial("SYF")+(cAlias)->EEQ_MOEDA))
      IF EC6->EC6_TXCV == "2"
         cCodERP:= SYF->YF_CODCERP
      ELSE
         cCodERP:= SYF->YF_CODVERP
      ENDIF
   ENDIF

   For i := 1 To Len(aParcelas)
      
      EEQ->(dbGoTo(aParcelas[i]))
	  
      //oListOfAccountPayable
         oAccountPayable := ENode():New()
         oAccountPayable:SetField("InternalId"            ,EEQ->(RecNo()))
         oAccountPayable:SetField("DocumentPrefix"        ,EC6->EC6_PREFIX)
         oAccountPayable:SetField("DocumentNumber"        ,(cAlias)->EEQ_FINNUM)
         oAccountPayable:SetField("DocumentParcel"        ,(cAlias)->EEQ_PARC)
         oAccountPayable:SetField("DocumentTypeCode"      ,EC6->EC6_TPTIT)
         oAccountPayable:SetField("BlockAmendmentDocument","B")
   	  
         oAccountPayable:SetField("ListOfSourceDocument",oListSrcDoc)  
         oAccountPayable:SetField("IssueDate"           ,EasyTimeStamp(ELA->ELA_DTEMIS,.T.,.T.))
         oAccountPayable:SetField("DueDate"             ,EasyTimeStamp((cAlias)->EEQ_VCT,.T.,.T.))
         oAccountPayable:SetField("RealDueDate"         ,EasyTimeStamp(DataValida((cAlias)->EEQ_VCT),.T.,.T.))
         oAccountPayable:SetField("VendorCode"          ,(cAlias)->EEQ_FORN)
         oAccountPayable:SetField("VendorInternalId"    ,(cAlias)->EEQ_FORN)
         oAccountPayable:SetField("StoreId"             ,(cAlias)->EEQ_FOLOJA)
         oAccountPayable:SetField("NetValue"            ,(cAlias)->EEQ_VL-(cAlias)->EEQ_DESCON)
         oAccountPayable:SetField("GrossValue"          ,(cAlias)->EEQ_VL)
	  
         oAccountPayable:SetField("CurrencyCode"      ,cCodERP)
         oAccountPayable:SetField("CurrencyInternalId",EEQ->EEQ_MOEDA)
         oAccountPayable:SetField("CurrencyRate"      ,ELA->ELA_TX_MOE)
      
            oAppDistri := ENode():New()
               oApportionment:= ENode():New()
               oApportionment:SetField("CostCenterInternalId",EC6->EC6_CCUSTO)
               oApportionment:SetField("Value"         ,(cAlias)->EEQ_VL)
            oAppDistri:SetField("Apportionment",oApportionment)         
         
         oAccountPayable:SetField("ApportionmentDistribution",oAppDistri)
            
         oAccountPayable:SetField("Bank"         ,"")
         oAccountPayable:SetField("Observation"  ,EC6->EC6_DESC)
         oAccountPayable:SetField("Origin"       ,"SIGAESS")
         oAccountPayable:SetField("FinancialNatureInternalId", EC6->EC6_NATFIN)
	  
      oListOfAccountPayable:SetField("AccountPayableDocument", oAccountPayable)
   Next i
   
   oBusiness:SetField("ListOfAccountPayableDocument", oListOfAccountPayable)
   
   oRec:SetField("BusinessEvent"  ,oBusinEvent)
   oRec:SetField("BusinessContent",oBusiness)
   oXml:AddRec(oRec)
   
RestOrd(aOrd,.t.)

Return oXml

/* ====================================================*\
* Função: AF510RESP(oMessage)                          *
* Objetivo: Resposta do Envio                          *
* Obs:                                                 *
\* ====================================================*/
*------------------------------------------------*
Function AF510RESP(oMessage)
*------------------------------------------------*
Local oReturn        := oMessage:GetRetContent()
Local oBusinesEvent  := oMessage:GetEvtContent()
Local cEvento        := Upper(EasyGetXMLinfo(,oBusinesEvent,"_Event"))
Local oList, aArray, nEEQRec, i

If IsCpoInXML(oReturn,"_ListOfInternalIdDocument") .AND. IsCpoInXML(oReturn:_LISTOFINTERNALIDDOCUMENT,"_InternalIdDocument")

   oList:= oReturn:_ListOfInternalIdDocument:_InternalIdDocument

   If ValType(oList) <> "A"
      aArray := {oList}
   Else
      aArray := oList
   EndIf
   
   For i := 1 To len(aArray)
      nEEQRec := val(EasyGetXMLinfo(,aArray[i],"_Origin"))
      EEQ->(dbGoTo(nEEQRec))
      If EEQ->(!Eof()) .And. EEQ->EEQ_FILIAL == cFilEEQ;
                       .And. EEQ->EEQ_NRINVO == cNrInvo;
                       .And. EEQ->EEQ_PREEMB == cPreEmb
	  
         EEQ->(RecLock('EEQ',.F.))
         If cEvento == "DELETE"
            EEQ->EEQ_FINNUM := ""
         Else
            EEQ->EEQ_FINNUM := EasyGetXMLinfo(,aArray[i],"_destination")
         Endif
         EEQ->(MsUnLock())
		 
      EndIf
   Next i
EndIf

Return oMessage

/*
Função     : ExisteEnvio
Parâmetros : nOpc
Retorno    : Lógico
Objetivo   : Verificar se existem registros válidos para transmissão da integração EAI.
Autor      : WFS 
Data       : Abr/2015
Revisão    : 
*/

Static Function ExisteEnvio(nOpc)
Local lRet:= .T.
Local aRet:= {}
Local aRegs:= {}
Local nCont

Begin Sequence

   If nOpc == 5 //Delete
      aRegs:= AClone(aEAIDelete)
   Else //Upsert
      aRegs:= AClone(aEAIUpsert)
   EndIf

   For nCont:= 1 To Len(aRegs)

      EEQ->(DBGoTo(aRegs[nCont])) 

      /* Não serão enviadas parcelas liquidadas. Quando evento de exclusão, enviar apenas
         as parcelas que possuirem número do título. */
      If Empty(EEQ->EEQ_PGT) .And. (nOpc <> 5 .Or. !Empty(EEQ->EEQ_FINNUM)) 
         AAdd(aRet, aRegs[nCont])
      EndIf

   Next

   If Len(aRet) > 0
      /* Dados que serão integrados. */
      aEnvia:= AClone(aRet)
   Else
      lRet:= .F.
   EndIf
   
End Sequence

Return lRet
