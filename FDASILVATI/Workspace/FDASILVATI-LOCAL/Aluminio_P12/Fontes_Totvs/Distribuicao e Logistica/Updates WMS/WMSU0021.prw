#INCLUDE "PROTHEUS.CH" 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0021()

Local aRet := { {}, {}, {}, {}, {}, {}, {}, {}, {}, {} }
Local lWmsNew := SuperGetMv("MV_WMSNEW",.F.,.F.)


//-- ESTRUTURA DO ARRAY aRET:
//-- aRet[01] - Array com os dados SX2
//-- aRet[02] - Array com os dados SIX
//-- aRet[03] - Array com os dados SX3
//-- aRet[04] - Array com os dados SX5
//-- aRet[05] - Array com os dados SX7
//-- aRet[06] - Array com os dados SX9
//-- aRet[07] - Array com os dados SXA
//-- aRet[08] - Array com os dados SXB
//-- aRet[09] - Array com os dados SX6
//-- aRet[10] - Array com as rotina pós Update

//aRet[01] := UpdAtuSX2()
//aRet[02] := UpdAtuSIX()
//aRet[03] := UpdAtuSX3()
//aRet[04] := UpdAtuSX5()
//aRet[05] := UpdAtuSX7()
//aRet[06] := UpdAtuSX9()
//aRet[07] := UpdAtuSXA()
//aRet[08] := UpdAtuSXB()
//aRet[09] := UpdAtuSX6()
If !lWmsNew
	aRet[10] := UpdAtuRot()
EndIf

Return aRet

//--------------------------------------------------------------------
// Função de validação do update de dicionários para compatibilização
//--------------------------------------------------------------------
Static Function UpdGetInfo()
Local aRet := {}

//-- ESTRUTURA DO ARRAY aRET:
//-- aRet[01] - (C) Nome da Function
//-- aRet[02] - (C) Descritivo do Update
//-- aRet[03] - (C) Numero do Chamado
//-- aRet[04] - (C) Update pré-requisito
//-- aRet[05] - (A) Array contendo o Help
AAdd( aRet, 'WMSU0021')
AAdd( aRet, 'Resgate de dados excluídos no processo de Faturamento (DCF,SDB)')
AAdd( aRet, 'TQ6402')
AAdd( aRet, '')
AAdd( aRet, {;
				 {"Resgate de dados da tabela DCF",;
				  "Resgate de dados da tabela SDB"};
				})
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}

aAdd( aRot, {|| UpdResgata()})

Return aRot

