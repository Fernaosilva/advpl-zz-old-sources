#Include "Protheus.ch"
#Include "mnta877.ch"
#Include "Colors.ch"
#Include "RWMake.ch"

#Define _nVersao 4	//Versão do fonte

#Define DS_MODALFRAME 128 //Estilo de frame que retira o X da janela

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTA877
Função responsável por refazer o histórico de contador do bem.
É disponibilizada três opções, uma apontando os códigos dos bens
como parâmetros (para realizar a correção em lote e de forma mais
abstrata), outra por um markbrowse, para eventual modificação de 1
ou mais bens e outra para importação de dados de um arquivo Excel
para correção de registros inconsistentes (sem inclusão).

@author Éwerton Cercal
@since 27/04/2015
@version P11
@return
/*/
//---------------------------------------------------------------------
Function MNTA877()

	Local aNGBEGINPRM := NGBEGINPRM(_nVersao)		//Versão do fonte e inicialização de variáveis padrão

//	Local aItems	:= {}			//Array contendo as opções que podem ser selecionadas
	Local aButtons := {}			//Array contendo botões adicionais para uso na Enchoice
	Local oBtnInfo				//Objeto
	Local cMsg := ""				//Mensagem informativa sobre as opções disponíveis na rotina

//	Private oDlgO					//Objeto do MsDialog da tela inicial de seleção
//	Private oPnlR					//Objeto do TPanel da tela inicial de seleção
	Private nOpcSel := 1			//Variável que armazena o número da opção selecionada, sendo:
									//1 - Correção informando bens por parâmetros	(Opção Padrão)
									//2 - Correção escolhendo bens via MsSelect
									//3 - Correção dos registros inconsistentes
	Private nOpcao := 0			//Variável que armazena o numeral que representa se foi confirmada a execução (nOpcao == 1) ou fechada a rotina (nOpcao == 0)
	Private lMark := .T.			//Variável lógica que aponta se está utilizando a opção por MsSelect. Ela será utilizada na montagem específica de Query
	Private lParam := .F.		//Variável lógica que aponta se está utilizando a opção por Parâmetros. Ela será utilizada na montagem específica de Query
	Private oGetExp				//Objeto do MsGetNewDados sobre o arquivo .dbf que contém os bens inconsistentes (sem registro de inclusão)
	Private oDlgExp				//Objeto do MsDialog para montagem da tela com a GetNewDados dos bens inconsistentes para realizar correção
	Private lInconsist := .F.	//Variável lógica que sinaliza se existem inconsistentes que foram gravadas no arquivo .dbf
	Private aDBFTRB7  := {}
	Private aBens := {}			//Array para os bens que serão corrigidos - somente MsSelect
	Private cBemIni := Replicate(" ", TamSX3("T9_CODBEM")[1])//Variável com o tamanho do campo T9_CODBEM, para passar como parâmetro
	Private cBemFim := Replicate("Z", TamSX3("T9_CODBEM")[1])
	Private aProc := {}			//Array com os bens que foram processados
	Private aNaoProc := {}		//Array com bens que não podem ter seu contador reprocessado
	Private lCorrigiu := .F.
	Private lSitBem := .T.		//Indica se consideração situação dos bens
	Private lProccess := .F. //Indica se houve algum processamento, para atualizar a STZ
	Private cPerg := "MNTA877"
	Private cAliasST9 := GetNextAlias()
	Private cAliasSTC := GetNextAlias()
	Private cAliasSTP
	Private cAliasSTZ

	//Tabelas temporárias do processo
	Private oTmpTRB
	Private oTmpSTZ
	Private oTmpSTP
	Private oTmpBem
	Private oTmpInc
	Private oTmpTRB7
	Private oTmpASTP

	ShowHelpDlg("ATENCAO", {STR0043}, 1, {STR0044}, 1)

	fCriaParam()//Cria os parâmetros mv_par da grid de importação e insere valores padrão

	dbSelectArea("SX1")
	dbSetOrder(01)
	If dbSeek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"01")
		MV_PAR01 := IIF(Val(Trim(X1_CNT01)) == 0, 1, Val(Trim(X1_CNT01)))
	Else
		MV_PAR01 := 1//Permitir
	EndIf
	("SX1")->(dbCloseArea())
/*
	Define MsDialog oDlgO From 0,0 To 200,360 Title STR0001 Pixel Style DS_MODALFRAME	//"Correção de Histórico de Contador dos Bens"

		oPnlR := TPanel():New(0, 0,, oDlgO,,,,,, 200, 400, .F., .F.)
			oPnlR:Align := CONTROL_ALIGN_ALLCLIENT

				@ 05,30 To 55,155 LABEL STR0002 of oPnlR Pixel //"Opções"

				aItems := {STR0003, STR0004, STR0019} //"Por Parâmetros"##"Por Lista"##"Correção de Dados"

				TRadMenu():New(15, 35, aItems, {|u| IIf (PCount() == 0, nOpcSel, nOpcSel := u)}, oPnlR,,,,,,,, 60, 10,,,, .T.)

				cMsg := Space(5) + STR0005	//"A opção 'Por Parâmetros' permite ao usuário a seleção de uma grande quantidade de bens
												//para ajuste automático do histórico de contador e quilometragem percorrida nas bandas."
				cMsg += CRLF
				cMsg += Space(5) + STR0021	//"A opção 'Por Lista' oferecerá uma lista com todos os bens cadastrados,
												//permitindo ao usuário escolher quais serão alterados."
				cMsg += CRLF
				cMsg += Space(5) + STR0022	//"Caso o procedimento já tenha sido realizado e o usuário tenha exportado os dados inconsistentes
												//para complementação de informações vitais em vista de futuro reprocessamento,
												//selecionar a opção 'Correção de Dados' para carregar as correções na base."
				cMsg += CRLF

				aAdd(aButtons, {, {|| MsgInfo(cMsg)}, STR0006, STR0006, {|| .T.}})	//"Informações"

				@ -15,-15 Button oBtnInfo Prompt "..." Size 1,1 Pixel Of oDlgO	//Botão de Informações

	Activate MsDialog oDlgO On Init EnchoiceBar(oDlgO, {|| nOpcao := 1, oDlgO:End()}, {|| nOpcao := 0, oDlgO:End()},, @aButtons) Centered

	If nOpcao == 1 .And. nOpcSel == 1	//Vai para a função por parâmetros

		lMark := .F.
		lParam := .T.
		MNT877PAR()

	ElseIf nOpcao == 1 .And. nOpcSel == 2	//Vai para a função do MsSelect
*/
		nOpcao := 1
		nOpcSel := 2
		lMark := .T.
		lParam := .F.
		MNT877MKB()
/*
	ElseIf nOpcao == 1 .And. nOpcSel == 3	//Vai para a importação de dados

		lMark := .F.
		lParam := .F.
		MNT877IMP()

	EndIf
*/
	cMsg := ""

	/*--------------------------------------------------------
			Retorna conteúdo de variáveis padrões
	--------------------------------------------------------*/
	NGReturnPRM(aNGBEGINPRM)

Return
//----------------------------------------------------------------------
/*/{Protheus.doc} MNT877PAR
Função para selecionar por parâmetro o lote de bens a sofrer
alterações.

@author Éwerton Cercal
@since 30/04/2015
@version P11
@return lRet - Lógico (.T./.F.)
/*/
//----------------------------------------------------------------------
Function MNT877PAR()

	Local oDlg				//Objeto do MsDialog para montagem de tela 'Por Parâmetros'
	Local lRet := .T.		//Variável lógica que indica se a operação foi realizada com sucesso (.T.) ou não (.F.)

	Define MsDialog oDlg Title STR0017 From 0,0 To 120,430 Pixel Style DS_MODALFRAME	//"Selecione os bens a serem corrigidos: "

		oDlg:lEscClose := .F. //Não permite sair através do Esc

		@ 00,00  MsPanel oPanel Of oDlg
			oPanel:Align := CONTROL_ALIGN_ALLCLIENT

		@ 05,010 Say OemToAnsi (STR0015) Size 47,07 Of oPanel Pixel Color CLR_HBLUE	//"De Bem?"
		@ 05,040 MsGet cBemIni Size 65,08 Of oPanel Pixel F3 'ST9VIS' Picture '@!' Valid MNT877VAL() HasButton

		@ 05,110 Say OemToAnsi (STR0016) Size 47,07 Of oPanel Pixel Color CLR_HBLUE //"Até Bem?"
		@ 05,140 MsGet cBemFim Size 65,08 Of oPanel Pixel F3 'ST9VIS' Picture '@!' Valid MNT877VAL() HasButton

	Activate MsDialog oDlg On Init EnchoiceBar(oDlg, {|| lRet := .T., IIf(MNT877AVL(), oDlg:End(), lRet := .F.) }, {|| oDlg:End()}) Centered

Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT877MKB
Função MarkBrowse para selecionar em quais bens serão realizadas
as alterações.

@author Éwerton Cercal
@since 27/04/2015
@version P11
@return lRet - Lógico (.T./.F.)
/*/
//---------------------------------------------------------------------
Function MNT877MKB()

	Local aEstrut := {}	//Estrutura da TRB
	Local aCampos := {}	//Campos do MsSelect
	Local lRet := .T.	//Variável lógica que sinaliza se o retorno das operações foi um sucesso (.T.) ou fracasso (.F.)

	Local cQueryMark := ""				//Query da MsSelect para listagem de bens
	Local cAliasMark := GetNextAlias()	//Alias da MsSelect para listagem de bens

	Local oDlg	//Objeto do MsDialog para montagem de tela 'Por Lista'
	Local oPnl	//Objeto do TPanel para montagem de painel em tela

	Local nTamFil := IIf(FindFunction("FWSizeFilial"), FWSizeFilial(), TamSX3("TP_FILIAL")[1])
	Local aIdx := {}
	Local nComboIdx, cPesquisa := Space(30)

	Local aButtons := {}
/*
	//Variáveis para uso na TRB do MarkBrowser
	Private vIndTRB := {}
	Private cArq := ""	//Variável para criação de arquivo da TRB

	Private cTitulo := ""		//Variável que armazena o título da tela
*/
	Private cMark := GetMark()	//Variável que armazena o marcador

	Private oMark				//Objeto do MsSelect para montagem em tela

	Private aSize := MsAdvSize()

	//Estrutura da tabela temporária
	aAdd(aEstrut, {"OK"    , "C",  2, 0})	//Campo de marcação
	aAdd(aEstrut, {"FILIAL", "C", nTamFil, 0})	//Filial
	aAdd(aEstrut, {"CODBEM", "C", 16, 0})	//Código do Bem
	aAdd(aEstrut, {"NOMBEM", "C", 40, 0})	//Nome do Bem
	aAdd(aEstrut, {"TIPMOD", "C", 10, 0})	//Tipo do Modelo
	aAdd(aEstrut, {"NOMMOD", "C", 20, 0})	//Nome do Modelo
	aAdd(aEstrut, {"CODFAM", "C",  6, 0})	//Código da Família
	aAdd(aEstrut, {"NOMFAM", "C", 20, 0})	//Nome da Família
	aAdd(aEstrut, {"SULCAT", "C", 20, 0})	//Sulco Atual
	aAdd(aEstrut, {"BANDAA", "C", 20, 0})	//Banda Atual

	//Instancia classe FWTemporaryTable
	oTmpTRB := FWTemporaryTable():New("TRB", aEstrut)

	//Cria indices
	oTmpTRB:AddIndex("1", {"CODBEM"})
	oTmpTRB:AddIndex("2", {"TIPMOD"})
	oTmpTRB:AddIndex("3", {"CODFAM"})
	oTmpTRB:AddIndex("4", {"CODBEM", "TIPMOD"})
	oTmpTRB:AddIndex("5", {"CODBEM", "CODFAM"})
	oTmpTRB:AddIndex("6", {"CODBEM", "TIPMOD", "CODFAM"})

	//Cria a tabela temporaria
	oTmpTRB:Create()

	cQueryMark := "SELECT DISTINCT T9_FILIAL, T9_CODBEM, T9_TIPMOD, T9_CODFAMI, T9_NOME, T9_CATBEM,"
	cQueryMark += "       CASE T9_CATBEM WHEN '3' THEN CAST(TQS_SULCAT as Varchar(20)) ELSE '-' END TQS_SULCAT,"
	cQueryMark += "       CASE T9_CATBEM WHEN '3' THEN CAST(TQS_BANDAA as Varchar(20)) ELSE '-' END TQS_BANDAA"
	cQueryMark += "  FROM " + RetSQLName("ST9") + " ST9 LEFT JOIN " + RetSQLName("TQS") + " TQS ON T9_FILIAL = TQS_FILIAL AND T9_CODBEM = TQS_CODBEM"
	cQueryMark += " WHERE  T9_TEMCONT = 'P'"
//	cQueryMark += " WHERE  T9_FILIAL = '" + xFilial("ST9") + "'"
	cQueryMark += "   AND T9_SITBEM <> 'T'"
	cQueryMark += "   AND ST9.D_E_L_E_T_ <> '*'"
	cQueryMark += " ORDER BY T9_CODBEM"

	cQueryMark := ChangeQuery(cQueryMark)

	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQueryMark), cAliasMark, .F., .T.)

	dbSelectArea(cAliasMark)
	dbGoTop()

	//Realiza a gravação dos dados na TRB, com exceção do campo 'OK'
	While (cAliasMark)->(!EoF())

		dbSelectArea("TRB")

		RecLock("TRB", .T.)

			TRB->FILIAL := (cAliasMark)->T9_FILIAL
			TRB->CODBEM := (cAliasMark)->T9_CODBEM
			TRB->NOMBEM := (cAliasMark)->T9_NOME
			TRB->TIPMOD := (cAliasMark)->T9_TIPMOD
			TRB->NOMMOD := POSICIONE("TQR", 1, xFilial("TQR") + (cAliasMark)->T9_TIPMOD, "TQR_DESMOD")
			TRB->CODFAM := (cAliasMark)->T9_CODFAMI
			TRB->NOMFAM := POSICIONE("ST6", 1, xFilial("ST6") + (cAliasMark)->T9_CODFAMI, "T6_NOME")
			TRB->SULCAT := (cAliasMark)->TQS_SULCAT
			TRB->BANDAA := (cAliasMark)->TQS_BANDAA

		TRB->(MsUnlock())

		dbSelectArea(cAliasMark)
		dbSkip()

	End

	(cAliasMark)->(DbCloseArea())

	//Adiciona ao array os campos que serão mostrados em tela
	aAdd(aCampos, {"OK"    , "", ""})
	aAdd(aCampos, {"CODBEM", "", STR0007})	//"Cód. Bem"
	aAdd(aCampos, {"NOMBEM", "", STR0008})	//"Nome Bem"
	aAdd(aCampos, {"TIPMOD", "", STR0009})	//"Tipo Modelo"
	aAdd(aCampos, {"NOMMOD", "", STR0010})	//"Nome Tip. Mod."
	aAdd(aCampos, {"CODFAM", "", STR0011})	//"Família"
	aAdd(aCampos, {"NOMFAM", "", STR0012})	//"Nome Fam."
	aAdd(aCampos, {"BANDAA", "", STR0014})	//"Banda Atual"

	dbSelectArea("TRB")
	dbGoTop()
	Aadd(aButtons, {"PARAMETROS" ,{|| fParam()},"Parâmetros"})

	Define MsDialog oDlg Title STR0001 From aSize[7],0 To aSize[6],aSize[5] Of oMainWnd Pixel Style DS_MODALFRAME

		oDlg:lEscClose := .F.	//Não permite sair através do Esc

		oPnl:= TPanel():New(0, 0,, oDlg,,,,,, 0, 115, .F., .F.)
    	oPnl:Align := CONTROL_ALIGN_ALLCLIENT

		oMark := MsSelect():New("TRB", "OK",, aCampos,, @cMark,,,, oPnl)
		oMark:oBrowse:bLDblClick := {|| MNT877MAK()}
		oMark:oBrowse:bAllMark := {|| MNT877MKT()}
		oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

		aAdd(aIdx, "Bem")
		aAdd(aIdx, "Modelo")
		aAdd(aIdx, "Família")
		aAdd(aIdx, "Bem + Modelo")
		aAdd(aIdx, "Bem + Família")
		aAdd(aIdx, "Bem + Modelo + Família")

		cIdx := aIdx[1]

		//Painel do campo de busca
		oPnlTop := TPanel():New(1, 1,, oDlg,,,,,CLR_HGRAY, 400, 12, .F., .F.)
		oPnlTop:Align := CONTROL_ALIGN_TOP
		oPnlBusca := TPanel():New(1, 1,, oPnlTop,,,,,CLR_HGRAY, 300, 12, .F., .F.)
		oPnlBusca:Align := CONTROL_ALIGN_LEFT
		nComboIdx := TComboBox():New(1, 2,{| u | If(PCount() > 0, cIdx := u, cIdx)}, aIdx, 90, 10, oPnlBusca,,,,,,.T.,,,,,,,,,"cIdx")
		@01,95 Get cPesquisa Size 120,8 Picture "@X XXXXXXXXXXXXXXXXXXXXXXXXXXXXX" Pixel Of oPnlBusca
		@01,220 BUTTON "Pesquisar" SIZE 036,010 Pixel OF oPnlBusca ACTION(fBusca(cIdx, cPesquisa))

		dbSelectArea("TRB")
		dbGoTop()

	Activate MsDialog oDlg On Init EnchoiceBar(oDlg, {|| IIF(MNT877CGP() .And. MNT877AVL(), oDlg:End(), lRet := .F.)}, {|| oDlg:End()},,aButtons) Centered

	//Apaga a tabela temporária e remove os índices
	fDelTTab("TRB")//	NGDELETRB("TRB", cArq)

Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} fBusca
Efetua a busca do registro

