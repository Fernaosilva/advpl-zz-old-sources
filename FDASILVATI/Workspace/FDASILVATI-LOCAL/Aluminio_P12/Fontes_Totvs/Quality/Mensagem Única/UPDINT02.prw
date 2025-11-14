#Include "PROTHEUS.CH"
#Include "APWEBSRV.CH"
#Include "UPDINT02.ch"

/* ===============================================================================
WSDL Location    HTTP://rm0005291/tbc1180/WSEAIRMService.asmx?wsdl
Gerado em        11/28/12 13:48:14
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _SJPPLCO ; Return  // "dummy" function - Internal Use

/* -------------------------------------------------------------------------------
WSDL Service WSEAIRMService
------------------------------------------------------------------------------- */

WSCLIENT WSEAIRMService
   WSMETHOD NEW
   WSMETHOD INIT
   WSMETHOD RESET
   WSMETHOD CLONE
   WSMETHOD receiveMessage

   WSDATA   _URL                  AS String
   WSDATA   _HEADOUT              AS Array of String
   WSDATA   _COOKIES              AS Array of String
   WSDATA   cinMsg                AS string
   WSDATA   cUser                 AS String
   WSDATA   cPass                 AS String
   WSDATA   creceiveMessageResult AS string
ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSEAIRMService
   ::Init()

   If !FindFunction("XMLCHILDEX")
      UserException(STR0001 + STR0002) //"O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. " "Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual."
   EndIf
Return Self

WSMETHOD INIT WSCLIENT WSEAIRMService
Return

WSMETHOD RESET WSCLIENT WSEAIRMService
   ::cinMsg                := NIL
   ::creceiveMessageResult := NIL
   ::cUser                 := NIL
   ::cPass                 := NILL

   ::Init()
Return

WSMETHOD CLONE WSCLIENT WSEAIRMService
   Local oClone                 := WSEAIRMService():New()
   oClone:_URL                  := ::_URL
   oClone:cinMsg                := ::cinMsg
   oClone:creceiveMessageResult := ::creceiveMessageResult
   oClone:cUser                 := ::cUser
   oClone:cPass                 := ::cPass
Return oClone

// WSDL Method receiveMessage of Service WSEAIRMService
WSMETHOD receiveMessage WSSEND cinMsg, cURL, cUser, cPass WSRECEIVE creceiveMessageResult WSCLIENT WSEAIRMService
   Local cSoap   := ""
   Local oXmlRet

   BEGIN WSMETHOD
      cSoap += '<receiveMessage xmlns="http://www.totvs.com/">'
      cSoap += WSSoapValue("inMsg", ::cinMsg, cinMsg, "string", .F. , .F., 0 , NIL, .F.)
      cSoap += "</receiveMessage>"

      aadd(::_HEADOUT, "Authorization: Basic " + Encode64(AllTrim(cUser) + ":" + AllTrim(cPass)))

      oXmlRet := SvcSoapCall(Self, cSoap, "http://www.totvs.com/receiveMessage", "DOCUMENT","http://www.totvs.com/", , , cURL)

      ::Init()
      ::creceiveMessageResult := WSAdvValue(oXmlRet, "_RECEIVEMESSAGERESPONSE:_RECEIVEMESSAGERESULT:TEXT", "string", NIL, NIL, NIL, NIL, NIL, NIL)
   END WSMETHOD

   oXmlRet := NIL
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} IntAddCad

Função para inserir os cadastros básicos necessários às integrações

@author Mateus Gustavo de Freitas e Silva
@since 26/01/2013
@version P11 R8

@param Caracter, cProjeto, Código do projeto de integração.

@return Lógico, .T.

@description
Cadastra os registros básicos utilizados nas integrações RM x SIGAMNT.

