#include "Protheus.ch"  
#include "WMSA120.ch"
#DEFINE MAXGETDAD 4096

#DEFINE WMSA12001 "WMSA12001"
#DEFINE WMSA12002 "WMSA12002"
#DEFINE WMSA12003 "WMSA12003"
#DEFINE WMSA12004 "WMSA12004"
#DEFINE WMSA12005 "WMSA12005"
#DEFINE WMSA12006 "WMSA12006"
#DEFINE WMSA12007 "WMSA12007"
#DEFINE WMSA12008 "WMSA12008"
#DEFINE WMSA12009 "WMSA12009"
#DEFINE WMSA12010 "WMSA12010"
#DEFINE WMSA12011 "WMSA12011"
#DEFINE WMSA12012 "WMSA12012"
#DEFINE WMSA12013 "WMSA12013"
#DEFINE WMSA12014 "WMSA12014"
#DEFINE WMSA12015 "WMSA12015"
#DEFINE WMSA12016 "WMSA12016"
#DEFINE WMSA12017 "WMSA12017"
#DEFINE WMSA12018 "WMSA12018"
#DEFINE WMSA12019 "WMSA12019"
#DEFINE WMSA12020 "WMSA12020"

//-----------------------------------------------------------------------------
/*/{Protheus.doc} WMSA120
Movimentacao de Veiculo

Pela tabela Movimento de Veiculo e possivel acompanhar o
posicionamento do veiculo no patio, estes dados serao
passados pela portaria e serao cadastrados no armazem.
Esta tabela e resultante do relacionamento das tabelas
Local e Tipo da Carga.
@author Alex Egydio
@since 05/12/2000
@version 2.0
/*/
//-----------------------------------------------------------------------------
Function WMSA120()
Local aCores := {}
Private aMemos     := {{'DCA_CODOBS','DCA_OBS'}}
Private cCadastro  := OemToAnsi(STR0001) // Movimentacao de Veiculo
Private aLibRej    := {}
Private lSendMailC := .F.
// Define Array contendo as Rotinas a executar do programa
// ----------- Elementos contidos por dimensao ------------
// 1. Nome a aparecer no cabecalho
// 2. Nome da Rotina associada
// 3. Usado pela rotina
// 4. Tipo de Transação a ser efetuada
//    1 - Pesquisa e Posiciona em um Banco de Dados
//    2 - Simplesmente Mostra os Campos
//    3 - Inclui registros no Bancos de Dados
//    4 - Altera o registro corrente
//    5 - Remove o registro corrente do Banco de Dados
//    6 - Alteracao sem inclusao de registro
Private aRotina := MenuDef()
	// mv_par01 // Envia e-mail na Conclusao da Movimentacao
	Pergunte('DLA120', .F.)
	lSendMailC := (MV_PAR01==1)
	
	Set Key VK_F12 TO F12_Pergunte()
	
	aAdd(aCores,{"DCA_STATUS=='1'","ENABLE"})
	aAdd(aCores,{"DCA_STATUS=='2'","DISABLE"})
	aAdd(aCores,{"DCA_STATUS=='3'","BR_PRETO"})
	
	// Endereca a funcao de BROWSE
	DCA->(DbSetOrder(1))
	mBrowse( 6,1,22,75,"DCA",,,,,,aCores)
	
	Set Key VK_F12 TO
	
	// Devolve os indices padroes do SIGA.
	RetIndex("DCA")
Return NIL
/*-----------------------------------------------------------------------------
---WMA120Manut
---Manutencao no Cadastro de Movimentacao de Veiculo
---Alex Egydio 23/09/1999
---cAlias, Character, (Alias do arquivo)
---nReg, Numerico, (Numero do registro)
---nOpcx, Numerico, (Opcao selecionada)
-----------------------------------------------------------------------------*/
Function WMA120Manut( cAlias, nReg, nOpcx )
Local aButtons   := {}
Local aButtonUsr := {}
Local nCntFor    := 0
Local nOpca      := 0
Local oDlgEsp
Local cCampo     := ""
Local aPosObj    := {}
Local aObjects   := {}
Local aSize      := {}
Local aInfo      := {}
Local nUsado     := 0
Local nPosEst    := 0
Local nPosLoc    := 0
Local nX         := 0
Local cUsado     := REPLICATE(Chr(128),14)+CHR(160)
Local l120Visual := .F.
Local l120Inclui := .F.
Local l120Altera := .F.
Local l120Deleta := .F.
Local l120Legend := .F.

Private aTela[0][0],aGets[0]
Private aCols    := {}
Private aHeader  := {}
Private aLegenda := {LoadBitmap(GetResources(),"BR_AMARELO"),;
						LoadBitmap(GetResources(),"ENABLE"),;
						LoadBitmap(GetResources(),"DISABLE"),;
						LoadBitmap(GetResources(),"BR_AZUL")}
	aLibRej := {}
	
	// Define a funcao utilizada ( Incl.,Alt.,Visual.,Exclu.)   
	If nOpcx == 2
		l120Visual  := .T.
	ElseIf nOpcx == 3
		l120Inclui	:= .T.
	ElseIf nOpcx == 4
		l120Altera	:= .T.
	ElseIf nOpcx == 5
		l120Deleta	:= .T.
	ElseIf nOpcx == 6
		l120Legend	:= .T.
	EndIf
	
	// Inclui botoes na EnchoiceBar                                             
	aAdd(aButtons, {'CARGA',{|| WMA120LibE()}, STR0011,STR0043}) // Liberacao / Rejeicao de Movimentacoes // Lib/Rej
	aAdd(aButtons, {'BMPVISUAL',{|| WMA120Leg("DCJ")}, STR0035}) // Legenda
	// Inclui botoes de usuario na EnchoiceBar                                  
	If ExistBlock('DL120BTN')
		aButtonUsr := ExecBlock('DL120BTN',.F.,.F.)
		If ValType(aButtonUsr) == 'A'
			For nX := 1 to Len(aButtonUsr)
				aAdd(aButtons,aClone(aButtonUsr[nX]))
			Next nX
		EndIf
	EndIf
	
	// Configura variaveis da Enchoice                                            
	dbSelectArea("SX3")
	dbSetOrder(1)
	dbSeek("DCA")
	While ( !Eof() .And. (SX3->X3_ARQUIVO == "DCA") )
		If	x3uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
			cCampo := SX3->X3_CAMPO
			If	( SX3->X3_CONTEXT == "V"  .Or. Inclui )
				M->&(cCampo) := CriaVar(SX3->X3_CAMPO)
			Else
				If SoftLock("DCA")
					M->&(cCampo) := DCA->(FieldGet(FieldPos(SX3->X3_CAMPO)))
				Endif
			EndIf
		EndIf
		dbSelectArea("SX3")
		dbSkip()
	EndDo
	
	// Montagem do AHEADER e ACOLS para GetDados   
	aAdd(aHeader,{"","LEGENDA","@BMP",0,0,,cUsado,,,"V"})
	// Sintaxe da FillGetDados(/*nOpcX*/,/*Alias*/,/*nOrdem*/,/*cSeek*/,/*bSeekWhile*/,/*uSeekFor*/,/*aNoFields*/,/*aYesFields*/,/*lOnlyYes*/,/*cQuery*/,/*bMontCols*/,/*lEmpty*/,/*aHeaderAux*/,/*aColsAux*/,/*bAfterCols*/) |
	FillGetDados(nOpcx,'DCJ',1,,,,,,,,{||MontCols()},,,,,,)
	
	aSize := MsAdvSize()
	AAdd( aObjects, { 100, 100, .T., .T. } )
	AAdd( aObjects, { 200, 200, .T., .T. } )
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
	aPosObj := MsObjSize( aInfo, aObjects,.T.)
	
	DEFINE MSDIALOG oDlgEsp TITLE cCadastro From aSize[7],0 To aSize[6],aSize[5] of oMainWnd PIXEL
	// Monta a Enchoice                                                           
	EnChoice( cAlias, nReg, nOpcx,,,,,aPosObj[1], , 3, , , , , ,.T. )
	
	oGetD := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,"WMA120LOk()","AllWaysTrue()",Nil,.T.,,1,Nil,MAXGETDAD,'WMA120C')
	
	ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{||nOpcA := 1,If(WMA120TdOk(),oDlgEsp:End(),nOpcA := 0)},{||nOpcA := 0,oDlgEsp:End()},,aButtons)
	
	If	nOpca == 1 .And. !l120Visual
		WMA120Grava(nOpcx,M->DCA_SEQMOV)
	ElseIf __lSX8
		RollBackSX8()
	EndIf
