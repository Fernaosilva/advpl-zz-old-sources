#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TMSA029.CH"

Static cAliasMbw
Static oMrkBrowse
Static lCar029 := .f.


//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMSA029
@autor		: Eduardo Alberti
@descricao	: Atualização De Bloqueios TMS (Tabela DDU).
@since		: Dec./2014
@using		: Rotina Controle Dos Bloqueios Feitos No Módulo TMS.
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Function Tmsa029()

	Local cPerg      := PadR("TMSA029",Len(SX1->X1_GRUPO))
	Local cFiltro	   := ""
	Local cFilUsu    := ""
	Local oDlgMrk    := Nil
	Local aAlias     := {}
	Local aColumns   := {}
	Local nI         := 0
	Local aSeek      := {}
	Local aIndTmp    := {}

	Private aRotina   := MenuDef()
	Private cCadastro := OemToAnsi(STR0004) + " TMS "		//-- "Manutenção De Bloqueios"
	Private l460Auto  := .f. //-- Variavel Utilizada (Nativa) Do MATA460

	//-- Proteção De Erro Da Rotina Caso o Dicionário Da Rotina Não Exista
	If !(AliasInDic("DDU"))
		Return()
	EndIf

	//SaveInter()

	//-- Força a Criação Do SX1 Caso Não Tenha Sido Criado Pelo Update Do Módulo
	DbSelectArea("SX1")
	DbSetOrder(1)
	If !MsSeek( cPerg ,.f.)

		PutSx1( cPerg ,"01","Status Registro :"    ,"","","mv_ch1","N",01                     ,0,1,"C",""	,""   ,"","","mv_par01","1-Todos","","","","2-Bloqueados" ,"","","3-Liberados","","","","","","","","",{"Informe o tipo de registro para visuali","zação.1=Todos, 2=Bloqueados, 3=Liberados",""},{},{})
		PutSx1( cPerg ,"02","Data Inicial"         ,"","","mv_ch2","D",TAMSX3("DDU_DATBLQ")[1],0,0,"G",""	,""   ,"","","mv_par02",""		  ,"","","",""             ,"","",""           ,"","","","","","","","",{"Informe a Data Inicial Da Geração Dos ","Bloqueios."},{},{})
		PutSx1( cPerg ,"03","Data Final:"          ,"","","mv_ch3","D",TAMSX3("DDU_DATBLQ")[1],0,0,"G",""	,""   ,"","","mv_par03",""		  ,"","","",""             ,"","",""           ,"","","","","","","","",{"Informe a Data Final   Da Geração Dos ","Bloqueios."},{},{})
		PutSx1( cPerg ,"04","Rotina Inicial  :"    ,"","","mv_ch4","C",TAMSX3("DDY_ROTINA")[1],0,0,"G",""	,"DDX","","","mv_par04",""		  ,"","","",""             ,"","",""           ,"","","","","","","","",{"Informe a Rotina Inicial Para Filtro  ","Da Tela.  "},{},{})
		PutSx1( cPerg ,"05","Rotina Final    :"    ,"","","mv_ch5","C",TAMSX3("DDY_ROTINA")[1],0,0,"G",""	,"DDX","","","mv_par05",""		  ,"","","",""             ,"","",""           ,"","","","","","","","",{"Informe a Rotina Final Para Filtro Da ","Tela.     "},{},{})

	EndIf

	If IsInCallStack('Tmsa400')

		Pergunte( cPerg ,.f.)

		MV_PAR01 := 1		//-- Todos
		MV_PAR02 := dDataBase - SuperGetMV("MV_TMS29DY",.F.,0) // Dias a Retroceder a Partir Da DataBase
		MV_PAR03 := dDataBase
		MV_PAR04 := "TMSA140"
		MV_PAR05 := "TMSA140"

	Else
		If !(Pergunte( cPerg ,.T.))
			Return()
		EndIf
	EndIf

	//----------------------------------------------------------
	//--Retorna as colunas para o preenchimento da FWMBrowse
	//----------------------------------------------------------
	aAlias		:= TmMapExcQr()
	cAliasMbw	:= aAlias[1]
	aColumns 	:= aAlias[2]
	aIndTmp	:= aAlias[3]

	//----------------------------------------------------------
	//--Insere Indice De Busca Por Rotinas
	//----------------------------------------------------------
	Aadd(aSeek,{STR0005	, {{"","C",20,0, "DDU_ROTINA + DDU_CODIGO",STR0005}}, 1, .T. } ) // "Rotina + Código"
	Aadd(aSeek,{STR0006	, {{"","C",10,0, "DDU_CODIGO"				,STR0006}}, 2, .T. } ) // "Código"

	(cAliasMbw)->(DbGoTop())
	If !(cAliasMbw)->(Eof())

		//------------------------------------------
		//--Criação da FWMBrowse
		//------------------------------------------
		oMrkBrowse:= FWMarkBrowse():New()

		oMrkBrowse:AddLegend("DDU_STATUS == '1'", "RED"   ,STR0007 ,"DDU_STATUS")	// "Bloqueado"
		oMrkBrowse:AddLegend("DDU_STATUS == '2'", "GREEN" ,STR0008 ,"DDU_STATUS")	// "Liberado"

		oMrkBrowse:SetFieldMark("DDU_OK")
		oMrkBrowse:SetOwner(oDlgMrk)
		oMrkBrowse:SetAlias(cAliasMbw)
		oMrkBrowse:SetMenuDef("TmsA029")

		oMrkBrowse:SetTemporary(.T.)
		oMrkBrowse:SetSeek(,aSeek)

		oMrkBrowse:bMark    := {|| TmsDDUMk(cAliasMbw)}
		oMrkBrowse:bAllMark := {|| TmsDDUIn(cAliasMbw)}
		oMrkBrowse:SetDescription( OemToAnsi(STR0004) + " TMS " ) // "Manutenção De Bloqueios"
		oMrkBrowse:SetColumns(aColumns)
		//oMrkBrowse:DisableDetails() // Desabilita Barra De Detalhes Acima Da FwMBrowse
		//oMrkBrowse:DisableReport()
		//oMrkBrowse:DisableConfig()
		//oMrkBrowse:DisableSaveConfig()

		oMrkBrowse:Activate()

	Else
		Help('',1,'TMSA02901',, STR0034 ,1,0) //-- "Não Existem Registros Para Exibição. Verifique Parâmetros Da Rotina."
	EndIf

	If !Empty (cAliasMbw)
		dbSelectArea(cAliasMbw)
		dbCloseArea()
		Ferase(cAliasMbw+GetDBExtension())
		//Ferase(cAliasMbw+OrdBagExt())
		cAliasMbw := ""
	EndIf

	//-- Elimina Indices Da Tabela Temporária
	For nI = 1 To Len(aIndTmp)
		Ferase(aIndTmp[nI]+OrdBagExt())
	Next nI

	//RestInter()