@sample
fBusca(cIndex, cPesquisa)

@param cIndex: Indice de pesquisa do arquivo
@param cPesquisa: valor a ser pesquisado no arquivo
@author Wexlei Silveira
@since 15/10/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fBusca(cIndex, cPesquisa)

If(Empty(Trim(cPesquisa)))

	MsgStop("O campo de pesquisa está vazio.")

Else

	dbSelectArea("TRB")

	If(cIndex == "Bem")
		dbSetOrder(01)
	ElseIf(cIndex == "Modelo")
		dbSetOrder(02)
	ElseIf(cIndex == "Família")
		dbSetOrder(03)
	ElseIf(cIndex == "Bem + Modelo")
		dbSetOrder(04)
	ElseIf(cIndex == "Bem + Família")
		dbSetOrder(05)
	ElseIf(cIndex == "Bem + Modelo + Família")
		dbSetOrder(06)
	EndIf

	dbSeek(Upper(cPesquisa), .T.)

EndIf

Return .T.
//---------------------------------------------------------------------------
/*/{Protheus.doc} MNT877CGP

Rotina que recupera da TRB os itens marcados para seleção e alimenta
um array com eles.

@author Éwerton Cercal
@since 24/06/2015
@version P11
@return Nil
/*/
//---------------------------------------------------------------------------
Function MNT877CGP()

	dbSelectArea("TRB")
	dbGoTop()

	While TRB->(!EoF())

		If !Empty(TRB->OK)
			aAdd(aBens, TRB->CODBEM)
		EndIf

		dbSelectArea("TRB")
		dbSkip()

	End

	If Len(aBens) == 0
		MsgStop("Selecione um ou mais bens para o processamento.","Atenção")
		dbSelectArea("TRB")
		dbGoTop()
		Return .F.
	EndIf

Return .T.
//---------------------------------------------------------------------------
/*/{Protheus.doc} MNT877AVL

Rotina que avalia se os bens selecionados podem receber alterações ou não.

@author Éwerton Cercal
@since 29/05/2015
@version P11
@return Nil
/*/
//---------------------------------------------------------------------------
Function MNT877AVL()

	Local aArea := GetArea()
	Local cAliasBem := GetNextAlias()
	Local cAliasSTP2 := GetNextAlias()
	Local nI := 0
	Local cDados := ""
	Local aDados := {}
	Local aDBFBEM := {}	//Estrutura da TRB STP

	//////////////////////////////////
	//Estrutura da tabela temporária//
	//////////////////////////////////
	aAdd(aDBFBEM, {"CODBEM", "C", 16, 0})//Código do Bem
	aAdd(aDBFBEM, {"GRAVA" , "C",  1, 0})//Define se o bem receberá a correção

	oTmpBem := FWTemporaryTable():New("TRB5", aDBFBEM)
	oTmpBem:AddIndex("1", {"CODBEM"})
	oTmpBem:Create()

	If MV_PAR01 == 1
		lSitBem := .F.//"Considera bens inativos na correção? O processo poderá levar mais tempo de execução."
	EndIf
	//--------------------------------------------------
	// Verifica a existência de bens inconsistentes
	//--------------------------------------------------
	lInconsist := .F.
	MNT877INC()

	//-----------------------------------------------------
	//	Verifica a existência de bens sem STP e/ou sem STZ
	//-----------------------------------------------------
	MNT877VER()

	//------------------------------------------------------------------------------------
	//	Corrige bens sem data de leitura preenchida e/ou data último acompanhamento vazia
	//------------------------------------------------------------------------------------
	MNT877CGEN()

	//--------------------------------------------------
	// Mostra todos os bens
	//--------------------------------------------------

	cQueryBem := " SELECT TZ_CODBEM  "
	cQueryBem += " FROM " + RetSqlName("STZ") + " STZ "
	cQueryBem += "	INNER JOIN " + RetSqlName("ST9") + " ST9 ON STZ.TZ_CODBEM = ST9.T9_CODBEM "
	cQueryBem += " WHERE "

	If !Empty(cBemFim) .And. !lMark .And. lParam		//Se não estiver vazio e tiver vindo da função de Parâmetros

   		cQueryBem += " ST9.T9_CODBEM BETWEEN " + ValToSQL(cBemIni) + " AND " + ValToSQL(cBemFim)

	ElseIf !Empty(aBens) .And. lMark .And. !lParam 	//Se não estiver vazio e tiver vindo da função de MarkBrowse

		cQueryBem += " ST9.T9_CODBEM = " + ValToSQL(aBens[1]) + " OR "

		For nI := 1 To (Len(aBens) - 1)

			cQueryBem += " ST9.T9_CODBEM = " + ValToSQL(aBens[nI]) + " OR "

		Next nI

		cQueryBem += " ST9.T9_CODBEM = " + ValToSQL(aBens[Len(aBens)])

	EndIf

 	cQueryBem += "	AND ST9.D_E_L_E_T_ = '' AND STZ.D_E_L_E_T_ = '' "
  	cQueryBem += "	GROUP BY TZ_CODBEM "
  	cQueryBem += "	ORDER BY TZ_CODBEM "

   	//Adequa a sintaxe da Query
	cQueryBem := ChangeQuery(cQueryBem)

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQueryBem), cAliasBem, .F., .T.)

	dbSelectArea(cAliasBem)
	dbGoTop()

	//Grava na TRB os dados
	While (cAliasBem)->(!EoF())

		dbSelectArea("TRB5")

		RecLock("TRB5", .T.)
		TRB5->CODBEM := (cAliasBem)->TZ_CODBEM
		TRB5->GRAVA  := "N"
		TRB5->(MsUnlock())

		dbSelectArea(cAliasBem)
		dbSkip()

	End

	(cAliasBem)->(dbCloseArea())

	//////////////////////////////////////////////////////
	//Query para obter os bens com registro de inclusão//
	//////////////////////////////////////////////////////

	cQrySTP2 := " SELECT DISTINCT T9_CODBEM, TP_DTLEITU, TP_HORA "
	cQrySTP2 += " FROM " + RetSQLName("ST9") + " ST9 JOIN " + RetSQLName("STP") + " STP "
	cQrySTP2 += " ON T9_CODBEM = TP_CODBEM "
	cQrySTP2 += " WHERE T9_FILIAL = " + ValToSQL(xFilial("ST9"))

	If !Empty(cBemFim) .And. !lMark .And. lParam		//Se não estiver vazio e tiver vindo da função de Parâmetros

   		cQrySTP2 += " AND T9_CODBEM BETWEEN " + ValToSQL(cBemIni) + " AND " + ValToSQL(cBemFim)

	ElseIf !Empty(aBens) .And. lMark .And. !lParam 	//Se não estiver vazio e tiver vindo da função de MarkBrowse

		cQrySTP2 += " AND T9_CODBEM = " + ValToSQL(aBens[1]) + " OR "

		For nI := 1 To (Len(aBens) - 1)

			cQrySTP2 += " T9_CODBEM = " + ValToSQL(aBens[nI]) + " OR "

		Next nI

		cQrySTP2 += " T9_CODBEM = " + ValToSQL(aBens[Len(aBens)])

	EndIf

	cQrySTP2 += " AND T9_FILIAL = TP_FILIAL "
//	cQrySTP2 += " AND T9_CATBEM = '3' "
	cQrySTP2 += " AND T9_TEMCONT = 'P' "

	If lSitBem
		cQrySTP2 += " AND T9_SITBEM <> 'I' "
	EndIf

	cQrySTP2 += " AND TP_TIPOLAN = 'I' "
	cQrySTP2 += " AND STP.D_E_L_E_T_ <> '*' "

	cQrySTP2 := ChangeQuery(cQrySTP2)

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQrySTP2), cAliasSTP2, .F., .T.)

	dbSelectArea(cAliasSTP2)
	dbGoTop()

//	cDados := MemoRead(cFile)				//Traz para a memória o conteúdo do arquivo

	If !Empty(cDados)
		aDados := StrToKarr(cDados, "|")	//Trata o ;, separador dos códigos dos bens
	EndIf

	//////////////////////////////////////////////////////////////////////////////////////////////
	//Percorre a TRB verificando quais bens estão nela e no alias com os registros de inclusão. //
	//Caso encontrado, o campo GRAVA é alterado para "S" - "Sim"								//
	//////////////////////////////////////////////////////////////////////////////////////////////
	While (cAliasSTP2)->(!EoF())

		dbSelectArea("TRB5")
		dbGoTop()

		While TRB5->(!EoF())

			If TRB5->CODBEM == (cAliasSTP2)->T9_CODBEM

				RecLock("TRB5", .F.)
				TRB5->GRAVA := "S"
				TRB5->(MsUnlock())

			EndIf

			dbSelectArea("TRB5")
			dbSkip()

		End

		dbSelectArea(cAliasSTP2)
		dbSkip()

	End

	(cAliasSTP2)->(dbCloseArea())

	Processa({|| MNT877PRC()}, STR0018)	//"Aguarde... Reprocessando contador(s) do(s) Bem(s)..."

	RestArea(aArea)

	If !lInconsist

		MNT877LOG(aProc)

		If lCorrigiu
			MsgInfo(STR0036)	//"Processo de correção realizado com sucesso! Finalizando rotina..."
			lProccess := .T.
		Else
			MsgInfo(STR0054)	//"Não houveram correções a serem realizadas. Encerrando a execução da rotina..."
			lProccess := .F.
		EndIf

		lCorrigiu := .F.

	Else

		MNT877LOG(aProc)

		//-----------------------------------------------------------------
		// Realiza exportação para um arquivo .dbf dos dados inconsistentes
		//-----------------------------------------------------------------
		MNT877EXP()

		If lCorrigiu
			ShowHelpDlg("ATENCAO", {STR0037}, 1,;
								   {STR0038}, 1)
		Else
			ShowHelpDlg("ATENCAO", {STR0055}, 1,;
								   {STR0038}, 1)
		EndIf

		lCorrigiu := .F.

	EndIf

	//Apaga a tabela temporária
	fDelTTab("TRB7")
	fDelTTab("TRB5")

	aProc := {}

Return .T.
//------------------------------------------------------------------------------------
/*/{Protheus.doc} MNT877PRC
Processa os bens que estão na TRB e com campo TRB5->GRAVA = "S".

@author Éwerton Cercal
@since 03/06/2015
@version P11
@return Nil
/*/
//------------------------------------------------------------------------------------
Function MNT877PRC()

	Local nBem := 0		//Quantidade de bens a serem processados

	//Seleciona novamente a TRB, agora contando o número de bens que serão atualizados,
	//para utilização na função Processa()
	dbSelectArea("TRB5")
	dbGoTop()

	While TRB5->(!EoF())

		If TRB5->GRAVA == "S"
			nBem++
		EndIf

		dbSelectArea("TRB5")
		dbSkip()

	End


	//Seleciona a TRB, preparando para a correção
//	dbSelectArea("TRB5")
	("TRB5")->(dbGoTop())
	ProcRegua(nBem)

	While TRB5->(!EoF())

		If TRB5->GRAVA == "S"

			lCorrigiu := .T.

			IncProc(STR0020 + AllTrim(TRB5->CODBEM))

			MNT877STZ(TRB5->CODBEM)

			MNT877STP(TRB5->CODBEM)

			//Lê todo o arquivo e reescreve, posicionando no final do arquivo e gravando com o código do bem processado

//			cTXT += AllTrim(TRB5->CODBEM) + "|"

			aAdd(aProc, TRB5->CODBEM)	//Adiciona ao array que irá conter log final de bens processados

		EndIf

		dbSelectArea("TRB5")
		dbSkip()

	End

/*
	If lCorrigiu
		MNT877STZ()//Reprocessa STZ
	EndIf
*/
//	FWrite(nHdl, cTXT)	//Escreve no arquivo de texto o código do bem processado

Return .T.
//------------------------------------------------------------------------------------
/*/{Protheus.doc} MNT877EXC
Reprocessa todos os bens da ST9, excluindo todos os registros dela, menos o primeiro

@author Vitor Emanuel Batista
@since 23/10/2013
@version P11
@return Nil
/*/
//------------------------------------------------------------------------------------
Function MNT877EXC(cCodBem)

	Local dDataIni				//Variável que armazena a data inicial conforme registro de inclusão
	Local cHoraIni				//Variável que armazena a hora inicial conforme registro de inclusão
	Local cRecno := ""			//Recno dos registros de inclusão
	Local aArea := GetArea()	//Armazena a área de trabalho atual

	//--------------------------------------------------
	// Deleta todos os contadores menos o de inclusão
	//--------------------------------------------------
	cQueryDel := "UPDATE " + RetSQLName("STP")
	cQueryDel += "   SET D_E_L_E_T_ = '*'"
	cQueryDel += " WHERE TP_CODBEM = " + ValToSQL(cCodBem) + " AND TP_TIPOLAN != 'I' "
	cQueryDel += "   AND (SELECT COUNT(*) FROM " + RetSQLName("STP") + " STP"
	cQueryDel += "       WHERE TP_CODBEM = " + ValToSQL(cCodBem) + " AND STP.D_E_L_E_T_ <> '*' "
	cQueryDel += "         AND TP_TIPOLAN = 'I') > 0 AND D_E_L_E_T_ <> '*' "

	If TcSQLExec(cQueryDel) <> 0
		UserException(TCSQLError())
	Endif

	dbSelectArea("STP")
	dbSetOrder(8)
	While !EoF()//Lista os Recno de inclusão do bem. Pode ter mais de um se o bem foi transferido.
		If STP->TP_CODBEM == cCodBem .And. STP->TP_TIPOLAN == "I"
			cRecno += IIF(!Empty(cRecno), ", ", "") + cValToChar(Recno())
		EndIf
		DbSkip()
	EndDo

	//------------------------------------
	// Busca o primeiro contador do bem
	//------------------------------------
	If dbSeek(xFilial("STP") + cCodBem)

		dbSelectArea("ST9")
		dbSetOrder(1)

		If dbSeek(xFilial("ST9") + cCodBem)

			RecLock("ST9",.F.)
			ST9->T9_DTULTAC := STP->TP_DTLEITU
			ST9->T9_CONTACU := STP->TP_ACUMCON
			ST9->(MsUnLock())

		EndIf

		("ST9")->(dbCloseArea())

		//-------------------------------------
		// Indica data de cadastramento do bem
		//-------------------------------------
		dDataIni := STP->TP_DTLEITU
		cHoraIni := STP->TP_HORA

		//----------------------------------------------
		// Deleta todos os contadores menos as inclusões
		//----------------------------------------------
		cQueryDel := "UPDATE " + RetSQLName("STP")
		cQueryDel += "   SET D_E_L_E_T_ = '*'"
		cQueryDel += " WHERE TP_CODBEM = " + ValToSQL(cCodBem)
		cQueryDel += "   AND R_E_C_N_O_ NOT IN(" + cValToChar(cRecno) + ")"
		cQueryDel += "   AND D_E_L_E_T_ <> '*'"

		If TcSqlExec(cQueryDel) <> 0
			UserException(TCSQLError())
		EndIf

	EndIf

	("STP")->(dbCloseArea())

	RestArea(aArea)

Return {dDataIni,cHoraIni}
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT877STP
Gera todos os STP para o bem informado

