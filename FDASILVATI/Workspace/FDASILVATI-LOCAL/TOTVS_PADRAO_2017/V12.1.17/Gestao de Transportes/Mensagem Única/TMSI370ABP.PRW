#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSI070ABP  ³ Autor ³ TIAGO DOS SANTOS   ³ Data ³ 23-09-2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ INTEGRACAO EAI GERA TITULO PAGAR - CUSTOS DE TRANSPORTE-     ³±±
±±³          ³ INDENIZACAO.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSI070ABP()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function TMSI370ABP(cXML,nType,cMsgType,cVersion)
Local    aResult      := {}
Local    cRotina      := "TMSA370"
Local    aErrors      := {}
Local    cXmlRet      := ""
Local    cAsinc       := "1"
Local    cTipoDocto   := "3"    //| OCORRENCIAS
Local    cSubTipDoc   := "301"  //| INDENIZACAO
Local    aAreaXX4     := {}

default  cVersion     := "1.000"

      If type("oDTClass") == "U"
          private oDTClass := TransportDocumentClass():New()
      EndIf 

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
      
      //oDTClass:setTipoMsg(cTipoDocto,cSubTipDoc) //| 3-Tipo Ocorrencia;301-Indenização;
      oDTClass:cVersion := cVersion
      
      //- Trata o Envio/Recebimento do XML
      If   nType == TRANS_SEND
           aResult := oDTClass:Send()
           
      ElseIf nType == TRANS_RECEIVE
           aResult := oDTClass:Receive(cXML,cMsgType)
           
      EndIf
      
      //- Adiciona o nome da Transação da mensagem no cadastro do Adapter EAI
      //- Gatilha o campo XX4_MODEL
      AAdd(aResult,oDTClass:cEntityName)

Return aResult