Return

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
@autor		: Eduardo Alberti
@descricao	: Funcao Para Montagem Do Menu Funcional Padrao Protheus
@since		: Dec./2014
@using		: Rotina Controle Dos Bloqueios Feitos No Módulo TMS.
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Static Function MenuDef(cTipo)

	Local aArea      := GetArea()
	Local aRotina    := {}

	Default cTipo  := "P"

	If cTipo == "P"

		ADD OPTION aRotina TITLE STR0002				ACTION 'Tmsa029Vis()'    OPERATION 2 ACCESS 0 DISABLE MENU	// Visualizar
		ADD OPTION aRotina TITLE STR0009				ACTION 'Tmsa029Mot()'    OPERATION 2 ACCESS 0 DISABLE MENU	// Motivo Bloqueio
		ADD OPTION aRotina TITLE STR0003				ACTION 'Tmsa029Leg()'    OPERATION 2 ACCESS 0 DISABLE MENU	// Legenda
		//ADD OPTION aRotina TITLE "Vis.Objeto"		ACTION 'Tmsa029Obj()'    OPERATION 2 ACCESS 0 DISABLE MENU	// Visualiza Objeto Bloqueado
		ADD OPTION aRotina TITLE STR0010   			ACTION 'Tmsa029Lib()'    OPERATION 3 ACCESS 0 DISABLE MENU	// "Liberar"

		//--ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//--³ Ponto de entrada utilizado para inserir novas opcoes no array aRotina  ³
		//--ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("TMS29MNU")
			ExecBlock("TMS29MNU",.F.,.F.)
		EndIf
	EndIf

	RestArea(aArea)

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc}TmMapExcQr
Executa Query Pesquisando Acessos Do Usuario Para Visualização Da Tela Manutenção
@author Eduardo Alberti
@since  26/11/2014
@version 11
/*/
//-------------------------------------------------------------------
Static Function TmMapExcQr(cRotPsq)

	Local aArea      := GetArea()
	Local aStru      := {}
	Local aColumns   := {}	//-- Array com as colunas a serem apresentadas
	Local aRestrict  := {"DDU_DETALH","D_E_L_E_T_","R_E_C_N_O_","R_E_C_D_E_L_"}
	Local nX         := 0
	Local aCampos    := {}
	Local cArqTrab   := ""
	Local cIndTmp1   := ""
	Local cIndTmp2   := ""
	Local aIndTmp    := {}
	Local cQuery	   := ""
	Local nTotReg    := 0
	Local cAliasT    := GetNextAlias()
	Local bQuery     := {|| Iif(Select(cAliasT) > 0, (cAliasT)->(dbCloseArea()), Nil) , dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T.), dbSelectArea(cAliasT), (cAliasT)->(dbEval({|| nTotReg++ })), (cAliasT)->(dbGoTop())  }
	Local cEnter     := Chr(13) + Chr(10) // Mantem Formatação Da Query Para Auxiliar No Debug Do Desenvolvedor

	cQuery += " SELECT		DDU.DDU_ROTINA, " + cEnter
	cQuery += " 				CASE " + cEnter
	cQuery += "             	WHEN DDX.DDX_DESCRS <> '" + Space(TamSX3("DDX_DESCRS")[1]) + "' THEN DDX.DDX_DESCRS " + cEnter
	cQuery += "             	ELSE DDX.DDX_DESCR " + cEnter
	cQuery += "             	END AS DDX_DESCRS, " + cEnter
	cQuery += "             	DDU_FILORI,DDU.DDU_CODIGO,DDU.DDU_TIPBLQ,DDV.DDV_DESCB,DDU.DDU_NIVBLQ,DDU.DDU_USRBLQ,DDU.DDU_NOMBLQ,DDU.DDU_DATBLQ, " + cEnter
	cQuery += "             	DDU.DDU_HORBLQ,DDU.DDU_USRLIB,DDU.DDU_NOMLIB,DDU.DDU_DATLIB,DDU.DDU_HORLIB,DDU.DDU_MTVLIB AS DDU_MTVLIB,DDU.DDU_STATUS, " + cEnter
	cQuery += "             	DDU.R_E_C_N_O_ AS DDUREC " + cEnter
	cQuery += " FROM        	" +	RetSqlName("DDU") + " DDU " + cEnter //-- Registros De Bloqueios TMS
	cQuery += " INNER JOIN  	" +	RetSqlName("DDX") + " DDX " + cEnter //-- Rotinas X Tip.Lib X Niveis
	cQuery += " ON          	DDX.DDX_FILIAL =  '" + xFilial("DDX") + "' " + cEnter
	cQuery += " AND         	DDX.DDX_ROTINA =  DDU.DDU_ROTINA " + cEnter
	cQuery += " AND         	DDX.D_E_L_E_T_ =  ' ' " + cEnter
	cQuery += " INNER JOIN 	" +	RetSqlName("DDV") + " DDV " + cEnter //-- Rotinas X Bloqueios TMS
	cQuery += " ON 			DDV.DDV_FILIAL =  '" + xFilial("DDV") + "' " + cEnter
	cQuery += " AND 			DDV.DDV_ROTINA =  DDU.DDU_ROTINA " + cEnter
	cQuery += " AND 			DDV.DDV_CODBLQ =  DDU.DDU_TIPBLQ " + cEnter
	cQuery += " AND 			DDV.D_E_L_E_T_ =  ' ' " + cEnter
	cQuery += " WHERE       	DDU.DDU_FILIAL =  '" + xFilial("DDU") + "' " + cEnter
	cQuery += " AND         	DDU.DDU_ROTINA BETWEEN '" + MV_PAR04 + "' AND '" + MV_PAR05 + "' " + cEnter
	cQuery += " AND         	DDU.DDU_DATBLQ BETWEEN '" + DtoS(MV_PAR02) + "' AND '" + DtoS(MV_PAR03) + "' " + cEnter

	//-- Define Status Do Registro
	If MV_PAR01 == 2
		cQuery += " AND         DDU.DDU_STATUS =  '1' " + cEnter //-- Bloqueados
	ElseIf	MV_PAR01 == 3
		cQuery += " AND         DDU.DDU_STATUS =  '2' " + cEnter //-- Em Aberto
	EndIf

	cQuery += " AND         DDU.D_E_L_E_T_ =  ' ' " + cEnter
	cQuery += " AND         EXISTS (    SELECT      0 " + cEnter
	cQuery += "                         FROM        " +	RetSqlName("DDV") + " DDV, " + cEnter //-- Rotinas X Cod.Bloqueios
	cQuery += "                                     " +	RetSqlName("DDX") + " DDX, " + cEnter //-- Rotinas X Tip.Lib X Niveis
	cQuery += "                                     " +	RetSqlName("DDY") + " DDY  " + cEnter //-- Rotinas X Tip.Lib X Niveis
	cQuery += "                         WHERE       DDX.DDX_FILIAL   =  '" + xFilial("DDX") + "' " + cEnter
	cQuery += "                         AND         DDX.DDX_ROTINA   =  DDV.DDV_ROTINA " + cEnter
	cQuery += "                         AND         DDX.D_E_L_E_T_   =  ' ' " + cEnter
	cQuery += "                         AND         DDY.DDY_FILIAL   =  '" + xFilial("DDY") + "' " + cEnter
	cQuery += "                         AND         DDY.DDY_USUARI   =  '" + __cUserId + "' " + cEnter
	cQuery += "                         AND         DDY.DDY_ROTINA   =  DDU.DDU_ROTINA " + cEnter
	cQuery += "                         AND         DDY.DDY_ROTINA   =  DDV.DDV_ROTINA " + cEnter
	cQuery += "                         AND         DDY.DDY_STATUS   =  '1' " + cEnter
	cQuery += "                         AND         (((DDY.DDY_NIVEL =  DDU.DDU_NIVBLQ) AND NOT EXISTS ( SELECT  0 " + cEnter
	cQuery += "                                                                                          FROM    " +	RetSqlName("DDU") + " DDUX " + cEnter //-- Registros De Bloqueios TMS
	cQuery += "                                                                                          WHERE   DDUX.DDU_FILIAL = '" + xFilial("DDU") + "' " + cEnter
	cQuery += "                                                                                          AND     DDUX.DDU_CHAVE  = DDU.DDU_CHAVE " + cEnter
	cQuery += "                                                                                          AND     DDUX.DDU_INDEX  = DDU.DDU_INDEX " + cEnter
	cQuery += "                                                                                          AND     DDUX.DDU_TIPBLQ = DDU.DDU_TIPBLQ " + cEnter
	cQuery += "                                                                                          AND     DDUX.DDU_NIVBLQ < DDU.DDU_NIVBLQ " + cEnter
	cQuery += "                                                                                          AND     DDUX.DDU_STATUS = '1' " + cEnter
	cQuery += "                                                                                          AND     DDUX.D_E_L_E_T_ = ' ')) " + cEnter
	cQuery += "                                        OR " + cEnter
	cQuery += "                                        (DDX.DDX_TPLIB   =  '2' AND DDY.DDY_TIPLIB = '3') " + cEnter
	cQuery += "                                        OR " + cEnter
	cQuery += "                                        (DDX.DDX_TPLIB   =  '1')) " + cEnter
	cQuery += "                         AND         DDY.DDY_TPBLQ  LIKE ('%' || DDV.DDV_CODBLQ || '%') " + cEnter // Manter Pipe '||' Para Tratamento Da ChangeQuery
	cQuery += "                         AND         DDY.D_E_L_E_T_   =  ' ' " + cEnter
	cQuery += "                         AND         DDV.DDV_FILIAL   =  '" + xFilial("DDV") + "' " + cEnter
	cQuery += "                         AND         DDV.DDV_ROTINA   BETWEEN '" + MV_PAR04 + "' AND '" + MV_PAR05 + "' " + cEnter
	cQuery += "                         AND         DDV.DDV_CODBLQ   =  DDU.DDU_TIPBLQ " + cEnter
	cQuery += "                         AND         DDV.D_E_L_E_T_   =  ' ' " + cEnter
	cQuery += "                     ) " + cEnter

	cQuery := ChangeQuery(cQuery)

	//-- Executa Query
	Processa( {|| Eval(bQuery)}, STR0011+ "...", STR0012 + "...",.F.) // Aguarde... Consultando...

	aEval(DDU->(dbStruct()),{|e| If(e[2] != "C" .And. Alltrim(e[1]) $ Upper(cQuery) , TCSetField(cAliasT,e[1],e[2],e[3],e[4]),Nil)})

	//-- Formata Campo DDU.R_E_C_N_O_
	TcSetField(cAliasT,"DDUREC","N",16,0)

	//-- Le Estrutura Da Query
	aCampos := (cAliasT)->(DbStruct())

	Aadd(aStru, {"DDU_OK","C",2,0}) //-- Campo Para Marcação

	//-- Gera Vetor Estrutura Do Browse
	For nX := 1 To Len(aCampos)

		DbSelectArea("SX3")
		DbSetOrder(2)
		If MsSeek(aCampos[nX,1])
			If aScan(aRestrict,aCampos[nX,1]) == 0
				aAdd(aStru, {SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
			EndIf
		EndIf

	Next nX

	//-- Adiciona Campos Não Existentes No Dicionário
	aAdd(aStru, {"DDUREC","N",16,0})

	cArqTrab := CriaTrab(aStru,.T.) // Nome do arquivo temporario
	cIndTmp1 := Criatrab(,.f.)
	cIndTmp2 := Criatrab(,.f.)

	dbUseArea(.T.,__LocalDriver,cArqTrab,cArqTrab,.F.)

	//--------------------------------------------------------------------------
	//-- Appenda Arquivo Temporário Da Query Para Arquivo Físico
	//--------------------------------------------------------------------------
	DbSelectArea(cAliasT)
	(cAliasT)->(DbGoTop())

	DbSelectArea(cArqTrab)
	Append From &(cAliasT)

	//-- Posiciona no primeiro registro do temporario
	DbSelectArea(cArqTrab)
	DbGotop()

	cChave		:= "DDU_ROTINA + DDU_CODIGO "
	IndRegua(cArqTrab,cIndTmp1,cChave,,, STR0013 + "...")	//"Indexando Registros"

	cChave		:= "DDU_CODIGO "
	IndRegua(cArqTrab,cIndTmp2,cChave,,, STR0013 + "...")	//"Indexando Registros"

	dbClearIndex()
	dbSetIndex(cIndTmp1 + OrdBagExt())
	dbSetIndex(cIndTmp2 + OrdBagExt())

	// Alimenta Vetor Que Irá Excluir Os Indices Ao Final Do Processamento
	aAdd(aIndTmp,cIndTmp1)
	aAdd(aIndTmp,cIndTmp2)

	DbSetOrder(1)

	//--Define as colunas a serem apresentadas na FWMarkBrowse
	For nX := 1 To Len(aStru)

		DbSelectArea("SX3")
		DbSetOrder(2)
		If MsSeek(aStru[nX,1])

			cTab := SubStr(aStru[nX][1],1,At("_",aStru[nX][1]) -1)

			AAdd(aColumns,FWBrwColumn():New())
			aColumns[Len(aColumns)]:SetData( &("{||"+aStru[nX][1]+"}") )
			aColumns[Len(aColumns)]:SetTitle(RetTitle(aStru[nX][1]))
			aColumns[Len(aColumns)]:SetSize(aStru[nX][3])
			aColumns[Len(aColumns)]:SetDecimal(aStru[nX][4])
			aColumns[Len(aColumns)]:SetPicture(PesqPict(cTab,aStru[nX][1]))

		EndIf
	Next nX

	//-- Limpa Variavel Para Reutilização
	aStru := {}

	//-- Vetor De Campos Fora Do Dicionario
	aAdd(aStru,{"DDUREC","DDUREC",16,0,"999,999,999,999"})

	//-- Inclui Na Estrutura Campos Fora Do Dicionário
	For nX := 1 To Len(aStru)

		AAdd(aColumns,FWBrwColumn():New())
		aColumns[Len(aColumns)]:SetData( &("{||"+aStru[nX][1]+"}") )
		aColumns[Len(aColumns)]:SetTitle(aStru[nX][2])
		aColumns[Len(aColumns)]:SetSize(aStru[nX][3])
		aColumns[Len(aColumns)]:SetDecimal(aStru[nX][4])
		aColumns[Len(aColumns)]:SetPicture(aStru[nX][5])

	Next nX

	//-- Fecha Arquivo Temporário
	If Select(cAliasT) > 0
		(cAliasT)->(DbCloseArea())
	EndIf

	RestArea(aArea)

Return({cArqTrab,aColumns,aIndTmp})
//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tmsa029Vis
@autor		: Eduardo Alberti
@descricao	: Rotina Para Visualização Do Registro Da Tabela DDU
@since		: Dec./2014
@using		: Rotina Controle Dos Bloqueios Feitos No Módulo TMS.
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Function Tmsa029Vis()

	Local aArea := GetArea()

	If Select(cAliasMbw) > 0

		DbSelectArea("DDU")
		DDU->(DbGoTo((cAliasMbw)->DDUREC))

		AxVisual('DDU',DDU->(Recno()),2)

	EndIf

	RestArea(aArea)

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc}Tmsa029Leg
@descricao	: Legenda
@author Eduardo Alberti
@since  Dec/2014
@version 11
/*/
//-------------------------------------------------------------------
Function Tmsa029Leg()

	Local aLegenda  := {}
	Local cTitulo   := STR0014 //  "Legenda De Bloqueios"

	AADD(aLegenda,{"BR_VERDE"  		, STR0008	})	// "Liberado"
	AADD(aLegenda,{"BR_VERMELHO" 	, STR0007	})	// "Bloqueado"

	BrwLegenda(cTitulo, STR0014 , aLegenda) // "Legenda De Bloqueios"

