#Include 'TmsA395.ch'
#Include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA395  ³ Autor ³ Wellington A Santos   ³ Data ³24/01/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prazos de Regioes por cliente                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA395(ExpA1, ExpN1)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 - Array Contendo os Campos (Rot. Automatica)         ³±±
±±³          ³ ExpN1 - Opcao Selecionada (Rot. Automatica)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA395(aRotAuto, nOpcAuto)

Local aCampos       := {}
Local cAlias        := "DVN"
Local aCores        := {}

Private cCadastro   := ""
Private lMsHelpAuto := .F.
Private l395Auto    := ( Valtype(aRotAuto) == "A" )
Private aRotina     := MenuDef()

cCadastro := STR0008 //'Prazos de Regioes por cliente'

If !l395Auto
	Aadd(aCores,{"DVN_STATUS=='1'", 'BR_VERMELHO' }) // Bloqueado
	Aadd(aCores,{"DVN_STATUS!='1'", 'BR_VERDE'    }) // Liberado

	DVN->(dbSetOrder(1))
	Aadd( aCampos, { "Cod. Cliente", "DVN_CODCLI" } )
	Aadd( aCampos, { "Loja Cliente", "DVN_LOJCLI" } )
	Aadd( aCampos, { "Nome Cliente", 'CriaVar("DVN_NOMCLI")' } )
	mBrowse( 6, 1, 22, 75, cAlias, aCampos, , , , ,aCores)
Else
	lMsHelpAuto := .T.
	MsRotAuto(nOpcAuto,aRotAuto,cAlias)
EndIf

