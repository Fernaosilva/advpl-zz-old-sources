#Include "Protheus.ch"
#Include "mnta877.ch"
#Include "Colors.ch"
#Include "RWMake.ch"

#Define _nVersao 7	//Versão do fonte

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

	Local aItems	:= {}			//Array contendo as opções que podem ser selecionadas
	Local aButtons := {}			//Array contendo botões adicionais para uso na Enchoice
	Local oBtnInfo				//Objeto
	Local cMsg := ""				//Mensagem informativa sobre as opções disponíveis na rotina

	Private oDlgO					//Objeto do MsDialog da tela inicial de seleção
	Private oPnlR					//Objeto do TPanel da tela inicial de seleção
	Private nOpcSel := 1			//Variável que armazena o número da opção selecionada, sendo:
									//1 - Correção informando bens por parâmetros	(Opção Padrão)
									//2 - Correção escolhendo bens via MsSelect
									//3 - Correção dos registros inconsistentes
	Private nOpcao := 0 //Variável que armazena o numeral que representa se foi confirmada a execução (nOpcao == 1) ou fechada a rotina (nOpcao == 0)
	Private lMark := .T. //Variável lógica que aponta se está utilizando a opção por MsSelect. Ela será utilizada na montagem específica de Query
	Private lParam := .F. //Variável lógica que aponta se está utilizando a opção por Parâmetros. Ela será utilizada na montagem específica de Query
	Private oGetExp				//Objeto do MsGetNewDados sobre o arquivo .dbf que contém os bens inconsistentes (sem registro de inclusão)
	Private oDlgExp				//Objeto do MsDialog para montagem da tela com a GetNewDados dos bens inconsistentes para realizar correção
	Private lInconsist := .F.	//Variável lógica que sinaliza se existem inconsistentes que foram gravadas no arquivo .dbf

	//Variáveis da TRB de Inconsistências que são declaradas como Private, pois são utilizadas em mais de uma função
	Private aDBFTRB7  := {}
	Private vIndTRB7 := {}
	Private cArqTRB7 := ""

	Private aBens := {}			//Array para os bens que serão corrigidos - somente MsSelect
	Private aInconsist := {}	//Array para os bens inconsistentes
	Private cBemIni := Replicate(" ", TamSX3("T9_CODBEM")[1])//Variável com o tamanho do campo T9_CODBEM, para passar como parâmetro
	Private cBemFim := Replicate("Z", TamSX3("T9_CODBEM")[1])
	Private aProc := {}			//Array com os bens que foram processados
	Private aNaoProc := {}		//Array com bens que não podem ter seu contador reprocessado
	Private lCorrigiu := .F.
	Private lSitBem := .T.		//Indica se consideração situação dos bens
	Private lProccess := .F. //Indica se houve algum processamento, para atualizar a STZ
	Private cInSTP1 //Indice do select da STP na função MNT877STP

	ShowHelpDlg("ATENCAO", {STR0043}, 1, {STR0044}, 1)

	Define MsDialog oDlgO From 0,0 To 200,360 Title STR0001 Pixel Style DS_MODALFRAME	//"Correção de Histórico de Contador dos Bens"

		oPnlR := TPanel():New(0, 0,, oDlgO,,,,,, 200, 400, .F., .F.)
			oPnlR:Align := CONTROL_ALIGN_ALLCLIENT

				@ 05,30 To 77,155 LABEL STR0002 of oPnlR Pixel //"Opções"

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

		lMark := .T.
		lParam := .F.
		MNT877MKB()

	ElseIf nOpcao == 1 .And. nOpcSel == 3	//Vai para a importação de dados

		lMark := .F.
		lParam := .F.
		MNT877IMP()

	EndIf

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

	//Variáveis para uso na TRB do MarkBrowser
	Private vIndTRB := {}
	Private cArq := ""	//Variável para criação de arquivo da TRB

	Private cTitulo := ""		//Variável que armazena o título da tela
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

