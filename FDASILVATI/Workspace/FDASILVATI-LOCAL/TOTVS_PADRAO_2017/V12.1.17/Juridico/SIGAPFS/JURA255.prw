#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "JURA255.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SchedDef
Parâmetros para execução via Schedule.

@author  Bruno Ritter | Jorge Martins
@since   09/02/2018
@version 1
/*/
//-------------------------------------------------------------------
Static Function SchedDef()
Local aOrd   := {}
Local aParam := {}

aParam := { "P"       ,; // Tipo R para relatorio P para processo
            "PARAMDEF",; // Pergunte do relatorio, caso nao use passar ParamDef
            ""        ,; // Alias
            aOrd      ,; // Array de ordens
          }
Return aParam

//------------------------------------------------------------------------------
/*/{Protheus.doc} JURA255
Modelo de dados da rotina de Posição Histórica do Contas a Receber.

@author	 Cristina Cintra
@since   05/02/2018
@version 1.0
/*/
//------------------------------------------------------------------------------
Function JURA255()
Local oBrowse := Nil

oBrowse := FWMBrowse():New()	
oBrowse:SetDescription(STR0001) // "Posição Histórica do Contas a Receber"
oBrowse:SetAlias("OHH")
oBrowse:SetLocate()
oBrowse:Activate()
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author	 Cristina Cintra
@since   05/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0002, "VIEWDEF.JURA255", 0, 2, 0, NIL } ) // "Visualizar"

Return aRotina

//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Monta o modelo de dados da Posição Histórica do Contas a Receber.

@return		oModel, objeto, Modelo de Dados

@author	 Cristina Cintra
@since   05/02/2018
@version 1.0
/*/
//------------------------------------------------------------------------------
Static Function ModelDef()
Local oModel      := Nil
Local oStructOHH  := FWFormStruct(1, "OHH")
Local oCommit     := JA255COMMIT():New()
		
oModel := MPFormModel():New("JURA255")
	
oModel:AddFields("OHHMASTER",, oStructOHH)
oModel:InstallEvent("JA255COMMIT",, oCommit)

oModel:SetDescription(STR0001) // "Posição Histórica do Contas a Receber"
 
Return ( oModel )

//------------------------------------------------------------------------------
/*/{Protheus.doc} JA255COMMIT
Classe interna implementando o FWModelEvent, para execução de função 
durante o commit.

@author	 Cristina Cintra
@since   05/02/2018
@version 1.0
/*/
//------------------------------------------------------------------------------
Class JA255COMMIT FROM FWModelEvent

	Method New()
	Method ModelPosVld()
	Method InTTS()
	
End Class

//------------------------------------------------------------------------------
/*/{Protheus.doc} New
Método construtor FWModelEvent

@author	 Cristina Cintra
@since   05/02/2018
@version 1.0
/*/
//------------------------------------------------------------------------------
Method New() Class JA255COMMIT
Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelPosVld
Método que é chamado pelo MVC quando ocorrer as ações de pos validação do Modelo.

@author	 Cristina Cintra
@since   05/02/2018
@version 1.0
@Obs     Validação criada para não permitir as operação de PUT e POST do REST
/*/
//------------------------------------------------------------------------------
Method ModelPosVld(oModel, cModelId) Class JA255COMMIT
Local nOperation := oModel:GetOperation()
Local lPosVld    := .T.
	
If nOperation <> MODEL_OPERATION_VIEW
	oModel:SetErrorMessage(,, oModel:GetId(),, "ModelPosVld", STR0003, STR0004,, ) // "Operação não permitida" # "Essa rotina só permite a operação de visualização!"
	lPosVld := .F.
EndIf
	
Return lPosVld


//------------------------------------------------------------------------------
/*/{Protheus.doc} InTTS
Método que é chamado pelo MVC quando ocorrer as ações do commit Após as gravações
porém antes do final da transação