Return()
//-------------------------------------------------------------------
/*/{Protheus.doc} TmsDDUMk
Marcacao de um registro
@author Totvs
@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TmsDDUMk(cAliasTRB)

	Local lRet		:= .T.
	Local cMarca	:= oMrkBrowse:cMark
	Local aArea   := GetArea()
	Local nRec    := (cAliasTRB)->(Recno())
	Local nSeq    := 0
	Local cChave  := ""

	If	(cAliasTRB)->DDU_OK == cMarca .And. (cAliasTRB)->DDU_STATUS == '2'

		Help( ,,ProcName(),, STR0015 , 1, 0)	// "Registro Já Liberado!"

		RecLock(cAliasTRB,.f.)
		(cAliasTRB)->DDU_OK := Space(Len((cAliasTRB)->DDU_OK))
		(cAliasTRB)->(MsUnlock())

	Else

		//---------------------------------------------------------------------
		//--  Bloco Para Impedir Que Seja Selecionado Um Nivel Superior
		//--  Sem Liberação Do Nivel Inferior
		//---------------------------------------------------------------------
		nSeq   :=	(cAliasTRB)->DDU_NIVBLQ
		cChave := 	(cAliasTRB)->DDU_ROTINA +;
			(cAliasTRB)->DDU_FILORI +;
			(cAliasTRB)->DDU_CODIGO +;
			(cAliasTRB)->DDU_TIPBLQ

		If (cAliasTRB)->DDU_OK == cMarca  //-- Marcou

			//-- Valida Se Nivel Pode Ser Liberado
			DbSelectArea(cAliasTRB)
			(cAliasTRB)->(DbGoTop())
			While !(cAliasTRB)->(Eof())

				If cChave == 	(cAliasTRB)->DDU_ROTINA +;
						(cAliasTRB)->DDU_FILORI +;
						(cAliasTRB)->DDU_CODIGO +;
						(cAliasTRB)->DDU_TIPBLQ

					If (cAliasTRB)->DDU_OK <> cMarca .And. (cAliasTRB)->DDU_NIVBLQ < nSeq .And. (cAliasTRB)->DDU_STATUS <> '2'
						Help( ,,ProcName(),, STR0030 , 1, 0)	// "Selecione o Nível Inferior Do Bloqueio!"
						lRet := .f.
						Exit
					EndIf
				EndIf

				DbSelectArea(cAliasTRB)
				(cAliasTRB)->(DbSkip())
			EndDo

			If !lRet

				//-- Reposiciona No Registro
				(cAliasTRB)->(DbGoTo(nRec))

				RecLock(cAliasTRB,.f.)
				(cAliasTRB)->DDU_OK := Space(Len((cAliasTRB)->DDU_OK))
				(cAliasTRB)->(MsUnlock())

			EndIf

		Else //-- Desmarcou

			//---------------------------------------------------------------------
			//--  Se Desmarcar Um Nivel, Todos Niveis Inferiores São Desmarcados
			//--  Evitando Liberar Um Nivel Superior Antes Do Inferior.
			//---------------------------------------------------------------------
			DbSelectArea(cAliasTRB)
			(cAliasTRB)->(DbGoTop())
			While !(cAliasTRB)->(Eof())

				If cChave == 	(cAliasTRB)->DDU_ROTINA +;
						(cAliasTRB)->DDU_FILORI +;
						(cAliasTRB)->DDU_CODIGO +;
						(cAliasTRB)->DDU_TIPBLQ

					If (cAliasTRB)->DDU_NIVBLQ > nSeq .And. (cAliasTRB)->DDU_STATUS <> '2'
						RecLock(cAliasTRB,.f.)
						(cAliasTRB)->DDU_OK := Space(Len((cAliasTRB)->DDU_OK))
						(cAliasTRB)->(MsUnlock())
					EndIf
				EndIf

				DbSelectArea(cAliasTRB)
				(cAliasTRB)->(DbSkip())
			EndDo
		EndIf
	EndIf

	RestArea(aArea)

	//-- Reposiciona No Registro
	(cAliasTRB)->(DbGoTo(nRec))

	oMrkBrowse:oBrowse:Refresh()

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} TmsDDUIn
Marcacao de vários registros
@author Totvs
@since 08/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function TmsDDUIn(cAliasTRB)

	Local nReg		:= (cAliasTRB)->(Recno())
	Local cMarca	:= oMrkBrowse:cMark
	Local cNewMk  := ""

	DbSelectArea(cAliasTRB)
	DbGoTop()
	While !(cAliasTRB)->(Eof())
		If (cAliasTRB)->DDU_STATUS <> '2'
			cNewMk := Iif(Empty((cAliasTRB)->DDU_OK),cMarca,Space(Len((cAliasTRB)->DDU_OK)))
			Exit
		EndIf
		(cAliasTRB)->(dbSkip())
	Enddo

	DbSelectArea(cAliasTRB)
	DbGoTop()
	While !(cAliasTRB)->(Eof())
		If (cAliasTRB)->(MsRLock())
			If (cAliasTRB)->DDU_STATUS <> '2'
				(cAliasTRB)->DDU_OK := cNewMk
			EndIf
		Endif
		(cAliasTRB)->(dbSkip())
	Enddo

	(cAliasTRB)->(dbGoto(nReg))

	oMrkBrowse:oBrowse:Refresh(.t.)

Return .T.
//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tmsa029Lib
@autor		: Eduardo Alberti
@descricao	: Libera Bloqueios Da Tabela DDU
@since		: Dec./2014
@using		: Atualização De Bloqueios TMS (Tabela DDU).
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Function Tmsa029Lib()

	Local aArea   := GetArea()
	Local cMarca	:= oMrkBrowse:cMark
	Local cGetMot	:= Space(TamSX3("DDU_MTVLIB")[1])
	Local cDescRot:= ""
	Local nAcao	:= 0
	Local nCount  := 0
	Local oDlgMot
	Local oGroup1
	Local oGroup2
	Local oSay1
	Local oSay2
	Local oGet1
	Local oGet2
	Local oGet3
	Local oGetMot
	Local oSBut
	Local oChkBox
	Local lChkBox	 := .f.
	Local lRet     := .t.
	Local lRespOco := .F.
	Local aExibOco := {}
	Local lGerOco  := .F.
	//-- Inicializa Controle Transacional
	//Begin Transaction

		DbSelectArea(cAliasMbw)
		(cAliasMbw)->(DbGoTop())

		While !(cAliasMbw)->(Eof())

			If (cAliasMbw)->DDU_OK == cMarca

				nCount  ++ // Incremeta Contador De Registros
				cGetMot := Iif(lChkBox,cGetMot,Space(TamSX3("DDU_MTVLIB")[1]))

				//-- Se Motivo Nao Informado, Obriga Digitacao
				While Empty(cGetMot)

					cDescRot := Alltrim((cAliasMbw)->DDU_ROTINA) + " - " + Alltrim((cAliasMbw)->DDX_DESCRS)

					DEFINE MSDIALOG oDlgMot TITLE STR0016 FROM 000, 000  TO 150, 700 PIXEL 										// "Motivo Liberação"

					@ 004, 006 GROUP	oGroup1 TO 032, 343 PROMPT "  " + STR0017 + "  " 	OF oDlgMot PIXEL 						//  "Detalhes Do Registro"
					@ 016, 013 SAY 	oSay1 	PROMPT	STR0018	 				SIZE 023, 009 OF oDlgMot PIXEL 						//  "Rotina: "
					@ 015, 032 MSGET 	oGet1 	VAR 	cDescRot					SIZE 163, 010 OF oDlgMot PIXEL When .f.
					@ 016, 199 SAY 	oSay2 	PROMPT STR0019 	 				SIZE 021, 008 OF oDlgMot PIXEL						//  "Código: "
					@ 015, 221 MSGET 	oGet2 	VAR 	(cAliasMbw)->DDU_CODIGO	SIZE 085, 010 OF oDlgMot PIXEL When .f.

					@ 035, 006 GROUP 	oGroup2 TO 057, 342 PROMPT "  " + STR0016 + "  " 	OF oDlgMot PIXEL 						// "Motivo Liberação  "
					@ 042, 009 MSGET 	oGet3 	VAR 	cGetMot 					SIZE 329, 012	OF oDlgMot PIXEL

					@ 060, 007 CHECKBOX oChkBox VAR lChkBox PROMPT STR0020 SIZE 118, 010 OF oDlgMot COLORS 0, 16777215 PIXEL	// "Utilizar Este Motivo Para Todas Liberações"

					DEFINE SBUTTON oSBut FROM 060, 311 TYPE 01 ACTION ( nAcao := 1 , oDlgMot:End() )	OF oDlgMot ENABLE

					ACTIVATE MSDIALOG oDlgMot CENTERED

					
					If nAcao == 1 .And. Empty(cGetMot)
						Help("",1,"TMSA02902",, STR0035 ,1,0)  // "Obrigatório Informar o Motivo Do Desbloqueio!"
					Else
						Exit
					EndIf
					
				EndDo

				If nAcao == 1 //-- Confirmou
					
					//-- Posiciona Na Tabela DDU Pelo MetaDado
					DbSelectArea("DDU")
					DDU->(DbGoTo((cAliasMbw)->DDUREC))
					
					// Verifica se deve gerar ocorrências automaticas para bloqueio de Falha de descarregamento
					If Tmsa029Cod('99',DDU->DDU_ALIAS,DDU->DDU_CHAVE)
						If (lChkBox .AND. !lResp) .OR. !lChkBox
							If MsgYesNo(STR0040, STR0041 ) //"Deseja Gerar Ocorrência para as Falhas liberadas ?"  ### "Gerar Ocorrência"   
								lGerOco := .T.
								lRespOco := .T.
							Else
								lGerOco := .F.
								lRespOco := .T.
							EndIf	
						EndIf				 	
					EndIf
						
					Begin Transaction
						//-- Tratamento Para Solicitação De Coleta Com Restrição De Crédito
						lRet := .t.
	
						// Utiliza MetaDados da Tabela De Bloqueios Para Localizar Registros
						DbSelectArea(DDU->DDU_ALIAS)
						DbSetOrder(Val(DDU->DDU_INDEX))
						MsSeek(RTrim(DDU->DDU_CHAVE),.f.) // Usa RTrim Para Limpar os Espaços à Direita e Permitir Indexação Sem SoftSeek
						If DDU->DDU_ALIAS == "DT5" .And. DDU->DDU_TIPBLQ == PadR('LC',TamSX3("DDU_TIPBLQ")[1]) //-- Sol. Coleta / Crédito
	
							lRet := TMSA460Lib(.f.) // Ajustado Função TMSA460Lib Para Tratar Variável De Retorno
	
						EndIf
	
						//-- Atualiza Tabela DDU
						If lRet
	
							RecLock("DDU",.f.)
	
							Replace DDU->DDU_STATUS  With "2" // Liberado
							Replace DDU->DDU_USRLIB  With RetCodUsr()
							Replace DDU->DDU_NOMLIB  With UsrFullName(RetCodUsr())
							Replace DDU->DDU_DATLIB  With MsDate()
							Replace DDU->DDU_HORLIB  With Substr(Time(),1,5)
							Replace DDU->DDU_MTVLIB  With cGetMot
	
							DDU->(MsUnlock())
	
							//-- Atualiza Temporário Da FwMarkBrowse
							DbSelectArea(cAliasMbw)
							RecLock(cAliasMbw,.f.)
	
							Replace (cAliasMbw)->DDU_OK      With Space(Len((cAliasMbw)->DDU_OK))
							Replace (cAliasMbw)->DDU_STATUS  With "2" // Liberado
							Replace (cAliasMbw)->DDU_USRLIB  With RetCodUsr()
							Replace (cAliasMbw)->DDU_NOMLIB  With UsrFullName(RetCodUsr())
							Replace (cAliasMbw)->DDU_DATLIB  With MsDate()
							Replace (cAliasMbw)->DDU_HORLIB  With Substr(Time(),1,5)
							Replace (cAliasMbw)->DDU_MTVLIB  With cGetMot
	
							(cAliasMbw)->(MsUnlock())
	
							//-------------------------------------------------------------------
							//-- Rotina Que Libera o Registro Objeto Do Bloqueio Em Sua Tabela Base.
							//-------------------------------------------------------------------
							Tmsa029Obj(DDU->DDU_ALIAS,DDU->DDU_CHAVE,@lGerOco,@aExibOco)
	
						EndIf
					
					End Transaction
					
					// Exibe as Ocorrências Geradas
					If Len(aExibOco) > 0
						A029OcoGer(aExibOco)
					EndIf
				EndIf
			EndIf

			DbSelectArea(cAliasMbw)
			(cAliasMbw)->(DbSkip())
		EndDo

	//-- Finaliza Controle Transacional
	//End Transaction

	If nCount == 0
		Help( ,, ProcName(),, STR0029 , 1, 0) // "Marque os itens e confirme para efetuar a liberação"
	EndIf

	//-- Atualiza FWMarkBrowse Conforme Registros Liberados
	oMrkBrowse:Refresh()

	RestArea(aArea)

Return()
//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tmsa029Obj
@autor		: Eduardo Alberti
@descricao	: Verifica Se Registro da Tabela DDU Está Totalmente Liberada e Atualiza o Objeto Do Bloqueio
@since		: Jan./2015
@using		: Atualização De Bloqueios TMS (Tabela DDU).
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Function Tmsa029Obj(cAliasObj,cChave,lGerOco,aExibOco)

	Local aArea   	 := GetArea()
	Local lRet		 := .f.
	Local cQuery  	 := ""
	Local cAliasTmp	 := GetNextAlias()
	Local cAliasTmp1	:= ""
	Local cAliasTmp2 := ""
	Local lINTVENT	 := SuperGetMv( "MV_INTVENT" , .F. , .F. ) .AND. AliasIndic("DDR")	// Habilita a integração das etiquetas geradas com o PACK LOCATOR
	Local nTotReg	 := 0
	Local cRet		 := ""
	Local cChaveObj	 := ""
	Local cTipBlq		:= "'RR', 'CR'"   //RRE e Incompatibilidade de Produtos
	Local lAtuAcao 	 := .F.
	Local aRecDTA	 := {}
	Local aOcoGer 	 := {} 
	Local cFilOco 	 := ""
	Local cNumOco	 := "" 		
	
	cAliasObj := PadR(cAliasObj,TamSX3("DDU_ALIAS")[1])
	cChave    := PadR(cChave   ,TamSX3("DDU_CHAVE")[1])

	// Determina Se Existe o Registro e Se Está Liberado
	cQuery := " SELECT      COUNT(*) AS TOTAL, "
	cQuery += "             SUM(CASE "
	cQuery += "                 WHEN DDU_STATUS = '2' THEN 1 "
	cQuery += "                 ELSE 0 "
	cQuery += "                 END) AS LIBERADOS "
	cQuery += " FROM        "  + RetSqlName("DDU") + " DDU "
	cQuery += " WHERE       DDU.DDU_FILIAL =  '" + xFilial("DDU") 	+ "' "
	cQuery += " AND         DDU.DDU_ALIAS  =  '" + cAliasObj 		+ "' "
	cQuery += " AND         DDU.DDU_CHAVE  =  '" + cChave 			+ "' "
	cQuery += " AND         DDU.D_E_L_E_T_ =  ' ' "

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTMP)

	DbSelectArea(cAliasTMP)
	(cAliasTMP)->(DbGoTop())

	If (cAliasTMP)->TOTAL > 0 .And. (cAliasTMP)->TOTAL == (cAliasTMP)->LIBERADOS

		// Se Tudo Liberado, Posiciona No Objeto e Atualiza Status Para "Liberado"
		DbSelectArea("DDU")
		DbSetOrder(2)
		MsSeek(xFilial("DDU") + cAliasObj + cChave )

		// Utiliza MetaDados da Tabela De Bloqueios Para Localizar Registros
		DbSelectArea(DDU->DDU_ALIAS)
		DbSetOrder(Val(DDU->DDU_INDEX))
		MsSeek(RTrim(DDU->DDU_CHAVE),.f.) // Usa RTrim Para Limpar os Espaços à Direita e Permitir Indexação Sem SoftSeek
		cChaveObj := RTrim(DDU->DDU_CHAVE)

		DbSelectArea(cAliasObj)
		While !(cAliasObj)->(Eof()) .And. (cChaveObj == Substr(&((cAliasObj)->(IndexKey((cAliasObj)->(IndexOrd())))),1,Len(cChaveObj)))   			

			Do Case
			Case DDU->DDU_ALIAS == "DTP" //-- Lote NFs (Processamento TMSA200)

				RecLock("DTP",.f.)
				Replace DTP->DTP_STATUS With "2" // Liberado
				DTP->(MsUnlock())

				lRet := .t.

			Case DDU->DDU_ALIAS == "DUC" //-- Bloqueios De Viagem (TMSA140)

				RecLock("DUC",.f.)
				Replace DUC->DUC_STATUS With "2" // Liberado
				Replace DUC->DUC_DATLIB With dDataBase
				Replace DUC->DUC_HORLIB With StrTran(Left(Time(),5), ":", "")
				Replace DUC->DUC_USER   With RetCodUsr()
				DUC->(MsUnlock())

				lRet := .t.
				//-- Tratamento Para Integração Venture
				If lINTVENT .And. FindFunction('IntSolConf') .AND. FindFunction('TMSLotDDR')
					
					DbSelectArea("DTQ")
					DbSetOrder(2)
					If MsSeek(xFilial("DTQ") + DDU->DDU_FILORI + PadR(DDU->DDU_CODIGO,TamSX3("DTQ_VIAGEM")[1]),.f.)
					
						If  DTQ->(FieldPos("DTQ_CNFCOL"))>0
						
							If DTQ->DTQ_CNFCOL == "1"
								 // Verifica Se Existe Bloqueio De Etiquetas Para o Registro ( 98->FALHA CARREGAMENTO )
								If Tmsa029Cod('98',cAliasObj,cChave)
									//-- Efetua a Atualização do Status De Todas as Etiquetas (DDR) Do Lote.
									TMSLotDDR( DDU->DDU_FILORI ,Nil, '8' , 'D', PadR(DDU->DDU_CODIGO,TamSX3("DTQ_VIAGEM")[1]) )
									
									//Efetiva Carregamento
									aRecDTA :=  {}
									aRecDTA := IntDtaRec(DDU->DDU_FILORI,PadR(DDU->DDU_CODIGO,TamSX3("DTQ_VIAGEM")[1]),"CC",.T.)
									If Len(aRecDTA) > 0
										 IntEftCar(DDU->DDU_FILORI,PadR(DDU->DDU_CODIGO,TamSX3("DTQ_VIAGEM")[1]),aRecDTA,.T.)
									EndIf
								EndIf
							  	
							  	// Verifica Se Existe Bloqueio De Etiquetas Para o Registro ( 99->FALHA DESCARREGAMENTO )
								If Tmsa029Cod('99',cAliasObj,cChave)
																		
									
									aRecDTA :=  {}
									// Recupera os Itens que serão descarregados
									aRecDTA := IntDtaRec(DDU->DDU_FILORI,PadR(DDU->DDU_CODIGO,TamSX3("DTQ_VIAGEM")[1]),"CD",.T.)
									If Len(aRecDTA) > 0
										 									 
										 If lGerOco
										 	
										 	// Gera Ocorrencias Automaticas
										 	aOcoGer := IntColGOco(DDU->DDU_FILORI,PadR(DDU->DDU_CODIGO,TamSX3("DTQ_VIAGEM")[1]),"C")
										 
										 	If Len(aOcoGer) > 0 .AND. Empty(aOcoGer[3])
										 		AADD(aExibOco,{aOcoGer[1],aOcoGer[2],DDU->DDU_FILORI,PadR(DDU->DDU_CODIGO,TamSX3("DTQ_VIAGEM")[1]) })
										 	Else
										 		Help( ,,ProcName(),, STR0046 , 1, 0) //"Problema ao Gerar Ocorrência" 
										 	EndIf
										 
										 EndIf
										 
										 //-- Efetua a Atualização do Status De Todas as Etiquetas (DDR) Do Lote.
										 TMSLotDDR( DDU->DDU_FILORI ,Nil, 'C' , 'E', PadR(DDU->DDU_CODIGO,TamSX3("DTQ_VIAGEM")[1]),,cFilOco,cNumOco)
										 
										 //Efetiva Descarregamento
										 IntEftDes(DDU->DDU_FILORI,PadR(DDU->DDU_CODIGO,TamSX3("DTQ_VIAGEM")[1]),aRecDTA,,,,,.T.)
										 
									EndIf
								EndIf
			
								lCar029 := .t.
								DbSelectArea("DTQ")
								DbSetOrder(1)
								MsSeek(xFilial("DTQ") + PadR(DDU->DDU_CODIGO,TamSX3("DTQ_VIAGEM")[1]))
			
								//Verifica Solicitacoes de Carregamento
								aRecDTA :=  {}
								aRecDTA := IntDtaRec(DDU->DDU_FILORI,PadR(DDU->DDU_CODIGO,TamSX3("DTQ_VIAGEM")[1]),"SC",.F.)
								If Len(aRecDTA) > 0
									IntSolConf("C",DDU->DDU_FILORI,PadR(DDU->DDU_CODIGO,TamSX3("DTQ_VIAGEM")[1]),aRecDTA)
								EndIf
								
								//Verifica Solicitacoes de Descarregamento
								aRecDTA :=  {}
								aRecDTA := IntDtaRec(DDU->DDU_FILORI,PadR(DDU->DDU_CODIGO,TamSX3("DTQ_VIAGEM")[1]),"SD",.F.)
								If Len(aRecDTA) > 0
									IntSolConf("D",DDU->DDU_FILORI,PadR(DDU->DDU_CODIGO,TamSX3("DTQ_VIAGEM")[1]),aRecDTA)
								EndIf
							EndIf
							
						EndIf
						
					EndIf
	             
				EndIf

			Case DDU->DDU_ALIAS == "DT5" //-- Sol. Coleta (TMSA460)

					TMSA460Lib(.t.,.t.) //-- Param1 - Libera DT5, Param2 - Muda Para Modo Auto (Blind)

			Case DDU->DDU_ALIAS == "DT4" //-- Cotação De Frete (TMSA040)

				RecLock('DT4',.F.)
				If !Empty(DT4->DT4_CLIDEV) .And. !Empty(DT4->DT4_CLIREM) .And. !Empty(DT4->DT4_CLIDES)
					DT4->DT4_STATUS := StrZero( 3, Len( DT4->DT4_STATUS ) )   //Aprovada
				Else
					DT4->DT4_STATUS := StrZero( 1, Len( DT4->DT4_STATUS ) )   //Pendente
				EndIf 	
				MsUnLock()

				//-- Ponto de entrada apos a liberacao da cotacao.
				If  ExistBlock("TM040LIB")
					// Carrega As variáveis De Memória Para Compatibilizar
					// Com o Mesmo Ponto de Entrada Existente No TmsA040
					RegToMemory('DT4', .F., .F. )
					ExecBlock("TM040LIB",.F.,.F.)
				EndIf
			
			Case DDU->DDU_ALIAS == "DDR" //-- Etiquetas / Integração Venture

				//-- Determina Se Na Tabela DDU Ainda Existem Bloqueios Para o Lote Posicionado 
				cQuery := ""
				cQuery += " SELECT      DDU.R_E_C_N_O_ "
				cQuery += " FROM        "  + RetSqlName("DDU") + " DDU "
				cQuery += " WHERE       DDU.DDU_FILIAL = '" + xFilial("DDU") 	+ "' "
				cQuery += " AND         DDU.DDU_ALIAS  = 'DDR' "
				cQuery += " AND         DDU.DDU_STATUS = '1' " //-- Bloqueado
				cQuery += " AND EXISTS (SELECT      0 "
				cQuery += "             FROM        "  + RetSqlName("DDR") + " DDR "
				cQuery += "             WHERE       DDR.DDR_FILIAL = '" + xFilial("DDR")  + "' "
				cQuery += "             AND         DDR.DDR_FILNFC = '" + DDR->DDR_FILNFC + "' "
				cQuery += "             AND         DDR.DDR_LOTNFC = '" + DDR->DDR_LOTNFC + "' "
				cQuery += "             AND         DDR.D_E_L_E_T_ = ' ' "
				cQuery += "             AND         RTRIM(DDR.DDR_FILIAL || DDR.DDR_FILORI || DDR.DDR_NUMNFC || DDR.DDR_SERNFC || DDR.DDR_LOTNFC) = RTRIM(DDU.DDU_CHAVE)) "
				cQuery += " AND         DDU.D_E_L_E_T_ = ' ' "

				cQuery := ChangeQuery(cQuery)
				
				cAliasTMP2 := GetNextAlias()

				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTMP2)

				DbSelectArea(cAliasTMP2)
				(cAliasTMP2)->(DbGoTop())
				
				(cAliasTMP2)->(dbEval({|| nTotReg++ }))
				
				//-- Posiciona Lote NFs Cliente
				DbSelectArea("DTP")
				DbSetOrder(1)
				If MsSeek(xFilial("DTP") + DDR->DDR_LOTNFC, .F. )

					/* Status Tabela DDR
					1 - "Aguardando Conferência NF"
					2 - "Em Conferência"
					3 - "Conferido NF"
					4- 	"Falha Conferência NF"
					*/

					//-- Efetua a Atualização do Status De Todas as Etiquetas (DDR) Do Lote e NF Informada
					TMSLotDDR( DDR->DDR_FILNFC , DDR->DDR_LOTNFC , '4' , '3' , '' , {DDR->DDR_NUMNFC,DDR->DDR_SERNFC} )
	
					If nTotReg == 0
							cRet := ""
							If TmsStaDDR(DDR->DDR_FILORI,DDR->DDR_LOTNFC,"1,2,4",@cRet)
							
								//-- Se Houverem Etiquetas Bloqueadas, Bloqueia DTP
								If '4' $ cRet
									TMSAtuLote( DDR->DDR_FILNFC , DDR->DDR_LOTNFC, .F., {{"DTP_STATUS", "7"}} ) //-- Erro Conferencia Etiqueta
								ElseIf '1' $ cRet .Or. '2' $ cRet
									TMSAtuLote( DDR->DDR_FILNFC , DDR->DDR_LOTNFC, .F., {{"DTP_STATUS", "6"}} ) //-- Aguardando Conferencia
								Else
									//-- Atualiza o Status do Lote (DTP)
									TmsAtuLote( DDR->DDR_FILNFC , DDR->DDR_LOTNFC )
								EndIf
							Else
	
								//-- Libera Lote NFs Cliente
								RecLock("DTP",.f.)
								Replace DTP->DTP_STATUS With "2" // Liberado
								DTP->(MsUnlock())
							
							EndIf
							
						lRet := .t.
					EndIf	
				EndIf 
				
				//-- Fecha Arquivo Temporario
				If Select(cAliasTMP2) > 0
					(cAliasTMP2)->(DbCloseArea())
				EndIf
			EndCase
			DbSelectArea(cAliasObj)
			(cAliasObj)->(DbSkip()) 
		
		EndDo
	Else
		If (cAliasTMP)->TOTAL > (cAliasTMP)->LIBERADOS 
			If cAliasObj == 'DT4' .Or. cAliasObj == 'DT5'  //Cotação de Frete ou Solicitacao Coleta
				cAliasTMP1	:= GetNextAlias()
				
				// Verifica se existe itens pendentes para liberacao diferentes de RRE e Incompatibilidade
				cQuery := " SELECT      COUNT(*) AS TOTAL "
				cQuery += " FROM        "  + RetSqlName("DDU") + " DDU "
				cQuery += " WHERE       DDU.DDU_FILIAL =  '" + xFilial("DDU") 	+ "' "
				cQuery += " AND         DDU.DDU_ALIAS  =  '" + cAliasObj 		+ "' "
				cQuery += " AND         DDU.DDU_CHAVE  =  '" + cChave 			+ "' "
				cQuery += " AND         DDU.DDU_TIPBLQ  NOT IN  ( "+ cTipBlq + " )"
				cQuery += " AND         DDU.DDU_STATUS =  '1' "
				cQuery += " AND         DDU.D_E_L_E_T_ =  ' ' "
				cQuery := ChangeQuery(cQuery)
				dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAliasTMP1)
				If (cAliasTMP1)->(!Eof())
					If (cAliasTMP1)->TOTAL > 0
						DbSelectArea(cAliasObj)
						DbSetOrder(1)
						If MsSeek(RTrim(cChave),.f.)
							If cAliasObj == 'DT4'
								RecLock('DT4',.F.)
								DT4->DT4_STATUS := StrZero( 2, Len( DT4->DT4_STATUS ) )  //Bloqueado
								MsUnLock()
							Else
								RecLock('DT5',.F.)
								DT5->DT5_STATUS := StrZero( 6, Len( DT5->DT5_STATUS ) )  //Bloqueado
								MsUnLock()
							EndIf	
						EndIf	
					EndIf
				EndIf
				
				(cAliasTMP1)->(DbCloseArea())
			EndIf	
		EndIf
	EndIf

	//-- Fecha Arquivo Temporario
	If Select(cAliasTMP) > 0
		(cAliasTMP)->(DbCloseArea())
	EndIf

	RestArea(aArea)

