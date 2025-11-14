#INCLUDE "WMSA090.CH"  
#INCLUDE "PROTHEUS.CH"

#DEFINE WMSA09001 "WMSA09001"
#DEFINE WMSA09002 "WMSA09002"
#DEFINE WMSA09003 "WMSA09003"

//-----------------------------------------------------------------------------
/*/{Protheus.doc} WMSA090
Cadastro de Tipo de Carga X Local
@author Henry Fila
@since 28/05/2001
@version 2.0
/*/
//-----------------------------------------------------------------------------
Function WMSA090()

Private cCadastro := OemToAnsi(STR0001) // Cadastro de Tipo de Carga X Local

	// Obtem o numero maximo de linhas na MultiLine (GetDados). 
	//////////////////////////////////////////////////////////////
	// Define Array contendo as Rotinas a executar do programa  //
	// ----------- Elementos contidos por dimensao ------------ //
	// 1. Nome a aparecer no cabecalho                          //
	// 2. Nome da Rotina associada                              //
	// 3. Usado pela rotina                                     //
	// 4. Tipo de Transação a ser efetuada                      //
	//    1 - Pesquisa e Posiciona em um Banco de Dados         //
	//    2 - Simplesmente Mostra os Campos                     //
	//    3 - Inclui registros no Bancos de Dados               //
	//    4 - Altera o registro corrente                        //
	//    5 - Remove o registro corrente do Banco de Dados      //
	//////////////////////////////////////////////////////////////
	
	aRotina := MenuDef()
	
	dbSelectArea("DCC")
	dbSetOrder(1)
	dbGoTop()
	
	mBrowse(06,01,22,75,"DCC")
Return Nil

/*---------------------------------------------------------------------------
---WMA090Mnt
---Manutencao do cadastro de Clientes por Setor
---Henry Fila 02/07/2001
---cAlias, Character, (Alias do arquivo)
---nReg, Numerico, (Registro)
---nOpc, Numerico, (Operação)
---------------------------------------------------------------------------*/
Function WMA090Mnt(cAlias, nReg, nOpc)

Local nUsado     := 0
Local nOpca      := 0
Local nPosCod    := 0
Local cTipCar    := IIf (!Inclui,DCC->DCC_TIPCAR,CriaVar("DCC_TIPCAR", .F.))
Local aGet       := {}
Local aPosObj    := {}
Local aObjects   := {}
Local aSize      := MsAdvSize( .F. )
Local oDlg
Local oDesc
Local nCntfor
Local aNoFields  := {'DCC_TIPCAR','DCC_DESCAR'}
Local cSeekDCC   := ""
Local cWhile     := ""
Local l090Visual := .F.
Local l090Inclui := .F.
Local l090Altera := .F.
Local l090Deleta := .F.