RetIndex(cAlias)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA395Mnt³ Autor ³ Wellington A Santos   ³ Data ³24/01/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prazos de Regioes                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA395Mnt(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSA395Mnt( cTmsAlias, nTmsReg, nOpcx )

Local nTamACols		:= 1
//-- EnchoiceBar
Local aTmsVisual	:= {}
Local aTmsAltera	:= {}
Local aButtons		:= {}
Local aTelOld		:= Iif( Type('aTela') == 'A', aClone( aTela ), {} )
Local aGetOld		:= Iif( Type('aGets') == 'A', aClone( aGets ), {} )
Local nOpca			:= 0
Local oTmsEnch

Local aNoFields		:= {}
Local aYesFields	:= {}
//-- Controle de dimensoes de objetos
Local aObjects		:= {}
Local aInfo			:= {}
//-- Checkbox
Local oAllMark
Local nCont     := 0
Local aDVNStru  := FwFormStruct(2,"DVN")

Private aEst       := {}

//Salva Variaveis GetDados
SaveInter()

//-- EnchoiceBar
Private aTela[0][0]
Private aGets[0]
//-- GetDados
Private aHeader		:= {}
Private aCols		:= {}
Private oTmsGetD
Private aTmsPosObj	:= {}
//-- Checkbox

DEFAULT cTmsAlias := 'DVN'
DEFAULT nTmsReg   := 1
DEFAULT nOpcx     := 2

If nOpcx == 3
	bSavKeyF4   := SetKey( VK_F4 , { || TMSA395UF() } )
	Aadd(aButtons, {"WEB", {|| TMSA395UF()}, STR0001, STR0018 }) //"Prazos de Regioes"###"Praz.Reg"
EndIf

If !l395Auto
	//-- Configura variaveis da Enchoice
	RegToMemory( cTmsAlias, INCLUI )
EndIf

If !l395Auto
	For nCont := 1 to Len(aDVNStru:aFields)	
		If GetSX3Cache(aDVNStru:aFields[nCont][1], "X3_ARQUIVO") == cTmsAlias			
			Aadd( aTmsVisual, Rtrim(GetSX3Cache(aDVNStru:aFields[nCont][1], "X3_CAMPO")))
			If GetSX3Cache(aDVNStru:aFields[nCont][1], "X3_VISUAL")!= "V"
				Aadd( aTmsAltera,Rtrim(GetSX3Cache(aDVNStru:aFields[nCont][1], "X3_CAMPO")))
			EndIf	
		EndIf					
	Next nCont
EndIf

	
If !l395Auto
	//-- Dimensoes padroes
	aSize := MsAdvSize()
	AAdd( aObjects, { 100, 100, .T., .T. } )
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
	aTmsPosObj := MsObjSize( aInfo, aObjects,.T.)

	DEFINE MSDIALOG oTmsDlgEsp TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL
		//-- Monta a enchoice.
		oTmsEnch := MsMGet():New( cTmsAlias, nTmsReg, Iif( nOpcx==6, 2, nOpcx ),,,, aTmsVisual, aTmsPosObj[1],aTmsAltera, 3,,,,,,.T. )
	ACTIVATE MSDIALOG oTmsDlgEsp ON INIT EnchoiceBar(oTmsDlgEsp,{|| if(TMSA395TOk(), (nOpca := 1,oTmsDlgEsp:End()), (nOpca := 0)) },{||nOpca:=0,oTmsDlgEsp:End()},, aButtons )
Else
	nOpca := 1
EndIf

If nOpcx != 2 .And. nOpcA == 1

	If nOpcx == 6	//--  Liberar
		TmsA395Lib()
	EndIf

	TMSA395GRV( cTmsAlias, nTmsReg, nOpcx )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se for Inclusao de Ajuste,Grava a Tabela para as Regioes de Des-³
	//³tino que fazem parte dos Estados Informados no Botao da Enchoice³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpcx == 3 
		CursorWait()
		MsgRun(STR0012,,{|| TMA395RegDes(nOpcx) }) //--"Aguarde, gerando Prazos de Regioes de Clientes para os Estados informados..." 
		CursorArrow()
	EndIf

EndIf

If	!Empty( aTelOld )
	aTela := aClone( aTelOld )
	aGets := aClone( aGetOld )
EndIf

//Restaura Variaveis Getdados
RestInter()

Return .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA395TOk³ Autor ³ Wellington A Santos  ³ Data ³24/01/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravar dados                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSA395TOk()

Local aAreaDVN := DVN->( GetArea() )
Local aAreaDTD := DTD->( GetArea() )
Local lRet     := .T.
Local nReg     := if(!INCLUI, DVN->(Recno()), 0)

DbSelectArea("DVN")
DbSetOrder(1) //DVN_FILIAL+DVN_CODCLI+DVN_LOJCLI+DVN_CDRORI+DVN_CDRDES+DVN_TIPTRA
If (Inclui .or. Altera) .And. MsSeek(xFilial("DVN") + M->(DVN_CODCLI+DVN_LOJCLI+DVN_CDRORI+DVN_CDRDES+DVN_TIPTRA)) .And. (Recno() != nReg) 
	Help(' ', 1, 'TMSA39501')	//-- "Prazo ja cadastrado!"
	lRet := .F.
EndIf
If (Inclui .or. Altera) .And. lRet .And. DTD->(!MsSeek( xFilial("DTD") + M->(DVN_CDRORI+DVN_CDRDES+DVN_TIPTRA) ) )
	Help(' ', 1, 'TMSA39503')	//-- "Este prazo de cliente nao existe na tabela de prazo de regiao"
	lRet := .F.
EndIf
If (Inclui .or. Altera) .And. lRet 
	If Val(M->DVN_TMCLII) == 0 .And. Val(M->DVN_TMCLIF) == 0
		Help(' ', 1, 'TMSA39507')	//-- "Os campos 'Tempo De' e 'Tempo Ate' nao podem estar zerados"
		lRet := .F.
	EndIf
EndIf

RestArea( aAreaDVN )
RestArea( aAreaDTD )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA395GRV³ Autor ³ Wellington A Santos  ³ Data ³10.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravar dados                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static  Function TMSA395GRV( cAlias, nReg, nOpcx )

Local nCntFor	:= 0

l395Auto := If (Type("l900Auto") == "U",.F.,l900Auto)

If	(nOpcx == 3) .or. (nOpcx == 4) .or. (nOpcx == 6)
	If !l395Auto
		Begin Transaction
			RecLock( cAlias, (nOpcx==3) )
			Aeval( dbStruct(), { |aFieldName, nI | FieldPut( nI, If('FILIAL' $ aFieldName[1],;
			xFilial( cAlias ), M->&(aFieldName[1]) ) ) } )
		End Transaction
	Else
		Begin Transaction
			AxIncluiAuto(cAlias,'TMSA395TOk()',,nOpcx,nReg)	
		End Transaction
	EndIf

ElseIf	(nOpcx == 5)
	Begin Transaction
		RecLock(cAlias, .F.)
		dbDelete()
		MsUnLock()
	End Transaction
EndIf

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA395Vld³ Autor ³Wellington A Santos    ³ Data ³27/01/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacoes do sistema                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSA395Vld()

Local aAreaDTD := DTD->(GetArea())
Local cTempo   := ''
Local lSinc    := TmsSinc() //chamada do sincronizador
Local cCampo   := ReadVar()
Local nTamTmp  := TamSx3('DVN_TMCLII')[1]-2 //-- Tamanho Horas menos Minutos

If !lSinc 
	//-- Posiciona no prazo de regioes
	DTD->(DbSetOrder(1))
	If	DTD->(MsSeek(xFilial('DVN')+M->DVN_CDRORI+M->DVN_CDRDES+M->DVN_TIPTRA))
		If	cCampo == 'M->DVN_TMCLII'
			M->DVN_TMCLIF := M->DVN_TMCLII
			If	M->DVN_TMCLII > M->DVN_TMCLIF
				Help('',1,'TMSA39505')	//-- Tempo minimo de entrega do cliente esta maior que tempo maximo
				Return(.F.)
			EndIf
			//-- Tempo inicial de embarque, trafego e distribuicao informado no prazo de regioes
			cTempo := StrTran(IntToHora(TmsHrToInt(DTD->DTD_TMEMBI)+TmsHrToInt(DTD->DTD_TMTRAI)+TmsHrToInt(DTD->DTD_TMDISI),nTamTmp),":","")
			//-- Nao permite que tempo minimo de entrega de um cliente, seja menor que o informado no prazo de regioes
			If	M->DVN_TMCLII < cTempo
				Help('',1,'TMSA39502',,STR0011 + Transf(Val(cTempo),PesqPict('DTD','DTD_TMEMBI')),4,1) //"Tempo minimo de entrega do cliente esta menor que o informado no prazo de regioes"###"Prazo de Regioes: "
				M->DVN_STATUS := StrZero(1, Len(DVN->DVN_STATUS)) //Bloqueado
			Else
				M->DVN_STATUS := StrZero(2, Len(DVN->DVN_STATUS)) //Liberado
			EndIf
		ElseIf cCampo == 'M->DVN_TMCLIF'
			If	M->DVN_TMCLIF < M->DVN_TMCLII
				Help('',1,'TMSA39506')	//-- Tempo maximo de entrega do cliente esta menor que tempo minimo
				Return(.F.)
			EndIf
			//-- Tempo final de embarque, trafego e distribuicao informado no prazo de regioes
			cTempo := StrTran(IntToHora(TmsHrToInt(DTD->DTD_TMEMBF)+TmsHrToInt(DTD->DTD_TMTRAF)+TmsHrToInt(DTD->DTD_TMDISF),nTamTmp),":","")
			//-- Nao permite que tempo maximo de entrega de um cliente, seja maior que o informado no prazo de regioes
			If	M->DVN_TMCLIF < cTempo 
				Help('',1,'TMSA39504',,STR0011 + Transf(Val(cTempo),PesqPict('DTD','DTD_TMEMBF')),4,1) //"Tempo maximo de entrega do cliente esta maior que o informado no prazo de regioes"###"Prazo de Regioes: "
				M->DVN_STATUS := StrZero(1, Len(DVN->DVN_STATUS)) //Bloqueado
			Else
				M->DVN_STATUS := StrZero(2, Len(DVN->DVN_STATUS)) //Liberado
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aAreaDTD)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA395UF   ³ Autor ³Patricia A. Salomao ³ Data ³23.01.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta uma Parambox contendo todos os Estados em que o Prazo³±±
±±³          ³ de Regioes podera ser criado                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function TMSA395UF()