//	vIndTRB := {"CODBEM + TIPMOD + CODFAM"}	//Código do Bem + Tipo Modelo + Código Família

	//Cria a tabela temporária
	cArq := NGCriaTRB(aEstrut, vIndTRB, "TRB")

	dbSelectArea("ST9")
	dbGoTop()

	cQueryMark := "SELECT DISTINCT T9_FILIAL, T9_CODBEM, T9_TIPMOD, T9_CODFAMI, T9_NOME, T9_CATBEM,"
	cQueryMark += "       CASE T9_CATBEM WHEN '3' THEN CAST(TQS_SULCAT as Varchar(20)) ELSE '-' END TQS_SULCAT,"
	cQueryMark += "       CASE T9_CATBEM WHEN '3' THEN CAST(TQS_BANDAA as Varchar(20)) ELSE '-' END TQS_BANDAA"
	cQueryMark += "  FROM " + RetSQLName("ST9") + " ST9 LEFT JOIN " + RetSQLName("TQS") + " TQS ON T9_FILIAL = TQS_FILIAL AND T9_CODBEM = TQS_CODBEM"
	cQueryMark += " WHERE  T9_FILIAL = '" + xFilial("ST9") + "'"
	cQueryMark += "   AND T9_TEMCONT = 'P'"
	cQueryMark += "   AND ST9.D_E_L_E_T_ <> '*'"
	cQueryMark += " ORDER BY T9_CODBEM"

	cQueryMark := ChangeQuery(cQueryMark)

	cInTRBa1 := CriaTrab(Nil, .F.)
	cInTRBa2 := CriaTrab(Nil, .F.)
	cInTRBa3 := CriaTrab(Nil, .F.)
	cInTRBa4 := CriaTrab(Nil, .F.)
	cInTRBa5 := CriaTrab(Nil, .F.)
	cInTRBa6 := CriaTrab(Nil, .F.)
	IndRegua(("TRB"),cInTRBa1,"CODBEM",,,"Selecionando Registros...")
	IndRegua(("TRB"),cInTRBa2,"TIPMOD",,,"Selecionando Registros...")
	IndRegua(("TRB"),cInTRBa3,"CODFAM",,,"Selecionando Registros...")
	IndRegua(("TRB"),cInTRBa4,"CODBEM + TIPMOD",,,"Selecionando Registros...")
	IndRegua(("TRB"),cInTRBa5,"CODBEM + CODFAM",,,"Selecionando Registros...")
	IndRegua(("TRB"),cInTRBa6,"CODBEM + TIPMOD + CODFAM",,,"Selecionando Registros...")
	dbClearIndex()
	dbSetIndex(cInTRBa1 + OrdBagExt())
	dbSetIndex(cInTRBa2 + OrdBagExt())
	dbSetIndex(cInTRBa3 + OrdBagExt())
	dbSetIndex(cInTRBa4 + OrdBagExt())
	dbSetIndex(cInTRBa5 + OrdBagExt())
	dbSetIndex(cInTRBa6 + OrdBagExt())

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

		oPnlTop := TPanel():New(1, 1,, oDlg,,,,,CLR_HGRAY, 400, 12, .F., .F.)
		oPnlTop:Align := CONTROL_ALIGN_TOP
		oPnlBusca := TPanel():New(1, 1,, oPnlTop,,,,,CLR_HGRAY, 300, 12, .F., .F.)
		oPnlBusca:Align := CONTROL_ALIGN_LEFT
		nComboIdx := TComboBox():New(1, 2,{| u | If(PCount() > 0, cIdx := u, cIdx)}, aIdx, 90, 10, oPnlBusca,,,,,,.T.,,,,,,,,,"cIdx")
		@01,95 Get cPesquisa Size 120,8 Picture "@X XXXXXXXXXXXXXXXXXXXXXXXXXXXXX" Pixel Of oPnlBusca
		@01,220 BUTTON "Pesquisar" SIZE 036,010 Pixel OF oPnlBusca ACTION(fBusca(cIdx, cPesquisa))

		dbSelectArea("TRB")
		dbGoTop()

	Activate MsDialog oDlg On Init EnchoiceBar(oDlg, {|| IIF(MNT877CGP() .And. MNT877AVL(), oDlg:End(), lRet := .F.)}, {|| oDlg:End()}) Centered

	//Apaga a tabela temporária e remove os índices
	fDelIndex("TRB")//	NGDELETRB("TRB", cArq)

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

	Local aArea := GetArea()		//Armazena a área de trabalho atual
	Local cAliasBem := GetNextAlias()		//Alias da Query de bens
	Local cAliasSTP2 := GetNextAlias()		//Alias da STP dos bens
	Local nI := 0					//Variável para laço do For
	Local cDados := ""
	Local aDados := {}

	//Variáveis para uso na TRB
	Local aDBFBEM := {}	//Estrutura da TRB STP
	Private cArqBem := ""	//Variável para criação do arquivo da TRB
	Private vIndBem := {}

	//Variáveis para criação de arquivo de texto com os códigos dos bens já processados
	Private nHdl				//Variável que armazena o Handle do arquivo
	Private cStartPath := GetSrvProfString("Startpath", "")	//Busca o StartPath do Protheus
