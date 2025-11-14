#Include 'Protheus.ch'
#Include 'FWAdapterEAI.ch'
#Include 'PMSI200.ch'

#Define ERR 1
#Define WAR 2
#Define CRLF Chr(10) + Chr(13)

//-------------------------------------------------------------------
/*/{Protheus.doc} PMSI200A
Funcao de integracao com o adapter EAI para envio e recebimento do
cadastro de contratos (ANE) utilizando o conceito de mensagem unica.

@param   cXML          Variavel com conteudo xml para envio/recebimento.
@param   nTypeTrans    Tipo de transacao. (Envio/Recebimento)
@param   cTypeMessage  Tipo de mensagem. (Business Type, WhoIs, etc)

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   02/02/2013
@return  aRet - Array contendo o resultado da execucao e a mensagem Xml de retorno.
         aRet[1] - (boolean) Indica o resultado da execução da função
         aRet[2] - (caracter) Mensagem Xml para envio

@obs     O método irá retornar um objeto do tipo TOTVSBusinessEvent caso
         o tipo da mensagem seja EAI_BUSINESS_EVENT ou um tipo
         TOTVSBusinessRequest caso a mensagem seja do tipo TOTVSBusinessRequest.
         O tipo da classe pode ser definido com a função EAI_BUSINESS_REQUEST.
/*/

