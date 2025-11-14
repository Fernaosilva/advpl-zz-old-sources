#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "MATI650.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MATI650

Funcao de integracao com o adapter EAI para recebimento do  cadastro de
Ordem de produção (SC2) utilizando o conceito de mensagem unica.

@param   cXml        Variável com conteúdo XML para envio/recebimento.
@param   nTypeTrans   Tipo de transação. (Envio/Recebimento)
@param   cTypeMessage  Tipo de mensagem. (Business Type, WhoIs, etc)

@author  Lucas Konrad França
@version P12
@since   02/09/2015
@return  aRet   - (array)   Contém o resultado da execução e a mensagem XML de retorno.
       aRet[1] - (boolean)  Indica o resultado da execução da função
       aRet[2] - (caracter) Mensagem XML para envio

@obs    O método irá retornar um objeto do tipo TOTVSBusinessEvent caso
        o tipo da mensagem seja EAI_BUSINESS_EVENT ou um tipo
        TOTVSBusinessRequest caso a mensagem seja do tipo TOTVSBusinessRequest.
        O tipo da classe pode ser definido com a função EAI_BUSINESS_REQUEST.
/*/
//-------------------------------------------------------------------------------------------------
Function MATI650(cXml, nTypeTrans, cTypeMessage)
   Local cVersao     := ""
   Local lRet        := .T.
   Local cXmlRet     := ""
   Local aRet        := {}
   Local aAreaXX4    := {}

   Private lIntegPPI := .F.
   Private oXml      := Nil

   //Verifica se está sendo executado para realizar a integração com o PPI.
   //Se a variável lRunPPI estiver definida, e for .T., assume que é para o PPI.
   //Variável é criada no fonte mata650.prx, na função MATA650PPI().
   If Type("lRunPPI") == "L" .And. lRunPPI
      lIntegPPI := .T.
   EndIf

   //Mensagem de Entrada
   If nTypeTrans == TRANS_RECEIVE
      /*
         Mensagem desenvolvida para integração com o PCFactory, não possui recebimento.
      */
   ElseIf nTypeTrans == TRANS_SEND
      If lIntegPPI
         aRet := v2000(cXml, nTypeTrans, cTypeMessage, oXml)
      Else
	     dbSelectArea('XX4')
	     aAreaXX4 := XX4->(GetArea())

	     XX4->(dbSetOrder(1))
	     IF XX4->(dbSeek(Xfilial('XX4') + PADR('MATA650', Len(XX4_ROTINA)) + PADR('MACHINE', Len(XX4_MODEL))))
	        If Empty(XX4->XX4_SNDVER)
	           lRet    := .F.
	           cXmlRet := STR0001 //"Versão não informada no cadastro do adapter."
	           Return {lRet, cXmlRet}
	        Else
	           cVersao := Separa(XX4->XX4_SNDVER, ".")[1]
	        EndIf
	     Else
	        lRet    := .F.
	        cXmlRet := STR0002 //"Adapter não encontrado!"
	        Return {lRet, cXmlRet}
	     EndIf

	     If cVersao == "2"
	        aRet := v2000(cXml, nTypeTrans, cTypeMessage)
	     Else
	        lRet    := .F.
	        cXmlRet := STR0003 //"A versão da mensagem informada não foi implementada!"
	        Return {lRet, cXmlRet}
	     EndIf

	      RestArea(aAreaXX4)
	   EndIf
   EndIf

   lRet    := aRet[1]
   cXMLRet := aRet[2]
Return {lRet, cXmlRet}

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} v2000

Funcao de integracao com o adapter EAI para recebimento do  cadastro de
Ordem de produção (SC2) utilizando o conceito de mensagem unica.

@param   cXml        Variável com conteúdo XML para envio/recebimento.
@param   nTypeTrans   Tipo de transação. (Envio/Recebimento)
@param   cTypeMessage  Tipo de mensagem. (Business Type, WhoIs, etc)

@author  Lucas Konrad França
@version P12
@since   02/09/2015
@return  aRet  - (array)   Contém o resultado da execução e a mensagem XML de retorno.
       aRet[1] - (boolean)  Indica o resultado da execução da função
       aRet[2] - (caracter) Mensagem XML para envio

@obs    O método irá retornar um objeto do tipo TOTVSBusinessEvent caso
       o tipo da mensagem seja EAI_BUSINESS_EVENT ou um tipo
       TOTVSBusinessRequest caso a mensagem seja do tipo TOTVSBusinessRequest.
       O tipo da classe pode ser definido com a função EAI_BUSINESS_REQUEST.
