#Include 'Protheus.ch' 
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ UpdWms09 | Autor ³ Microsiga S/A           ³Data³28.05.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Se houver zona alternativa, deixar a zona principal na     ³±±
±±³          ³ primeira ordem do cadastro. (Atualiza o arquivo DCH)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0009()
Local aRet := { {}, {}, {}, {}, {}, {}, {}, {}, {}, {} }

//-- ESTRUTURA DO ARRAY aRET:
//-- aRet[01] - Array com os dados SX2
//-- aRet[02] - Array com os dados SIX
//-- aRet[03] - Array com os dados SX3
//-- aRet[04] - Array com os dados SX5
//-- aRet[05] - Array com os dados SX7
//-- aRet[06] - Array com os dados SX9
//-- aRet[07] - Array com os dados SXA
//-- aRet[08] - Array com os dados SXB
//-- aRet[09] - Array com os dados SX6
//-- aRet[10] - Array com as rotina pós Update

//aRet[01] := UpdAtuSX2()
//aRet[02] := UpdAtuSIX()
//aRet[03] := UpdAtuSX3()
//aRet[04] := UpdAtuSX5()
//aRet[05] := UpdAtuSX7()
//aRet[06] := UpdAtuSX9()
//aRet[07] := UpdAtuSXA()
//aRet[08] := UpdAtuSXB()
//aRet[09] := UpdAtuSX6()
aRet[10] := UpdAtuRot()

Return( aRet )

//--------------------------------------------------------------------
// Função de validação do update de dicionários para compatibilização
//--------------------------------------------------------------------
Static Function UpdGetInfo()
Local aRet := {}

//-- ESTRUTURA DO ARRAY aRET:
//-- aRet[01] - (C) Nome da Function
//-- aRet[02] - (C) Descritivo do Update
//-- aRet[03] - (C) Numero do Chamado
//-- aRet[04] - (C) Update pré-requisito
//-- aRet[05] - (A) Array contendo o Help
AAdd( aRet, 'WMSU0009')
AAdd( aRet, 'Atualização das zonas de armazenagem alteranativas')
AAdd( aRet, 'Sem Chamado')
AAdd( aRet, '')
AAdd( aRet, {;
				 {"Atualização campo DCH_ORDEM. Se houver",;
				  "zona alternativa, deixar a zona",;
				  "principal na primeira ordem do cadastro"};
				})
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}

aAdd( aRot, {|| UpdAtuDCH()})

Return (aRot)

//--------------------------------------------------------------------
// Função para efetuar a atualização do campo DCH_ORDEM na tabela DCH
//--------------------------------------------------------------------
Static Function UpdAtuDCH()
Local aZona    := {}
Local cSeekSB5 := ''
Local cSeekDCH := ''
Local cTexto   := ''
Local nCntFor  := 0
Local nSeek    := 0
Local nTamCpo  := Len(DCH->DCH_ORDEM)

oProcess:IncRegua2( "Atualizando campo DCH_ORDEM ..." )

DCH->(DbSetOrder(1))
SB5->(DbSetOrder(1))
If SB5->(MsSeek(cSeekSB5:=xFilial('SB5')))
	While SB5->(!Eof() .And. SB5->B5_FILIAL==cSeekSB5)
		If !Empty(SB5->B5_CODZON) .And. DCH->(MsSeek(cSeekDCH:=xFilial('DCH')+SB5->B5_COD))
			aZona := {}
			AAdd(aZona,{'0',SB5->B5_CODZON,0})
			While DCH->(!Eof() .And. DCH->DCH_FILIAL+DCH->DCH_CODPRO==cSeekDCH)
				nSeek := ASCan(aZona,{|x|x[2]==DCH->DCH_CODZON})
				If nSeek <= 0
					AAdd(aZona,{DCH->DCH_ORDEM,DCH->DCH_CODZON,DCH->(RecNo())})
				Else
					aZona[nSeek,3]:=DCH->(RecNo())
				EndIf
				DCH->(DbSkip())
			EndDo
			If !Empty(aZona)
				ASort(aZona,,,{|x,y|x[1] < y[1]})
				For nCntFor := 1 To Len(aZona)
					If Empty(aZona[nCntFor,3])
						RecLock('DCH',.T.)
						DCH->DCH_FILIAL := xFilial('DCH')
						DCH->DCH_CODPRO := SB5->B5_COD
						DCH->DCH_CODZON := aZona[nCntFor,2]
					Else
						DCH->(MsGoTo(aZona[nCntFor,3]))
						RecLock('DCH',.F.)
					EndIf
					DCH->DCH_ORDEM := StrZero(nCntFor,nTamCpo)
					MsUnLock()
				Next
			EndIf
		EndIf
		SB5->(DbSkip())
	EndDo
	cTexto := "Atualizado o valor do campo DCH_ORDEM"
EndIf
Return cTexto
