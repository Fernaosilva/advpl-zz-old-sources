#INCLUDE "TOTVS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "RESTFUL.CH"

#INCLUDE "RHNP07.CH"

Function RHNP07()
Return .T.

WSRESTFUL Setting DESCRIPTION STR0001 //"Serviços de Contexto"

WSDATA employeeId	As String Optional
WSDATA WsNull		As String Optional
WSDATA type		As String Optional

WSMETHOD GET getAllContexts ;
 DESCRIPTION STR0002 ; //"Retorna os contextos do usuário para seleção." 
 WSSYNTAX "/setting/contexts" ;
 PATH "/contexts" ;
 PRODUCES 'application/json;charset=utf-8'

WSMETHOD GET getContext ;
 DESCRIPTION STR0003 ; //"Retorna o contexto corrente do usuário." 
 WSSYNTAX "/setting/context" ;
 PATH "/context" ;
 PRODUCES 'application/json;charset=utf-8' 

WSMETHOD PUT setContext ;
 DESCRIPTION STR0004 ; //"Atualiza o contexto selecionado."
 WSSYNTAX "/setting/context" ;
 PATH "/context" ;
 PRODUCES 'application/json;charset=utf-8'

END WSRESTFUL


// -------------------------------------------------------------------
// - GET RESPONSÁVEL POR RETORNAR OS CONTEXTOS DO USUÁRIO LOGADO.
// -------------------------------------------------------------------
WSMETHOD GET getAllContexts  WSREST Setting

Local cJsonObj 	 	:= "JsonObject():New()"
Local oItem		 	:= &cJsonObj
Local oMessages	  	:= &cJsonObj
Local oValida        := &cJsonObj
Local cBranchVld		:= ""
Local cMatSRA			:= ""
Local cLogin			:= ""
Local cToken         := ""
Local aItemCtx       := {}
Local aDadosCtx  		:= {}
Local aMessages		:= {}


::SetHeader('Access-Control-Allow-Credentials' , "true")
cToken  := Self:GetHeader('Authorization')

cMatSRA    := GetRegisterHR(cToken)
cBranchVld := GetBranch(cToken)
cLogin     := GetLoginHR(cToken)

If Empty(cBranchVld) .Or. Empty(cMatSRA) .Or. Empty(cLogin)
	oMessages["type"]   := "error"
	oMessages["code"]   := "401"
	oMessages["detail"] := EncodeUTF8(STR0005) //"Dados inválidos para validação do contexto."
	
	Aadd(aMessages,oMessages)
Else
	//Busca multiplus vínculos 
	getMultV(cBranchVld,cMatSRA,cLogin,cJsonObj,@aDadosCtx,@aItemCtx,.T.)
EndIf


// - Por por padrão todo objeto tem
// - data: contendo a estrutura do JSON
// - messages: para determinados avisos
// - length: informativo sobre o tamanho.
oItem["data"]   := Iif(Empty(aDadosCtx),oValida,aDadosCtx)
oItem["length"] := Iif(Empty(aDadosCtx),1,Len(aDadosCtx))
If Len(aDadosCtx) < 1
    oMessages["type"]   := "info"
    oMessages["code"]   := ""
    oMessages["detail"] := EncodeUTF8(STR0008) //"Nenhuma matrícula localizada no serviço de contexto."
    
    Aadd(aMessages, oMessages)
EndIf
oItem["messages"] := aMessages

cJson := FWJsonSerialize(oItem, .F., .F., .T.)
::SetResponse(cjson)


Return(.T.) 


// -------------------------------------------------------------------
// - GET RESPONSÁVEL POR RETORNAR O CONTEXTO ATUAL DO USUÁRIO LOGADO.
// -------------------------------------------------------------------
WSMETHOD GET getContext  WSREST Setting

Local cJsonObj      := "JsonObject():New()"
Local oItem         := &cJsonObj
Local oMessages     := &cJsonObj
Local oValida       := &cJsonObj
Local cBranchVld    := ""
Local cMatSRA       := ""
Local cLogin        := ""
Local cToken        := ""
Local aItemCtx      := {} 
Local aDadosCtx     := {}
Local aMessages     := {}


::SetHeader('Access-Control-Allow-Credentials' , "true")
cToken  := Self:GetHeader('Authorization')


cMatSRA    := GetRegisterHR(cToken)
cBranchVld := GetBranch(cToken)
cLogin     := GetLoginHR(cToken)

If Empty(cBranchVld) .Or. Empty(cMatSRA) .Or. Empty(cLogin)
    cJson := resultSetContext(,.F.)
Else
    //Carrega contexto atual 
    getMultV(cBranchVld,cMatSRA,cLogin,cJsonObj,@aDadosCtx,@aItemCtx,.F.)

    //prepara json retorno
    cJson := resultSetContext(aItemCtx,.F.)
EndIf

::SetResponse(cjson)

Return(.T.) 