/*/
//-------------------------------------------------------------------------------------------------
Static Function v2000(cXml, nTypeTrans, cTypeMessage, oXml)
   Local lRet       := .T.
   Local lLog       := .T. //FindFunction("AdpLogEAI")
   Local lEnvOper   := .T. //Variável para controlar se envia as operações
   Local lEnvEmp    := .T. //Variável para controlar se envia os empenhos (componentes)
   Local lDescOper  := .F.
   Local lVldDtOpe  := Iif(SG2->(FieldPos("G2_DTINI")) > 0, .T., .F.)
   Local lActQuant  := ExistBlock("MTI650QTOP")
   Local lRecurso   := ExistBlock("MTI650RCOP")
   Local lActUnit   := ExistBlock("MTI650UMOP")
   Local lActFator  := ExistBlock("MTI650FCOP")
   Local lAddOper   := ExistBlock("MTI650ADOP")
   Local lAddLote   := ExistBlock("MTI650LOTE")
   Local lTimeMachi := ExistBlock("MTI650TMAC")
   Local cXMLRet    := ""
   Local cEvent     := ""
   Local cEntity    := "ProductionOrder"
   Local cDenOperac := ""
   Local cAliasSD4  := ""
   Local cQuery     := ""
   Local cAliasOper := ""
   Local cFiltroG2  := ""
   Local cUM2       := ""
   Local cLotCode   := ""
   Local aAreaAnt   := GetArea()
   Local aDados     := {}
   Local aOper      := {}
   Local aNewOper   := {}
   Local aEmpen     := {}
   Local aParam     := {}
   Local nI         := 0
   Local nLotePad   := 0
   Local nTemPad    := 0
   Local nQuantOper := 0
   Local nFator     := 0
   Local nTimeMac   := 0
   Local nMaoObra   := 0
   Local cSeek      := ""
   Local cRoteiro   := ''
   Local cOperacao  := ''

   //Indices do array aOper
   //#########################
   Local COD_OPER   := 1
   Local COD_CT     := 2
   Local TIME_MAQ   := 3
   Local TIME_SETUP := 4
   Local COD_ROTEIR := 5
   Local COD_MOD    := 6
   Local COD_MAQ    := 7
   Local DT_INI_PRG := 8
   Local DT_FIM_PRG := 9
   Local INTERNALID := 10
   Local DESCOPER   := 11
   Local LOTEPAD    := 12
   Local TEMPAD     := 13
   Local QTDOPER    := 14
   Local CODOP      := 15
   Local CODPROD    := 16
   Local DESCPROD   := 17
   Local CODUMOP    := 18
   Local DESDOBR    := 19
   Local MAOOBRA    := 20
   //#########################

   //Indices do array aEmpen
   //#########################
   Local D4TRT     := 1
   Local D4COD     := 2
   Local D4LOCAL   := 3
   Local D4QUANT   := 4
   Local D4RECNO   := 5
   Local D4DATA    := 6
   Local D4ROTEIRO := 7
   Local D4OPERAC  := 8
   Local D4LOTECTL := 9
   Local D4NUMLOTE := 10
   Local D4DTVALID := 11
   //#########################
   
   Local nIntSFC     := GetMV("MV_INTSFC",.F.,0)
     
   Private cTipoTemp := GetMV("MV_TPHR")
   Private cPont     := "SC2"

   If !lIntegPPI
      IIf(lLog, AdpLogEAI(1, "MATI650", nTypeTrans, cTypeMessage, cXML), ConOut(STR0004)) //"Atualize o UPDINT01.prw para utilizar o log"
   EndIf

   If nTypeTrans == TRANS_RECEIVE
      /*
         Mensagem desenvolvida para integração com o PCFactory, e nao possui recebimento.
      */
   ElseIf nTypeTrans == TRANS_SEND
      // Verifica se é uma exclusão
      If !Inclui .And. !Altera
         cEvent := 'delete'
      Else
         cEvent := 'upsert'
      EndIf

      //Se está excluindo, ou se está sendo executado por rotinas específicas do Carga Máquina, não envia as operações e empenhos.
      If cEvent == 'delete' .Or. IsInCallStack("A690Prior") .Or. IsInCallStack("ProcAtuSC2")
         lEnvOper := .F.
         lEnvEmp  := .F.
      EndIf

      If lIntegPPI
         If Type('cPonteiro') == "C"
            cPont := cPonteiro
         EndIf
      EndIf

      SB1->(dbSetOrder(1))
      SB1->(dbSeek(xFilial("SB1")+&(cPont+'->C2_PRODUTO')))

      // Monta XML de envio de mensagem unica
      cXMLRet := '<BusinessEvent>'
      cXMLRet +=    '<Entity>' + cEntity + '</Entity>'
      cXMLRet +=    '<Event>' + cEvent + '</Event>'
      cXMLRet +=    '<Identification>'
      cXMLRet +=       '<key name="InternalID">' + IntOPExt(/*Empresa*/, /*Filial*/, &(cPont+'->(C2_NUM+C2_ITEM+C2_SEQUEN)'), /*Versão*/)[2] + '</key>'
      cXMLRet +=    '</Identification>'
      cXMLRet += '</BusinessEvent>'
      cXMLRet += '<BusinessContent>'
      cXmlRet +=    '<Number>' + AllTrim(&(cPont+'->(C2_NUM+C2_ITEM+C2_SEQUEN)')) + '</Number>' //Número Ordem Produção
      cXmlRet +=    '<Origin />' //Identificação da origem da mensagem (ex:APS, Chão de Fábrica). Este campo foi necessário pois existe mais de um módulo do Datasul que envia Ordem de Produção
      cXmlRet +=    '<ProductionOrderUniqueID>'+IntOPExt(/*Empresa*/, /*Filial*/, &(cPont+'->(C2_NUM+C2_ITEM+C2_SEQUEN)'), /*Versão*/)[2]+'</ProductionOrderUniqueID>'
      cXmlRet +=    '<FatherNumber />' //Número Ordem Produção Pai
      cXmlRet +=    '<FatherProductionOrderUniqueID />' //Identificação Ordem Produção Pai
      cXmlRet +=    '<ItemCode>'+ AllTrim(&(cPont+'->C2_PRODUTO'))+'</ItemCode>' //Código Item
      cXmlRet +=    '<ListOfItemGrids />' //Grades, não utilizado no Protheus
      cXmlRet +=    '<ItemDescription>'+_NoTags(AllTrim(SB1->B1_DESC))+'</ItemDescription>'
      cXmlRet +=    '<Type>1</Type>' //Todas as ordens do Protheus são Internas.
      cXmlRet +=    '<IsItemCoproduct />' //Coproduto
      If lActQuant
         aParam := {}
         aAdd(aParam,&(cPont+'->(C2_NUM+C2_ITEM+C2_SEQUEN)'))
         aAdd(aParam,&(cPont+'->C2_PRODUTO'))
         aAdd(aParam,"") //Roteiro
         aAdd(aParam,"") //Operacao
         aAdd(aParam,&(cPont+'->C2_QUANT'))
         nQuantOper := ExecBlock('MTI650QTOP',.F.,.F.,aParam)
         If ValType(nQuantOper) != "N"
            nQuantOper := &(cPont+'->C2_QUANT')
         EndIf
         cXmlRet += '<Quantity>'+ cValToChar(nQuantOper) +'</Quantity>' //Quantidade
         nQuantOper := 0
      Else
         cXmlRet += '<Quantity>'+ cValToChar(&(cPont+'->C2_QUANT'))+'</Quantity>' //Quantidade
      EndIf
      cXmlRet +=    '<MinimumQuantity />' //Quantidade Mínima
      cXmlRet +=    '<MaximumQuantity />' //Quantidade Máxima
      cXmlRet +=    '<ReportQuantity>'+ cValToChar(&(cPont+'->C2_QUJE')) +'</ReportQuantity>' //Quantidade Reportada
      cXmlRet +=    '<ApprovedQuantity />' //Quantidade Aprovada
      cXmlRet +=    '<ReworkQuantity />' //Quantidade Retrabalhada
      cXmlRet +=    '<ScrapQuantity />' //Quantidade Refugada
      cXmlRet +=    '<AuxiliarItemCode />' //Código Item Auxiliar
      cXmlRet +=    '<IsStatusOrder />' //Reporte Fecha Ordem Produção
      cXmlRet +=    '<UnitOfMeasureCode>'+ AllTrim(&(cPont+'->C2_UM')) +'</UnitOfMeasureCode>' //Unidade Medida
      cXmlRet +=    '<RequestOrderCode>'+ AllTrim(&(cPont+'->C2_PEDIDO')) +'</RequestOrderCode>' //Código Pedido Ordem Produção
      cXmlRet +=    '<StatusType />' //Estado
      cXmlRet +=    '<StatusOrderType>'+getStatusT()+'</StatusOrderType>' //Estado Ordem
      cXmlRet +=    '<ProductionLineCode />' //Código Linha Produção
      cXmlRet +=    '<ProductionLineDescription />' //Descrição Linha Produção
      cXmlRet +=    '<PlannerUser />' //Planejador
      cXmlRet +=    '<ReferenceCode />' //Código Referência (Característica do Item)
      cXmlRet +=    '<ReportOrderType>2</ReportOrderType>' //Reporta Produção
      cXmlRet +=    '<AllocationType />' //Tipo de Alocação
      cXmlRet +=    '<SiteCode />' //Código Estabelecimento
      cXmlRet +=    '<WarehouseCode>'+ AllTrim(&(cPont+'->C2_LOCAL')) +'</WarehouseCode>' //Código Depósito
      cXmlRet +=    '<EndOrderCPDate />'//Data Fim Ordem Produção CP
      cXmlRet +=    '<StartOrderCPDate />'//Data Início Ordem Produção CP
      cXmlRet +=    '<ReleaseOrderDate />' //Data Liberação Ordem Produção
      cXmlRet +=    '<TimeReleaseQuantity />' //Segs Liberação OP
      cXmlRet +=    '<StartOrderDateTime>'+getDateTime(&(cPont+'->C2_DATPRI'),"00:00:00")+'</StartOrderDateTime>' //Data/Hora Início Ordem Produção
      cXmlRet +=    '<StartOrderQuantity />' //Segs Início Ordem Produção
      cXmlRet +=    '<EndOrderDateTime>'+getDateTime(&(cPont+'->C2_DATPRF'),"00:00:00")+'</EndOrderDateTime>' //Data/Hora Fim Ordem Produção
      cXmlRet +=    '<EndOrderQuantity />' //Segs Fim Ordem Produção
      cXmlRet +=    '<StartEarlierDateTime />' //Data/Hora Início Mais Cedo
      cXmlRet +=    '<EndLaterDateTime />' //Data/Hora Fim Mais Tarde
      cXmlRet +=    '<AbbreviationProviderName>'+ AllTrim(_NoTags(getClient(&(cPont+'->C2_PEDIDO')))) +'</AbbreviationProviderName>' //Nome Cliente
      cXmlRet +=    '<CustomerGroupCode />' //Código Grupo Cliente
      cXmlRet +=    '<CustomerRequestCode />' //Código Pedido Cliente
      cXmlRet +=    '<LastPertNumber />' //Última Sequência
      cXmlRet +=    '<PertRequestNumber />' //Sequência Pedido
      If lAddLote
         cLotCode := ExecBlock('MTI650LOTE',.F.,.F.,cPont+"->")
         If ValType(cLotCode) == "C"
            cXmlRet += '<LotCode>'+ AllTrim(_NoTags(cLotCode)) +'</LotCode>' //Lote/Série
         Else
            cXmlRet += '<LotCode />' //Lote/Série
         EndIf
      Else
         cXmlRet +=    '<LotCode />' //Lote/Série
      EndIf
      cXmlRet +=    '<MaterialListCode />' //Código Lista Componentes
      cXmlRet +=    '<ScriptCode>'+ AllTrim(&(cPont+'->C2_ROTEIRO')) +'</ScriptCode>' //Código Roteiro
      cXmlRet +=    '<MaterialCalculationType />' //Cálculo Custo Material
      cXmlRet +=    '<LaborType />' //Reporta Mão de Obra
      cXmlRet +=    '<LaborCostType />' //Custeio Proporcional Mão de Obra
      cXmlRet +=    '<MaterialCostType />' //Custeio Proporcional Material
      cXmlRet +=    '<OverheadCostType />' //Custeio Proporcional GGF
      cXmlRet +=    '<LaborCalculationType />' //Cálculo Custo Mão de Obra
      cXmlRet +=    '<OverheadCalculationType />' //Cálculo Custo Gastos Gerais de Fabricação
      cXmlRet +=    '<OverheadType />' //Reporta Gastos Gerais de Fabricação
      cXmlRet +=    '<ScrapItemCode />' //Código Item Refugo
      cXmlRet +=    '<ScrapItemValue />' //Relação Refugo/Item
      cXmlRet +=    '<BusinessUnitCode />' //Código Unidade Negócio
      cXmlRet +=    '<StockGroupCode />' //Código Grupo Estoque
      cXmlRet +=    '<StockGroupDescription />' //Descrição Grupo Estoque
      cXmlRet +=    '<FamilyCode />' //Código Família
      cXmlRet +=    '<FamilyDescription />' //Descrição Família
      cXmlRet +=    '<NetWeight />' //Peso Líquido
      cXmlRet +=    '<GrossWeight />' //Peso Bruto
      cXmlRet +=    '<DeliveryNumber />' //Número Entrega
      cXmlRet +=    '<Priority />' //Prioridade

      //################
      //INICIO OPERACOES
      //################
      cXmlRet +=    '<ListOfActivityOrders>' // Operações

      //Busca as Operações da ordem.
      //Procura primeiro na SH8. Se não encontrar, busca as operações da SHY. Caso não encontre, busca na SG2.
      aOper := {}
      If lEnvOper
         //Somente envia operações nas ações de inclusão e alteração.
         
         cAliasOper := GetNextAlias()
         cFiltroG2 := ""
         If SOE->(FieldPos("OE_VAR2")) > 0
            dbSelectArea("SOE")
            SOE->(dbSetOrder(1))
            If SOE->(dbSeek(xFilial("SOE")+"SC2"))
               //Se está parametrizado para considerar o filtro das operações nas ordens, busca o filtro da tabela SG2
               //para filtrar as tabelas SH8, SHY e SG2.
               If AllTrim(SOE->OE_VAR2) == "1"
                  SOE->(dbSeek(xFilial("SOE")+"SG2"))
                  cFiltroG2 := StrTran(SOE->OE_FILTRO,'"',"'")
               EndIf
            EndIf
         EndIf
         
         //Busca as operações na SH8. Se não encontrar, busca na SHY. Se não encontrar, busca na SG2.
         cQuery := " SELECT R_E_C_N_O_ REC "
         cQuery +=   " FROM " + RetSqlName("SH8") + " SH8 "
         cQuery +=  " WHERE SH8.H8_OP      = '" + AllTrim(&(cPont+'->(C2_NUM+C2_ITEM+C2_SEQUEN)')) + "' "
         cQuery +=    " AND SH8.H8_FILIAL  = '" + xFilial("SH8") + "' "
         cQuery +=    " AND SH8.D_E_L_E_T_ = ' ' "
         If !Empty(cFiltroG2)
            cQuery += " AND SH8.H8_OPER IN ( SELECT SG2.G2_OPERAC "
            cQuery +=                        " FROM " + RetSqlName("SG2") + " SG2 "
            cQuery +=                       " WHERE SG2.G2_FILIAL  = '" + xFilial("SG2") + "' "
            cQuery +=                         " AND SG2.G2_CODIGO  = '" + &(cPont+'->C2_ROTEIRO') + "' "
            cQuery +=                         " AND SG2.G2_PRODUTO = '" + &(cPont+'->C2_PRODUTO') + "' "
            cQuery +=                         " AND SG2.D_E_L_E_T_ = ' ' "
            cQuery +=                         " AND (" + cFiltroG2 + ") ) "
         EndIf
         cQuery += " ORDER BY " + SqlOrder(SH8->(IndexKey(1)))
         
         cQuery := ChangeQuery(cQuery)
         dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasOper,.T.,.T.)
         If (cAliasOper)->(!Eof())
            While (cAliasOper)->(!Eof())
               SH8->(dbGoTo((cAliasOper)->(REC)))
               If SG2->(dbSeek(xFilial("SG2")+&(cPont+'->C2_PRODUTO')+SH8->(H8_ROTEIRO+H8_OPER)))
                  cDenOperac := SG2->(G2_DESCRI)
                  nLotePad   := SG2->(G2_LOTEPAD)
                  nTemPad    := SG2->(G2_TEMPAD)
                  nMaoObra   := SG2->G2_MAOOBRA
               Else
                  cDenOperac := ""
                  nLotePad   := 0
                  nTemPad    := 0
                  nMaoObra   := 0
               EndIf
               aAdd(aOper,{SH8->(H8_OPER),;             //Código da operação
                           SH8->(H8_CTRAB),;              //Código do centro de trabalho
                           A680Tempo(SH8->(H8_DTINI), SH8->(H8_HRINI), SH8->(H8_DTFIM), SH8->(H8_HRFIM)),; //Tempo maquina
                           ConvTime(SH8->(H8_SETUP)),; //Tempo Setup/Preparação
                           SH8->(H8_ROTEIRO),;            //Código do roteiro
                           "MOD"+&(cPont+'->C2_CC'),;     //Código Mão de Obra Direta
                           SH8->(H8_RECURSO),;            //Código da máquina
                           getDateTime(Iif(Empty(SH8->(H8_DTINI)),&(cPont+'->C2_DATPRI'),SH8->(H8_DTINI)) , SH8->(H8_HRINI)),; //Data/Hora Início Programação
                           getDateTime(Iif(Empty(SH8->(H8_DTFIM)),&(cPont+'->C2_DATPRF'),SH8->(H8_DTFIM)) , SH8->(H8_HRFIM)),; //Data/Hora Fim Programação
                           SH8->(Recno()),; //InternalID
                           cDenOperac,; //Descrição da operacao
                           nLotePad,;   //Lote padrão
                           nTemPad,;    //Tempo padrão
                           SH8->(H8_QUANT),; //Quantidade da operação
                           &(cPont+'->(C2_NUM+C2_ITEM+C2_SEQUEN)'),; //Num. OP.
                           &(cPont+'->C2_PRODUTO'),; //Código do Produto
                           SB1->(B1_DESC),;  //Descrição do produto
                           &(cPont+'->C2_UM'),; //Unidade de medida da OP
                           SH8->H8_DESDOBR,; //Desdobramento da operação
                           nMaoObra,;
                           cPont+"->" }) //Ponteiro usado para acessar as informações da SC2. Deve ser sempre o ultimo parâmetro.
               If lAddOper
                  aNewOper := ExecBlock('MTI650ADOP',.F.,.F.,aOper[Len(aOper)])
                  If aNewOper != Nil
                     aAdd(aOper,aNewOper)
                  EndIf
               EndIf
               (cAliasOper)->(dbSkip())
            End
         Else
            (cAliasOper)->(dbCloseArea())
            cAliasOper := GetNextAlias()
            lDescOper := Iif( SHY->(FieldPos("HY_DESCRI")) > 0, .T., .F. )
            
            cQuery := " SELECT SHY.R_E_C_N_O_ REC "
            cQuery +=   " FROM " + RetSqlName("SHY") + " SHY "
            cQuery +=  " WHERE SHY.HY_FILIAL  = '" + xFilial("SHY") + "' "
            cQuery +=    " AND SHY.D_E_L_E_T_ = ' ' "
            cQuery +=    " AND SHY.HY_OP      = '" + &(cPont+'->(C2_NUM+C2_ITEM+C2_SEQUEN)') + "' "
            If !Empty(cFiltroG2)
               cQuery += " AND SHY.HY_OPERAC IN ( SELECT SG2.G2_OPERAC "
               cQuery +=                          " FROM " + RetSqlName("SG2") + " SG2 "
               cQuery +=                         " WHERE SG2.G2_FILIAL  = '" + xFilial("SG2") + "' "
               cQuery +=                           " AND SG2.G2_CODIGO  = '" + &(cPont+'->C2_ROTEIRO') + "' "
               cQuery +=                           " AND SG2.G2_PRODUTO = '" + &(cPont+'->C2_PRODUTO') + "' "
               cQuery +=                           " AND SG2.D_E_L_E_T_ = ' ' "
               cQuery +=                           " AND (" + cFiltroG2 + ") )"
            EndIf
            cQuery += " ORDER BY " + SqlOrder(SHY->(IndexKey(1)))
            
            cQuery := ChangeQuery(cQuery)
            dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasOper,.T.,.T.)
            If (cAliasOper)->(!Eof())
               While (cAliasOper)->(!Eof())
                  SHY->(dbGoTo((cAliasOper)->(REC)))
                  If SG2->(dbSeek(xFilial("SG2")+&(cPont+'->C2_PRODUTO')+SHY->(HY_ROTEIRO+HY_OPERAC)))
                     cDenOperac := SG2->(G2_DESCRI)
                     nLotePad   := SG2->(G2_LOTEPAD)
                     nTemPad    := SG2->(G2_TEMPAD)
                  Else
                     cDenOperac := ""
                     nLotePad   := 0
                     nTemPad    := 0
                  EndIf
                  If lDescOper
                     cDenOperac := SHY->HY_DESCRI
                  EndIf
                  aAdd(aOper,{SHY->(HY_OPERAC),;             //Código da operação
                              SHY->(HY_CTRAB),;              //Código do centro de trabalho
                              A690HoraCt(SHY->(HY_TEMPOM)),; //Tempo maquina
                              A690HoraCt(SHY->(HY_TEMPOS)),; //Tempo Setup/Preparação
                              SHY->(HY_ROTEIRO),;            //Código do roteiro
                              "MOD"+&(cPont+'->C2_CC'),;     //Código Mão de Obra Direta
                              SHY->(HY_RECURSO),;            //Código da máquina
                              getDateTime(Iif(Empty(SHY->(HY_DATAINI)),&(cPont+'->C2_DATPRI'),SHY->(HY_DATAINI)) , Iif(Empty(SHY->HY_HORAINI),"00:00:00",SHY->HY_HORAINI)),; //Data/Hora Início Programação
                              getDateTime(Iif(Empty(SHY->(HY_DATAFIM)),&(cPont+'->C2_DATPRF'),SHY->(HY_DATAFIM)) , Iif(Empty(SHY->HY_HORAFIM),"00:00:00",SHY->HY_HORAFIM)),; //Data/Hora Fim Programação
                              SHY->(Recno()),;  //InternalID
                              cDenOperac,;      //Descrição da operacao
                              nLotePad,;        //Lote padrão
                              nTemPad,;         //Tempo padrão
                              SHY->(HY_QUANT),; //Quantidade da operação
                              &(cPont+'->(C2_NUM+C2_ITEM+C2_SEQUEN)'),; //Num. OP.
                              &(cPont+'->C2_PRODUTO'),; //Código do Produto
                              SB1->(B1_DESC),;  //Descrição do produto
                              &(cPont+'->C2_UM'),; //Unidade de medida da OP
                              "000",; // Desdobramento da operação
                              SHY->HY_MAOOBRA,;
                              cPont+"->" }) //Ponteiro usado para acessar as informações da SC2. Deve ser sempre o ultimo parâmetro.
                  If lAddOper
                     aNewOper := ExecBlock('MTI650ADOP',.F.,.F.,aOper[Len(aOper)])
                     If aNewOper != Nil
                        aAdd(aOper,aNewOper)
                     EndIf
                  EndIf
                  (cAliasOper)->(dbSkip())
               End
            Else
               (cAliasOper)->(dbCloseArea())
               cAliasOper := GetNextAlias()
               cQuery := " SELECT SG2.R_E_C_N_O_ REC "
               cQuery +=   " FROM " + RetSqlName("SG2") + " SG2 "
               cQuery +=  " WHERE SG2.G2_FILIAL  = '" + xFilial("SG2") + "' "
               cQuery +=    " AND SG2.D_E_L_E_T_ = ' ' "
               cQuery +=    " AND SG2.G2_PRODUTO = '" + &(cPont+'->(C2_PRODUTO)') + "' "
               cQuery +=    " AND SG2.G2_CODIGO  = '" + &(cPont+'->(C2_ROTEIRO)') + "' "
               If lVldDtOpe
                  cQuery += " AND (SG2.G2_DTINI = ' ' "
                  cQuery +=   " OR SG2.G2_DTINI < '" + DtOs(&(cPont+'->C2_DATPRI')) + "' )"
                  cQuery += " AND (SG2.G2_DTFIM = ' ' "
                  cQuery +=   " OR SG2.G2_DTFIM > '" + DtOs(&(cPont+'->C2_DATPRI')) + "' )"
               EndIf
               If !Empty(cFiltroG2)
                  cQuery += " AND (" + cFiltroG2 + ") "
               EndIf
               cQuery += " ORDER BY " + SqlOrder(SG2->(IndexKey(1)))
               
               cQuery := ChangeQuery(cQuery)
               dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasOper,.T.,.T.)
             
               While (cAliasOper)->(!Eof())
                  SG2->(dbGoTo((cAliasOper)->(REC)))
                  
                  aAdd(aOper,{SG2->(G2_OPERAC),;                   //Código da operação
                              SG2->(G2_CTRAB),;                    //Código do centro de trabalho
                              A690HoraCt(getTimeG2(&(cPont+'->C2_QUANT'))),; //Tempo maquina
                              A690HoraCt(SG2->(G2_SETUP)),;        //Tempo Setup/Preparação
                              SG2->(G2_CODIGO),;                   //Código do roteiro
                              "MOD"+AllTrim(&(cPont+'->C2_CC')),;  //Código Mão de Obra Direta
                              SG2->(G2_RECURSO),;                  //Código da máquina
                              getDateTime(&(cPont+'->C2_DATPRI'), "00:00:00"),; //Data/Hora Início Programação
                              getDateTime(&(cPont+'->C2_DATPRF'), "00:00:00"),; //Data/Hora Fim Programação
                              SG2->(Recno()),;        //InternalID
                              SG2->(G2_DESCRI),;      //Descrição da operacao
                              SG2->(G2_LOTEPAD),;     //Lote padrão
                              SG2->(G2_TEMPAD),;      //Tempo padrão
                              &(cPont+'->C2_QUANT'),; //Quantidade da operação
                              &(cPont+'->(C2_NUM+C2_ITEM+C2_SEQUEN)'),; //Num. OP.
                              &(cPont+'->C2_PRODUTO'),; //Código do Produto
                              SB1->(B1_DESC),;  //Descrição do produto
                              &(cPont+'->C2_UM'),; //Unidade de medida da OP
                              "000",; // Desdobramento da operação
                              SG2->G2_MAOOBRA,;
                              cPont+"->" }) //Ponteiro usado para acessar as informações da SC2. Deve ser sempre o ultimo parâmetro.
                  If lAddOper
                     aNewOper := ExecBlock('MTI650ADOP',.F.,.F.,aOper[Len(aOper)])
                     If aNewOper != Nil
                        aAdd(aOper,aNewOper)
                     EndIf
                  EndIf
                  (cAliasOper)->(dbSkip())
               End
               (cAliasOper)->(dbCloseArea())
            EndIf
         EndIf
         
         //Le o array com as operações, e adiciona na mensagem
         For nI := 1 To Len(aOper)
            //P.E. para alterar o código do recurso e a descrição da operação.
            If lRecurso
               aParam := {}
               aAdd(aParam,aOper[nI,CODOP])
               aAdd(aParam,aOper[nI,COD_ROTEIR])
               aAdd(aParam,aOper[nI,COD_OPER])
               aAdd(aParam,aOper[nI,DESCOPER])
               aAdd(aParam,aOper[nI,COD_MAQ])
               aDados := ExecBlock('MTI650RCOP',.F.,.F.,aParam)
               If ValType(aDados) == "A"
                  If ValType(aDados[1]) == "C"
                     aOper[nI,COD_MAQ] := aDados[1]
                  EndIf
                  If Len(aDados) > 1 .And. ValType(aDados[2]) == "C"
                     aOper[nI,DESCOPER] := aDados[2]
                  EndIf
               EndIf
            EndIf
            cXmlRet +=       '<ActivityOrder>' //
            cXmlRet +=          '<ProductionOrderNumber>'+ AllTrim(aOper[nI,CODOP]) +'</ProductionOrderNumber>' //Número Ordem Produção
            cXmlRet +=          '<ActivityID>'+ cValToChar(aOper[nI,INTERNALID]) +'</ActivityID>' //ID Operação
            cXmlRet +=          '<ActivityCode>'+ AllTrim(aOper[nI,COD_OPER]) +'</ActivityCode>' //Código Operação
            cXmlRet +=          '<ActivityDescription>'+ AllTrim(_NoTags(aOper[nI,DESCOPER])) +'</ActivityDescription>' //Descrição Operação
            cXmlRet +=          '<Split>'+ AllTrim(aOper[nI,DESDOBR]) +'</Split>'
            cXmlRet +=          '<ItemCode>'+ AllTrim(aOper[nI,CODPROD]) +'</ItemCode>' //Código Item
            cXmlRet +=          '<ItemDescription>'+ _NoTags(AllTrim(aOper[nI,DESCPROD])) +'</ItemDescription>' //Descrição Item
            cXmlRet +=          '<ListOfItemGrids />' //Grades, não utilizado no Protheus
            cXmlRet +=          '<ActivityType>'+Iif(lIntegPPI,"1","")+'</ActivityType>' //Tipo Operação ###QUANDO INTEGRAÇÃO COM PCFACTORY, ENVIAR SEMPRE 1
            cXmlRet +=          '<WorkCenterCode>'+ AllTrim(aOper[nI,COD_CT]) +'</WorkCenterCode>' //Código Centro Trabalho
            cXmlRet +=          '<WorkCenterDescription>'+ AllTrim(_NoTags(getCTrab(aOper[nI,COD_CT]))) +'</WorkCenterDescription>' //Descrição Centro Trabalho
            cXmlRet +=          '<UnitTimeType>'+gUnitTime()+'</UnitTimeType>' //Tipo Unidade Tempo
            cXmlRet +=          '<TimeResource>'+ cValToChar(aOper[nI,TEMPAD]) +'</TimeResource>' //Tempo Recurso
            If lTimeMachi
               aParam := {}
               aAdd(aParam,aOper[nI,CODOP])
               aAdd(aParam,aOper[nI,CODPROD])
               aAdd(aParam,aOper[nI,COD_ROTEIR])
               aAdd(aParam,aOper[nI,COD_OPER])
               aAdd(aParam,&(cPont+'->C2_QUANT'))
               nTimeMac := ExecBlock('MTI650TMAC',.F.,.F.,aParam)
               If ValType(nTimeMac) != "N"
                  nTimeMac := aOper[nI,TIME_MAQ]
               EndIf
               cXmlRet +=       '<TimeMachine>'+ cValToChar(nTimeMac) +'</TimeMachine>' //Tempo Máquina
            Else
               cXmlRet +=       '<TimeMachine>'+ cValToChar(aOper[nI,TIME_MAQ]) +'</TimeMachine>' //Tempo Máquina
            EndIf
            cXmlRet +=          '<TimeSetup>'+ cValToChar(aOper[nI,TIME_SETUP]) +'</TimeSetup>' //Tempo Preparação
            cXmlRet +=          '<ScriptCode>'+ AllTrim(aOper[nI,COD_ROTEIR]) +'</ScriptCode>' //Código Roteiro
            cXmlRet +=          '<EndLaterDateTime />' //Data/Hora Fim Mais Tarde
            cXmlRet +=          '<ResourceQuantity>'+ cValToChar(aOper[nI,MAOOBRA]) + '</ResourceQuantity>' //Quantidade Recurso
            cXmlRet +=          '<PercentageOverlapValue />' //% Overlap
            cXmlRet +=          '<PercentageScrapValue />' //% Refugo
            cXmlRet +=          '<PercentageValue />' //Proporção
            cXmlRet +=          '<LaborCode>'+ AllTrim(aOper[nI,COD_MOD]) +'</LaborCode>' //Código Mão de Obra Direta
            cXmlRet +=          '<UnitItemNumber>'+ cValToChar(aOper[nI,LOTEPAD]) +'</UnitItemNumber>' //Unidades
            If lActQuant
               aParam := {}
               aAdd(aParam,aOper[nI,CODOP])
               aAdd(aParam,aOper[nI,CODPROD])
               aAdd(aParam,aOper[nI,COD_ROTEIR])
               aAdd(aParam,aOper[nI,COD_OPER])
               aAdd(aParam,aOper[nI,QTDOPER])
               nQuantOper := ExecBlock('MTI650QTOP',.F.,.F.,aParam)
               If ValType(nQuantOper) != "N"
                  nQuantOper := aOper[nI,QTDOPER]
               EndIf
               cXmlRet +=       '<ProductionQuantity>'+ cValToChar(nQuantOper) +'</ProductionQuantity>' //Quantidade Produzida
               cXmlRet +=       '<ActivityQuantity>'+ cValToChar(nQuantOper) +'</ActivityQuantity>' //Quantidade Prevista
            Else
               cXmlRet +=       '<ProductionQuantity>'+ cValToChar(aOper[nI,QTDOPER]) +'</ProductionQuantity>' //Quantidade Produzida
               cXmlRet +=       '<ActivityQuantity>'+ cValToChar(aOper[nI,QTDOPER]) +'</ActivityQuantity>'
            EndIf
            cXmlRet +=          '<AlternativeActivityCode />' //Codigo Operação Alternativa
            cXmlRet +=          '<UnitActivityCode>'+ AllTrim(aOper[nI,CODUMOP]) +'</UnitActivityCode>' //Código Unidade Operação
            cXmlRet +=          '<ReworkQuantity />' //Quantidade Retrabalhada
            cXmlRet +=          '<ScrapItemCode />' //Código Item Refugo
            cXmlRet +=          '<ScrapItemValue />' //Relação Refugo/Item
            cXmlRet +=          '<TimePostprocessing />' //Tempo Pós Processo
            cXmlRet +=          '<UsedCapacity />' //Capacidade Utilizada
            cXmlRet +=          '<LoadQuantity />' //Carga Batelada
            cXmlRet +=          '<StatusType />' //Estado
            cXmlRet +=          '<StartRealDateTime />' //Data/Hora Início Real
            cXmlRet +=          '<EndRealDateTime />' //Data/Hora Fim Real
            cXmlRet +=          '<StartEarlierDateTime />' //Data/Hora Início Mais Cedo
            cXmlRet +=          '<OrderReferenceNumber />' //Número Ordem Referência
            cXmlRet +=          '<IsActivityStart />' //Primeira Operação
            cXmlRet +=          '<IsActivityEnd>'+Iif(nI==Len(aOper), "true", "false")+'</IsActivityEnd>' //Última Operação
            cXmlRet +=          '<ApprovedQuantity />' //Quantidade Aprovada
            cXmlRet +=          '<ScrapQuantity />' //Quantidade Refugada
            cXmlRet +=          '<ReportQuantity />' //Quantidade Reportada
            cXmlRet +=          '<IsLastReport />' //Reporte Fecha Operação
            cXmlRet +=          '<MaterialItemValue />' //Relação Item Operac/Item
            cXmlRet +=          '<TreatmentTimeType />' //Tipo Tratamento Tempo
            cXmlRet +=          '<StandardLotQuantity />' //Lote Padrão
            cXmlRet +=          '<MultipleLotQuantity />' //Lote Múltiplo
            cXmlRet +=          '<MinimumLotQuantity />' //Lote Mínimo
            cXmlRet +=          '<MachineCode>'+ AllTrim(aOper[nI,COD_MAQ]) +'</MachineCode>' //Código Máquina
            cXmlRet +=          '<StartPlanDateTime>'+ AllTrim(aOper[nI,DT_INI_PRG]) +'</StartPlanDateTime>' //Data/Hora Início Programação
            cXmlRet +=          '<EndPlanDateTime>'+ AllTrim(aOper[nI,DT_FIM_PRG]) +'</EndPlanDateTime>' //Data/Hora Fim Programação
            cXmlRet +=          '<IsSignificantTime />' //Tempo Significativo
            cXmlRet +=          '<ActivityControlCode />' //Código Ponto Controle
            cXmlRet +=          '<ActivityItemValue />' //Relação Operação/Item
            cXmlRet +=          '<TimeMOD>0</TimeMOD>' // Tempo de mão de obra
            cXmlRet +=          '<TimeIndMES>3</TimeIndMES>' // Tratativa de tempo 1 = Tempo Máquina; 2 = Tempo mão-de-obra; 3 = Escolha pelo MES
            If lActUnit
               aParam := {}
               aAdd(aParam,aOper[nI,CODOP])
               aAdd(aParam,aOper[nI,CODPROD])
               aAdd(aParam,aOper[nI,COD_ROTEIR])
               aAdd(aParam,aOper[nI,COD_OPER])
               cUM2 := ExecBlock('MTI650UMOP',.F.,.F.,aParam)
               If ValType(cUM2) != "C"
                  cUM2 := '  '
               EndIf
               cXmlRet +=       '<SecondUnitActivityCode>'+ AllTrim(cUM2) +'</SecondUnitActivityCode>' //Segunda Unidade Operação
            Else
               cXmlRet +=       '<SecondUnitActivityCode />' //Segunda Unidade Operação
            EndIf
            If lActFator
               aParam := {}
               aAdd(aParam,aOper[nI,CODOP])
               aAdd(aParam,aOper[nI,CODPROD])
               aAdd(aParam,aOper[nI,COD_ROTEIR])
               aAdd(aParam,aOper[nI,COD_OPER])
               nFator := ExecBlock('MTI650FCOP',.F.,.F.,aParam)
               If ValType(nFator) == "N"
                  cXmlRet +=       '<SecondUnitActivityFactor>'+ cValToChar(nFator) +'</SecondUnitActivityFactor>' //Fator de conversão para segunda unidade de medida da operação
               Else
                  cXmlRet +=       '<SecondUnitActivityFactor />' //Fator de conversão para segunda unidade de medida da operação
               EndIf
            Else
               cXmlRet +=       '<SecondUnitActivityFactor />' //Fator de conversão para segunda unidade de medida da operação
            EndIf
            cXmlRet +=          '<ListOfActivityOrderTools />'
            cXmlRet +=       '</ActivityOrder>'
         Next nI
      EndIf
      cXmlRet +=    '</ListOfActivityOrders>'
      //################
      //FIM OPERACOES
      //################
      cXmlRet +=    '<ListOfPertOrders />'

      //##################
      //INICIO COMPONENTES
      //##################
      cXmlRet +=    '<ListOfMaterialOrders>' //
      //Busca os componentes na SD4
      If lEnvEmp
         aEmpen := {}

         //Se existirem empenhos no array aEmpenhos, não faz as buscas na SD4.
         //Este array é alimentado nos programas MATA381 (Empenho múltiplo)
         //e MATA380 (Empenho simples).
         //Estrutura do array: aEmpenhos[1] - Sequência da estrutura
         //                    aEmpenhos[2] - Código do empenho
         //                    aEmpenhos[3] - Local de estoque
         //                    aEmpenhos[4] - Quantidade
         //                    aEmpenhos[5] - RECNO
         //                    aEmpenhos[6] - Data do empenho
         //                    aEmpenhos[7] - Roteiro de operações
         //                    aEmpenhos[8] - Código da operação
         //                    aEmpenhos[9] - Número do lote
         //                    aEmpenhos[10] - Número do Sub-Lote
         //                    aEmpenhos[11] - Data de validade do lote
         
         If Type("aEmpenhos") == "A"
            aEmpen := aClone(aEmpenhos)
         Else
            cAliasSD4 := GetNextAlias()
            //Somente envia os componentes se for operação de inclusão ou alteração.

            //Faz o select para trazer os componentes ordenados pela sequencia da estrutura.
            //cQuery := " SELECT CAST(SD4.D4_TRT AS INT) TRT, "
            cQuery := " SELECT SD4.D4_TRT, "
            cQuery +=        " SD4.R_E_C_N_O_ RECSD4, "
            cQuery +=        " SD4.D4_COD, "
            cQuery +=        " SD4.D4_LOCAL, "
            cQuery +=        " SD4.D4_QUANT, "

            If SD4->(FieldPos("D4_ROTEIRO")) > 0
               cQuery +=     " SD4.D4_OPERAC, "
               cQuery +=     " SD4.D4_ROTEIRO, "
            EndIf

            cQuery +=        " SD4.D4_DATA, "
            cQuery +=        " SD4.D4_DTVALID, "
            cQuery +=        " SD4.D4_NUMLOTE, "
            cQuery +=        " SD4.D4_LOTECTL "
            cQuery +=   " FROM " + RetSqlName("SD4") + " SD4 "
            cQuery +=  " WHERE SD4.D4_FILIAL  = '" + xFilial("SD4") + "' "
            cQuery +=    " AND SD4.D_E_L_E_T_ = ' ' "
            cQuery +=    " AND SD4.D4_OP      = '" + AllTrim(&(cPont+'->(C2_NUM+C2_ITEM+C2_SEQUEN)')) + "' "
            cQuery +=  " ORDER BY 1 " //Ordenado pela sequencia da estrutura, para o cliente Inapel.

            cQuery := ChangeQuery(cQuery)

            dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD4,.T.,.T.)
            While !(cAliasSD4)->(Eof())
               /*
               aAdd(aEmpen,{(cAliasSD4)->(TRT),; //Seq. estrutura
                            (cAliasSD4)->(D4_COD),; //Código do empenho
                            (cAliasSD4)->(D4_LOCAL),; //Local de estoque
                            (cAliasSD4)->(D4_QUANT),; //Quantidade
                            (cAliasSD4)->(RECSD4),; //Recno
                            (cAliasSD4)->(D4_DATA); //Data empenho
                            })
               */

               aAdd(aEmpen,{(cAliasSD4)->(D4_TRT)  ,; //Seq. estrutura
                            (cAliasSD4)->(D4_COD)  ,; //Código do empenho
                            (cAliasSD4)->(D4_LOCAL),; //Local de estoque
                            (cAliasSD4)->(D4_QUANT),; //Quantidade
                            (cAliasSD4)->(RECSD4)  ,; //Recno
                            (cAliasSD4)->(D4_DATA)  ; //Data empenho
                            })

               If SD4->(FieldPos("D4_ROTEIRO")) > 0
                  cRoteiro  := (cAliasSD4)->(D4_ROTEIRO)
                  cOperacao := (cAliasSD4)->(D4_OPERAC)  
                  
                  //Se operação em branco, mandar a última operação
                  If Empty(cOperacao)
                     If !Empty(cFiltroG2)
                        cAliasOper := GetNextAlias()
                        cQuery := " SELECT SG2.G2_OPERAC "
                        cQuery +=   " FROM " + RetSqlName("SG2") + " SG2 "
                        cQuery +=  " WHERE SG2.G2_FILIAL  = '" + xFilial("SG2") + "' "
                        cQuery +=    " AND SG2.D_E_L_E_T_ = ' ' "
                        cQuery +=    " AND SG2.G2_PRODUTO = '" + &(cPont+'->(C2_PRODUTO)') + "' "
                        cQuery +=    " AND SG2.G2_CODIGO  = '" + &(cPont+'->(C2_ROTEIRO)') + "' "
                        cQuery +=    " AND (" + cFiltroG2 + ") "
                        cQuery += " ORDER BY SG2.G2_OPERAC DESC "
                        cQuery := ChangeQuery(cQuery)
                        dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasOper,.T.,.T.)
                        If (cAliasOper)->(!Eof())
                           cOperacao := (cAliasOper)->(G2_OPERAC)
                        EndIf
                        (cAliasOper)->(dbCloseArea())
                     Else
                        SG2->(dbSeek(xFilial('SG2')+&(cPont+'->C2_PRODUTO')+&(cPont+'->C2_ROTEIRO')))
                        If !SG2->(dbSeek(xFilial("SG2")+&(cPont+'->C2_PRODUTO')+&(cPont+'->C2_ROTEIRO')+Replicate("z",TamSX3("G2_OPERAC")[1]),.T.))
                           SG2->(dbSkip(-1))
                        EndIf
                        cOperacao := SG2->G2_OPERAC
                     EndIf
                  Endif              	
              Else
                 cFiltroG2 := ""
                 If SOE->(FieldPos("OE_VAR2")) > 0
                    dbSelectArea("SOE")
                    SOE->(dbSetOrder(1))
                    If SOE->(dbSeek(xFilial("SOE")+"SC2"))
                       //Se está parametrizado para considerar o filtro das operações nas ordens, busca o filtro da tabela SG2
                       //para filtrar as tabelas SH8, SHY e SG2.
                       If AllTrim(SOE->OE_VAR2) == "1"
                          SOE->(dbSeek(xFilial("SOE")+"SG2"))
                          cFiltroG2 := StrTran(SOE->OE_FILTRO,'"',"'")
                       EndIf
                    EndIf
                 EndIf
                 
                 // Se não existe D4_ROTEIRO, verificar SGF
                 // Se não achar relação na SGF, enviar última operação do roteiro 	               					
                 SGF->(dbSetOrder(2))
                 SHY->(dbSetOrder(1))
                 If SHY->(dbSeek(xFilial("SHY")+&(cPont+"->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD)")))
                    If !SHY->(dbSeek(xFilial("SHY")+SHY->(HY_OP+HY_ROTEIRO)+Replicate("z",TamSX3("G2_OPERAC")[1]),.T.))
                       SHY->(dbSkip(-1))
                    EndIf
	
                    cRoteiro := SHY->HY_ROTEIRO
                    If SGF->(dbSeek(xFilial("SGF")+&(cPont+"->C2_PRODUTO")+SHY->HY_ROTEIRO+(cAliasSD4)->D4_COD))
                       cOperacao := SGF->GF_OPERAC
                    Else
                       If !Empty(cFiltroG2)
                          cAliasOper := GetNextAlias()
                          cQuery := " SELECT SHY.HY_OPERAC "
                          cQuery +=   " FROM " + RetSqlName("SHY") + " SHY "
                          cQuery +=  " WHERE SHY.HY_FILIAL  = '" + xFilial("SHY") + "' "
                          cQuery +=    " AND SHY.D_E_L_E_T_ = ' ' "
                          cQuery +=    " AND SHY.HY_OP      = '" + &(cPont+"->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD)") + "' "
                          cQuery += " AND SHY.HY_OPERAC IN ( SELECT SG2.G2_OPERAC "
                          cQuery +=                          " FROM " + RetSqlName("SG2") + " SG2 "
                          cQuery +=                         " WHERE SG2.G2_FILIAL  = '" + xFilial("SG2") + "' "
                          cQuery +=                           " AND SG2.G2_CODIGO  = '" + &(cPont+'->C2_ROTEIRO') + "' "
                          cQuery +=                           " AND SG2.G2_PRODUTO = '" + &(cPont+'->C2_PRODUTO') + "' "
                          cQuery +=                           " AND SG2.D_E_L_E_T_ = ' ' "
                          cQuery +=                           " AND (" + cFiltroG2 + ") )"
                          cQuery += " ORDER BY SHY.HY_OPERAC DESC "
                          
                          cQuery := ChangeQuery(cQuery)
                          dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasOper,.T.,.T.)
                          
                          If (cAliasOper)->(!Eof())
                             cOperacao := (cAliasOper)->(HY_OPERAC)
                          EndIf
                          (cAliasOper)->(dbCloseArea())
                       Else
                          cOperacao := SHY->HY_OPERAC
                       EndIf
                    EndIf
                 Else
                    SG2->(dbSeek(xFilial('SG2')+&(cPont+'->C2_PRODUTO')+&(cPont+'->C2_ROTEIRO')))
                    If !SG2->(dbSeek(xFilial("SG2")+&(cPont+'->C2_PRODUTO')+&(cPont+'->C2_ROTEIRO')+Replicate("z",TamSX3("G2_OPERAC")[1]),.T.))
                       SG2->(dbSkip(-1))
                    EndIf
                    cRoteiro := &(cPont+'->C2_ROTEIRO')
                    If SGF->(dbSeek(xFilial("SGF")+&(cPont+"->C2_PRODUTO")+cRoteiro+(cAliasSD4)->D4_COD))
                       cOperacao := SGF->GF_OPERAC
                    Else
                       If !Empty(cFiltroG2)
                          cAliasOper := GetNextAlias()
                          cQuery := " SELECT SG2.G2_OPERAC "
                          cQuery +=   " FROM " + RetSqlName("SG2") + " SG2 "
                          cQuery +=  " WHERE SG2.G2_FILIAL  = '" + xFilial("SG2") + "' "
                          cQuery +=    " AND SG2.D_E_L_E_T_ = ' ' "
                          cQuery +=    " AND SG2.G2_PRODUTO = '" + &(cPont+'->(C2_PRODUTO)') + "' "
                          cQuery +=    " AND SG2.G2_CODIGO  = '" + &(cPont+'->(C2_ROTEIRO)') + "' "
                          cQuery +=    " AND (" + cFiltroG2 + ") "
                          cQuery += " ORDER BY SG2.G2_OPERAC DESC "
                          cQuery := ChangeQuery(cQuery)
                          dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasOper,.T.,.T.)
                          If (cAliasOper)->(!Eof())
                             cOperacao := (cAliasOper)->(G2_OPERAC)
                          EndIf
                          (cAliasOper)->(dbCloseArea())
                       Else
                          cOperacao := SG2->G2_OPERAC
                       EndIf
                    EndIf
                 Endif
              EndIf
              If Empty(cRoteiro)
                 cRoteiro := &(cPont+'->(C2_ROTEIRO)')
              EndIf
              aAdd(aEmpen[Len(aEmpen)],cRoteiro) //Código Roteiro
              aAdd(aEmpen[Len(aEmpen)],cOperacao) //Código Operação
               
              aAdd(aEmpen[Len(aEmpen)],(cAliasSD4)->(D4_LOTECTL)) //Código do Lote
              aAdd(aEmpen[Len(aEmpen)],(cAliasSD4)->(D4_NUMLOTE)) //Código do Sub-Lote
              aAdd(aEmpen[Len(aEmpen)],(cAliasSD4)->(D4_DTVALID)) //Validade

              (cAliasSD4)->(dbSkip())
            End
            (cAliasSD4)->(dbCloseArea())
         EndIf
         SB1->(dbSetOrder(1))
         SDC->(dbSetOrder(2))
         For nI := 1 To Len(aEmpen)
            SB1->(dbSeek(xFilial("SB1")+aEmpen[nI,D4COD]))
            cXmlRet +=       '<MaterialOrder>' //
            cXmlRet +=          '<ProductionOrderNumber>'+ AllTrim(&(cPont+'->(C2_NUM+C2_ITEM+C2_SEQUEN)')) +'</ProductionOrderNumber>' //Número Ordem Produção
            cXmlRet +=          '<MaterialID>'+ cValToChar(aEmpen[nI,D4RECNO]) +'</MaterialID>' //ID Reserva
            cXmlRet +=          '<MaterialCode>'+ AllTrim(aEmpen[nI,D4COD]) +'</MaterialCode>' //Código Item Reserva
            cXmlRet +=          '<MaterialDescription>'+ AllTrim(_NoTags(Posicione("SB1",1,xFilial("SB1")+aEmpen[nI,D4COD],"B1_DESC")))+'</MaterialDescription>' //Descrição Item
            cXmlRet +=          '<ListOfMaterialGrids />' //Grades, não utilizado no Protheus
            cXmlRet +=          '<FatherItemCode />' //Código Item Pai
            cXmlRet +=          '<FatherItemDescription />' //Descrição Item Pai
            cXmlRet +=          '<ListOfFatherGrids />' //Grades, não utilizado no Protheus
            cXmlRet +=          '<ReferenceCode />' //Código Referência
            cXmlRet +=          '<OrderReferenceNumber />' //Número Ordem Referência
            cXmlRet +=          '<ScriptCode>'+ AllTrim(aEmpen[nI,D4ROTEIRO]) +'</ScriptCode>' //Código Roteiro
            cXmlRet +=          '<ActivityID />' //ID Operação
            cXmlRet +=          '<ActivityCode>'+ AllTrim(aEmpen[nI,D4OPERAC]) +'</ActivityCode>' //Código Operação
            cXmlRet +=          '<LocationCode />' //Código Localização
            cXmlRet +=          '<WarehouseCode>'+ AllTrim(aEmpen[nI,D4LOCAL]) +'</WarehouseCode>' //Código Depósito
            cXmlRet +=          '<LotCode>'+ AllTrim(aEmpen[nI,D4LOTECTL]) +'</LotCode>' //Código Lote/Série
            cXmlRet +=          '<StatusType />' //Estado
            cXmlRet +=          '<UnitOfMeasureCode />' //Unidade Medida
            cXmlRet +=          '<MaterialListCode />' //Código Lista Componentes
            cXmlRet +=          '<MaterialDate>'+ AllTrim(aEmpen[nI,D4DATA]) +'</MaterialDate>' //Data Reserva
            cXmlRet +=          '<MaterialQuantity>'+ cValToChar(aEmpen[nI,D4QUANT]) +'</MaterialQuantity>' //Quantidade Reserva
            cXmlRet +=          '<PertMaterialNumber>'+ AllTrim(aEmpen[nI,D4TRT]) +'</PertMaterialNumber>' //Sequência Reserva
            cXmlRet +=          '<ReportQuantity />' //Quantidade Atendida
            cXmlRet +=          '<RequestType>'+Iif(SB1->(B1_APROPRI)=="D","1",Iif(SB1->(B1_APROPRI)=="I","2"," "))+'</RequestType>'
            lGera := .T.
            If Rastro(aEmpen[nI,D4COD]) .And. Empty(aEmpen[nI,D4LOTECTL]) .And. Empty(aEmpen[nI,D4NUMLOTE])
               lGera := .F.
            EndIf
            If lGera
               cSeek := xFilial("SDC")+PadR(aEmpen[nI,D4COD],TamSX3("DC_PRODUTO")[1])+;
                                       PadR(aEmpen[nI,D4LOCAL],TamSX3("DC_LOCAL")[1])+;
                                       PadR(&(cPont+'->(C2_NUM+C2_ITEM+C2_SEQUEN)'),TamSX3("DC_OP")[1])+;
                                       PadR(aEmpen[nI,D4TRT],TamSX3("DC_TRT")[1])+;
                                       PadR(aEmpen[nI,D4LOTECTL],TamSX3("DC_LOTECTL")[1])+;
                                       PadR(aEmpen[nI,D4NUMLOTE],TamSX3("DC_NUMLOTE")[1])
               If SDC->(dbSeek(cSeek))
                  cXmlRet +=       '<ListOfAllocatedMaterial>'
                  While SDC->(!Eof()) .And. ;
                        SDC->(DC_FILIAL+DC_PRODUTO+DC_LOCAL+DC_OP+DC_TRT+DC_LOTECTL+DC_NUMLOTE) == cSeek
                     cXmlRet +=       '<AllocatedMaterial>'
                     cXmlRet +=          '<WarehouseCode>'+ AllTrim(SDC->DC_LOCAL) +'</WarehouseCode>'
                     cXmlRet +=          '<LotCode>'+ AllTrim(SDC->DC_LOTECTL) +'</LotCode>'
                     cXmlRet +=          '<LocationCode>'+ AllTrim(SDC->DC_LOCALIZ) +'</LocationCode>'
                     cXmlRet +=          '<ActivityCode>'+ AllTrim(aEmpen[nI,D4OPERAC]) +'</ActivityCode>'
                     cXmlRet +=          '<ScriptCode>'+ AllTrim(aEmpen[nI,D4ROTEIRO]) +'</ScriptCode>'
                     cXmlRet +=          '<AllocationQuantity>'+ cValToChar(SDC->DC_QUANT) +'</AllocationQuantity>'
                     cXmlRet +=          '<AllocationType>3</AllocationType>'
                     cXmlRet +=          '<SubLoteCode>'+ AllTrim(SDC->DC_NUMLOTE) +'</SubLoteCode>'
                     cXmlRet +=          '<NumberSeries>'+ AllTrim(SDC->DC_NUMSERI) +'</NumberSeries>'
                     cXmlRet +=          '<LotDueDate>'+ AllTrim(aEmpen[nI,D4DTVALID]) +'</LotDueDate>'
                     cXmlRet +=       '</AllocatedMaterial>'   
                     SDC->(dbSkip())
                  End
                  cXmlRet +=       '</ListOfAllocatedMaterial>'
               Else
                  If !Localiza(aEmpen[nI,D4COD])
                     cXmlRet +=    '<ListOfAllocatedMaterial>'
                     cXmlRet +=       '<AllocatedMaterial>'
                     cXmlRet +=          '<WarehouseCode>'+ AllTrim(aEmpen[nI,D4LOCAL]) +'</WarehouseCode>'
                     cXmlRet +=          '<LotCode>'+ AllTrim(aEmpen[nI,D4LOTECTL]) +'</LotCode>'
                     cXmlRet +=          '<LocationCode />'
                     cXmlRet +=          '<ActivityCode>'+ AllTrim(aEmpen[nI,D4OPERAC]) +'</ActivityCode>'
                     cXmlRet +=          '<ScriptCode>'+ AllTrim(aEmpen[nI,D4ROTEIRO]) +'</ScriptCode>'
                     cXmlRet +=          '<AllocationQuantity>'+ cValToChar(aEmpen[nI,D4QUANT]) +'</AllocationQuantity>'
                     cXmlRet +=          '<AllocationType>3</AllocationType>'
                     cXmlRet +=          '<SubLoteCode>'+ AllTrim(aEmpen[nI,D4NUMLOTE]) +'</SubLoteCode>'
                     cXmlRet +=          '<NumberSeries />'
                     cXmlRet +=          '<LotDueDate>'+ AllTrim(aEmpen[nI,D4DTVALID]) +'</LotDueDate>'
                     cXmlRet +=       '</AllocatedMaterial>'
                     cXmlRet +=    '</ListOfAllocatedMaterial>'
                  EndIf
               EndIf
            EndIf
            cXmlRet +=       '</MaterialOrder>'
         Next nI
      EndIf
      cXmlRet +=    '</ListOfMaterialOrders>'
      //##################
      //FIM COMPONENTES
      //##################
      
      
      //Splits da ordem de produção
      If nIntSFC == 1
         dbSelectArea("CYY")
         CYY->(dbSetOrder(1))
         dbSelectArea("CY9")
         CY9->(dbSetOrder(1))
         If CYY->(dbSeek(xFilial("CYY")+&(cPont+'->(C2_NUM+C2_ITEM+C2_SEQUEN)')))
            cXmlRet += '<ListOfQuotaActivity>' //Splits
            While CYY->(!Eof()) .And. ;
                  AllTrim(CYY->(CYY_FILIAL+CYY_NRORPO)) == AllTrim(xFilial("CYY")+&(cPont+'->(C2_NUM+C2_ITEM+C2_SEQUEN)'))
               CY9->(dbSeek(xFilial("CY9")+CYY->(CYY_NRORPO+CYY_IDAT)))
               cXmlRet += '<QuotaActivity>'
               cXmlRet +=    '<ProductionOrderNumber>'+ AllTrim(CY9->CY9_NRORPO) +'</ProductionOrderNumber>'
               cXmlRet +=    '<ControlType></ControlType>'
               cXmlRet +=    '<ActivityID>'+ AllTrim(CY9->CY9_CDAT) +'</ActivityID>'
               cXmlRet +=    '<ItemCode>'+ AllTrim(CYY->CYY_CDAC) +'</ItemCode>'
               cXmlRet +=    '<ItemDescription>'+ AllTrim(_NoTags(Posicione("SB1",1,xFilial("SB1")+CYY->CYY_CDAC,"B1_DESC"))) +'</ItemDescription>'
               cXmlRet +=    '<StartActivityDateTime>'+getDateTime(CYY->CYY_DTBGAT,CYY->CYY_HRBGAT)+'</StartActivityDateTime>'
               cXmlRet +=    '<EndActivityDateTime>'+getDateTime(CYY->CYY_DTEDAT,CYY->CYY_HREDAT)+'</EndActivityDateTime>'
               cXmlRet +=    '<ApprovedQuantity>'+cValToChar(CYY->CYY_QTATAP)+'</ApprovedQuantity>'
               cXmlRet +=    '<ScrapQuantity>'+cValToChar(CYY->CYY_QTATRF)+'</ScrapQuantity>'
               cXmlRet +=    '<MachineCode>'+ AllTrim(CYY->CYY_CDMQ) +'</MachineCode>'
               cXmlRet +=    '<MachineDescription>'+ AllTrim(_NoTags(POSICIONE("CYB",1,XFILIAL("CYB")+CYY->CYY_CDMQ,"CYB_DSMQ")))+'</MachineDescription>'
               cXmlRet +=    '<ActivityQuantity>'+ cValToChar(CYY->CYY_QTAT)+'</ActivityQuantity>'
               cXmlRet +=    '<StandardSetup>'+ cValToChar(CYY->CYY_QTPASU)+'</StandardSetup>'
               cXmlRet +=    '<StandardActivity>'+ cValToChar(CYY->CYY_QTPAAT)+'</StandardActivity>'
               cXmlRet +=    '<StandardPostprocessing>'+ cValToChar(CYY->CYY_QTPAPP)+'</StandardPostprocessing>'
               cXmlRet +=    '<StandardMachine>'+ cValToChar(CYY->CYY_QTPAMQ)+'</StandardMachine>'
               cXmlRet +=    '<StandardOperator>'+ cValToChar(CYY->CYY_QTPAOE)+'</StandardOperator>'
               cXmlRet +=    '<UsedCapacity>'+ cValToChar(CYY->CYY_QTVMAT)+'</UsedCapacity>'
               cXmlRet +=    '<ActivityTimeQuantity>'+ AllTrim(CYY->CYY_HRDI)+'</ActivityTimeQuantity>'
               cXmlRet +=    '<ReportQuantity>'+ cValToChar(CYY->CYY_QTATRP)+'</ReportQuantity>'
               cXmlRet +=    '<ReworkQuantity>'+ cValToChar(CYY->CYY_QTATRT)+'</ReworkQuantity>'
               cXmlRet +=    '<StartSetupDateTime>'+ getDateTime(CYY->CYY_DTBGSU,CYY->CYY_HRBGSU)+'</StartSetupDateTime>'
               cXmlRet +=    '<EndSetupDateTime>'+ getDateTime(CYY->CYY_DTEDSU,CYY->CYY_HREDSU)+'</EndSetupDateTime>'
               cXmlRet +=    '<TimeSetup>'+ cValToChar(CY9->CY9_QTTESU)+'</TimeSetup>'
               cXmlRet +=    '<TimeMachine>'+ cValToChar(CY9->CY9_QTTEMQ)+'</TimeMachine>'
               cXmlRet +=    '<TimeOperator>'+ cValToChar(CY9->CY9_QTTERC)+'</TimeOperator>'
               cXmlRet +=    '<TimePostprocessing>'+ cValToChar(CY9->CY9_QTTEPP)+'</TimePostprocessing>'
               cXmlRet +=    '<QuotaActivityID>'+ AllTrim(CYY->CYY_IDATQO)+'</QuotaActivityID>'
               cXmlRet +=    '<WorkCenterCode>'+ AllTrim(CY9->CY9_CDCETR)+'</WorkCenterCode>'
               cXmlRet +=    '<ReportedSplit>'+ Iif(CYY->CYY_LGQORP,"TRUE","FALSE")+'</ReportedSplit>'
               cXmlRet +=    '<StatusActivityType>'+ AllTrim(CYY->CYY_TPSTAT) +'</StatusActivityType>'
               cXmlRet +=    '<ListOfQuotaActivityTools>'
               cXmlRet +=       '<QuotaActivityTool>'
               cXmlRet +=          '<ToolCode>'+ AllTrim(CYY->CYY_CDFE)+'</ToolCode>'
               cXmlRet +=          '<ToolQuantity>'+ cValToChar(CYY->CYY_QTFE)+'</ToolQuantity>'
               cXmlRet +=       '</QuotaActivityTool>'
               cXmlRet +=    '</ListOfQuotaActivityTools>'	
               cXmlRet += '</QuotaActivity>'
               CYY->(dbSkip())
            End
            cXmlRet += '</ListOfQuotaActivity>'
         Else
            cXmlRet += '<ListOfQuotaActivity />' //Splits
         EndIf
      Else
         cXmlRet += '<ListOfQuotaActivity />' //Splits
      EndIf
      cXmlRet +=    '<ListOfRequestOrders />'
      cXmlRet += '</BusinessContent>'

      If lIntegPPI
         completXml(@cXMLRet)
      EndIf

   EndIf

   If !lIntegPPI
      IIf(lLog, AdpLogEAI(5, "MATI650", cXMLRet, lRet), ConOut(STR0004))
   EndIf
   RestArea(aAreaAnt)
