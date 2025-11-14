#INCLUDE 'WMSA230.CH'  
#DEFINE WMSA23001 "WMSA23001"

//-------------------------------------
/*/{Protheus.doc} WMSA230
Rotina de Cadastro de Produtos x Serviços
@author Ricardo Gonçalves
@since 04/04/2001
@version 1.0
/*/
//-------------------------------------
Function WMSA230()
Local aArea := GetArea()
Private cCadastro := OemToAnsi(STR0001) // Cadastro de Produtos x Servicos
	If AmIIn(39,42) // Somente autorizado para OMS e WMS
		Private aRotina	:= MenuDef()
		mBrowse(6,1,22,75,"DCG")
	EndIf	
	RestArea(aArea)
Return (Nil)
/*---------------------------------------------------------------------------
---WM230Manut
---Realiza a manutenção no cadastro de prod x serv.
---Ricardo Gonçalves 04/04/2001
---cAlias, Character, (Alias do arquivo)
---nReg, Numerico, (Registro)
---nOpcx, Numerico, (Operação)
---------------------------------------------------------------------------*/
Function WM230Manut(cAlias, nReg, nOpcx)
Local cCampo     := ""
Local nOpca      := 0
Local aSize      := {}
Local aObjects   := {}
Local aPosObj    := {}
Local aInfo      := {}
Local oDlg
Local aVisual    := {"DCG_CODPRO", "DCG_PRODES"}
Local aNoFields  := {"DCG_CODPRO", "DCG_PRODES"}
Local cSeekDCG   := ""
Local cWhile     := ""
Local l230Visual := .F.
Local l230Inclui := .F.
Local l230Altera := .F.
Local l230Deleta := .F.

Private lAltera  := (nOpcX==4)
Private aHeader  := {}
Private aCols    := {}
Private aTela[0][0]
Private aGets[0]

	// Dimensoes padroes
	aSize := MsAdvSize()
	aAdd(aObjects, { 100, 40, .T., .T. })
	aAdd(aObjects, { 100, 100, .T., .T. })
	aInfo   := {aSize[1], aSize[2], aSize[3], aSize[4], 5, 5}
	aPosObj := MsObjSize(aInfo, aObjects, .T.)
	// Altera dicionario
	AjustaSx3()
	// Configura variaveis da Enchoice
	RegToMemory(cAlias,nOpcx==3)
	
	If nOpcx == 2
		l230Visual := .T.
	ElseIf nOpcx == 3
		l230Inclui := .T.
	ElseIf nOpcx == 4
		l230Altera := .T.
	ElseIf nOpcx == 5
		l230Deleta := .T.
	EndIf
	
	If	l230Inclui
		// Sintaxe da FillGetDados(/*nOpcX*/,/*Alias*/,/*nOrdem*/,/*cSeek*/,/*bSeekWhile*/,/*uSeekFor*/,/*aNoFields*/,/*aYesFields*/,/*lOnlyYes*/,/*cQuery*/,/*bMontCols*/,/*lEmpty*/,/*aHeaderAux*/,/*aColsAux*/,/*bAfterCols*/)
		FillGetDados(nOpcx,'DCG',1,,,,aNoFields,,,,,.T.,,,)
	Else
		cSeekDCG := xFilial('DCI')+M->DCG_CODPRO //+M->DCG_SERVIC
		cWhile   := 'DCG->DCG_FILIAL+DCG->DCG_CODPRO'
		// Sintaxe da FillGetDados(/*nOpcX*/,/*Alias*/,/*nOrdem*/,/*cSeek*/,/*bSeekWhile*/,/*uSeekFor*/,/*aNoFields*/,/*aYesFields*/,/*lOnlyYes*/,/*cQuery*/,/*bMontCols*/,/*lEmpty*/,/*aHeaderAux*/,/*aColsAux*/,/*bAfterCols*/)
		FillGetDados(nOpcx,'DCG',1,cSeekDCG,{|| &cWhile },,aNoFields,,,,,,,,,/*bBeforeCols*/ )
	EndIf
	
	Inclui := ((l230Inclui).Or.(l230Altera)) // Impede que a Descrição apaceca na inclusão de itens durante a alteracao
	
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] OF oMainWnd PIXEL
	// Monta a Enchoice
	EnChoice("DCG", nReg, nOpcx,,,, aVisual, aPosObj[1], , 3, , , , , ,.T.)
	//              (nT, nL, nB , nR , nOpc , cLinhaOk      , cTudoOk      , cIniCpos    , lDeleta, aAlter, nFreeze, lEmpty, nMax, cFieldOk     , cSuperDel, aTeclas, cDelOk,oWnd)
	o2Get:=MSGetDados():New(aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4], nOpcx, 'WMA230LiOk()', 'WMA230TdOk()', , !l230Visual)
	o2Get:oBrowse:Default()
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||If(WMA230TdOk(),(nOpca:= 1,oDlg:End()),.T.)},{||oDlg:End()})
	// Grava alteracoes
	If	nOpca == 1
		AtuTabela(cAlias, nOpcx)
	EndIf