Return( nOpca )
/*---------------------------------------------------------------------------
---WMA120Grava
---
---Alex Egydio 19/12/2000
---------------------------------------------------------------------------*/
Function WMA120Grava(nOpcx,cSeqMov)
Local bCampo     := { |nCpo| Field(nCpo) }
Local nCntFor    := 0
Local nSequen    := 0
Local nPosSeq    := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCJ_SEQUEN"})
Local nLibRej    := ''
Local cNomeCampo := ""
Local nX         := 0
Local nCntfor2   := 0
Local lGravou    := .F.
	aCols := aSort(aCols,,,{|x,y| x[nPosSeq] < y[nPosSeq]})
	If nOpcx == 5 // Excluir
		// Exclui Movimentos do Veiculo                                                
		DCA->(DbSetOrder(1))
		While DCA->(DbSeek(xFilial("DCA") + M->DCA_SEQMOV ))
			RecLock("DCA",.F.)
			DCA->(DbDelete())
			MsUnLock()
		EndDo
		DCJ->(dbSetOrder(1))
		If DCJ->(dbSeek(xFilial("DCJ")+cSeqMov))
			While DCJ->(!Eof() .And. ( DCJ_FILIAL+DCJ_SEQMOV == xFilial("DCJ")+cSeqMov ))
				RecLock("DCJ",.F.)
				DCJ->(dbDelete())
				MsUnlock()
				DCJ->(dbSkip())
			Enddo
		Endif
	EndIf
	If	nOpcx == 3 .Or. nOpcx == 4		// Incluir ou Alterar
		Begin Transaction
			// Grava Movimento                                                             
			DCA->(DbSetOrder(1))
			If	DCA->(DbSeek(xFilial("DCA") + M->DCA_SEQMOV ))
				RecLock("DCA",.F.)
			Else
				RecLock("DCA",.T.)
			EndIf
			For nCntFor := 1 To FCount()
				cNomeCampo:= Alltrim(FieldName(nCntFor))
				If cNomeCampo == "DCA_FILIAL"
					FieldPut(nCntFor, xFilial("DCA"))
				ElseIf Ascan(aGets,{ |x| Alltrim(Subs(x,9,10)) == cNomeCampo } ) > 0
					FieldPut(nCntFor, M->&(EVAL(bCampo,nCntFor)))
				EndIf
			Next
			MsUnLock()
			DCJ->(dbSetOrder(1))
			If DCJ->(dbSeek(xFilial("DCJ")+cSeqMov))
				While DCJ->(!Eof()) .And. ( DCJ->DCJ_FILIAL+DCJ->DCJ_SEQMOV == xFilial("DCJ")+cSeqMov )
					RecLock("DCJ",.F.)
					dbDelete()
					MsUnlock()
					DCJ->(dbSkip())
				Enddo
			Endif
			For nCntFor := 1 to Len(aCols)
				If !aCols[nCntFor][Len(aHeader)+1]
					nSequen += 5
					RecLock("DCJ",.T.)
					For nCntFor2 := 1 To Len(aHeader)
						If ( aHeader[nCntFor2][10] != "V" )
							DCJ->(FieldPut(FieldPos(aHeader[nCntFor2][2]),aCols[nCntFor][nCntFor2]))
						EndIf
					Next nCntFor2
					DCJ->DCJ_FILIAL := xFilial("DCJ")
					DCJ->DCJ_SEQMOV := cSeqMov
					DCJ->DCJ_SEQUEN := GDFieldGet('DCJ_SEQUEN', nCntFor) // StrZero(nSequen,6)
	
					// Grava os Codigo da Observacao  
					nLibRej := aScan(aLibRej, {|x| x[1]==DCJ->DCJ_SEQUEN})
					If nLibRej > 0
						DCJ->DCJ_CODOBS := aLibRej[nLibRej, 3]
					EndIf
	
					MsUnlock()
	
					// Grava a Observacao da Rejeicao  
					If nLibRej > 0 .And. !Empty(aLibRej[nLibRej, 4])
						MSMM(DCJ->DCJ_CODOBS, TamSx3('DCJ_OBS')[1],, aLibRej[nLibRej, 4], 1,,, 'DCJ', 'DCJ_CODOBS')
					EndIf
				Endif
			Next nCntFor
	
			// Envia o e-mail de Notificacao  
			For nX := 1 to Len(aLibRej)
				If aLibRej[nX, 5]
					MsgRun(STR0050, STR0051, {|| CursorWait(), SendMail(cSeqMov, aLibRej), CursorArrow()}) //"Enviando e-Mails"##"Aguarde..."
					Exit
				EndIf
			Next nX
			lGravou := .T.
	
			If __lSX8
				ConfirmSX8()
			EndIf
	
			EvalTrigger()
		End Transaction
	EndIf
	// Ponto de Entrada apos a gravacao
	If lGravou
		If ExistBlock( "DL120GRV" )
			ExecBlock( "DL120GRV", .F., .F., { nOpcao } )
		EndIf
	EndIf
Return NIL

