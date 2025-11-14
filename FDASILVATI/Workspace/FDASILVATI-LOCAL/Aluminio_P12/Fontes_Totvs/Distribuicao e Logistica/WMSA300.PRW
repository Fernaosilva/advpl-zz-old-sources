#INCLUDE "WMSA300.ch"  
#include 'FIVEWIN.CH'
#DEFINE WMSA30001 "WMSA30001"

//-------------------------------------
/*/{Protheus.doc} WMSA300
Manutencao do Registro de Ocorrencias
@author Fernando J. Siquini
@since 08/26/2002
@version 2.0                   
/*/
//-------------------------------------
Function WMSA300()
Local aCores := {	{"DCN_STATUS=='1'", 'ENABLE' },;    // Ocorrencia Registrada
					{"DCN_STATUS=='2'", 'BR_AMARELO'},; // Ocorrencia Em Aguardo
					{"DCN_STATUS=='3'", 'DISABLE'}}     // Ocorrencia Encerrada

// Define Array contendo as Rotinas a executar do programa
// ----------- Elementos contidos por dimensao ------------
// 1. Nome a aparecer no cabecalho
// 2. Nome da Rotina associada
// 3. Usado pela rotina
// 4. Tipo de Transação a ser efetuada
//    1 -Pesquisa e Posiciona em um Banco de Dados
//    2 -Simplesmente Mostra os Campos
//    3 -Inclui registros no Bancos de Dados
//    4 -Altera o registro corrente
//    5 -Estorna registro selecionado gerando uma contra-partida
Private aRotina    := MenuDef()
// Define o cabecalho da tela de atualizacoes
Private cCadastro := OemToAnsi(STR0008) // Registro de Ocorrencias
AjustaSx3()
	If !AmIIn(39, 42) // Somente autorizado para OMS e WMS
		Return Nil
	EndIf
	
	// Endereca a funcao de BROWSE
	mBrowse(06, 01, 22, 75, 'DCN',,,,,,aCores)
Return Nil
/*---------------------------------------------------------------------------
---WM300Inc
---Programa para inxcluir um Registro de Ocorrencia
---Fernando Joly Siquini 04/03/2002
---cAlias, Character, (Alias do arquivo)
---nReg, Numerico, (Numero do registro)
---nOpc, Numerico, (Numero da opcao selecionada)
---------------------------------------------------------------------------*/
Function WM300Inc(cAlias,nReg,nOpc)
// Variaveis utilizadas no AxInclui
Private aAcho      := {}
Private aButtons   := {}
Private cFunc      := Nil

	aAdd(aAcho, 'DCN_NUMERO')
	aAdd(aAcho, 'DCN_OCORR')
	aAdd(aAcho, 'DCN_STATUS')
	aAdd(aAcho, 'DCN_DTINI')
	aAdd(aAcho, 'DCN_HRINI')
	aAdd(aAcho, 'DCN_DTFIM')
	aAdd(aAcho, 'DCN_HRFIM')
	aAdd(aAcho, 'DCN_PROD')
	aAdd(aAcho, 'DCN_LOCAL')
	aAdd(aAcho, 'DCN_DOC')
	aAdd(aAcho, 'DCN_SERIE')
	aAdd(aAcho, 'DCN_CLIFOR')
	aAdd(aAcho, 'DCN_LOJA')
	aAdd(aAcho, 'DCN_ITEM')
	aAdd(aAcho, 'DCN_LOTECTL')
	aAdd(aAcho, 'DCN_NUMLOT')
	aAdd(aAcho, 'DCN_ENDER')
	aAdd(aAcho, 'DCN_NUMSER')	
	// Inclui campos de Usuario
	dbSelectArea('SX3')
	dbSeek('DCN')
	Do While !Eof() .And. (X3_ARQUIVO=='DCN')
		If X3Uso(X3_USADO) .And. (cNivel>=X3_NIVEL) .And. (aScan(aAcho,AllTrim(X3_CAMPO))==0) .And. (X3_PROPRI=='U')
			aAdd(aAcho, AllTrim(X3_CAMPO))
		Endif
		dbSkip()
	EndDo
	
	AxInclui(cAlias, nReg, nOpc, aAcho, cFunc,, 'AllwaysTrue()',, '_WM300Inc()', aButtons)
