#include 'protheus.ch'
#include 'apwebsrv.ch'
#INCLUDE 'XMLXFUN.CH'
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "WSPCP.CH"

Function __WSPCP()
Return

WSSERVICE WSPCP ;
    DESCRIPTION STR0001 ; //"WebService utilizado pelas rotinas do PCP Protheus."
    NAMESPACE 'http://webservices.totvs.com.br/'

    WSDATA cXml           AS STRING
    WSDATA cResponse      AS STRING

    WSMETHOD receiveMessage   ;
        DESCRIPTION STR0002 //"Recebe uma mensagem XML, no padrão definido pelo XSD Totvs."
ENDWSSERVICE

WSMETHOD receiveMessage WSRECEIVE cXml WSSEND cResponse WSSERVICE WSPCP
   Local cEmpIntg     := Iif(Type('cEmpAnt')=='C',cEmpAnt,'')
   Local cFilIntg     := Iif(Type('cFilAnt')=='C',cFilAnt,'')
   
   ::cResponse := StartJob("WSPCPRUN",getEnvServer(),.T.,::cXml,cEmpIntg,cFilIntg)
   
Return .T.

Function WSPCPRUN(cXml,cEmpOri,cFilOri)

   Local bError       := ErrorBlock({|e| wspcpexecp(e)})
   Local cEmpIntg     := cEmpOri
   Local cFilIntg     := cFilOri
   Local cStatus      := ""
   Local cMsg         := ""
   Local cTransac     := ""
   Local cIdMes       := ""
   Local nI           := 0
   Local lExecuta     := .T.
   Local cStatusPrc   := ""
   Local cXmlRet      := ""

   Private aRetorno   := {}
   Private oXml
   Private lErro      := .F.
   Private aMsg       := {}
   Private cMaquina   := ""
   Private cNumOp     := ""
   Private cProduto   := ""
   Private cOperacao  := ""
   Private nQtdSOG    := 0
   Private dDateIni   := Nil
   Private cHoraIni   := ""
   Private dDateFim   := Nil
   Private cHoraFim   := ""
   Private lOnlyEstrn := .F.
   Private cMotivo    := ""
   Private cMovimento := ""
   Private cPrdOrigem := ""
   Private cPrdDestin := ""
   Private cLocOrigem := ""
   Private cLocDestin := ""
   Private cMesIDIntg := ""
   Private cRotina    := ""
   Private lReprocess := .F.
   Private lRunPPI    := .F.
   Private aDadosSOG  := {}

   BEGIN SEQUENCE

	If !Empty(cEmpOri) .And. !Empty(cFilOri)
		RpcSetType(3)
		RpcSetEnv(cEmpOri,cFilOri)
	EndIf

   cXml := EncodeUTF8(cXml)
   //Retira tabulação e quebras de linha.
   cXml := StrTran(cXml, CHR(10), " " )
   cXml := StrTran(cXml, CHR(13), " " )
   cXml := StrTran(cXml, CHR(9), " " )
   cXml := AllTrim(cXml)

   //Realiza o Parse do XML recebido.
   aRetorno := parseXml(cXml, @oXml)
   If !aRetorno[1]
      //Erro. Retorna mensagem.
      Return getReturn(.F.,aRetorno[2], cXml,"","")
   EndIf
   
   If Type("oXml:_TotvsMessage:_MessageInformation:_CompanyId:Text") != "U" .And. !Empty(oXml:_TotvsMessage:_MessageInformation:_CompanyId:Text)
      cEmpIntg := oXml:_TotvsMessage:_MessageInformation:_CompanyId:Text
   Else
      cEmpIntg := cEmpOri
   EndIf

   If Type("oXml:_TotvsMessage:_MessageInformation:_BranchId:Text") != "U" .And. !Empty(oXml:_TotvsMessage:_MessageInformation:_BranchId:Text)
      cFilIntg := oXml:_TotvsMessage:_MessageInformation:_BranchId:Text
   Else
      cFilIntg := cFilOri
   EndIf

   If !FWFilExist(cEmpIntg,cFilIntg)
      Return {.F.,"CompanyId|BranchId inválidos.",cEmpAnt,cFilAnt,""}
   EndIf
   
   changeEmp(cEmpIntg,cFilIntg)   

   If Empty(oXml)
      parseXml(cXml, @oXml)
   EndIf
   
   If Type("oXml:_TotvsMessage:_MessageInformation:_Product:_Name:Text") != "U" .And. !Empty(oXml:_TotvsMessage:_MessageInformation:_Product:_Name:Text)
      If Upper(AllTrim(oXml:_TotvsMessage:_MessageInformation:_Product:_Name:Text)) == "PPI"
         lRunPPI := .T.
      EndIf
   EndIf
   If Type("oXml:_TotvsMessage:_MessageInformation:_Transaction:Text") != "U"
      cTransac := AllTrim(Upper(oXml:_TotvsMessage:_MessageInformation:_Transaction:Text))
   EndIf
   
   //Busca o ID de integração do PC-Factory
   If lRunPPI .And. !Empty(cTransac) .And. CHKFILE("SOH")
      If Type("oXml:_TotvsMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key") == "O"
         If Type("oXml:_TotvsMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key:_Name:Text") != "U"
            If AllTrim(Upper(oXml:_TotvsMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key:_Name:Text)) == "IDPCFACTORY"
               If Type("oXml:_TotvsMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key:Text") != "U"
                  cIdMes := oXml:_TotvsMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key:Text
               EndIf
            EndIf
            If AllTrim(Upper(oXml:_TotvsMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key:_Name:Text)) == "REPROCESS"
               If Type("oXml:_TotvsMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key:Text") != "U"
                  If AllTrim(Upper(oXml:_TotvsMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key:Text))=="TRUE"
                     lReprocess := .T.
                  Else
                     lReprocess := .F.
                  EndIf
               EndIf
            EndIf
         EndIf
      ElseIf Type("oXml:_TotvsMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key") == "A"
         For nI := 1 To Len(oXml:_TotvsMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key)
            If Type("oXml:_TotvsMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key["+cValToChar(nI)+"]:_Name:Text") != "U"
               If AllTrim(Upper(oXml:_TotvsMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key[nI]:_Name:Text)) == "IDPCFACTORY"
                  If Type("oXml:_TotvsMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key["+cValToChar(nI)+"]:Text") != "U"
                     cIdMes := oXml:_TotvsMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key[nI]:Text
                  EndIf
               EndIf
               If AllTrim(Upper(oXml:_TotvsMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key[nI]:_Name:Text)) == "REPROCESS"
                  If Type("oXml:_TotvsMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key["+cValToChar(nI)+"]:Text") != "U"
                     If AllTrim(Upper(oXml:_TotvsMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key[nI]:Text))=="TRUE"
                        lReprocess := .T.
                     Else
                        lReprocess := .F.
                     EndIf
                  EndIf
               EndIf
            EndIf
         Next nI
      EndIf
      If !Empty(cIdMes) .And. FindFunction('PCPVldIMes')
         If !PCPVldIMes(cIdMes,@cMsg, @cStatusPrc,@lReprocess)
            Return getReturn(.F.,cMsg, cXml, cStatusPrc, cIdMes)
         Else
            PCPAtuSOH(cTransac, cIdMes, "", "0")
         EndIf
      EndIf
   EndIf
   
   cMesIDIntg := cIdMes
   
   //Executa a integração, chamando o adapter responsável pela mensagem.
   aRetorno := execInteg(cXml,cTransac)
   If Empty(oXml)
      parseXml(cXml, @oXml)
   EndIf
   
   If aRetorno[1] .And. !lErro .And. Len(aDadosSOG) > 0
   	For nI := 1 To Len(aDadosSOG)
        PCPCriaSOG(aDadosSOG[nI,1], ;
                   aDadosSOG[nI,2], ;
                   aDadosSOG[nI,3], ;
                   aDadosSOG[nI,4], ;
                   aDadosSOG[nI,5], ;
                   aDadosSOG[nI,6], ;
                   aDadosSOG[nI,7], ;
                   aDadosSOG[nI,8], ;
                   aDadosSOG[nI,9], ;
                   aDadosSOG[nI,10], ;
                   aDadosSOG[nI,11], ;
                   aDadosSOG[nI,12], ;
                   aDadosSOG[nI,13], ;
                   Iif(lReprocess,"Reprocessado. ","") + aDadosSOG[nI,14], ;
                   aDadosSOG[nI,15], ;
                   aDadosSOG[nI,16], ;
                   aDadosSOG[nI,17], ;
                   aDadosSOG[nI,18], ;
                   aDadosSOG[nI,19], ;
                   aDadosSOG[nI,20], ;
                   aDadosSOG[nI,21])
   	Next nI
   EndIf
   
   If !((!lErro .And. aRetorno[1]) .And. lOnlyEstrn)
      changeEmp(aRetorno[3],aRetorno[4])
      If lErro
         cStatus := "2"
         cMsg    := aMsg[1]
      Else
         cStatus := Iif(aRetorno[1],"1","2")
         cMsg    := Iif(aRetorno[1],"OK",aRetorno[2])
      EndIf
      
      PCPCriaSOG(aRetorno[5], ;
                 cMaquina, ;
                 cNumOp, ;
                 cProduto, ;
                 nQtdSOG, ;
                 dDateIni, ;
                 cHoraIni, ;
                 dDateFim, ;
                 cHoraFim, ;
                 oXml, ;
                 cStatus, ;
                 Iif(lOnlyEstrn, "1", "2"), ;
                 cOperacao, ;
                 Iif(lReprocess,"Reprocessado. ","") + cMsg, ;
                 cMotivo, ;
                 cMovimento, ;
                 cPrdDestin, ;
                 cPrdOrigem, ;
                 cLocOrigem, ;
                 cLocDestin, ;
                 cIdMes)
      
      If !Empty(cIdMes) .And. FindFunction('PCPAtuSOH')
         If cTransac $ "STOPREPORT|PRODUCTIONAPPOINTMENT" .And. !Empty(aRetorno[2])
            cMsg := aRetorno[2]
         EndIf
         cMsg := Iif(lReprocess,"Reprocessado. ","")+cMsg
         PCPAtuSOH(cTransac, cIdMes, cMsg, cStatus)
      EndIf
   EndIf

   If lOnlyEstrn .And. cTransac $ "STOPREPORT|PRODUCTIONAPPOINTMENT"
      If !Empty(cIdMes) .And. FindFunction('PCPAtuSOH')
         cMsg := Iif(lReprocess,"Reprocessado. ","") + Iif(aRetorno[1],"OK",aRetorno[2])
         cStatus := Iif(aRetorno[1],"1","2")
         PCPAtuSOH(cTransac, cIdMes, cMsg, cStatus)
      EndIf
   EndIf

   If !aRetorno[1]
      //Erro. Retorna mensagem.
      Return getReturn(.F.,aRetorno[2], cXml,"",cIdMes)
   EndIf

   If lErro
      cXmlRet := getReturn(.F.,aMsg[1], cXml,"",cIdMes)
   Else
      cXmlRet := getReturn(.T.,Iif(Empty(aRetorno[2]),"OK",aRetorno[2]), cXml,"",cIdMes)
   EndIf

   RECOVER
   If !aRetorno[1]
      cXmlRet := getReturn(.F.,aRetorno[2], cXml,"",cIdMes)
      If !Empty(cIdMes) .And. FindFunction('PCPAtuSOH')
         PCPAtuSOH(cTransac, cIdMes, Iif(lReprocess,"Reprocessado. ","")+aRetorno[2], "2")
      EndIf
      PCPCriaSOG(cRotina, ;
                 cMaquina, ;
                 cNumOp, ;
                 cProduto, ;
                 nQtdSOG, ;
                 dDateIni, ;
                 cHoraIni, ;
                 dDateFim, ;
                 cHoraFim, ;
                 oXml, ;
                 "2", ;
                 Iif(lOnlyEstrn, "1", "2"), ;
                 cOperacao, ;
                 Iif(lReprocess,"Reprocessado. ","")+aRetorno[2], ;
                 cMotivo, ;
                 cMovimento, ;
                 cPrdDestin, ;
                 cPrdOrigem, ;
                 cLocOrigem, ;
                 cLocDestin, ;
                 cIdMes)
      Return cXmlRet
   EndIf
   If lErro
      cXmlRet := getReturn(.F.,aMsg[1], cXml,"",cIdMes)
      If !Empty(cIdMes) .And. FindFunction('PCPAtuSOH')
         PCPAtuSOH(cTransac, cIdMes, Iif(lReprocess,"Reprocessado. ","")+aMsg[1], "2")
      EndIf
      PCPCriaSOG(cRotina, ;
                 cMaquina, ;
                 cNumOp, ;
                 cProduto, ;
                 nQtdSOG, ;
                 dDateIni, ;
                 cHoraIni, ;
                 dDateFim, ;
                 cHoraFim, ;
                 oXml, ;
                 "2", ;
                 Iif(lOnlyEstrn, "1", "2"), ;
                 cOperacao, ;
                 Iif(lReprocess,"Reprocessado. ","")+aMsg[1], ;
                 cMotivo, ;
                 cMovimento, ;
                 cPrdDestin, ;
                 cPrdOrigem, ;
                 cLocOrigem, ;
                 cLocDestin, ;
                 cIdMes)
   EndIf

   END SEQUENCE