Local aEstados := {}
Local aRet     := {}
Local lCkb
Local lInv     := .F.
Local nX
Local aSX512   := {}

aSX512 	 := FwGetSX5("12",)
For nX := 1 to Len(aSX512)
	lCkb := .F.
	aAdd(aEstados, {4,"",lCkb,AllTrim(aSX512[nX,3]) + " - " + aSX512[nX,4],80,,.F.} )
Next nX	

aRet := {}
If ParamBox( aEstados, STR0013 , @aRet, , {{ 5, { |oPanel| TMSA395Marc(aEstados,@aRet,@lInv),oPanel:Refresh() }, STR0014 }} , .T.) 
	For nX := 1 To Len(aRet)
		If aRet[nX]
			AADD(aEst, SubStr(aEstados[nX,4],1,2) )
		EndIf
	Next nX
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA395Mar³ Autor ³Patricia A. Salomao    ³ Data ³23.01.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca/Desmarca todos os CheckBox do PARAMBOX()             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA395Marc()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 - Array contendo a Tabela de Estados                 ³±±
±±³          ³ ExpA2 - Array de controle dos Estados Marcados             ³±±
±±³          ³ ExpL1 - Marca/Desmarca                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSA395Marc(aEstados,aRet,lInv)
Local nX := 0