/*---------------------------------------------------------------------------
---WMA120Loc
---Preenche dados de acordo com o tipo de carga/local escolhido no cabecalho
---Henry Fila 29/05/2001
---------------------------------------------------------------------------*/
Function WMA120Loc()
Local lRet       := .T.
Local nPosLeg    := Ascan(aHeader,{|x| Alltrim(x[2]) == "LEGENDA"   })
Local nPosSeq    := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCJ_SEQUEN"})
Local nPosEst    := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCJ_ESTFIS"})
Local nPosDesEst := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCJ_DESEST"})
Local nPosLocal  := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCJ_CODLOC"})
Local nPosHrIni  := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCJ_HRINI" })
Local nPosHrFim  := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCJ_HRFIM" })
Local nPosDtIni  := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCJ_DATINI"})
Local nPosDtFim  := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCJ_DATFIM"})
Local nPosPeso   := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCJ_PESO"  })
Local nPosStCarg := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCJ_STCARG"})
Local nLenaCols  := Len(aCols)
Local nLenaHeader:= Len(aHeader)
	DCC->(dbSetorder(1))
	If DCC->(MsSeek(xFilial("DCC")+M->DCA_TIPCAR))	
		nPosaCols := 0	
		While DCC->(!Eof()).And.( DCC->DCC_FILIAL+DCC->DCC_TIPCAR == xFilial("DCC")+M->DCA_TIPCAR )
			nPosaCols++	
			If nPosaCols > nLenaCols
				Aadd(aCols,Array(nLenaHeader+1))
			Endif
	
			aCols[nPosaCols][nPosLeg]    := aLegenda[1]
			aCols[nPosaCols][nPosSeq]    := DCC->DCC_SEQUEN
			aCols[nPosaCols][nPosEst]    := DCC->DCC_ESTFIS
			aCols[nPosaCols][nPosDesEst] := Posicione("DC8",1,xFilial("DC8")+DCC->DCC_ESTFIS,"DC8_DESEST")
			aCols[nPosaCols][nPosLocal]  := CriaVar("DCJ_CODLOC",.T.)
			aCols[nPosaCols][nPosHrIni]  := CriaVar("DCJ_HRINI",.T.)
			aCols[nPosaCols][nPosHrFim]  := CriaVar("DCJ_HRFIM",.T.)
			aCols[nPosaCols][nPosDtIni]  := CriaVar("DCJ_DATINI",.T.)
			aCols[nPosaCols][nPosDtFim]  := CriaVar("DCJ_DATFIM",.T.)
			aCols[nPosaCols][nPosPeso]   := CriaVar("DCJ_PESO",.T.)
			aCols[nPosaCols][nPosStCarg] := InitPad(GetSx3Cache("DCJ_STCARG","X3_RELACAO"))
			aCols[nPosaCols][nLenaHeader+1] := .F.
			DCC->(dbSkip())	
		Enddo
	Endif	
	SYSREFRESH()
Return(lRet)

/*-----------------------------------------------------------------------------
---WMA120Seq
---Inicializador Padrao do N£mero da sequencia
---Henry Fila 21/05/2001
-----------------------------------------------------------------------------*/
Function WMA120Seq()
Local nNumSeq := 0
Local nPosSeq := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCJ_SEQUEN"})
Local nY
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
---WMA120LOk
---Validação de Linha da GetDados
---Henry Fila 28/05/2001
-----------------------------------------------------------------------------*/
Function WMA120LOk()

Local lRet      := .T.
Local nPosSeq   := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCJ_SEQUEN"})
Local nPosEstru := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCJ_ESTFIS"})
Local cSequencia:= ""
Local cEstFis   := ""
Local aArea     := GetArea()
Local nY	
	If !aCols[n][Len(aCols[n])]
	
		cSequencia := aCols[n][nPosSeq]
		cEstFis    := aCols[n][nPosEstru]
	
		// Verifica se existe estrura fisica cadastrada 
		If Empty(cEstFis)
			WmsMessage(STR0044,WMSA12014,5/*MSG_HELP*/) // Estrutura física em branco.
			lRet := .F.
		EndIf	
		If lRet
			nMaxArray := Len(aCols)
			For Ny := 1 to nMaxArray
				If Ny != n .And. !aCols[Ny][Len(aCols[Ny])]
					If aCols[Ny][nPosSeq] == cSequencia
						WmsMessage(STR0045,WMSA12017,,,,STR0046) // Já existe uma sequência igual cadastrada. // Informe uma sequência maior ou menor.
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
---WMA120TdOk
---Validacao da Confirmacao de Gravacao da Get Dados
---Fernando Joly 07/08/2001
-----------------------------------------------------------------------------*/
Function WMA120TdOk()

Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local nX         := 0
Local nPosEstru  := Ascan(aHeader,{|x| Alltrim(x[2]) == 'DCJ_ESTFIS'})
	If INCLUI
		DCA->(dbSetOrder(1))
		If DCA->(dbSeek(xFilial('DCA')+M->DCA_SEQMOV, .F.))
			WmsMessage(STR0047,WMSA12018,5/*MSG_HELP*/) // Código sequêncial que identifica o veículo.
			lRet := .F.
		EndIf
	EndIf
	
	If lRet .And. Empty(M->DCA_PLACA)
		WmsMessage(STR0048,WMSA12019,5/*MSG_HELP*/) // Placa para identificação do veículo.
		lRet := .F.
	EndIf

	If lRet .And. Empty(M->DCA_TIPCAR)
		WmsMessage(STR0049,WMSA12020,5/*MSG_HELP*/) // Tipo de carga transportada pelo veículo.
		lRet := .F.
	EndIf
	
	If lRet
		For nX := 1 to Len(aCols)
			If !aCols[nX][Len(aCols[nX])]
				// Verifica se existe estrura fisica cadastrada 
				If Empty(aCols[nX,nPosEstru])
					WmsMessage(STR0044,WMSA12015,5/*MSG_HELP*/) // Estrutura física em branco.
					lRet := .F.
					Exit
				Endif
			EndIf
		Next nX
	EndIf
	RestArea(aAreaAnt)
Return(lRet)

/*---------------------------------------------------------------------------
---WMA120LibE
---Processa a Liberacao da Entrada do Veiculo
---Microsiga 22/08/2003
---------------------------------------------------------------------------*/
Static Function WMA120LibE()

Local aAreaAnt   := GetArea()
Local aAreaDCJ   := {}
Local cSeqMov    := M->DCA_SEQMOV
Local cSTCarga   := ''
Local cMotivo    := ''
Local lSendMail  := .T.
Local lContinua  := .T.
Local nPosLibRej := 0
Local nPosLegend := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == 'LEGENDA'})
Local nPosSeq    := aScan(aHeader,{|x| Upper(AllTrim(x[2])) == 'DCJ_SEQUEN'})
Local nPosEst    := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == 'DCJ_ESTFIS'})
Local nPosLoc    := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == 'DCJ_CODLOC'})
Local nPosSTCarg := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == 'DCJ_STCARG'})
	If aCols[n,len(aCols[n])]
		lContinua := .F. // Despreza linhas deletadas
	EndIf
	
	If lContinua
		If nPosSeq == 0 .Or. Empty(aCols[n, nPosSeq]) // Verifica se o campo de Sequencia existe e estah preenchido
			WmsMessage(STR0044,WMSA12016,5/*MSG_HELP*/) // Estrutura física em branco.
			lContinua := .F.
		Endif
	EndIf
	
	If lContinua
		If nPosEst == 0 .Or. Empty(aCols[n, nPosEst]) // Verifica se o campo de Estrutura Fisica existe e estah preenchido
			WmsMessage(WmsFmtMsg(STR0007,{{"[VAR01]",RetTitle('DCJ_ESTFIS')},{"[VAR02]",aCols[n,nPosSeq]}}),WMSA12001) // O campo [VAR01] não está preenchido para a sequência [VAR02].
			lContinua := .F.
		Endif
	EndIf
	
	If lContinua
		If nPosLoc == 0 .Or. Empty(aCols[n, nPosLoc]) // Verifica se o campo de Local Externo existe e estah preenchido
			WmsMessage(WmsFmtMsg(STR0007,{{"[VAR01]",RetTitle('DCJ_CODLOC')},{"[VAR02]",aCols[n,nPosSeq]}}),WMSA12002) // O campo [VAR01] não está preenchido para a sequência [VAR02].
			lContinua := .F.
		Endif
	EndIf
	
	If lContinua
		cSTCarga := aCols[n, nPosSTCarg]
		cMotivo  := If((nPosLibRej:=aScan(aLibRej, {|x| x[1]==aCols[n, nPosSeq]}))>0,	aLibRej[nPosLibRej, 4], '')
	
		WMGetDados(cSeqMov, aCols[n, nPosSeq], @cSTCarga, @cMotivo, @lSendMail)
	
		If !(cSTCarga==aCols[n, nPosSTCarg])
			If nPosLibRej > 0
				aLibRej[nPosLibRej, 2] := cSTCarga
				aLibRej[nPosLibRej, 4] := cMotivo
				aLibRej[nPosLibRej, 5] := lSendMail
			Else
				aAdd(aLibRej, {aCols[n, nPosSeq], cSTCarga, '', cMotivo, lSendMail})
			EndIf
			aCols[n, nPosLegend] := aLegenda[Val(cSTCarga)]
			aCols[n, nPosSTCarg] := cSTCarga
		EndIf
	EndIf