@author Vitor Emanuel Batista
@since 23/10/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Function MNT877STP(cCodBem)

	Local aAreaST9 := ST9->(GetArea()) //Armazena a área atual de trabalho da ST9
	Local aAreaSTP
	Local aArea
	Local aDataHora //Array com data e hora do primeiro registro de inclusão
	Local dDataIni //Armazena a data proveniente do array de Data e Hora
	Local cHoraIni //Armazena a hora proveniente do array de Data e Hora
	Local lEntrada := .F., lSaida := .F. //Variáveis lógicas para sinalizar a Entrada/Saída numa estrutura
	Local aCodPai := {}
	Local nI
	Local cTextQry
	Local cTextAux
	Local cQuerySTP
	Local cQuerySTZ
	Local lCtLoop := 1 //Variável de controle para montagem da query cQuerySTP. Controla o uso de OR ou AND
	Local aVrPai := {}
	Local nTemp := 0
	Local dDtLeitu
	Local cHora
	Local nCAntPai := 0
	Local nLimiPai := 0
	Local nVarDia := 0
	Local nPosAnt := 0
	Local nAcumAnt := 0
	Local nAcumCon := 0
	Local nTamFil := IIf(FindFunction("FWSizeFilial"), FWSizeFilial(), TamSX3("TP_FILIAL")[1])
	Local aEstrut := {}
	Local aEstrSTZ := {}
	Local lQbPai := .F.//Informa se houve quebra de contador do bem pai no período
	Local cPaiEstr := fPaiEstr(cCodBem)
	Local cfilSTP := ""
	Local cFilCad := ""//Filial aonde o bem pai foi cadastrado

	MNT877DTH(cCodBem)//Função para ajuste de Data e Hora

	aDataHora := MNT877EXC(cCodBem)//Exclui todas as STPs, menos a de Inclusão

	dbSelectArea("TQ2")
	dbSetOrder(1)//TQ2_FILIAL, TQ2_CODBEM, TQ2_DATATR, TQ2_HORATR
	If dbSeek(Space(TAMSX3("TQ2_FILIAL")[1])+cPaiEstr)
		cFilCad := TQ2->TQ2_FILORI
	EndIf

	cQuerySTZ := "SELECT TZ_FILIAL, TZ_CODBEM, TZ_BEMPAI, TZ_LOCALIZ, TZ_DATAMOV, TZ_POSCONT,"
	cQuerySTZ += "       TZ_TIPOMOV, TZ_DATASAI, TZ_CONTSAI, TZ_HORACO1, TZ_HORASAI, TZ_HORAENT"
	cQuerySTZ += "  FROM " + RetSQLName("STZ")
	cQuerySTZ += " WHERE D_E_L_E_T_ <> '*'"
	cQuerySTZ += "   AND TZ_CODBEM = '" + AllTrim(cCodBem) + "'"
	cQuerySTZ += " ORDER BY TZ_CODBEM, TZ_DATAMOV+TZ_HORAENT, TZ_DATASAI+TZ_HORASAI"

	cQuerySTZ := ChangeQuery(cQuerySTZ)
	cAliasSTZ := GetNextAlias()

	aAdd(aEstrSTZ, {"TZ_FILIAL", "C", TAMSX3("TP_FILIAL")[1], TAMSX3("TP_FILIAL")[2]})
	aAdd(aEstrSTZ, {"TZ_CODBEM", "C", TAMSX3("TP_CODBEM")[1], TAMSX3("TP_CODBEM")[2]})
	aAdd(aEstrSTZ, {"TZ_BEMPAI", "C", TAMSX3("TZ_BEMPAI")[1], TAMSX3("TZ_BEMPAI")[2]})
	aAdd(aEstrSTZ, {"TZ_LOCALIZ", "C", TAMSX3("TZ_LOCALIZ")[1], TAMSX3("TZ_LOCALIZ")[2]})
	aAdd(aEstrSTZ, {"TZ_DATAMOV", "C", TAMSX3("TZ_DATAMOV")[1], TAMSX3("TZ_DATAMOV")[2]})
	aAdd(aEstrSTZ, {"TZ_POSCONT", "N", TAMSX3("TZ_POSCONT")[1], TAMSX3("TZ_POSCONT")[2]})
	aAdd(aEstrSTZ, {"TZ_TIPOMOV", "C", TAMSX3("TZ_TIPOMOV")[1], TAMSX3("TZ_TIPOMOV")[2]})
	aAdd(aEstrSTZ, {"TZ_DATASAI", "C", TAMSX3("TZ_DATASAI")[1], TAMSX3("TZ_DATASAI")[2]})
	aAdd(aEstrSTZ, {"TZ_CONTSAI", "N", TAMSX3("TZ_CONTSAI")[1], TAMSX3("TZ_CONTSAI")[2]})
	aAdd(aEstrSTZ, {"TZ_HORACO1", "C", TAMSX3("TZ_HORACO1")[1], TAMSX3("TZ_HORACO1")[2]})
	aAdd(aEstrSTZ, {"TZ_HORASAI", "C", TAMSX3("TZ_HORASAI")[1], TAMSX3("TZ_HORASAI")[2]})
	aAdd(aEstrSTZ, {"TZ_HORAENT", "C", TAMSX3("TZ_HORAENT")[1], TAMSX3("TZ_HORAENT")[2]})

	oTmpSTZ := FWTemporaryTable():New(cAliasSTZ, aEstrSTZ)
	oTmpSTZ:AddIndex("1", {"CODBEM", "TZ_BEMPAI"})
	oTmpSTZ:AddIndex("2", {"CODBEM", "TZ_BEMPAI","TZ_TIPOMOV","TZ_DATAMOV","TZ_HORAENT"})
	oTmpSTZ:AddIndex("3", {"CODBEM", "TZ_BEMPAI","TZ_TIPOMOV","TZ_DATAMOV","TZ_HORASAI"})
	oTmpSTZ:Create()

	dbUseArea(.T.,,cAliasSTZ,(cAliasSTZ),.F.)
	SqlToTrb(cQuerySTZ,aEstrSTZ,(cAliasSTZ))

	dbSelectArea(cAliasSTZ)
	dbSetOrder(1)

	If dbSeek(cCodBem)	//Traz todos os STP dos bens pai relativos ao bem a ser corrigido

		//Cria query com os STPs do bem pai, respeitando períodos de entrada/saída na estrutura
		cTextQry := "SELECT TP_FILIAL, TP_CODBEM, TP_DTLEITU, TP_HORA, TP_POSCONT, TP_ACUMCON, TP_TIPOLAN"
		cTextQry += "  FROM " + RetSQLName("STP")
		cTextQry += " WHERE D_E_L_E_T_ <> '*'"

		While !Eof() .And. (cAliasSTZ)->TZ_CODBEM == cCodBem

			If !aScan(aCodPai, (cAliasSTZ)->TZ_BEMPAI) != 0
				aAdd(aCodPai, (cAliasSTZ)->TZ_BEMPAI)
			EndIf

			If (cAliasSTZ)->TZ_TIPOMOV == "S"

				cTextQry += IIF(lCtLoop > 1, "    OR (", "   AND ((") + "TP_DTLEITU||TP_HORA BETWEEN " + ValToSQL((cAliasSTZ)->TZ_DATAMOV +;
				             (cAliasSTZ)->TZ_HORAENT)
				cTextQry += " AND " + ValToSQL((cAliasSTZ)->TZ_DATASAI +(cAliasSTZ)->TZ_HORASAI)

			Else

				cTextQry += IIF(lCtLoop > 1, "    OR (", "   AND ((") + "TP_DTLEITU||TP_HORA >= " + ValToSQL((cAliasSTZ)->TZ_DATAMOV + (cAliasSTZ)->TZ_HORAENT)

			EndIf

			cTextQry += "AND TP_CODBEM = $)"//O caractere $ deve ser substituído pelo código do bem sempre quando a query for utilizada.

			lCtLoop := lCtLoop + 1

			(cAliasSTZ)->(DbSkip())
			If (cAliasSTZ)->TZ_CODBEM != cCodBem
				cTextQry += ")"
			EndIf

		EndDo

			cTextQry += " ORDER BY TP_DTLEITU || TP_HORA, TP_FILIAL, TP_CODBEM"//, TP_FILIAL, TP_CODBEM"

			aAdd(aEstrut, {"TP_FILIAL", "C", TAMSX3("TP_FILIAL")[1], TAMSX3("TP_FILIAL")[2]})
			aAdd(aEstrut, {"TP_CODBEM", "C", TAMSX3("TP_CODBEM")[1], TAMSX3("TP_CODBEM")[2]})
			aAdd(aEstrut, {"TP_DTLEITU", "C", TAMSX3("TP_DTLEITU")[1], TAMSX3("TP_DTLEITU")[2]})
			aAdd(aEstrut, {"TP_HORA", "C", TAMSX3("TP_HORA")[1], TAMSX3("TP_HORA")[2]})
			aAdd(aEstrut, {"TP_POSCONT", "N", TAMSX3("TP_POSCONT")[1], TAMSX3("TP_POSCONT")[2]})
			aAdd(aEstrut, {"TP_ACUMCON", "N", TAMSX3("TP_ACUMCON")[1], TAMSX3("TP_ACUMCON")[2]})
			aAdd(aEstrut, {"TP_TIPOLAN", "C", TAMSX3("TP_TIPOLAN")[1], TAMSX3("TP_TIPOLAN")[2]})

			If Len(aCodPai) == 1
				cTextAux := StrTran(cTextQry, "$", "'" + aCodPai[1] + "'")
			Else
				For nI := 1 To (Len(aCodPai))
					If nI == 1
						cTextAux := StrTran(cTextQry, "$", "'" + aCodPai[nI] + "'",,1)
					Else
						cTextAux := StrTran(cTextAux, "$", "'" + aCodPai[nI] + "'",,1)
					EndIf
				Next nI
			EndIf
			cQuerySTP := ChangeQuery(cTextAux)
			cAliasSTP := GetNextAlias()

			oTmpSTP := FWTemporaryTable():New(cAliasSTP, aEstrut)
			oTmpSTP:AddIndex("1", {"TP_DTLEITU", "TP_HORA"})
			oTmpSTP:Create()

			dbUseArea(.T.,,cAliasSTP,(cAliasSTP),.F.)
			SqlToTrb(cQuerySTP,aEstrut,(cAliasSTP))

			lEntrada := .F.
			lSaida   := .F.

			dbSelectArea(cAliasSTP)
			dbSetOrder(1)
			dbGoTop()

			While (cAliasSTP)->(!EoF())
				dbSelectArea("STP")
				dbSetOrder(5)
				dbGoTop()

				If !dbSeek((cAliasSTP)->TP_FILIAL + cCodBem + (cAliasSTP)->TP_DTLEITU + (cAliasSTP)->TP_HORA,.T.) .And. STP->(!BoF())

					If MNTA877ATV(cCodBem, (cAliasSTP)->TP_DTLEITU, (cAliasSTP)->TP_HORA) //Se o bem filho estiver ativo na estrutura no período

						//Cria o registro no histórico (Registro de Entrada na estrutura da STZ)
						NGGRAVAHIS(cCodBem, (cAliasSTP)->TP_POSCONT, 0, StoD((cAliasSTP)->TP_DTLEITU), 0,0,(cAliasSTP)->TP_HORA, 1, (cAliasSTP)->TP_TIPOLAN, (cAliasSTP)->TP_FILIAL, (cAliasSTP)->TP_FILIAL)

						dbSelectArea("STZ")
						dbSetOrder(6)
						dbSeek((cAliasSTP)->TP_FILIAL + (cAliasSTP)->TP_CODBEM + cCodBem + (cAliasSTP)->TP_DTLEITU,.T.)
						If STZ->TZ_TIPOMOV == "S"

							//Cria o registro no histórico (Registro de Saída na estrutura da STZ)
							//A Variação dia é fixo em 0 pois ela será calculada depois
							NGGRAVAHIS(cCodBem, STZ->TZ_CONTSAI, 0, STZ->TZ_DATASAI, 0,0,STZ->TZ_HORASAI, 1, IIF((cAliasSTP)->TP_TIPOLAN == "I" .And. fTemInc((cAliasSTP)->TP_FILIAL, cCodBem), "C", (cAliasSTP)->TP_TIPOLAN), (cAliasSTP)->TP_FILIAL, (cAliasSTP)->TP_FILIAL)

						EndIf
						("STZ")->(dbCloseArea())
					EndIf

				ElseIf STP->TP_TIPOLAN == "I" .And. STP->TP_FILIAL != cFilCad
					RecLock("STP", .F.)
					STP->TP_POSCONT := (cAliasSTP)->TP_POSCONT
					STP->(MsUnLock())
				EndIf

				("STP")->(dbCloseArea())

				If (cAliasSTP)->TP_TIPOLAN == "V"
					(cAliasSTP)->(dbSkip(-1))
					dDtLeitu := (cAliasSTP)->TP_DTLEITU//Data de leitura e hora do registro anterior a virada
					cHora := (cAliasSTP)->TP_HORA
					(cAliasSTP)->(dbSkip())
					aAdd(aVrPai, {(cAliasSTP)->TP_CODBEM, dDtLeitu, cHora, (cAliasSTP)->TP_DTLEITU, (cAliasSTP)->TP_HORA})
				EndIf

				dbSelectArea(cAliasSTP)
				dbSkip()
			EndDo

			(cAliasSTP)->(dbCloseArea())
			fDelTTab(cAliasSTP)

			cQuerySTP := StrTran(cTextQry, "$", ValToSQL(cCodBem))
			cQuerySTP := ChangeQuery(cQuerySTP)
			cAliasSTP := GetNextAlias()

			oTmpSTP := FWTemporaryTable():New(cAliasSTP, aEstrut)
			oTmpSTP:AddIndex("1", {"TP_DTLEITU", "TP_HORA"})
			oTmpSTP:Create()

			dbUseArea(.T.,,cAliasSTP,(cAliasSTP),.F.)
			SqlToTrb(cQuerySTP,aEstrut,(cAliasSTP))

			dbSelectArea(cAliasSTP)
			dbSetOrder(1)
			dbGoTop()

			While (cAliasSTP)->(!EoF())
				dbSelectArea("STP")
				dbSetOrder(5)
				dbGoTop()

				If dbSeek((cAliasSTP)->TP_FILIAL + cCodBem + (cAliasSTP)->TP_DTLEITU + (cAliasSTP)->TP_HORA,.T.) .And. STP->(!BoF())
					/*Se o lançamento for inclusão, mas em outra filial, é transferência e deve entrar para calcular o acumulado*/
					If !(STP->TP_TIPOLAN == "I" .And. (!Empty(cFilCad) .And. STP->TP_FILIAL == cFilCad))

						nAcumCon := 0

						(cAliasSTP)->(dbSkip(-1))//Se o bem estava numa posição inativa no período, não tem contador repassado pelo pai
						If STP->(dbSeek((cAliasSTP)->TP_FILIAL + cCodBem + (cAliasSTP)->TP_DTLEITU + (cAliasSTP)->TP_HORA,.T.)) .And. !MNTA877ATV(cCodBem, (cAliasSTP)->TP_DTLEITU, (cAliasSTP)->TP_HORA)
							nAcumCon := STP->TP_ACUMCON
						EndIf
						(cAliasSTP)->(dbSkip())

						aArea := GetArea()
						dbSelectArea(cAliasSTZ)
						dbSetOrder(1)
						For nI := 1 To (Len(aCodPai))
							If dbSeek(cCodBem + aCodPai[nI], .T.)
								If (!MNTA877ATV(cCodBem, (cAliasSTZ)->TZ_DATAMOV, (cAliasSTZ)->TZ_HORACO1)) .Or. (cAliasSTP)->TP_TIPOLAN $ "QV"

									(cAliasSTP)->(dbSkip(-1))
									If STP->(dbSeek((cAliasSTP)->TP_FILIAL + cCodBem + (cAliasSTP)->TP_DTLEITU + (cAliasSTP)->TP_HORA,.T.))
										nAcumCon := STP->TP_ACUMCON
									EndIf
									(cAliasSTP)->(dbSkip())
									//nPosAnt := 0
									//nAcumAnt := 0
									Exit

								EndIf
							Else
								(cAliasSTP)->(dbSkip(-1))
								//Verificar se existe uma Saida no registro anterior do contador
								(cAliasSTZ)->(dbSetOrder(3))//Saída
								If dbSeek(cCodBem + aCodPai[nI] + "S" + (cAliasSTP)->TP_DTLEITU + (cAliasSTP)->TP_HORA,.T.);
										.And. !(STP->TP_TIPOLAN $ "QV")
									If STP->(dbSeek((cAliasSTP)->TP_FILIAL + cCodBem + (cAliasSTP)->TP_DTLEITU + (cAliasSTP)->TP_HORA,.T.))
										nAcumCon := STP->TP_ACUMCON
									EndIf
								EndIf

								(cAliasSTP)->(dbSkip())
							EndIf

							//Verifica se nao é uma movimentacao do bem Pai
							(cAliasSTZ)->(dbSetOrder(2))//Entrada
							If dbSeek(cCodBem + aCodPai[nI] + "E" +  (cAliasSTP)->TP_DTLEITU + (cAliasSTP)->TP_HORA,.T.);
									.And. !((cAliasSTP)->TP_TIPOLAN $ "QV") .And. (cAliasSTP)->TP_POSCONT == nPosAnt
								(cAliasSTP)->(dbSkip(-1))
									If STP->(dbSeek((cAliasSTP)->TP_FILIAL + cCodBem + (cAliasSTP)->TP_DTLEITU + (cAliasSTP)->TP_HORA,.T.))
										nAcumCon := STP->TP_ACUMCON
									EndIf
								(cAliasSTP)->(dbSkip())
							ElseIf dbSeek(cCodBem + aCodPai[nI] + "S" + (cAliasSTP)->TP_DTLEITU + (cAliasSTP)->TP_HORA,.T.);
									.And. !((cAliasSTP)->TP_TIPOLAN $ "QV") .And. (cAliasSTP)->TP_POSCONT == nPosAnt
								(cAliasSTP)->(dbSkip(-1))
									If STP->(dbSeek((cAliasSTP)->TP_FILIAL + cCodBem + (cAliasSTP)->TP_DTLEITU + (cAliasSTP)->TP_HORA,.T.))
										nAcumCon := STP->TP_ACUMCON
									EndIf
								(cAliasSTP)->(dbSkip())
							EndIf
						Next nI
						RestArea(aArea)

						If nAcumCon == 0 .And. (nPosAnt > 0 .Or. nAcumAnt > 0)
							nAcumCon := ((cAliasSTP)->TP_POSCONT - nPosAnt) + nAcumAnt
						EndIf

						If (cAliasSTP)->TP_TIPOLAN $ "QV"
							nAcumCon := nAcumAnt
						EndIf

						lQbPai := .F.
						dbSelectArea("STP")
						dbSetOrder(5)
						If dbSeek((cAliasSTP)->TP_FILIAL + cPaiEstr + (cAliasSTP)->TP_DTLEITU + (cAliasSTP)->TP_HORA, .F.)
							If STP->TP_TIPOLAN == "Q"
								lQbPai := .T.
								nAcumCon := nAcumAnt
							EndIf
						EndIf

						If !Empty(aVrPai) .And. !lQbPai
							nTemp := aScan(aVrPai, {|x|x[4] == DToS(STP->TP_DTLEITU) .And. x[5] == STP->TP_HORA})
							cfilSTP := STP->TP_FILIAL
							If nTemp > 0
								dbSelectArea("ST9")
								dbSetOrder(1)
								If dbSeek(cfilSTP + aVrPai[nTemp,1])
									nLimiPai := ST9->T9_LIMICON
								EndIf
								ST9->(dbCloseArea())

								dbSelectArea("STP")
								dbSetOrder(5)
								If dbSeek((cAliasSTP)->TP_FILIAL + aVrPai[nTemp,1] + aVrPai[nTemp,2] + aVrPai[nTemp,3])
									nCAntPai := STP->TP_POSCONT//poscont do pai anterior a virada
								EndIf
								If dbSeek((cAliasSTP)->TP_FILIAL + aVrPai[nTemp,1] + aVrPai[nTemp,4] + aVrPai[nTemp,5])
									nAcumCon := (nLimiPai - nCAntPai) + STP->TP_POSCONT + nAcumAnt
								EndIf
							EndIf
						EndIf

						dbSelectArea("STP")
						dbSetOrder(5)
						If dbSeek((cAliasSTP)->TP_FILIAL + cCodBem + (cAliasSTP)->TP_DTLEITU + (cAliasSTP)->TP_HORA, .F.)

							RecLock("STP", .F.)
							STP->TP_ACUMCON := nAcumCon
							STP->(MsUnLock())

							aArea := GetArea()
							nVarDia := NGVARIADT(cCodBem, STP->TP_DTLEITU, 1, nAcumCon, .T., .T., STP->TP_FILIAL)//Calcula Variação dia
							RestArea(aArea)

							RecLock("STP", .F.)
							STP->TP_VARDIA := nVarDia
							STP->(MsUnLock())

						EndIf

					Else

						 nAcumCon := STP->TP_ACUMCON

					EndIf

				EndIf

				nAcumAnt := nAcumCon
				nPosAnt := (cAliasSTP)->TP_POSCONT
				(cAliasSTP)->(dbSkip())

				EndDo

			("STP")->(dbCloseArea())

			(cAliasSTP)->(dbCloseArea())
			fDelTTab(cAliasSTP)

	EndIf

	(cAliasSTZ)->(dbCloseArea())
	fDelTTab(cAliasSTZ)

	//Ajusta o contador acumulado do Bem
	dbSelectArea("ST9")
	dbSetOrder(1)
	If dbSeek(xFilial("ST9") + cCodBem)
		Reclock("ST9",.F.)
		ST9->T9_CONTACU := nAcumCon
		MsUnlock()
	EndIf

	("ST9")->(dbCloseArea())

	//Chama função para correção do TQS
	MNT877TQS(cCodBem)

	RestArea(aAreaST9)

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT877TQS
Recria a TQS conforme informações da TQV e os dados corrigidos da STP.