Return (Nil)
/*---------------------------------------------------------------------------
---AtuTabela
---Atuliza os dados na tabela
---Ricardo Gonçalves 11/04/2001
---cAlias, Character, (Alias do arquivo)
---nOpcx, Numerico, (Operação)
---------------------------------------------------------------------------*/
Static Function AtuTabela(cAlias, nOpcx)
Local cSeek    := ""
Local nCntFor  := 0
Local nI       := 0
Local aRecAnt  := {}
Local nPosServ := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == 'DCG_SERVIC'})
Local aAreaDCG := DCG->(GetArea())
Local aAreaAnt := GetArea()
	dbSelectArea("DCG")
	dbSetOrder(1) // DCG_FILIAL+DCG_CODPRO+DCG_SERVIC
	// Verifica se a operacao e 5 = exclusao.
	If	nOpcx == 5
		If	DCG->(dbSeek(cSeek:=xFilial("DCG")+M->DCG_CODPRO))
			While !EOF() .And. cSeek == DCG->DCG_FILIAL+DCG->DCG_CODPRO
				RecLock("DCG", .F.)
				dbDelete()
				MsUnlock()
				DCG->(dbSkip())
			EndDo
		EndIf
	EndIf
	// Verifica se a operacao nao e 3 = inclusao ou 4 = alteracao.
	If	nOpcx == 3 .Or. nOpcx == 4
		If	nOpcx == 4
			If	DCG->(dbSeek(cSeek:=xFilial("DCG")+M->DCG_CODPRO))
				While !Eof() .And. cSeek == DCG->DCG_FILIAL+DCG->DCG_CODPRO
					aAdd(aRecAnt,RecNo())
					DCG->(dbSkip())
				EndDo
			EndIf
		EndIf
		Begin Transaction
			For nI:= 1 To Len(aCols)
				If	GDDeleted(nI)
					If	Len(aRecAnt) >= nI
						dbGoto(aRecAnt[nI])
						If	RecLock('DCG', .F.)
							dbDelete()
							MsUnlock()
						Else
							Loop
						EndIf
					EndIf
				Else
					If	Len(aRecAnt) >= nI
						dbGoto(aRecAnt[nI])
						RecLock("DCG",.F.)
					Else
						// Verifica se tem marcacao para apagar
						RecLock("DCG",.T.)
					EndIf
					DCG_FILIAL := xFilial("DCG")
					DCG_CODPRO := M->DCG_CODPRO
					For nCntFor := 1 To Len(aHeader)
						If	aHeader[nCntFor,10] != 'V'
							FieldPut(FieldPos(aHeader[nCntFor][2]), aCols[nI][nCntFor])
						EndIf
					Next nCntFor
					MsUnLock()
				EndIf
			Next nI
			EvalTrigger()
		End Transaction
	EndIf
	RestArea(aAreaDCG)
	RestArea(aAreaAnt)
Return (Nil)
/*---------------------------------------------------------------------------
---A230ServConsist
---Função que valida o código do serviço na getdados
---Ricardo Gonçalves 11/04/2001
---------------------------------------------------------------------------*/
Function A230ServConsist()
Local aArea := GetArea()
Local lRet  := .T.
	If	DCG->(dbSeek(xFilial("DCG")+M->DCG_CODPRO+M->DCG_SERVIC))
		Help(" ", 1, "JAGRAVADO")
		lRet := .F.
	EndIf
	RestArea(aArea)