Return Nil
/*---------------------------------------------------------------------------
---WM300Alt
---Programa para Alterar um Registro de Ocorrencia
---Fernando Joly Siquini 04/03/2002
---cAlias, Character, (Alias do arquivo)
---nReg, Numerico, (Numero do registro)
---nOpc, Numerico, (Numero da opcao selecionada)
---------------------------------------------------------------------------*/
Function WM300Alt(cAlias,nReg,nOpc)
// Variaveis utilizadas no AxInclui
Private aAcho      := {}
Private aButtons   := {{'S4WB005N', {|| WM300TPEnc()}, STR0005}} // Encerra
Private cFunc      := Nil

	aAdd(aAcho, 'DCN_NUMERO')
	aAdd(aAcho, 'DCN_OCORR')
	aAdd(aAcho, 'DCN_STATUS')
	aAdd(aAcho, 'DCN_DTINI')
	aAdd(aAcho, 'DCN_HRINI')
	aAdd(aAcho, 'DCN_DTFIM')
	aAdd(aAcho, 'DCN_HRFIM')
	aAdd(aAcho, 'DCN_PROD')
	aAdd(aAcho, 'DCN_LOCAL')
	aAdd(aAcho, 'DCN_DOC')
	aAdd(aAcho, 'DCN_SERIE')
	aAdd(aAcho, 'DCN_CLIFOR')
	aAdd(aAcho, 'DCN_LOJA')
	aAdd(aAcho, 'DCN_ITEM')
	aAdd(aAcho, 'DCN_LOTECTL')
	aAdd(aAcho, 'DCN_NUMLOT')
	aAdd(aAcho, 'DCN_ENDER')
	aAdd(aAcho, 'DCN_NUMSER')
	
	// Inclui campos de Usuario
	dbSelectArea('SX3')
	dbSeek('DCN')
	Do While !Eof() .And. (X3_ARQUIVO=='DCN')
		If X3Uso(X3_USADO) .And. (cNivel>=X3_NIVEL) .And. (aScan(aAcho,AllTrim(X3_CAMPO))==0) .And. (X3_PROPRI=='U')
			aAdd(aAcho, AllTrim(X3_CAMPO))
		Endif
		dbSkip()
	EndDo
	
	AxAltera(cAlias, nReg, nOpc, aAcho, cFunc,, 'AllwaysTrue()',, 'AllwaysTrue()', aButtons)
Return Nil
/*---------------------------------------------------------------------------
---WM300Del
---Programa para excluir um Registro de Ocorrencia
---Fernando Joly Siquini 04/03/2002
---cAlias, Character, (Alias do arquivo)
---nReg, Numerico, (Numero do registro)
---nOpc, Numerico, (Numero da opcao selecionada)
---------------------------------------------------------------------------*/
Function WM300Del(cAlias,nReg,nOpc)
Local aAC        := {'1-'+STR0009, '2-'+STR0010} // Abandona // Confirma
Local aObjects   := {}
Local aInfo      := {}
Local aPosObj    := {}
Local aSize      := {}
Local nOpcA      := 0
Local nCntDele   := 0
Local oDlg
// Monta a entrada de dados do arquivo
Private aTELA[0][0]
Private aGETS[0]

	aAdd(aObjects, {80, 80, .T., .T.}) // Indica dimensoes x e y e indica que redimensiona x e y e assume que retorno sera em linha final coluna final (.F.)
	aSize   := MsAdvSize()
	aInfo   := {aSize[1], aSize[2], aSize[3], aSize[4], 3, 3}
	aPosObj := MsObjSize(aInfo, aObjects)
	
	// Envia para processamento dos Gets
	lConfirm   := .T.
	SoftLock(cAlias)
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 0,0 TO 28,152 OF oMainWnd
	nOpcA := EnChoice(cAlias, nReg, nOpc, aAC, '12', STR0011,,aPosObj[1]) // Quanto a exclusão?'
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {||If(AllWaysTrue(), (nOpcA:=2, oDlg:End()), Nil)}, {||nOpcA:=0, oDlg:End()})
	If nOpcA == 2
		Begin Transaction
			If RecLock(cAlias, .F., .T.)
				dbDelete()
				MsUnLock()
			EndIf
		End Transaction
	EndIf
Return Nil
/*---------------------------------------------------------------------------
---WM300Enc
---Programa para excluir um Registro de Ocorrencia
---Fernando Joly Siquini 04/03/2002
---cAlias, Character, (Alias do arquivo)
---nReg, Numerico, (Numero do registro)
---nOpc, Numerico, (Numero da opcao selecionada)
---------------------------------------------------------------------------*/
Function WM300Enc(cAlias,nReg,nOpc)
Local aAC        := {'1-'+STR0009, '2-'+STR0010} // Abandona // Confirma
Local aObjects   := {}
Local aInfo      := {}
Local aPosObj    := {}
Local aSize      := {}
Local cFunExe    := ''
Local lEncerra   := .F.
Local lRetPE     := Nil
Local nOpcA      := 0
Local nCntDele   := 0
Local oDlg
// Monta a entrada de dados do arquivo
Private aTELA[0][0]
Private aGETS[0]

	aAdd(aObjects, {80, 80, .T., .T.}) // Indica dimensoes x e y e indica que redimensiona x e y e assume que retorno sera em linha final coluna final (.F.)
	aSize   := MsAdvSize()
	aInfo   := {aSize[1], aSize[2], aSize[3], aSize[4], 3, 3}
	aPosObj := MsObjSize(aInfo, aObjects)
	
	// Envia para processamento dos Gets	
	lConfirm   := .T.
	SoftLock(cAlias)
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 0,0 TO 28,152 OF oMainWnd
	nOpcA := EnChoice(cAlias, nReg, nOpc, aAC, '12', STR0012,,aPosObj[1]) // Quanto ao Encerramento?
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {||If(AllWaysTrue(), (nOpcA:=2, oDlg:End()), Nil)}, {||nOpcA:=0, oDlg:End()})
	If nOpcA == 2
		WM300TPEnc()
	EndIf