@author Éwerton Cercal
@since 29/05/2015
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Function MNT877TQS(cBem)

	Local aAreaST9 := ST9->(GetArea())
	Local cAliasTQV := ""
	Local cAliasSTP := ""
	Local cAliasVrf := GetNextAlias()

	Local cVida  := "1"	//Vida que será incrementada
	Local nVida  := 0		//Vida que será incrementada
	Local aBanda := {	{"1","TQS->TQS_KMOR"},; //Array contendo valor do campo TQS_BANDAA
						{"2","TQS->TQS_KMR1"},; //com o seu respectivo campo de Contador
						{"3","TQS->TQS_KMR2"},;
						{"4","TQS->TQS_KMR3"},;
						{"5","TQS->TQS_KMR4"},;
						{"6","TQS->TQS_KMR5"},;
						{"7","TQS->TQS_KMR6"},;
						{"8","TQS->TQS_KMR7"},;
						{"9","TQS->TQS_KMR8"},;
						{"A","TQS->TQS_KMR9"}}

	Local nATRefer := 6	//A partir de qual caracter, se cortar a string, fica somente o campo.
	                    // Ex: "TQS->TQS_KMOR" => SubStr("TQS->TQS_KMOR",nATRefer) => "TQS_KMOR"
	Local nAcumul := 0	//Variável para armazenar valor acumulado
	Local nCont := 0		//Variável para contabilizar número de processamentos da TQS
	Local nI := 1			//Variável para laço
	Local nJ := 1			//Variável para laço
	Local aTQV := {}		//Variável que armazena a data e hora das bandas da TQV
	Local aCpos := {}		//Array contendo os campos da TQS

	///////////////////////////////////////////////////////////////////////////////////
	//Query para verificar se a TQS está inconsistente com o contador acumulado total//
	///////////////////////////////////////////////////////////////////////////////////

	cQryVrf := " SELECT T9_CONTACU, "
	cQryVrf += " (TQS_KMOR || TQS_KMR1 || TQS_KMR2 || TQS_KMR3 || TQS_KMR4) TQSTOTAL "
	cQryVrf += " FROM " + RetSQLName("ST9") + " ST9 "
	cQryVrf += " JOIN " + RetSQLName("TQS") + " TQS "
	cQryVrf += " ON T9_CODBEM = TQS_CODBEM "
	cQryVrf += " WHERE "// T9_CATBEM = 3 AND "
	cQryVrf += " T9_CONTACU <> (TQS_KMOR + TQS_KMR1 + TQS_KMR2 + TQS_KMR3 + TQS_KMR4) "
	cQryVrf += " AND T9_CODBEM = " + ValToSQL(cBem)
	cQryVrf += " ORDER BY T9_CODBEM "

	cQryVrf := ChangeQuery(cQryVrf)

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQryVrf), cAliasVrf, .F., .T.)

	If ReCountTMP(cAliasVrf) > 0

		dbSelectArea("SX3")
		dbSetOrder(1)
		dbSeek("TQS")

		If Empty(aCpos)

			While !EoF() .and. SX3->X3_ARQUIVO == "TQS"

				If SubStr(SX3->X3_CAMPO, 1, 6) == "TQS_KM"
					aAdd(aCpos, SX3->X3_CAMPO)
				EndIf

				dbSelectArea("SX3")
				dbSkip()

			End

		EndIf

		("SX3")->(dbCloseArea())

		//---------------------------------------------
		// Seta em 0 todas as bandas da TQS
		//---------------------------------------------
		cQryZera := " UPDATE " + RetSQLName("TQS")
		cQryZera += " SET "

		For nJ := 1 To (Len(aCpos) - 1)

			cQryZera += " " + aCpos[nJ] + " = 0, "

		Next nJ

		cQryZera += " " + aCpos[Len(aCpos)] + " = 0 "

		cQryZera += " WHERE TQS_CODBEM = " + ValToSQL(cBem)

		If TcSqlExec(cQryZera) <> 0
			UserException(TCSQLError())
		EndIf

		/////////////
		//Query TQV//
		/////////////
		cAliasTQV := GetNextAlias()

		cQueryTQV := " SELECT  * FROM " + RetSQLName("TQV") + " TQV "
		cQueryTQV += " WHERE (SELECT COUNT(*) FROM " + RetSQLName("TQV") + " TQV1 "
		cQueryTQV += "        WHERE TQV1.TQV_CODBEM = TQV.TQV_CODBEM AND TQV1.TQV_DTMEDI+TQV1.TQV_HRMEDI < TQV.TQV_DTMEDI+TQV.TQV_HRMEDI "
		cQueryTQV += "          AND TQV1.TQV_BANDA = TQV.TQV_BANDA AND D_E_L_E_T_ = '') = 0 "
		cQueryTQV += " AND D_E_L_E_T_ = '' "
		cQueryTQV += " AND TQV_CODBEM = " + ValToSQL(cBem)

		cQueryTQV += " ORDER BY TQV_CODBEM, TQV_DTMEDI + TQV_HRMEDI "

		cQueryTQV := ChangeQuery(cQueryTQV)

		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQueryTQV), cAliasTQV, .F., .T.)

		dbSelectArea(cAliasTQV)
		dbGoTop()

		//Grava dados em um array, para eventual criação de query sobre a STP com intervalos definidos
		While (cAliasTQV)->(!EoF())

			aAdd(aTQV, {(cAliasTQV)->TQV_CODBEM, ((cAliasTQV)->TQV_DTMEDI + TQV_HRMEDI), (cAliasTQV)->TQV_BANDA})

			dbSelectArea(cAliasTQV)
			dbSkip()

		End

		If !Empty(aTQV)
			For nI := 1 To (Len(aTQV) + 1)	//Enquanto não chegar ao fim dos registros da TQV

				/////////////
				//Query STP//
				/////////////
				cAliasSTP := GetNextAlias()

				cQrySTP := " SELECT MAX(TP_ACUMCON) ACUMUL FROM " + RetSQLName("STP") + " STP "
				cQrySTP += " JOIN " + RetSQLName("TQV") + " TQV ON TP_CODBEM = TQV_CODBEM "
				cQrySTP += " WHERE TP_CODBEM = " + ValToSQL(cBem)

				If nI == 1

					cQrySTP += " AND (TP_DTLEITU || TP_HORA) <= " + ValToSQL(aTQV[nI][2])

					cVida := aTQV[nI][3]
					nVida := aScan(aBanda, {|x| x[1] == cVida})

				ElseIf nI > 1 .And. nI <= (Len(aTQV))

					cQrySTP += " AND (TP_DTLEITU || TP_HORA) BETWEEN " + ValToSQL(aTQV[nI - 1][2]) + " AND " + ValToSQL(aTQV[nI][2])

					cVida := aTQV[nI - 1][3]
					nVida := aScan(aBanda, {|x| x[1] == cVida})

				ElseIf nI == (Len(aTQV) + 1)

					cQrySTP += " AND (TP_DTLEITU || TP_HORA) >= " + ValToSQL(aTQV[Len(aTQV)][2])

					cVida := aTQV[Len(aTQV)][3]
					nVida := aScan(aBanda, {|x| x[1] == cVida})

				EndIf

				cQrySTP += " AND STP.D_E_L_E_T_ <> '*' "

				cQrySTP := ChangeQuery(cQrySTP)

				dbUseArea(.T., "TOPCONN", TCGenQry(,,cQrySTP), cAliasSTP, .F., .T.)

				dbSelectArea(cAliasSTP)
				dbGoTop()

				nCont++

				// Se o campo existir, executa
				If NGCADICBASE(SubStr(aBanda[nVida][2], nATRefer), "A", "TQS", .F.)

					dbSelectArea("TQS")
					dbSetOrder(1)

					If nI <= Len(aTQV)
						If dbSeek(xFilial("TQS") + aTQV[nI][1])

							If nCont == 1

								RecLock("TQS",.F.)
								&(aBanda[nVida][2]) += (cAliasSTP)->ACUMUL
								TQS->(MsUnLock())

								nAcumul := (cAliasSTP)->ACUMUL

							Else

								RecLock("TQS",.F.)
								&(aBanda[nVida][2]) += (cAliasSTP)->ACUMUL - nAcumul
								TQS->(MsUnLock())

								nAcumul := (cAliasSTP)->ACUMUL

							EndIf

						EndIf
					Else

						If (cAliasSTP)->ACUMUL != 0

							If dbSeek(xFilial("TQS") + aTQV[Len(aTQV)][1])

								RecLock("TQS",.F.)
								&(aBanda[nVida][2]) += (cAliasSTP)->ACUMUL - nAcumul
								TQS->(MsUnLock())

								nAcumul := (cAliasSTP)->ACUMUL

							EndIf

						EndIf

					EndIf

					("TQS")->(dbCloseArea())

				EndIf
				(cAliasSTP)->(dbCloseArea())

			Next nI

		EndIf

		nAcumul := 0
		nCont := 0

		(cAliasTQV)->(dbCloseArea())

	EndIf

	(cAliasVrf)->(dbCloseArea())

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT877MAK
Função para marcar/desmarcar um bem.

@author Éwerton Cercal
@since 09/04/2015
@version P11
@return .T. - Lógico
/*/
//---------------------------------------------------------------------
Function MNT877MAK()

	If !(IsMark("OK", cMark))

		RecLock("TRB",.F.)
		TRB->OK := cMark
		TRB->(MsUnLock())

	Else

		RecLock("TRB", .F.)
		TRB->OK := Space(02)
		TRB->(MsUnLock())

	EndIf

	oMark:oBrowse:Refresh()

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT877MKT
Função para marcar/desmarcar todos os bens.

@author Éwerton Cercal
@since 09/04/2015
@version P11
@return .T. - Lógico
/*/
//---------------------------------------------------------------------
Function MNT877MKT()

	dbSelectArea("TRB")
	dbGoTop()

	While !Eof()

		If IsMark("OK", cMark)

			RecLock("TRB", .F.)
			Replace OK With Space(2)
			TRB->(MsUnLock())

		Else

			RecLock("TRB", .F.)
			Replace OK With cMark
			TRB->(MsUnLock())

		EndIf

		("TRB")->(dbSkip())

	End

	dbGoTop()

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT877VAL
Faz a validação dos parâmetros informados.

@author Éwerton Cercal
@since 22/05/2015
@version P11
@return lRetorno - Lógico
/*/
//---------------------------------------------------------------------
Function MNT877VAL()

	Local lRetorno := .T.

	If !Empty(cBemIni) .And. !ExistCpo("ST9", cBemIni)

		lRetorno := .F.

	ElseIf Empty(cBemFim) .Or. !AteCodigo("ST9", cBemIni, cBemFim)

		lRetorno := .F.

	EndIf

Return lRetorno
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT877EXP
Exporta dados para um arquivo .dbf.

@author Éwerton Cercal
@since 27/05/2015
@version P11
@return
/*/
//---------------------------------------------------------------------
Function MNT877EXP()

	Local cArqEXP := "\STPEXP.dbf"
	Local cIndExp := ""
	Local cChave := ""

	//Verifica o tamanho da filial do sistema. Caso não exista a função para a verificação, atribui o tamanho da filial da STP
	Local nTamFil := IIf(FindFunction("FWSizeFilial"), FWSizeFilial(), TamSX3("TP_FILIAL")[1])

	cIndExp := Left(cArqExp, 6) + "A"						//Índice de pesquisa
	cChave := "FILIAL + CODBEM + DTOS(DTLEITU) + HORA"	//Chave de pesquisa

	aDBFEXP := {}

	aAdd(aDBFEXP, {"FILIAL"  , "C", nTamFil, 0})
	aAdd(aDBFEXP, {"CODBEM"  , "C", 16, 0})
	aAdd(aDBFEXP, {"DTCOMPRA", "D",  8, 0})
	aAdd(aDBFEXP, {"ACUMUL1" , "N", 12, 0})
	aAdd(aDBFEXP, {"DTLEITU" , "D",  8, 0})
	aAdd(aDBFEXP, {"HORA"    , "C",  5, 0})
	aAdd(aDBFEXP, {"POSCONT" , "N",  9, 0})
	aAdd(aDBFEXP, {"ACUMCON" , "N", 12, 0})

	//Verifica se o arquivo já existe. Em caso negativo, cria-o.
	If !File("\STPEXP.dbf")

		dbCreate("\STPEXP.dbf", aDBFEXP, "DBFCDX")
		dbUseArea(.T., "DBFCDX", cArqEXP, "STPEXP", .T., .F.)	//Cria um alias para o .dbf

		IndRegua("STPEXP", cIndExp, cChave,, "", STR0042)		//Selecionando registros...
		dbClearIndex()
		dbSetIndex(cIndExp + OrdBagExt())	//Seta o índice

	Else

		dbUseArea(.T., "DBFCDX", cArqEXP, "STPEXP", .T., .F.)	//Cria um alias para o .dbf criado no Protheus_Data

		IndRegua("STPEXP", cIndExp, cChave,, "", STR0042)		//Selecionando registros...
		dbClearIndex()
		dbSetIndex(cIndExp + OrdBagExt())	//Seta o índice

	EndIf

	dbSelectArea("TRB7")
	dbGoTop()

	While TRB7->(!EoF())

		dbSelectArea("STPEXP")
		dbSetOrder(1)

		If !dbSeek(TRB7->FILIAL + TRB7->CODBEM + DTOS(TRB7->DTLEITU) + TRB7->HORA)

			RecLock("STPEXP", .T.)
			STPEXP->FILIAL   := TRB7->FILIAL
			STPEXP->CODBEM   := TRB7->CODBEM
			STPEXP->DTCOMPRA := STOD(TRB7->DTCOMPRA)
			STPEXP->ACUMUL1  := TRB7->ACUMUL1
			STPEXP->DTLEITU  := TRB7->DTLEITU
			STPEXP->HORA     := TRB7->HORA
			STPEXP->POSCONT  := TRB7->POSCONT
			STPEXP->ACUMCON  := TRB7->ACUMCON
			STPEXP->(MsUnlock())

		EndIf

		dbSelectArea("TRB7")
		dbSkip()

	End

	STPEXP->(dbCloseArea())

	//Apaga o índice temporário
	FErase(cIndExp + OrdBagExt())

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT877INC
Salva em uma TRB os bens inconsistentes para serem corrigidos.

Condição de inconsistência:

- Não haver registro de inclusão para o bem na STP