Return Nil

/*---------------------------------------------------------------------------
---WMGetDados
---
---Microsiga 09/08/2003
---------------------------------------------------------------------------*/
Static Function WMGetDados(cSeqDCA, cSeqDCJ, cSTCarga, cMotivo, lSendMail)

Local cSeqMov    := ''
Local cEstFis    := ''
Local cLocExt    := ''
Local cPeso      := ''
Local cHorEnt    := ''
Local cDatEnt    := ''
Local cHorSai    := ''
Local cDatSai    := ''
Local cAviso     := ''
Local lVisual    := .F.
Local nLibRej    := 1
Local nPosEst    := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == 'DCJ_ESTFIS'})
Local nPosLoc    := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == 'DCJ_CODLOC'})
Local nPosPeso   := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == 'DCJ_PESO'  })
Local nPosHorEnt := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == 'DCJ_HRINI' })
Local nPosDatEnt := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == 'DCJ_DATINI'})
Local nPosHorSai := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == 'DCJ_HRFIM' })
Local nPosDatSai := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == 'DCJ_DATFIM'})

// Define Variaveis Locais do tipo Objeto utilizados na Dialog  
Local oDlgLibRej
Local oSay1
Local oSay2
Local oSay3
Local oSay4
Local oSay5
Local oSay6
Local oSay7
Local oSay8
Local oSay9
Local oGet1
Local oGet2
Local oGet3
Local oGet4
Local oGet5
Local oGet6
Local oGet7
Local oGet8
Local oChk1
Local oGrp1
Local oMemo1
Local oFont1     := TFont():New('Courier New',, -11, .T.)
Local oSBtn1
Local oSBtn2
Local oRadio1

