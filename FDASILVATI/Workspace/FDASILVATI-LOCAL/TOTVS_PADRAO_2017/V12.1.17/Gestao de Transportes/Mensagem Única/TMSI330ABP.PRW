#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSI330ABP  ³ Autor ³ TIAGO DOS SANTOS   ³ Data ³ 23-09-2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ INTEGRACAO EAI GERA TITULO PAGAR - FECHAMENTO SEGURO         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSI330ABP()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function TMSI330ABP(cXML,nType,cMsgType,cVersion)
     Local    aResult      := {}
     Local    cRotina      := "TMSA330"
     Local    cXmlRet      := ""
     Local    cAsinc       := "1"
     Local    aErrors      := {}
     Local    aAreaXX4     := {}

     private  cEntityName  := "TRANSPORTDOCUMENT"
     default  cVersion     := "1.000"

     If type("oDTClass") == "U"
          private oDTClass := TransportDocumentClass():New()
     EndIf

     //- Consulta o cadastrada no Adapter EAI
     dbSelectArea('XX4')
     aAreaXX4 := XX4->(GetArea())

     //| Consulta a versao cadastrada no Adapter EAI
     XX4->(dbSetOrder(1))
     If XX4->(dbSeek(Xfilial('XX4') + PADR(cRotina, Len(XX4->XX4_ROTINA)) + PADR(oDTClass:cEntityName, Len(XX4->XX4_MODEL))))
          //| Tipo de Mensagem
          /*
          If .Not. (XX4->XX4_METODO == cAsinc) .And. (cMsgType <> EAI_MESSAGE_WHOIS) //1-Sincrono;2-Assincrono;
          AAdd(aErrors,{"A rotina TMSA250A - Contrato de Carreteiro, deve estar configurada como Síncrona",1,"S02"})
          EndIf
          */
     Endif
     RestArea(aAreaXX4)

     //| Monta a mensagem de erro
     If Len(aErrors) > 0
          cXmlRet := FwEAILOfMessages( aErrors )
          Return {.F., cXmlRet}
     EndIf

     //| Define o tipo da mensagem.
     //| 4-SEGURO;401-PREMIACAO
     //oDTClass:setTipoMsg("4","401")
     oDTClass:cVersion     := cVersion
     //oDTClass:cTipoMsg     := "4"
     //oDTClass:cSubTipoMsg  := "401"

     //- Trata o Envio/Recebimento do XML
     If     nType == TRANS_SEND
          aResult := oDTClass:Send() //**Envio

     ElseIf nType == TRANS_RECEIVE
          aResult := oDTClass:Receive(cXML,cMsgType)  //**Recebimento

     EndIf

     //- Adiciona o nome da Transação da mensagem no cadastro do Adapter EAI
     //- Gatilha o campo XX4_MODEL
     AAdd(aResult,oDTClass:cEntityName)

Return aResult