@author Éwerton Cercal
@since 28/05/2015
@version P11
@return
/*/
//---------------------------------------------------------------------
Function MNT877INC()

	Local cQueryInc := ""
	Local cAliasInc := GetNextAlias()

	Local cQueryOut := ""
	Local cAliasOut := GetNextAlias()

	Local nI := 0

	Local _cGetDB := TcGetDb()		//Obtém qual o Banco de Dados corrente

	//Verifica o tamanho da filial do sistema. Caso não exista a função para a verificação, atribui o tamanho da filial da STP
	Local nTamFil := IIf(FindFunction("FWSizeFilial"), FWSizeFilial(), TamSX3("TP_FILIAL")[1])

	//Variáveis para uso na TRB
	Private aDBFB  := {}

	//Estrutura da tabela temporária
	aAdd(aDBFB, {"CODBEM", "C", 16, 0})

	//Cria a tabela temporária
	oTmpInc := FWTemporaryTable():New("TRB2", aDBFB)
	oTmpInc:AddIndex("1", {"CODBEM"})
	oTmpInc:Create()

	aAdd(aDBFTRB7, {"FILIAL"  , "C", nTamFil, 0})
	aAdd(aDBFTRB7, {"CODBEM"  , "C", TamSX3("T9_CODBEM")[1], 0})
	aAdd(aDBFTRB7, {"DTCOMPRA", "C",  8, 0})
	aAdd(aDBFTRB7, {"ACUMUL1" , "N", 12, 0})
	aAdd(aDBFTRB7, {"DTLEITU" , "D",  8, 0})
	aAdd(aDBFTRB7, {"HORA"    , "C",  5, 0})
	aAdd(aDBFTRB7, {"POSCONT" , "N",  9, 0})
	aAdd(aDBFTRB7, {"ACUMCON" , "N", 12, 0})

	//Cria a tabela temporária
	oTmpTRB7 := FWTemporaryTable():New("TRB7", aDBFTRB7)
	oTmpTRB7:AddIndex("1", {"FILIAL", "CODBEM", "DTOS(DTLEITU)", "HORA"})
	oTmpTRB7:Create()

	//Cria query com registros que possuem inclusão
	cQueryInc := " SELECT DISTINCT T9_CODBEM "
	cQueryInc += " FROM " + RetSQLName("ST9") + " ST9 JOIN " + RetSQLName("STP") + " STP "
	cQueryInc += " ON T9_CODBEM = TP_CODBEM "
	cQueryInc += " WHERE T9_FILIAL = " + ValToSQL(xFilial("ST9"))

	If !Empty(cBemFim) .And. !lMark .And. lParam		//Se não estiver vazio e tiver vindo da função de Parâmetros

   		cQueryInc += " AND T9_CODBEM BETWEEN " + ValToSQL(cBemIni) + " AND " + ValToSQL(cBemFim)

	ElseIf !Empty(aBens) .And. lMark .And. !lParam	//Se não estiver vazio e tiver vindo da função de MarkBrowse

		cQueryInc += " AND T9_CODBEM = " + ValToSQL(aBens[1]) + " OR "

		For nI := 1 To (Len(aBens) - 1)

			cQueryInc += " T9_CODBEM = " + ValToSQL(aBens[nI]) + " OR "

		Next nI

		cQueryInc += " T9_CODBEM = " + ValToSQL(aBens[Len(aBens)])

	EndIf

	cQueryInc += " AND T9_FILIAL = TP_FILIAL "
//	cQueryInc += " AND T9_CATBEM = '3' "
	cQueryInc += " AND T9_TEMCONT = 'P' "

	If lSitBem
		cQueryInc += " AND T9_SITBEM <> 'I' "
	EndIf

	cQueryInc += " AND TP_TIPOLAN = 'I' "
	cQueryInc += " AND STP.D_E_L_E_T_ <> '*' "

	cQueryInc := ChangeQuery(cQueryInc)

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQueryInc), cAliasInc, .F., .T.)

	DbSelectArea(cAliasInc)
	DbGoTop()

	//Grava os registros da query em uma TRB
	While (cAliasInc)->(!EoF())

		dbSelectArea("TRB2")

		RecLock("TRB2", .T.)
		TRB2->CODBEM := (cAliasInc)->T9_CODBEM
		TRB2->(MsUnlock())

		dbSelectArea(cAliasInc)
		dbSkip()

	End

	(cAliasInc)->(dbCloseArea())

	//Cria TRB com registros que tenham Tipo Lançamento diferente de 'I' - 'Inclusão'
	cQueryOut := " SELECT DISTINCT T9_FILIAL, T9_CODBEM, T9_DTCOMPR "
	cQueryOut += " FROM " + RetSQLName("ST9") + " ST9 JOIN " + RetSQLName("STP") + " STP "
	cQueryOut += " ON T9_CODBEM = TP_CODBEM "
	cQueryOut += " WHERE T9_FILIAL = " + ValToSQL(xFilial("ST9"))

	If !Empty(cBemFim) .And. !lMark .And. lParam		//Se não estiver vazio e tiver vindo da função de Parâmetros

   		cQueryOut += " AND T9_CODBEM BETWEEN " + ValToSQL(cBemIni) + " AND " + ValToSQL(cBemFim)

	ElseIf !Empty(aBens) .And. lMark .And. !lParam	//Se não estiver vazio e tiver vindo da função de MarkBrowse

		cQueryOut += " AND T9_CODBEM = " + ValToSQL(aBens[1]) + " OR "

		For nI := 1 To (Len(aBens) - 1)

			cQueryOut += " T9_CODBEM = " + ValToSQL(aBens[nI]) + " OR "

		Next nI

		cQueryOut += " T9_CODBEM = " + ValToSQL(aBens[Len(aBens)])

	EndIf

	cQueryOut += " AND T9_FILIAL = TP_FILIAL "
//	cQueryOut += " AND T9_CATBEM = '3' "
	cQueryOut += " AND T9_TEMCONT = 'P' "

	If lSitBem
		cQueryOut += " AND T9_SITBEM <> 'I' "
	EndIf

	cQueryOut += " AND TP_TIPOLAN <> 'I' "
	cQueryOut += " AND STP.D_E_L_E_T_ <> '*' "

	cQueryOut := ChangeQuery(cQueryOut)

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQueryOut), cAliasOut, .F., .T.)

	dbSelectArea(cAliasOut)
	dbGoTop()

	//Verifica quais bens estão na query mas não estão na TRB
	While (cAliasOut)->(!EoF())

		dbSelectArea("TRB2")
		dbGoTop()

		If !DbSeek((cAliasOut)->T9_CODBEM)

			//Se a data de compra estiver preenchida, envia a mesma. Senão, campo data em branco
			dDtCompra := IIf(!Empty((cAliasOut)->T9_DTCOMPR), (cAliasOut)->T9_DTCOMPR, CtoD("  /  /  "))

			cAlias1STP := GetNextAlias()

			//Cria query que pega o primeiro registro do bem sem STP de inclusão
			If AllTrim(_cGetDB) <> "ORACLE"	//Caso não seja ORACLE, utiliza comando TOP 1

				cQryGetTP := " SELECT TOP 1 STP1.R_E_C_N_O_ RECNOSTP "
				cQryGetTP += " FROM " + RetSQLName("STP") + " STP1 "
				cQryGetTP += " WHERE (SELECT COUNT(*) FROM " + RetSQLName("STP") + " STP2 "
				cQryGetTP += " WHERE  STP1.TP_CODBEM = STP2.TP_CODBEM AND STP1.TP_TIPOLAN IN ('P', 'A') AND STP2.D_E_L_E_T_ = ' ')  = 0 "
				cQryGetTP += " AND TP_CODBEM = " + ValToSQL((cAliasOut)->T9_CODBEM)
				cQryGetTP += " AND STP1.D_E_L_E_T_ = ' ' "

				cQryGetTP := ChangeQuery(cQryGetTP)

				dbUseArea(.T., "TOPCONN", TCGenQry(,,cQryGetTP), cAlias1STP, .F., .T.)

			Else	//Caso seja ORACLE, modifica query para obter mesmo resultado com TOP 1

				cQryGetTP := " SELECT STP.R_E_C_N_O_ RECNOSTP "
				cQryGetTP += " FROM (SELECT * FROM " + RetSQLName("STP") + " STP "
				cQryGetTP += " WHERE TP_CODBEM = " + ValToSQL((cAliasOut)->T9_CODBEM)
				cQryGetTP += " AND STP.D_E_L_E_T_ = ' ') "
				cQryGetTP += " WHERE ROWNUM < 2 "

				cQryGetTP := ChangeQuery(cQryGetTP)

				dbUseArea(.T., "TOPCONN", TCGenQry(,,cQryGetTP), cAlias1STP, .F., .T.)

			EndIf

			dbSelectArea("STP")
			dbGoTo((cAlias1STP)->RECNOSTP)

			If Empty(dDtCompra)

				//Armazena os dados em uma TRB que será repassado ao .dbf
				RecLock("TRB7", .T.)
				TRB7->FILIAL   := STP->TP_FILIAL
				TRB7->CODBEM   := STP->TP_CODBEM
				TRB7->DTCOMPRA := DTOS(dDtCompra)
				TRB7->ACUMUL1  := 0
				TRB7->DTLEITU  := STP->TP_DTLEITU
				TRB7->HORA     := STP->TP_HORA
				TRB7->POSCONT  := STP->TP_POSCONT
				TRB7->ACUMCON  := STP->TP_ACUMCON
				TRB7->(MsUnlock())
				(cAlias1STP)->(dbCloseArea())

				lInconsist := .T.

			Else

				//Corrige registros inconsistentes
				MNT877COR(STP->TP_FILIAL, STP->TP_CODBEM, STP->TP_POSCONT, dDtCompra, 0, STP->TP_HORA)
				(cAlias1STP)->(dbCloseArea())

			EndIf

			("STP")->(dbCloseArea())

		EndIf

		dbSelectArea(cAliasOut)
		dbSkip()

	End

	(cAliasOut)->(dbCloseArea())

	//Apaga a tabela temporária
	fDelTTab("TRB2")

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT877IMP
Importa dados de uma planilha Excel.

@author Éwerton Cercal
@since 27/05/2015
@version P11
@return
/*/
//---------------------------------------------------------------------
Function MNT877IMP()

	Local oDlgExp
	Local cCaminho  := "\STPEXP.dbf"
	Local cIndExp := ""
	Local cChave := ""
	Local cMsg := ""
	Local oBtnInfo
	Local aButtons := {}

	cIndExp := Left(cCaminho, 6) + "B"	//Índice de pesquisa
	cChave := "CODBEM"					//Chave de pesquisa

	Private cAliasExp := GetNextAlias ()
	Private aCols   := {}
	Private aHeader := {}
	Private aAlterCols := {"DTCOMPRA", "ACUMUL1"}	//Campos que podem ser alterados na NewGetDados
	Private nDtComp := 0							//Posição do campo "DTCOMPRA"
	Private nAcumul := 0							//Posição do campo "ACUMUL1"
	Private nDtLeit := 0							//Posição do campo "DTLEITU"
	Private nAcumco := 0							//Posição do campo "ACUMCON"
	Private nCodBem := 0							//Posição do campo "CODBEM"
	Private nPoscon := 0							//Posição do campo "POSCONT"
	Private nHora   := 0							//Posição do campo "HORA"
	Private nFilial := 0							//Posição do campo "FILIAL"
	Private aSize   := MsAdvSize()					//Array com coordenadas para dimensionamento de janelas

	If !File(cCaminho)
		MsgInfo(STR0039)	//"Não existem inconsistências a serem sanadas.
		Return .T.
	Else
		dbUseArea(.T.,, cCaminho, cAliasExp, .F.)	//Cria um alias para o .dbf criado no Protheus_Data
	EndIf

	IndRegua(cAliasExp, cIndExp, cChave,, "", STR0042)	//Selecionando registros...
	dbClearIndex()
	dbSetIndex(cIndExp + OrdBagExt())

	dbSelectArea("SX3")
	dbSetOrder(2)

	aHeader := {}

	////////////////
	//Campo Filial//
	////////////////
	dbSeek("TP_FILIAL")
	aAdd(aHeader, {Trim(X3_TITULO),;	//Título
					"FILIAL",;			//Nome do Campo
					X3_PICTURE,;		//Picture
					X3_TAMANHO,;		//Tamanho
					X3_DECIMAL,;		//Casas Decimais
					,;					//Valid
					"€€€€€€€€€€€€€€€",;	//X3_USADO
					X3_TIPO,;			//Tipo de Campo
					Nil,;				//F3
					"V"})				//Contexto Visual

	//////////////////
	//Campo Cód. Bem//
	//////////////////
	dbSeek("TP_CODBEM")
	aAdd(aHeader, {Trim(X3_TITULO),;	//Título
					"CODBEM",;			//Nome do Campo
					X3_PICTURE,;		//Picture
					X3_TAMANHO,;		//Tamanho
					X3_DECIMAL,;		//Casas Decimais
					,;					//Valid
					"€€€€€€€€€€€€€€€",;	//X3_USADO
					X3_TIPO,;			//Tipo de Campo
					Nil,;				//F3
					"V"})				//Contexto Visual

	/////////////////////
	//Campo Data Compra//
	/////////////////////
	dbSeek("T9_DTCOMPR")
	aAdd(aHeader, {Trim(X3_TITULO),;	//Título
					"DTCOMPRA",;		//Nome do Campo
					X3_PICTURE,;		//Picture
					X3_TAMANHO,;		//Tamanho
					X3_DECIMAL,;		//Casas Decimais
					,;					//Valid
					"€€€€€€€€€€€€€€€",;	//X3_USADO
					X3_TIPO,;			//Tipo de Campo
					Nil,;				//F3
					"R"})				//Contexto Real

	///////////////////////////
	//Campo Acumulado Inicial//
	///////////////////////////
	dbSeek("TP_ACUMCON")
	aAdd(aHeader, {STR0023,;			//Título##"Ac. Inicial"
					"ACUMUL1",;			//Nome do Campo
					X3_PICTURE,;		//Picture
					X3_TAMANHO,;		//Tamanho
					X3_DECIMAL,;		//Casas Decimais
					,;					//Valid
					"€€€€€€€€€€€€€€€",;	//X3_USADO
					X3_TIPO,;			//Tipo de Campo
					Nil,;				//F3
					"R",;				//Contexto Real
					,;					//CBox
					,;					//Relação
					"IIf((oGetExp:aCols[oGetExp:nAt][nAcumco]) == 0, .F., .T.)"})	//When

	//////////////////////
	//Campo Data Leitura//
	//////////////////////
	dbSeek("TP_DTLEITU")
	aAdd(aHeader, {Trim(X3_TITULO),;	//Título
					"DTLEITU",;			//Nome do Campo
					X3_PICTURE,;		//Picture
					X3_TAMANHO,;		//Tamanho
					X3_DECIMAL,;		//Casas Decimais
					,;					//Valid
					"€€€€€€€€€€€€€€€",;	//X3_USADO
					X3_TIPO,;			//Tipo de Campo
					Nil,;				//F3
					"V"})				//Contexto Visual

	//////////////
	//Campo Hora//
	//////////////
	dbSeek("TP_HORA")
	aAdd(aHeader, {Trim(X3_TITULO),;	//Título
					"HORA",;			//Nome do Campo
					X3_PICTURE,;		//Picture
					X3_TAMANHO,;		//Tamanho
					X3_DECIMAL,;		//Casas Decimais
					,;					//Valid
					"€€€€€€€€€€€€€€€",;	//X3_USADO
					X3_TIPO,;			//Tipo de Campo
					Nil,;				//F3
					"V"})				//Contexto Visual

	//////////////////////////
	//Campo Posição Contador//
	//////////////////////////
	dbSeek("TP_POSCONT")
	aAdd(aHeader, {Trim(X3_TITULO),;	//Título
					"POSCONT",;			//Nome do Campo
					X3_PICTURE,;		//Picture
					X3_TAMANHO,;		//Tamanho
					X3_DECIMAL,;		//Casas Decimais
					,;					//Valid
					"€€€€€€€€€€€€€€€",;	//X3_USADO
					X3_TIPO,;			//Tipo de Campo
					Nil,;				//F3
					"V"})				//Contexto Visual

	///////////////////
	//Campo Acumulado//
	///////////////////
	dbSeek("TP_ACUMCON")
	aAdd(aHeader, {Trim(X3_TITULO),;	//Título
					"ACUMCON",;			//Nome do Campo
					X3_PICTURE,;		//Picture
					X3_TAMANHO,;		//Tamanho
					X3_DECIMAL,;		//Casas Decimais
					,;					//Valid
					"€€€€€€€€€€€€€€€",;	//X3_USADO
					X3_TIPO,;			//Tipo de Campo
					Nil,;				//F3
					"V"})				//Contexto Visual

	("SX3")->(dbCloseArea())

	nFilial := aScan(aHeader, {|x| AllTrim(Upper(x[2])) == "FILIAL"})	//Posição Campo Filial
	nDtComp := aScan(aHeader, {|x| AllTrim(Upper(x[2])) == "DTCOMPRA"})	//Posição Campo Data Compra
	nAcumul := aScan(aHeader, {|x| AllTrim(Upper(x[2])) == "ACUMUL1"})	//Posição Campo Acumulado Inicial
	nDtLeit := aScan(aHeader, {|x| AllTrim(Upper(x[2])) == "DTLEITU"})	//Posição Campo Data Leitura
	nAcumco := aScan(aHeader, {|x| AllTrim(Upper(x[2])) == "ACUMCON"})	//Posição Campo Acumulado
	nCodBem := aScan(aHeader, {|x| AllTrim(Upper(x[2])) == "CODBEM"})	//Posição Campo Código Bem
	nPoscon := aScan(aHeader, {|x| AllTrim(Upper(x[2])) == "POSCONT"})	//Posição Campo Pos. Contador
	nHora   := aScan(aHeader, {|x| AllTrim(Upper(x[2])) == "HORA"})		//Posição Campo Hora

	While (cAliasExp)->(!EoF())

		//Adiciona para o aCols os dados do .dbf
		aAdd(aCols, {(cAliasExp)->FILIAL, (cAliasExp)->CODBEM, (cAliasExp)->DTCOMPRA, (cAliasExp)->ACUMUL1, (cAliasExp)->DTLEITU,;
		             (cAliasExp)->HORA, (cAliasExp)->POSCONT, (cAliasExp)->ACUMCON, .F.})

		dbSelectArea(cAliasExp)
		dbSkip()

	End

	If Empty(aCols)
		MsgInfo(STR0039)	//Não há inconsistências a serem sanadas.
		lProccess := .F.
		Return .T.
	EndIf

	cMsg := STR0045							//"As seguintes colunas referem-se a:"
	cMsg += CRLF + CRLF
	cMsg += Space(5) + STR0046 + CRLF		//"1 - Filial do Bem"
	cMsg += Space(5) + STR0047 + CRLF		//"2 - Código do Bem"
	cMsg += Space(5) + STR0048 + CRLF		//"3 - Data de Compra do Bem"
	cMsg += Space(5) + STR0049 + CRLF		//"4 - Acumulado do Registro de Inclusão"
	cMsg += Space(5) + STR0050 + CRLF		//"5 - Data de Leitura do primeiro registro existente no Histórico de Contador"
	cMsg += Space(5) + STR0051 + CRLF		//"6 - Hora de Leitura do primeiro registro existente no Histórico de Contador"
	cMsg += Space(5) + STR0052 + CRLF		//"7 - Acumulado do primeiro registro existente no Histórico de Contador"
	cMsg += CRLF
	cMsg += STR0053							//"É necessário que seja informado a Data de Compra e o Acumulado para Inclusão
											//para efetivar a correção."

	MsgInfo(cMsg)

	Define MsDialog oDlgExp Title STR0019 From aSize[7],0 To aSize[6],aSize[5] Pixel Of oMainWnd //"Correção de Dados"

		oGetExp := MsNewGetDados():New(0, 1, aSize[6] - 80, aSize[5], GD_UPDATE,;
                    {|| MNT877LIN()}, {|| AllWaysTrue()},, aAlterCols,, 9999,,,, oDlgExp, aHeader, aCols)

		oGetExp:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		oGetExp:oBrowse:Default()
		oGetExp:oBrowse:Refresh()

		aAdd(aButtons, {, {|| MsgInfo(cMsg)}, STR0006, STR0006, {|| .T.}})	//"Informações"

		@ -15,-15 Button oBtnInfo Prompt "..." Size 1,1 Pixel Of oDlgExp	//Botão de Informações

	Activate MsDialog oDlgExp On Init (EnchoiceBar(oDlgExp, {|| IIf(MNT877VLGD(), MNT877GRV() .And. oDlgExp:End(), .F.)}, {|| oDlgExp:End()}),;
										AlignObject(oDlgExp, {oGetExp:oBrowse}, 1),, @aButtons)

	(cAliasExp)->(dbCloseArea())

	//Apaga o índice temporário
	FErase(cIndExp + OrdBagExt())

	cMsg := ""

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT877LIN
Critica se a linha digitada está correta.