//	Private cFile	:= cStartPath + If(Right(cStartPath , 1) == "\", "", "\") + "MNTBENS" + ".txt"	//Caminho + Nome para criação do arquivo
	Private cTXT := ""
	Private lCriou := .F.
/*
	If File(cFile) //Se já existir, abre o arquivo

		nHdl := FOpen(cFile, 1)

	Else		   //Caso não exista

		nHdl := FCreate(cFile)	//Cria o arquivo com o caminho e nomes especificados
		lCriou := .T.

		If nHdl < 0	//Caso o Handle seja menor que 0, houve falha na criação
			cEcho := MsgUserLog(STR0040, STR0041)	//"Erro na criação do arquivo."###"Não foi possível criá-lo."
			ConOut(cEcho)
		EndIf

	EndIf
*/
	//////////////////////////////////
	//Estrutura da tabela temporária//
	//////////////////////////////////
	aAdd(aDBFBEM, {"CODBEM", "C", 16, 0})		//Código do Bem
	aAdd(aDBFBEM, {"GRAVA" , "C",  1, 0})		//Define se o bem receberá a correção

	vIndBem := {"CODBEM"} //Código do Bem

	//Cria a tabela temporária
	cArqBem := NGCriaTRB(aDBFBEM, vIndBem, "TRB5")

	If MsgYesNo(STR0061)	//"Considera bens inativos na correção? O processo poderá levar mais tempo de execução."
		lSitBem := .F.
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
/*
				If !Empty(aDados)
					For nI := 1 To Len(aDados)	//Percorre o array, procurando identificar se o bem já foi corrigido

						If AllTrim(aDados[nI]) == AllTrim(TRB5->CODBEM)
							RecLock("TRB5", .F.)
							TRB5->GRAVA := "N"
							TRB5->(MsUnlock())
						EndIf

					Next nI
				EndIf
*/

			EndIf

			dbSelectArea("TRB5")
			dbSkip()

		End

		dbSelectArea(cAliasSTP2)
		dbSkip()

	End

	(cAliasSTP2)->(dbCloseArea())
/*
	FT_FReadLN()
	FT_FUse(cFile)
	FT_FGoTop()

	While (!FT_FEoF()) .And. !lCriou
		cTXT += FT_FReadLN()
		FT_FSkip()
	EndDo
*/
	Processa({|| MNT877PRC()}, STR0018)	//"Aguarde... Reprocessando contador(s) do(s) Bem(s)..."

	(cAliasBem)->(dbCloseArea())

