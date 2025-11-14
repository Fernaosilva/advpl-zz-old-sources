#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSI250ABP  ³ Autor ³ TIAGO DOS SANTOS   ³ Data ³ 13-10-2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ INTEGRACAO EAI GERA TITULO PAGAR - SOLICITA BAIXA TITULO     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSI250ABP()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function TMSI250(cXML,nType,cMsgType,cVersion)
Local  aResult  := {}
Local  cRotina  := "TMSA250"//XX4->XX4_ROTINA
Local  aErrors  := {}
Local  cAsinc   := "1" //| 1-Sincrono;2-Assincrono; Usar para proteger a integracao de usar sincrono ou assincrono de acordo com o que for definido.
Local  cXmlRet  := ""
Local  aAreaXX4 := {}

default  cVersion := "1.000"

      If type("oDTClass") == "U"
          private oDTClass := TransportDocumentClass():New()
      EndIf 

      //- Consulta a versao cadastrada no Adapter EAI 
      dbSelectArea('XX4')
      aAreaXX4 := XX4->(GetArea())
      
      //| Consulta a versao cadastrada no Adapter EAI 
      XX4->(dbSetOrder(1))
      If XX4->(dbSeek(Xfilial('XX4') + PADR(cRotina, Len(XX4->XX4_ROTINA)) + PADR(oDTClass:cEntityName, Len(XX4->XX4_MODEL))))
          //| Tipo de Mensagem
	      /*
           If .Not. (XX4->XX4_METODO == cAsinc) .And. (cMsgType <> EAI_MESSAGE_WHOIS) //1-Sincrono;2-Assincrono;
               AAdd(aErrors,{"A rotina TMSA250 - Contrato de Carreteiro, deve estar configurada como Síncrona",1,"S02"})
           EndIf
          */
      Endif

      RestArea(aAreaXX4)

      If Len(aErrors) > 0
           cXmlRet := FwEAILOfMessages( aErrors )
           Return {.F., cXmlRet}
      EndIf

      //| Define o tipo da mensagem.
      //| 2-CONTRATO CARRETEIRO; 401-CONTRATO CARRETEIRO - FRETE PAGAR - NORMAL
      //| oDTClass:setTipoMsg("2","201")
      oDTClass:cVersion := cVersion
      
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
