#INCLUDE "OGX018.CH"
#INCLUDE "protheus.CH"
#INCLUDE "fwmvcdef.CH"
#INCLUDE "DBINFO.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"
#DEFINE _CRLF CHR(13)+CHR(10)

/** {Protheus.doc} OGX016
Gera a previsão financeira do contrato de acordo com os critérios de condição de pagamento
@param:     oModel do Contrato
            oView  do Contrato
@return:    Nenhum retorno é esperado
@author:    Marcelo Ferrari
@since:     24/07/2017
@Uso:       OGC290 - Contrato de Venda
*/
FUNCTION OGX018(oMdGrid, nLine, cAction, cField, xValueNew, xValueOld)

	Local lRet 		:= .T.
	Local nIt		:= 0
	Local oModel	:= oMdGrid:GetModel()
	Local oModelNJR	:= oModel:GetModel("NJRUNICO")
	Local oModelN84	:= oModel:GetModel("N84UNICO")
	Local oModelNN7	:= oModel:GetModel("NN7UNICO")
	Local oModelNNY	:= oModel:GetModel("NNYUNICO")
	Local lAdd		:= .F.
	Local nIta		:= 0
	Local cConcVlr	:= ""
	Local lDel		:= .F.
	Local nLineAtu 	:= 1
	Local nTotal    := 0
	Local lCalcula  := .T.
	Local cTipo     := ""
	Local cTipoLn   := ""
	Local lErro     := .F.
	
	Private _aDados := Nil
	
	If oMdGrid:GetId() == "N84UNICO" .AND. cAction == "SETVALUE"	
	   If (cField == "N84_TIPVAL")
	      If xValueNew == "1"
	         oModelN84:SetValue("N84_PCT", 0 ) 
	      ElseIf xValueNew == "2"
	         oModelN84:SetValue("N84_QTDE", 0 )
	      EndIF 
	   EndIf
	
	
	EndIf