// -------------------------------------------------------------------
// - PUT RESPONSÁVEL POR ATUALIZAR O CONTEXTO DO USUÁRIO LOGADO.
// -------------------------------------------------------------------
WSMETHOD PUT setContext WSREST Setting

Local cJsonObj      := "JsonObject():New()"
Local oItem         := &cJsonObj
Local oMessages     := &cJsonObj
Local oValida       := &cJsonObj
Local cToken        := ""
Local cKey          := ""
Local cBranchVld    := ""
Local cMatSRA       := ""
Local cLogin        := ""
Local cBody         := ""

Local cRetorno      := ""
Local aRetData      := {}

Local aItemCtx      := {} 
Local aParte01      := {}
Local aParte02      := {}
Local aParte03      := {}
Local aEmpID        := {}
Local aDadosCtx     := {}
Local aMessages     := {}


cToken      := Self:GetHeader('Authorization')

cMatSRA     := GetRegisterHR(cToken)
cBranchVld  := GetBranch(cToken)
cLogin      := GetLoginHR(cToken)

cBody       := ::GetContent()


If Empty(cBranchVld) .Or. Empty(cMatSRA) .Or. Empty(cLogin) .Or. Empty(cBody)
    cJson := resultSetContext(,.T.)
Else
    //******parse employeeID, exemplo:
    // "{"current":false,"branchName":"COORDENAÇÃO RH MOBILE         ","status":"active","companyName":"Filial BELO HOR/Grupo TOTVS 1","employeeID":"D MG 01 |00502 |000207","employeeType":"internal"}"
    cBody       := substr(cBody,2,len(cbody)-1)             //retira {
    aParte01    := StrTokArr(cBody, ",")                    //cria ocorrências, separa ',' 
    aParte02    := StrTokArr(aParte01[5], ":")              //cria ocorrências para employeeID, separa ':'
    aParte02[2] := substr(aParte02[2],2,len(aParte02[2])-2) //retira aspas do conteúdo importante
    aParte03    := StrTokArr(aParte02[2], "|")              //separa filial,matrícula,login

    //Atualiza novo token
    cKey   := aParte03[2]+"|"+cLogin+"|"+aParte03[3]+"|"+DtoS(dDataBase)+"|"+aParte03[1]
    cToken := FwJWT2Bear(GetConfig("RESTCONFIG","userId", ""),{"payments/","payment/","data/","team/", "request/", "timesheet/", "/team/", "setting/"},Date(),Seconds() + Val(GetConfig("RESTCONFIG","RefreshTokenTimeout", 300)),Nil,Nil,{ {"key",cKey} })

    //configura o header
    ::SetHeader('Access-Control-Allow-Credentials' , "true")
    ::SetHeader('Set-Authorization', 'Bearer ' + cToken)

    //prepara informações 
    getMultV(aParte03[1],aParte03[2],cLogin,cJsonObj,@aDadosCtx,@aItemCtx,.F.)

    //prepara json retorno
    cJson := resultSetContext(aItemCtx,.T.)
EndIf

::SetResponse(cjson)

Return (.T.)



// -------------------------------------------------------------------
// -------------------------------------------------------------------
// - FUNCIONALIDADES DIVERSAS DO SERVIÇO.
// -------------------------------------------------------------------

/*/{Protheus.doc}getMultV()
- Prepara os dados para o caregamento de múltiplos vínculos do usuário.
@author:	Marcelo Faria
/*/

Function getMultV(cBranchVld,cMatSRA,cLogin,cJsonObj,aDadosCtx,aItemCtx,lContext)

Local nI            := 0
Local aInfo         := {}
Local aRet          := {}
Local aDadosFunc    := {}
Local oItemData     := Nil

Default cBranchVld  := FwCodFil()
Default cMatSRA     := ""
Default cLogin      := ""
Default cJsonObj    := "JsonObject():New()"
DEFAULT aDadosCtx   := {}
DEFAULT aItemCtx    := {}


//Busca todas as matrículas do usuário logado
If lContext .and. MatParticipant(cLogin, @aRet, .T.)
			
    For nI := 1 to len(aRet)
			
        //busca dados passando filial e matrícula
        If fGetFunc(aRet[nI,3], aRet[nI,1], @aDadosFunc)

            oItemData                 :=  &cJsonObj                               
            oItemData["employeeType"] := "internal"

            //descrição do departamento
            oItemData["branchName"]   := alltrim(EncodeUTF8(fDesc('SQB',aDadosFunc[1][2],'SQB->QB_DESCRIC',,,1)))

            //dados do funcionário para autenticação (Filial+Mat+Codigo) 
            oItemData["employeeID"]   := aRet[nI,3]+"|"+aRet[nI,1]+"|"+RD0->RD0_CODIGO

            //verifica situação atual
            If SRA->RA_SITFOLH == "D" .And. SRA->RA_RESCRAI $ '30/31'
               oItemData["status"]    := "inactive"
            Else
               oItemData["status"]    := "active"
            EndIf               
           
            //identifica qual a matrícula corrente do funcionário
            //If nI == 1
            If alltrim(aRet[nI,1]) == cMatSRA
                oItemData["current"]  := .T.                        
            Else
                oItemData["current"]  := .F.                        
            EndIf

            If !fInfo(@aInfo,cBranchVld)
                oItemData["companyName"] := ""
            Else            
                //descrição da filial/empresa
                oItemData["companyName"] := alltrim(aInfo[1]) +'/' +alltrim(aInfo[2])
            EndIf    


            //carrega matrícula localizada 
            Aadd(aDadosCtx,oItemData)
            oItemData := Nil
        Endif

    Next