@author Éwerton Cercal
@since 03/06/2015
@version P11
@return
/*/
//---------------------------------------------------------------------
Function MNT877LIN()

	If Empty(oGetExp:aCols[oGetExp:nAt][nDtComp])
		ShowHelpDlg("ATENCAO", {STR0024}, 1, {STR0025}, 1)	//"Data de Compra não foi informada!"##"Informar uma data de compra para o bem."
		Return .F.
	Else
		If oGetExp:aCols[oGetExp:nAt][nDtComp] > dDataBase
			ShowHelpDlg("ATENCAO", {STR0026}, 1, {STR0027}, 1)	//"Data de Compra maior que a data atual."##"Informar uma data válida para o bem."
			Return .F.
		ElseIf oGetExp:aCols[oGetExp:nAt][nDtComp] > oGetExp:aCols[oGetExp:nAt][nDtLeit]
			ShowHelpDlg("ATENCAO", {STR0028}, 1,;	//"Data de Compra é maior que data do primeiro registro do histórico de contador."
										{STR0029}, 1)	//"Informar uma data anterior a data de leitura do histórico."
			Return .F.
		EndIf
	EndIf

	If !((oGetExp:aCols[oGetExp:nAt][nAcumco]) == 0)
		If Empty(oGetExp:aCols[oGetExp:nAt][nAcumul]) .Or. oGetExp:aCols[oGetExp:nAt][nAcumul] == 0 .Or. oGetExp:aCols[oGetExp:nAt][nAcumul] < 0
			ShowHelpDlg("ATENCAO", {STR0030}, 1, {STR0031}, 1)//"Acumulado inicial vazio ou igual a 0!"##"Informe um valor para o acumulado inicial."
			Return .F.
		Else
			If (oGetExp:aCols[oGetExp:nAt][nAcumul] > oGetExp:aCols[oGetExp:nAt][nAcumco]) .Or. oGetExp:aCols[oGetExp:nAt][nAcumul] < 0
				ShowHelpDlg("ATENCAO", {STR0032}, 1,;	//"Acumulado inicial maior que o acumulado do primeiro registro do histórico de contador."
											{STR0033}, 1)	//"Informe um valor válido para o acumulado inicial."
				Return .F.
			EndIf
		EndIf
	EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT877VLGD
Validação ao confirmar alterações.

@author Éwerton Cercal
@since 10/06/2015
@version P11
@return
/*/
//---------------------------------------------------------------------
Function MNT877VLGD()

	Local nI := 0

	For nI := 1 To Len(oGetExp:aCols)

		If Empty(oGetExp:aCols[nI][nDtComp]) .And. oGetExp:aCols[nI][nAcumul] <> 0
			ShowHelpDlg("ATENCAO", {STR0024}, 1, {STR0025}, 1)	//"Data de Compra não foi informada!"##"Informar uma data de compra para o bem."
			Return .F.
		Else
			If oGetExp:aCols[nI][nDtComp] > dDataBase
				ShowHelpDlg("ATENCAO", {STR0026}, 1, {STR0027}, 1)//"Data de Compra maior que a data atual."##"Informar uma data válida para o bem."
				Return .F.
			ElseIf oGetExp:aCols[nI][nDtComp] > oGetExp:aCols[nI][nDtLeit]
				ShowHelpDlg("ATENCAO", {STR0028}, 1,;	//"Data de Compra é maior que data do primeiro registro do histórico de contador."
											{STR0029}, 1)	//"Informar uma data anterior a data de leitura do histórico."
				Return .F.
			EndIf
		EndIf

		If !((oGetExp:aCols[nI][nAcumco]) == 0)
			If Empty(oGetExp:aCols[nI][nAcumul]) .Or. oGetExp:aCols[nI][nAcumul] == 0 .Or. oGetExp:aCols[nI][nAcumul] < 0
				ShowHelpDlg("ATENCAO", {STR0030}, 1, {STR0031}, 1)//"Acumulado inicial vazio ou igual a 0!
				                                                  //"##"Informe um valor para o acumulado inicial."
				Return .F.
			Else
				If (oGetExp:aCols[nI][nAcumul] > oGetExp:aCols[nI][nAcumco]) .Or. oGetExp:aCols[nI][nAcumul] < 0
					ShowHelpDlg("ATENCAO", {STR0032}, 1,;//"Acumulado inicial maior que o acumulado do primeiro registro do histórico de contador."
												{STR0033}, 1)	//"Informe um valor válido para o acumulado inicial."
					Return .F.
				EndIf
			EndIf
		EndIf

	Next nI

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT877GRV
Processa os itens modificados da GetDados.

@author Éwerton Cercal
@since 03/06/2015
@version P11
@return
/*/
//---------------------------------------------------------------------
Function MNT877GRV()

	Local nI := 0
	Local lAtt := .F.

	For nI := 1 To Len(oGetExp:aCols)

		If !Empty(oGetExp:aCols[nI][nDtComp])	//Se não estiver vazio a Data de Compra, processa o bem, criando registro de inclusão

			MNT877COR(oGetExp:aCols[nI][nFilial], oGetExp:aCols[nI][nCodBem], oGetExp:aCols[nI][nPoscon], oGetExp:aCols[nI][nDtComp],;
			          oGetExp:aCols[nI][nAcumul], oGetExp:aCols[nI][nHora])
			lAtt := .T.

			dbSelectArea(cAliasExp)
			dbSetOrder(1)

			If dbSeek(oGetExp:aCols[nI][nCodBem])	//Deleta o bem do arquivo .dbf após corrigido
				dbDelete()
			EndIf

			(cAliasExp)->(dbCloseArea())

		EndIf

	Next nI

	If lAtt

		MsgInfo(STR0034)	//Registros atualizados inseridos no histórico de contador! Retornando ao menu principal...
		lProccess := .T.

	Else

		MsgInfo(STR0035)	//Não houveram atualizações de registros. Encerrando a execução da rotina...
		lProccess := .F.

	EndIf

Return lAtt
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT877COR
Corrige os registros inconsistentes.

@author Éwerton Cercal
@since 03/06/2015
@version P11
@return
/*/
//---------------------------------------------------------------------
Function MNT877COR(cFiliBem, cCodBem, cPosCont, dDtLeitu, nAcumul, cHora)

	If ValType(dDtLeitu) != "D"
		dDtLeitu := STOD(dDtLeitu)
	EndIf

	//Grava histórico de inclusão
	NGGRAVAHIS(cCodBem, cPosCont, 1, dDtLeitu, nAcumul, 0, cHora, 1, "I")

	//Grava a data de compra informada no Bem
	dbSelectArea("ST9")
	dbSetOrder(1)
	If dbSeek(cFiliBem + cCodBem)
		RecLock("ST9", .F.)
		ST9->T9_DTCOMPR := dDtLeitu
		ST9->(MsUnlock())
	EndIf
	("ST9")->(dbCloseArea())

Return .T.
//---------------------------------------------------------------------------------------
/*/{Protheus.doc} MNT877LOG
Lista os bens que foram processados.

@author Éwerton Cercal
@since 22/06/2015
@version P11
@return Nil Nulo
/*/
//---------------------------------------------------------------------------------------
Function MNT877LOG(aProc, aNaoProc)

	Local cTexto := ""
	Local oFont
	Local cMask  := STR0056 //"Arquivos Texto (*.TXT) |*.txt|"
	Local oDlgMot
	Local nI := 0

	Private aLog := Array(1)

	If Empty(aProc) .And. Empty(aNaoProc)

		cTexto := STR0059	//"Nenhum bem foi processado."

	ElseIf Empty(aProc) .And. !Empty(aNaoProc)

		///////////////////////////////////////////////////
		//	Log de Bens que não podem ser processados	//
		///////////////////////////////////////////////////

		cTexto := STR0063 //"Os seguintes bens não podem ser processados: "
		cTexto += CRLF + CRLF

		For nI := 1 To Len(aNaoProc)

			cTexto += aNaoProc[nI][1] + " - " + aNaoProc[nI][2] + CRLF

		Next nI

		If !Empty(cTexto)
			aLog[1] := {cTexto}
			Define Font oFont Name "Courier New" Size 5,0
			Define MsDialog oDlgMot Title STR0064 From 3,0 To 340,417 Color CLR_BLACK, CLR_WHITE Pixel Style DS_MODALFRAME //"Bens Não Processados"
				@ 5,5 Get oMemo  Var cTexto Memo Size 200,145 Of oDlgMot Pixel
					oMemo:bRClicked := {|| AllwaysTrue()}
					oMemo:oFont := oFont
					oMemo:lReadOnly := .T.

				Define SButton From 153,175 Type 1 Action oDlgMot:End() Enable Of oDlgMot Pixel
				Define SButton From 153,145 Type 13 Action (cFile := cGetFile(cMask, OemToAnsi(STR0060)), If(cFile == "", .T.,;
				                                  MemoWrite(cFile, cTexto)),) Enable Of oDlgMot Pixel	//"Salvar Como..."
			Activate MsDialog oDlgMot Centered
		EndIf

	ElseIf !Empty(aProc) .And. Empty(aNaoProc)

		/////////////////////////////////////////
		//	Log de Bens que foram processados	//
		////////////////////////////////////////

		cTexto := STR0057 //"Os seguintes bens foram processados: "
		cTexto += CRLF + CRLF

		For nI := 1 To Len(aProc)

			cTexto += aProc[nI] + CRLF

		Next nI

		If !Empty(cTexto)
			aLog[1] := {cTexto}
			Define Font oFont Name "Courier New" Size 5,0
			Define MsDialog oDlgMot Title STR0058 From 3,0 To 340,417 Color CLR_BLACK, CLR_WHITE Pixel Style DS_MODALFRAME //"Bens Processados"
				@ 5,5 Get oMemo  Var cTexto Memo Size 200,145 Of oDlgMot Pixel
					oMemo:bRClicked := {|| AllwaysTrue()}
					oMemo:oFont := oFont
					oMemo:lReadOnly := .T.

				Define SButton From 153,175 Type 1 Action oDlgMot:End() Enable Of oDlgMot Pixel
				Define SButton From 153,145 Type 13 Action (cFile := cGetFile(cMask, OemToAnsi(STR0060)), If(cFile == "", .T.,;
				                                  MemoWrite(cFile, cTexto)),) Enable Of oDlgMot Pixel	//"Salvar Como..."
			Activate MsDialog oDlgMot Centered
		EndIf

	EndIf

	cTexto := ""

	If !Empty(aProc)
		aProc := {}
	ElseIf !Empty(aNaoProc)
		aNaoProc := {}
	EndIf

Return
//---------------------------------------------------------------------------------------
/*/{Protheus.doc} MNT877DTH
Ajusta bens com data de leitura e/ou hora em brancos.

@author Éwerton Cercal
@since 23/06/2015
@version P11
@return Nil Nulo
/*/
//---------------------------------------------------------------------------------------
Function MNT877DTH(cCodBem)

	Local cQry1STP  := ""
	Local cAliasTP1 := GetNextAlias()
	Local cQry2STP  := ""
	Local cAliasTP2 := GetNextAlias()

	Local dDtLeitu := ""
	Local cHoraLei := ""

	cQry1STP := " SELECT R_E_C_N_O_ FROM " + RetSQLName("STP") + " STP "
	cQry1STP += " WHERE TP_FILIAL = " + ValToSQL(xFilial("STP"))
	cQry1STP += " AND TP_CODBEM = " + ValToSQL(cCodBem)
	cQry1STP += " AND TP_TIPOLAN = 'I' "
	cQry1STP += " AND D_E_L_E_T_ <> '*'"

	cQry1STP := ChangeQuery(cQry1STP)

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry1STP), cAliasTP1, .F., .T.)

	dbSelectArea(cAliasTP1)
	dbGoTop()

	cQry2STP := " SELECT R_E_C_N_O_ FROM " + RetSQLName("STP") + " STP "
	cQry2STP += " WHERE TP_FILIAL = " + ValToSQL(xFilial("STP"))
	cQry2STP += " AND TP_CODBEM = " + ValToSQL(cCodBem)
	cQry2STP += " AND TP_TIPOLAN <> 'I' "
	cQry2STP += " AND D_E_L_E_T_ <> '*'"

	cQry2STP += " ORDER BY TP_DTLEITU || TP_HORA "

	cQry2STP := ChangeQuery(cQry2STP)

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry2STP), cAliasTP2, .F., .T.)

	dbSelectArea(cAliasTP2)
	dbGoTop()

	//Se não for fim de arquivo, ou seja, houver 1 registro na query, procede
	If (cAliasTP1)->(!EoF())

		//Se não for fim de arquivo, ou seja, houver 1 registro na query, procede
		If (cAliasTP2)->(!EoF())

			dbSelectArea("STP")
			dbGoTo((cAliasTP2)->R_E_C_N_O_)

			If !Empty(STP->TP_DTLEITU)
				dDtLeitu := STP->TP_DTLEITU
			EndIf

			If !Empty(STP->TP_HORA)
				cHoraLei := STP->TP_HORA
			EndIf

			dbGoTo((cAliasTP1)->R_E_C_N_O_)

			If Empty(STP->TP_DTLEITU)	//Verifica se a Data de Leitura está vazia
				If !Empty(STP->TP_DTREAL)	//Caso a Data Real não esteja vazia, é usada como parâmetro comparativo, senão, usa Data Original
					If DTOS(STP->TP_DTREAL) > DTOS(dDtLeitu)	//Se a Data Real for maior que a Data de Leitura base, prossegue
						RecLock("STP", .F.)
						STP->TP_DTLEITU := MNT877DTA(dDtLeitu)
						STP->(MsUnlock())
					Else
						RecLock("STP", .F.)
						STP->TP_DTLEITU := MNT877DTA(STP->TP_DTREAL)
						STP->(MsUnlock())
					EndIf
				ElseIf !Empty(STP->TP_DTORIGI)
					If DTOS(STP->TP_DTORIGI) > DTOS(dDtLeitu)	//Se a Data Original for maior que a Data de Leitura base, prossegue
						RecLock("STP", .F.)
						STP->TP_DTLEITU := MNT877DTA(dDtLeitu)
						STP->(MsUnlock())
					Else
						RecLock("STP", .F.)
						STP->TP_DTLEITU := MNT877DTA(STP->TP_DTORIGI)
						STP->(MsUnlock())
					EndIf
				Else
					RecLock("STP", .F.)
					STP->TP_DTLEITU := MNT877DTA(dDtLeitu)
					STP->(MsUnlock())
				EndIf
			EndIf

			If Empty(STP->TP_HORA)	//Verifica se a hora está vazia
				RecLock("STP", .F.)
				STP->TP_HORA := cHoraLei
				STP->(MsUnlock())
			EndIf

		Else	//Caso a query esteja vazia

			dbGoTo((cAliasTP1)->R_E_C_N_O_)

			If Empty(STP->TP_DTLEITU)	//Verifica se a data de leitura está vazia
				If !Empty(STP->TP_DTREAL)	//Caso a Data Real não esteja vazia, é usada como parâmetro, senão, usa Data Original
					If DTOS(STP->TP_DTREAL) < DTOS(STP->TP_DTORIGI)
						RecLock("STP", .F.)
						STP->TP_DTLEITU := MNT877DTA(STP->TP_DTREAL)
						STP->(MsUnlock())
					Else
						RecLock("STP", .F.)
						STP->TP_DTLEITU := MNT877DTA(STP->TP_DTORIGI)
						STP->(MsUnlock())
					EndIf
				Else
					RecLock("STP", .F.)
					STP->TP_DTLEITU := MNT877DTA(STP->TP_DTORIGI)
					STP->(MsUnlock())
				EndIf
			EndIf

			If Empty(STP->TP_HORA)	//Verifica se a hora está vazia
				RecLock("STP", .F.)
				STP->TP_HORA := SubStr(Time(), 1, 5)
				STP->(MsUnlock())
			EndIf

		EndIf

	EndIf

	("STP")->(dbCloseArea())
	(cAliasTP1)->(dbCloseArea())
	(cAliasTP2)->(dbCloseArea())