//	FClose(nHdl)	//Fecha o arquivo de texto

	RestArea(aArea)

	//Apaga a tabela temporária
	NGDELETRB("TRB5", cArqBem)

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
	NGDELETRB("TRB7", cArqTRB7)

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
	dbSelectArea("TRB5")
	dbGoTop()
	ProcRegua(nBem)

	While TRB5->(!EoF())

		If TRB5->GRAVA == "S"

			lCorrigiu := .T.

			IncProc(STR0020 + AllTrim(TRB5->CODBEM))

			MNT877STZ(TRB5->CODBEM)

			MNT877STP(TRB5->CODBEM)

			//Lê todo o arquivo e reescreve, posicionando no final do arquivo e gravando com o código do bem processado

			cTXT += AllTrim(TRB5->CODBEM) + "|"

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
	Local nRecno := 0				//Recno do registro de inclusão
	Local aArea := GetArea()		//Armazena a área de trabalho atual

	//--------------------------------------------------
	// Deleta todos os contadores menos o de inclusão
	//--------------------------------------------------
	cQueryDel := " UPDATE " + RetSQLName("STP")
	cQueryDel += " SET D_E_L_E_T_ = '*'"
	cQueryDel += " WHERE TP_CODBEM = " + ValToSQL(cCodBem) + " AND TP_TIPOLAN != 'I' "
	cQueryDel += "   AND (SELECT COUNT(*) FROM " + RetSQLName("STP") + " STP"
	cQueryDel += "        WHERE TP_CODBEM = " + ValToSQL(cCodBem) + " AND STP.D_E_L_E_T_ <> '*' "
	cQueryDel += "          AND TP_TIPOLAN = 'I') > 0 AND D_E_L_E_T_ <> '*' "

	If TcSQLExec(cQueryDel) <> 0
		UserException(TCSQLError())
	Endif

	//------------------------------------
	// Busca o primeiro contador do bem
	//------------------------------------
	dbSelectArea("STP")
	dbSetOrder(5)

	If dbSeek(xFilial("STP") + cCodBem)

		nRecno := Recno()

		dbSelectArea("ST9")
		dbSetOrder(1)

		If dbSeek(xFilial("ST9") + cCodBem)

			RecLock("ST9",.F.)
			ST9->T9_DTULTAC := STP->TP_DTLEITU
			ST9->T9_CONTACU := STP->TP_ACUMCON
			ST9->(MsUnLock())

		EndIf

		//--------------------------------------
		// Indica data de cadastramento do bem
		//--------------------------------------
		dDataIni := STP->TP_DTLEITU
		cHoraIni := STP->TP_HORA

		//---------------------------------------------
		// Deleta todos os contadores menos o primeiro
		//---------------------------------------------
		cQueryDel := " UPDATE " + RetSQLName("STP")
		cQueryDel += " SET D_E_L_E_T_ = '*'"
		cQueryDel += " WHERE TP_CODBEM = " + ValToSQL(cCodBem) + " AND R_E_C_N_O_ != " + cValToChar(nRecno) + " AND D_E_L_E_T_ <> '*'"

		If TcSqlExec(cQueryDel) <> 0
			UserException(TCSQLError())
		EndIf

	EndIf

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
	Local aDataHora //Array com data e hora do primeiro registro de inclusão
	Local dDataIni //Armazena a data proveniente do array de Data e Hora
	Local cHoraIni //Armazena a hora proveniente do array de Data e Hora
	Local lEntrada := .F., lSaida := .F. //Variáveis lógicas para sinalizar a Entrada/Saída numa estrutura
	Local aCodPai := {}
	Local nI
	Local cQuerySTP
	Local cAliasSTP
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
	Local lQbPai := .F. //Informa se houve quebra de contador do bem pai no período

	MNT877DTH(cCodBem)		//Função para ajuste de Data e Hora

	aDataHora := MNT877EXC(cCodBem)		//Exclui todas as STPs, menos a de Inclusão