Return .T.
	
	
	/****** DESABILITADO PARA SER IMPLEMENTADO NA PROXIMA SPRINT
       //Lê todas as linhas e recria a previsão financeira
       //Várias alterações na linha podem impactar no resultado da previsão, portanto, sempre que a soma
       //do percentual chegar a 100% ou da quantidade chegar ao limite do contrato, será recalculada todas
       //as previsões financeiras, sendo gerados novos registros

       nTotal    := 0
       lCalcula  := .T.
       For nIt := 1 TO oModelN84:Length()

          //Guarda o tipo valor da linha corrente do For nIt que pode ser do xValueNew ou do GetValue
          cTipoLn := ""
          If (cField == "N84_TIPVAL") .AND. (nIt == nLine)
             cTipoLn := xValueNew
          Else
             cTipoLn := (oModelN84:GetValue("N84_TIPVAL", nIt))
          EndIf

          If Empty(cTipo)
             //Guarda o primeiro tipo encontrado para Tipo Valor
             cTipo := cTipoLn
          Else
             //Compara o tipo da linha corrente com o Tipo da primeira linha
             If cTipoLn != cTipo
                //MsgAlert("Tipo de valor incompatível entre a linha " + AllTrim(Str(nIt-1)) + " e " + AllTrim(str(nIt)) + _CRLF + ;
                //         "A previsão financeira não será recalculada." )
                MsgAlert(STR0001 + AllTrim(Str(nIt-1)) + STR0002 + AllTrim(str(nIt)) + _CRLF + STR0003)
                lCalcula := .F.  //Indica que existe uma inconsistência e não irá gerar a previsão financeira ainda
             EndIF
          EndIf

          If (oModelN84:GetValue("N84_TIPVAL", nIt)) = '1'  //Quantidade
             nTotal += (oModelN84:GetValue("N84_QTDE", nIt))
          Else
             nTotal += (oModelN84:GetValue("N84_PCT", nIt))
          EndIf
       Next nIt
        
       If cTipo = '1'  //Quantidade
	      //A soma deve ser igual ao total do contrato
	      lCalcula := nTotal == (oModel:GetValue("NJR_QTDINI"))
	   Else
	      lCalcula := nTotal == 100
	   EndIf
       
       //Caso as condições de calculo da previsão financeira sejam atendidas então remove todos os registros do
       //GRID NN7 
       If lCalcula
          IF ogx018dNN7(oModelNN7)
	          aContrato := {oModelNJR:GetValue("NJR_FILIAL"), ;   //1
	                        oModelNJR:GetValue("NJR_CODCTR"), ;
	                        oModelNJR:GetValue("NJR_QTDINI"), ;
	                        oModelNJR:GetValue("NJR_VLRBAS"), ;
	                        oModelNJR:GetValue("NJR_CODENT"), ;   //5
	                        oModelNJR:GetValue("NJR_LOJENT") }

	          
	          //Armazena os parâmetros da Condicao de Pagamento e
	          //Executa a função para gerar nova previsão financeira
	          aCondPag := {}
	          For nIt := 1 to oModelN84:Length()
	             aAdd(aCondPag, {oModelN84:GetValue("N84_FILIAL", nIt), ;   //1
	                             oModelN84:GetValue("N84_CODCTR", nIt), ;
	                             oModelN84:GetValue("N84_SEQUEN", nIt), ;
	                             oModelN84:GetValue("N84_NRDIAS", nIt), ;
	                             oModelN84:GetValue("N84_ANTPOS", nIt), ;  //5
	                             oModelN84:GetValue("N84_DTREFC", nIt), ;
	                             oModelN84:GetValue("N84_DTREFP", nIt), ;
	                             oModelN84:GetValue("N84_TIPVCT", nIt), ;
	                             oModelN84:GetValue("N84_TIPVAL", nIt), ;
	                             oModelN84:GetValue("N84_QTDE"  , nIt), ;  //10
	                             oModelN84:GetValue("N84_PCT"   , nIt), ;
	                             oModelN84:GetValue("N84_DIAMES", nIt)  })
	          Next nIt
	          
	          //Guarda os dados da cadência num array para poder gerar as prev. 
	          nIt := 0
	          aCadencia := {}
	          For nIt := 1 to oModelNNY:Length()
	             aAdd(aCadencia, {oModelNNY:GetValue("NNY_FILIAL", nIt ), ;  //1
                                  oModelNJR:GetValue("NJR_CODCTR")      , ;
                                  oModelNNY:GetValue("NNY_ITEM"  , nIt ), ;
                                  oModelNNY:GetValue("NNY_DATINI", nIt ), ;
                                  oModelNNY:GetValue("NNY_DATFIM", nIt ), ;  //5
                                  oModelNNY:GetValue("NNY_QTDINT", nIt ), ;
                                  oModelNNY:GetValue("NNY_ENTREG", nIt ), ;
                                  oModelNNY:GetValue("NNY_ENTORI", nIt ), ;
                                  oModelNNY:GetValue("NNY_LOJORI", nIt ), ;
                                  oModelNNY:GetValue("NNY_ENTDES", nIt ), ;  //10
                                  oModelNNY:GetValue("NNY_LOJDES", nIt ), ;
                                  oModelNNY:GetValue("NNY_TIPENT", nIt ), ;
                                  oModelNNY:GetValue("NNY_MESBOL", nIt ), ;
                                  oModelNNY:GetValue("NNY_DTLFIX", nIt ), ;
                                  oModelNNY:GetValue("NNY_DTLTKP", nIt ), ;  //15
                                  oModelNNY:GetValue("NNY_TKPQTD", nIt )  })


	          Next nIt 
	          
	          If Ogx018PrvF(aContrato, aCondPag, aCadencia, oModelNN7)
	             Return .T.
	          Else
	             Return .T.
	          EndIF
	          
	       Else
	          //Pode ter ocorrido um erro na exclusão dos dados da previsão financeira
	       EndIf

       EndIf
       
    EndIf

Return .T.
       ******************FIM DO BLOCO COMENTADO **********************
       ***************************************************************/


