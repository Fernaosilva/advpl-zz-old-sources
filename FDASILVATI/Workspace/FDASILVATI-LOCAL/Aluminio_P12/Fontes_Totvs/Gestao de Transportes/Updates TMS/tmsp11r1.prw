#INCLUDE "Protheus.ch"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWCOMMAND.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA  ³TMSP11R1 ³Autor ³Vitor Raspa            ³Data ³ 16.Mai.07³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compatibilizador de tabelas e campos                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Versao    ³ 10.0  - Release I                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Main Function TMSP11R1()
Local oDlgUpd
Local oListUpd
Local aTitulos   := {' ', 'Id.', 'Update', 'Status', 'Chamado / FNC'}
Local aListUpd   := {}
Local oOk        := LoadBitMap(GetResources(),"LBOK")
Local oNo        := LoadBitMap(GetResources(),"LBNO")
Local cTxtIntro  := ''
Local aEmpresas  := {}
Local lMarcaItem := .T.
Local lEmpty     := .F.

Private aDados   := {}

cTxtIntro := "<table width='100%' border=0.5>"
cTxtIntro += "<tr>"
cTxtIntro += "<td colspan='2'><font face='Tahoma' size='+1'>Este programa tem por objetivo compatibilizar o ambiente do cliente "
cTxtIntro += "conforme as atualizacoes selecionadas na lista abaixo:</font></td>"
cTxtIntro += "<td></td>"
cTxtIntro += "</tr>
cTxtIntro += "<tr>"
cTxtIntro += "<td colspan='2'><font face='Tahoma' color='#FF0000' size='+1'>Estas atualizacoes somente poderao ser realizadas em modo <b>exclusivo!</b><br>"
cTxtIntro += "Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas na atualização."
cTxtIntro += "<br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br>"
cTxtIntro += "</font></td>"
cTxtIntro += "</tr>
cTxtIntro += "</table>