//-------------------------------------------------------------------
Function PMSI200A(cXML, nTypeTrans, cTypeMessage)
   Local lRet       := .T.
   Local cXMLRet    := ""
   Local cAlias     := "ANE"
   Local cField     := "ANE_CONTRA"
   Local cProduct   := ""
   Local cValInt    := ""
   Local cValExt    := ""
   Local aContratos := {}
   Local aProjeto   := {}
   Local cProjeto   := ""
   Local nOpcx      := 0
   Local nI         := 0
   Local cRevisa    := PadL("0001", TamSX3("AF8_REVISA")[1], "0")
   Local atemp      := {}
   Local aMessages  := {}

   Private lMsErroAuto    := .F.
   Private lMsHelpAuto    := .T.
   Private lAutoErrNoFile := .T.
   Private cError         := ""
   Private cWarning       := ""

   If nTypeTrans == TRANS_RECEIVE
      If cTypeMessage == EAI_MESSAGE_BUSINESS
         // Faz o parse do xml em um objeto
         oXml := xmlParser(cXml, "_", @cError, @cWarning)

         // Verifica se a mensagem recebida é uma mensagem de projeto ou de contrato
         If oXml != Nil .And. Empty(cError) .And. Empty(cWarning)
            // Verifica se a marca foi informada
            If Type("oXML:_TOTVSMessage:_MessageInformation:_Product:_name:Text") != "U" .And. !Empty(oXML:_TotvsMessage:_MessageInformation:_Product:_Name:Text)
               cProduct := oXML:_TOTVSMessage:_MessageInformation:_Product:_name:Text
            Else
               lRet := .F.
               cXmlRet := STR0085 //"A marca (Product) é obrigatório!"
               aAdd(aMessages, {cXMLRet , 1, Nil})
            EndIf

            // Verifica se o InternalId foi informado
            If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text)
               cValExt := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text
            Else
               lRet := .F.
               cXmlRet := STR0004 //O código do InternalId é obrigatório!
               aAdd(aMessages, {cXMLRet , 1, Nil})
            EndIf

            // Verifica se o código do contrato
            If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ContractNumber:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ContractNumber:Text)
               cNumber := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ContractNumber:Text
            Else
               lRet := .F.
               cXmlRet := STR0086 //"O código do contrato (ContractNumber) é obrigatório!"
               aAdd(aMessages, {cXMLRet , 1, Nil})
            EndIf

           // Verifica se o projeto foi informado
            If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ProjectInternalId:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ProjectInternalId:Text)
               atemp := IntPrjInt(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ProjectInternalId:Text, cProduct)

               If !atemp[1]
                  lRet := .F.
                  cXmlRet := atemp[2]
                  aAdd(aMessages, {cXMLRet , 1, Nil})
               Else
                  cProjeto := atemp[2][3]
               EndIf
            Else
               lRet := .F.
               cXmlRet := STR0088 //"O código do projeto (cProjectID) é obrigatório!"
               aAdd(aMessages, {cXMLRet , 1, Nil})
            EndIf

            // Obtém o valor interno da tabela XXF (de/para)
            cValInt := RTrim(CFGA070INT(cProduct, cAlias , cField, cValExt))

            // Obtém os contratos já cadastrados para o projeto
            aContratos := CntPrj(cProjeto)

            // Obtém os dados do projeto
            aProjeto := PrjCnt(cProduct, cProjeto)
            If Len(aProjeto) == 0
            	 lRet := .F.
               cXmlRet := "Erro Contrato: O Projeto: " + cProjeto + " não foi encontrado na filial: " + xFilial("AF8")
               aAdd(aMessages, {cXMLRet , 1, Nil})
            Endif
            
            If lRet
	            If Upper(oXml:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "UPSERT"
	               // Se o registro existe
	               If !Empty(cValInt)
	                  nOpcx := 4 // Update
	
	                  // Localizar o contrato a ser alterado
	                  nI := AScan(aContratos, {|x| RTrim(x[1][2]) == RTrim(Separa(cValInt, '|')[5])})
	
	                  If nI > 0
	                     // Altera o número do contrato
	                     aContratos[nI][1][2] := cNumber
	
	                     // Exclui o InternalID antigo do de/para e monta o novo InternalID.
	                     CFGA070Mnt(cProduct, cAlias, cField, cValExt, cValInt, .T., 1)
	                     cValInt := IntCntExt(cEmpAnt, xFilial(cAlias), cProjeto, PadL("1", TamSx3("ANE_REVISA")[1], "0"), cNumber)[2]
	                  Else
	                     lRet := .F.
	                     cXmlRet := STR0089 //"Contrato não localizado ou parâmetro MV_PMSITMU desativado."
	                     aAdd(aMessages, {cXMLRet , 1, Nil})
	                  EndIf
	               Else
	                  nOpcx := 4 // Insert ***** O projeto já foi cadastrado previamente *****
	
	                  cValInt := IntCntExt(cEmpAnt, xFilial(cAlias), cProjeto, PadL("1", TamSx3("ANE_REVISA")[1], "0"), cNumber)[2]
	
	                  atemp := {}
	                  aAdd(atemp, {"ANE_CONTRA", cNumber, Nil})
	                  aAdd(aContratos, atemp)
	               EndIf
	            ElseIf Upper(oXml:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "DELETE"
	               If !Empty(cValInt)
	                  nOpcx := 4 // Delete ***** O projeto não será excluido, apenas o contrato *****
	
	                  // Localizar o contrato a ser excluído e retirá-lo do array
	                  nI := aScan(aContratos, {|x| AllTrim(x[1][2]) == cNumber})
	
	                  If nI > 0
	                     // Exclui o contrato do array
	                     aDel(aContratos, nI)
	
	                     aContratos := DelCnt(aContratos)
	                  Else
	                     lRet := .F.
	                     cXmlRet := STR0090 //"O contrato não foi localizado."
	                     aAdd(aMessages, {cXMLRet , 1, Nil})
	                  EndIf
	               Else
	                  lRet := .F.
	                  cXmlRet := STR0091 //"O registro a ser excluído não existe na base Protheus."
	                  aAdd(aMessages, {cXMLRet , 1, Nil})
	               EndIf
	            Else
	               lRet := .F.
	               cXmlRet := STR0008 //"O Event informado é inválido!"
	               aAdd(aMessages, {cXMLRet , 1, Nil})
	            EndIf
            Endif

            If lRet
               // Executa Rotina Automática conforme evento
               MSExecAuto({|a, b, c, d, e, f| PMSA200(a, b, c, d, e, f)}, nOpcx, cRevisa, .F., aProjeto, nOpcx, aContratos)

               // Se a Rotina Automática retornou erro
               If lMsErroAuto
                  // Obtém o log de erros
                  aErro := GetAutoGRLog()

                  lRet := .F.
                  // Percorre o array obtendo os erros
                  cXMLRet := '<![CDATA['
                  For nI := 1 to Len(aErro)
                     cXmlRet += aErro[nI] + CRLF
                  Next nI
                  cXMLRet += ']]>'
                  aAdd(aMessages, {cXMLRet , 1, Nil})
               Else
                  // Se o evento é diferente de Delete
                  If Upper(oXml:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) != "DELETE"
                     // Insere na tabela XXF (de/para)
                     CFGA070Mnt(cProduct, cAlias, cField, cValExt, cValInt, .F., 1)
                  Else
                     // Exclui na tabela XXF (de/para)
                     CFGA070Mnt(cProduct, cAlias, cField, cValExt, cValInt, .T., 1)
                  EndIf

                  // Monta o XML de retorno
                  cXMLRet := "<ListOfInternalId>"
                  cXmlRet +=     "<InternalId>"
                  cXmlRet +=         "<Name>Contract</Name>"
                  cXmlRet +=         "<Origin>" + cValExt + "</Origin>"
                  cXmlRet +=         "<Destination>" + cValInt + "</Destination>"
                  cXmlRet +=     "</InternalId>"
                  cXmlRet += "</ListOfInternalId>"
               EndIf
            EndIf
         Else
            lRet := .F.
            cXMLRet := STR0010 //Erro ao parsear xml!
            aAdd(aMessages, {cXMLRet , 1, Nil})
         EndIf
      ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
         lRet := .F.
         cXMLRet := STR0092 //"O Contrato deve ser cadastrado no TOTVS Obras e Projetos."
         aAdd(aMessages, {cXMLRet , 1, Nil})
      ElseIf cTypeMessage == EAI_MESSAGE_WHOIS
         cXMLRet := '1.000'
      EndIf
   ElseIf nTypeTrans == TRANS_SEND
      lRet := .F.
      cXMLRet := STR0092 //"O Contrato deve ser cadastrado no TOTVS Obras e Projetos."
      aAdd(aMessages, {cXMLRet , 1, Nil})
   EndIf

   If !lRet
      cXMLRet := ""

      For nI := 1 To Len(aMessages)
         cXMLRet += aMessages[nI][1] + CRLF
      Next nI
   EndIf
Return {lRet, cXMLRet}

//-------------------------------------------------------------------
/*/{Protheus.doc} IntCntExt
Monta o InternalID do Contrato do Projeto de acordo com o código passado
no parâmetro.

@param   cEmpresa   Código da empresa (Default cEmpAnt)
@param   cFil       Código da Filial (Default cFilAnt)
@param   cProjeto   Código do Projeto
@para    cRevisa    Revisão do Projeto
@param   cContrato  Código do Contrato
@param   cVersao    Versão da mensagem única (Default 1.000)

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   10/07/2013
@return  aResult Array contendo no primeiro parâmetro uma variável
         lógica indicando se o registro foi encontrado.
         No segundo parâmetro uma variável string com o InternalID
         montado.

@sample  IntCntExt(, , '0100', '0001', '000001') irá retornar {.T., '01|01|0100|0001|000001'}
/*/
//-------------------------------------------------------------------
Function IntCntExt(cEmpresa, cFil, cProjeto, cRevisa, cContrato, cVersao)
   Local   aResult  := {}
   Default cEmpresa := cEmpAnt
   Default cFil     := xFilial('ANE')
   Default cVersao  := '1.000'

   If cVersao == '1.000'
      aAdd(aResult, .T.)
      aAdd(aResult, cEmpresa + '|' + RTrim(cFil) + '|' + RTrim(cProjeto) + '|' + RTrim(cRevisa) + '|' + RTrim(cContrato))
   Else
      aAdd(aResult, .F.)
      aAdd(aResult, STR0096 + CRLF + STR0095) //"Versão do contrato não suportada." "As versões suportadas são: 1.000"
   EndIf
Return aResult

//-------------------------------------------------------------------
/*/{Protheus.doc} IntCntInt
Recebe um InternalID e retorna o código do Contrato.

@param   cInternalID InternalID recebido na mensagem.
@param   cRefer      Produto que enviou a mensagem
@param   cVersao     Versão da mensagem única (Default 1.000)

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   10/07/2013
@return  aResult Array contendo no primeiro parâmetro uma variável
         lógica indicando se o registro foi encontrado no de/para.
         No segundo parâmetro uma variável array com a empresa,
         filial, o código do projeto e a revisão do projeto.

@sample  IntPrjInt('01|01|0100|0001|000001') irá retornar
{.T., {'01', '01', '0100', , '0001', '000001'}}
/*/
//-------------------------------------------------------------------
Function IntCntInt(cInternalID, cRefer, cVersao)
   Local   aResult  := {}
   Local   cAlias   := "AF8"
   Local   cField   := "AF8_PROJET"
   Local   cTemp    := ""
   Local   aTemp    := {}

   Default cVersao  := '2.000'

   cTemp := CFGA070Int(cRefer, cAlias, cField, cInternalID)

   If Empty(cTemp)
      aAdd(aResult, .F.)
      aAdd(aResult, STR0099 + AllTrim(cInternalID) + STR0097) //"Contrato " " não encontrado no de/para!"
   Else
      If cVersao == '2.000'
         aAdd(aResult, .T.)
         aTemp := Separa(cTemp, '|')
         aAdd(aResult, aTemp)
      Else
         aAdd(aResult, .F.)
         aAdd(aResult, STR0096 + CRLF + STR0095) //"Versão do contrato não suportada." "As versões suportadas são: 1.000"
      EndIf
   EndIf
Return aResult

//-------------------------------------------------------------------
/*/{Protheus.doc} CntPrj
Recebe o código do projeto e retorna os contratos do projeto.

@param   cProjeto InternalID recebido na mensagem.

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   02/02/2013
@return  aContratos Array contendo todos os contratos cadastrados
                    para o projeto informado. Array no formato
                    {"ANE_CONTRA", ANE->ANE_CONTRA, Nil}
/*/
//-------------------------------------------------------------------
Static Function CntPrj(cProjeto)
   Local aContratos := {}
   Local aTemp      := {}
   Local aAreaANE   := {}

   If GetNewPar("MV_PMSITMU", "0") == "1"
      aAreaANE := ANE->(GetArea())

      dbSelectArea("ANE")
      dbSetOrder(1) // ANE_FILIAL+ANE_PROJET+ANE_REVISA+ANE_CONTRA

      If dbSeek(xFilial("ANE") + PadR(cProjeto, TamSX3("ANE_PROJET")[1]) + PadR("0001", TamSX3("ANE_REVISA")[1], "0"))
         While ANE->ANE_FILIAL == xFilial("ANE") .And. AllTRim(ANE->ANE_PROJET) == AllTRim(cProjeto) .And. ANE->ANE_REVISA == PadR("0001", TamSX3("ANE_REVISA")[1], "0")
            aTemp := {}
            aAdd(aTemp, {"ANE_CONTRA", ANE->ANE_CONTRA, Nil})
            aAdd(aContratos, aTemp)

            dbSkip()
         EndDo
      EndIf

      RestArea(aAreaANE)
   EndIf
Return aContratos

//-------------------------------------------------------------------
/*/{Protheus.doc} PrjCnt
Recebe o InternalID do projeto e retorna os campos necessários para
incluir um contrato no projeto.

@param   cInternalID InternalID do projeto.

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   02/02/2013
@return  aProjeto Array contendo todos os campos chaves do projeto.
                  Array no formato {"FIELD", Value, Nil}
/*/
//-------------------------------------------------------------------
Static Function PrjCnt(cProduct, cProjeto)
   Local aProjeto := {}
   Local aArea    := {}
   Local aAreaAF8 := {}
	
	aArea := GetArea()

   dbSelectArea("AF8")
   aAreaAF8 := AF8->(GetArea())
   dbSetOrder(1)

   If dbSeek(xFilial("AF8") + PadL(cProjeto, TamSX3("AF8_PROJET")[1]) + PadL("1", TamSX3("AF8_REVISA")[1], "0"))
      aAdd(aProjeto, {"AF8_PROJET", AF8->AF8_PROJET, Nil})
      aAdd(aProjeto, {"AF8_DESCRI", AF8->AF8_DESCRI, Nil})
   EndIf

   RestArea(aAreaAF8)
   RestArea(aArea)
   
Return aProjeto

//-------------------------------------------------------------------
/*/{Protheus.doc} DelCnt
Recebe um array com os contratos e exclui os que são nulos.

@param   aCon Array com os contratos.

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   03/02/2013
@return  aContratos Array contendo os contratos do projeto.
/*/
//-------------------------------------------------------------------
Static Function DelCnt(aCon)
   Local aContratos := {}
   Local aTemp      := {}
   Local nI         := 0

   For nI := 1 To Len(aCon)
      aTemp := aCon[nI]

      If ValType(aTemp) == "A"
         aAdd(aContratos, aTemp)
      EndIf

      aTemp := {}
   Next nI
Return aContratos