/*{Protheus.doc} Ogx018PrvF
Gerar a previsão financeira com base nos dados da condição de pagamento
@author Marcelo Ferrari
@since 30/08/2017
@version undefined
@param aContrato, aCondpag, aCadencia, oModelNN7
@Return Boolean
@type function
*/
Function Ogx018PrvF(aContrato, aCondPag, aCadencia, oModelNN7)
   //Gerar a previsão financeira com base nos dados da condição de pagamento
   Local lRet       := .T.
   Local cContrato  := aContrato[2]
   Local nIt        := 0
   Local nIt2       := 0
   Local aDtRefCtr  := Nil
   Local DtRefPrev  := Nil
   Local cOpcCtr    := ""
   Local cOpcPrv    := ""
   Local dDataBase  := Nil
   Local aDados     := Nil
   Local nItem      := 0
   
   Default oModelNN7 := Nil
   
   //Para cada item da cadência deve gerar as previsões financeiras
   
   For nIt := 1 to len(aCadencia)
      For nIt2 := 1 to len(aCondPag)	   
	      nItem := nItem + 1
	      //Encontra a data base para calcular o vencimento
	      aDtRefCtr := ogx018DtCtr(aCondPag[nIt2][6], cContrato, aCadencia[nIt])
	      If !Empty(aDtRefCtr[1])
	         //Calcula a data do vencimento a partir deste resultado
	         dDataBase := aDtRefCtr[1]
	      Else
	         IF aDtRefCtr[2]
	            //Permite digitar a data do vencimento
	            dDataBase := Nil
	         Else
	            //Busca data inicial por Dt.Ref.Prev.
	            DtRefPrev := ogx018DtPrv(aCondPag[nIt2][6], cContrato, aCadencia[nIt])
	            If !Empty(DtRefPrev)
	               dDataBase := aDtRefPrev
	            Else
	               dDataBase := Nil
	            EndIF
	         EndIf
	      EndIf
	      
	      If !Empty(dDataBAse)
	         //Com base na database e no campo N84_TPVCT encontrar o dia do vencimento
	         dDiaVcto := ogx018Vcto(dDataBase, aCondPag[nIt2][4], aCondPag[nIt2][12], aCondPag[nIt2][8] )
	      
		      //Com a data de vencimento calculada, agora calcular o valor da parcela
		      //Considerando as cadências e a condicao de pagamento, calcula a parcela
		      If aCondPag[nIt2][9] == "1"  //Quantidade
		         nPctQtdPag   := aCondPag[nIt2][10] / aContrato[3]
		         nQtdCadParc := aCadencia[nIt][6] * nPctQtdPag
		         
		      ElseIf aCondPag[nIt2][9] == "2"  //Percentual
		         nQtdCadParc := aCadencia[nIt][6] * aCondPag[nIt2][11]
	
		      EndIF
		      
		      nVlrParcela := nQtdCadParc * aContrato[4]
		      
		      // Gera a nova previsão financeira para cada parcela de cadência
		      ogx018AddF(cContrato, nItem, dDtVcto, nValor, aContrato[5], aContrato[6], oModelNN7)
		   Else
		      MsgAlert(STR0004)   //"Dados incompletos para geração da previsão financeira: 'Referencia do Contrato ou Dt.Ref.Prev' ")
		      Return .T.    //Permite gravar a alteração mas não gera a previsão financeira
		   EndIf

	   Next nIt2
   Next nIt

Return lRet