Return {lRet, cXmlRet}

//-------------------------------------------------------------------
/*/{Protheus.doc} IntOPExt
Monta o InternalID da Ordem de produção de acordo com o código passado
no parâmetro.

@param   cEmpresa   Código da empresa (Default cEmpAnt)
@param   cFil       Código da Filial (Default cFilAnt)
@param   cNumOp     Código da ordem de produção (C2_NUM+C2_ITEM+C2_SEQ)
@param   cVersao    Versão da mensagem única (Default 2.000)

@author  Lucas Konrad França
@version P12
@since   02/09/2015
@return  aResult Array contendo no primeiro parâmetro uma variável
         lógica indicando se o registro foi encontrado.
         No segundo parâmetro uma variável string com o InternalID
         montado.

@sample  IntOPExt(,,'01') irá retornar {.T.,'01|01|01'}
/*/
//-------------------------------------------------------------------
Function IntOPExt(cEmpresa, cFil, cNumOP, cVersao)
   Local aResult    := {}
   Default cEmpresa := cEmpAnt
   Default cFil     := xFilial('SC2')
   Default cVersao  := '2.000'

   If cVersao == '2.000'
      aAdd(aResult, .T.)
      aAdd(aResult, AllTrim(cEmpresa) + '|' + AllTrim(cFil) + '|' + AllTrim(cNumOP))
   Else
      aAdd(aResult, .F.)
      aAdd(aResult, STR0005 + Chr(10) + STR0006) // "Versão da ordem de produção não suportada." "As versões suportadas são: 2.000"
   EndIf