Default cSeqDCA    := ''
Default cSeqDCJ    := ''
Default cSTCarga   := '0' // Se diferente de 1, soh vizualiza
Default cMotivo    := ''
	// Inicializa variaveis informativas  
	cSeqMov := PadR(cSeqDCA + ' - ' + cSeqDCJ, 15)
	cEstFis := PadR(aCols[n, nPosEst] + ' - ' + Posicione('DC8', 1, xFilial('DC8')+aCols[n, nPosEst], 'DC8_DESEST'), 27)
	cLocExt := PadR(aCols[n, nPosLoc] + ' - ' + Posicione('DC9', 1, xFilial('DC9')+aCols[n, nPosLoc], 'DC9_DESLOC'), 27)
	cPeso   := Padr(Transform(aCols[n, nPosPeso], '@E 999999999.99'), 12)
	cHorEnt := Padr(Transform(aCols[n, nPosHorEnt], '99:99'), 5)
	cDatEnt := Padr(DtoC(aCols[n, nPosDatEnt]), 8)
	cHorSai := Padr(Transform(aCols[n, nPosHorSai], '99:99'), 5)
	cDatSai := PadR(DtoC(aCols[n, nPosDatSai]), 8)
	
	lVisual := !(cSTCarga=='1')
	If lVisual
		cAviso  := ''
		If cSTCarga == '2' // Carga jah Liberada
			cAviso  := STR0008 // Esta movimentação de veículo já foi liberada.
		ElseIf cSTCarga == '3' // Carga jah Rejeitada
			nLibRej := 2
			cAviso  := STR0009 // Esta movimentação de veículo já foi rejeitada.
		ElseIf cSTCarga == '4' // Carga jah Concluida
			nLibRej := If(!Empty(cMotivo),2,1)
			cAviso  := STR0010 // Esta movimentação de veículo já foi concluída.
		EndIf
		If !Empty(cAviso)
			WmsMessage(cAviso,WMSA12003)
		EndIf
	EndIf
	
	// >> Inicio da Dialog <<  
	// Dialog  
	oDlgLibRej            := MSDIALOG():Create()
	oDlgLibRej:cName      := 'oDlgLibRej'
	oDlgLibRej:cCaption   := STR0011 // Liberacao / Rejeicao de Movimentacoes
	oDlgLibRej:nLeft      := 400
	oDlgLibRej:nTop       := 400
	oDlgLibRej:nWidth     := 417
	oDlgLibRej:nHeight    := 540
	oDlgLibRej:lShowHint  := .T.
	oDlgLibRej:lCentered  := .T.
	
	// Moldura  
	oGrp1                 := TGROUP():Create(oDlgLibRej)
	oGrp1:cName           := 'oGrp1'
	oGrp1:nLeft           := 10
	oGrp1:nTop            := 13
	oGrp1:nWidth          := 391
	oGrp1:nHeight         := 465
	oGrp1:lShowHint       := .F.
	oGrp1:lReadOnly       := .F.
	oGrp1:Align           := 0
	oGrp1:lVisibleControl := .T.
	
	// Sequencia da Movimentacao  
	oSay1                 := TSAY():Create(oDlgLibRej)
	oSay1:cName           := 'oSay1'
	oSay1:cCaption        := STR0012 // Sequencia da Movimentacao
	oSay1:nLeft           := 20
	oSay1:nTop            := 30
	oSay1:nWidth          := 145
	oSay1:nHeight         := 17
	oSay1:lShowHint       := .F.
	oSay1:lReadOnly       := .F.
	oSay1:Align           := 0
	oSay1:lVisibleControl := .T.
	oSay1:lWordWrap       := .F.
	oSay1:lTransparent    := .T.
	
	oGet1                 := TGET():Create(oDlgLibRej)
	oGet1:cName           := 'oGet1'
	oGet1:nLeft           := 161
	oGet1:nTop            := 30
	oGet1:nWidth          := 92
	oGet1:nHeight         := 21
	oGet1:lShowHint       := .F.
	oGet1:lReadOnly       := .F.
	oGet1:Align           := 0
	oGet1:cVariable       := 'cSeqMov'
	oGet1:bSetGet         := {|u| If(PCount()>0,cSeqMov:=u,cSeqMov) }
	oGet1:lVisibleControl := .T.
	oGet1:lPassword       := .F.
	oGet1:lHasButton      := .F.
	oGet1:bWhen           := {|| .F. }
	
	// Estrutura Fisica  
	oSay2                 := TSAY():Create(oDlgLibRej)
	oSay2:cName           := 'oSay2'
	oSay2:cCaption        := STR0013 // Estrutura Fisica
	oSay2:nLeft           := 20
	oSay2:nTop            := 65
	oSay2:nWidth          := 145
	oSay2:nHeight         := 17
	oSay2:lShowHint       := .F.
	oSay2:lReadOnly       := .F.
	oSay2:Align           := 0
	oSay2:lVisibleControl := .T.
	oSay2:lWordWrap       := .F.
	oSay2:lTransparent    := .T.
	
	oGet2                 := TGET():Create(oDlgLibRej)
	oGet2:cName           := 'oGet2'
	oGet2:nLeft           := 161
	oGet2:nTop            := 65
	oGet2:nWidth          := 220
	oGet2:nHeight         := 21
	oGet2:lShowHint       := .F.
	oGet2:lReadOnly       := .F.
	oGet2:Align           := 0
	oGet2:cVariable       := 'cEstFis'
	oGet2:bSetGet         := {|u| If(PCount()>0,cEstFis:=u,cEstFis) }
	oGet2:lVisibleControl := .T.
	oGet2:lPassword       := .F.
	oGet2:lHasButton      := .F.
	oGet2:bWhen           := {|| .F. }
	
	// Local Externo  
	oSay3                 := TSAY():Create(oDlgLibRej)
	oSay3:cName           := 'oSay3'
	oSay3:cCaption        := STR0014 // Local Externo
	oSay3:nLeft           := 20
	oSay3:nTop            := 100
	oSay3:nWidth          := 145
	oSay3:nHeight         := 17
	oSay3:lShowHint       := .F.
	oSay3:lReadOnly       := .F.
	oSay3:Align           := 0
	oSay3:lVisibleControl := .T.
	oSay3:lWordWrap       := .F.
	oSay3:lTransparent    := .T.
	
	oGet3                 := TGET():Create(oDlgLibRej)
	oGet3:cName           := 'oGet3'
	oGet3:nLeft           := 161
	oGet3:nTop            := 100
	oGet3:nWidth          := 220
	oGet3:nHeight         := 21
	oGet3:lShowHint       := .F.
	oGet3:lReadOnly       := .F.
	oGet3:Align           := 0
	oGet3:cVariable       := 'cLocExt'
	oGet3:bSetGet         := {|u| If(PCount()>0,cLocExt:=u,cLocExt) }
	oGet3:lVisibleControl := .T.
	oGet3:lPassword       := .F.
	oGet3:lHasButton      := .F.
	oGet3:bWhen           := {|| .F. }
	
	// Horario da Entrada  
	oSay4                 := TSAY():Create(oDlgLibRej)
	oSay4:cName           := 'oSay4'
	oSay4:cCaption        := STR0015 // Horario da Entrada
	oSay4:nLeft           := 20
	oSay4:nTop            := 170
	oSay4:nWidth          := 145
	oSay4:nHeight         := 17
	oSay4:lShowHint       := .F.
	oSay4:lReadOnly       := .F.
	oSay4:Align           := 0
	oSay4:lVisibleControl := .T.
	oSay4:lWordWrap       := .F.
	oSay4:lTransparent    := .T.
	
	oGet4                 := TGET():Create(oDlgLibRej)
	oGet4:cName           := 'oGet4'
	oGet4:nLeft           := 161
	oGet4:nTop            := 170
	oGet4:nWidth          := 40
	oGet4:nHeight         := 21
	oGet4:lShowHint       := .F.
	oGet4:lReadOnly       := .F.
	oGet4:Align           := 0
	oGet4:cVariable       := 'cHorEnt'
	oGet4:bSetGet         := {|u| If(PCount()>0,cHorEnt:=u,cHorEnt) }
	oGet4:lVisibleControl := .T.
	oGet4:lPassword       := .F.
	oGet4:lHasButton      := .F.
	oGet4:bWhen           := {|| .F. }
	
	// Data da Entrada  
	oSay5                 := TSAY():Create(oDlgLibRej)
	oSay5:cName           := 'oSay5'
	oSay5:cCaption        := STR0016 // Data da Entrada
	oSay5:nLeft           := 230
	oSay5:nTop            := 170
	oSay5:nWidth          := 90
	oSay5:nHeight         := 17
	oSay5:lShowHint       := .F.
	oSay5:lReadOnly       := .F.
	oSay5:Align           := 0
	oSay5:lVisibleControl := .T.
	oSay5:lWordWrap       := .F.
	oSay5:lTransparent    := .T.
	
	oGet5                 := TGET():Create(oDlgLibRej)
	oGet5:cName           := 'oGet5'
	oGet5:nLeft           := 310
	oGet5:nTop            := 170
	oGet5:nWidth          := 70
	oGet5:nHeight         := 21
	oGet5:lShowHint       := .F.
	oGet5:lReadOnly       := .F.
	oGet5:Align           := 0
	oGet5:cVariable       := 'cDatEnt'
	oGet5:bSetGet         := {|u| If(PCount()>0,cDatEnt:=u,cDatEnt) }
	oGet5:lVisibleControl := .T.
	oGet5:lPassword       := .F.
	oGet5:lHasButton      := .F.
	oGet5:bWhen           := {|| .F. }
	
	// Horario da Saida  
	oSay6                 := TSAY():Create(oDlgLibRej)
	oSay6:cName           := 'oSay6'
	oSay6:cCaption        := STR0017 // Horario da Saida
	oSay6:nLeft           := 20
	oSay6:nTop            := 205
	oSay6:nWidth          := 145
	oSay6:nHeight         := 17
	oSay6:lShowHint       := .F.
	oSay6:lReadOnly       := .F.
	oSay6:Align           := 0
	oSay6:lVisibleControl := .T.
	oSay6:lWordWrap       := .F.
	oSay6:lTransparent    := .T.
	
	oGet6                 := TGET():Create(oDlgLibRej)
	oGet6:cName           := 'oGet6'
	oGet6:nLeft           := 161
	oGet6:nTop            := 205
	oGet6:nWidth          := 40
	oGet6:nHeight         := 21
	oGet6:lShowHint       := .F.
	oGet6:lReadOnly       := .F.
	oGet6:Align           := 0
	oGet6:cVariable       := 'cHorSai'
	oGet6:bSetGet         := {|u| If(PCount()>0,cHorSai:=u,cHorSai) }
	oGet6:lVisibleControl := .T.
	oGet6:lPassword       := .F.
	oGet6:lHasButton      := .F.
	oGet6:bWhen           := {|| .F. }
	
	// Data da Saida  
	oSay7                 := TSAY():Create(oDlgLibRej)
	oSay7:cName           := 'oSay7'
	oSay7:cCaption        := STR0018 // Data da Saida
	oSay7:nLeft           := 230
	oSay7:nTop            := 205
	oSay7:nWidth          := 90
	oSay7:nHeight         := 17
	oSay7:lShowHint       := .F.
	oSay7:lReadOnly       := .F.
	oSay7:Align           := 0
	oSay7:lVisibleControl := .T.
	oSay7:lWordWrap       := .F.
	oSay7:lTransparent    := .T.
	
	oGet7                 := TGET():Create(oDlgLibRej)
	oGet7:cName           := 'oGet7'
	oGet7:nLeft           := 310
	oGet7:nTop            := 205
	oGet7:nWidth          := 70
	oGet7:nHeight         := 21
	oGet7:lShowHint       := .F.
	oGet7:lReadOnly       := .F.
	oGet7:Align           := 0
	oGet7:cVariable       := 'cDatSai'
	oGet7:bSetGet         := {|u| If(PCount()>0,cDatSai:=u,cDatSai) }
	oGet7:lVisibleControl := .T.
	oGet7:lPassword       := .F.
	oGet7:lHasButton      := .F.
	oGet7:bWhen           := {|| .F. }
	
	// Peso  
	oSay8                 := TSAY():Create(oDlgLibRej)
	oSay8:cName           := 'oSay8'
	oSay8:cCaption        := STR0019 // Peso
	oSay8:nLeft           := 20
	oSay8:nTop            := 135
	oSay8:nWidth          := 145
	oSay8:nHeight         := 17
	oSay8:lShowHint       := .F.
	oSay8:lReadOnly       := .F.
	oSay8:Align           := 0
	oSay8:lVisibleControl := .T.
	oSay8:lWordWrap       := .F.
	oSay8:lTransparent    := .T.
	
	oGet8                 := TGET():Create(oDlgLibRej)
	oGet8:cName           := 'oGet8'
	oGet8:nLeft           := 161
	oGet8:nTop            := 135
	oGet8:nWidth          := 80
	oGet8:nHeight         := 21
	oGet8:lShowHint       := .F.
	oGet8:lReadOnly       := .F.
	oGet8:Align           := 0
	oGet8:cVariable       := 'cPeso'
	oGet8:bSetGet         := {|u| If(PCount()>0,cPeso:=u,cPeso) }
	oGet8:lVisibleControl := .T.
	oGet8:lPassword       := .F.
	oGet8:lHasButton      := .F.
	oGet8:bWhen           := {|| .F. }
	
	// Radio Libera/Rejeita  
	//-----------------------------------
	//  oRadMenu (TRadMenu():New( ... )
	//  01 = <nRow>
	//  02 = <nCol>
	//  03 = {<cItems>}
	//  04 = [bSETGET(<nVar>)]
	//  05 = <oWnd>
	//  06 = [{<nHelpId>}]
	//  07 = <{uChange}>
	//  08 = <nClrFore>
	//  09 = <nClrBack>
	//  10 = <cMsg>
	//  11 = <.update.>
	//  12 = <{uWhen}>
	//  13 = <nWidth>
	//  14 = <nHeight>
	//  15 = <{uValid}>
	//  16 = <.lDesign.>
	//  17 = <.lLook3d.>
	//  18 = <.lPixel.>
	oRadio1 := TRadMenu():New(117, ;
	09, ;
	{STR0020, STR0021}, ; // Libera Movimentacao // Rejeita Movimentacao
	{|u| If(PCount()>0,nLibRej:=u,nLibRej) }, ;
	oDlgLibRej, ;
	, ;
	{|| WMChgRadio(nLibRej, oMemo1, oRadio1)}, ;
	, ;
	, ;
	, ;
	, ;
	{|| !lVisual}, ;
	75, ;
	18, ;
	{|| WMVldRadio(nLibRej, @cMotivo, oMemo1)}, ;
	.T., ;
	.T., ;
	.T.)
	oRadio1:cVariable     := 'nLibRej'
	oRadio1:bWhen         := {|| !lVisual}
	oRadio1:bValid        := {|| WMVldRadio(nLibRej, @cMotivo, oMemo1)}
	
	// Motivo da Rejeicao  
	oSay9                 := TSAY():Create(oDlgLibRej)
	oSay9:cName           := 'oSay9'
	oSay9:cCaption        := STR0022 // Motivo da Rejeicao
	oSay9:nLeft           := 20
	oSay9:nTop            := 318
	oSay9:nWidth          := 145
	oSay9:nHeight         := 17
	oSay9:lShowHint       := .F.
	oSay9:lReadOnly       := .F.
	oSay9:Align           := 0
	oSay9:lVisibleControl := .T.
	oSay9:lWordWrap       := .F.
	oSay9:lTransparent    := .T.
	
	oMemo1                 := tMultiget():New(,,{|u|if(Pcount()>0,cMotivo:=u,cMotivo)},oDlgLibRej,,50,oFont1,,,,,.F.)
	oMemo1:cVariable       := 'cMotivo'
	oMemo1:nLeft           := 20
	oMemo1:nTop            := 340
	oMemo1:nWidth          := 370
	oMemo1:nHeight         := 125
	oMemo1:lWordWrap       := .T.
	oMemo1:EnableHScroll( .F. )
	oMemo1:EnableVScroll( .F. )
	oMemo1:bWhen           := {|| If(!lVisual, nLibRej==2, .F.) }
	
	// Check Envia e-mail  
	oChk1                 := TCHECKBOX():Create(oDlgLibRej)
	oChk1:cName           := 'oChk1'
	oChk1:cCaption        := STR0023 // Envia Notificacao via e-mail
	oChk1:nLeft           := 11
	oChk1:nTop            := 484
	oChk1:nWidth          := 160
	oChk1:nHeight         := 17
	oChk1:lShowHint       := .T.
	oChk1:lReadOnly       := .F.
	oChk1:cVariable       := 'lSendMail'
	oChk1:bSetGet         := {|u| If(PCount()>0,lSendMail:=u,lSendMail) }
	oChk1:Align           := 0
	oChk1:lVisibleControl := .T.
	oChk1:bWhen           := {|| !lVisual}
	
	// Botao OK  
	oSBtn1                := SBUTTON():Create(oDlgLibRej)
	oSBtn1:cName          := 'oSBtn1'
	oSBtn1:nLeft          := 277
	oSBtn1:nTop           := 481
	oSBtn1:nWidth         := 65
	oSBtn1:nHeight        := 25
	oSBtn1:lShowHint      := .T.
	oSBtn1:lReadOnly      := .F.
	oSBtn1:Align          := 0
	oSBtn1:nType          := 1
	oSBtn1:bValid         := {|| WMVlLibRej(1, lVisual, nLibRej, cMotivo, oDlgLibRej, oMemo1) }
	oSBtn1:bAction        := {|| oDlgLibRej:End() }
	oSBtn1:bWhen          := {|| !lVisual}
	
	// Botao Cancela  
	oSBtn2                := SBUTTON():Create(oDlgLibRej)
	oSBtn2:cName          := 'oSBtn2'
	oSBtn2:nLeft          := 348
	oSBtn2:nTop           := 481
	oSBtn2:nWidth         := 65
	oSBtn2:nHeight        := 25
	oSBtn2:lShowHint      := .T.
	oSBtn2:lReadOnly      := .F.
	oSBtn2:Align          := 0
	oSBtn2:nType          := 2
	oSBtn2:bValid         := {|| WMVlLibRej(2, lVisual, nLibRej, cMotivo, oDlgLibRej) }
	oSBtn2:bAction        := {|| oDlgLibRej:End() }
	
	oDlgLibRej:Activate()
	// >> Final da Dialog <<  
	If !lVisual
		cSTCarga  := AllTrim(Str(nLibRej+1)) // (1+1=2)->Carga Liberada ou (2+1=3)->Carga Rejeitada
		cMotivo   := PadR(AllTrim(cMotivo), 50)
		lSendMail := lSendMail
	EndIf