If ( lOpen := MyOpenSm0Ex() )

	//-- Obtem as Empresas para processamento...
	SM0->(dbGotop())
	While !SM0->(Eof())
		If Ascan(aEmpresas,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no array se a empresa for diferente
			Aadd(aEmpresas,{.T.,;
							M0_CODIGO,;
							FWGETCODFILIAL,;
							M0_FILIAL,;
							Recno() })
		EndIf
		SM0->(dbSkip())
	EndDo

	SM0->(DbGoTop())
	RpcSetType(3)
	RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
	nModulo := 43 //SIGATMS
	lMsFinalAuto := .F.

	//-- Obtem a lista de Updates disponiveis para execucao:
	aListUpd := GetListUpd()
	//-- Se nao encontrou updates no RPO
	If Len(aListUpd)==0
		AAdd( aListUpd, {.F.,'','','','',''} )
		lEmpty := .T.
	EndIf

	DEFINE MSDIALOG oDlgUpd;
	TITLE 'Update Compatibilizador - Gestao de Transportes - Protheus 11' ;
	FROM 00,00 TO 500,700 PIXEL

	TSay():New(002,005,{|| cTxtIntro },oDlgUpd,,,,,,.T.,,,340,200,,,,.T.,,.T.)

	oListUpd := TWBrowse():New(	40,07,335,155,,aTitulos,,oDlgUpd,,,,,,,,,,,,,"ARRAY",.T.)
	oListUpd:bLDblClick := {|| aListUpd[oListUpd:nAt,1] := !aListUpd[oListUpd:nAt,1], oListUpd:Refresh()}
	oListUpd:SetArray( aListUpd )
	oListUpd:lReadOnly  := lEmpty
	oListUpd:bLine      := {|| {	If(aListUpd[oListUpd:nAt,1], oOk, oNo),;
									aListUpd[oListUpd:nAT,2],;
									aListUpd[oListUpd:nAT,3],;
									aListUpd[oListUpd:nAT,4],;
									aListUpd[oListUpd:nAT,5] } }

	TButton():New( 210,005, 'Marca/Desmarca Pendentes', oDlgUpd,;
					If(lEmpty,{||},{|| Aeval(aListUpd,{|aElem| aElem[1] := If(aElem[4] == 'Pendente', lMarcaItem, .F.)}), lMarcaItem := !lMarcaItem, oListUpd:Refresh() }),; 
					075,015,,,,.T.,,,,,,)

	TButton():New( 210,140, 'Marca/Desmarca Todos', oDlgUpd,;
					If(lEmpty,{||},{|| Aeval(aListUpd,{|aElem|aElem[1] := lMarcaItem}), lMarcaItem := !lMarcaItem, oListUpd:Refresh() }),; 
					075,015,,,,.T.,,,,,,)

	TButton():New( 210,270, 'Selecionar Empresas', oDlgUpd,;
					If(lEmpty,{||},{|| aEmpresas := TMSSelectSM0(@aEmpresas) }),;
					075,015,,,,.T.,,,,,,)

	TButton():New( 230,005, 'Processar...', oDlgUpd,;
					If(lEmpty,{||},{|| RpcClearEnv(), MsgRun('Aguarde o termino do Processamento',,{||TMSProcUpd( aListUpd, aEmpresas )}), oDlgUpd:End()}),;
					075,015,,,,.T.,,,,,,)

	TButton():New( 230,140, 'Cancelar', oDlgUpd,;
					{|| RpcClearEnv(), oDlgUpd:End()},;
					075,015,,,,.T.,,,,,,)

	ACTIVATE MSDIALOG oDlgUpd CENTERED
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSPROCUPD³ Autor ³Vitor Raspa            ³ Data ³ 13.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ PROCESSA A ATUALIZACAO DO AMBIENTE                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSProcUpd( aListUpd, aEmpresas )
Local nAux       := 0
Local nEmpresa   := 0

Local aEstrutSIX := {}
Local aEstrutSX2 := {}
Local aEstrutSX3 := {}
Local aEstrutSX5 := {}
Local aEstrutSX7 := {}
Local aEstrutSXA := {}
Local aEstrutSXB := {}
Local aEstrutSX6 := {}

Local aSX2       := {}
Local aSIX       := {}
Local aSX3       := {}
Local aSX5       := {}
Local aSX7       := {}
Local aSXA       := {}
Local aSXB       := {}
Local aSX6       := {}
Local aExcFun    := {}
Local aAtualiza  := {{},{},{},{},{},{},{},{},{}}

Local aArqUpd    := {}
Local lDelInd    := .F.

Local i          := 0
Local j          := 0
Local lAtualiza  := .F. 
Local lAtuSx2DDK := .F.

Private aTarefas   := {}
Private aResumo    := {}

aEstrutSX2 := {	"X2_CHAVE"	, "X2_PATH"		, "X2_ARQUIVO"	, "X2_NOME"		, "X2_NOMESPA"	  , "X2_NOMEENG"	,"X2_DELET"		, "X2_MODO"		,;
				"X2_TTS"	, "X2_ROTINA"	, "X2_PYME"		,  "X2_UNICO"   , "X2_MODOEMP"    , "X2_MODOUN"		,"X2_MODULO"	, "X2_SYSOBJ"   ,;
				"X2_USROBJ"		,	"X2_DISPLAY"		 }

aEstrutSIX := {	"INDICE"	, "ORDEM"		, "CHAVE"		, "DESCRICAO"	, "DESCSPA"		, "DESCENG"		, "PROPRI"		, "F3"			,;
				"NICKNAME", "SHOWPESQ"}

aEstrutSX3 := {	"X3_ARQUIVO", "X3_ORDEM"	, "X3_CAMPO"	, "X3_TIPO"		, "X3_TAMANHO"	, "X3_DECIMAL"	, "X3_TITULO"	, "X3_TITSPA"	,;
				"X3_TITENG" , "X3_DESCRIC"	, "X3_DESCSPA"	, "X3_DESCENG"	, "X3_PICTURE"	, "X3_VALID"	, "X3_USADO"	, "X3_RELACAO"	,;
				"X3_F3"		, "X3_NIVEL"	, "X3_RESERV"	, "X3_CHECK"	, "X3_TRIGGER"	, "X3_PROPRI"	, "X3_BROWSE"	, "X3_VISUAL"	,;
				"X3_CONTEXT", "X3_OBRIGAT"	, "X3_VLDUSER"	, "X3_CBOX"		, "X3_CBOXSPA"	, "X3_CBOXENG"	, "X3_PICTVAR"	, "X3_WHEN"		,;
				"X3_INIBRW"	, "X3_GRPSXG"	, "X3_FOLDER"	, "X3_PYME"		, "X3_CONDSQL"	, "X3_CHKSQL"	, "X3_IDXSRV"	, "X3_ORTOGRA"	,;
				"X3_IDXFLD"	, "X3_TELA"		, "X3_AGRUP"	, "X3_POSLGT"}

aEstrutSX5 := {	"X5_TABELA"	, "X5_CHAVE"	, "X5_DESCRI"	, "X5_DESCSPA"	, "X5_DESCENG"}

aEstrutSX7 := {	"X7_CAMPO"	, "X7_SEQUENC"	, "X7_REGRA"	, "X7_CDOMIN"	, "X7_TIPO"		, "X7_SEEK"		, "X7_ALIAS"	, "X7_ORDEM"	,;
				"X7_CHAVE"	, "X7_PROPRI"	, "X7_CONDIC" }

aEstrutSXA := { "XA_ALIAS"	, "XA_ORDEM"	, "XA_DESCRIC"	, "XA_DESCSPA"	, "XA_DESCENG"	, "XA_PROPRI"	}

aEstrutSXB := { "XB_ALIAS"	, "XB_TIPO"		, "XB_SEQ"		, "XB_COLUNA"	, "XB_DESCRI"	, "XB_DESCSPA"	, "XB_DESCENG"	, "XB_CONTEM"	,;
				"XB_WCONTEM" }

aEstrutSX6 := {	"X6_FIL"	, "X6_VAR"		, "X6_TIPO"		, "X6_DESCRIC"	, "X6_DSCSPA"	, "X6_DSCENG"	, "X6_DESC1"	, "X6_DSCSPA1"	,;
				"X6_DSCENG1", "X6_DESC2"	, "X6_DSCSPA2"	, "X6_DSCENG2"	, "X6_CONTEUD"	, "X6_CONTSPA"	, "X6_CONTENG"	, "X6_PROPRI"	,;
				"X6_PYME"	, "X6_VALID"	, "X6_INIT"		, "X6_DEFPOR"	, "X6_DEFSPA"	, "X6_DEFENG" 	}

For nEmpresa := 1 To Len(aEmpresas)
	If aEmpresas[nEmpresa,1]
		lOpen := MyOpenSm0Ex()
		If lOpen
			SM0->(DbGoTo(aEmpresas[nEmpresa,5]))
			RpcSetType(3) 
			If RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
				nModulo := 43 //SIGATMS
				lMsFinalAuto := .F.
				aTarefas   := {}
				aSX2       := {}
				aSIX       := {}
				aSX3       := {}
				aSX5       := {}
				aSX7       := {}
				aSXB       := {}
				aAtualiza  := {{},{},{},{},{},{},{},{},{}}
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³INICIO DAS ATUALIZACOES³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nAux := 1 To Len(aListUpd)
					If aListUpd[nAux,1]
						//-- Obtem a lista de tarefas conforme updates selecionados na lista
						aTarefas := &( aListUpd[nAux,2] + '()' )

						For i := 1 To Len(aTarefas[1]) //-- SX2
							AAdd( aSX2, aTarefas[1,i] )
						Next

						For i := 1 To Len(aTarefas[2]) //-- SIX
							AAdd( aSIX, aTarefas[2,i] )
						Next

						For i := 1 To Len(aTarefas[3]) //-- SX3
							AAdd( aSX3, aTarefas[3,i] )
						Next

						For i := 1 To Len(aTarefas[4]) //-- SX5
							AAdd( aSX5, aTarefas[4,i] )
						Next

						For i := 1 To Len(aTarefas[5]) //-- SX7
							AAdd( aSX7, aTarefas[5,i] )
						Next

						For i := 1 To Len(aTarefas[6]) //-- SXA
							AAdd( aSXA, aTarefas[6,i] )
						Next

						For i := 1 To Len(aTarefas[7]) //-- SXB
							AAdd( aSXB, aTarefas[7,i] )
						Next
						//--Acrescentado parametro: rotinas de ajuste de base dados
						If Len(aTarefas) >= 8 .And. Type("aTarefas[8]") == "A"
							For i := 1 To Len(aTarefas[8]) //--Rotinas de ajuste
								If FindFunction( aTarefas[8,i] )
									AAdd( aExcFun, aTarefas[8,i] )
								EndIf
							Next
						EndIf
						If Len(aTarefas) >= 9 .And. Type("aTarefas[9]") == "A"
							For i := 1 To Len(aTarefas[9]) //-- SX6
								AAdd( aSX6, aTarefas[9,i] )
							Next
						EndIf
						If aListUpd[nAux,2] == 'TMS11R168'  //Update da Programacao de Carregamento 
							lAtualiza:= .T.                 
						EndIf
						If  aListUpd[nAux,2] == 'TMS11R194' //--Update Carregamento Grafico.
							lAtuSx2DDK:= .T.	
						EndIf
					EndIf
 
					If aListUpd[nAux,2] == 'TMS11R168'   //Deixar para corrigir o x2_chave alterado indevidamente.
						lAtualiza:= .T.                 
					EndIf
					If aListUpd[nAux,2] == 'TMS11R194'   //Deixar para corrigir o x2_chave alterado indevidamente.
						lAtuSx2DDK:= .T.                 
					EndIf
				Next
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³PROCESSA ATUALIZACOES - SX2³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SX2->(DbSetOrder(1))
				For i := 1 To Len(aSX2)
					If !SX2->(MsSeek(aSX2[i,1]))
						RecLock("SX2",.T.)
					Else
						RecLock('SX2',.F.)
					EndIf
					For j := 1 To Len(aSX2[i])
						If SX2->(FieldPos(aEstrutSX2[j])) > 0 .And. aSX2[i,j] <> Nil
							SX2->(FieldPut(FieldPos(aEstrutSX2[j]),aSX2[i,j]))
						EndIf
					Next j
					SX2->(dbCommit())
					SX2->(MsUnLock())
					If Len(aSX2[i]) > 11 .And. aSX2[i,12] != NIL
						If !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), ' ', '' ) == StrTran( Upper( AllTrim( aSX2[i,12]  ) ), ' ', '' ) )
							If MSFILE( RetSqlName( aSX2[i,1] ),RetSqlName( aSX2[i,1] ) + '_UNQ' )
								TcInternal(60,RetSqlName(aSX2[i,1]) + "|" + RetSqlName(aSX2[i,1]) + "_UNQ") //Exclui sem precisar baixar o TOP
							EndIf
						EndIf
					EndIf
					AAdd(aAtualiza[1], aSX2[i] )
				Next i
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ ATUALIZANDO O SX3 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SX3->(DbSetOrder(2))
				For i := 1 To Len(aSX3)
					If !Empty(aSX3[i,1])
						If !SX3->(dbSeek(Padr(aSX3[i,3],Len(SX3->X3_CAMPO))))
							If AScan(aArqUpd,aSX3[i,1]) == 0
								aAdd(aArqUpd,aSX3[i,1])
							EndIf
							RecLock("SX3",.T.)
						Else
							If AScan(aArqUpd,aSX3[i,1]) == 0
								aAdd(aArqUpd,aSX3[i,1])
							EndIf
							RecLock("SX3",.F.)
						EndIf
						For j:=1 To Len(aSX3[i])
							If SX3->(FieldPos(aEstrutSX3[j])) > 0 .And. aSX3[i,j] != NIL
								SX3->(FieldPut(FieldPos(aEstrutSX3[j]),aSX3[i,j]))
							EndIf
						Next j
						SX3->(dbCommit())
						SX3->(MsUnLock())
						AAdd( aAtualiza[3], aSX3[i] )
					EndIf
				Next i
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³PROCESSA ATUALIZACOES - SIX³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SIX->(DbSetOrder(1))
				For i := 1 To Len(aSIX)
					If !Empty(aSIX[i,1])
						If !SIX->(MsSeek(aSIX[i,1]+aSIX[i,2]))
							RecLock("SIX",.T.)
							lDelInd := .F.
						Else
							RecLock("SIX",.F.)
							lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
						EndIf
						If UPPER(AllTrim(SIX->CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
							If AScan( aArqUpd, aSIX[i,1] ) == 0
								aAdd(aArqUpd,aSIX[i,1])
							EndIf
							For j := 1 To Len(aSIX[i])
								If SIX->(FieldPos(aEstrutSIX[j])) > 0
									SIX->(FieldPut(FieldPos(aEstrutSIX[j]),aSIX[i,j]))
								EndIf
							Next j
							SIX->(dbCommit())
							SIX->(MsUnLock())
							If lDelInd
								TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
							Endif
							AAdd( aAtualiza[2], aSIX[i] )
						EndIf
					EndIf
				Next i
				__SetX31Mode(.F.)
				For i := 1 To Len(aArqUpd)
					If Select(aArqUpd[i]) > 0
						DbSelectArea(aArqUpd[i])
						dbCloseArea()
					EndIf
					X31UpdTable(aArqUpd[i])
					If __GetX31Error()
						MsgAlert(__GetX31Trace())
						Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[i] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					EndIf
				Next i
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ ATUALIZANDO O SX5 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SX5->(DbSetOrder(1)) //--X5_FILIAL+X5_TABELA+X5_CHAVE
				For i := 1 To Len(aSX5)
					If !Empty(aSX5[i,1])
						If !SX5->(Msseek(xFilial('SX5') + PadR(aSX5[i,1],Len(SX5->X5_TABELA)) + PadR(aSX5[i,2],Len(SX5->X5_CHAVE))))
							RecLock("SX5",.T.)
							SX5->X5_FILIAL := xFilial('SX5')
						Else	
							RecLock("SX5",.F.)
						Endif	
						For j :=1 To Len(aSX5[i])
							If !Empty(SX5->(FieldName(FieldPos(aEstrutSX5[j]))))
								SX5->(FieldPut(FieldPos(aEstrutSX5[j]),aSX5[i,j]))
							EndIf
						Next j
						SX5->(dbCommit())
						SX5->(MsUnLock())
						AAdd( aAtualiza[4], aSX5[i] )
					EndIf
				Next i
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ ATUALIZANDO O SX7 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SX7->(DbSetOrder(1))
				For i := 1 To Len(aSX7)
					If !Empty(aSX7[i][1])
						If !SX7->(Msseek( PadR(aSX7[i,1],Len(SX7->X7_CAMPO)) + aSX7[i,2] ))
							RecLock("SX7",.T.)
						Else
							RecLock("SX7",.F.)
						Endif
						For j :=1 To Len(aSX7[i])
							If !Empty(SX7->(FieldName(FieldPos(aEstrutSX7[j]))))
								SX7->(FieldPut(FieldPos(aEstrutSX7[j]),aSX7[i,j]))
							EndIf
						Next j
						SX7->(dbCommit())
						SX7->(MsUnLock())
						AAdd( aAtualiza[5], aSX7[i] )
					EndIf
				Next i
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ ATUALIZANDO O SXA ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SXA->(DbSetOrder(1))
				For i := 1 To Len(aSXA)
					If !Empty(aSXA[i,1])
						If !SXA->(Msseek( aSXA[i,1] + aSXA[i,2]))
							RecLock("SXA",.T.)
						Else
							RecLock("SXA",.F.)
						Endif
						For j :=1 To Len(aSXA[i])
							If !Empty(SXA->(FieldName(FieldPos(aEstrutSXA[j]))))
								SXA->(FieldPut(FieldPos(aEstrutSXA[j]),aSXA[i,j]))
							EndIf
						Next j
						SXA->(dbCommit())
						SXA->(MsUnLock())
						AAdd( aAtualiza[6], aSXA[i] )
					EndIf
				Next i
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ ATUALIZANDO O SXB ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SXB->(DbSetOrder(1)) //--XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA
				For i := 1 To Len(aSXB)
					If !Empty(aSXB[i,1])
						If !SXB->(Msseek( PadR(aSXB[i,1],Len(SXB->XB_ALIAS)) + aSXB[i,2] + aSXB[i,3] + aSXB[i,4] ))
							RecLock("SXB",.T.)
							SX5->X5_FILIAL := xFilial('SX5')
						Else
							RecLock("SXB",.F.)
						Endif
						For j :=1 To Len(aSXB[i])
							If !Empty(SXB->(FieldName(FieldPos(aEstrutSXB[j]))))
								SXB->(FieldPut(FieldPos(aEstrutSXB[j]),aSXB[i,j]))
							EndIf
						Next j
						SXB->(dbCommit())
						SXB->(MsUnLock())
						AAdd( aAtualiza[7], aSXB[i] )
					EndIf
				Next i
				//--Rotinas de ajuste de base apos criacao de tabelas, campos e indices.
				If Type("aTarefas[8]") == "A"
					For i := 1 To Len(aExcFun)
						cMesg := &(AllTrim(aExcFun[i]) + '()' )
						AAdd( aAtualiza[8], aExcFun[i] + ' - ' + cMesg )
					Next i
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³PROCESSA ATUALIZACOES - SX6³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SX6->(DbSetOrder(1))
				For i := 1 To Len(aSX6)
					If !SX6->(MsSeek(aSX6[i,1]+aSX6[i,2]))
						RecLock("SX6",.T.)
					Else
						RecLock('SX6',.F.)
					EndIf
					For j:=1 To Len(aSX6[i])
						If	SX6->(FieldPos(aEstrutSX6[j])) > 0
							SX6->(FieldPut(FieldPos(aEstrutSX6[j]),aSX6[i,j]))
						EndIf
					Next j
					SX6->(dbCommit())
					SX6->(MsUnLock())
					AAdd(aAtualiza[9], aSX6[i] )
				Next i
			EndIf
			If lAtualiza
			//--- Atualiza Chave unica das tabelas DF8 e DD9 
				TMS168SX2()                                  
			EndIf
			If lAtuSX2DDK                                            
			//-- Atualiza chave unica das tabelas DDK e DDL
				TMS194SX2()
			EndIf
			
			RpcClearEnv()
			AAdd(aResumo, {aEmpresas[nEmpresa,2] + ' - ' + aEmpresas[nEmpresa,3] + ': ' + aEmpresas[nEmpresa,4], aAtualiza} )
		EndIf
	EndIf
Next


TMSViewLog( aResumo )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GetListUpd³ Autor ³Vitor Raspa            ³ Data ³ 13.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Lista com os Updates disponiveis para Realizacao ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetListUpd()
Local aList := {}
Local nAux  := 0

For nAux := 101 To 299
	cUpdate := StrZero(nAux,3)
	If FindFunction( 'TMS11R' + cUpdate + 'Des' )
		aRet := &('TMS11R' + cUpdate + 'Des()' )
		AAdd( aList, {	.F.,;
						aRet[1],;
						aRet[2],;
						IF(aRet[3], 'Executado', 'Pendente'),;
						aRet[4],;
						aRet[5] } )
	EndIf
Next
Return(aList)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSSelectSM0³ Autor ³Sergio Silveira      ³ Data ³ 14.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe janela para escolha das empresas que devem ser       ³±±
±±³          ³ processadas                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSSelectSM0(aEmpresas)
Local oDlgSM0
Local oListBox
Local aHList     := {}
Local oOk        := LoadBitMap(GetResources(),"LBOK")
Local oNo        := LoadBitMap(GetResources(),"LBNO")
Local lMarcaItem := .T.

DEFINE MSDIALOG oDlgSM0 TITLE 'Selecione as Empresas para o processamento...' From 9,0 To 30,52

AAdd( aHList, ' ')
AAdd( aHList, 'Empresa' )
AAdd( aHList, 'Filial' )
AAdd( aHList, 'Nome' )
AAdd( aHList, 'Id.')

oListBox := TWBrowse():New(005,005,155,145,,aHList,,oDlgSM0,,,,,,,,,,,,, "ARRAY", .T. )
oListBox:SetArray( aEmpresas )
oListBox:bLine := {|| {	If(aEmpresas[oListBox:nAT,1], oOk, oNo),;
						aEmpresas[oListBox:nAT,2],;
						aEmpresas[oListBox:nAT,3],;
						aEmpresas[oListBox:nAT,4],;
						aEmpresas[oListBox:nAT,5]}}

oListBox:bLDblClick := {|| aEmpresas[oListBox:nAt,1] := !aEmpresas[oListBox:nAt,1], oListBox:Refresh()}

DEFINE SBUTTON FROM    4,170 TYPE  1 ACTION (oDlgSM0:End()) ENABLE OF oDlgSM0
DEFINE SBUTTON FROM 18.5,170 TYPE 11 ACTION (Aeval(aEmpresas,{|aElem|aElem[1] := lMarcaItem}), lMarcaItem := !lMarcaItem,,oListBox:Refresh()) ONSTOP 'Marca/Desmarca' ENABLE OF oDlgSM0

ACTIVATE MSDIALOG oDlgSM0 CENTERED

Return( aEmpresas )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSViewLog ³ Autor ³Vitor Raspa           ³ Data ³ 16.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe o LOG das atualizacoes realizadas                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSViewLog( aResumo )
Local oDlg
Local oTree
Local oFont
Local oPanel
Local lSair := .F.
Private cTxtShow := ''

lOpen := MyOpenSm0Ex()
If lOpen
	SM0->(DbGoTop())
	RpcSetType(3)
	RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
	nModulo := 43 //SIGATMS
	lMsFinalAuto := .F.

	DEFINE FONT oFont NAME "Tahoma" SIZE 0, -10

	DEFINE MSDIALOG oDlg TITLE 'LOG das Atualizacoes' PIXEL FROM 00,00 TO 450,650

	oPanel := tPanel():New(005,114,"",oDlg,,,,,CLR_WHITE,210, 202, .T.)
	oPanel:Hide()

	oTree           := DbTree():New(005,005,220,110,oDlg,,,.T.)
	oTree:LShowHint := .F.
	oTree:oFont     := oFont
	oTree:bChange   := {|| TMSShowItem( oPanel, oTree, aResumo ) }

	DEFINE SBUTTON FROM 210,260 TYPE 13 ACTION (MsFreeObj(@oPanel, .T.), TMSGrvLog( aResumo )) ENABLE OF oDlg
	DEFINE SBUTTON FROM 210,295 TYPE  1 ACTION (MsFreeObj(@oPanel, .T.), oDlg:End()) ENABLE OF oDlg

	//-- Chama a rotina de construcao do Tree
	MsgRun('Aguarde, Montando o Tree com as atualizacoes...',,{|| TMSTreeLog(oTree, aResumo)} )

	ACTIVATE MSDIALOG oDlg CENTERED
	RpcClearEnv()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSTreeLog ³ Autor ³Vitor Raspa           ³ Data ³ 16.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta o Tree com as atualizacoes realizadas                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSTreeLog(oTree, aResumo)
Local j
Local cQuebra:= ''
Local nCount := 0
For nCount := 1 To Len( aResumo )

	oTree:AddTree(aResumo[nCount,1] + Space(30),.T.,,,"FOLDER5","FOLDER6",Space(15))

		//-- SX2
		oTree:AddTree('SX2 - Arquivos',.T.,,,"FOLDER5","FOLDER6",Space(15))
		If Len(aResumo[nCount,2,1]) > 0
			For j := 1 To Len( aResumo[nCount,2,1] )
				oTree:AddTreeItem( 'Arquivo: ' + aResumo[nCount,2,1,j,4],'',, 'SX2' + StrZero(nCount,3) + ',2,1,' + StrZero(j,4) )
			Next j
		Else
			oTree:AddTreeItem( 'Nenhuma atualizacao realizada','',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SIX
		oTree:AddTree('SIX - Indices',.T.,,,"FOLDER5","FOLDER6",Space(15))
		If Len(aResumo[nCount,2,2]) > 0
			For j := 1 To Len( aResumo[nCount,2,2] )
				oTree:AddTreeItem( 'Indice: ' + aResumo[nCount,2,2,j,4],'',,'SIX' + StrZero(nCount,3) + ',2,2,' + StrZero(j,4) )
			Next j
		Else
			oTree:AddTreeItem( 'Nenhuma atualizacao realizada','',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SX3
		oTree:AddTree('SX3 - Dicionario de Dados',.T.,,,"FOLDER5","FOLDER6",Space(15))
		If Len(aResumo[nCount,2,3]) > 0
			For j := 1 To Len( aResumo[nCount,2,3] )
				If cQuebra <> aResumo[nCount,2,3,j,1]
					If !Empty(cQuebra)
						oTree:EndTree()
					EndIf
					oTree:AddTree('Tabela: ' + aResumo[nCount,2,3,j,1],.T.,,,"FOLDER5","FOLDER6",Space(15))
					cQuebra := aResumo[nCount,2,3,j,1]
				EndIf
				oTree:AddTreeItem( 'Campo: ' + aResumo[nCount,2,3,j,3],'',,'SX3' + StrZero(nCount,3) + ',2,3,' + StrZero(j,4))
			Next j
			oTree:EndTree()
		Else
			oTree:AddTreeItem( 'Nenhuma atualizacao realizada','',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SX5
		oTree:AddTree('SX5 - Tabelas Genericas',.T.,,,"FOLDER5","FOLDER6",Space(15))
		If Len(aResumo[nCount,2,4]) > 0
			For j := 1 To Len( aResumo[nCount,2,4] )
				oTree:AddTreeItem( 'Tabela: ' + aResumo[nCount,2,4,j,3],'',,'SX5' + StrZero(nCount,3) + ',2,4,' + StrZero(j,4))
			Next j
		Else
			oTree:AddTreeItem( 'Nenhuma atualizacao realizada','',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SX6
		oTree:AddTree('SX6 - Parametros',.T.,,,"FOLDER5","FOLDER6",Space(15))
		If Len(aResumo[nCount,2,9]) > 0
			For j := 1 To Len( aResumo[nCount,2,9] )
				oTree:AddTreeItem( 'Parametro: ' + aResumo[nCount,2,9,j,1] + aResumo[nCount,2,9,j,2],'',,'SX6' + StrZero(nCount,3) + ',2,9,' + StrZero(j,4))
			Next j
		Else
			oTree:AddTreeItem( 'Nenhuma atualizacao realizada','',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SX7
		oTree:AddTree('SX7 - Gatilhos',.T.,,,"FOLDER5","FOLDER6",Space(15))
		If Len(aResumo[nCount,2,5]) > 0
			For j := 1 To Len( aResumo[nCount,2,5] )
				oTree:AddTreeItem( 'Gatilho: ' + aResumo[nCount,2,5,j,1] + '/' + aResumo[nCount,2,5,j,2],'',,'SX7' + StrZero(nCount,3) + ',2,5,' + StrZero(j,4))
			Next j
		Else
			oTree:AddTreeItem( 'Nenhuma atualizacao realizada','',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SXA
		oTree:AddTree('SXA - Pastas (Folders)',.T.,,,"FOLDER5","FOLDER6",Space(15))
		If Len(aResumo[nCount,2,6]) > 0
			For j := 1 To Len( aResumo[nCount,2,6] )
				oTree:AddTreeItem( 'Pasta: ' + aResumo[nCount,2,6,j,3],'',, 'SXA' + StrZero(nCount,3) + ',2,6,' + StrZero(j,4))
			Next j
		Else
			oTree:AddTreeItem( 'Nenhuma atualizacao realizada','',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SXB
		oTree:AddTree('SXB - Consultas Padroes',.T.,,,"FOLDER5","FOLDER6",Space(15))
		If Len(aResumo[nCount,2,7]) > 0
			For j := 1 To Len( aResumo[nCount,2,7] )
				If aResumo[nCount,2,7,j,2] == '1'
					oTree:AddTreeItem( 'Consulta: ' + aResumo[nCount,2,7,j,5],'',, 'SXB' + StrZero(nCount,3) + ',2,7,' + StrZero(j,4))
				EndIf
			Next j
		Else
			oTree:AddTreeItem( 'Nenhuma atualizacao realizada','',,Space(15))
		EndIf
		oTree:EndTree()

		If Type("aResumo[" + AllTrim(Str(nCount))+ ",2,8]") == "A"
			//-- Rotinas de ajuste de base de dados
			oTree:AddTree('Rotinas de ajuste de base de dados',.T.,,,"FOLDER5","FOLDER6",Space(15))
			If Len(aResumo[nCount,2,8]) > 0
				For j := 1 To Len( aResumo[nCount,2,8] )
					oTree:AddTreeItem( 'Rotina: ' + aResumo[nCount,2,8,j],'',, 'Rot' + StrZero(nCount,3) + ',2,8,' + StrZero(j,4))
				Next j
			Else
				oTree:AddTreeItem( 'Nenhuma atualizacao realizada','',,Space(15))
			EndIf
			oTree:EndTree()
		EndIf
	oTree:EndTree()
Next nCount

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSShowItem³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualiza o item selecionado no Tree                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSShowItem( oPanel, oTree, aResumo )
Local cTab     := Left( oTree:GetCargo(), 3 )
Local cElem    := SubStr( oTree:GetCargo(), 4, 12)
Local oFont
Local cTpParam := ''

aDados := aClone(aResumo)

DEFINE FONT oFont NAME 'Arial' SIZE 0, -12 BOLD

MsFreeObj(@oPanel, .T.)
oPanel:Hide()

If !Empty(cTab)
	If cTab == 'SX2'

		@ 005,005 To 020, 205 Label 'Tabela:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') + ' - ' + Posicione('SX2',1,&('aDados[' + cElem +',1]'),'X2_NOME');
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,100  Label 'Arquivo:' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,105 To 040,205 Label 'Path:' Of oPanel Pixel
		@ 030,108 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,005 To 060,100 Label 'Descrição:' Of oPanel Pixel
		@ 050,008 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,105 To 060,205 Label 'Modo de Acesso:' Of oPanel Pixel
		@ 050,108 Say IF(Upper(&('aDados[' + cElem +',8]')) ==  'E', 'Exclusivo', 'Compartilhado'); 
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 065,005 To 080,205 Label 'Rotina:' Of oPanel Pixel
		@ 070,008 Say &('aDados[' + cElem +',10]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SIX'

		@ 005,005 To 020, 205 Label 'Arquivo:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') + ' - ' + Posicione('SX2',1,&('aDados[' + cElem +',1]'),'X2_NOME');
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,030 Label 'Ordem:' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,035 To 040,205 Label 'Chave:' Of oPanel Pixel
		@ 030,038 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,005 To 060,205 Label 'Descrição:' Of oPanel Pixel
		@ 050,008 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SX3'

		@ 005,005 To 020,205 Label 'Arquivo:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') + ' - ' + Posicione('SX2',1,&('aDados[' + cElem +',1]'),'X2_NOME');
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,070 Label 'Campo:' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,075 To 040,170 Label 'Titulo:' Of oPanel Pixel
		@ 030,078 Say &('aDados[' + cElem +',7]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,175 To 040,205 Label 'Ordem:' Of oPanel Pixel
		@ 030,178 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,005 To 060,205 Label 'Descrição:' Of oPanel Pixel
		@ 050,008 Say &('aDados[' + cElem +',10]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 065,005 To 080,040 Label 'Tamanho:' Of oPanel Pixel
		@ 070,008 Say &('aDados[' + cElem +',5]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 065,045 To 080,080 Label 'Decimal:' Of oPanel Pixel
		@ 070,048 Say &('aDados[' + cElem +',6]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 065,085 To 080,170 Label 'Picture' Of oPanel Pixel
		@ 070,088 Say &('aDados[' + cElem +',13]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 065,175 To 080,205 Label 'Usado:' Of oPanel Pixel
		@ 070,178 Say If(x3uso(&('aDados[' + cElem +',15]')), 'Sim', 'Não') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 085,005 To 100,205 Label 'Validação:' Of oPanel Pixel
		@ 090,008 Say Left(&('aDados[' + cElem +',14]'),55) + ;
					If(Len(&('aDados[' + cElem +',14]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 105,005 To 120,205 Label 'Inicializador Padrão:' Of oPanel Pixel
		@ 110,008 Say Left(&('aDados[' + cElem +',16]'),55) + ;
					If(Len(&('aDados[' + cElem +',16]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 125,005 To 140,205 Label 'Inicializador Padrão (Browse):' Of oPanel Pixel
		@ 130,008 Say Left(&('aDados[' + cElem +',33]'),55) +; 
					If(Len(&('aDados[' + cElem +',33]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 145,005 To 160,205 Label 'Modo de Edição:' Of oPanel Pixel
		@ 150,008 Say Left(&('aDados[' + cElem +',32]'),55) +;
					If(Len(&('aDados[' + cElem +',32]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 165,005 To 180,040 Label 'Contexto:' Of oPanel Pixel
		@ 170,008 Say If(Upper(&('aDados[' + cElem +',25]')) == 'V', 'Virtual', 'Real') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 165,045 To 180,085 Label 'Propriedade:' Of oPanel Pixel
		@ 170,048 Say If(Upper(&('aDados[' + cElem +',24]')) == 'A', 'Alterar', 'Visualizar') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 165,090 To 180,125 Label 'Browse:' Of oPanel Pixel
		@ 170,093 Say If(Upper(&('aDados[' + cElem +',23]')) == 'S', 'Sim', 'Não') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 165,130 To 180,175 Label 'Cons. Padrão:' Of oPanel Pixel
		@ 170,133 Say &('aDados[' + cElem +',17]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 165,180 To 180,205 Label 'Pasta:' Of oPanel Pixel
		@ 170,183 Say &('aDados[' + cElem +',35]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 185,005 To 200,205 Label 'Lista de Opções:' Of oPanel Pixel
		@ 190,008 Say &('aDados[' + cElem +',28]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SX5'
		@ 005,005 To 020,040 Label 'Tabela:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 005,045 To 020,085 Label 'Chave:' Of oPanel Pixel
		@ 010,048 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,205 Label 'Descrição:' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SX6'
		@ 005,005 To 020,085 Label 'Parametro:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		cTpParam := &('aDados[' + cElem +',3]')
		If cTpParam == 'C'
			cTpParam := 'Caracter'
		ElseIf cTpParam == 'D'
			cTpParam := 'Data'
		ElseIf cTpParam == 'L'
			cTpParam := 'Logico'
		ElseIf cTpParam == 'N'
			cTpParam := 'Numerico'
		EndIf

		@ 005,090 TO 020,150 Label 'Tipo:' Of oPanel Pixel
		@ 010,093 Say cTpParam Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 060,205 Label 'Descrição:' Of oPanel Pixel
		@ 032,008 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		@ 039,008 Say &('aDados[' + cElem +',7]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		@ 046,008 Say &('aDados[' + cElem +',10]')Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 065,005 To 080,205 Label 'Conteúdo:' Of oPanel Pixel
		@ 072,008 Say &('aDados[' + cElem +',13]')Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SX7'

		@ 005,005 To 020,050 Label 'Origem:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont	

		@ 005,055 To 020,105 Label 'Destino:' Of oPanel Pixel
		@ 010,058 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 005,110 To 020,145 Label 'Seq.:' Of oPanel Pixel
		@ 010,113 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 005,150 To 020,205 Label 'Tipo:' Of oPanel Pixel
		@ 010,153 Say If(AllTrim(&('aDados[' + cElem +',5]')) == 'P', 'Primario', If(AllTrim(&('aDados[' + cElem +',4]')) == 'E', 'Estrangeiro', 'Posicionamento')); 
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,205 Label 'Regra:' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,005 To 060,035 Label 'Posiciona?' Of oPanel Pixel
		@ 050,008 Say If(Upper(&('aDados[' + cElem +',6]')) == 'S', 'Sim', 'Não') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,040 To 060,070 Label 'Alias:' Of oPanel Pixel
		@ 050,043 Say &('aDados[' + cElem +',7]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,075 To 060,105 Label 'Ordem:' Of oPanel Pixel
		@ 050,078 Say &('aDados[' + cElem +',8]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 065,005 To 080,205 Label 'Chave:' Of oPanel Pixel
		@ 070,008 Say Left(&('aDados[' + cElem +',9]'),55) + IF(Len(&('aDados[' + cElem +',9]')) > 55, '...', '') ;
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 085,005 To 100,205 Label 'Condicao:' Of oPanel Pixel
		@ 090,008 Say &('aDados[' + cElem +',11]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SXA'

		@ 005,005 To 020,045 Label 'Alias:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 005,050 To 020,090 Label 'Ordem:' Of oPanel Pixel
		@ 010,053 Say &('aDados[' + cElem +',02]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,205 Label 'Descrição' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SXB'
		@ 005,005 To 020,045 Label 'Alias:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,205 Label 'Descrição' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',5]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'Rot'
		@ 005,005 To 020,200 Label 'Mensagens:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +']') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	EndIf

	oPanel:Refresh(.T.)
	oPanel:Show()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSGrvLog  ³ Autor ³Vitor Raspa           ³ Data ³ 20.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava os Dados da Execucao do LOG                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSGrvLog( aResumo )
Local cTexto := ''
Local cLinha := ''
Local i      := 0
Local j      := 0
Local cFile  := ''
Local cMask  := "Arquivos Texto (*.TXT) |*.txt|"

cFile := cGetFile(cMask,"")

If !Empty(cFile)
	For i := 1 To Len(aResumo)

		cTexto += Repl('=',220)
		cTexto += CRLF
		cTexto += 'Empresa: ' + aResumo[i,1] + CRLF
		cTexto += Repl('=',220)

		cTexto += CRLF
		cTexto += 'Atualizacoes - SX2: Tabelas' + CRLF
		If Len(aResumo[i,2,1]) > 0
			cTexto += 'Alias  Path                                      Arquivo   Descricao                       Modo Acesso' + CRLF
			cLinha := ''
			For j := 1 To Len( aResumo[i,2,1] )
				cLinha +=	aResumo[i,2,1,j,1]				+ Space(04) +;
							aResumo[i,2,1,j,2]				+ Space(02) +;
							aResumo[i,2,1,j,3]				+ Space(02) +;
							PadR(aResumo[i,2,1,j,4],30)	+ Space(02) +;
							If(Upper(aResumo[i,2,1,j,8]) == 'E', 'Exclusivo', 'Compartilhado') + CRLF 
			Next j
			If Len(cTexto) + Len(cLinha) > 1000000
				TMSSavLog(cFile,cTexto)
				cTexto := ''
			EndIf
			cTexto += cLinha
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + CRLF
		EndIf

		cTexto +=  CRLF
		cTexto += 'Atualizacoes - SIX: Indices' + CRLF
		If Len(aResumo[i,2,2]) > 0
			cTexto += 'Indice  Ordem  Chave                                               Descricao' + CRLF
			cLinha := ''
			For j := 1 To Len( aResumo[i,2,2] )
				cLinha +=	aResumo[i,2,2,j,1]						+ Space(09) +;
							aResumo[i,2,2,j,2]						+ Space(02) +;
							PadR(Left(aResumo[i,2,2,j,3],50),50)	+ Space(02) +;
							Left(aResumo[i,2,2,j,4],50) + CRLF
			Next j
			If Len(cTexto) + Len(cLinha) > 1000000
				TMSSavLog(cFile,cTexto)
				cTexto := ''
			EndIf
			cTexto += cLinha
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + CRLF
		EndIf

		cTexto += CRLF
		cTexto += 'Atualizacoes - SX3: Dicionario de Dados' + CRLF
		If Len(aResumo[i,2,3]) > 0
			cTexto += 'Arquivo  Ordem  Campo       Tipo  Tamanho  Decimais  Titulo        Descricao' + CRLF
			cLinha := ''
			For j := 1 To Len( aResumo[i,2,3] )
				cLinha +=	aResumo[i,2,3,j,1]				+ Space(09) +;
							aResumo[i,2,3,j,2]				+ Space(02) +;
							PadR(aResumo[i,2,3,j,3],10)	+ Space(05) +;
							aResumo[i,2,3,j,4]				+ Space(06) +;
							Str(aResumo[i,2,3,j,5],3)		+ Space(09) +;
							Str(aResumo[i,2,3,j,6],1)		+ Space(02) +;
							PadR(aResumo[i,2,3,j,7],12)	+ Space(02) +;
							aResumo[i,2,3,j,10] + CRLF
			Next j
			If Len(cTexto) + Len(cLinha) > 1000000
				TMSSavLog(cFile,cTexto)
				cTexto := ''
			EndIf
			cTexto += cLinha
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + CRLF
		EndIf

		cTexto +=  CRLF
		cTexto += 'Atualizacoes - SX5: Tabelas Genericas' + CRLF
		If Len(aResumo[i,2,4]) > 0
			cTexto += 'Tabela  Chave   Descricao' + CRLF
			cLinha := ''
			For j := 1 To Len( aResumo[i,2,4] )
				cLinha +=	aResumo[i,2,4,j,1] + Space(06) +;
							aResumo[i,2,4,j,2] + Space(02) +;
							aResumo[i,2,4,j,3] + CRLF
			Next j
			If Len(cTexto) + Len(cLinha) > 1000000
				TMSSavLog(cFile,cTexto)
				cTexto := ''
			EndIf
			cTexto += cLinha
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + CRLF
		EndIf

		cTexto += CRLF
		cTexto += 'Atualizacoes - SX7: Gatilhos' + CRLF
		If Len(aResumo[i,2,5]) > 0
			cTexto += 'Origem      Destino     Seq  Regra' + CRLF
			cLinha := ''
			For j := 1 To Len( aResumo[i,2,5] )
				cLinha +=	PadR(aResumo[i,2,5,j,1],10)	+ Space(02) +;
							PadR(aResumo[i,2,5,j,4],10)	+ Space(02) +;
							aResumo[i,2,5,j,2]				+ Space(02) +;
							aResumo[i,2,5,j,3]				+ CRLF
			Next j
			If Len(cTexto) + Len(cLinha) > 1000000
				TMSSavLog(cFile,cTexto)
				cTexto := ''
			EndIf
			cTexto += cLinha
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + CRLF
		EndIf

		cTexto +=  CRLF
		cTexto += 'Atualizacoes - SXA: Pastas' + CRLF
		If Len(aResumo[i,2,6]) > 0
			cTexto += 'Arquivo  Ordem  Descricao' + CRLF
			cLinha := ''
			For j := 1 To Len( aResumo[i,2,6] )
				cLinha +=	aResumo[i,2,6,j,1] + Space(10) +;
							aResumo[i,2,6,j,2] + Space(02) +;
							aResumo[i,2,6,j,3] + CRLF

			Next j
			If Len(cTexto) + Len(cLinha) > 1000000
				TMSSavLog(cFile,cTexto)
				cTexto := ''
			EndIf
			cTexto += cLinha
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + CRLF
		EndIf

		cTexto +=  CRLF
		cTexto += 'Atualizacoes - SXB: Consultas Padroes' + CRLF
		If Len(aResumo[i,2,7]) > 0
			cTexto += 'Arquivo  Tipo  Sq  Coluna  Descricao             Conteudo' + CRLF
			cLinha := ''
			For j := 1 To Len( aResumo[i,2,7] )
				cLinha +=	PadR(aResumo[i,2,7,j,1],6)		+ Space(06) +;
							aResumo[i,2,7,j,2]		   		+ Space(02) +;
							aResumo[i,2,7,j,3]		   		+ Space(06) +;
							PadR(aResumo[i,2,7,j,4],2)		+ Space(02) +;
							PadR(aResumo[i,2,7,j,5],20)	+ Space(06) +;
							Left(aResumo[i,2,7,j,8],160)	+ CRLF
			Next j
			If Len(cTexto) + Len(cLinha) > 1000000
				TMSSavLog(cFile,cTexto)
				cTexto := ''
			EndIf
			cTexto += cLinha
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + CRLF
		EndIf
		If Type("aResumo[" + AllTrim(Str(i))+ ",2,8]") == "A"
			cTexto +=  CRLF
			cTexto += 'Atualizacoes de rotinas' + CRLF
			If Len(aResumo[i,2,8]) > 0
				cTexto += 'Rotina            Status' + CRLF
				cLinha := ''
				For j := 1 To Len( aResumo[i,2,8] )
					cLinha += aResumo[i,2,8,j] + CRLF
				Next j
				If Len(cTexto) + Len(cLinha) > 1000000
					TMSSavLog(cFile,cTexto)
					cTexto := ''
				EndIf
				cTexto += cLinha
			Else
				cTexto += 'Nenhuma atualizacao realizada.' + CRLF
			EndIf
		EndIf
	Next
	TMSSavLog(cFile,cTexto)
//	MemoWrite(cFile,cTexto)
	MsgInfo('Arquivo de LOG salvo com sucesso!')
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSSavLog  ³ Autor ³Vicco                 ³ Data ³03/05/1013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava os Dados da Execucao do LOG                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSSavLog(cFile, cTexto)
Local nHandle := 0
Local cMask   := "Arquivos Texto (*.TXT) |*.txt|"

Default cFile  := cGetFile(cMask,"")
Default cTexto := ""

If !File(cFile)  // Arquivo não existe
	// Cria o arquivo de log
	nHandle := FCreate(cFile,FC_NORMAL)
	FSeek(nHandle, 0)	// Posiciona no inicio do arquivo de log
Else	// Arquivo existe
	nHandle := FOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)
	FSeek(nHandle, 0, FS_END)	// Posiciona no fim do arquivo de log
EndIf
FWrite(nHandle,cTexto,len(cTexto)) // Grava o conteudo da variavel no arquivo de log
FClose(nHandle) // Fecha o arquivo de log
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()
Local lOpen := .F.
Local nLoop := 0

SET DELETED ON

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. )
	If !Empty( Select( "SM0" ) )
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit
	EndIf
	Sleep( 500 )
Next nLoop

If !lOpen
	MsgAlert( "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !" )
EndIf
Return( lOpen )