Return(lRet)
//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tmsa029Cod
@autor		: Eduardo Alberti
@descricao	: Pesquisa Dentro Da Tabela De Bloqueios 'DDU' Se Existe Um Determinado Código De Bloqueio
@since		: May./2015
@using		: Atualização De Bloqueios TMS (Tabela DDU).
@review	:

Argumentos	: cCodBlq		<Caracter> Código De Bloqueio a Ser Pesquisado
              cAliasObj	<Caracter> Alias Do Bloqueio a Ser Pesquisado
              cChave		<Caracter> Chave De Indexação Da Pesquisa
/*/
//-------------------------------------------------------------------------------------------------
Function Tmsa029Cod(cCodBlq,cAliasObj,cChave)

	Local aArea 	:= GetArea()
	Local aArDDU	:= DDU->(GetArea())
	Local lRet    := .f.

	cCodBlq	:= PadR(cCodBlq  ,TamSX3("DDU_TIPBLQ")[1])
	cAliasObj	:= PadR(cAliasObj,TamSX3("DDU_ALIAS")[1])
	cChave		:= PadR(cChave   ,TamSX3("DDU_CHAVE")[1])

	// Verifica Se Existe Bloqueio
	DbSelectArea("DDU")
	DbSetOrder(2)
	MsSeek(xFilial("DDU") + cAliasObj + cChave )

	While DDU->(!Eof()) .And. (DDU->(DDU_ALIAS + DDU_CHAVE) == cAliasObj + cChave)

		If DDU->DDU_TIPBLQ == cCodBlq
			lRet := .t.
			Exit
		EndIf

		DDU->(DbSkip())
	EndDo

	RestArea(aArDDU)
	RestArea(aArea)

Return(lRet)
//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tmsa029Blq
@autor		: Eduardo Alberti
@descricao	: Rotina Padrao Para Tratamento De Bloqueios TMS Na Tabela DDU (Inclusão,Exclusão,Alteração,Verificação De Desbloqueio)
@since		: Dec./2014
@using		: Atualização De Bloqueios TMS (Tabela DDU).
@review	:

Argumentos	: nOpc		<Numérico> Incl/Alt/Excl (Obrigatória) [3 = Incluir, 4 = Alterar, 5 = Excluir]
              cRotina	<Caracter> Nome Da Rotina (Obrigatória)
              cTipBlq	<Caracter> Código De Bloqueio (Motivo)
              cFilOri	<Caracter> Código Da Filial Origem
              cTab		<Caracter> Código Da Tabela Base De Bloqueio
              cInd		<Caracter> Numero do Índice De Localização Do Registro
              cChave	<Caracter> Chave De Indexação Do Registro Bloqueado
              cCod		<Caracter> Código Que Será Apresentado Ao Usuário Para Identificação Do Registro
              cDetalhe <Caracter> Detalhes Adicionais a Respeito Do Bloqueio
              nOpcRot  <Numerico> Opcao da Rotina [3 = Incluir, 4 = Alterar, 5 = Excluir]
                                   Utilizado para controle da exclusao da DDU

/*/
//-------------------------------------------------------------------------------------------------
Function Tmsa029Blq(nOpc,cRotina,cTipBlq,cFilOri,cTab,cInd,cChave,cCod,cDetalhe,nOpcRot)

	Local aArea      := GetArea()
	Local cUser      := __cUserId
	Local cUName     := UsrFullName(__cUserId)
	Local dData      := MsDate()
	Local cHora      := Substr(Time(),1,5)
	Local xRet       := .F.
	Local nI         := 0
	Local nSeq       := 0
	Local nCount     := 0
	Local nTotReg    := 0
	Local cQuery	   := ""
	Local cAliasT    := GetNextAlias()
	Local bQuery     := {|| Iif(Select(cAliasT) > 0, (cAliasT)->(dbCloseArea()), Nil) , dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T.), dbSelectArea(cAliasT), (cAliasT)->(dbEval({|| nTotReg++ })), (cAliasT)->(dbGoTop())  }

	Default cDetalhe := ""
	Default cTipBlq  := ""
	Default nOpcRot  := nOpc
	
	//-- Inicializa Controle De Sequence
	Begin Sequence

		If nOpc == 3 .Or. nOpc == 4  //-- Incluir / Alterar

			cTipBlq	:= PadR(cTipBlq,TamSX3("DDV_CODBLQ")[1])
			cRotina	:= PadR(cRotina,TamSX3("DDX_ROTINA")[1])

			//-- Determina Regra De Gravação Dos Registros
			cQuery += " SELECT      	DDX.DDX_ROTINA,DDX.DDX_TPLIB,DDX.DDX_NIVEIS,DDX.R_E_C_N_O_ AS DDXREC, "
			cQuery += " 				DDV.DDV_CODBLQ,DDV.R_E_C_N_O_ AS DDVREC "
			cQuery += " FROM        	" +	RetSqlName("DDX") + " DDX "	//-- Rotinas X Tip.Lib X Niveis
			cQuery += " INNER JOIN  	" +	RetSqlName("DDV") + " DDV "	//-- Rotinas X Bloqueios
			cQuery += " ON          	DDV.DDV_FILIAL      =  '" + xFilial("DDV") + "' "
			cQuery += " AND         	DDV.DDV_ROTINA      =  DDX.DDX_ROTINA "
			cQuery += " AND         	DDV.DDV_CODBLQ      =  '" + cTipBlq + "' "
			cQuery += " AND         	DDV.D_E_L_E_T_      =  ' ' "
			cQuery += " WHERE       	DDX.DDX_FILIAL      =  '" + xFilial("DDX") + "' "
			cQuery += " AND         	DDX.DDX_ROTINA      =  '" + cRotina + "' "
			cQuery += " AND         	DDX.DDX_ATIVO       =  '1' "
			cQuery += " AND         	DDX.D_E_L_E_T_      =  ' ' "

			cQuery := ChangeQuery(cQuery)

			//-- Executa Query
			Processa( {|| Eval(bQuery)}, STR0011+ "...", STR0012 + "...",.F.) // Aguarde... Consultando...

			aEval(DDX->(dbStruct()),{|e| If(e[2] != "C" .And. Alltrim(e[1]) $ Upper(cQuery) , TCSetField(cAliasT,e[1],e[2],e[3],e[4]),Nil)})

			TcSetField(cAliasT,"DDVREC","N",16,0)
			TcSetField(cAliasT,"DDXREC","N",16,0)

			DbSelectArea(cAliasT)
			(cAliasT)->(DbGoTop())

			//-- Inicia a Gravação Da Tabela DDU
			If !Empty((cAliasT)->DDX_ROTINA)

				//-- Posiciona Nas Tabelas Base Para Tratamento Do Campo DDX_REGRA
				DbSelectArea("DDV")
				DDV->(DbGoTo((cAliasT)->DDVREC))

				DbSelectArea("DDX")
				DDX->(DbGoTo((cAliasT)->DDXREC))

				If Empty(DDX->DDX_REGRA) .Or. &(Upper(Alltrim(DDX->DDX_REGRA)))

					nLoop := Iif((cAliasT)->DDX_TPLIB == '1',1,(cAliasT)->DDX_NIVEIS)

					//-- Inicializa Controle Transacional
					Begin Transaction

						//-- Exclui Registros Antigos Caso Existam
						If !(Tmsa029Exc(cTab,cChave,cInd,cTipBlq,cFilOri,cRotina,nOpcRot))
							DisarmTransaction()
							Break
						EndIf

						nSeq   := 1
						nCount := 0

						For nI := 1 To nLoop

							//-- Somente Cria Nivel Quando Existe Liberador Para Tal
							If Tmsa029Niv(cRotina,cTipBlq,nI)

								DbSelectArea("DDU")
								RecLock("DDU",.T.)

								Replace	DDU_FILIAL		With xFilial("DDU")
								Replace	DDU_FILORI		With cFilOri
								Replace	DDU_CODIGO		With cCod
								Replace	DDU_SEQ 		With StrZero(nSeq,TamSX3("DDU_SEQ")[1])
								Replace	DDU_ROTINA		With cRotina
								Replace	DDU_STATUS		With '1' // Bloqueado
								Replace	DDU_TIPBLQ		With cTipBlq
								Replace	DDU_NIVBLQ		With nI
								Replace	DDU_USRBLQ		With cUser
								Replace	DDU_NOMBLQ		With cUName
								Replace	DDU_DATBLQ		With dData
								Replace	DDU_HORBLQ		With cHora
								Replace	DDU_DETALH		With cDetalhe
								Replace	DDU_ALIAS 		With cTab
								Replace	DDU_CHAVE 		With cChave
								Replace	DDU_INDEX		With cInd

								DDU->(MsUnlock())

								nSeq ++   // Incrementa Sequencial De Gravação
								nCount ++ // Controla Gravação Registros

							EndIf

						Next nI

					//-- Finaliza Controle Transacional
					End Transaction
				EndIf
			EndIf

			//-- Se Houveram Gravações Confirma Retorno
			If nCount > 0
				xRet := .t.
			EndIf

		ElseIf nOpc == 5 //-- Excluir

			//-- Exclui Registros Caso Existam
			If !(Tmsa029Exc(cTab,cChave,cInd,cTipBlq,cFilOri,cRotina,nOpcRot))
				Break
			EndIf

		ElseIf nOpc == 9 //-- Verificação

			//Tmsa029Blq( 9  ,'TMSA200', 'CR'  ,DTP->DTP_FILORI, 'DTP' , '1' ,DTP->(DTP_FILIAL + DTP_LOTNFC), DTP->DTP_LOTNFC , "" )

			cQuery := ""
			cQuery += " SELECT      	COUNT(DDU_SEQ) AS QTITENS, "
			cQuery += "             	SUM( CASE WHEN DDU_STATUS = '1' THEN 1 ELSE 0 END ) AS QTBLQ "
			cQuery += " FROM        	" +	RetSqlName("DDU") + " DDU "	//-- Bloqueios TMS
			cQuery += " WHERE       	DDU.DDU_FILIAL      =  '" + xFilial("DDU") + "' "
			cQuery += " AND         	DDU.DDU_ALIAS       =  '" + Upper(PadR(cTab,TamSX3("DDU_ALIAS")[1]))	+ "' "
			cQuery += " AND         	DDU.DDU_CHAVE       =  '" + PadR(cChave,TamSX3("DDU_CHAVE")[1]) 		+ "' "
			If !Empty(cTipBlq)
				cQuery += " AND     	DDU.DDU_TIPBLQ      =  '" + PadR(cTipBlq,TamSX3("DDU_TIPBLQ")[1]) 		+ "' "
			EndIf
			cQuery += " AND         	DDU.D_E_L_E_T_      =  ' ' "

			cQuery := ChangeQuery(cQuery)

			//-- Executa Query
			Processa( {|| Eval(bQuery)}, STR0011+ "...", STR0012 + "...",.F.) // Aguarde... Consultando...

			TcSetField(cAliasT,"QTITENS","N",8,0)
			TcSetField(cAliasT,"QTBLQ"  ,"N",8,0)

			DbSelectArea(cAliasT)
			(cAliasT)->(DbGoTop())

			If (cAliasT)->QTITENS == 0
				xRet := "N" //.t.	// Nao Existe Registro De Bloqueio
			ElseIf (cAliasT)->QTITENS ==  (cAliasT)->QTBLQ
				xRet := "B" //.t.	// Bloqueado Totalmente
			ElseIf	((cAliasT)->QTITENS >  (cAliasT)->QTBLQ) .And. ((cAliasT)->QTBLQ > 0 )
				xRet := "P" //.f.	// Parcialmente Liberado
			ElseIf	((cAliasT)->QTITENS >  0 ) .And. ((cAliasT)->QTBLQ == 0 )
				xRet := "L" //   	// Liberado Totalmente
			EndIf

		EndIf

	//-- Finaliza Controle De Sequence
	End Sequence

	//-- Fecha Arquivo Temporário
	If Select(cAliasT) > 0
		(cAliasT)->(DbCloseArea())
	EndIf

	RestArea(aArea)