/*/
//-------------------------------------------------------------------
Function IntAddCad(cProjeto)
   Local lResult := .T.
   Local nI      := 1

   For nI := 1 To Len(aEmpresas)
      If cEmpAnt != aEmpresas[nI][1]
         RpcClearEnv()
         MsgRun(STR0003 + aEmpresas[nI][1] + STR0004 + aEmpresas[nI][2], STR0005, RpcSetEnv(aEmpresas[nI][1], aEmpresas[nI][2])) //"Abrindo empresa " " filial " "Aguarde"
         CursorWait()
      EndIf

      Do Case
         Case cProjeto == 'TOP'
            //Cadastrando o calendário 001
            IntCadCalen()
            //Cadastrando a fase do projeto utilizada na integração de projeto
            IntCadFase()
         Case cProjeto == 'MNT'
            //Cadastrando o calendário 001
            IntCadCalen()
            //Cadastrando a fase do projeto utilizada na integração de projeto
            IntCadFase()
            //Cadastrando o plano de contas utilizado na integração de ativos
            IntCadPlnCnt()
            //Cadastrando a função de funcionário utilizada na integração de funcionário
            IntCadFuncao()
            //Cadastrando o turno do funcionário utilizado na integração de funcionário
            IntCadTurno()
            //Cadastrando o banco 001 agência 00000-0 conta 0000000000-0
            IntCadBco()
      EndCase
   Next nI

   If cEmpAnt != aEmpresas[1][1]
      RpcClearEnv()
      MsgRun(STR0003 + aEmpresas[1][1] + STR0004 + aEmpresas[1][2], STR0005, {|| RpcSetEnv(aEmpresas[1][1], aEmpresas[1][2])}) //"Abrindo empresa " " filial " "Aguarde"
      CursorWait()
   EndIf
Return lResult

//-------------------------------------------------------------------
/*/{Protheus.doc} IntCadCalen
   Função para cadastrar o calendário padrão para utilização do Solum.

   @author  Mateus Gustavo de Freitas e Silva
   @version P11
   @since   26/01/2013

   @return lResult Retorna true caso não haja erros ou false caso ocorra
   algum erro.
/*/
//-------------------------------------------------------------------
Static Function IntCadCalen()
   Local aCab    := {}
   Local aItens  := {}
   Local lResult := .T.
   Local nI      := 1
   Local aErro   := {}
   Local nOpc    := 3

   Private lMsHelpAuto := .F.
   Private lMsErroAuto := .F.

   dbSelectArea("SX6") //Corrigir problema na leitura de parâmetros dentro da rotina MATA780

   aAdd(aCab, {'H7_CODIGO', "001",   Nil})
   aAdd(aCab, {'H7_DESCRI', STR0006, Nil}) //"CALENDARIO PADRAO TOP"

   aAdd(aItens, {{8.00, 12.00}, {14.00, 18.00}})
   aAdd(aItens, {{8.00, 12.00}, {14.00, 18.00}})
   aAdd(aItens, {{8.00, 12.00}, {14.00, 18.00}})
   aAdd(aItens, {{8.00, 12.00}, {14.00, 18.00}})
   aAdd(aItens, {{8.00, 12.00}, {14.00, 18.00}})
   aAdd(aItens, {Nil,           Nil})
   aAdd(aItens, {Nil,           Nil})

   dbSelectArea("SH7")
   dbSetOrder(1)

   If dbSeek(xFilial("SH7") + PadR("001", TamSX3("H7_CODIGO")[1]))
      Return lResult
   EndIf

   MSExecAuto({|x,y,Z| MATA780(x,y,z)},nOpc,aCab,aItens)

   If lMsErroAuto
      aErro := GetAutoGRLog()
      lResult := .F.

      aAdd(aLogUpd, {3, STR0007}) //"Erro ao incluir o calendário 001"

      For nI := 1 To Len(aErro)
         aAdd(aLogUpd, {.F., cValToChar(aErro[nI])})
      Next nI
   Else
      aAdd(aLogUpd, {1, STR0008 + cFilAnt + STR0009 + cEmpAnt + "."}) //"Incluindo o calendário 001 para a filial " " empresa "
   EndIf
Return lResult

//-------------------------------------------------------------------
/*/{Protheus.doc} IntCadFase
   Função para cadastrar a fase para utilização do Solum.

   @author  Mateus Gustavo de Freitas e Silva
   @version P11
   @since   28/01/2013

   @return lResult Retorna true caso não haja erros ou false caso ocorra
   algum erro.