/*{Protheus.doc} ogx018dNN7
   Deleta os registros da NN7 
@author Marcelo Ferrari
@since 30/08/2017
@version undefined
@param oModelNN7, cContrato
@Return Boolean
@type function
*/
Function ogx018dNN7(oModelNN7, cContrato)
   Local lRet := .F.
   Local nIt  := 0
 
   Default oModelNN7 := Nil
   Default cContrato := Nil
   
   If !Empty(oModelNN7)
      //Deleta os registros a partir do modelo da NN7
      For nIt := 1 to oModelNN7:Length()
         oModelNN7:GoLine(nIt)
         oModelNN7:DeleteLine() // Deleta a linha
      Next nIt
      lRet := .T.
   ElseIf !Empty(cContrato)
      //Deleta os registros a partir do número do contrato
      aArea := GetArea()
      If Select("NN7") = 0
         DbSelectArea("NN7")
      EndIF
      NN7->(DbGoTop())
      If NN7->(DbSeek(FwXFilia("NN7")+cContrato))
         While !NN7->(EOF()) .AND. (NN7->NN7_FILIAL == FwXFilia("NN7")) .AND. (NN7->NN7_CODCTR == cContrato)     
            RECLOCK("NN7", .F.)
            NN7->(DbDelete())
            NN7->(MSUNLOCK())
         EndDo
      EndIf
      RestArea(aArea)
      lRet := .T.
   Else
      //Model e nr do contrato vazio. não consegue deletar
      lRet :=.F.
   EndIf
Return lRet

/*{Protheus.doc} ogx018AddF
   Adiciona nova parcela no modelo ou na tabela 
@author Marcelo Ferrari
@since 30/08/2017
@version undefined
@param cContrato, nItem, dDtVcto, nValor, cFavor, cLoja, oModelNN7
@Return Boolean
@type function
*/
Function ogx018AddF(cContrato, nItem, dDtVcto, nValor, cFavor, cLoja, oModelNN7)
   
   Default oModelNN7 := Nil
   
   //Adiciona linhas através do MODEL
   If !Empty(oModelNN7)
      oModelNN7:SetNoInsertLine(.F.) // Habilita a inserção de linhas da grid N7G - Descontos por Cor
      oModelNN7:AddLine(.T.) // Adiciona uma nova linha na grid N7G - Descontos por Cor
      oModelNN7:SetValue("NN7_FILIAL", fwXFilial("NN7"))
      oModelNN7:SetValue("NN7_CODCTR", cContrato)
      oModelNN7:SetValue("NN7_CODCTR", StrZero(nItem, 3))
      oModelNN7:SetValue("NN7_CODCTR", cFavor)
      oModelNN7:SetValue("NN7_CODCTR", cLoja)
      oModelNN7:SetValue("NN7_DTVENC", dDtVcto)
      oModelNN7:SetValue("NN7_VALOR" , nValor)

      oModelNN7:SetNoInsertLine(.T.) // Desabilita a inserção de linhas da grid N7G - Descontos por Cor
   Else
      //Adiciona linhas diretamente na tabela NN7
      aArea := GetArea()
      If Select("NN7") = 0
         lNN7 := .T.
         DbSelectArea("NN7")
      EndIf
      
      RecLock("NNT", .T.)
        NN7->NN7_FILIAL :=  fwXFilial("NN7") 
        NN7->NN7_CODCTR :=  cContrato
        NN7->NN7_CODCTR :=  StrZero(nItem, 3)
        NN7->NN7_CODCTR :=  cFavor
        NN7->NN7_CODCTR :=  cLoja
        NN7->NN7_DTVENC :=  dDtVcto
        NN7->NN7_VALOR  :=  nValor
      NN7->MSUNLOCK
      
      If lNN7
         NN7->(dbCloseArea())
      EndIf
      RestArea(aArea)
  
   EndIf 

Return .T.