Return Nil

/*---------------------------------------------------------------------------
---WMChgRadio
---
---Microsiga 09/09/2003
---------------------------------------------------------------------------*/
Static Function WMChgRadio(nLibRej, oMemo1, oRadio1)

oMemo1:SetFocus()
If nLibRej == 1
	oRadio1:SetFocus()
EndIf

Return Nil

/*---------------------------------------------------------------------------
---WMVldRadio
---
---Microsiga 09/09/2003
---------------------------------------------------------------------------*/
Static Function WMVldRadio(nLibRej, cMotivo, oMemo1)
Local lRet := .T.
	If nLibRej == 1 .And. !Empty(cMotivo)
		
		lRet := (WmsMessage(STR0024,WMSA12004,10/*Aviso*/) == 1) // Se a opção de liberação for escolhida o 'Motivo de Rejeição' digitado será apagado. Continua?
	EndIf
	
	If lRet
		cMotivo := ''
		oMemo1:SetFocus()
	EndIf
Return lRet

/*---------------------------------------------------------------------------
---WMVlLibRej
---
---Microsiga 09/09/200
---------------------------------------------------------------------------*/
Static Function WMVlLibRej(nType, lVisual, nLibRej, cMotivo, oDlgLibRej, oMemo1)
Local lRet       := .T.
	If nType == 1 // Ok
		If nLibRej == 2 // Rejeicao
			If Empty(cMotivo)
				WmsMessage(STR0028,WMSA12005) // Informe o Motivo da Rejeicao.
				lRet      := .F.
			EndIf
			If lRet .And. Len(AllTrim(cMotivo)) > 50
				If WmsMessage(STR0026,WMSA12006,10/*Aviso*/,,{STR0027,STR0028}) == 1 // O Motivo da Rejeicao nao pode exceder 50 caracteres. // Redijita // Trunca
					oMemo1:SetFocus()
					lRet := .F.
				EndIf
			EndIf
			If lRet
				If WmsMessage(STR0029,WMSA12007,10/*Aviso*/) == 2 // Confirma a Rejeicao?
					lRet := .F.
				EndIf
			EndIf
		Else // Liberacao
			If WmsMessage(STR0030,WMSA12008,10/*Aviso*/) == 2 // Confirma a Liberacao?
				lRet := .F.
			EndIf
		EndIf
	Else // Cancela
		If !Visual
			If !Empty(cMotivo)
				If WmsMessage(STR0031,WMSA12009,10/*Aviso*/) == 2 // Confirma o Abandono desta Rotina?
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
Return lRet
/*---------------------------------------------------------------------------
---SendMail
---
---Microsiga 22/09/2003
---------------------------------------------------------------------------*/
Static Function SendMail(cSeqMov, aLibRej)
Local aAreaAnt   := GetArea()
Local aAreaDCA   := DCA->(GetArea())
Local aAreaDCJ   := DCJ->(GetArea())
Local aDados     := {}
Local nX         := 0

	For nX := 1 to Len(aLibRej)
		If aLibRej[nX, 5]
			If DCA->(MsSeek(xFilial('DCA')+cSeqMov, .F.)) .And. DCJ->(MsSeek(xFilial('DCJ')+cSeqMov+aLibRej[nX, 1], .F.))
				aDados   := {}
				aAdd(aDados, Alltrim(CUSERNAME))    // 01 - Usuario
				aAdd(aDados, SubStr(cNumEmp,1,2))   // 02 - Empresa
				aAdd(aDados, SubStr(cNumEmp,3,2))   // 03 - Filial
				aAdd(aDados, DCA->DCA_SEQMOV + ' - ' + DCJ->DCJ_SEQUEN) // 04 - Sequencia
				aAdd(aDados, AllTrim(DCA->DCA_PLACA))  // 05 - Placa
				aAdd(aDados, AllTrim(DCA->DCA_INDVEI)) // 06 - Ident. Veiculo
				aAdd(aDados, AllTrim(DCA->DCA_MOTORI)) // 07 - Ident. Motorista
				aAdd(aDados, AllTrim(DCA->DCA_RGMOTO)) // 08 - Documento Motorista
				aAdd(aDados, PadR(Transform(DCA->DCA_TARAVEI, '@E 999999999.99'), 12)) // 09 - Tara do Veiculo
				aAdd(aDados, AllTrim(DCA->DCA_TIPCAR + ' - ' + 	Tabela('L0', DCA->DCA_TIPCAR, .F.))) // 10 - Tipo de Carga
				aAdd(aDados, PadR(DCJ->DCJ_ESTFIS + ' - ' + Posicione('DC8', 1, xFilial('DC8')+DCJ->DCJ_ESTFIS, 'DC8_DESEST'), 27)) // 11 - Estrutura Fisica
				aAdd(aDados, PadR(DCJ->DCJ_CODLOC + ' - ' + Posicione('DC9', 1, xFilial('DC9')+DCJ->DCJ_CODLOC, 'DC9_DESLOC'), 27)) // 12 - Local Externo
				aAdd(aDados, Padr(Transform(DCJ->DCJ_PESO, '@E 999999999.99'), 12)) // 13 - Peso
				aAdd(aDados, Padr(Transform(DCJ->DCJ_HRINI, '99:99'), 5)) // 14 - Hora de Entrada
				aAdd(aDados, Padr(DtoC(DCJ->DCJ_DATINI), 8)) // 15 - Data de Entrada
				aAdd(aDados, Padr(Transform(DCJ->DCJ_HRFIM, '99:99'), 5)) // 16 - Hora de Saida
				aAdd(aDados, PadR(DtoC(DCJ->DCJ_DATFIM), 8)) // 17 - Data de Saida
				aAdd(aDados, aLibRej[nX, 2]) // 18 - Status (2=Liberado/3=Rejeitado)
				aAdd(aDados, AllTrim(aLibRej[nX, 4])) // 19 - Motivo da Rejeicao
				If aLibRej[nX, 2] $'2|3' // Lberacao/Rejeicao
					MEnviaMail('027', aDados)
				ElseIf aLibRej[nX, 2] == '4' // Conclusao
					MEnviaMail('028', aDados)
				EndIf
			EndIf
		EndIf
	Next nX	
	RestArea(aAreaDCJ)
	RestArea(aAreaDCA)
	RestArea(aAreaAnt)