Else

    //Carrega apenas o contexto da matrícula atual
    If fGetFunc(cBranchVld, cMatSRA, @aDadosFunc)

        oItemData                 :=  &cJsonObj                               
        oItemData["employeeType"] := "internal"

        //descrição do departamento
        oItemData["branchName"]   := EncodeUTF8(fDesc('SQB',aDadosFunc[1][2],'SQB->QB_DESCRIC',,,1))

        //dados do funcionário para autenticação (Filial+Mat+Codigo) 
        oItemData["employeeID"]   := cBranchVld+"|"+cMatSRA+"|"+RD0->RD0_CODIGO

        //verifica situação atual
        If SRA->RA_SITFOLH == "D" .And. SRA->RA_RESCRAI $ '30/31'
           oItemData["status"]    := "inactive"
        Else
           oItemData["status"]    := "active"
        EndIf               
           
        //identifica qual a matrícula corrente do funcionário
        oItemData["current"]  := .T.                        

        If !fInfo(@aInfo,cBranchVld)
            oItemData["companyName"] := ""
        Else            
           //descrição da filial/empresa
           oItemData["companyName"] := alltrim(aInfo[1]) +'/' +alltrim(aInfo[2])
        EndIf    

        //carrega matrícula localizada 
        Aadd(aItemCtx,oItemData["employeeID"])
        Aadd(aItemCtx,oItemData["branchName"])
        Aadd(aItemCtx,oItemData["companyName"])
        
        //carrega matrícula localizada 
        Aadd(aDadosCtx,oItemData)
        oItemData := Nil
    Endif

EndIf

Return(Nil)


/*/{Protheus.doc}resultSetContext()
- Prepara o json para retorno de atualziação do contextocontext

@author:    Marcelo Faria
/*/

Function resultSetContext(aItemCtx,lSet)
Local cRet := ""
Local cMsg := ""

DEFAULT aItemCtx := {}
DEFAULT lSet     := .F.

/*
cRetorno :=   '{  "data": {  "data": {"branchName": "COORDENACAO RH MOBILE",';
            + '"companyName":"Filial BELO HOR/Grupo TOTVS 1",'  ;
            + '"current":true,'                                 ;
            + '"employeeID":"D MG 01 |00502 |000206",'          ;
            + '"employeeType":"internal",'                      ;
            + '"status":"active" }, '                           ;
            + '"length": 1 ,'                                   ;
            + '"messages": {"code": null, "type": "success", "detail": "result ok"} } }'
*/            

If len(aItemCtx) > 0

   cRet  :=   '{  "data": { '                                               ;
            + '"employeeType":"internal",'                                  ;
            + '"status":"active",'                                          ;
            + '"employeeID":"' +aItemCtx[1]                           +'",' ; //"D MG 01 |00502 |000206
            + '"branchName":"' +EncodeUTF8(aItemCtx[2])               +'",' ; //COORDENACAO RH MOBILE
            + '"companyName":"'+EncodeUTF8(aItemCtx[3])               +'",' ; //Filial BELO HOR/Grupo TOTVS 1
            + '"current":true'                                              ;
            + '},'                                                          ;
            + '"messages": [{'                                              ;
            + '"code": null,'                                               ;
            + '"type": "success",'                                          ;
            + '"detail": "'   +'Contexto alterado com sucesso!'       +'"'  ; //Contexto alterado com sucesso!
            + '}],'                                                         ;
            + '"length": 1 ,'                                               ;
            + '"HttpStatusCode": 200'                                       ;
            + '}'

Else

   If lSet 
      //PUT Context
      cMsg := EncodeUTF8(STR0009) //"Não foi possível atualizar o contexto!"
   Else
      //Get Context
      cMsg := EncodeUTF8(STR0010) //"Não foi possível buscar o contexto!"
   Endif

   cRet  :=   '{  "data": { '                                   ;
            + '"employeeType":"",'                              ;
            + '"status":"",'                                    ;
            + '"employeeID":"",'                                ;
            + '"branchName": "",'                               ;
            + '"companyName":"",'                               ;
            + '"current":false'                                 ;
            + '},'                                              ;
            + '"messages": [{'                                  ;
            + '"code": 204,'                                    ;
            + '"type": "error",'                                ;
            + '"detail": ' +'"' +cMsg +'"'                      ;
            + '}],'                                             ;
            + '"length": 1 ,'                                   ;
            + '"HttpStatusCode": 204'                           ;
            + '}'
Endif

Return(cRet)