Return aResult

// --------------------------------------------------------------------------------------
/*/{Protheus.doc} getStatusT
Retorna o StatusType da OP

@author  Lucas Konrad França
@version P11
@since   04/09/2015
@return  cStatus -> Status da ordem
/*/
// --------------------------------------------------------------------------------------
Static Function getStatusT()
   Local cStatus    := ""
   Local cQuery     := ""
   Local cAliasTemp := ""
   Local dEmissao   := ddatabase
   Local nRegSD3    := 0
   Local nRegSH6    := 0

   If &(cPont+'->C2_TPOP') == "P"
      cStatus := "1" //Prevista/Não Iniciada
   Else
      cAliasTemp:= "SD3TMP"
      cQuery     := "  SELECT COUNT(*) AS RegSD3, MAX(D3_EMISSAO) AS EMISSAO "
      cQuery     += "   FROM " + RetSqlName('SD3')
      cQuery     += "   WHERE D3_FILIAL   = '" + xFilial('SD3')+ "'"
      cQuery     += "     AND D3_OP       = '" + &(cPont+'->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD)') + "'"
      cQuery     += "     AND D3_ESTORNO <> 'S' "
      cQuery     += "     AND D_E_L_E_T_  = ' '"
      cQuery    += "       GROUP BY D3_EMISSAO "
      cQuery    := ChangeQuery(cQuery)
      dbUseArea (.T., "TOPCONN", TCGENQRY(,,cQuery), cAliasTemp, .F., .T.)

      If !SD3TMP->(Eof())
         dEmissao := STOD(SD3TMP->EMISSAO)
         nRegSD3 := SD3TMP->RegSD3
      EndIf
      (cAliasTemp)->(dbCloseArea())
      cAliasTemp:= "SH6TMP"
      cQuery     := "  SELECT COUNT(*) AS RegSH6 "
      cQuery     += "   FROM " + RetSqlName('SH6')
      cQuery     += "   WHERE H6_FILIAL   = '" + xFilial('SH6')+ "'"
      cQuery     += "     AND H6_OP       = '" + &(cPont+'->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD)') + "'"
      cQuery     += "     AND D_E_L_E_T_  = ' '"
      cQuery    := ChangeQuery(cQuery)
      dbUseArea ( .T., "TOPCONN", TCGENQRY(,,cQuery), cAliasTemp, .F., .T.)

      If !SH6TMP->(Eof())
         nRegSH6 := SH6TMP->RegSH6
      EndIf
      (cAliasTemp)->(dbCloseArea())

      If &(cPont+'->C2_TPOP') == "F" .And. Empty(&(cPont+'->C2_DATRF')) .And. (nRegSD3 < 1 .And. nRegSH6 < 1) .And. (Max(dDataBase - &(cPont+'->C2_DATPRI'),0) < If(&(cPont+'->C2_DIASOCI')==0,1,&(cPont+'->C2_DIASOCI'))) //Em aberto
         cStatus := "1" //Em aberto/Não iniciada
      Else
         If &(cPont+'->C2_TPOP') == "F" .And. Empty(&(cPont+'->C2_DATRF')) .And. (nRegSD3 > 0 .Or. nRegSH6 > 0) .And. (Max((ddatabase - dEmissao),0) > If(&(cPont+'->C2_DIASOCI') >= 0,-1,&(cPont+'->C2_DIASOCI'))) //Iniciada
            cStatus := "6" //Iniciada
         Else
            If &(cPont+'->C2_TPOP') == "F" .And. Empty(&(cPont+'->C2_DATRF')) .And. (Max((ddatabase - dEmissao),0) > &(cPont+'->C2_DIASOCI') .Or. Max((ddatabase - &(cPont+'->C2_DATPRI')),0) > &(cPont+'->C2_DIASOCI'))   //Ociosa
               cStatus := "9" //Suspensa/Ociosa
            Else
               If &(cPont+'->C2_TPOP') == "F" .And. !Empty(&(cPont+'->C2_DATRF')) .And. &(cPont+'->(C2_QUJE < C2_QUANT)')  /*Enc.Parcialmente*/ .Or. ;
                  &(cPont+'->C2_TPOP') == "F" .And. !Empty(&(cPont+'->C2_DATRF')) .And. &(cPont+'->(C2_QUJE >= C2_QUANT)') //Enc.Totalmente
                  cStatus := "7" //Finalizada
               Else
                  cStatus := "1"
               EndIf
            EndIf
         EndIf
      EndIf
   EndIf