Return(xRet)
//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tmsa029Exc
@autor		: Eduardo Alberti
@descricao	: Exclui Registro De Bloqueios Da Tabela DDU Conforme Parametros Informados.
@since		: Dec./2014
@using		: Atualização De Bloqueios TMS (Tabela DDU).
@review	:

Argumentos	: cTab		<Carácter> Nome Da Tabela Referencia (Obrigatório)
              cChave	<Carácter> Chave Indexação Da Tabela (Obrigatório)
              cInd		<Carácter> Indice Da Chave Indexação
              cTipBlq	<Carácter> Código De Bloqueio Do Registro
              cFilOri  <Caracter> Filial Origem
              cRotina  <Caracter> Nome da Rotina
              nOpcRot  <Numerico> Opcao da Rotina [3 = Incluir, 4 = Alterar, 5 = Excluir]
                                   Utilizado para controle da exclusao da DDU 

/*/
//-------------------------------------------------------------------------------------------------
Function Tmsa029Exc(cTab,cChave,cInd,cTipBlq,cFilOri,cRotina,nOpcRot)

	Local aArea     := GetArea()
	Local lRet      := .t.
	Local lTmsBlVg  := SuperGetMV( 'MV_TMSBLVG',, .F.) 
	
	Default cTab    := ''
	Default cChave  := ''
	Default cInd    := ''
	Default cTipBlq := ''
	Default cFilOri := ''
	Default cRotina := 'TMSA140'
	Default nOpcRot := 5   //Excluir
	
	cTab    := PadR(cTab   ,TamSX3("DDU_ALIAS" )[1])
	cChave  := PadR(cChave ,TamSX3("DDU_CHAVE" )[1])
	cInd    := PadR(cInd   ,TamSX3("DDU_INDEX" )[1])
	cTipBlq := PadR(cTipBlq,TamSX3("DDU_TIPBLQ")[1])
	cFilOri := PadR(cFilOri,TamSX3("DDU_FILORI")[1])

	Begin Sequence

		// Na operacao de Exclusao da Rotina, sempre excluir.
		If nOpcRot <> 5 .And. !lTmsBlVg // Tratamento Do Parâmetro MV_TMSBLVG Para Viagens (Não Exclui Liberações).
			If (cTab == "DUC" .And. cRotina == "TMSA140") .Or. (cTab == "DTQ" .And. cRotina == "TMSA310")
				If Tmsa029Blq( 9  ,cRotina,Iif(!Empty(cTipBlq),cTipBlq,''),cFilOri,cTab,cInd,cChave,'','',nOpcRot ) == 'L' // Liberado
					lRet := .f.
					Break
				EndIf	
			EndIf
		EndIf

		If cTab <> Nil .And. cChave <> Nil .And. cInd <> Nil

			//-- Exclui Registros Antigos Caso Existam
			cQuery := ""

			//-- Define o Tipo De Exclusão Da Tabela DDU (.t. = Deleção Fisica. .f. = Deleção Lógica)
			If SuperGetMV("MV_DELDDU",.F.,.F.)
				cQuery += " UPDATE	" + RetSqlName("DDU") + " "
				cQuery += " SET		D_E_L_E_T_ 	= '*', "
				cQuery += " 			R_E_C_D_E_L_	= R_E_C_N_O_ "
			Else
				cQuery += " DELETE 	FROM " + RetSqlName("DDU") + " "
			EndIf

			cQuery += " WHERE		DDU_FILIAL =  '" + xFilial("DDU") + "' "
			cQuery += " AND		DDU_CHAVE  =  '" + cChave + "' "
			cQuery += " AND		DDU_INDEX  =  '" + cInd   + "' "

			// Verifica Se Utiliza o Codigo Do Bloqueio Para a Exclusão
			If cTipBlq <> Nil .And. !Empty(cTipBlq)
				cQuery += " AND		DDU_TIPBLQ =  '" + cTipBlq + "' "
			EndIf

			// Verifica Se Utiliza Filial Origem
			If cFilOri <> Nil .And. !Empty(cFilOri)
				cQuery += " AND		DDU_FILORI =  '" + cFilOri + "' "
			EndIf

			cQuery += " AND		DDU_ALIAS  =  '" + cTab + "' "
			cQuery += " AND		D_E_L_E_T_ =  ' ' "

			//-- Executa Script
			nCodRet:= TcSqlExec(cQuery)

			//-- Inclui Log De Erro
			If nCodRet < 0
				lRet  := .f.
				Help( ,, ProcName(),, TcSqlError() , 1, 0)
			EndIf
			
			//--- Exclui os Check List da Viagem
			If cTab == "DTQ" .And. cRotina == "TMSA310" 			
				Tmsa029Chk(cTab,cChave)
			EndIf	
			
		EndIf

	End Sequence

	RestArea(aArea)

Return(lRet)

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tmsa029Niv
@autor		: Eduardo Alberti
@descricao	: Determina Se Existe Liberadores Para Determinada Rotina/Tipo Bloqueio/Nivel
@since		: Dec./2014
@using		: Atualização De Bloqueios TMS (Tabela DDU).
@review	:

Argumentos	: cRotina	<Carácter> Nome Da Rotina (Obrigatório)
              cTipBlq	<Carácter> Código De Bloqueio (Obrigatório)
              nI		<Numérico> Nível Do Bloqueio

/*/
//-------------------------------------------------------------------------------------------------
Function Tmsa029Niv(cRotina,cTipBlq,nI)

	Local aArea    := GetArea()
	Local lRet     := .f.
	Local nTotReg  := 0
	Local cQuery	 := ""
	Local cAliasT  := GetNextAlias()
	Local bQuery   := {|| Iif(Select(cAliasT) > 0, (cAliasT)->(dbCloseArea()), Nil) , dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T.), dbSelectArea(cAliasT), (cAliasT)->(dbEval({|| nTotReg++ })), (cAliasT)->(dbGoTop())  }
	Local lNivel   := SuperGetMV("MV_NIVDDU",.F.,.T.) // Se .t. Verifica Se Existe Liberador Para O Nivel De Bloqueio

	If lNivel //-- Somente Cria Nivel Se Existir Liberador

		cQuery += " SELECT      DDY.DDY_USUARI "
		cQuery += " FROM        " + RetSqlName("DDX") + " DDX "
		cQuery += " INNER JOIN  " + RetSqlName("DDY") + " DDY "
		cQuery += " ON          DDY.DDY_FILIAL    =  	'" + xFilial("DDY") + "' "
		cQuery += " AND         DDY.DDY_ROTINA    =  	DDX.DDX_ROTINA "
		cQuery += " AND         DDY.DDY_TPBLQ  LIKE 	'%" + PadR(cTipBlq,TamSX3("DDU_TIPBLQ")[1]) + "%' "
		cQuery += " AND         DDY.DDY_STATUS    =  	'1' "
		cQuery += " AND         DDY.D_E_L_E_T_    =  	' ' "
		cQuery += " WHERE       DDX.DDX_FILIAL    =  	'" + xFilial("DDX") + "' "
		cQuery += " AND         DDX.DDX_ROTINA    =  	'" + PadR(cRotina,TamSX3("DDX_ROTINA")[1]) + "' "
		cQuery += " AND         DDX.DDX_ATIVO     =  	'1' "
		cQuery += " AND         ((DDY.DDY_NIVEL   =   " + Alltrim(Str(nI)) + ") "
		cQuery += "               OR "
		cQuery += "              (DDX.DDX_TPLIB   =  '2' AND DDY.DDY_TIPLIB = '3') "
		cQuery += "               OR "
		cQuery += "              (DDX.DDX_TPLIB   =  '1')) "
		cQuery += " AND         DDX.D_E_L_E_T_ =  ' ' "

		cQuery := ChangeQuery(cQuery)

		//-- Executa Query
		Eval(bQuery)

		DbSelectArea(cAliasT)
		(cAliasT)->(DbGoTop())
		If !Empty((cAliasT)->DDY_USUARI)
			lRet := .t.
		EndIf

		//-- Fecha Arquivo Temporário
		If Select(cAliasT) > 0
			(cAliasT)->(DbCloseArea())
		EndIf
	Else //-- Cria Nivel Bloqueio Independente Da Existencia De Liberadores
		lRet := .t.
	EndIf

	RestArea(aArea)