Return
//---------------------------------------------------------------------------------------
/*/{Protheus.doc} MNT877DTA()
Gera uma data anterior a repassada, conforme com o limite de dias de cada mês.

@author Éwerton Cercal
@since 23/06/2015
@version P11
@return Nil Nulo
/*/
//---------------------------------------------------------------------------------------
Function MNT877DTA(dDtInfo)

	Local dDtGer := ""		//Data a ser gerada
	Local cAno := "", cMes := "", cDia := "", nI := 0
	Local nMes := 0, nDia := 0
	Local aMeses := {}

	If ValType(dDtInfo) == "D"	//Verifica se é data. Se for, converte para string.
		dDtInfo := DTOS(dDtInfo)
	EndIf

	cAno := SubStr(dDtInfo, 1, 4)

	//Array com os meses do ano
	aAdd(aMeses, {1, 31})
	aAdd(aMeses, IIf(MNT877BIS(cAno), {2, 29}, {2, 28}))
	aAdd(aMeses, {3, 31})
	aAdd(aMeses, {4, 30})
	aAdd(aMeses, {5, 31})
	aAdd(aMeses, {6, 30})
	aAdd(aMeses, {7, 31})
	aAdd(aMeses, {8, 31})
	aAdd(aMeses, {9, 30})
	aAdd(aMeses, {10, 31})
	aAdd(aMeses, {11, 30})
	aAdd(aMeses, {12, 31})

	If !Empty(dDtInfo)	//Verifica se não está vazio antes de prosseguir

			//Manipula a string
			nMes := Val(SubStr(dDtInfo, 5, 2))
			nDia := Val(SubStr(dDtInfo, 7, 2))

			For nI := 1 To Len(aMeses)

				If nMes == aMeses[nI][1]	//Busca o mês

					If (nDia - 1) == 0	//Caso diminuir um dia o torne igual a 0

						If nI == 1
							nMes := aMeses[12][1]
							nDia := aMeses[12][2]
						Else
							nMes := aMeses[nI - 1][1]
							nDia := aMeses[nI - 1][2]
						EndIf

						Exit
					Else
						nDia := nDia - 1
						Exit
					EndIf

				EndIf

			Next nI

			cMes := STRZERO(nMes, 2, 0)
			cDia := cValToChar(nDia)

			dDtGer := cAno + cMes + cDia

			If ValType(dDtGer) <> "D"
				dDtGer := STOD(dDtGer)
			EndIf
	EndIf

	If Empty(dDtGer)
		dDtGer := CtoD("  /  /    ")
	EndIf

Return dDtGer
//---------------------------------------------------------------------------------------
/*/{Protheus.doc} MNT877BIS
Verifica se o ano é bissexto.

@author Éwerton Cercal
@since 23/06/2015
@version P11
@return Nil Nulo
/*/
//---------------------------------------------------------------------------------------
Function MNT877BIS(cAno)

	Local cFinal	:= SubStr(cAno, 3, 2)
	Local nResult	:= 0
	Local lRet		:= .F.

	If cFinal == "00"
	     nResult := Mod(Val(cAno), 400)
	Else
	     nResult := Mod(Val(cAno), 4)
	EndIf

	If nResult == 0
	     lRet := .T.
	EndIf

Return lRet
//---------------------------------------------------------------------------------------
/*/{Protheus.doc} MNT877VER
Verifica se existem bens sem STP e/ou sem STZ.
Ao encontrá-los, pratica correção, criando STP (pois a STZ é somente para parâmetro
de criação de registro na STP. Caso não exista, a STP é criada com base nos dados da
ST9).

@author Éwerton Cercal
@since 01/07/2015
@version P11
@return .T. - Verdadeiro
/*/
//---------------------------------------------------------------------------------------
Function MNT877VER()

	Local cQryVSTP := ""
	Local cQryBens := ""
	Local cAliasVSTP := GetNextAlias()
	Local cAliasBens := GetNextAlias()

	Local dDtUltAc := CtoD("  /  /    ")	//Data do Último Acompanhamento

	Local aAreaSTZ := ""
	Local aAreaST9 := ""
	Local aAreaSTP := ""

	Local aDBFB8 := {}		//Estrutura de campos da TRB STP

	Local nI := 0
	Local cBensList := ""
	Local bFound := .T.
	Local aBensSTP := {}
	Local aCampos := {}

	//Verifica o tamanho da filial do sistema. Caso não exista a função para a verificação, atribui o tamanho da filial da STP
	Local nTamFil := IIf(FindFunction("FWSizeFilial"), FWSizeFilial(), TamSX3("TP_FILIAL")[1])

	//Estrutura da tabela temporária da STP
	aAdd(aDBFB8, {"FILIAL", "C",  nTamFil, 0})	//Código do Bem
	aAdd(aDBFB8, {"CODBEM", "C",  16, 0})	//Código do Bem
	aAdd(aDBFB8, {"TEMSTZ", "C",  01, 0})	//Tem STZ?

	//Cria a tabela temporária
	oTmpASTP := FWTemporaryTable():New("TRB8", aDBFB8)
	oTmpASTP:AddIndex("1", {"CODBEM"})
	oTmpASTP:Create()

	////////////////////////////////////////////////////////////
	//  Query que verifica se há registro de inclusao do bem  //
	////////////////////////////////////////////////////////////
	cQryVSTP := "SELECT DISTINCT TP_CODBEM"
	cQryVSTP += "  FROM " + RetSQLName("STP")
	cQryVSTP += " WHERE TP_TIPOLAN = 'I'"
	cQryVSTP += "   AND D_E_L_E_T_ <> '*'"

	cQryBens := "SELECT DISTINCT TP_CODBEM, TP_FILIAL"
	cQryBens += "  FROM " + RetSQLName("STP")
	cQryBens += " WHERE D_E_L_E_T_ <> '*'"

	If !Empty(cBemFim) .And. !lMark .And. lParam	//Se não estiver vazio e tiver vindo da função de Parâmetros

   		cQryVSTP += "   AND TP_CODBEM BETWEEN " + ValToSQL(cBemIni) + " AND " + ValToSQL(cBemFim)
   		cQryBens += "   AND TP_CODBEM BETWEEN " + ValToSQL(cBemIni) + " AND " + ValToSQL(cBemFim)

	ElseIf !Empty(aBens) .And. lMark .And. !lParam 	//Se não estiver vazio e tiver vindo da função de MarkBrowse

		For nI := 1 To (Len(aBens))

			cBensList += ValToSQL(aBens[nI])

			If nI <= (Len(aBens) - 1)
				cBensList += ", "
			EndIf

		Next nI

		cQryVSTP += "   AND TP_CODBEM IN(" + cBensList + ")"
		cQryBens += "   AND TP_CODBEM IN(" + cBensList + ")"

	EndIf

	cQryVSTP := ChangeQuery(cQryVSTP)
	cQryBens := ChangeQuery(cQryBens)

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQryVSTP), cAliasVSTP, .F., .T.)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQryBens), cAliasBens, .F., .T.)

	dbSelectArea(cAliasVSTP)
	dbGoTop()

	If (cAliasVSTP)->(!Empty())//Carrega dados da query na TRB para posterior uso

		While (cAliasVSTP)->(!EoF())

			dbSelectArea("TRB8")

			RecLock("TRB8", .T.)
			TRB8->CODBEM := (cAliasVSTP)->TP_CODBEM
			TRB8->(MsUnlock())

			dbSelectArea(cAliasVSTP)
			dbSkip()

		End

	EndIf

	dbSelectArea(cAliasBens)
	dbGoTop()

	If (cAliasBens)->(!Empty())//Verifica se existem registros na STP sem inclusão

		While (cAliasBens)->(!EoF())

			dbSelectArea("TRB8")

			If !DBSeek((cAliasBens)->TP_CODBEM)
				aAdd(aBensSTP, {(cAliasBens)->TP_CODBEM, (cAliasBens)->TP_FILIAL})	//"Bem sem registro de inclusão na STP"
				bFound = .F.
			EndIf

			dbSelectArea(cAliasBens)
			dbSkip()

		End

	EndIf

	(cAliasVSTP)->(dbCloseArea())
	(cAliasBens)->(dbCloseArea())

	If(bFound)
		//Apaga a tabela temporária
		fDelTTab("TRB8")
		Return .T.//Se todos os bens tiverem registro de inclusão na STP, sai da função
	EndIf

	cBensList := ""

	If !Empty(aBensSTP)

		For nI := 1 To Len(aBensSTP)

			dbSelectArea("ST9")
			dbSetOrder(1)

			If dbSeek(aBensSTP[nI,2] + aBensSTP[nI,1])	//Pesquisa pela ST9 com os dados do array

				dbSelectArea("STZ")
				dbSetOrder(1)

				If dbSeek(ST9->T9_FILIAL + ST9->T9_CODBEM)	//Pesquisa na STZ, para poder utilizar dados do registro

					aAreaST9 := ST9->(GetArea())
					aAreaSTZ := STZ->(GetArea())

					//Cria registro de inclusão para o bem com base nos dados da ST9 e STZ
					NGGRAVAHIS(ST9->T9_CODBEM, IIf(STZ->TZ_POSCONT < STZ->TZ_CONTSAI, STZ->TZ_POSCONT, STZ->TZ_CONTSAI),;
								1, STZ->TZ_DATAMOV, IIf(ST9->T9_CONTACU >= 0, ST9->T9_CONTACU, STZ->TZ_POSCONT), 0, STZ->TZ_HORAENT, 1, "I")

					dDtUltAc := STZ->TZ_DATAMOV

					RestArea(aAreaST9)
					RestArea(aAreaSTZ)

					If STZ->TZ_TIPOMOV == "S"	//Caso o registro da STZ seja de Saída, é preciso criar mais um registro, só que de informe

						aAreaST9 := ST9->(GetArea())
						aAreaSTZ := STZ->(GetArea())

						//Neste registro, se leva em consideração o contador de saída, data de saída e hora de saída
						NGGRAVAHIS(ST9->T9_CODBEM, STZ->TZ_CONTSAI, 1, STZ->TZ_DATASAI, ST9->T9_CONTACU, 0, STZ->TZ_HORASAI, 1, "C")

						dDtUltAc := STZ->TZ_DATASAI

						RestArea(aAreaST9)
						RestArea(aAreaSTZ)

					EndIf

					dbSelectArea("ST9")

					RecLock("ST9", .F.)
					ST9->T9_DTULTAC := dDtUltAc	//Data do último acompanhamento
					ST9->(MsUnLock())

					("ST9")->(dbCloseArea())

				EndIf

				("STZ")->(dbCloseArea())

			Else

				If dbSeek(aBensSTP[nI,2] + aBensSTP[nI,1])	//Pesquisa pela ST9 com os dados da TRB

					If !Empty(ST9->T9_DTCOMPR)

						aAreaST9 := ST9->(GetArea())

						//Cria registro de inclusão para o bem com base nos dados da ST9
						NGGRAVAHIS(ST9->T9_CODBEM, ST9->T9_POSCONT, 1, IIf(!Empty(ST9->T9_DTULTAC), ST9->T9_DTULTAC, ST9->T9_DTCOMPR),;
									IIf(ST9->T9_CONTACU >= 0, ST9->T9_CONTACU, 0), 0, "00:00", 1, "I")

						RestArea(aAreaST9)

						dbSelectArea("ST9")

						If Empty(ST9->T9_DTULTAC)

							RecLock("ST9", .F.)
							ST9->T9_DTULTAC := ST9->T9_DTCOMPR
							ST9->(MsUnlock())

						EndIf

						("ST9")->(dbCloseArea())

					EndIf

				EndIf

				If aScan(aNaoProc, {|x| x[1] == aBensSTP[nI,1] }) == 0

					//Array contendo bens que não podem ser processados
					aAdd(aNaoProc, {aBensSTP[nI,1], STR0065})	//"Bem sem registro de movimentação para uma estrutura"

				EndIf

			EndIf

			("ST9")->(dbCloseArea())

			dDtUltAc := CtoD("  /  /    ")

		Next nI

	EndIf

	//Apaga a tabela temporária
	fDelTTab("TRB8")

Return .T.
//---------------------------------------------------------------------------------------
/*/{Protheus.doc} MNT877CGEN
Procura por registros da ST9 sem campo T9_DTULTAC preenchido ou registros da STP
com TP_DTLEITU vazio e os corrige.

@author Éwerton Cercal
@since 01/07/2015
@version P11
@return .T. - Verdadeiro
/*/
//---------------------------------------------------------------------------------------
Function MNT877CGEN()

	Local cQryCors := ""
	Local cAliasCors := GetNextAlias()

	Local cQryIncor := ""
	Local cAliasIncor := GetNextAlias()

	Local dDtUltAc := CtoD("  /  /    ")	//Data do Último Acompanhamento
	Local aAreaST9 := {}

	Local nI := 0
	Local cBensList := ""

	///////////////////////////////////////////////////////////////////////////////
	//	Query que irá conter todos os bens com T9_DTULTAC e/ou TP_DTLEITU vazios	//
	///////////////////////////////////////////////////////////////////////////////

	cQryCors := " SELECT T9_FILIAL, T9_CODBEM, T9_DTCOMPR, T9_DTULTAC, TP_DTLEITU "
	cQryCors += " FROM " + RetSQLName("ST9") + " ST9 "
	cQryCors += " JOIN " + RetSQLName("STP") + " STP ON T9_CODBEM = TP_CODBEM "
	cQryCors += " WHERE T9_FILIAL = TP_FILIAL "

	If !Empty(cBemFim) .And. !lMark .And. lParam		//Se não estiver vazio e tiver vindo da função de Parâmetros

   		cQryCors += " AND T9_CODBEM BETWEEN " + ValToSQL(cBemIni) + " AND " + ValToSQL(cBemFim)

	ElseIf !Empty(aBens) .And. lMark .And. !lParam 	//Se não estiver vazio e tiver vindo da função de MarkBrowse

		cQryCors += " AND T9_CODBEM = " + ValToSQL(aBens[1]) + " OR "

		For nI := 1 To (Len(aBens) - 1)

			cQryCors += " T9_CODBEM = " + ValToSQL(aBens[nI]) + " OR "

		Next nI

		cQryCors += " T9_CODBEM = " + ValToSQL(aBens[Len(aBens)])

	EndIf

	cQryCors += " AND T9_DTULTAC = '' "
	cQryCors += " AND T9_DTCOMPR <> '' "
	cQryCors += " ORDER BY T9_CODBEM "

	cQryCors := ChangeQuery(cQryCors)

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQryCors), cAliasCors, .F., .T.)

	dbSelectArea(cAliasCors)
	dbGoTop()

	While (cAliasCors)->(!EoF())

		dbSelectArea("ST9")
		dbSetOrder(1)

		If dbSeek((cAliasCors)->T9_FILIAL + (cAliasCors)->T9_CODBEM)

			aAreaST9 := ST9->(GetArea())

			MNT877DTH(ST9->T9_CODBEM)

			dbSelectArea("STP")
			dbSetOrder(5)

			If dbSeek((cAliasCors)->T9_FILIAL + (cAliasCors)->T9_CODBEM)
				dDtUltAc := STP->TP_DTLEITU
			EndIf

			("STP")->(dbCloseArea())

			RestArea(aAreaST9)

			RecLock("ST9", .F.)
			ST9->T9_DTULTAC := dDtUltAc
			ST9->(MsUnlock())

		EndIf

		("ST9")->(dbCloseArea())

		dDtUltAc := CtoD("  /  /    ")

		dbSelectArea(cAliasCors)
		dbSkip()

	End

	(cAliasCors)->(dbCloseArea())

	cQryIncor := "SELECT TP_CODBEM "
	cQryIncor += "  FROM " + RetSQLName("STP") + " STP "
	cQryIncor += "  JOIN " + RetSQLName("ST9") + " ST9 ON TP_CODBEM = T9_CODBEM "
	cQryIncor += " WHERE TP_FILIAL = T9_FILIAL "

	If !Empty(cBemFim) .And. !lMark .And. lParam		//Se não estiver vazio e tiver vindo da função de Parâmetros

   		cQryIncor += "   AND T9_CODBEM BETWEEN " + ValToSQL(cBemIni) + "   AND " + ValToSQL(cBemFim)

	ElseIf !Empty(aBens) .And. lMark .And. !lParam 	//Se não estiver vazio e tiver vindo da função de MarkBrowse

		For nI := 1 To (Len(aBens))

			cBensList += ValToSQL(aBens[nI])

			If nI <= (Len(aBens) - 1)
				cBensList += ", "
			EndIf

		Next nI

		cQryIncor += "   AND TP_CODBEM IN(" + cBensList + ")"

	EndIf

	cQryIncor += " AND TP_DTLEITU = '' "