For nX := 1 To Len(aEstados)
	aAdd(aRet,If(lInv,.F.,.T.))
	&("MV_PAR"+StrZero(nx,2)) := If(lInv,.F.,.T.)
Next nX
lInv := !lInv

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA395RegD³ Autor ³Patricia A. Salomao    ³ Data ³23.01.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gera Prazo de Regioes  para as Regioes pertencentes         ³±±
±±³          ³aos Estados Informados no Botao de Estados (Enchoice)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Opcao Selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMA395RegDes(nOpcx)
Local aAreaDVN  := DVN->(GetArea())
Local nCntFor   := 0
Local cTempoI   := ''
Local cTempoF   := ''
Local cAliasNew := ''
Local cQuery    := ''
Local cEst      := ''
Local aMsgErr   := {}
Local aVisErr   := {}

If !Empty(aEst)
	For nCntFor := 1 To Len(aEst)
		cEst += "'" + aEst[nCntFor] + "',"
	Next

	cEst := Substr(cEst,1,Len(cEst) - 1)
	cAliasNew := GetNextAlias()
	cQuery := " SELECT DISTINCT DUY_GRPVEN, DTD_TMEMBI, DTD_TMTRAI, DTD_TMDISI, DTD_TMEMBF, DTD_TMTRAF, DTD_TMDISF"
	cQuery += " FROM "
	cQuery += RetSqlname("DUY") + " DUY,"
	cQuery += RetSqlName("DTD") + " DTD,"
	cQuery += RetSqlName("DVN") + " DVN "
	cQuery += " WHERE DUY_FILIAL = '" + xFilial("DUY") + "'"
	cQuery += "   AND DUY_EST IN (" + cEst + ")"
	cQuery += "   AND DUY.D_E_L_E_T_ = ' ' "

	//--  E' Obrigatorio existir 'Prazo de Regiao' cadastrado
	cQuery += "   AND DTD_FILIAL = '" + xFilial("DTD") + "'"
	cQuery += "   AND DTD_CDRORI = '" + M->DVN_CDRORI + "'"
	cQuery += "   AND DTD_CDRDES = DUY_GRPVEN "
	cQuery += "   AND DTD_TIPTRA = '" + M->DVN_TIPTRA + "'"
	cQuery += "   AND DTD.D_E_L_E_T_ = ' ' "

	//-- Verifica se ja existe o 'Prazo de Regiao por Cliente' Cadastrado (DVN)
	cQuery += " AND NOT EXISTS ( SELECT *  FROM "
	cQuery += RetSqlName("DVN") + " DVN "
	cQuery += " WHERE DVN_FILIAL = '" + xFilial("DVN") + "'"
	cQuery += "   AND DVN_CODCLI = '" + M->DVN_CODCLI + "'"
	cQuery += "   AND DVN_LOJCLI = '" + M->DVN_LOJCLI + "'"
	cQuery += "   AND DVN_CDRORI = '" + M->DVN_CDRORI + "'"
	cQuery += "   AND DVN_CDRDES = DUY_GRPVEN "
	cQuery += "   AND DVN_TIPTRA = '" + M->DVN_TIPTRA + "'"
	cQuery += "   AND DVN.D_E_L_E_T_ = ' ' )"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasNew,.T.,.T.)

	Do While (cAliasNew)->( !Eof() )
		M->DVN_CDRDES := (cAliasNew)->DUY_GRPVEN
		aMsgErr       := {}
		//-- Nao permite que tempo minimo de entrega de um cliente, seja menor que o informado no prazo de regioes
		cTempoI := StrTran(IntToHora(TmsHrToInt((cAliasNew)->DTD_TMEMBI)+TmsHrToInt((cAliasNew)->DTD_TMTRAI)+TmsHrToInt((cAliasNew)->DTD_TMDISI),3),":","")		
		//-- Tempo final de embarque, trafego e distribuicao informado no prazo de regioes
		cTempoF := StrTran(IntToHora(TmsHrToInt((cAliasNew)->DTD_TMEMBF)+TmsHrToInt((cAliasNew)->DTD_TMTRAF)+TmsHrToInt((cAliasNew)->DTD_TMDISF),3),":","")

		If	M->DVN_TMCLII < cTempoI
			AAdd( aMsgErr, { STR0015 + M->DVN_CDRORI + ' / ' + STR0016 + M->DVN_CDRDES	, '01', "TMSA390()" } )
			//-- Carrega o Array com as mensagens de Erro
			AaddMsgErr( aMsgErr, @aVisErr )
			M->DVN_STATUS   := StrZero(1, Len(DVN->DVN_STATUS))	// -- Status de Bloqueado
		ElseIf	M->DVN_TMCLIF < cTempoF //-- Nao permite que tempo maximo de entrega de um cliente, seja maior que o informado no prazo de regioes
			AAdd( aMsgErr, { STR0017 + M->DVN_CDRORI + ' / ' + STR0016 + M->DVN_CDRDES	, '01', "TMSA390()" } )
			//-- Carrega o Array com as mensagens de Erro
			AaddMsgErr( aMsgErr, @aVisErr )
			M->DVN_STATUS   := StrZero(1, Len(DVN->DVN_STATUS))	// -- Status de Bloqueado
		EndIf

		TMSA395Grv("DVN", , nOpcx )
		(cAliasNew)->(dbSkip())
	EndDo
	(cAliasNew)->( DbCloseArea() )