Return Nil
/*---------------------------------------------------------------------------
---WMA120C
---
---Microsiga 22/09/2003
---------------------------------------------------------------------------*/
Function WMA120C(cCampo, cOrigem)
Local lRet       := .T.
Local lConclui   := .F.
Local nPosHorSai := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == 'DCJ_HRFIM' })
Local nPosDatSai := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == 'DCJ_DATFIM'})
Local nPosLegend := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == 'LEGENDA'})
Local nPosStCarg := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == 'DCJ_STCARG'})
Local nPosSeq    := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == 'DCJ_SEQUEN'})
Local nPosLibRej := 0

Default cCampo     := ReadVar()
Default cOrigem    := ""

	// Nao permite alteracao de Movimentacoes ja Concluidas
	If aCols[n, nPosSTCarg] == "4"
		WmsMesssage(STR0032,WMSA12010) // Esta movimentação já foi concluída e não pode ser alterada.
		lRet := .F.
	EndIf
	
	If lRet .And. ('DCJ_HRFIM' $cCampo .Or. 'DCJ_DATFIM' $cCampo)
		If 'DCJ_HRFIM' $cCampo
			If !Empty(aCols[n, nPosDatSai])
				lConclui := .T.
			EndIf
		ElseIf 'DCJ_DATFIM' $cCampo
			If !Empty(aCols[n, nPosHorSai])
				lConclui := .T.
			EndIf
		EndIf
		If lConclui
			If !DCJ->(MsSeek(xFilial('DCJ')+M->DCA_SEQMOV+aCols[n, nPosSeq], .F.))
				WmsMessage(STR0033,WMSA12011) // Somente movimentações liberadas ou rejeitadas podem ser concluídas.
				lRet := .F.
			EndIf
			If lRet .And. !(DCJ->DCJ_STCARG $ "2|3")
				WmsMessage(STR0033,WMSA12012) // Somente movimentações liberadas ou rejeitadas podem ser concluídas.
				lRet := .F.
			EndIf
		EndIf
		If lRet .And. lConclui
			aCols[n, nPosSTCarg] := "4"
			nPosLibRej := aScan(aLibRej, {|x| x[1]==aCols[n, nPosSeq]})
			If nPosLibRej > 0
				aLibRej[nPosLibRej, 2] := "4"
				aLibRej[nPosLibRej, 4] := ''
				aLibRej[nPosLibRej, 5] := lSendMailC
			Else
				aAdd(aLibRej, {aCols[n, nPosSeq], '4', '', '', lSendMailC})
			EndIf
		EndIf
	ElseIf lRet .And. 'DCJ_STCARG' $cCampo
		WmsMessage(STR0034,WMSA12013) // Este campo é alterado automáticamente pelo sistema.
		lRet := .F.
	EndIf
	If lRet
		aCols[n, nPosLegend] := aLegenda[Val(aCols[n, nPosSTCarg])]
	EndIf