/*/
//-------------------------------------------------------------------
Static Function IntCadFase()
   Local cCodFase := ''

   dbSelectArea("AEA")
   dbSetOrder(2)

   If dbSeek(xFilial("AEA") + PadR(STR0010, TamSX3("AEA_DESCRI")[1])) //"INTEGRACAO RM SOLUM"
      cCodFase := AEA->AEA_COD

      RecLock("AEA", .F.)

      aAdd(aLogUpd, {1, STR0011 + cCodFase + STR0004 + cFilAnt + STR0009 + cEmpAnt + "."}) //"Alterando a fase de projeto " " filial " " empresa "
   Else
      aAdd(aLogUpd, {1, STR0012 + cCodFase + STR0004 + cFilAnt + STR0009 + cEmpAnt + "."}) //"Incluindo a fase de projeto " " filial " " empresa "

      dbSetOrder(1)

      If dbSeek(xFilial("AEA") + PadR("06", TamSX3("AEA_COD")[1]))
         DBGoBottom() //Pega o último código mais um
         cCodFase := PadL(AllTrim(Str(Val(AEA->AEA_COD) + 1)), 2, "0")
      Else
         cCodFase := '06'
      EndIf

      RecLock("AEA", .T.)
   EndIf

   AEA->AEA_FILIAL := xFilial("AEA")
   AEA->AEA_COD    := cCodFase
   AEA->AEA_DESCRI := STR0010 //"INTEGRACAO RM SOLUM"
   AEA->AEA_CORBRW := "3"
   AEA->AEA_EVEN11 := "1"
   AEA->AEA_EVEN12 := "1"
   AEA->AEA_EVEN13 := "1"
   AEA->AEA_EVEN14 := "1"
   AEA->AEA_EVEN15 := "1"
   AEA->AEA_EVEN16 := "1"
   AEA->AEA_EVEN17 := "1"
   AEA->AEA_EVEN18 := "1"
   AEA->AEA_EVEN19 := "1"
   AEA->AEA_EVEN20 := "1"
   AEA->AEA_EVEN21 := "1"
   AEA->AEA_EVEN22 := "1"
   AEA->AEA_EVEN23 := "1"
   AEA->AEA_EVEN24 := "1"
   AEA->AEA_EVEN25 := "1"
   AEA->AEA_EVEN26 := "1"
   AEA->AEA_EVEN27 := "1"
   AEA->AEA_EVEN28 := "1"
   AEA->AEA_EVEN29 := "1"
   AEA->AEA_EVEN30 := "1"
   AEA->AEA_EVEN31 := "1"
   AEA->AEA_EVEN32 := "1"
   AEA->AEA_EVEN33 := "1"
   AEA->AEA_EVEN34 := "1"
   AEA->AEA_EVEN35 := "1"
   AEA->AEA_EVEN50 := "1"
   AEA->AEA_EVEN51 := "1"
   AEA->AEA_EVEN52 := "1"
   AEA->AEA_EVEN53 := "1"
   AEA->AEA_EVEN54 := "1"
   AEA->AEA_EVEN55 := "1"
   AEA->AEA_EVEN61 := "1"
   AEA->AEA_EVEN62 := "1"
   AEA->AEA_EVEN71 := "1"
   AEA->AEA_EVEN72 := "1"
   AEA->AEA_EVEN81 := "1"
   AEA->AEA_EVEN82 := "1"
   AEA->AEA_EVEN83 := "1"
   AEA->AEA_EVEN84 := "1"
   AEA->AEA_EVEN85 := "1"
   AEA->AEA_EVEN86 := "1"
   AEA->AEA_EVEN87 := "1"
   AEA->AEA_EVEN88 := "1"
   AEA->AEA_EVEN89 := "1"
   AEA->AEA_EVEN91 := "2"
   AEA->AEA_EVEN92 := "2"
   AEA->AEA_EVEN93 := "2"
   AEA->AEA_EVEN94 := "2"
   AEA->AEA_EVEN95 := "2"
   AEA->AEA_EVEN96 := "2"
   AEA->AEA_EVEN97 := "2"
   AEA->AEA_MSG1   := ''
   AEA->AEA_EVEN36 := "1"

   msUnlock()

   //MV_PRJINIC
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} IntCadPlnCnt
   Função para cadastrar o plano de contas padrão para cadastro do ativo.

   @author  Mateus Gustavo de Freitas e Silva
   @version P11
   @since   08/07/2013

   @return lResult Retorna .T.
/*/
//-------------------------------------------------------------------
Static Function IntCadPlnCnt()
   Local aPlanoConta := {}
   Local nI          := 1
   Local aErro       := {}
   Local cErro       := ""

   Private lMsErroAuto := .F.

   dbSelectArea("CT1")
   dbSetOrder(1)

   If !CT1->(dbSeek(xFilial("CT1") + PadR("100", TamSX3("CT1_CONTA")[1])))
      aAdd(aPlanoConta, {"CT1_CONTA",  "100",   Nil})
      aAdd(aPlanoConta, {"CT1_DESC01", STR0010, Nil}) //"INTEGRACAO RM SOLUM"
      aAdd(aPlanoConta, {"CT1_CLASSE", "2",     Nil})
      aAdd(aPlanoConta, {"CT1_NORMAL", "2",     Nil})

      MSExecAuto({|X, Y, Z| CTBA020(X, Y, Z)}, aPlanoConta, 3, Nil)

      If lMsErroAuto
         aErro := GetAutoGRLog()

         For nI := 1 To Len(aErro)
            cErro += aErro[nI] + Chr(10)
         Next nI

         aAdd(aLogUpd, {3, STR0013 + cEmpAnt + STR0004 + cFilAnt + ". " + cErro}) //"Erro ao adicionar o plano de contas 100 para a empresa " " filial "
      Else
         aAdd(aLogUpd, {1, STR0014 + cEmpAnt + STR0004 + cFilAnt + "."}) //"Adicionado o plano de contas 100 para a empresa " " filial "
      EndIf
   EndIf

   Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} IntCadFuncao