Return(lRet)

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tmsa029Mot
@autor		: Eduardo Alberti
@descricao	: Exibe Detalhes Do Bloqueio (Campo Codificado Para Diferentes Formas De Exibição)
@since		: Dec./2014
@using		: Atualização De Bloqueios TMS (Tabela DDU).
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Function Tmsa029Mot()

	Local aArea			:= GetArea()
	Local aArSB1			:= SB1->(GetArea())
	Local aVetDlg			:= {}
	Local aVetIni			:= {}
	Local cTitulo			:= OemToAnsi(STR0021) //"Inform. Bloqueio"
	Local aCab				:= {} //{"Seq.Agrup.","Num. CTR","Produto","Descrição","NF. Cliente","Incompatíveis"}
	Local oDlgTmp 		:= Nil
	Local oListTmp  		:= Nil
	Local aCoordenadas	:= MsAdvSize(.T.)
	Local nI				:= 0
	Local lOpcClick 		:= .f.
	Local aButtons		:= {}
	Local oGroup1
	Local oMultiGet1
	Local oSButton1
	Local cDetalhe       := ""
	Local cString			:= ""

	//-- Verifica Se Tabela Existe No Dicionario
	If AliasInDic("DDU")

		//-- Posiciona Nos Bloqueios Da Viagem
		DbSelectArea("DDU")
		DDU->(DbGoTo((cAliasMbw)->DDUREC))

		Begin Sequence

			If Empty(DDU->DDU_DETALH)

				Help( ,, ProcName(),, STR0022 , 1, 0) // "Sem Registro De Detalhes!"
				Break

			ElseIf At("#",DDU->DDU_DETALH) > 0 .And. At("|",DDU->DDU_DETALH) > 0

				//-- Seta Cabec Da Grid
				If DDU->DDU_TIPBLQ == 'RR'
					cDetalhe:= STR0031
				Else
					cDetalhe:= STR0028
				EndIf

				//-- Seta Nome Dos Campos Do Cabeçalho
				If DDU->DDU_TIPBLQ == 'EC'
					aCab	:= {STR0032,STR0027,STR0025,STR0026,STR0033,""}			//  "Etiqueta" , "NF. Cliente", "Produto", "Descrição", "Erro", ""
				Else
					aCab	:= {STR0023,STR0024,STR0025,STR0026,STR0027,cDetalhe} 	//  "Sequencia", "Documento", "Produto", "Descrição", "NF. Cliente", "Incompatíveis"
				EndIf

				//-- Proteção De Erro Para Função StrToKarr
				cString := StrTran(DDU->DDU_DETALH,'##','# #')

				//-- Proteção De Erro Para Função StrToKarr
				cString := StrTran(cString,'||','| |')

				//-- Converte Cada Pipe Encontrado No Campo Tipo 'Memo' Em Uma Linha
				aVetIni := StrToKarr(cString,"|")

				//-- Converte Cada Sustenido ("#") Em Um Campo Do Vetor
				For nI := 1 To Len(aVetIni)

					aAdd(aVetDlg,StrToKarr(aVetIni[nI],"#"))

					//-- Ajusta Tamanho Vetor Qdo Necessario
					If Len(aVetDlg[Len(aVetDlg)]) < 5
						aAdd(aVetDlg[Len(aVetDlg)],"")
					EndIf

				Next nI

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Botoes da barra superior              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//AAdd(aButtons,{"Imprimir"		,{|| MdGsImp() 	}, "Imprime Tela Resultados "	, "Gera Relatório"})

				oDlgTmp 			:= TDialog():New(000,000,aCoordenadas[6]/1.5,aCoordenadas[5]/1.5,OemToAnsi(cTitulo ),,,,,,,,oMainWnd,.T.) //-- Tela Menor
				oListTmp 			:= TWBrowse():New(014,003,oDlgTmp:nClientWidth/2-5,oDlgTmp:nClientHeight/2-45,,aCab,,oDlgTmp,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
				oListTmp:lHScroll	:= .F.

				oListTmp:SetArray(aVetDlg)

				oListTmp:bLine := {||{;
					aVetDlg[oListTmp:nAt][01],;
					aVetDlg[oListTmp:nAt][02],;
					aVetDlg[oListTmp:nAt][03],;
					Alltrim(Posicione("SB1",1,xFilial("SB1") + aVetDlg[oListTmp:nAt][03],"B1_DESC")),;
					aVetDlg[oListTmp:nAt][04],;
					aVetDlg[oListTmp:nAt][05]}}

				EnchoiceBar(oDlgTmp,{|| lOpcClick := .t., oDlgTmp:End()},{|| oDlgTmp:End() },,aButtons)

				oDlgTmp:Activate(,,,.T.)

			Else

				DEFINE MSDIALOG oDlgTmp TITLE cTitulo FROM 000, 000  TO 400, 600 PIXEL

				@ 005, 003 GROUP oGroup1 TO 180, 293 PROMPT cTitulo OF oDlgTmp PIXEL
				@ 013, 007 GET oMultiGet1 VAR DDU->DDU_DETALH OF oDlgTmp MULTILINE SIZE 281, 161 HSCROLL PIXEL

				DEFINE SBUTTON oSButton1 FROM 185, 253 TYPE 02 ACTION (oDlgTmp:End()) OF oDlgTmp ENABLE

				ACTIVATE MSDIALOG oDlgTmp CENTERED

			EndIf

		End Sequence

	EndIf

	RestArea(aArSB1)
	RestArea(aArea)

Return()
//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tmsa029Use
@autor		: Eduardo Alberti
@descricao	: Verifica Se Rotina Está Em Uso Pelo Controle De Bloqueio Unificado
@since		: Dec./2014
@using		: Atualização De Bloqueios TMS (Tabela DDU).
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Function Tmsa029Use(cRotina,lIncomp)

	Local aArea    := GetArea()
	Local aArSX3   := {} //SX3->(GetArea())
	Local aArDDX   := {} //DDX->(GetArea())
	Local lRet     := .f.
	Local cControl := SuperGetMv("MV_TMSINCO",.F.,"")
	Local cMV_TMSRRE := SuperGetMv("MV_TMSRRE" ,.F.,"") // 1=Calculo Frete, 2=Cotação, 3=Viagem, 4=Sol.Coleta, Em Branco= Nao Utiliza

	Default lIncomp := .f.

	//-- MV_TMSINCO -> Define Rotinas Que Tratam Incompatibilidade De Produtos.
	//-- A = Todas;
	//-- B = Calculo Do Frete;
	//-- C = Viagem;
	//-- D = Solicitação De Coleta;
	//-- E = Agendamento;
	//-- F = Cotação;
	//-- Em Branco = Nao Controla.

	//-- Controle De Erro Para Tratamento Antigo Do Parâmetro
	If ValType(cControl) == "L"
		If cControl
			cControl := "A" //-- Todos
		Else
			cControl := "" //-- Nenhum
		EndIf
	Else
		cControl := Upper(Alltrim(cControl)) //-- Formata Parametro
	EndIf

	Begin Sequence

		// Proteção De Erro
		If cRotina == Nil .Or. Empty(cRotina)
			Break
		Else
			cRotina := Upper(Alltrim(cRotina))
		EndIf

		// Testa Existencia Dos Dicionários Da Rotina (Não Utilizar 'AliasInDic').
		DbSelectArea("SX3")
		aArSX3   := SX3->(GetArea())
		DbSetOrder(1)
		If SX3->(MsSeek("DDU")) .And. SX3->(MsSeek("DDX"))

			If !Empty(cControl) .Or. !Empty(cMV_TMSRRE)

				Do Case
				Case cRotina == "TMSA200" .And. ("A" $ cControl .Or. "B" $ cControl .Or. "1" $ cMV_TMSRRE ) //-- Calculo Frete    - Sempre Ativo Se Usar Incompatibilidade De Produtos
					lRet    := .t.
					lIncomp := .t.
					Break
				Case cRotina == "TMSA140" .And. ("A" $ cControl .Or. "C" $ cControl .Or. "3" $ cMV_TMSRRE) //-- Se Calc. Viagem  - Sempre Ativo Se Usar Incompatibilidade De Produtos
					lRet := .t.
					Break
				Case cRotina == "TMSA460" .And. ("A" $ cControl .Or. "D" $ cControl .Or. "4" $ cMV_TMSRRE) //-- Se Solic. Coleta - Sempre Ativo Se Usar Incompatibilidade De Produtos
					lRet := .t.
					Break
				Case cRotina == "TMSAF05" .And. ("A" $ cControl .Or. "E" $ cControl) //-- Se Agendamento   - Sempre Ativo Se Usar Incompatibilidade De Produtos
					lRet := .t.
					Break
				Case cRotina == "TMSA040" .And. ("A" $ cControl .Or. "F" $ cControl .Or. "2" $ cMV_TMSRRE) //-- Se Cotação       - Sempre Ativo Se Usar Incompatibilidade De Produtos
					lRet := .t.
					Break
				Case cRotina == "TMSA310" .And.  "3" $ cMV_TMSRRE //-- Se Fechamento da Viagem - Sempre ativo RRE
					lRet := .t.
					Break
				EndCase

			EndIf

			// Verifica No Cadastro
			If Select("SX2") > 0
				DbSelectArea("DDX")
				aArDDX   := DDX->(GetArea())
				DbSetOrder(1) // DDX_FILIAL+DDX_ROTINA
				If MsSeek(xFilial("DDX") + PadR(cRotina,TamSX3("DDX_ROTINA")[1])) .And. DDX->DDX_ATIVO == '1'
					lRet := .t.
					Break
				EndIf
			EndIf
		EndIf

	End Sequence

	If Len(aArDDX) > 0
		RestArea(aArDDX)
	EndIf

	If Len(aArSX3) > 0
		RestArea(aArSX3)
	EndIf

	RestArea(aArea)

Return(lRet)
//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TmsA029Car
@autor		: Eduardo Alberti
@descricao	: Carrega o Conteúdo Da Variável Static lCar029
@since		: Jun./2015
@using		: Atualização De Bloqueios TMS.
@review	: --> Utilizado Para Integração EAI - Venture
/*/
//-------------------------------------------------------------------------------------------------
Function TmsA029Car()

Return(lCar029)

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tmsa029Chk
@autor		: Katia
@descricao	: Exclui os Check List da Viagem
@since		: Nov./2015
@using		: Atualização De Bloqueios TMS.
@review	: --> Utilizado para Fechamento da Viagem - RRE
/*/
//-------------------------------------------------------------------------------------------------
Function Tmsa029Chk(cTab,cChave)

Default cTab  := ""
Default cChave:= ""
	
If !Empty(cChave)
	DJ9->(dbSetOrder(1))
	DJ9->(MsSeek(RTrim(cChave)))
	While DJ9->(!Eof() .And. DJ9_FILIAL+DJ9_FILORI+DJ9_VIAGEM == RTrim(cChave))
		RecLock("DJ9",.F.)
		DJ9->(DbDelete())
		MsUnLock()
		DJ9->(DbSkip())
	EndDo				
EndIf
	
Return


/*/-----------------------------------------------------------
{Protheus.doc} A029OcoGer()
Monta tela de Exibição de Ocorrências Geradas

Uso: TMSA029

@sample
// A029OcoGer()

@author Paulo Henrique Corrêa Cardoso.
@since 17/03/2016
@version 1.0
-----------------------------------------------------------/*/
Function A029OcoGer(aOcorr)

Local aAreaBKP	:= GetArea()	// Recebe a Area Ativa
Local oDlg			:= Nil  		// Recebe o objeto da Dialog				
Local oListBox	:= Nil			// Recebe o objeto do ListBox

Default aOcorr := {}

If Len(aOcorr) > 0

	 dbSelectArea("DUA")
	 DUA->(dbSetOrder(1))
	
	 Define MSDialog oDlg title STR0047 From c( 180 ), c( 180 ) To c( 530 ), c( 910 ) Pixel //"Ocorrências Geradas"
	 // Chamadas das Listbox do Sistema
	 
	 @ c( 005 ), c( 005 ) ListBox oListBox Fields ;
	 Header STR0048,STR0049,STR0050,STR0051; //"Fil. Ocorr."###"Num. Ocorr."###"Fil.Ori."###"Viagem"
	 Size c( 360 ), c( 150 ) Of oDlg Pixel 
	 oListBox:SetArray( aOcorr )
	 oListBox:bLine := {|| { 	aOcorr[oListBox:nAt][1],;
									aOcorr[oListBox:nAt][2],;
									aOcorr[oListBox:nAt][3],;
									aOcorr[oListBox:nAt][4]}}
									 
	 // Cria componentes padroes do sistema
	 Define SButton From c( 160 ), c( 300 ) Type 1 Enable  Of oDlg Action (oDlg:End() )
	 Define SButton From c( 160 ), c( 335 ) Type 15 Enable Of oDlg Action ( IIf( DUA->( dbSeek( FwxFilial("DUA")+aOcorr[oListBox:nAt][1]+aOcorr[oListBox:nAt][2])),Tmsa360Mnt("DUA",DUA->(Recno()),2),) )
	  
	 Activate MSDialog oDlg Centered
EndIf

RestArea(aAreaBKP)

Return 