@author		Nivia Ferreira
@since		07/02/2018
@version	12.1.20
/*/
//------------------------------------------------------------------------------
Method InTTS(oSubModel, cModelId) Class JA255COMMIT

	Local lIntFinanc    := SuperGetMV("MV_JURXFIN",, .F.)

	// Fila de sincronização
	If lIntFinanc 
		JFILASINC(oSubModel:GetModel(),"OHH", "OHHMASTER", "OHH_PREFIX", "OHH_NUM", "OHH_PARCEL")
	EndIf
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA255S
Chamada via schedule para atualizar a posição do contas a receber referente ao ano-mês atual

@author Bruno Ritter
@since 07/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA255S(aParam)
Local cEmp  := ""
Local cFil  := ""
Local cUser := ""

	If !Empty(aParam) .And. Len(aParam) >= 3
		cEmp  := aParam[1]
		cFil  := aParam[2]
		cUser := aParam[3]

		RPCSetType(3) // Prepara o ambiente e não consome licença
		RPCSetEnv(cEmp,cFil, , , , "JURA255S")
		__cUserID := cUser
		J255UpdHis()
	EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA255M
Chamada via menu para atualizar a posição do contas a receber referente ao ano-mês atual

@author Bruno Ritter
@since 07/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA255M()
	Processa({|| J255UpdHis() }, STR0008) //  "Atualizando a posição do contas a receber..."
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} J255UpdHis
Atualiza a posição do contas a receber referente ao ano-mês atual.

@author Bruno Ritter | Jorge Martins
@since 06/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function J255UpdHis()
Local cQuery     := ""
Local cQryRes    := ""
Local nTotal     := 0
Local lViaTela   := !IsInCallStack("CheckTask") .And. !IsBlind()// Se não for Schedule e não for execução automática
Local lIntFinanc := SuperGetMV("MV_JURXFIN",, .F.)
Local lExecuta   := .T.
Local lExecLote  := .T.
Local nCount     := 0

If FWAliasInDic("OHH")
	If lViaTela .And. !lIntFinanc
		JurMsgErro(STR0010,,STR0011) // "O parâmetro MV_JURXFIN deve estar ativo para atualizar a posição histórica do contas a receber." "Verifique o parâmetro MV_JURXFIN."
		lExecuta := .F.
	EndIf

	If lExecuta .And. lViaTela
		lExecuta := ApMsgYesNo(STR0005, STR0006 ) // "Deseja realmente atualizar a posição histórica?" // "ATENÇÃO:"
	EndIf

	If lExecuta
		dbSelectArea( 'OHH' ) // Cria a tabela caso ela não exista ainda no banco.

		cQryRes := GetNextAlias()
		cQuery := J255QryOHH()
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

		BEGIN TRANSACTION
			If lViaTela //Conta a quantidade de registros
				dbSelectArea( cQryRes )
				Count To nTotal
				(cQryRes)->(DbGoTop())

				ProcRegua( nTotal )
			EndIf
		
			While !(cQryRes)->( EOF() )
				nCount++
				J255APosHis((cQryRes)->RECNO, Date(), lExecLote)

				(cQryRes)->( dbSkip() )
				If lViaTela
					IncProc( I18n(STR0012,{cValToChar(nCount),cValToChar(nTotal)}) ) //"#1 de #2."
				EndIf
			EndDo
		END TRANSACTION

		(cQryRes)->(DbCloseArea())

		If lViaTela
			If nTotal == 0
				ApMsgInfo( STR0009 )// "Não existem registros para atualizar."
			Else
				ApMsgInfo( I18n(STR0007,{cValToChar(nTotal)} ) )// "Posição histórica foi atualizada com sucesso para #1 registros."
			EndIf
		EndIf
	EndIf
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J255QryOHH()
Gera a query com os título que devem ser atualizados com posição do contas a receber referente ao ano-mês atual.

@author Bruno Ritter
@since 07/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J255QryOHH()
Local cQuery   := ""
Local cAnoMes  := AnoMes(Date())

	cQuery := " SELECT SE1.R_E_C_N_O_ RECNO"+ CRLF
	cQuery += " FROM " + RetSqlName( "SE1" ) + " SE1 " + CRLF
	cQuery += " LEFT JOIN " + RetSqlName( "OHH" ) + " OHH " + CRLF
	cQuery +=       " ON  OHH.D_E_L_E_T_ = ' '  " + CRLF
	cQuery +=       " AND OHH.OHH_FILIAL = SE1.E1_FILIAL " + CRLF
	cQuery +=       " AND OHH.OHH_PREFIX = SE1.E1_PREFIXO " + CRLF
	cQuery +=       " AND OHH.OHH_NUM = SE1.E1_NUM " + CRLF
	cQuery +=       " AND OHH.OHH_PARCEL = SE1.E1_PARCELA " + CRLF
	cQuery +=       " AND OHH.OHH_TIPO = SE1.E1_TIPO " + CRLF
	cQuery +=       " AND OHH.OHH_ANOMES = '"+cAnoMes+"' " + CRLF
	cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial( "SE1" ) + "' " + CRLF 
	cQuery +=       " AND SE1.E1_ORIGEM IN ('JURA203','FINA040') " + CRLF
	cQuery +=       " AND SE1.E1_TITPAI = '" + Space(TamSx3('E1_TITPAI')[1]) + "' " + CRLF
	cQuery +=       " AND SE1.E1_SALDO > 0 " + CRLF
	cQuery +=       " AND OHH.R_E_C_N_O_ IS NULL "+ CRLF
	cQuery +=       " AND SE1.D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery(cQuery, .F.)

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} J255APosHis(nRecno, dNewDtMov, lExecLote)
Atualiza a posição histórica do Contas a Receber (OHH).

@param nRecno,    Recno do título (SE1).
@param dDtMov,    Data da movimentação.
@param lExecLote, Indica se é uma execução em lote.

@author Bruno Ritter | Jorge Martins
@since 08/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function J255APosHis(nRecno, dNewDtMov, lExecLote)
Local aArea        := {}
Local nSaldo       := 0
Local nAbatimentos := 0
Local cAnoMesOHH   := ""
Local cTpEntr      := ""
Local cMoedaLanc   := ""
Local cOpcOHH      := ""
Local cAnoMesAtu   := AnoMes(Date())
Local dDtOHH       := Date()
Local dDtMov       := Nil
Local lInclui      := .F.

Default dNewDtMov := Nil
Default lExecLote := .F.

If FWAliasInDic("OHH")

	SE1->(dbGoTo(nRecno))
	// Executa somente se o registro não estiver deletado
	If SE1->( ! Eof() ) .And. SE1->( ! Deleted() ) .And. !(AllTrim(SE1->E1_TIPO) $ "RA|PR") // Títulos não tratados

		If !lExecLote
			aArea := GetArea()
			dbSelectArea( 'OHH' ) // Cria a tabela caso ela não exista ainda no banco.
		EndIf

		// Valor de impostos e abatimentos dos títulos - Usado somente se o saldo estiver zerado
		nAbatimentos := Iif(SE1->E1_SALDO == 0, SomaAbat(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,"R",1,,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_FILIAL,SE1->E1_EMISSAO), 0)
		
		// Indica se o título foi digitado manualmente (1) ou se gerado pelo SIGAPFS (2)
		cTpEntr    := Iif(Empty(SE1->E1_JURFAT) .Or. SE1->E1_ORIGEM == "FINA040", "1", "2")
		cMoedaLanc := StrZero(SE1->E1_MOEDA,2)

		// Se uma data de movimentação não for indicada, pega do campo E1_MOVIMEN
		If Empty(dNewDtMov)
			dDtMov := Iif(Empty(SE1->E1_MOVIMEN), SE1->E1_EMISSAO, SE1->E1_MOVIMEN)
		Else
			dDtMov := dNewDtMov
		EndIf

		dDtOHH     := Lastday(dDtMov) // Indica o último dia do mês (data de fechamento)
		cAnoMesOHH := AnoMes(dDtOHH)

		OHH->(DBSetOrder(1)) // OHH_FILIAL+OHH_PREFIX+OHH_NUM+OHH_PARCEL+OHH_TIPO+OHH_ANOMES

		// Atualiza a posição histórica para todos os meses (retroativo) até a data atual
		While cAnoMesOHH <= cAnoMesAtu

			cOpcOHH := "" // 3-Inclusão, 4-Alteração, 5-Exclusão.

			// Se for atualização do mês atual, deve considerar a data do dia como data do fechamento.
			If cAnoMesOHH == cAnoMesAtu
				dDtOHH := Date()
				nSaldo := SE1->E1_SALDO

			Else // Retroativa - Considera o último dia do mês como data do fechamento
				//Retorno o saldo referente a data informada em 'dDtOHH'
				nSaldo := SaldoTit(SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO,;
				                   SE1->E1_NATUREZ, "R", SE1->E1_CLIENTE, SE1->E1_MOEDA,;
				                   dDtOHH, dDtOHH, SE1->E1_LOJA, SE1->E1_FILIAL, /*nCotacao*/, 1)

				// Quando se trata de impostos (abatimento) o saldotit não funciona corretamente por nao tratar tais movimentos de baixa.
				// Com isso se o retorno do saldotit for o mesmo valor de abatimentos, deve-se zerar o saldo.
				If nSaldo == nAbatimentos
					nSaldo := 0
				EndIf

			EndIf

			lInclui := !(OHH->(DbSeek(SE1->E1_FILIAL + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO + cAnoMesOHH)))

			If nSaldo > 0
				RecLock("OHH",lInclui)
				OHH->OHH_FILIAL := SE1->E1_FILIAL
				OHH->OHH_PREFIX := SE1->E1_PREFIXO
				OHH->OHH_NUM    := SE1->E1_NUM
				OHH->OHH_PARCEL := SE1->E1_PARCELA
				OHH->OHH_TIPO   := SE1->E1_TIPO
				OHH->OHH_DTHIST := dDtOHH
				OHH->OHH_JURFAT := SE1->E1_JURFAT
				OHH->OHH_ANOMES := cAnoMesOHH
				OHH->OHH_HIST   := SE1->E1_HIST
				OHH->OHH_CMOEDA := SE1->E1_MOEDA
				OHH->OHH_CCLIEN := SE1->E1_CLIENTE
				OHH->OHH_CLOJA  := SE1->E1_LOJA
				OHH->OHH_CNATUR := SE1->E1_NATUREZ
				OHH->OHH_VALOR  := SE1->E1_VALOR
				OHH->OHH_SALDO  := nSaldo
				If cTpEntr == '2'
					OHH->OHH_VLFATH := SE1->E1_BASEIRF // Honorário
					OHH->OHH_VLFATD := SE1->E1_VALOR - SE1->E1_BASEIRF // Despesa
				EndIf
				OHH->OHH_TPENTR := cTpEntr
				OHH->OHH_VLIRRF := SE1->E1_IRRF
				OHH->OHH_VENCRE := SE1->E1_VENCREA
				OHH->OHH_VLPIS  := SE1->E1_PIS
				OHH->OHH_VLCOFI := SE1->E1_COFINS
				OHH->OHH_VLCSLL := SE1->E1_CSLL
				OHH->OHH_VLISS  := SE1->E1_ISS
				OHH->OHH_VLINSS := SE1->E1_INSS
				OHH->(MsUnLock())

				cOpcOHH := Iif(lInclui, "3", "4")

			ElseIf !lInclui .And. nSaldo == 0 // Deleta os registros encontrados que estão sem saldo.
				Reclock( "OHH", .F. )
				OHH->(dbDelete())
				OHH->(MsUnLock())
				cOpcOHH := "5"
			EndIf

			If !Empty(cOpcOHH)
				//Grava na fila de sincronização a alteração
				J170GRAVA("OHH", SE1->E1_FILIAL+;
				                 SE1->E1_PREFIXO+;
				                 SE1->E1_NUM+;
				                 SE1->E1_PARCELA+;
				                 SE1->E1_TIPO+;
				                 cAnoMesOHH, cOpcOHH)
			EndIf

			dDtOHH     := Lastday(MonthSum(dDtOHH, 1)) // Último dia do proximo mês
			cAnoMesOHH := AnoMes(dDtOHH)
		EndDo

		Iif (!lExecLote, RestArea(aArea), )
	EndIf
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} J255DelHist(cChaveSE1)
Deleta a posição histórica do Contas a Receber (OHH) referente a cChaveSE1.

@param cChaveSE1, Chave do título a receber que foi deletado

@author Bruno Ritter | Jorge Martins
@since 09/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function J255DelHist(cChaveSE1)
Local cAnoMes := AnoMes(Date())

If FWAliasInDic("OHH")
	dbSelectArea( 'OHH' )
	OHH->(DBSetOrder(1)) // OHH_FILIAL+OHH_PREFIX+OHH_NUM+OHH_PARCEL+OHH_TIPO+OHH_ANOMES
	OHH->(DbGoTop())

	While OHH->(DbSeek(cChaveSE1))
		//Grava na fila de sincronização a exclusão
		J170GRAVA("OHH", OHH->OHH_FILIAL+;
		                 OHH->OHH_PREFIX+;
		                 OHH->OHH_NUM+;
		                 OHH->OHH_PARCEL+;
		                 OHH->OHH_TIPO+;
		                 OHH->OHH_ANOMES, "5")
		
		Reclock( "OHH", .F. )
		OHH->(dbDelete())
		OHH->(MsUnLock())
	EndDo
EndIf

Return Nil