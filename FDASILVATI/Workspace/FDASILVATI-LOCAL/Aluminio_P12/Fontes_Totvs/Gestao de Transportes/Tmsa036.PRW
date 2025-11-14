#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TMSA036.CH"

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMSA036
@autor		: Eduardo Alberti
@descricao	: Rotina Para Exclusão De Etiquetas De Integração Pack Locator (TMS X Venture).
@since		: Jun./2015
@using		: Integração TMS X Venture
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Function TMSA036()

	Local oMBrowse	:= Nil
	Local aArea		:= GetArea()
	Local lCont		:= AliasInDic('DDR') .And. AliasInDic('DDW') .And. ChkFile('DDR') .And. ChkFile('DDW')
	Local lIntVent	:= SuperGetMv( "MV_INTVENT" , .F. , .F.,  )	// Habilita a integração das etiquetas geradas com o PACK LOCATOR

	Private aRotina	:= MenuDef(.t.)

	If lCont .And. lIntVent

		oMBrowse := FWMBrowse():New()
		oMBrowse:SetAlias('DDR')
		oMBrowse:SetDescription( STR0001 ) // 'Exclusão De Etiquetas De Integração (TMS X Venture)'
		oMBrowse:DisableDetails()

		oMBrowse:Activate()

	Else
		Help("",1,"TMSA36001",, STR0002 ,1,0) //-- Integração Pack Locator (MV_INTVENT) Não Habilitada Ou Tabelas DDR e DDW Não Disponíveis.
	EndIf

	RestArea(aArea)

Return NIL

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
@autor		: Eduardo Alberti
@descricao	: Funcao Para Montagem Do Menu Funcional Padrao Protheus
@since		: Jun./2015
@using		: Integração TMS X Venture
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Static Function MenuDef()

	Local 		aArea      := GetArea()
	Private	aRotina    := {}

	ADD OPTION aRotina TITLE STR0003	  	ACTION 'PesqBrw'         OPERATION 1 ACCESS 0 DISABLE MENU 	// 'Pesquisar'
	ADD OPTION aRotina TITLE STR0004    	ACTION 'TmsA036Exc()'    OPERATION 5 ACCESS 0 DISABLE MENU	// 'Limpar Registros'

	//--ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//--³ Ponto de entrada utilizado para inserir novas opcoes no array aRotina  ³
	//--ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("TM036MNU")
		ExecBlock("TM036MNU",.F.,.F.)
	EndIf

	RestArea(aArea)

Return aRotina
//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TmsA036Exc
@autor		: Eduardo Alberti
@descricao	: Funcao Para Exclusão Das Etiquetas Nas Tabelas DDR e DDW
@since		: Jun./2015
@using		: Integração TMS X Venture
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Function TmsA036Exc(dDataDe,dDataAte)

	Local aArea		:= GetArea()
	Local lExt			:= !Empty(dDataDe) .And. !Empty(dDataAte)
	Local cTitle  	:= STR0005  	//-- STR0005 'Limpeza De Registros De Etiquetas'
	Local aPar    	:= {}  		//-- Parametros.
	Local aRet    	:= {}  		//-- Retorno dos parametros.
	Local aSay    	:= {}  		//-- Etiquetas.
	Local aButton 	:= {}  		//-- Botoes.
	Local lObrig		:= .t.

	If lExt // Execução Externa (Sem Interface)

		aRet := {dDataDe,dDataAte}
		TmsA036Ex2(aRet,lExt)

	Else

		aAdd(aPar, {1, STR0006	,dDataBase		, "", "", "", ""	, 0, lObrig	})	//-- STR0006 "Período De :"
		aAdd(aPar, {1, STR0007	,dDataBase		, "", "", "", ""	, 0, lObrig	})	//-- STR0007 "Período Até:"

		//-- Se o usuario confirmou os parametros.
		If ParamBox(aPar, cTitle, @aRet,,,,,,,, .F.)

			aAdd(aSay, STR0008 )	//-- STR0008 "Esta Rotina Tem o Objetivo De Limpar Os Registros De Etiquetas Já Utilizadas"
			aAdd(aSay, STR0009 )	//-- STR0009 "Para Otimizar a Utilização Da Integração Pack-Locator / Venture."
			aAdd(aSay, STR0018 )	//-- STR0018 "Serão Excluidos Os Registros Com Status 'E' Entegue e 'F' Não Entregue "
			aAdd(aSay, STR0019 )	//-- STR0019 "e Conforme o Parâmetro De Datas Selecionado."

			aAdd(aButton, {5, .T., {|| ParamBox(aPar, STR0010 , @aRet,,,,,,,, .F.)}}) //-- STR0010 "Parâmetros"
			aAdd(aButton, {1, .T., {|| (Processa({||TmsA036Ex2(aRet,lExt)}) , FechaBatch())}})
			aAdd(aButton, {2, .T., {|| FechaBatch()}})

			FormBatch(cTitle, aSay, aButton)

		Endif
	EndIf

	RestArea(aArea)