EndIf

If ! Empty( aVisErr )
	TmsMsgErr( aVisErr )
EndIf

RestArea(aAreaDVN)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA395Leg³ Autor ³ Gilson da Silva       ³ Data ³13.03.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a legenda do status do prazo do Cliente.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSA395Leg()

BrwLegenda( cCadastro, STR0020  ,; 	//'Status'
 {{	'BR_VERMELHO'    , STR0021 },; 	//'Bloqueado'
  {	'BR_VERDE'   	 , STR0022 }}) //'Liberado'

Return NIL 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA395Lib³ Autor ³ Gilson da Silva       ³ Data ³20.03.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Modifica o Status do prazo para liberado e grava o usuário,³±±
±±³          ³ data e hora de liberação.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSA395Lib()

If DVN->DVN_STATUS  == StrZero(1, Len(DVN->DVN_STATUS))
	M->DVN_STATUS   := StrZero(2, Len(DVN->DVN_STATUS))
	M->DVN_USRAPV   := RetCodUsr()
	M->DVN_DATLIB   := dDataBase
	M->DVN_HORLIB   := Left(Time(),5)
EndIf
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³    1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()

Private aRotina	:= {}

aRotina := {	{ STR0002 ,'TmsXPesqui',0, 1,0,.F.},; //'Pesquisar'
				{ STR0003 ,'TMSA395Mnt',0, 2,0,NIL},; //'Visualizar'
				{ STR0004 ,'TMSA395Mnt',0, 3,0,NIL},; //'Incluir'
				{ STR0005 ,'TMSA395Mnt',0, 4,0,NIL},; //'Alterar'
				{ STR0006 ,'TMSA395Mnt',0, 5,0,NIL},; //'Excluir'
				{ STR0019 ,'TMSA395Mnt',0, 4,0,NIL},; //'Aprovar'
				{ STR0007 ,'TMSA395Leg',0,11,0,NIL} } //'Legenda'

If ExistBlock("TMA395MNU")
	ExecBlock("TMA395MNU",.F.,.F.)
EndIf

Return(aRotina)