//----------------------------------------------------------------------------------
//Função que resgata informações das tabelas que foram alteradas ou excluídas
//pela função WmsDelDCF ao realizar o Faturamento
//----------------------------------------------------------------------------------
Static Function UpdResgata()
Local aAreaSM0  := SM0->(GetArea())
Local cEmpresa  := ''
Local lFirstFil := .T.
Local cFilDCF   := ''
Local cFilSDB   := ''
Local cQuery    := ''
Local cQueryDB  := ''
Local cAliasMax := ''
Local nMaxDCF   := 0
Local nMaxSDB   := 0
Local nIniTran  := 0
Local cAliasQry := ''
Local cAliasSC9 := ''
Local cAliasSDB := ''
Local nMaxTran  := 5000
Local cTexto    := ''

	//-- Recuperando a empresa atual posicionada na SM0
	cEmpresa := SM0->M0_CODIGO

	//-- Deve percorrer todas as filiais da empresa
	SM0->(DbSetOrder(1))
	SM0->(DbSeek(cEmpresa))

	While SM0->(!Eof()) .And. SM0->M0_CODIGO == cEmpresa

		//-- Preparando o ambiente para processar esta filial
		RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL,/*cEnvUser*/,/*cEnvPass*/,'WMS',FunName(),{'DCF','SC9','SDB'})
		conout("Processando: Empresa: "+SM0->M0_CODIGO+" - Filial: "+SM0->M0_FILIAL+" - Codigo: "+FWGETCODFILIAL)

		cFilDCF := xFilial('DCF')
		If lFirstFil .Or. !Empty(cFilDCF)

			cQuery := "SELECT MAX(R_E_C_N_O_) RECNODCF FROM "+RetSqlName('DCF')+" WHERE DCF_FILIAL ='"+cFilDCF+"'"
			cAliasMax := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasMax,.F.,.T.)
			nMaxDCF := (cAliasMax)->RECNODCF
			nMaxDCF := Iif(nMaxDCF == Nil,0,nMaxDCF)
			(cAliasMax)->(DbCloseArea())

			nIniTran := 0
			While nIniTran <= nMaxDCF

				conout("Processando DCF > "+AllTrim(Str(nIniTran))+" < "+AllTrim(Str(nIniTran+nMaxTran+1))+" - Hora: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))
				//Início da transação
				BeginTran()

				conout("Criando a tabela auxiliar DCF")
				conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))
				//Criação da tabela auxiliar
				cQuery := "SELECT DCF.DCF_CODPRO, DCF.DCF_ID"
				cQuery +=  " FROM "+RetSqlName('DCF')+" DCF"
				cQuery += " WHERE DCF.DCF_FILIAL = '"+cFilDCF+"'"
				cQuery +=   " AND EXISTS (SELECT 1 "
				cQuery +=                " FROM "+RetSqlName('SC9')+" SC9"
				cQuery +=               " WHERE SC9.C9_FILIAL   =  '"+xFilial('SC9')+"'"
				cQuery +=                  " AND DCF.DCF_ID     =  C9_IDDCF"
				cQuery +=                  " AND SC9.C9_NFISCAL <> ' '"
				cQuery +=                  " AND SC9.D_E_L_E_T_ =  ' ')"
				cQuery +=   " AND DCF.D_E_L_E_T_ =  '*' "
				cQuery +=   " AND DCF.DCF_ID    <> '      '"
				cQuery +=   " AND DCF.R_E_C_N_O_ > "+AllTrim(Str(nIniTran))
				cQuery +=   " AND DCF.R_E_C_N_O_ < "+AllTrim(Str(nIniTran+nMaxTran+1))
				cQuery += " ORDER BY DCF.R_E_C_N_O_"
				cAliasQry := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)

				conout("Abertura cursor: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))
				While (cAliasQry)->(!Eof())

					//Realiza a somatória da quantidade liberada na SC9
					cQuery := "SELECT SUM (C9_QTDLIB) SOMASC9"
					cQuery +=  " FROM "+RetSqlName('SC9')+" SC9"
					cQuery += " WHERE SC9.C9_FILIAL  =  '"+xFilial('SC9')+"'"
					cQuery +=   " AND SC9.C9_IDDCF   =  '"+(cAliasQry)->DCF_ID+"'"
					cQuery +=   " AND SC9.C9_NFISCAL <> ' '"
					cQuery +=   " AND SC9.D_E_L_E_T_ =  ' '"
					cAliasSC9 := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSC9,.F.,.T.)

					//Efetiva as alterações na tabela DCF
					cQuery := "UPDATE "+RetSqlName('DCF')
					cQuery +=  " SET DCF_QUANT  = "+AllTrim(Str((cAliasSC9)->SOMASC9))+","
					cQuery +=      " DCF_QTSEUM = "+AllTrim(Str(ConvUm((cAliasQry)->DCF_CODPRO,(cAliasSC9)->SOMASC9,0,2)))+","
					cQuery +=      " D_E_L_E_T_ = ' '"
					cQuery += " WHERE DCF_FILIAL = '"+cFilDCF+"'"
					cQuery +=  " AND DCF_ID      = '"+(cAliasQry)->DCF_ID+"'"
					cQueryDB := MsParse(cQuery,TcGetDB(),.F.)

					If !Empty(cQueryDB)
						cQuery := cQueryDB
					EndIf

					If ( TcSqlExec(cQuery) < 0 )
						DisarmTransaction()
						UserException( TCSQLError() )
					EndIf

					(cAliasSC9)->(DbCloseArea())
					(cAliasQry)->(DbSkip())
				EndDo

				(cAliasQry)->(DbCloseArea())
				conout("Final: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

				nIniTran += nMaxTran
				//Fim da transação
				EndTran()
			EndDo
		EndIf

		cFilSDB := xFilial('SDB')
		If (lFirstFil .Or. !Empty(cFilSDB)) .And. nMaxDCF > 0

			cQuery := "SELECT MAX(R_E_C_N_O_) RECNOSDB FROM "+RetSqlName('SDB')+" WHERE DB_FILIAL ='"+cFilSDB+"'"
			cAliasMax := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasMax,.F.,.T.)
			nMaxSDB := (cAliasMax)->RECNOSDB
			nMaxSDB := Iif(nMaxSDB == Nil,0,nMaxSDB)
			(cAliasMax)->(DbCloseArea())

			nIniTran := 0
			While nIniTran <= nMaxSDB
				conout("Processando SDB > "+AllTrim(Str(nIniTran))+" < "+AllTrim(Str(nIniTran+nMaxTran+1))+" - Hora: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))
				//Início da transação
				BeginTran()

				conout("Criando a tabela auxiliar SDB")
				conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))
				//Criação tabela auxiliar
				cQuery := "SELECT SDB.R_E_C_N_O_ RECNOSDB"
				cQuery +=  " FROM "+RetSqlName('SDB')+" SDB"
				cQuery += " WHERE SDB.DB_FILIAL = '"+cFilSDB+"'"
				cQuery +=   " And SDB.DB_ESTORNO = 'S'"
				cQuery +=   " AND SDB.DB_ATUEST  = 'N'"
				cQuery +=   " AND SDB.DB_STATUS  = 'F'"
				cQuery +=   " AND SDB.R_E_C_N_O_ > "+AllTrim(Str(nIniTran))
				cQuery +=   " AND SDB.R_E_C_N_O_ < "+AllTrim(Str(nIniTran+nMaxTran+1))
				cQuery +=   " AND SDB.D_E_L_E_T_ = ' '"
				cAliasSDB := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSDB,.F.,.T.)

				conout("Abertura cursor: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))
				While (cAliasSDB)->(!Eof())
					SDB->(DbGoTo((cAliasSDB)->RECNOSDB))
					RecLock('SDB',.F.)
					SDB->DB_ESTORNO := ' '
					SDB->DB_STATUS  := '1' //-- Executado
					SDB->(MsUnlock())
					(cAliasSDB)->(DbSkip())
				EndDo
				(cAliasSDB)->(DbCloseArea())
				conout("Final: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

				nIniTran += nMaxTran
				//Fim da transação
				EndTran()
			EndDo
		EndIf

		lFirstFil := .F.
		SM0->(DbSkip())
	EndDo

	cTexto := 'Resgate de informações das tabelas DCF e SDB realizado com sucesso.'

	RestArea(aAreaSM0)
Return cTexto