Return()
//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TmsA036Ex2
@autor		: Eduardo Alberti
@descricao	: Funcao Para Principal Da Rotina
@since		: Jun./2015
@using		: Integração TMS X Venture
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Static Function TmsA036Ex2(aRet,lExt)

	Local nTotReg    := 0
	Local nTotD      := 0
	Local cAliasT    := GetNextAlias()
	Local bQuery     := {|| Iif(Select(cAliasT) > 0, (cAliasT)->(dbCloseArea()), Nil) , dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T.), dbSelectArea(cAliasT), (cAliasT)->(dbEval({|| nTotReg++ })), (cAliasT)->(dbGoTop())  }
	Local aLogs      := {}
	Local cCodEti    := ""
	Local nX         := 0
	Local cLogBlind  := "TMSA036_" + DtoS(MsDate()) + '_' + StrTran(Time(),":","") + ".Log"

	cQuery := ""
	cQuery += " SELECT      * "
	cQuery += " FROM        ( "
	cQuery += "             SELECT      DDR.R_E_C_N_O_ AS RECDDR, "
	cQuery += "                         DDW.R_E_C_N_O_ AS RECDDW, "
	cQuery += "                         DDR.DDR_CODETI,           "
	cQuery += "                         (   SELECT  MAX(DDW_DATMOV) "
	cQuery += "                             FROM    " +	RetSqlName("DDW") + " DDWP "
	cQuery += "                             WHERE   DDWP.DDW_FILIAL = DDW.DDW_FILIAL "
	cQuery += "                             AND     DDWP.DDW_FILORI = DDW.DDW_FILORI "
	cQuery += "                             AND     DDWP.DDW_CODETI = DDW.DDW_CODETI "
	cQuery += "                             AND     DDWP.D_E_L_E_T_ = ' ' ) AS ULTIDATA "
	cQuery += "             FROM        " +	RetSqlName("DDR") + " DDR "
	cQuery += "             INNER JOIN  " +	RetSqlName("DDW") + " DDW "
	cQuery += "             ON          DDW.DDW_FILIAL =  DDR.DDR_FILIAL "
	cQuery += "             AND         DDW.DDW_FILORI =  DDR.DDR_FILORI "
	cQuery += "             AND         DDW.DDW_CODETI =  DDR.DDR_CODETI "
	cQuery += "             AND         DDW.D_E_L_E_T_ =  ' ' "
	cQuery += "             WHERE       DDR.DDR_FILIAL =  '" + xFilial("DDR") + "' "
	cQuery += "             AND         DDR.DDR_STATUS IN ('0','F','G') "
	cQuery += "             AND         DDR.D_E_L_E_T_ =  ' ' ) TRBX "
	cQuery += " WHERE       TRBX.ULTIDATA BETWEEN '" + DtoS(aRet[1]) + "' AND '" + DtoS(aRet[2]) + "' "

	cQuery := ChangeQuery(cQuery)

	//-- Executa Query
	Eval(bQuery)

	TcSetField(cAliasT,"RECDDR","N",16,0)
	TcSetField(cAliasT,"RECDDW","N",16,0)

	//-- Seta Tamanho Do Gauge
	If !lExt
		ProcRegua(nTotReg)
	EndIf

	DbSelectArea("DDR")
	DbSelectArea("DDW")

	DbSelectArea(cAliasT)
	While (cAliasT)->(!Eof())

		//-- Garante Integridade DDR x DDW
		Begin Transaction

			cCodEti := (cAliasT)->DDR_CODETI

			While !Eof() .And. cCodEti == (cAliasT)->DDR_CODETI

				If !lExt
					IncProc( STR0020 + (cAliasT)->DDR_CODETI)//"Executando Limpeza Etiqueta: "
				EndIf


				//-- Exclusão DDR
				DDR->(DbGoTo((cAliasT)->RECDDR))
				If DDR->(! Deleted())

					aAdd(aLogs,{'DDR',DDR->(Recno()),DDR->DDR_FILIAL,DDR->DDR_FILORI,DDR->DDR_CODETI})

					RecLock('DDR',.F.)
					DDR->(DbDelete())
					DDR->(MsUnlock())

				EndIf

				//-- Exclusão DDW
				DDW->(DbGoTo((cAliasT)->RECDDW))
				If DDW->(! Deleted())

					aAdd(aLogs,{'DDW',DDW->(Recno()),DDW->DDW_FILIAL,DDW->DDW_FILORI,DDW->DDW_CODETI})

					RecLock('DDW',.F.)
					DDW->(DbDelete())
					DDW->(MsUnlock())

				EndIf

				(cAliasT)->(DbSkip())
			EndDo

		//-- Encerra Controle Transacional
		End Transaction

	EndDo

	//-- Fecha Arquivo Temporário
	If Select(cAliasT) > 0
		(cAliasT)->(DbCloseArea())
	EndIf

	If Len(aLogs) > 0

		//-- Ordena Vetor De Logs
		aSort( aLogs,,, { |x,y| (x[1]+x[3]+x[4]+x[5]) < (y[1]+y[3]+y[4]+y[5]) } )

		//-- Coloca Cabeçalho No Log
		AutoGrLog(UsrFullName(__cUserId) + "  " + DtoC(MsDate()) + " " + Time())
		AutoGrLog("")
		AutoGrLog(STR0012) //-- STR0012 "Log De Processamento TMSA036 "

		AutoGrLog(Replicate("-",35))

		AutoGrLog(;
		PadR(OemToAnsi(STR0013),06)+"   "+;	//-- STR0013 "Tabela"
		PadR(OemToAnsi(STR0017),10)+"   "+;	//-- STR0017 "Etiqueta"
		PadR(OemToAnsi(STR0014),19))			//-- STR0014 "Recno"

		AutoGrLog(Replicate("-",35))

		For nX := 1 to Len(aLogs)
			AutoGrLog(;
				PadC(aLogs[nx,1],06)+"   "+;
				PadC(aLogs[nx,5],10)+"   "+;
				PadR(aLogs[nx,2],19)+"   " )
		Next

		//-- Copia o Log De Processamento Para o System
		Copy File (NomeAutoLog()) To (cLogBlind)

		//-- Exibe Logs De Processamento
		If !lExt
			MostraErro()
		Else
			fErase(NomeAutoLog())
		EndIf
	Else
		If !lExt
			Help("",1,"TMSA36001",, STR0011 ,1,0) //-- Não Foram Encontrados Registros Para Processamento!
		EndIf
	EndIf
Return(.t.)