Return cStatus

//-------------------------------------------------------------------
/*/{Protheus.doc} getClient
Monta o InternalID da Ordem de produção de acordo com o código passado
no parâmetro.

@param   cPedido   Código do pedido da Ordem de produção

@author  Lucas Konrad França
@version P12
@since   03/09/2015
@return  cNome - Nome do cliente (A1_NOME)

@sample  getClient('123456') irá retornar 'TOTVS'
/*/
//-------------------------------------------------------------------
Static Function getClient(cPedido)
   Local cNome := ""
   Local aArea := GetArea()

   If !Empty(cPedido)
      dbSelectArea("SC5")
      SC5->(dbSetOrder(1))
      If SC5->(dbSeek(xFilial("SC5")+cPedido))
         dbSelectArea("SA1")
         SA1->(dbSetOrder(1))
         If SA1->(dbSeek(xFilial("SA1")+SC5->(C5_CLIENTE+C5_LOJACLI)))
            cNome := AllTrim(SA1->A1_NOME)
         EndIf
      EndIf
   EndIf
   RestArea(aArea)
Return cNome

// --------------------------------------------------------------------------------------
/*/{Protheus.doc} getCTrab
Busca a descrição do Centro de trabalho

@param   cCTrab código do centro de trabalho

@author  Lucas Konrad França
@version P12
@since   17/08/2015
@return  cResult Variavel com o valor obtido
/*/
// --------------------------------------------------------------------------------------
Static Function getCTrab(cCTrab)
   Local cResult  := ""
   Local aAreaAnt := GetArea()

   dbSelectArea("SHB")
   SHB->(dbSetOrder(1))

   If !Empty(cCTrab) .And. SHB->(dbSeek(xFilial("SHB") + cCTrab))
      cResult := AllTrim(SHB->HB_NOME)
   EndIf

   RestArea(aAreaAnt)
