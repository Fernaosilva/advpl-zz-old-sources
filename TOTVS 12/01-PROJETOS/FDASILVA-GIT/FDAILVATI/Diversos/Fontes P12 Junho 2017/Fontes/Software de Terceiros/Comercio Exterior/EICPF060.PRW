/*
Programa : EECPF060.PRW
Autor    : Alex Wallauer Ferreira AWF
Data     : 28/04/2014
Revisao  : 
Uso      : Manutencao de 
*/

//nclude "EEC.CH"
//#INCLUDE "EECAS125.ch"
//#COMMAND E_RESET_AREA => SAH->(DBSETORDER(1))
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
Local cAlias:="SA5"
Private nManuSJ5:=0

	oEasyIntEAI := EasyIntEAI():New(cXML, nTypeTrans, cTypeMessage)
	
	oEasyIntEAI:oMessage:SetVersion("2.002|2.003")
	oEasyIntEAI:oMessage:SetMainAlias("SA5")
	oEasyIntEAI:oMessage:SetBFunction( {|oEasyMessage| MATA060(oEasyMessage:GetEAutoArray("SA5"),oEasyMessage:GetOperation()) ,IF(!lMSErroAuto .AND. nManuSJ5#0,EICTU100(oEasyMessage:GetEAutoArray("SJ5"),,nManuSJ5),) } )

	oEasyIntEAI:SetModule("EIC",17)
	// Recebimento
	oEasyIntEAI:SetAdapter("RECEIVE", "MESSAGE",  "PF060RECB") //RECEBIMENTO DE BUSINESS MESSAGE     (->Business)
	oEasyIntEAI:SetAdapter("RESPOND", "MESSAGE",  "PF060RESB") //RESPOSTA SOBRE O RECEBIMENTO        (<-Response)

	oEasyIntEAI:Execute()
	
Return oEasyIntEAI:GetResult() 

*------------------------------------------------*
Function PF060RECB(oMessage) 
*------------------------------------------------* 
Local oBusinessCont := oMessage:GetMsgContent()
Local oBatch        := EBatch():New()
Local oRec          := ERec():New()
Local oExecAuto     := EExecAuto():New()
Local oBusinesEvent := oMessage:GetEvtContent()
Local cEvento       := Upper(EasyGetXMLinfo(,oBusinesEvent,"_Event"))
LOCAL cCod_I        := ""
LOCAL cDE           := ""
LOCAL cPara         := ""
LOCAL cForn         := ""
LOCAL cLoja         := ""

   oRec:SetField("A5_FORNECE" , cForn :=EasyGetXMLinfo("A5_FORNECE", oBusinessCont, "_VendorCode" ) ) //Cód. Fornecedor"
   oRec:SetField("A5_LOJA"    , cLoja :=AvKey(".","A5_LOJA"  ) ) 
   oRec:SetField("A5_PRODUTO" , cCod_I:=EasyGetXMLinfo("A5_PRODUTO", oBusinessCont, "_ItemCode" ) ) //Cód. Produto"
   oRec:SetField("A5_FABR"    , AvKey("" ,"A5_FABR"  ) )
   oRec:SetField("A5_FALOJA"  , AvKey("" ,"A5_FALOJA") )
   
   cDE:=EasyGetXMLinfo("AH_CODERP",oBusinessCont,"_FornecUnitOfMeasureCode" )//Na exclusao a TAG FornecUnitOfMeasureCode nem vem

   SAH->(DBSETORDER(2))//AH_FILIAL+AH_CODERP
   IF !EMPTY(cDE) .AND. SAH->(DBSEEK( xFILIAL()+cDE ))//Na exclusao a cDE é branco
      cDESA5:=AVKEY(SAH->AH_UNIMED,"A5_UNID")
      cDE:=AVKEY(SAH->AH_UNIMED,"J5_DE")
   ELSE
      cDESA5:=EasyGetXMLinfo("A5_UNID",oBusinessCont,"_FornecUnitOfMeasureCode" )
      cDE:=EasyGetXMLinfo("J5_DE",oBusinessCont,"_FornecUnitOfMeasureCode" )
   ENDIF
   SAH->(DBSETORDER(1))

   oRec:SetField("A5_UNID" , cDESA5 ) //Un. de Medida Forn."

   oExecAuto:SetField("SA5",oRec)
    
   IF cEvento == "DELETE"
      SA5->(DBSETORDER(1))//A5_FILIAL+A5_FORNECE+A5_LOJA+A5_PRODUTO
      SA5->(DBSEEK( xFILIAL()+cForn+cLoja+cCod_I ))
      cDE:=AVKEY(SA5->A5_UNID,"J5_DE")  
   ENDIF

   SB1->(DBSETORDER(1))
   SB1->(DBSEEK( xFILIAL()+cCod_I ))
   if AVKEY(SB1->B1_UM,"J5_PARA") <> cDE
	   oRec:= ERec():New()
	   oRec:SetField("J5_DE"    , cDE ) //Un. de Medida Forn."
	   oRec:SetField("J5_PARA"  , cParaSJ5:=AVKEY(SB1->B1_UM,"J5_PARA") )
	   oRec:SetField("J5_COEF"  , EasyGetXMLinfo("J5_COEF" , oBusinessCont, "_ConversionFactor" ) )
	   oRec:SetField("J5_COD_I" , cCod_I:=EasyGetXMLinfo("J5_COD_I", oBusinessCont, "_ItemCode" ) ) 
	   oRec:SetField("J5_FORN"  , cForn :=EasyGetXMLinfo("J5_FORN" , oBusinessCont, "_VendorCode" ) ) //Cód. Fornecedor"
	   oRec:SetField("J5_FORLOJ", cLoja :=AvKey(".","J5_FORLOJ") )
	
	   oExecAuto:SetField("SJ5",oRec)
	
	   SJ5->(DBSETORDER(1))//J5_FILIAL+J5_DE+J5_PARA+J5_COD_I+J5_FORN+J5_FORLOJ
	   IF cEvento == "DELETE"
	      If SJ5->(dbSeek(xFilial()+cDE+cParaSJ5+cCod_I+cForn+cLoja))
	//       VARINFO("ACHOU DELETE",cDE+cParaSJ5+cCod_I+cForn+cLoja)
	         nManuSJ5:=5//Excluir
	      ENDIF
	   ELSE
	      If SJ5->(dbSeek(xFilial()+cDE+cParaSJ5+cCod_I+cForn+cLoja))
	//       VARINFO("ACHOU",cDE+cParaSJ5+cCod_I+cForn+cLoja)
	         nManuSJ5:=4
	      ELSE
	//       VARINFO("NAO ACHOU",cDE+cParaSJ5+cCod_I+cForn+cLoja)
	         nManuSJ5:=3//Incluir
	      ENDIF
	   ENDIF
   EndIf
   
   oBatch:AddRec(oExecAuto) 

Return oBatch

*-------------------------------------------------*
Function PF060RESB(oMessage) 
*-------------------------------------------------*
Local oXml      := EXml():New()
Local oBusinessCont:= oMessage:GetMsgContent()

    If !oMessage:HasErrors()
        //cInternalId	:= EasyGetXMLinfo(, oBusinessCont, "_CustomerVendorInternalId")
        oRespond  := ENode():New() 
        oRespond:SetField('CustomerVendorInternalId', EasyGetXMLinfo(, oBusinessCont, "_CustomerVendorInternalId"))
        oRespond:SetField('ItemInternalId', EasyGetXMLinfo(, oBusinessCont, "_ItemInternalId"))
        
    Else     
       oXMl := oMessage:GetContentList("RESPONSE")
    EndIf

Return oRespond


Return oXml