/*{Protheus.doc} ogx018DtCtr
   Busca data conforme opção para data REf. Contrato 
@author Marcelo Ferrari
@since 30/08/2017
@version undefined
@param cOpc, cContrato, aCadencia
@Return Boolean
@type function
*/
Function ogx018DtCtr(cOpc, cContrato, aCadencia)
   Local uRet := Nil
   Local lRet := .F.
   Local dRet := NIl
   
   If cOpc == "1" //Data Faturamento
      //Não implementado
      lRet := .F.

   ElseIf cOpc == "2" //Data BL
      //Não implementado
      lRet := .F.

   ElseIf cOpc == "3" //Data do TakeUp
      dRet := Ogx018DTK(cContrato, aCadencia[3])
      lRet := .F.

   ElseIf cOpc == "4" //chegada no destino
      //Não implementado
      lRet := .F.

   ElseIf cOpc == "5" //Início da cadência
      dRet := aCadencia[4]
      lRet := .F.
   
   ElseIf cOpc == "6" //fim da cadência
      dRet := aCadencia[5]
      lRet := .F.
   ElseIf cOpc == "7" //Data negociada
      //Permite informar a data no campo de data vencimento da condição de pagamento
      lRet := .T.
   Else
   
   EndIF
Return {dRet, lRet}


/*{Protheus.doc} ogx018DtPrv
   Busca data conforme opção para Data Prev.
@author Marcelo Ferrari
@since 30/08/2017
@version undefined
@param cOpc, cContrato, aCadencia
@Return Boolean
@type function
*/
Function ogx018DtPrv(cOpc, cContrato, aCadencia)
   Local dRet := NIl
   
   If cOpc == "1" //Início Cadência
      dRet := aCadencia[4]

   ElseIf cOpc == "2" //Fim da cadência
      dRet := aCadencia[5]

   ElseIf cOpc == "3" //Data Max TakeUp
      dRet := aCadencia[15]

   ElseIf cOpc == "4" //Data Limite fixação
      dRet := aCadencia[14]
   EndIF

Return dRet


/*{Protheus.doc} ogx018Vcto
   Calcula o dia do vencimento de acordo com a data base e o tipo de vencimento
@author Marcelo Ferrari
@since 30/08/2017
@version undefined
@param dDataBase, nNrDias, nDiaMes, cTpVcto
@Return dNovaData = Date
@type function
*/
Function ogx018Vcto(dDataBase, nNrDias, nDiaMes, cTpVcto)
   Local dNovaData := Nil
   
   IF cTpVcto == "1"  //Absoluto
      dNovaData := dDataBase + nNrDias
   
   ElseIf cTpVcto == "2"   //Próximo dia útil
      dNovaData := LastDay(dDataBase + nNrDias, 3)
   
   ElseIf cTpVcto == "3"
      dNovaData := Last_Day(dDataBase + nNrDias)
      //Se o AAAAMM da nova data for maior que o AAAAMM da data atual
      If AllTrim(Year2Str(dNovaData)) + AllTrim(Month2Str(dNovaData)) > AllTrim(Year2Str(dDataBase)) + AllTrim(Month2Str(dDataBase))
         dNovaData := FirstDate(dDataBase + nDiaMes)
      Else
         dNovaData := dNovaData + nDiaMes
      EndIf
   EndIf
Return dNovaData


/*{Protheus.doc} v
   Busca a Data do TAkeup para a cadência
@author Marcelo Ferrari
@since 30/08/2017
@version undefined
@param cContrato, cCadencia
@Return dRet = Date
@type function
*/
Function Ogx018DTK(cContrato, cCadencia)
   Local uRet := Nil
   Local dRet := Nil
   
   //Busca a data do TakeUp da cadência
   uRet := GetDataSql("SELECT  MIN(DXP_DATTKP) DXP_DATTKP " + ;
	                  " FROM " + RetSqlName("DXP") + " DXP " +;
	                  "WHERE DXP_FILIAL = '" + fwXFilial("DXP") + "' " + ;
	                  " AND DXP_CODCTP = '" + cContrato + "' " + ;
	                  " AND DXP_ITECAD = '" + cCadencia + "' " )

    If !Empty(uRet)
	    If ValType(uRet) == "C"
	       dRet := CTOD(uRet)
	    Else
	       dRet := uRet 
	    EndIf
	EndIf

Return dRet