Return cResult

//-------------------------------------------------------------------
/*/{Protheus.doc} getTimeG2()
Calcula o tempo de máquina utilizando a SG2.

@param   nQuantOP - Quantidade da ordem de produção

@author  Lucas Konrad França
@version P12
@since   04/09/2015
@return  nTemp - Tempo de máquina calculado
/*/
//-------------------------------------------------------------------
Static Function getTimeG2(nQuantOP)
   Local nTemp      := 0
   Local nQuantAloc := 0

   If SG2->G2_TPOPER $ " 1"
      nTemp := Round(nQuantOP * ( IIf( SG2->G2_TEMPAD == 0, 1, SG2->G2_TEMPAD) / IIf( SG2->G2_LOTEPAD == 0, 1, SG2->G2_LOTEPAD ) ),5)
      dbSelectArea("SH1")
      dbSeek(xFilial("SH1")+SG2->G2_RECURSO)
      If Found() .And. SH1->H1_MAOOBRA # 0
         nTemp := Round( nTemp / SH1->H1_MAOOBRA,5)
      EndIf
   ElseIf SG2->G2_TPOPER == "4"
      nQuantAloc := nQuantOP % IIf(SG2->G2_LOTEPAD == 0, 1, SG2->G2_LOTEPAD)
      nQuantAloc := Int(nQuantOP) + If(nQuantAloc>0,IIf(SG2->G2_LOTEPAD == 0, 1, SG2->G2_LOTEPAD)-nQuantAloc,0)
      nTemp := Round(nQuantAloc * ( IIf( SG2->G2_TEMPAD == 0, 1, SG2->G2_TEMPAD) / IIf( SG2->G2_LOTEPAD == 0, 1, SG2->G2_LOTEPAD ) ),5)
      dbSelectArea("SH1")
      dbSeek(xFilial("SH1")+SG2->G2_RECURSO)
      If Found() .And. SH1->H1_MAOOBRA # 0
         nTemp :=Round( nTemp / SH1->H1_MAOOBRA,5)
      EndIf
   ElseIf SG2->G2_TPOPER == "2" .Or. SG2->G2_TPOPER == "3"
      nTemp := IIf( SG2->G2_TEMPAD == 0 , 1 , SG2->G2_TEMPAD )
   EndIf