Private aHeader   := {}
Private aCols     := {}
Private cDescTipo := IIf (!Inclui,Posicione("SX5",1,xFilial("SX5")+"DU"+cTipCar,"X5_DESCRI"),CriaVar("DCC_DESCAR", .F.))
Private oDescTipo

	// Define a funcao utilizada ( Incl.,Alt.,Visual.,Exclu.)
	If nOpc == 2
		l090Visual := .T.
	ElseIf nOpc == 3
		l090Inclui := .T.
	ElseIf nOpc == 4
		l090Altera := .T.
	ElseIf nOpc == 5
		l090Deleta := .T.
	EndIf
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("DCC_TIPCAR")
	aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("DCC_DESCAR")
	aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
	
	// Montagem do AHEADER e ACOLS para GetDados
	If l090Inclui
		// Sintaxe da FillGetDados(/*nOpc*/,/*Alias*/,/*nOrdem*/,/*cSeek*/,/*bSeekWhile*/,/*uSeekFor*/,/*aNoFields*/,/*aYesFields*/,/*lOnlyYes*/,/*cQuery*/,/*bMontCols*/,/*lEmpty*/,/*aHeaderAux*/,/*aColsAux*/,/*bAfterCols*/)
		FillGetDados(nOpc,'DCC',1,,,,aNoFields,,,,,.T.,,,)
	Else
		cSeekDCC := xFilial("DCC")+cTipCar
		cWhile   := 'DCC->DCC_FILIAL+DCC->DCC_TIPCAR'
		// Sintaxe da FillGetDados(/*nOpc*/,/*Alias*/,/*nOrdem*/,/*cSeek*/,/*bSeekWhile*/,/*uSeekFor*/,/*aNoFields*/,/*aYesFields*/,/*lOnlyYes*/,/*cQuery*/,/*bMontCols*/,/*lEmpty*/,/*aHeaderAux*/,/*aColsAux*/,/*bAfterCols*/)
		FillGetDados(nOpc,'DCC',1,cSeekDCC,{|| &cWhile },,aNoFields,,,,,,,,,)
	EndIf
	
	AAdd( aObjects, { 100,  32, .t., .F. } )
	AAdd( aObjects, { 100, 100, .t., .t. } )
	aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 2 }
	aPosObj := MsObjSize( aInfo, aObjects )
	
	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],00 to aSize[6],aSize[5] Of oMainWnd PIXEL
	
		@ 18,005 SAY aGet[1][1] SIZE 50,7 OF oDlg PIXEL
		@ 18,040 MsGet cTipCar PICTURE aGet[1][2] F3 "DU" VALID WMA090Tipo(cTipCar) WHEN Inclui SIZE 30,7 OF oDlg PIXEL
		@ 18,075 SAY aGet[2][1] SIZE 50,7 OF oDlg PIXEL
		@ 18,110 MsGet oDescTipo VAR cDescTipo PICTURE aGet[2][2] WHEN .F. SIZE 120,7 OF oDlg PIXEL
	
		dbSelectArea("DCC")
		oGetD := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"WMA090LOk()","AllWaysTrue()",,.T.,,,,9999,'WMA090COK')
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1, If(oGetd:TudoOk(),oDlg:End(),nOpcA := 0)},{||oDlg:End()})
	
	If ( nOpcA == 1 ) .And. ( l090Inclui .Or. l090Altera .Or. l090Deleta )
		Begin Transaction
			lGravou := WMA090Grv(nOpc-2,cTipCar)
			If ( lGravou )
				EvalTrigger()
				If ( __lSx8 )
					ConfirmSx8()
				EndIf
			EndIf
		End Transaction
	EndIf
	If ( __lSx8 )
		RollBackSx8()
	EndIf
	
	dbSelectArea("DCC")
	dbSetOrder(1)
Return NIL

/*-----------------------------------------------------------------------------
---WMA090LOk
---Validacao de Linha da GetDados
---Henry Fila 28/05/2001
-----------------------------------------------------------------------------*/
Function WMA090LOk()
Local lRet      := .T.
Local nPosSeq   := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCC_SEQUEN"})
Local nPosEstru := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCC_ESTFIS"})
Local cSequencia:= ""
Local cEstFis   := ""
Local aArea     := GetArea()
Local ny
	// Nao avalia linhas deletadas
	If !GDdeleted(n) .And. (lRet:=MaCheckCols(aHeader,aCols,n))
		// Analisa se ha itens duplicados na GetDados.
		lRet := GDCheckKey({"DCC_ESTFIS"},4)
	EndIf
	
	If lRet .And. !GDdeleted(n)
	
		If lRet
			cSequencia := aCols[n][nPosSeq]
			cEstFis    := aCols[n][nPosEstru]
			nMaxArray := Len(aCols)
			For Ny := 1 to nMaxArray
				If Ny != n .And. !aCols[Ny][Len(aCols[Ny])]
					If aCols[Ny][nPosSeq] == cSequencia
						WmsMessage(STR0007,WMSA09001,,,,STR0008) //ja existe sequencia cadastrada###informe um numero maior ou menor
						lRet := .F.
						Exit
					EndIf
				EndIf
			Next Ny
		EndIf
	
	EndIf	
	RestArea(aArea)
Return(lRet)
/*-----------------------------------------------------------------------------
---WMA090Grv
---Grava Tipo / Local
---Henry Fila 28/05/2001
---nOpcao, Numerico, (Opcao)
---cTipCar, Character, (Tipo de Carga do Veiculo)
-----------------------------------------------------------------------------*/
Function WMA090Grv(nOpcao,cTipCar)
Local nCntFor  := 0
Local nCntFor2 := 0
Local nUsado   := Len(aHeader)
Local nPosSeq  := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCC_SEQUEN"})
Local lGravou  := .F.
Local nSequen  := 0
	// Ordena o acols de acordo com a sequencia do roteiro
	aCols := aSort(aCols,,,{|x,y| x[nPosSeq] < y[nPosSeq]})	
	If ( nOpcao != 1 )
		DCC->(dbSetOrder(1))
		If DCC->(dbSeek(xFilial("DCC")+cTipCar))
			While !Eof() .And. ( DCC_FILIAL+DCC_TIPCAR == xFilial("DCC")+cTipCar )
				RecLock("DCC",.F.)
				DCC->(dbDelete())
				MsUnlock()
				DCC->(dbSkip())
			Enddo
		Endif
		lGravou := .T.
	Endif	
	If nOpcao == 1 .Or. nOpcao == 2
	
		For nCntFor := 1 to Len(aCols)
	
			If !aCols[nCntFor][Len(aHeader)+1]
	
				nSequen += 5
	
				RecLock("DCC",.T.)
				For nCntFor2 := 1 To nUsado
					If ( aHeader[nCntFor2][10] != "V" )
						DCC->(FieldPut(FieldPos(aHeader[nCntFor2][2]),aCols[nCntFor][nCntFor2]))
					EndIf
				Next nCntFor2
				DCC->DCC_FILIAL := xFilial("DCC")
				DCC->DCC_TIPCAR := cTipCar
				DCC->DCC_SEQUEN := StrZero(nSequen,6)
				MsUnlock()
	
			Endif
		Next
		lGravou := .T.
	Endif