Return cXmlRet

Function wspcpexecp(e)
   conout(Replicate("-",70) + CHR(10) + AllTrim(e:description) + CHR(10) + e:errorStack + Replicate("-",70))
   lErro := .T.
   If Type('aMsg') == "A"
      aAdd(aMsg,e:description)
   EndIf
   If Type('aStack') == "A"
      aAdd(aStack,e:errorStack)
   EndIf
   disarmTransaction()
BREAK

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} parseXml

Realiza o parse do XML recebido, e o transforma em um objeto.

@param cXml    - String contendo o XML que será transformado em objeto.
@param oNewXml - Objeto que será criado. Deve-se passar este parâmetro por referência. (@oXml)

@return aRet[1] -> Identificador se foi possível ou não realizar o parse do xml.
        aRet[2] -> Mensagem de retorno

@author  Lucas Konrad França
@version P12
@since   22/09/2015
/*/
//-------------------------------------------------------------------------------------------------
Static Function parseXml(cXml, oNewXml)
   Local aRet := {.T.,""}
   Local cError   := ""
   Local cWarning := ""
   Local cPath    := CriaTrab(, .F.)
   Local nHandle  := 0

   cPath := "\"+AllTrim(cPath)+".xml"

   //Retira quebras de linha
   cXml := StrTran(cXml, CHAR(10), "")
   cXml := StrTran(cXml, CHAR(13), "")

   //Cria o arquivo XML físicamente para realizar a leitura através da função XmlParserFile.
   nHandle := FCreate(cPath)
   If nHandle > -1
      //Grava o conteúdo do xml recebido por parâmetro no arquivo criado.
      FWrite(nHandle,AllTrim(cXml))
      //Fecha o arquivo.
      FClose(nHandle)
      //Realiza a leitura do arquivo.
      oNewXml := XmlParserFile( cPath, "_", @cError, @cWarning )
      //Exclui o arquivo físico do sistema.
      FErase(cPath)
      If oNewXml == Nil .Or. !Empty(cError) .Or. !Empty(cWarning)
         aRet[2] := STR0003 + AllTrim(cError) + " | " + AllTrim(cWarning) //"Não foi possível interpretar o arquivo XML. " ERRO | WARNING
         aRet[1] := .F.
      EndIf
   Else
      aRet[2] := STR0004 //"Erro ao realizar a leitura do arquivo XML."
      aRet[1] := .F.
   EndIf
Return aRet

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getReturn

Cria a mensagem de retorno para o PPI.

@param lStatus	- Identifica se o retorno é de erro (.F.) ou de execução OK (.T.).
@param cMsg	- Mensagem que será retornada.
@param cXmlOrg	- XML que foi recebido
@param cStatus	- Status do processamento, quando utilizado o ID-MES, para validar mensagens já processadas.
@param cIdMes	- Id de processamento do Totvs MES.

@author  Lucas Konrad França
@version P12
@since   22/09/2015
/*/
//-------------------------------------------------------------------------------------------------
Static Function getReturn(lStatus, cMsg, cXmlOrg, cStatus, cIdMes)
   Local cXmlRet    := ""
   Local cSchemaLoc := ""
   Local cTransac   := ""
   Local cVersion   := "1.000"
   Local cStdVersio := "1.0"
   Local cUUID      := "1"
   Local cGenerated := ""
   Local cProdName  := ""
   Local cCode      := "1"

   cGenerated := SubStr(DTOS(Date()), 1, 4) + '-' + SubStr(DTOS(Date()), 5, 2) + '-' + SubStr(DTOS(Date()), 7, 2) + 'T' + Time()

   If Type("oXml:_TotvsMessage:_MessageInformation:_Transaction:Text") != "U"
      cTransac := AllTrim(Upper(oXml:_TotvsMessage:_MessageInformation:_Transaction:Text))
      Do Case
         Case cTransac == "PRODUCTIONAPPOINTMENT"
            cSchemaLoc := "xmlschema/general/events/ProductionAppointment_1_001.xsd"
         Case cTransac == "STOPREPORT"
            cSchemaLoc := "xmlschema/general/events/StopReport_1_000.xsd"
         Case cTransac == "WASTEREASON"
            cSchemaLoc := "xmlschema/general/events/WasteReason_1_000.xsd"
         Case cTransac == "STOPREASON"
            cSchemaLoc := "xmlschema/general/events/StopReason_1_000.xsd"
         Case cTransac == "STOCKLEVEL"
            cSchemaLoc := "xmlschema/general/requests/StockLevel_2_000.xsd"
         Case cTransac == "MOVEMENTSINTERNAL"
            cSchemaLoc := "xmlschema/general/events/MovementsInternal_1_001.xsd"
         Case cTransac == "REFUSAL"
            cSchemaLoc := "xmlschema/general/events/Refusal_1_000.xsd"
      EndCase
   EndIf

   If Type("oXml:_TOTVSMessage:_MessageInformation:_version:Text") != "U" .And. !Empty(oXml:_TOTVSMessage:_MessageInformation:_version:Text)
      cVersion := StrTokArr(oXml:_TOTVSMessage:_MessageInformation:_version:Text, ".")[1]
   Else
      If Type("oXml:_TOTVSMessage:_MessageInformation:_StandardVersion:Text") != "U" .And. !Empty(oXml:_TOTVSMessage:_MessageInformation:_StandardVersion:Text)
         cStdVersio := StrTokArr(oXml:_TOTVSMessage:_MessageInformation:_StandardVersion:Text, ".")[1]
      Endif
   EndIf
   
   If Empty(cIdMes)
      If Type("oXml:_TOTVSMessage:_MessageInformation:_UUID:Text") != "U"
         cUUID := oXml:_TOTVSMessage:_MessageInformation:_UUID:Text
      EndIf
	Else
	   cUUID := cIdMes
	EndIf

   If Type("oXml:_TotvsMessage:_MessageInformation:_Product:_Name:Text") != "U"
      cProdName := oXml:_TotvsMessage:_MessageInformation:_Product:_Name:Text
   EndIf

   /*
   	cCode - código da mensagem de retorno.
   	Se a mensagem já foi processada anteriormente (IDMES já existente na tabela SOH), deve seguir a seguinte regra:
   		Processou a mensagem, mas ocorreu erro durante o processamento: cCode deve ser igual a '2'.
   		Processou a mensagem corretamente: cCode deve ser igual a '3'.
   		Não finalizou o processamento da mensagem: cCode deve ser igual a '4'.
   	Se a mensagem não foi processada anteriormente, cCode deverá ser igual a '1'.
   	
   	A variável cStatus deve possuir o valor do campo OH_STATUS, quando a mensagem já foi processada. Caso contrário, deverá ser branca.
   */
   If !Empty(cStatus)
      If cStatus == "0" //Mensagem ainda está em processamento.
         cCode := "4"
      ElseIf cStatus == "1" //Mensagem processada com sucesso.
         cCode := "3"
      ElseIf cStatus == "2" //Mensagem processada com erro.
         cCode := "2"
      EndIf
   EndIf

   cXmlRet := '<?xml version="1.0" encoding="UTF-8"?>'
   cXmlRet += '<TOTVSMessage xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="'+cSchemaLoc+'">'
   cXmlRet +=    '<MessageInformation version="'+cVersion+'">'
   cXmlRet +=       '<UUID>'+cUUID+'</UUID>'
   cXmlRet +=       '<Type>Response</Type>'
   cXMlRet +=       '<Transaction>'+cTransac+'</Transaction>'
   cXmlRet +=       '<StandardVersion>'+cStdVersio+'</StandardVersion>'
   cXmlRet +=       '<SourceApplication>SIGAPCP</SourceApplication>'
   cXmlRet +=       '<CompanyId>'+cEmpAnt+'</CompanyId>'
   cXmlRet +=       '<BranchId>'+cFilAnt+'</BranchId>'
   cXmlRet +=       '<Product name="WSPCP" version="'+GetRPORelease()+'" />'
   cXmlRet +=       '<GeneratedOn>'+cGenerated+'</GeneratedOn>'
   cXmlRet +=       '<ContextName>PROTHEUS</ContextName>'
   cXmlRet +=    '</MessageInformation>'
   cXmlRet +=    '<ResponseMessage>'
   cXmlRet +=       '<ReceivedMessage>'
   cXmlRet +=          '<SentBy>'+cProdName+'</SentBy>'
   cXmlRet +=          '<UUID>'+cUUID+'</UUID>'
   cXmlRet +=       '</ReceivedMessage>'
   cXmlRet +=       '<ProcessingInformation>'
   cXmlRet +=          '<ProcessedOn>'+cGenerated+'</ProcessedOn>'
   cXmlRet +=          '<Status>'+Iif(lStatus,"OK","ERROR")+'</Status>'
   If !lStatus
      cXmlRet +=       '<ListOfMessages>'
      cXmlRet +=          '<Message type="ERROR" code="'+cCode+'">'+cMsg+'</Message>'
      cXmlRet +=       '</ListOfMessages>'
   EndIf
   cXmlRet +=       '</ProcessingInformation>'
   If lStatus .And. ;
      (cTransac == "PRODUCTIONAPPOINTMENT" .Or. cTransac == "STOPREPORT" .Or. cTransac == "REFUSAL") .And. ;
      Upper(AllTrim(cMsg)) != "OK"
      cXmlRet +=    '<ReturnContent>'
      cXmlRet +=       '<ListOfInternalId>'
      cXmlRet +=          '<InternalId>'
      cXmlRet +=             '<Name>'+cTransac+'INTERNALID</Name>'
      cXmlRet +=             '<Origin />'
      cXmlRet +=             '<Destination>'+cMsg+'</Destination>'
      cXmlRet +=          '</InternalId>'
      cXmlRet +=       '</ListOfInternalId>'
      cXmlRet +=    '</ReturnContent>'
   EndIf
   If lStatus .And. Upper(AllTrim(cMsg)) != "OK" .And. ;
      (cTransac == "MOVEMENTSINTERNAL" .Or. cTransac == "STOCKLEVEL")
      cXmlRet += '<ReturnContent>'
      cXmlRet += cMsg
      cXmlRet += '</ReturnContent>'
   EndIf
   cXmlRet +=    '</ResponseMessage>'
   cXmlRet += '</TOTVSMessage>'