Função para cadastrar um nova função de funcionário

@author Mateus Gustavo de Freitas e Silva
@since 28/08/2013
@version P11 R8

@return Lógico, .T.

@description
Cadastra a função padrão utilizada pelo adapter de inclusão de funcionário
(GPEI010) utilizado na integração RM x SIGAMNT.

/*/
//-------------------------------------------------------------------
Static Function IntCadFuncao()
   Local aFuncao := {}
   Local nI      := 1

   dbSelectArea("SRJ")
   dbSetOrder(1)

   If !SRJ->(dbSeek(xFilial("SRJ") + PadR("00001", TamSX3("RJ_FUNCAO")[1])))
      aAdd(aFuncao, {"RJ_FUNCAO", "00001", Nil})
      aAdd(aFuncao, {"RJ_DESC",   STR0010, Nil}) //"INTEGRACAO RM SOLUM"

      RecLock("SRJ", .T.)

      For nI := 1 To Len(aFuncao)
         &("SRJ->" + aFuncao[nI][1]) := aFuncao[nI][2]
      Next nI

      msUnlock()

      aAdd(aLogUpd, {1, STR0015 + cEmpAnt + STR0004 + cFilAnt + "."}) //"Adicionada a função 00001 para a empresa " " filial "
   Else
      aAdd(aLogUpd, {2, STR0016 + cEmpAnt + STR0004 + cFilAnt + "."}) //"Função 00001 já cadastrada para a empresa " " filial "
   EndIf
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} IntCadTurno

Função para cadastrar um novo turno de trabalho

@author Mateus Gustavo de Freitas e Silva
@since 28/08/2013
@version P11 R8

@return Lógico, .T.

@description
Cadastra o turno padrão utilizado pelo adapter de inclusão de funcionário
(GPEI010) utilizado na integração RM x SIGAMNT.

/*/
//-------------------------------------------------------------------
Static Function IntCadTurno()
   Local aTurno := {}
   Local nI     := 1

   dbSelectArea("SR6")
   dbSetOrder(1)

   If !SR6->(dbSeek(xFilial("SR6") + PadR("001", TamSX3("R6_TURNO")[1])))
      aAdd(aTurno, {"R6_TURNO", "001",   Nil})
      aAdd(aTurno, {"R6_DESC",  STR0010, Nil}) //"INTEGRACAO RM SOLUM"

      RecLock("SR6", .T.)

      For nI := 1 To Len(aTurno)
         &("SR6->" + aTurno[nI][1]) := aTurno[nI][2]
      Next nI

      msUnlock()

      aAdd(aLogUpd, {1, STR0017 + cEmpAnt + STR0004 + cFilAnt + "."}) //"Adicionada o turno 001 para a empresa " " filial "
   Else
      aAdd(aLogUpd, {2, STR0018 + cEmpAnt + STR0004 + cFilAnt + "."}) //"Turno 001 já cadastrada para a empresa " " filial "
   EndIf
Return .T.

Static Function IntCadBco()

Return .T.