//	cQryIncor += " AND T9_CATBEM = '3' "
	cQryIncor += " AND T9_DTCOMPR = '' "
	cQryIncor += " AND T9_DTULTAC = '' "

	cQryIncor := ChangeQuery(cQryIncor)

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQryIncor), cAliasIncor, .F., .T.)

	dbSelectArea(cAliasIncor)
	dbGoTop()

	While (cAliasIncor)->(!EoF())

		If aScan(aNaoProc, {|x| x[1] == (cAliasIncor)->TP_CODBEM }) == 0
			aAdd(aNaoProc, {(cAliasIncor)->TP_CODBEM, STR0066})
		EndIf

		dbSelectArea(cAliasIncor)
		dbSkip()

	End

	(cAliasIncor)->(DbCloseArea())

	If !Empty(aNaoProc)
		If MsgYesNo(STR0062)	//"Foram encontrados bens que não poderão ser corrigidos! Deseja visualizar o log com estes bens?"
			MNT877LOG(,aNaoProc)
		EndIf
	EndIf
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fDelTTab
Deleta as tabelas temporárias

@sample
fDelTTab(cTRB)

@param cTRB: Alias do arquivo
@author Wexlei Silveira
@since 17/05/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fDelTTab(cTRB)

If(cTRB == "TRB")
	DbselectArea("TRB")
	oTmpTRB:Delete()
ElseIf(cTRB == cAliasSTZ)
	DbselectArea(cAliasSTZ)
	oTmpSTZ:Delete()
ElseIf(cTRB == cAliasSTP)
	DbselectArea(cAliasSTP)
	oTmpSTP:Delete()
ElseIf(cTRB == "TRB5")
	DbselectArea("TRB5")
	oTmpBem:Delete()
ElseIf(cTRB == "TRB2")
	DbselectArea("TRB2")
	oTmpInc:Delete()
ElseIf(cTRB == "TRB7")
	DbselectArea("TRB7")
	oTmpTRB7:Delete()
ElseIf(cTRB == "TRB8")
	DbselectArea("TRB8")
	oTmpASTP:Delete()
EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT877STZ
Atualiza a STZ com dados já corrigidos do bem pai na STP

@sample
MNT877STZ()

@author Wexlei Silveira
@since 16/09/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Function MNT877STZ(cCodBem)

Local cQrySTZ := ""
Local cQrySTP := ""
Local cQryBSTZ := ""
Local cAliasSTP := GetNextAlias()
Local cAliasSTZ := GetNextAlias()
Local nContSai := 0

cQrySTP := "SELECT TP_CODBEM, TP_POSCONT, TP_DTLEITU, TP_HORA"
cQrySTP += "  FROM " + RetSQLName("STP")
cQrySTP += " WHERE TP_CODBEM IN(SELECT DISTINCT TZ_BEMPAI"
cQrySTP += "                      FROM " + RetSQLName("STZ")
cQrySTP += "                     WHERE TZ_CODBEM = " +ValToSQL(cCodBem)
cQrySTP += "                       AND D_E_L_E_T_ <> '*')"
cQrySTP += "   AND D_E_L_E_T_ <> '*'"
cQrySTP += "   AND TP_TIPOLAN = 'C'"
cQrySTP += " ORDER BY TP_CODBEM, TP_DTLEITU, TP_HORA"

cQryBSTZ := "SELECT TZ_FILIAL, TZ_CODBEM, TZ_BEMPAI, TZ_TIPOMOV, TZ_DATAMOV,"
cQryBSTZ += "       TZ_HORAENT, TZ_HORACO1, TZ_POSCONT, TZ_DATASAI, TZ_HORASAI, TZ_CONTSAI"
cQryBSTZ += "  FROM " + RetSQLName("STZ")
cQryBSTZ += " WHERE D_E_L_E_T_ <> '*'"

cQrySTP := ChangeQuery(cQrySTP)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQrySTP), cAliasSTP, .F., .T.)
dbSelectArea(cAliasSTP)
dbGoTop()
While (cAliasSTP)->(!Eof())

	cQrySTZ := cQryBSTZ
	cQrySTZ += "   AND TZ_BEMPAI = " + ValToSQL((cAliasSTP)->TP_CODBEM)
	cQrySTZ += " ORDER BY TZ_DATAMOV, TZ_HORACO1, TZ_DATASAI, TZ_HORASAI, TZ_CODBEM"
	cQrySTZ := ChangeQuery(cQrySTZ)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQrySTZ), cAliasSTZ, .F., .T.)
	dbSelectArea(cAliasSTZ)
	dbGoTop()
	While (cAliasSTZ)->(!EoF())

		If (SToD((cAliasSTZ)->TZ_DATAMOV) == SToD((cAliasSTP)->TP_DTLEITU) .And.;
		   ((cAliasSTZ)->TZ_HORAENT == (cAliasSTP)->TP_HORA .Or. (cAliasSTZ)->TZ_HORACO1 == (cAliasSTP)->TP_HORA))

			dbSelectArea("STZ")
			dbSetOrder(5)
			dbSeek((cAliasSTZ)->TZ_FILIAL + (cAliasSTZ)->TZ_BEMPAI + (cAliasSTZ)->TZ_CODBEM + (cAliasSTZ)->TZ_DATAMOV + (cAliasSTZ)->TZ_HORAENT)
			RecLock("STZ", .F.)
			STZ->TZ_POSCONT := (cAliasSTP)->TP_POSCONT
			STZ->TZ_CONTSAI := 0
			STZ->(MsUnlock())
			("STZ")->(DbCloseArea())
		EndIf

		If (SToD((cAliasSTZ)->TZ_DATASAI) > SToD((cAliasSTP)->TP_DTLEITU) .Or.;
		       (SToD((cAliasSTZ)->TZ_DATASAI) == SToD((cAliasSTP)->TP_DTLEITU) .And. (cAliasSTZ)->TZ_HORASAI >= (cAliasSTP)->TP_HORA) .And.;
		       (cAliasSTZ)->TZ_TIPOMOV == "S")//Registro de saída

/*			dbSelectArea("STZ")
			dbSetOrder(5)
			If dbSeek((cAliasSTZ)->TZ_FILIAL + (cAliasSTZ)->TZ_BEMPAI + (cAliasSTZ)->TZ_CODBEM + (cAliasSTZ)->TZ_DATASAI + MToH(HToM((cAliasSTZ)->TZ_HORASAI) + 1))
				nContSai := STZ->TZ_POSCONT
			Else
				nContSai := -1
			EndIf
*/
			dbSelectArea("STP")
			dbSetOrder(9)
			If dbSeek((cAliasSTZ)->TZ_BEMPAI + (cAliasSTZ)->TZ_DATASAI + MToH(HToM((cAliasSTZ)->TZ_HORASAI) + 1))
				nContSai := STP->TP_POSCONT
			Else
				nContSai := -1
			EndIf
			("STP")->(DbCloseArea())

			dbSelectArea("STZ")
			dbSetOrder(6)
			dbSeek((cAliasSTZ)->TZ_FILIAL + (cAliasSTZ)->TZ_BEMPAI + (cAliasSTZ)->TZ_CODBEM + (cAliasSTZ)->TZ_DATASAI + (cAliasSTZ)->TZ_HORASAI)
			RecLock("STZ", .F.)
			STZ->TZ_CONTSAI := IIF(nContSai != -1, nContSai, (cAliasSTP)->TP_POSCONT)
			STZ->(MsUnlock())
			("STZ")->(DbCloseArea())

		EndIf

		(cAliasSTZ)->(dbSkip())

	End

(cAliasSTZ)->(DbCloseArea())
(cAliasSTP)->(dbSkip())

End

(cAliasSTP)->(DbCloseArea())

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} MNTA877ATV
Verifica se o bem está numa posição ativa na estrutura no período informado

@sample
fPosAtiv(cCodBem, dData, cHora)

@param cCodBem: Código do bem a ser pesquisado (Obrigatório)
@param dData: Data em que o bem esteve na estrutura (Obrigatório)
@param cHora: Hora em que o bem esteve na estrutura (Obrigatório)

@author Wexlei Silveira
@since 30/09/2016
@version 1.0
@return True se o bem estiver ativo, False se inativo
/*/
//---------------------------------------------------------------------
Function MNTA877ATV(cCodBem, dData, cHora)

Local lRet      := .F.
Local cQrySTZ   := ""
Local cQryST9   := ""
Local cQrySTC   := ""
Local cAliasSTZ := GetNextAlias()

Local aArea := GetArea()

If Valtype(dData) == "D"
	dData := DToS(dData)
EndIf

cQrySTZ := "SELECT TZ_BEMPAI, TZ_LOCALIZ"
cQrySTZ += "  FROM " + RetSQLName("STZ")
cQrySTZ += " WHERE D_E_L_E_T_ <> '*'"
cQrySTZ += "   AND TZ_FILIAL = " + ValToSQL(xFilial("STZ"))
cQrySTZ += "   AND TZ_CODBEM = " + ValToSQL(cCodBem)
cQrySTZ += "   AND ((TZ_TIPOMOV = 'E' AND TZ_DATAMOV || TZ_HORACO1 <= " + ValToSQL(dData+cHora) + ")"
cQrySTZ += "    OR (TZ_TIPOMOV = 'S' AND " + ValToSQL(dData) + " BETWEEN TZ_DATAMOV AND TZ_DATASAI"
cQrySTZ += "                         AND (" + ValToSQL(dData+cHora) + " < TZ_DATASAI || TZ_HORASAI )))"

cQrySTZ := ChangeQuery(cQrySTZ)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQrySTZ), cAliasSTZ, .F., .T.)
dbSelectArea(cAliasSTZ)

If (cAliasSTZ)->(EoF())
	Return .T.
EndIf

cQryST9 := "SELECT T9_CODFAMI, T9_TIPMOD"
cQryST9 += "  FROM " + RetSQLName("ST9")
cQryST9 += " WHERE D_E_L_E_T_ <> '*'"
cQryST9 += "   AND T9_FILIAL = " + ValToSQL(xFilial("ST9"))
cQryST9 += "   AND T9_CODBEM = " + ValToSQL((cAliasSTZ)->TZ_BEMPAI)

cQryST9 := ChangeQuery(cQryST9)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQryST9), cAliasST9, .F., .T.)
dbSelectArea(cAliasST9)

cQrySTC :=	"SELECT TC_MANUATI"
cQrySTC +=	"  FROM " + RetSQLName("STC")
cQrySTC +=	" WHERE D_E_L_E_T_ <> '*'"
cQrySTC +=	"   AND TC_FILIAL = " + ValToSQL(xFilial("STC"))
cQrySTC +=	"   AND TC_TIPOEST = 'F'"
cQrySTC +=	"   AND TC_CODBEM = " + ValToSQL((cAliasST9)->T9_CODFAMI)
cQrySTC +=	"   AND TC_TIPMOD = " + ValToSQL((cAliasST9)->T9_TIPMOD)
cQrySTC +=	"   AND TC_LOCALIZ = " + ValToSQL((cAliasSTZ)->TZ_LOCALIZ)

cQrySTC := ChangeQuery(cQrySTC)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQrySTC), cAliasSTC, .F., .T.)
dbSelectArea(cAliasSTC)

lRet := ((cAliasSTC)->(EoF()) .Or. Empty(Trim(((cAliasSTC)->TC_MANUATI))) .Or. (cAliasSTC)->TC_MANUATI == "S")

(cAliasSTZ)->(DbCloseArea())
(cAliasST9)->(DbCloseArea())
(cAliasSTC)->(DbCloseArea())

RestArea(aArea)

Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} fPaiEstr
Retorna o Pai da estrutura do componente

@sample
fPaiEstr(cCodBem)

@param cCodBem: Código do bem a ser pesquisado (Obrigatório)

@author Wexlei Silveira
@since 09/12/2016
@version 1.0
@return cPai: Código do pai da estrutura
/*/
//---------------------------------------------------------------------
Static Function fPaiEstr(cCodBem)

Local cPai := ""
Local aArea := GetArea()
Local cAtuFil := ""

dbSelectArea("ST9")
dbSetOrder(16)
If dbSeek(cCodBem + "A")//Filial em que o bem está ativo
	cAtuFil := T9_FILIAL
Else
	cAtuFil := xFilial("ST9")
EndIf

dbSelectArea("ST9")
dbSetOrder(1)

If dbSeek(xFilial("ST9") + cCodBem)

	If(ST9->T9_TEMCONT == "S")//Contador próprio

		cPai := ST9->T9_CODBEM

	ElseIf(ST9->T9_TEMCONT == "I")//Contador controlado pelo pai imediato

		dbSelectArea("STC")
		dbSetOrder(3)

		If dbSeek(xFilial("STC") + cCodBem)
			cPai := TC_CODBEM
		EndIf

		("STC")->(dbCloseArea())

	ElseIf(ST9->T9_TEMCONT == "P")//Contador controlado pelo pai da estrutura

		dbSelectArea("STC")
		dbSetOrder(3)

		If dbSeek(cAtuFil + cCodBem)
			cPai := fPaiEstr(TC_CODBEM)
		EndIf

		("STC")->(dbCloseArea())

	EndIf

EndIf

("ST9")->(dbCloseArea())

RestArea(aArea)

Return cPai
//---------------------------------------------------------------------
/*/{Protheus.doc} fParam
Popup de parâmetros da grid de importação

Para adicionar uma nova aba de opções, siga as instruções nos comentários
da função e adicione o parâmetro MV_PAR da SX1 na função fCriaParam() nos
mesmos moldes dos parâmetros já existentes lá. Na função principal
(MNTA876) também é necessário inicializar o MV_PAR criado para o parâmetro
da nova aba. Já há um bloco lá para isso.

@sample
fParam()

@author Wexlei Silveira
@since 09/12/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fParam()

Local oDlgPP, oPnlTop, oPnlCenter, oPnlBottom
Local aOpt := {}
Local nOptBI := IIf(MV_PAR01 == 0, 1, MV_PAR01)
Local lOK := .F.
Local aTFolder := {"Bens inativos"}//título das abas

aAdd(aOpt, {"Permitir", "Não permitir"})//opções de usuário

Define MsDialog oDlgPP From 0,0 To 200,420 Title "Parâmetros" Pixel Style DS_MODALFRAME

	oPnlTop := TPanel():New(0, 0,, oDlgPP,,,,,, 200, 20, .F., .F.)
	oPnlCenter := TPanel():New(20, 0,, oDlgPP,,,,,, 200, 100, .F., .F.)
	oPnlBottom := TPanel():New(200, 400,, oDlgPP,,,,,CLR_HGRAY, 200, 15, .F., .F.)
	oPnlTop:Align := CONTROL_ALIGN_TOP
	oPnlBottom:Align := CONTROL_ALIGN_BOTTOM
	oPnlCenter:Align := CONTROL_ALIGN_ALLCLIENT

	oTFolder := TFolder():New(0,0,aTFolder,,oPnlCenter,,,,.T.,,200,100)
	oTFolder:Align := CONTROL_ALIGN_ALLCLIENT

	@ 05, 05 Say OemToAnsi(STR0067) Size 180, 60 Of oPnlTop Pixel

	/*Aba Bens inativos*/
	@ 15, 05 Say OemToAnsi(STR0068) Size 110, 65 Of oTFolder:aDIALOGS[1] Pixel
	@ 15, 125 To 45, 180 LABEL "" of oTFolder:aDIALOGS[1] Pixel
	TRadMenu():New(16, 130, aOpt[1], {|u| IIf (PCount() == 0, nOptBI, nOptBI := u)}, oTFolder:aDIALOGS[1],,,,,,,, 50, 60,,,, .T.)

	/*Barra inferior com os botões OK/Cancelar*/
	@ 3,120 BUTTON "OK" SIZE 036,010 Pixel OF oPnlBottom ACTION(lOK := .T., oDlgPP:End())
	@ 3,160 BUTTON "Cancelar" SIZE 036,010 Pixel OF oPnlBottom ACTION(lOK := .F., oDlgPP:End())

	Activate MsDialog oDlgPP Centered

	If(lOK)//Bloco de If para inserir na SX1 a opção selecionada na nova aba
		dbSelectArea("SX1")
		dbSetOrder(01)
		If dbSeek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"01")
			RecLock("SX1",.F.)
			SX1->X1_CNT01 := cValToChar(nOptBI)// 1 = Permitir, 2 = Não permitir
			SX1->(MsUnLock())
		EndIf
		MV_PAR01 := nOptBI//MV_PAR criado para manter a opção escolhida ao longo da utilização da rotina.
	EndIf

	("SX1")->(dbCloseArea())

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fCriaParam
Cria os parâmetros mv_par da grid de importação

@sample
fCriaParam()

@author Wexlei Silveira
@since 10/12/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fCriaParam()

	dbSelectArea("SX1")
	dbSetOrder(01)
	If !dbSeek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"01")//Bens inativos
		RecLock("SX1",.T.)
		SX1->X1_GRUPO	:= "MNTA877"
		SX1->X1_ORDEM	:= "01"
		SX1->X1_PERGUNT := "Inativos"
		SX1->X1_PERSPA  := "Inativos"
		SX1->X1_PERENG  := "Inativos"
		SX1->X1_VARIAVL := "mv_ch1"
		SX1->X1_TIPO	:= "N"
		SX1->X1_TAMANHO := 1
		SX1->X1_GSC	    := "C"
		SX1->X1_VALID	:= ""
		SX1->X1_VAR01	:= "mv_par01"
		SX1->X1_PYME	:= "N"
		SX1->X1_F3		:= ""
		SX1->(MsUnLock())
	EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fTemInc
Retorna se já existe registro de inclusão para o bem na filial.

@sample
fTemInc(cFil, cBem)

@param cfil: Filial para pesquisar
@param cBem: Bem a ser pesquisado na filial
@author Wexlei Silveira
@since 19/06/2017
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fTemInc(cFil, cBem)

	Local lRet := .F.
	Local aArea := GetArea()

	dbSelectArea("STP")
	dbSetOrder(8)
	lRet := dbSeek(cFil+cBem+"I")
	RestArea(aArea)

Return lRet