Return lRet

/*---------------------------------------------------------------------------
---F12_Pergunte
---
---Microsiga 22/09/03
---------------------------------------------------------------------------*/
Static Function F12_Pergunte()
	Pergunte('WMA120', .T.)
	lSendMailC := (MV_PAR01==1)
Return Nil

/*---------------------------------------------------------------------------
---WMA120Leg
---Legenda - Movimentacao de Veiculos (DCA/DCJ)
---Microsiga 31/08/06
---------------------------------------------------------------------------*/
Function WMA120Leg(cAlias)
Local aCores := {}
Default cAlias := "DCA"
	If cAlias == "DCA"
		aAdd(aCores,{"ENABLE"		,STR0036}) // Carregado
		aAdd(aCores,{"DISABLE"		,STR0037}) // Bloqueado
		aAdd(aCores,{"BR_PRETO"		,STR0038}) // Vazio
	ElseIf cAlias == "DCJ"
		aAdd(aCores,{"BR_AMARELO"	,STR0039}) // Aguardando Lib/Carga
		aAdd(aCores,{"ENABLE"		,STR0040}) // Liberada
		aAdd(aCores,{"DISABLE"		,STR0041}) // Rejeitada
		aAdd(aCores,{"BR_AZUL"		,STR0042}) // Concluída
	EndIf
	BrwLegenda(cCadastro,STR0035,aCores)      // Legenda
Return Nil
/*-------------------------------------------------------------------------
---MenuDef
---Utilizacao de menu Funcional
---Fabio Alves Silva 20/10/2006
---Parametros Parametros do array a Rotina:
---1. Nome a aparecer no cabecalho
---2. Nome da Rotina associada
---3. Reservado
---4. Tipo de Transação a ser efetuada:
---   1 - Pesquisa e Posiciona em um Banco de Dados
---   2 - Simplesmente Mostra os Campos
---   3 - Inclui registros no Bancos de Dados
---   4 - Altera o registro corrente
---   5 - Remove o registro corrente do Banco de Dados
---5. Nivel de acesso
---6. Habilita Menu Funcional
-------------------------------------------------------------------------*/
Static Function MenuDef()
Private aRotina := { {OemToAnsi(STR0002),"AxPesqui"   ,0,1,0,.F.},; // Pesquisar
						{OemToAnsi(STR0003),"WMA120Manut",0,2,0,nil},; // Visualizar
						{OemToAnsi(STR0004),"WMA120Manut",0,3,0,nil},; // Incluir
						{OemToAnsi(STR0005),"WMA120Manut",0,4,0,nil},; // Alterar
						{OemToAnsi(STR0006),"WMA120Manut",0,5,0,nil},; // Excluir
						{OemToAnsi(STR0035),"WMA120Leg",0,7,0,.F.} }   // Legenda

	//  Ponto de entrada utilizado para inserir novas opcoes no array aRotina   
	If ExistBlock("DLG120MNU")
		ExecBlock("DLG120MNU",.F.,.F.)
	EndIf
Return(aRotina)
/*---------------------------------------------------------------------------
---MontCols
---Montagem do acols
---Felipe Nunes Toledo 04/01/2007
---------------------------------------------------------------------------*/
Static Function MontCols()
Local nCols      := Len(aHeader)
Local nCnt       := 0
Local nPosEst    := Ascan(aHeader,{|x| Alltrim(x[2]) == "DCJ_ESTFIS"})
Local nPosLoc    := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == 'DCJ_CODLOC'})

	If !INCLUI
		dbSelectArea("DCJ")
		dbSetOrder(1)
		If MsSeek(xFilial("DCJ")+DCA->DCA_SEQMOV)
			While DCJ->DCJ_FILIAL+DCJ->DCJ_SEQMOV == xFilial("DCJ")+DCA->DCA_SEQMOV
	
				Aadd(aCols,Array(nCols+1))
	
				// Inicialisa Array utilizada na LIberacao/Rejeicao da Carga 
				//-------------------------------------------------------------
				// aLibRej[n, 1] = Sequencia                        
				// aLibRej[n, 2] = Status (2=Liberada/3=Rejeitada)  
				// aLibRej[n, 3] = Codigo da Observacao             
				// aLibRej[n, 4] = Observacao                       
				// aLibRej[n, 5] = Envia e-Mail                     
				aAdd(aLibRej, {DCJ_SEQUEN, DCJ_STCARG, DCJ_CODOBS, MSMM(DCJ->DCJ_CODOBS,,,, 3), .F.})
	
				For nCnt := 1 To nCols
					If IsHeadAlias(aHeader[nCnt][2])
						aCols[Len(aCols)][nCnt] := "DCJ"
					ElseIf IsHeadRec(aHeader[nCnt][2])
						aCols[Len(aCols)][nCnt] := DCJ->(RecNo())
					ElseIf ( aHeader[nCnt,10] !=  "V" )
						aCols[Len(aCols)][nCnt] := FieldGet(FieldPos(aHeader[nCnt,2]))
					Else
						Do Case
							Case aHeader[nCnt][2] == "DCJ_DESEST"
								aCols[Len(aCols)][nCnt] := Posicione("DC8",1,xFilial("DC8")+aCols[Len(aCols)][nPosEst],"DC8_DESEST")
							Case aHeader[nCnt][2] == "DCJ_DESLOC"
								aCols[Len(aCols)][nCnt] := Posicione("DC9",1,xFilial("DC9")+aCols[Len(aCols)][nPosLoc],"DC9_DESLOC")
							Case aHeader[nCnt][2] == "LEGENDA"
								aCols[Len(aCols)][nCnt] := If(DCJ->DCJ_STCARG$"1234",aLegenda[Val(DCJ->DCJ_STCARG)],aLegenda[1])
							OtherWise
								aCols[Len(aCols)][nCnt] := CriaVar(aHeader[nCnt,2],.T.)
						EndCase
					EndIf
				Next nCnt
	
				aCols[Len(aCols)][nCols+1] := .F.
				dbSelectArea("DCJ")
				dbSkip()
			EndDo
		Endif
	EndIf
	
	If Empty(aCols)
		Aadd(aCols,Array(nCols+1))
		For nCnt := 1 To nCols
			If AllTrim(aHeader[nCnt,2]) == "LEGENDA"
				aCols[Len(aCols)][nCnt] := aLegenda[1]
			ElseIf AllTrim(aHeader[nCnt,2]) == "DCJ_SEQUEN"
				aCols[Len(aCols)][nCnt] := StrZero(5,Len(DCJ->DCJ_SEQUEN))
			ElseIf IsHeadAlias(aHeader[nCnt][2])
				aCols[Len(aCols)][nCnt] := "DCJ"
			ElseIf IsHeadRec(aHeader[nCnt][2])
				aCols[Len(aCols)][nCnt] := 0
			Else
				aCols[Len(aCols)][nCnt] := CriaVar(aHeader[nCnt,2],.T.)
			EndIf
		Next nCnt
		aCols[Len(aCols)][nCols+1] := .F.
	EndIf
Return