Return(lGravou)
/*-----------------------------------------------------------------------------
---WMA090Seq
---Inicializador Padrao do N£mero da sequencia
---Henry Fila 21/05/2001
-----------------------------------------------------------------------------*/
Function WMA090Seq()
Local nNumSeq := 0
Local nPosSeq := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCC_SEQUEN"})
Local ny
	For nY := 1 to Len(aCols)
		If nY != Len(aCols)
			If !aCols[nY][Len(aCols[nY])]
				If Val(aCols[nY][nPosSeq]) > nNumSeq
					nNumSeq := Val(aCols[nY][nPosSeq])
				EndIf
			EndIf
		EndIf
	Next nY
Return(StrZero(nNumSeq+5,6))
/*-----------------------------------------------------------------------------
---WMA090Tipo
---Retorno da descricao do tipo de carga
---Henry Fila 28/05/2001
---cTipCar, Character, (Tipo de Carga do Veiculo)
-----------------------------------------------------------------------------*/
Function WMA090Tipo(cTipCar)
Local lRet := .T.
	If DCC->(MsSeek(xFilial("DCC")+cTipCar))
		WmsMessage(STR0009,WMSA09002,,,,STR0010) // Já existe registro com esta informação. // Troque a chave principal deste registro.
		lRet := .F.
	EndIf	
	If lRet
		cDescTipo := ""
		SX5->(dbSetOrder(1))
		If SX5->(MsSeek(xFilial("SX5")+"DU"+cTipCar))
			cDescTipo := SX5->X5_DESCRI
		Else
			WmsMessage(STR0011,WMSA09003,,,,STR0012) // Não existe registro relacionado a este código. // Informe um código que exista no cadastro de tabelas genéricas (X5_TABELA = 'DU').
			lRet := .F.
		EndIf
	EndIf	
	oDescTipo:Refresh()
Return(lRet)

/*---------------------------------------------------------------------------
---WMA090COK
---Validacao dos Campos da GetDados
---Microsiga 04/01/2004
---cCampo, Character, (Campo)
---------------------------------------------------------------------------*/
Function WMA090COK(cCampo)
Local lRet     := .T.
Local nPosDesc := aScan(aHeader,{|x| AllTrim(x[2])=='DCC_DESEST'})

Default cCampo := ReadVar()
	If 'DCC_ESTFIS' $cCampo
		If !Empty(M->DCC_ESTFIS)
			M->DCC_DESEST      := Posicione('DC8', 1, xFilial('DC8')+M->DCC_ESTFIS, 'DC8_DESEST')
			aCols[n, nPosDesc] := Posicione('DC8', 1, xFilial('DC8')+M->DCC_ESTFIS, 'DC8_DESEST')
		EndIf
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
Private aRotina	:= {{OemToAnsi(STR0002), "AxPesqui",  0, 1, 0, .F.},; // Pesquisar
						{OemToAnsi(STR0003), "WMA090Mnt", 0, 2, 0, nil},; // Visualizar
						{OemToAnsi(STR0004), "WMA090Mnt", 0, 3, 0, nil},; // Incluir
						{OemToAnsi(STR0005), "WMA090Mnt", 0, 4, 0, nil},; // Alterar
						{OemToAnsi(STR0006), "WMA090Mnt", 0, 5, 0, nil}}  // Excluir

	// Ponto de entrada utilizado para inserir novas opcoes no array aRotina
	If ExistBlock("DLG100MNU")
		ExecBlock("DLG100MNU",.F.,.F.)
	EndIf
Return(aRotina)