/*	dDataIni := If(Empty(aDataHora[1]), CtoD("  /  /  "), aDataHora[1])	//Caso não esteja vazio, atribui o valor contido no array
	cHoraIni := If(Empty(aDataHora[2]), "", aDataHora[2])					//Caso não esteja vazio, atribui o valor contido no array
*/
	dbSelectArea("STZ")
	dbSetOrder(2)

	If dbSeek(xFilial("STZ") + cCodBem)	//Traz todos os STP dos bens pai relativos ao bem a ser corrigido

		//Cria query com os STPs do bem pai, respeitando períodos de entrada/saída na estrutura
		cQuerySTP := "SELECT TP_FILIAL, TP_CODBEM, TP_DTLEITU, TP_HORA, TP_POSCONT, TP_ACUMCON, TP_TIPOLAN"
		cQuerySTP += "  FROM " + RetSQLName("STP")
		cQuerySTP += " WHERE D_E_L_E_T_ <> '*'"

		While !Eof() .And. STZ->TZ_CODBEM == cCodBem

			If !aScan(aCodPai, STZ->TZ_BEMPAI) != 0
				aAdd(aCodPai, fPaiEstr(cCodBem)/*STZ->TZ_BEMPAI*/)
			EndIf

			If STZ->TZ_TIPOMOV == "S"

				cQuerySTP += IIF(lCtLoop > 1, "    OR (", "   AND ((") + "TP_DTLEITU||TP_HORA BETWEEN " + ValToSQL(DTOS(STZ->TZ_DATAMOV) +;
				             STZ->TZ_HORAENT)
				cQuerySTP += " AND " + ValToSQL(DTOS(STZ->TZ_DATASAI) + STZ->TZ_HORASAI)

			Else

				cQuerySTP += IIF(lCtLoop > 1, "    OR (", "   AND ((") + "TP_DTLEITU||TP_HORA >= " + ValToSQL(DTOS(STZ->TZ_DATAMOV) + STZ->TZ_HORAENT)

			EndIf

			cQuerySTP += "AND TP_CODBEM = " + ValToSQL(/*STZ->TZ_BEMPAI*/fPaiEstr(cCodBem)) + ")"

			lCtLoop := lCtLoop + 1

			dbSelectArea("STZ")
			DbSkip()
			If STZ->TZ_CODBEM != cCodBem
				cQuerySTP += ")"
			EndIf

		EndDo

			cQuerySTP += " ORDER BY TP_DTLEITU || TP_HORA"//, TP_HORA, TP_FILIAL, TP_CODBEM"
			cQuerySTP := ChangeQuery(cQuerySTP)
			cAliasSTP := GetNextAlias()

			aAdd(aEstrut, {"TP_FILIAL", "C", TAMSX3("TP_FILIAL")[1], TAMSX3("TP_FILIAL")[2]})
			aAdd(aEstrut, {"TP_CODBEM", "C", TAMSX3("TP_CODBEM")[1], TAMSX3("TP_CODBEM")[2]})
			aAdd(aEstrut, {"TP_DTLEITU", "C", TAMSX3("TP_DTLEITU")[1], TAMSX3("TP_DTLEITU")[2]})
			aAdd(aEstrut, {"TP_HORA", "C", TAMSX3("TP_HORA")[1], TAMSX3("TP_HORA")[2]})
			aAdd(aEstrut, {"TP_POSCONT", "N", TAMSX3("TP_POSCONT")[1], TAMSX3("TP_POSCONT")[2]})
			aAdd(aEstrut, {"TP_ACUMCON", "N", TAMSX3("TP_ACUMCON")[1], TAMSX3("TP_ACUMCON")[2]})
			aAdd(aEstrut, {"TP_TIPOLAN", "C", TAMSX3("TP_TIPOLAN")[1], TAMSX3("TP_TIPOLAN")[2]})

			cAliasSTP := CriaTrab(aEstrut)
			dbUseArea(.T.,,cAliasSTP,(cAliasSTP),.F.)
			SqlToTrb(cQuerySTP,aEstrut,(cAliasSTP))

			cInSTP1 := CriaTrab(Nil, .F.)
			IndRegua((cAliasSTP),cInSTP1,"TP_FILIAL + TP_CODBEM + TP_DTLEITU + TP_HORA",,,"Selecionando Registros...")
			dbClearIndex()
			dbSetIndex(cInSTP1 + OrdBagExt())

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
						NGGRAVAHIS(cCodBem, (cAliasSTP)->TP_POSCONT, 0, StoD((cAliasSTP)->TP_DTLEITU), 0,0,(cAliasSTP)->TP_HORA, 1)//, IIF((cAliasSTP)->TP_TIPOLAN $ "QV", (cAliasSTP)->TP_TIPOLAN, ""))

						dbSelectArea("STZ")
						dbSetOrder(6)
						dbSeek((cAliasSTP)->TP_FILIAL + (cAliasSTP)->TP_CODBEM + cCodBem + (cAliasSTP)->TP_DTLEITU,.T.)
						If STZ->TZ_TIPOMOV == "S"

							//Cria o registro no histórico (Registro de Saída na estrutura da STZ)
							//A Variação dia é fixo em 0 pois ela será calculada depois
							NGGRAVAHIS(cCodBem, STZ->TZ_CONTSAI, 0, STZ->TZ_DATASAI, 0,0,STZ->TZ_HORASAI, 1)//, IIF((cAliasSTP)->TP_TIPOLAN $ "QV", (cAliasSTP)->TP_TIPOLAN, ""))

						EndIf
						("STZ")->(dbCloseArea())
					EndIf

				ElseIf STP->TP_TIPOLAN == "I"
					STP->(dbSkip())
				EndIf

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

			//(cAliasSTP)->(dbCloseArea())

			dbSelectArea("STP")
			dbSetOrder(5)
			dbSeek(xFilial("STP") + cCodBem,.T.)
			While STP->(!EoF()) .And. STP->TP_CODBEM == cCodBem//Calcula o Contador acumulado e Variação dia dos registros inseridos na STP

				If STP->TP_TIPOLAN != "I"

					nAcumCon := 0
					nPosAnt := 0
					nAcumAnt := 0

					STP->(dbSkip(-1))//Cálculo de contador acumulado
					If STP->TP_CODBEM == cCodBem .And. (!MNTA877ATV(cCodBem, STP->TP_DTLEITU, STP->TP_HORA) .Or. STP->TP_TIPOLAN == "I")
						nAcumCon := STP->TP_ACUMCON
					ElseIf STP->TP_CODBEM == cCodBem
						nPosAnt := STP->TP_POSCONT
						nAcumAnt := STP->TP_ACUMCON
					EndIf
					STP->(dbSkip())

					dbSelectArea("STZ")
					dbSetOrder(6)
					For nI := 1 To (Len(aCodPai))
						If dbSeek(STP->TP_FILIAL + aCodPai[nI] + cCodBem + DToS(STP->TP_DTLEITU) + STP->TP_HORA,.T.)
							If (!MNTA877ATV(cCodBem, STZ->TZ_DATAMOV, STZ->TZ_HORACO1)) .Or. STP->TP_TIPOLAN $ "QV"
								STP->(dbSkip(-1))
								nAcumCon := STP->TP_ACUMCON
								STP->(dbSkip())
								nPosAnt := 0
								nAcumAnt := 0
								Exit
							EndIf
						Else
							STP->(dbSkip(-1))
							//Verificar se existe uma Saida no registro anterior do contador
							dbSelectArea("STZ")
							dbSetOrder(6)
							If dbSeek(STP->TP_FILIAL + aCodPai[nI] + cCodBem + DToS(STP->TP_DTLEITU) + STP->TP_HORA,.T.) ;
									.And. !(STP->TP_TIPOLAN $ "QV")
								nAcumCon := STP->TP_ACUMCON
							EndIf
							STP->(dbSkip())
						EndIf

						//Verifica se nao é uma movimentacao do bem Pai
						dbSelectArea("STZ")
						dbSetOrder(2) //TZ_FILIAL+TZ_CODBEM+DTOS(TZ_DATAMOV)+TZ_TIPOMOV+TZ_HORAENT
						If dbSeek(STP->TP_FILIAL + aCodPai[nI] + DToS(STP->TP_DTLEITU) + "E" + STP->TP_HORA,.T.) ;
								.And. !(STP->TP_TIPOLAN $ "QV")
							STP->(dbSkip(-1))
							nAcumCon := STP->TP_ACUMCON
							STP->(dbSkip())
						ElseIf dbSeek(STP->TP_FILIAL + aCodPai[nI] + DToS(STP->TP_DTLEITU) + "S" + STP->TP_HORA,.T.) ;
								.And. !(STP->TP_TIPOLAN $ "QV")
							STP->(dbSkip(-1))
							nAcumCon := STP->TP_ACUMCON
							STP->(dbSkip())
						EndIf
					Next nI
					If nAcumCon == 0 .And. (nPosAnt > 0 .Or. nAcumAnt > 0)
						nAcumCon := (STP->TP_POSCONT - nPosAnt) + nAcumAnt
					EndIf

					If STP->TP_TIPOLAN $ "QV"
						nAcumCon := nAcumAnt
					EndIf

					lQbPai := .F.
					aAreaSTP := STP->(GetArea())
					dDtLeitu := STP->TP_DTLEITU
					cHora := STP->TP_HORA
					dbSelectArea("STP")
					dbSetOrder(5)
					If dbSeek(xFilial("STP") + fPaiEstr(cCodBem) + DToS(dDtLeitu) + cHora, .F.)
						If STP->TP_TIPOLAN == "Q"
							lQbPai := .T.
							nAcumCon := nAcumAnt
						EndIf
					EndIf
					RestArea(aAreaSTP)

					If !Empty(aVrPai) .And. !lQbPai
						nTemp := aScan(aVrPai, {|x|x[4] == DToS(STP->TP_DTLEITU) .And. x[5] == STP->TP_HORA})
						If nTemp > 0
							dbSelectArea("ST9")
							dbSetOrder(1)
							If dbSeek(xFilial("ST9") + aVrPai[nTemp,1])
								nLimiPai := ST9->T9_LIMICON
							EndIf
							ST9->(dbCloseArea())
							aAreaSTP := STP->(GetArea())
							dbSelectArea("STP")
							dbSetOrder(5)
							If dbSeek(xFilial("STP") + aVrPai[nTemp,1] + aVrPai[nTemp,2] + aVrPai[nTemp,3])
								nCAntPai := STP->TP_POSCONT//poscont do pai anterior a virada
							EndIf
							If dbSeek(xFilial("STP") + aVrPai[nTemp,1] + aVrPai[nTemp,4] + aVrPai[nTemp,5])
								nAcumCon := (nLimiPai - nCAntPai) + STP->TP_POSCONT + nAcumAnt
							EndIf
							RestArea(aAreaSTP)
						EndIf
					EndIf

					RecLock("STP", .F.)
					STP->TP_ACUMCON := nAcumCon
					STP->(MsUnLock())

					nVarDia := NGVARIADT(cCodBem, STP->TP_DTLEITU, 1, nAcumCon, .T., .T.)//Calcula Variação dia

					RecLock("STP", .F.)
					STP->TP_VARDIA := nVarDia
					STP->(MsUnLock())
				Else

					 nAcumCon := STP->TP_ACUMCON

				EndIf

			STP->(dbSkip())
			EndDo

	EndIf

	(cAliasSTP)->(dbCloseArea())

	//Ajusta o contador acumulado do Bem
	dbSelectArea("ST9")
	dbSetOrder(1)
	If dbSeek( xFilial("ST9") + cCodBem )
		Reclock("ST9",.F.)
		ST9->T9_CONTACU := nAcumCon
		MsUnlock()
	EndIf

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
	Private vIndDFB := {}
	Private cArqInco := ""

	//Estrutura da tabela temporária
	aAdd(aDBFB, {"CODBEM", "C", 16, 0})

	vIndDFB := {"CODBEM"}	//Código do Bem

	//Cria a tabela temporária
	cArqInco := NGCriaTRB(aDBFB, vIndDFB, "TRB2")

	aAdd(aDBFTRB7, {"FILIAL"  , "C", nTamFil, 0})
	aAdd(aDBFTRB7, {"CODBEM"  , "C", TamSX3("T9_CODBEM")[1], 0})
	aAdd(aDBFTRB7, {"DTCOMPRA", "C",  8, 0})
	aAdd(aDBFTRB7, {"ACUMUL1" , "N", 12, 0})
	aAdd(aDBFTRB7, {"DTLEITU" , "D",  8, 0})
	aAdd(aDBFTRB7, {"HORA"    , "C",  5, 0})
	aAdd(aDBFTRB7, {"POSCONT" , "N",  9, 0})
	aAdd(aDBFTRB7, {"ACUMCON" , "N", 12, 0})

	vIndTRB7 := {"FILIAL + CODBEM + DTOS(DTLEITU) + HORA"}

	cArqTRB7 := NGCriaTRB(aDBFTRB7, vIndTRB7, "TRB7")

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

		EndIf

		dbSelectArea(cAliasOut)
		dbSkip()

	End

	(cAliasOut)->(dbCloseArea())

	//Apaga a tabela temporária
	NGDELETRB("TRB2", cArqInco)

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

			dbSelectArea("STP")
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

		Else	//Caso a query estivesse vazia

			dbSelectArea("STP")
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

	Local aSemSTZ := {}
	Local aTemSTZ := {}

	Local aAreaSTZ := ""
	Local aAreaST9 := ""
	Local aAreaSTP := ""

	Local aDBFB8 := {}		//Estrutura de campos da TRB STP
	Local aDBFB9 := {}		//Estrutura de campos da TRB STZ

	Local nI := 0
	Local cBensList := ""
	Local bFound := .T.
	Local aBensSTP := {}
	Local aCampos := {}

	//Verifica o tamanho da filial do sistema. Caso não exista a função para a verificação, atribui o tamanho da filial da STP
	Local nTamFil := IIf(FindFunction("FWSizeFilial"), FWSizeFilial(), TamSX3("TP_FILIAL")[1])

	//Variáveis para uso nas TRBs da STP e STZ
	Private vIndTRB8 := {}
	Private vIndTRB9 := {}
	Private cArqVSTP := ""
	Private cArqVSTZ := ""

	//Estrutura da tabela temporária da STP
	aAdd(aDBFB8, {"FILIAL", "C",  nTamFil, 0})	//Código do Bem
	aAdd(aDBFB8, {"CODBEM", "C",  16, 0})	//Código do Bem
	aAdd(aDBFB8, {"TEMSTZ", "C",  01, 0})	//Tem STZ?

	vIndTRB8 := {"CODBEM"}	//Código do Bem + Tipo Modelo + Código Família

	//Cria a tabela temporária
	cArqVSTP := NGCriaTRB(aDBFB8, vIndTRB8, "TRB8")

	//Estrutura da tabela temporária da STP
	aAdd(aDBFB9, {"FILIAL", "C",  nTamFil, 0})	//Código do Bem
	aAdd(aDBFB9, {"CODBEM", "C",  16, 0})	//Código do Bem
	aAdd(aDBFB9, {"TEMSTP", "C",  01, 0})	//Tem STZ?

	vIndTRB9 := {"CODBEM"}	//Código do Bem + Tipo Modelo + Código Família

	//Cria a tabela temporária
	cArqVSTZ := NGCriaTRB(aDBFB9, vIndTRB9, "TRB9")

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
		NGDELETRB("TRB8", cArqVSTP)

		//Apaga a tabela temporária
		NGDELETRB("TRB9", cArqVSTZ)
		return .T.//Se todos os bens tiverem registro de inclusão na STP, sai da função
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

				EndIf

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

					EndIf

				EndIf

				If aScan(aNaoProc, {|x| x[1] == aBensSTP[nI,1] }) == 0

					//Array contendo bens que não podem ser processados
					aAdd(aNaoProc, {aBensSTP[nI,1], STR0065})	//"Bem sem registro de movimentação para uma estrutura"

				EndIf

			EndIf

			dDtUltAc := CtoD("  /  /    ")

		Next nI

	EndIf

	//Apaga a tabela temporária
	NGDELETRB("TRB8", cArqVSTP)

	//Apaga a tabela temporária
	NGDELETRB("TRB9", cArqVSTZ)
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

			RestArea(aAreaST9)

			RecLock("ST9", .F.)
			ST9->T9_DTULTAC := dDtUltAc
			ST9->(MsUnlock())

		EndIf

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

	If !Empty(aNaoProc)
		If MsgYesNo(STR0062)	//"Foram encontrados bens que não poderão ser corrigidos! Deseja visualizar o log com estes bens?"
			MNT877LOG(,aNaoProc)
		EndIf
	EndIf
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fDelIndex
Remove os índices do diretório Protheus