Return nTemp

//-------------------------------------------------------------------
/*/{Protheus.doc} gUnitTime()
Retorna a unidade de tempo.

@author  Lucas Konrad França
@version P12
@since   04/09/2015
@return  cUnidade - Unidade de tempo. (1->Horas; 2->Minutos; 3->Segundos; 4->Dias)
/*/
//-------------------------------------------------------------------
Static Function gUnitTime()
   Local cUnidade := "1"
Return cUnidade

//-------------------------------------------------------------------
/*/{Protheus.doc} completXml()
Adiciona o cabeçalho da mensagem quando utilizado integração com o PPI.

@param   cXML  - XML gerado pelo adapter. Parâmetro recebido por referência.

@author  Lucas Konrad França
@version P12
@since   13/08/2015
@return  Nil
/*/
//-------------------------------------------------------------------
Static Function completXml(cXML)
   Local cCabec     := ""
   Local cCloseTags := ""
   Local cGenerated := ""

   cGenerated := getDateTime(Date(), Time()) // SubStr(DTOS(Date()), 1, 4) + '-' + SubStr(DTOS(Date()), 5, 2) + '-' + SubStr(DTOS(Date()), 7, 2) + 'T' + Time()

   cCabec := '<?xml version="1.0" encoding="UTF-8" ?>'
   cCabec += '<TOTVSMessage xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="xmlschema/general/events/ProductionOrder_2_004.xsd">'
   cCabec +=     '<MessageInformation version="2.003">'
   cCabec +=         '<UUID>1</UUID>'
   cCabec +=         '<Type>BusinessMessage</Type>'
   cCabec +=         '<Transaction>ProductionOrder</Transaction>'
   cCabec +=         '<StandardVersion>1.0</StandardVersion>'
   cCabec +=         '<SourceApplication>SIGAPCP</SourceApplication>'
   cCabec +=         '<CompanyId>'+cEmpAnt+'</CompanyId>'
   cCabec +=         '<BranchId>'+cFilAnt+'</BranchId>'
   cCabec +=         '<UserId>'+__cUserId+'</UserId>'
   cCabec +=         '<Product name="'+FunName()+'" version="'+GetRPORelease()+'"/>'
   cCabec +=         '<GeneratedOn>' + cGenerated +'</GeneratedOn>'
   cCabec +=         '<ContextName>PROTHEUS</ContextName>'
   cCabec +=         '<DeliveryType>Sync</DeliveryType>'
   cCabec +=     '</MessageInformation>'
   cCabec +=     '<BusinessMessage>'

   cCloseTags := '</BusinessMessage>'
   cCloseTags += '</TOTVSMessage>'

   cXML := cCabec + cXML + cCloseTags

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} getDateTime()
Formata uma data e uma hora para o formato DateTime

@param   dDate  - Data que será transformada para String
@param   cHora  - Hora

@author  Lucas Konrad França
@version P12
@since   03/09/2015
@return  cDataHora
/*/
//-------------------------------------------------------------------
Static Function getDateTime(dDate, cHora)
   Local cDataHora := ""
   Local cDate     := ""
   
   If !Empty(dDate) .And. !Empty(cHora)
      If Empty(cHora)
         cHora := "00:00:00"
      EndIf
   
      cDate := DtoS(dDate)
   
      cDataHora := SubStr(cDate, 1, 4) + '-' + SubStr(cDate, 5, 2) + '-' + SubStr(cDate, 7, 2)
      If !Empty(cHora)
         cDataHora += 'T' + cHora
      EndIf
   EndIf
Return cDataHora