Return Nil
/*---------------------------------------------------------------------------
---WM300TPEnc
---Realiza o Encerramento
---Fernando Joly 29/08/2002
---------------------------------------------------------------------------*/
Function WM300TPEnc()
Local lEncerra := .F.
Local nOpcRad  := Val(GetMV('MV_WM300EN', .F., '1'))
Local oDlgRad

	DEFINE MSDIALOG oDlgRad TITLE STR0013 FROM 10,12 to 21,45 // Encerramento
	@ 05, 005 TO 65, 130 LABEL '' OF oDlgRad PIXEL
	@ 10, 030 RADIO nOpcRad ITEMS STR0014, STR0015, STR0016 3D SIZE 75, 015 OF oDlgRad PIXEL // Documento de &Entrada // Documento de &Saida // Movimento &Interno
	DEFINE SBUTTON FROM 68, 030 TYPE 1 ACTION (oDlgRad:End(),lEncerra:=.T.) ENABLE OF oDlgRad
	DEFINE SBUTTON FROM 68, 070 TYPE 2 ACTION (oDlgRad:End()) ENABLE OF oDlgRad
	ACTIVATE MSDIALOG oDlgRad CENTERED
	
	If	lEncerra
		If WmsMessage(STR0017,WMSA30001,10,,{STR0018, STR0019}) == 1 // Confirma o Encerramento desta Ocorrencia ? // Sim // Nao
			// Executa a funcao relacionada a Ocorrencia
			DCM->(dbSetOrder(1))
			If DCM->(dbSeek(xFilial('DCM')+DCN->DCN_OCORR, .F.)) .And. !Empty(cFunEXE:=AllTrim(DCM->DCM_FUNEXE))
				cFunExe += If(!('('$cFunExe),'()','')
			EndIf
			// ExecBlock que pode validar e confirmar o Encerramento
			If	ExistBlock("WM300ENC")
				lRetPE := ExecBlock("WM300ENC", .F., .F., nOpcRad)
				If ValType(lRetPE) == 'L'
					lEncerra := lRetPE
				EndIf
			EndIf
			If	lEncerra
				If	RecLock('DCN', .F.)
					Replace DCN_STATUS With '3'
					Replace DCN_ACAO   With StrZero(nOpcRad, 1)
					Replace DCN_DTFIM  With dDataBase
					Replace DCN_HRFIM  With Time()
					MsUnlock()
				EndIf
			EndIf
		EndIf
	EndIf
Return Nil
/*---------------------------------------------------------------------------
---_WM300Inc
---Processa gravacoes durante a Inclusao
---Fernando Joly 29/08/2002
---------------------------------------------------------------------------*/
Function _WM300Inc()
Local lRet := .F.
	If (lRet:=RecLock('DCN', .F.))
		Replace DCN_STATUS With '1'
		Replace DCN_NUMSEQ With ProxNum()
		MsUnlock()
	EndIf
Return lRet
/*----------------------------------------------------------------------------
---WM300Leg
---Demonstra a legenda das cores da mbrowse
---Fernando Joly Siquini 29/08/2002
----------------------------------------------------------------------------*/
Function WM300Leg()
	BrwLegenda(cCadastro,STR0007,{; // Legenda
		{'ENABLE',		STR0020},;     // Ocorrencia Registrada
		{'BR_AMARELO',	STR0021},; // Ocorrencia Em Aguardo
		{'DISABLE',		STR0022}}) // Ocorrencia Encerrada
Return .T.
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
Private aRotina :=  { {STR0001, 'AxPesqui', 0, 1, 0, .F.},; // Pesquisar
						{STR0002, 'AxVisual', 0, 2, 0, nil},; //Visualizar
						{STR0003, 'WM300Inc', 0, 3, 0, nil},; //Incluir
						{STR0004, 'WM300Alt', 0, 4, 0, nil},; //Alterar
						{STR0005, 'WM300Enc', 0, 2, 0, nil},; //Encerra
						{STR0006, 'WM300Del', 0, 5, 3, nil},; //Excluir
						{STR0007, 'WM300Leg', 0, 3, 0, .F.} } //Legenda

	// Ponto de entrada utilizado para inserir novas opcoes no array aRotina
	If ExistBlock("DLG300MNU")
		ExecBlock("DLG300MNU",.F.,.F.)
	EndIf
Return(aRotina)
/*---------------------------------------------------------------------------
---AjustaSx3
---Ajusta campo X3_PICTURE para receber números e caracteres.
---Fabricio Bernardo 12/15/2008
---------------------------------------------------------------------------*/
Static Function AjustaSx3()
Local aAreaSX3 := SX3->(GetArea())

SX3->(dbSetOrder(2))
If SX3->(MsSeek("DCN_OCORR")) .And. SX3->X3_PICTURE!="@!"
	RecLock("SX3",.F.)
	SX3->X3_PICTURE:= "@!"
	MsUnlock()
EndIf
RestArea(aAreaSX3)
Return