@sample
fDelIndex(cTRB)

@param cTRB: Nome da TRB
@author Wexlei Silveira
@since 17/05/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fDelIndex(cTRB)

If(cTRB == "TRB")

	DbselectArea("TRB")
	Use
	FErase(("TRB") + GetDbExtension())
	FErase(cInTRBa1 + OrdBagExt())
	FErase(cInTRBa2 + OrdBagExt())
	FErase(cInTRBa3 + OrdBagExt())
	FErase(cInTRBa4 + OrdBagExt())
	FErase(cInTRBa5 + OrdBagExt())
	FErase(cInTRBa6 + OrdBagExt())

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
	Local cAliasST9 := GetNextAlias()
	Local cAliasSTC := GetNextAlias()

	Local aArea := GetArea()

	If Valtype(dData) == "D"
		dData := DToS(dData)
	EndIf

	cQrySTZ :=	"SELECT TZ_BEMPAI, TZ_LOCALIZ"
	cQrySTZ +=	"  FROM " + RetSQLName("STZ")
	cQrySTZ +=  " WHERE D_E_L_E_T_ <> '*'"
	cQrySTZ +=	"   AND TZ_FILIAL = " + ValToSQL(xFilial("STZ"))
	cQrySTZ +=	"   AND TZ_CODBEM = " + ValToSQL(cCodBem)
	cQrySTZ +=	"   AND ((TZ_TIPOMOV = 'E' AND TZ_DATAMOV || TZ_HORACO1 <= " + ValToSQL(dData+cHora) + ")"
	cQrySTZ +=	"     OR (TZ_TIPOMOV = 'S' AND " + ValToSQL(dData) + " BETWEEN TZ_DATAMOV AND TZ_DATASAI"
	cQrySTZ +=	"                          AND (" + ValToSQL(dData+cHora) + " < TZ_DATASAI || TZ_HORASAI )))"

	cQrySTZ := ChangeQuery(cQrySTZ)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQrySTZ), cAliasSTZ, .F., .T.)
	dbSelectArea(cAliasSTZ)

	If (cAliasSTZ)->( EoF() )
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

	lRet := (Empty(cAliasSTC) .Or. Empty(Trim(((cAliasSTC)->TC_MANUATI))) .Or. (cAliasSTC)->TC_MANUATI == "S")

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
	ElseIf(ST9->T9_TEMCONT == "P")//Contador controlado pelo pai da estrutura
		dbSelectArea("STC")
		dbSetOrder(3)
		If dbSeek(xFilial("STC") + cCodBem)
			cPai := fPaiEstr(TC_CODBEM)
		EndIf
	EndIf

EndIf

RestArea(aArea)

Return cPai