Return EncodeUTF8(cXmlRet)

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} execInteg

Identifica qual é o adapter responsável pela mensagem recebida, e executa a integração.

@return aAdapter[1] -> Identificador se a mensagem foi executada com sucesso ou não.
        aAdapter[2] -> Mensagem de retorno
        aAdapter[3] -> Empresa aplicada o processo
        aAdapter[4] -> Filial aplicada o processo
        aAdapter[5] -> Programa Executado

@author  Lucas Konrad França
@version P12
@since   22/09/2015
/*/
//-------------------------------------------------------------------------------------------------
Static Function execInteg(cIntXML, cTransac)
   Local aAdapter := {.T.,"OK","","",""}

   If !Empty(cTransac)
      

      Do Case
         Case cTransac == "PRODUCTIONAPPOINTMENT" //Apontamento da produção
            cRotina  := "MATI681"
            aAdapter := MATI681(oXml, TRANS_RECEIVE, EAI_MESSAGE_BUSINESS)

            aAdd(aAdapter, cEmpAnt)
            aAdd(aAdapter, cFilAnt)
            aAdd(aAdapter, "MATI681")
            
         Case cTransac == "STOPREPORT" //Apontamento de parada
            cRotina  := "MATI682"
            aAdapter := MATI682(oXml, TRANS_RECEIVE, EAI_MESSAGE_BUSINESS)

            aAdd(aAdapter, cEmpAnt)
            aAdd(aAdapter, cFilAnt)
            aAdd(aAdapter, "MATI682")

         Case cTransac == "WASTEREASON" //Motivo de refugo
            cRotina  := "SFCI003"
            aAdapter := SFCI003(oXml, TRANS_RECEIVE, EAI_MESSAGE_BUSINESS)

            aAdd(aAdapter, cEmpAnt)
            aAdd(aAdapter, cFilAnt)
            aAdd(aAdapter, "SFCI003")

        Case cTransac == "STOPREASON" //Motivo de parada
            cRotina  := "SFCI004"
            aAdapter := SFCI004(oXml, TRANS_RECEIVE, EAI_MESSAGE_BUSINESS)

            aAdd(aAdapter, cEmpAnt)
            aAdd(aAdapter, cFilAnt)
            aAdd(aAdapter, "SFCI004")

         Case cTransac == "STOCKLEVEL" //Saldo de estoque
            cRotina  := "MATI225"
            aAdapter := MATI225(cIntXML, TRANS_RECEIVE, EAI_MESSAGE_BUSINESS)

            aAdd(aAdapter, cEmpAnt)
            aAdd(aAdapter, cFilAnt)
            aAdd(aAdapter, "MATI225")
            
         Case cTransac == "MOVEMENTSINTERNAL" // Movimentações internas
            If Type("oXml:_TotvsMessage:_BusinessMessage:_BusinessContent:_InputOrOutput:Text") != "U" .And. ;
               !Empty(oXml:_TotvsMessage:_BusinessMessage:_BusinessContent:_InputOrOutput:Text)
               If AllTrim(oXml:_TotvsMessage:_BusinessMessage:_BusinessContent:_InputOrOutput:Text) == "E" //Entrada
                  cMovimento := "E"
                  cRotina  := "MATI250"
                  aAdapter := MATI250(cIntXML, TRANS_RECEIVE, EAI_MESSAGE_BUSINESS)
                  
                  aAdd(aAdapter, cEmpAnt)
                  aAdd(aAdapter, cFilAnt)
                  aAdd(aAdapter, "MATI250")
                  
               ElseIf AllTrim(oXml:_TotvsMessage:_BusinessMessage:_BusinessContent:_InputOrOutput:Text) == "S" //Saída
                  cMovimento := "S"
                  cRotina  := "MATI240"
                  aAdapter := MATI240(cIntXML, TRANS_RECEIVE, EAI_MESSAGE_BUSINESS)
                  
                  aAdd(aAdapter, cEmpAnt)
                  aAdd(aAdapter, cFilAnt)
                  aAdd(aAdapter, "MATI240")
                  
               Else
                  aAdapter[1] := .F.
                  aAdapter[2] := "InputOrOutput não é válido. Valores válidos: 'E'=Entrada, 'S'=Saída."
                  aAdapter[3] := cEmpAnt
                  aAdapter[4] := cFilAnt
                  aAdapter[5] := ""
               EndIf
            Else
               aAdapter[1] := .F.
               aAdapter[2] := "Obrigatório informar o InputOrOutput."
               aAdapter[3] := cEmpAnt
               aAdapter[4] := cFilAnt
               aAdapter[5] := ""
            EndIf
         Case cTransac == "TRANSFERWAREHOUSE" // Transferências de estoque
            cRotina  := "MATI261"
            aAdapter := MATI261(cIntXML, TRANS_RECEIVE, EAI_MESSAGE_BUSINESS)

            aAdd(aAdapter, cEmpAnt)
            aAdd(aAdapter, cFilAnt)
            aAdd(aAdapter, "MATI261")
            
         Case cTransac == "REFUSAL" //Recusas de produção
            cRotina  := "MATI685"
            aAdapter := MATI685(oXml, TRANS_RECEIVE, EAI_MESSAGE_BUSINESS)
            aAdd(aAdapter, cEmpAnt)
            aAdd(aAdapter, cFilAnt)
            aAdd(aAdapter, "MATI685")
            
         Otherwise
            aAdapter[1] := .F.
            aAdapter[2] := STR0005 + cTransac + STR0006 //'Transação "' XXX '" não implementada.'
            aAdapter[3] := cEmpAnt
            aAdapter[4] := cFilAnt
            aAdapter[5] := ""
      EndCase

   Else
      aAdapter[1] := .F.
      aAdapter[2] := STR0007 //'Não foi possível identificar a transação da mensagem.'
      aAdapter[3] := cEmpAnt
      aAdapter[4] := cFilAnt
      aAdapter[5] := ""
   EndIf
   
   //Retira tabulação e quebras de linha.
   aAdapter[2] := StrTran(aAdapter[2], CHR(10), " " )
   aAdapter[2] := StrTran(aAdapter[2], CHR(13), " " )
   aAdapter[2] := StrTran(aAdapter[2], CHR(9), " " )
   aAdapter[2] := AllTrim(aAdapter[2])
   
Return aAdapter

Static Function changeEmp(cEmp,cFil)
   Static cUser
   Local cTypeRpc := RPCGetType()
   Local cUserAtu := Iif(Type('cUser') != "U",Iif(cUser == NIL,RetCodUsr(),cUser),'')
   Local cFunName := FunName()
   
   If Type('cEmpAnt') != 'C' .Or. ;
      Type('cFilAnt') != 'C' .Or. ;
      Upper(AllTrim(cEmp)) != Upper(AllTrim(cEmpAnt)) .Or. ;
      Upper(AllTrim(cFil)) != Upper(AllTrim(cFilAnt))
      //Troca a empresa
      If Type('cEmpAnt') == 'C' .And. ;
         Upper(AllTrim(cEmp)) == Upper(AllTrim(cEmpAnt))
         //Troca somente a filial
         cFilAnt := AllTrim(Upper(cFil))
      Else
         //Troca o grupo de empresas
         DBCloseAll()

         RpcClearEnv()
         RpcSetType(3)
         RpcSetEnv(cEmp, cFil)
         RpcSetType(cTypeRpc)
         cUser       := cUserAtu
         __cUserId   := cUserAtu
         SetFunName(cFunName)
      EndIf
   EndIf
   SetModulo("SIGAPCP","PCP")
Return