Return (lRet)
/*---------------------------------------------------------------------------
---A230ProdConsist
---Faz consistencia no codigo do produto
---Rciardo Gonçalves
---------------------------------------------------------------------------*/
Function A230ProdConsist()
Local aArea := GetArea()
Local lRet  := .T.
	If	DCG->(dbSeek(xFilial("DCG")+M->DCG_CODPRO))
		Help(" ", 1, "JAGRAVADO")
		lRet := .F.
	EndIf
	RestArea(aArea)
Return (lRet)
/*---------------------------------------------------------------------------
---WMA230LiOk
---Valida a linha da getdados
---Ricardo Gonçalves 11/04/2001
---------------------------------------------------------------------------*/
Function WMA230LiOk()
Local lRet := .T.
	// Nao avalia linhas deletadas
	If !GDdeleted(n) .And. (lRet:=MaCheckCols(aHeader,aCols,n))
		// Analisa se ha itens duplicados na GetDados.
		lRet := GDCheckKey({'DCG_SERVIC'},4)
	EndIf
Return (lRet)
/*---------------------------------------------------------------------------
---WMA230TdOk
---Valida o Cadastro antes da Gravacao
---Fernando Joly Siquini 05/09/2001
---------------------------------------------------------------------------*/
Function WMA230TdOk()
Local lRet := .T.
	If	Empty(M->DCG_CODPRO)
		WmsMessage(WmsFmtMsg(STR0007,{{"[VAR01]",RetTitle("DCG_CODPRO")}}),WMSA23001,,,,STR0008) // Campo [VAR01] deve ser informado. // Coloque algum conteúdo no campo.
		lRet := .F.
	EndIf
	// Analisa linha ok
	If	lRet .And. ! WMA230LiOk()
		lRet := .F.
	EndIf
Return lRet
/*---------------------------------------------------------------------------
---MenuDef
---Utilizacao de menu Funcional
---Fabio Alves Silva 20/10/2006
---Parametros do array a Rotina:
---1. Nome a aparecer no cabecalho
---2. Nome da Rotina associada
---3. Reservado
---4. Tipo de Transação a ser efetuada:
---    1 - Pesquisa e Posiciona em um Banco de Dados
---    2 - Simplesmente Mostra os Campos
---    3 - Inclui registros no Bancos de Dados
---    4 - Altera o registro corrente
---    5 - Remove o registro corrente do Banco de Dados
---5. Nivel de acesso
---6. Habilita Menu Funcional
---------------------------------------------------------------------------*/
Static Function MenuDef()
Private aRotina:= {	{ OemToAnsi(STR0002),"AxPesqui"  ,0,1,0,.F.},; // Pesquisar
						{ OemToAnsi(STR0003),"WM230Manut",0,2,0,nil},; // Visualizar
						{ OemToAnsi(STR0004),"WM230Manut",0,3,0,nil},; // Incluir
						{ OemToAnsi(STR0005),"WM230Manut",0,4,0,nil},; // Alterar
						{ OemToAnsi(STR0006),"WM230Manut",0,5,0,nil} } // Excluir
	// Ponto de entrada utilizado para inserir novas opcoes no array aRotina
	If ExistBlock("DLG230MNU")
		ExecBlock("DLG230MNU",.F.,.F.)
	EndIf
Return(aRotina)
/*----------------------------------------------------------------------------
---AjustaSX3
---Ajusta dicionario tabela DCG - SIGAWMS
---Flavio Luiz Vicco 01/12/2009
----------------------------------------------------------------------------*/
Static Function AjustaSX3()
Local aAreaAnt := GetArea()
Local aAreaSX3 := SX3->(GetArea())
	SX3->(DbSetOrder(2)) // X3_CAMPO
	// Campo configurados para usar gatilho...
	If	SX3->(MsSeek("DCG_DESSER") .And. Empty(X3_RELACAO))
		RecLock("SX3",.F.)
		SX3->X3_RELACAO := 'If(INCLUI,"",TABELA("L4",DCG->DCG_SERVIC, .F.))'
		MsUnlock()
	EndIf
	RestArea(aAreaSX3)
	RestArea(aAreaAnt)
Return Nil